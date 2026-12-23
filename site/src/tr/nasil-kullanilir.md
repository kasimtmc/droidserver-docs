# Nasıl kullanılır?

Bu rehber DroidServer'ı ilk kez kuranlar içindir: kurulumdan sunucunuzu internete açmaya kadar temel adımları anlatır.
Ayrıntılı teknik belgeler GitHub'daki [belge deposunda](https://github.com/kasimtmc/droidserver-docs) bulunur; uygulamadaki
**Yardım** simgesi de aynı belgeleri çevrimdışı açar.

## 1. Kurulum

DroidServer Android 8.0 ve üstünde çalışır; root gerekmez.

- **Google Play:** Play Store'da DroidServer'ı arayıp kurun. İlk açılıştan itibaren bir hafta ücretsiz denersiniz,
  sonra tek seferlik satın almayla devam edersiniz.

Sunucunun ekran kapalıyken de çalışabilmesi için telefonu mümkünse şarjda ve Wi-Fi'da tutun.

## 2. İlk açılış

Kısa tanıtımdan sonra **Nasıl başlamak istersiniz?** sayfası gelir:

- **Hazır bir örnek:** Blog, Mağaza ve sipariş, Randevu veya Görev takibi. Sihirbaz örnekle açılır; kaydedince
  koleksiyonlar, erişim kuralları, örnek kayıtlar ve basit bir site kendiliğinden kurulur. Denemek için en hızlı yol budur.
- **Boş başla (amaç seçimi):** **Ne yapmak istiyorsunuz?** sayfası açılır (aşağıda).

![Karşılama ekranı](../img/01-karsilama.png)

## 3. Ne yapmak istiyorsunuz?

Bu sayfada sunucunuzla ne yapmak istediğinizi seçersiniz; her amaç yalnızca kendi adımlarını sorar. İlk kurulumda önce
sunucunun adı ve portu (varsayılan 8080) sorulur.

- **Web sitesi yayınla:** statik site, erişim ve özet.
- **Uygulamam için API ve veri:** veritabanı (SQLite ya da PostgreSQL), koleksiyonlar, kullanıcılar, güvenlik, erişim
  ve özet. Her koleksiyon için REST ve GraphQL uçları kendiliğinden oluşur; kimin okuyup yazabileceğini burada seçersiniz.
- **Minecraft sunucusu**, **Kendi uygulamamı çalıştır** ve **Sunucumu taşı** kendi kurulum akışlarını açar.
- **Müzik, video, dosya paylaş** ve **IoT / Ev otomasyonu** ilgili ekranları sırayla açan bir rehberdir.
- **Tüm ayarlar:** yedi adımlı sihirbazın tamamı (Genel, Veritabanı, Kullanıcılar, Koleksiyonlar, Güvenlik, Erişim,
  Özet ve deploy).

Özet adımında **Kaydet ve uygula** ile sunucu yeni ayarlarla açılır. Daha sonra her ayarı **Sunucu** sekmesinde
değiştirirsiniz: özellikler Web sitesi, Veri ve API, Medya servisleri, Erişim ve güvenlik gibi gruplarda durur, üstteki
arama hepsinde arar. Her özellik kendi ekranında düzenlenir ve alttaki **Kaydet ve uygula** ile uygulanır. Bu rehberde
yollar **Sunucu › Bakım ve geliştirici › Yedekler** biçiminde yazılır.

![Sihirbaz, Genel adımı](../img/tr/sihirbaz-genel.jpg)

## 4. Sunucuyu başlatma

**Durum** ekranında **Başlat**'a dokunun. Sunucu çalışınca adresi görünür (örneğin `http://192.168.1.20:8080`).
Aynı Wi-Fi'daki bir bilgisayardan veya telefondan bu adrese gidebilirsiniz.

Durum ekranında son bir saatin istekleri ve hataları, pil, çalışan süreçler ve uyarılar özetlenir. Bir şey yolunda
gitmiyorsa **Sorun giderici** bağlantıyı, erişimi ve izinleri tek ekranda denetler, her bulgu için ne yapılacağını
söyler.

![Durum ekranı](../img/tr/durum.jpg)

## 5. Uygulamanızı bağlama

Uygulamanız veya betiğiniz sunucuya API anahtarıyla bağlanır:

- **Durum → İstemci erişimi / token** anahtarı panoya kopyalar.
- **Durum → Bağlan (QR)** adresi ve erişim bilgisini QR kod olarak gösterir.

Örneğin `todos` adında bir koleksiyonunuz varsa kayıtları şöyle okursunuz:

```
curl -H "Authorization: Bearer <anahtar>" http://192.168.1.20:8080/api/collections/todos/records
```

