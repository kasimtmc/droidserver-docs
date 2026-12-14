#!/usr/bin/env bash
# Minecraft Bedrock (Geyser, NetherNet) için libdatachannel-java'nın Android derlemesini bileşen paketine (zip + sha256)
# dönüştürür.
#
# Neden: Bedrock istemcileri yalnızca NetherNet (WebRTC) ile bağlanır. Geyser bunu libdatachannel-java ile yapar; jar'da
# yalnızca glibc/musl derlemeleri var, Android'in bionic libc'si onları yükleyemez. Geyser kütüphaneyi önce
# System.loadLibrary("datachannel-java") ile (java.library.path) aradığından, Android için derlenmiş kütüphane
# java.library.path'e verilince jar'a dokunmadan kullanılır (bkz. MinecraftTemplate).
#
# Sürüm: Geyser'in sabitlediği libdatachannel-java anlık sürümüyle (gradle/libs.versions.toml, "libdatachannel")
# aynı commit derlenmeli; yerel kod yüklenirken Java sınıflarını ve metotlarını önbelleğe alır. Geyser sürümü değişince
# LDJ_COMMIT ve VERSION güncellenir (components.yml, Geyser'in jar'ındaki kütüphaneyle JNI fonksiyonlarını karşılaştırır).
#
# Kullanım: tools/package-nethernet.sh [çıktı-klasörü]     (varsayılan: dist/)
# Ortam:    ARCH=aarch64|arm|x86_64 (varsayılan aarch64)   ANDROID_NDK_ROOT=<NDK>   JAVA_HOME=<JDK 17+>
# Gerekenler: bash, git, curl, tar, cmake, ninja, make, perl, zip, sha256sum, readelf.
set -euo pipefail

ARCH="${ARCH:-aarch64}"
OUT="$(mkdir -p "${1:-dist}" && cd "${1:-dist}" && pwd)"
: "${ANDROID_NDK_ROOT:?ANDROID_NDK_ROOT gerekli}"

# opencollab-incubator/libdatachannel-java; Geyser 2.12.x "0.24.6.0-20261201.112142-16" anlık sürümü bu commit'ten.
LDJ_REPO="https://github.com/opencollab-incubator/libdatachannel-java.git"
LDJ_COMMIT="fd6ffdd"
VERSION="0.24.6.0.20261201"
OPENSSL_VERSION="3.6.3"
OPENSSL_SHA256="243a86649cf6f23eeb6a2ff2456e09e5d77dd9018a54d3d96b0c6bdd6ba6c7f1"
API=24

case "$ARCH" in
  aarch64) ABI=arm64-v8a;   OPENSSL_TARGET=android-arm64 ;;
  arm)     ABI=armeabi-v7a; OPENSSL_TARGET=android-arm ;;
  x86_64)  ABI=x86_64;      OPENSSL_TARGET=android-x86_64 ;;
  *) echo "Desteklenmeyen ARCH: $ARCH" >&2; exit 1 ;;
esac

work="${WORK:-$(mktemp -d)}"
[ -n "${KEEP:-}" ] && echo "Çalışma klasörü: $work" || trap 'rm -rf "$work"' EXIT
mkdir -p "$work"

# Kaynak (ABI'den bağımsız; WORK verilirse mimariler arasında paylaşılır): JNI başlıkları Java derlemesinden üretilir.
src="$work/libdatachannel-java"
if [ ! -f "$src/jni/generated/jni-c-to-java.c" ]; then
  rm -rf "$src"
  git clone -q "$LDJ_REPO" "$src"
  git -C "$src" checkout -q "$LDJ_COMMIT"
  git -C "$src" submodule update -q --init --recursive --depth 1 jni/libdatachannel
  if ! (cd "$src" && ./gradlew -q compileJava --no-daemon); then
    # Hata iletisi asıl nedeni (HTTP durumu, sertifika…) göstermiyor; ayrıntılı çıktıdan ilgili satırlar.
    (cd "$src" && ./gradlew compileJava --no-daemon --info --stacktrace 2>&1 | grep -iE "status code|could not|caused by|refused|timed out|https?://" | head -40) || true
    exit 1
  fi
