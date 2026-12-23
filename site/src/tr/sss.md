# Sık sorulan sorular

## Genel

### Root gerekir mi?

Hayır. DroidServer sıradan bir Android uygulamasıdır; Android 8.0 ve üstünde çalışır.

### Verilerim nerede?

Telefonunuzda. Kayıtlar, dosyalar, kullanıcı hesapları, loglar ve yedekler telefonda kalır; geliştirici hiçbir veri
toplamaz. Veriler yalnızca sizin açtığınız özelliklerle (örneğin bulut yedeği veya bir yapay zekâ sağlayıcısı) sizin
seçtiğiniz yerlere gider. Ayrıntılar [gizlilik politikasında](gizlilik.html).

### İnternet olmadan çalışır mı?

Evet. Sunucu aynı Wi-Fi'daki cihazlara internet bağlantısı olmadan da hizmet verir. İnternetten erişim için Cloudflare
tüneli, Tailscale ya da alan adıyla doğrudan erişim tek tek ya da birlikte açılabilir (**Sunucu › Erişim ve güvenlik ›
Erişim yolları**).

### Telefon kapanırsa ne olur?

Sunucu ve siteleriniz telefon açık olduğu sürece erişilebilir. Telefon kapanırsa ya da internet bağlantısını
kaybederse erişilemez; **Ayarlar → Cihaz açılınca başlat** açıksa telefon yeniden açılınca sunucu kendiliğinden başlar.

### Sunucu arka planda kapanıyor, ne yapmalıyım?

Android ve bazı üreticiler pil tasarrufu için arka plandaki uygulamaları durdurur. DroidServer'ı pil optimizasyonundan
muaf tutun; Xiaomi, Huawei, Oppo gibi telefonlarda uygulama ayarlarından **Otomatik başlatma**'yı açın ve pil ayarını
"Kısıtlama yok" yapın. **Durum → Sorun giderici** eksik ayarları gösterir.

### Pil ve ısınma için ne önerirsiniz?

Telefonu şarjda tutun; telefonunuz destekliyorsa pil sağlığı için şarjı %80'de sınırlayın. Sağlık uyarıları pil
ısındığında haber verir.

## Satın alma ve deneme (Play sürümü)

### Deneme nasıl işliyor?

Google Play sürümü ilk açılıştan itibaren 7 gün ücretsiz denenir. Kalan gün **Ayarlar → Google Play → Tam sürüm**'de
görünür; deneme bitmeden de oradan satın alabilirsiniz.

### Deneme bitince ne olur?

Sunucunuz, siteleriniz, API'niz ve otomasyonlarınız çalışmaya devam eder, verileriniz silinmez. Uygulama ve web paneli
**salt okunur** olur: durum, loglar ve ayarlar görünür, ama değişiklik yapan her düğme (kaydet, deploy, bileşen kurma,
yedekten geri yükleme…) satın alma penceresini açar. Telefon yeniden başlayınca sunucu kendiliğinden açılmaz;
uygulamadan başlatabilirsiniz. Satın alınca her şey hemen açılır.

### Abonelik mi?

Hayır, tek seferlik bir satın almadır. Fiyat satın almadan önce Google Play'de gösterilir.

### Yeni telefona geçtim, yeniden ödemem gerekir mi?

Hayır. Satın alma Google hesabınıza bağlıdır: aynı hesapla kurduğunuz telefonda satın alma penceresindeki **Satın
alımı geri yükle**'ye dokunun.

### İade alabilir miyim?

İadeler Google Play'in iade politikasına göre yapılır; isteğinizi Google Play üzerinden iletebilirsiniz. İade edilen
satın alımda tam sürüm kapanır.

### Uygulamayı kaldırıp kurarsam deneme yenilenir mi?

Hayır. Denemenin başladığı an Google hesabınızla bağlantılı olarak saklanır.

## Sürümler

### DroidServer nereden kurulur?

DroidServer şimdilik yalnızca [Google Play](https://play.google.com/store/apps/details?id=com.plyg.droidserver)'den dağıtılıyor; güncellemeler ve bileşenler de oradan gelir.
Eşlik uygulamaları [DroidServer Player](https://github.com/kasimtmc/droidserver-player/releases/latest) , [DroidServer Runner](https://github.com/kasimtmc/droidserver-runner/releases/latest) ve [DroidServer Remote](https://github.com/kasimtmc/droidserver-remote/releases/latest) ücretsizdir ve GitHub'dan kurulur.

### SIM'den SMS ve Docker container'ları neden doğrudan Play sürümünde yok?

Google Play'in kuralları bir uygulamanın SIM'den kendiliğinden SMS göndermesine ve indirdiği programları
çalıştırmasına izin vermez. Bu iki iş DroidServer Runner'dadır: Runner kurulunca DroidServer'da SMS ve container
seçenekleri görünür.

### Play sürümünde kullanıcılarıma kodları ücretsiz nasıl gönderirim?

SIM'den SMS için DroidServer Runner'ı kurun (yukarıya bakın). Runner'sız ücretsiz ve otomatik yol Telegram:
Sunucu › Veri ve API › Kullanıcılar › Ayarlar › **Telegram**'da kendi botunuzu ekleyin; kullanıcılar hesaplarını bir kez bağlar, giriş kodları
ve bildirimler bu botla gider. E-postayla kod, doğrulayıcı uygulama (iki adımlı doğrulama) ve SMS sağlayıcıları (Netgsm,
İleti Merkezi, Twilio) da kullanılabilir.

## Yedek ve taşıma

### Sunucumu başka telefona nasıl taşırım?

Eski telefonda **Sunucu › Bakım ve geliştirici › Yedekler › Şimdi yedekle** ile bir yedek alıp dışa aktarın, yeni telefonda **Dosyadan geri
yükle** ile yükleyin. Sırlar güvenlik nedeniyle yedeğe girmez: şifreli alanlarınız varsa alan şifreleme anahtarını,
**Ortam ve sırlar (.env)** dosyasını ayrıca taşıyın; tünel, Telegram ve yapay zekâ anahtarlarını yeniden girin.
Ayrıntılar [Nasıl kullanılır?](nasil-kullanilir.html) rehberinde.

## Destek

### Bir sorun buldum, nasıl bildiririm?

Uygulamada Ayarlar → **Topluluk ve geri bildirim** → **Hata bildir**'e dokunun: GitHub'da sürüm ve Android bilgisi
doldurulmuş bir konu açılır. Ya da GitHub'da [bir konu açın](https://github.com/kasimtmc/droidserver-docs/issues/new/choose);
telefon modelinizi, uygulama sürümünü ve mümkünse **Loglar** ekranının görüntüsünü ekleyin.

### Soru sormak ya da fikir paylaşmak için nereye yazabilirim?

[GitHub Discussions](https://github.com/kasimtmc/droidserver-docs/discussions)'a. Kurulum ve kullanım soruları, fikirler ve
kendi kurulumlarınız için.