Kayıt eklemek için aynı adrese `POST` ile JSON gönderin. Sunucu `/api/_openapi.json` adresinde bütün uçların
açıklamasını verir; **Sunucu › Veri ve API › API gezgini** ile istekleri uygulamanın içinden de deneyebilirsiniz.

![Durum ekranında Bağlan (QR) ve İstemci erişimi](../img/tr/durum-araclar.jpg)

## 6. Site yayınlama

Sitenizin dosyalarını (`index.html`, CSS, JavaScript, görseller) bir zip dosyasına sıkıştırın, **Sunucu › Web sitesi ›
Statik site**'de siteyi açıp kaydedin, sonra **Zip yükle** ile seçin. Yükleme bitince site yayındadır; sunucuyu yeniden
başlatmak gerekmez. Kodsuz liste ve detay sayfaları için **Sunucu › Web sitesi › Sayfalar**, sayı ve grafikli panolar
için **Sunucu › Veri ve API › Panolar** kullanılabilir.

![Statik site ve zip yükleme](../img/tr/sunucu.jpg)

## 7. Web paneli

Bilgisayarın tarayıcısından kayıtları, kullanıcıları, logları ve ayarları yönetmek için:

1. **Sunucu › Erişim ve güvenlik › Web paneli**'nde paneli açıp **Kaydet ve uygula**'ya dokunun.
2. Tarayıcıda `http://<telefonun-adresi>:8080/_admin` adresini açın.
3. Telefonda **Durum → Web paneli → Eşleştirme kodu oluştur**'a dokunup gösterilen kodu panele girin.

Panel internetten de açılabilir durumdaysa (tünel veya alan adı) aynı ekrandaki doğrulayıcı kodunu da açın.

## 8. İnternetten erişim