fi
[ -f "$work/openssl-$OPENSSL_VERSION.tar.gz" ] || \
  curl -fsSL "https://github.com/openssl/openssl/releases/download/openssl-$OPENSSL_VERSION/openssl-$OPENSSL_VERSION.tar.gz" -o "$work/openssl-$OPENSSL_VERSION.tar.gz"
echo "$OPENSSL_SHA256  $work/openssl-$OPENSSL_VERSION.tar.gz" | sha256sum -c --quiet -

toolchain="$ANDROID_NDK_ROOT/toolchains/llvm/prebuilt/linux-x86_64/bin"

# OpenSSL: statik (kütüphane tek dosya kalsın; Android'in kendi OpenSSL'i uygulamalara açık değil).
ossl="$work/openssl-$ABI"
if [ ! -f "$ossl/lib/libssl.a" ]; then
  rm -rf "$work/openssl-src-$ABI" && mkdir -p "$work/openssl-src-$ABI"
  tar -xzf "$work/openssl-$OPENSSL_VERSION.tar.gz" -C "$work/openssl-src-$ABI" --strip-components=1
  (cd "$work/openssl-src-$ABI" && PATH="$toolchain:$PATH" ./Configure "$OPENSSL_TARGET" no-shared no-tests no-docs no-apps \
     -fPIC -D__ANDROID_API__=$API --prefix="$ossl" --libdir=lib >/dev/null && \
   PATH="$toolchain:$PATH" make -s -j"$(nproc)" build_libs >/dev/null && make -s install_dev >/dev/null)
fi

build="$work/build-$ABI"
rm -rf "$build"
# pkg-config bu makinenin OpenSSL'ini göstermesin (yoksa bağlayıcıya -lbrotli… gibi bayraklar karışır).
PKG_CONFIG_LIBDIR="$ossl/lib/pkgconfig" PKG_CONFIG_PATH="" cmake -S "$src/jni" -B "$build" -G Ninja \
  -DCMAKE_TOOLCHAIN_FILE="$ANDROID_NDK_ROOT/build/cmake/android.toolchain.cmake" \
  -DANDROID_ABI="$ABI" -DANDROID_PLATFORM="android-$API" -DANDROID_STL=c++_static \
  -DCMAKE_BUILD_TYPE=Release -DCMAKE_POLICY_VERSION_MINIMUM=3.5 -DPROJECT_VERSION="$VERSION" \
  -DOPENSSL_ROOT_DIR="$ossl" -DOPENSSL_USE_STATIC_LIBS=TRUE -DOPENSSL_INCLUDE_DIR="$ossl/include" \
  -DOPENSSL_CRYPTO_LIBRARY="$ossl/lib/libcrypto.a" -DOPENSSL_SSL_LIBRARY="$ossl/lib/libssl.a" >/dev/null
cmake --build "$build" -j"$(nproc)" >/dev/null

so="$build/libdatachannel-java.so"
# Yalnızca Android'in kendi kütüphanelerine bağlı olmalı.
extra="$(readelf -d "$so" | sed -n 's/.*Shared library: \[\(.*\)\]/\1/p' | grep -vxE 'libc\.so|libm\.so|libdl\.so|liblog\.so' || true)"
[ -z "$extra" ] || { echo "Beklenmeyen bağımlılık: $extra" >&2; exit 1; }

pkg="$work/pkg-$ABI"
rm -rf "$pkg" && mkdir -p "$pkg/lib"
cp "$so" "$pkg/lib/"
zip_name="nethernet-$VERSION-$ABI.zip"
rm -f "$OUT/$zip_name"
(cd "$pkg" && zip -qr -X "$OUT/$zip_name" .)
sha="$(sha256sum "$OUT/$zip_name" | cut -d' ' -f1)"
echo "$sha  $zip_name" > "$OUT/$zip_name.sha256"
echo "Hazır: $OUT/$zip_name ($(du -h "$OUT/$zip_name" | cut -f1)); sha256: $sha"