Sunucu başlangıçta yalnızca ev ağınızdan erişilir. **Sunucu › Erişim ve güvenlik › Erişim yolları**'nda şu yollar
açılabilir; birlikte de açık olabilirler (örneğin site Cloudflare'den, oyun sunucusu port açarak). Hangi hizmetin hangi
yoldan açılacağını aynı ekranda seçersiniz; port, tünel anahtarı gibi ayarlar **Yol ayarları**'ndadır.

- **Cloudflare Tunnel:** en kolayı; mobil veride de çalışır, modemde port açmak gerekmez. Hesap olmadan hızlı tünel
  ya da kendi alan adınızla kalıcı adres.
- **Tailscale:** sunucu internete açılmaz; yalnızca Tailscale'e giriş yaptığınız kendi cihazlarınız ulaşır.
- **Doğrudan erişim (port açma):** telefonun internet adresiyle HTTPS; Wi-Fi'da modemde port açılır.

![İnternetten erişim seçenekleri](../img/tr/sihirbaz-erisim.jpg)

Sunucuyu internete açmadan önce koleksiyonların erişim kurallarını ve API anahtarınızı gözden geçirin.

## 9. Bileşenler

**Bileşenler** sekmesinden PostgreSQL, Redis, Cloudflare tüneli gibi yan servisleri ve kendi Node.js, Python veya Java
uygulamalarınız için çalışma ortamlarını kurabilirsiniz. **Kur ve çalıştır** bileşeni indirir (Play sürümünde Google
Play'den) ve sunucuyla birlikte yönetir.

![Bileşenler](../img/tr/bilesenler.jpg)

## 10. Yedekler

**Sunucu › Bakım ve geliştirici › Yedekler › Şimdi yedekle** veritabanını, yüklenen dosyaları, script'leri ve siteyi
tek bir zip'e yazar. Aynı ekranda zamanlanmış yedek ve şifreli bulut yedeği açılabilir; **Otomatik kopya klasörü** her
yedeğin bir kopyasını seçtiğiniz klasöre (örneğin Google Drive) de yazar.

Güvenlik için sırlar (parolalar, API anahtarları, tünel anahtarı) yedeğe girmez. Yedeği başka telefona taşıyacaksanız
şunları ayrıca saklayın:

- Şifreli alanlarınız varsa **Sunucu › Gelişmiş › Veritabanı › Alan şifreleme › Anahtarı kopyala**; yeni telefonda
  **Var olan anahtarı gir**.
- **Sunucu › Uygulamalar ve oyunlar › Ortam ve sırlar (.env) › Dışa aktar**; yeni telefonda **İçe aktar**.
- Tünel, Telegram ve yapay zekâ anahtarlarını yeni telefonda yeniden girin.

## 11. Arka planda çalışma

Android pil tasarrufu için arka plandaki uygulamaları durdurabilir. Sunucunun kesintisiz çalışması için:

- **Ayarlar → Pil optimizasyonu**'ndan DroidServer'ı muaf tutun.
- Xiaomi, Huawei, Oppo gibi telefonlarda uygulama ayarlarından **Otomatik başlatma**'yı açın ve pil ayarını "Kısıtlama
  yok" yapın.
- Telefon yeniden başlayınca sunucunun açılması için **Ayarlar → Cihaz açılınca başlat**'ı açın.

**Sorun giderici** pil optimizasyonu gibi eksik Android ayarlarını gösterir; üreticinin otomatik başlatma ayarını
kendiniz denetleyin.

![Ayarlar: arka planda çalışma](../img/tr/ayarlar.jpg)

## 12. Uyarılar ve uzaktan yönetim

**Sunucu › Mesaj ve bildirimler › Sağlık uyarıları**: disk dolmak üzereyken, hatalar artınca, pil ısınınca veya yedek alınamayınca
telefon bildirimi, e-posta ya da Telegram mesajı alırsınız. Telegram'da yönetici sohbetini ayarlarsanız bottan
`/durum`, `/yedek`, `/loglar`, `/baslat` ve `/durdur` komutlarıyla sunucuyu uzaktan yönetebilirsiniz.

## 13. Müzik, video ve oyun

- **Müzik:** Sunucu › Medya servisleri › **Müzik**'te müzik klasörlerinizi seçin ve bir müzik kullanıcısı ekleyin. Symfonium, Tempo, DSub
  gibi Subsonic uyumlu uygulamalarla (ya da DroidServer Player ile) evde ve internetten dinlersiniz.
- **Video:** Sunucu › Medya servisleri › **Video**'da video klasörlerinizi seçin. Tarayıcıdan, Kodi'den ya da
  DroidServer Player'dan izlersiniz; kaldığınız yer hatırlanır. Sunucu › Medya servisleri › **Akıllı TV (DLNA)**'da
  **TV'de göster** açılırsa akıllı TV'ler DroidServer'ı DLNA ile bulur.
- **Minecraft:** önce Bileşenler'den Java'yı kurun, sonra Sunucu › Uygulamalar ve oyunlar › **Minecraft sunucusu**. Java oyuncuları
  doğrudan, Bedrock oyuncuları Geyser ile bağlanır; dünya yedeklere girer.

![Müzik ekranı](../img/tr/muzik.jpg)

![Minecraft sunucusu kurulumu](../img/tr/minecraft.jpg)

## 14. DroidServer Player, Runner ve Remote

Üç ücretsiz eşlik uygulaması GitHub'dan kurulur:

- **[DroidServer Player](https://github.com/kasimtmc/droidserver-player/releases/latest):** DroidServer'ın müziği ve videoları için çalar. Android ve Linux'ta çalışır; arka
  planda çalma, izlemeye devam ve internetsiz dinlemek için indirme.
- **[DroidServer Runner](https://github.com/kasimtmc/droidserver-runner/releases/latest):** Google Play kurallarının Play uygulamasına izin vermediği iki işi yapar: SIM'den
  kendiliğinden SMS gönderme ve Docker imajlarını container olarak çalıştırma. Runner kuruluysa DroidServer'da SMS ve
  container seçenekleri görünür; kurulu değilse Durum ekranının altında yalnızca bilgi kartı vardır.
- **[DroidServer Remote](https://github.com/kasimtmc/droidserver-remote/releases/latest):** evin dışından telefona uçtan uca şifreli bir kanalla bağlanır. Alanım'daki
  MQTT cihazlarınızı bölümleriyle gösterir ve kontrol eder, mesajları canlı izler. Aradaki Cloudflare ya da playit
  içeriği göremez. Android ve Linux'ta çalışır. Telefonda Sunucu › IoT / Ev otomasyonu › **DroidServer Remote**'u açıp
  "Eşleştirme kodu oluştur"a dokunun, metni Remote'ta "Sunucu ekle"ye yapıştırın; yalnız eşleştirdiğiniz cihazlar bağlanabilir.

![Uygulama ekle: Runner'da container olarak çalıştırma](../img/tr/container.jpg)

## Yardım ve destek

Sık sorulan sorular için [SSS](sss.html) sayfasına bakın. Sorular ve fikirler için
[GitHub Discussions](https://github.com/kasimtmc/droidserver-docs/discussions). Bir sorun bildirmek için uygulamada Ayarlar →
**Topluluk ve geri bildirim** → **Hata bildir**'e dokunun ya da GitHub'da
[bir konu açın](https://github.com/kasimtmc/droidserver-docs/issues/new/choose); mümkünse **Loglar** ekranının görüntüsünü ekleyin.
