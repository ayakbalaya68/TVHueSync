# TV Hue Senkron (yeniden oluşturulmuş kaynak)

Orijinal kaynak kaybolduğu için 1.8 sürümünün APK'sından geri çıkarıldı.

- `smali-project/`: apktool ile açılmış uygulama. Derlenen asıl kaynak bu.
- `audio/src/.../AudioReactive.java`: 1.9'da eklenen ses modu.
- `decompiled-java-reference/`: jadx'in ürettiği Java hali. Sadece okumak için, derlenmez.
- `apk/`: orijinal 1.8 ve yamalı sürümler.
- `backup/tvhuesync.xml`: köprü eşleşme ayarları. Gizli anahtar içerir, paylaşma.

Derleme: `./build.sh`. Derle ve TV'ye kur: `./build.sh --install`.
Her sürümde `smali-project/apktool.yml` içindeki versionCode ve versionName değerlerini artır.
APK `~/.android/debug.keystore` ile imzalanır, güncellemeler için aynı anahtar gerekir.

## Ses modu (v1.13)
Ekran yakalama 1 saniye boyunca yeni kare vermezse (korumalı/siyah video) ve Android'in
ses çıkışında ses varsa, her ışık bölgesi ekrandan **en son yakaladığı rengi korur**; ses
sadece parlaklığı ve bas vuruşlarındaki kısa parlamayı belirler. Görüntü geri gelince
otomatik olarak ekran moduna döner. Ses `Visualizer(0)` ile genel çıkıştan okunur.

YouTube, tarayıcı ve diğer Android uygulamalarında çalışır. **Canlı TV'de çalışmaz ve
yazılımla çözülemez:** tuner sesi Android'in ses sisteminden geçmez, tuner girişi
uygulamalara kapalı ve bu TV'nin gövde mikrofonu uygulamalara boş sinyal verir
(1.11/1.12'de mikrofon denendi, işe yaramadı, 1.13'te kaldırıldı). Canlı TV'de ışıklar
son yakalanan renkte sabit kalır.

Hook: `ScreenCaptureService$startStreamLoop$1.smali` içinde `access$getLatestZones$p`
yerine `AudioReactive.zones(Object)`. Servis türü `mediaProjection` (0x20), mikrofon izni yok.

## Canlı TV neden çözülemiyor (secure sideband) — araştırma kaydı
Canlı TV görüntüsünü yakalamak için denenen ve kanıtla elenen yollar:
1. **MediaProjection sanal ekran:** siyah. Görüntü `SIDEBAND` donanım katmanında ve
   `isSecure=true` — tamponu yok, GPU'da birleştirilmiyor.
2. **Sistem ekran görüntüsü:** `adb shell screencap` canlı TV'de **0 bayt** döndürüyor
   (sistem yetkisi bile yetmiyor).
3. **Realtek PQ donanım verisi:** `com.realtek.tv.PQ.getBrightnessHistogram()` canlı
   videonun parlaklık dağılımını donanımdan veriyor (renk yok, sadece parlaklık). Ama
   native kütüphane `/system/lib/librtk_framework_jni.so`, Android linker namespace
   yalıtımı yüzünden uygulamaya kapalı: `permitted_paths="/data:/mnt/expand"` →
   `UnsatisfiedLinkError`. Sadece sistem/platform imzalı uygulama veya root erişebilir.

Sonuç: canlı TV için yazılım yolu yok. Gerçek çözüm için platform imzası/root (firmware
riskli) ya da donanım (ekrana bakan kamera/ışık sensörü) gerekir. PQ ile yalnızca
parlaklık alınabilirdi, renk yine alınamazdı.

## v1.16 / v1.17 — parlaklık ve ses
- **v1.16 — Ses+görüntü harmanı:** Görüntü yakalanırken *ve* ses Android'in karıştırıcısından
  geçerken, ışıklar videonun rengini gösterip parlaklığı sese göre oynatır. NOT: Bazı
  oynatıcılar (ör. bu TV'de SmartTube) sesi doğrudan/offload yoldan verdiği için `Visualizer`
  o sesi göremez; o durumda harman devreye girmez, sade renk gösterilir.
- **v1.17 — Video parlaklığı:** `ColorUtils.normalizeToFullBrightness` artık her rengi tam
  parlaklığa çekmiyor; ölçek `min(255/maxC, 1.6)` oldu ve tam siyah {0,0,0} döndürüyor. Yani
  karanlık sahne → kısık ışık, parlak sahne → parlak ışık; renk yine videodan. Sese ihtiyaç
  duymaz, capture çalışan her yerde (SmartTube dahil) çalışır.

## v1.18 / v1.19 — ses modu düzeltmesi (önemli)
Ses modunu besleyen `Visualizer` Android 9+'da **RECORD_AUDIO** ve **MODIFY_AUDIO_SETTINGS**
izinlerini zorunlu kılar. Bu izinler v1.13'te (mikrofon kaldırılırken) yanlışlıkla çıkarılmıştı,
bu yüzden v1.13–v1.17'de ses modu `Visualizer error -3` ile sessizce çalışmıyordu. v1.18 RECORD_AUDIO +
FOREGROUND_SERVICE_MICROPHONE + servis türü `mediaProjection|microphone`'ı, v1.19 ise MODIFY_AUDIO_SETTINGS'i
geri ekledi. Kurulumdan sonra izni ver: `adb shell pm grant com.tvhuesync.app android.permission.RECORD_AUDIO`.
Not: çok kez force-stop, TV'nin global Visualizer oturumunu takabilir (`error -3`); TV'yi yeniden başlatmak temizler.

## v1.20 — otomatik başlatma (intent ile)
MainActivity, `--ez autosync true` ekstrasıyla açılırsa senkronu otomatik başlatıp
hemen arka plana döner (moveTaskToBack), böylece öndeki video uygulaması kalır. Elle
açılışta normal davranır. Tetikleme komutu (ör. TVQuickActions'ın ADB kısayolundan):

    am start -n com.tvhuesync.app/com.tvhuesync.app.MainActivity --ez autosync true

TVQuickActions Pro: "uygulama açılışı" tetikleyicisi (TizenTube / SmartTube) → ADB kısayolu
olarak yukarıdaki komut. Böylece o uygulamalar açılınca Hue senkronu kendiliğinden başlar.

## v1.21 — TV açılınca otomatik başlatma
`BootReceiver`, `BOOT_COMPLETED` (ve QUICKBOOT_POWERON) alır; ~9 sn bekleyip (Wi-Fi/köprü
hazır olsun diye) MainActivity'yi `autosync` ile açar. MainActivity senkronu başlatıp arka
plana döner. Arka planda etkinlik başlatma SYSTEM_ALERT_WINDOW ile mümkün. İzin:
RECEIVE_BOOT_COMPLETED. Yani TV her açıldığında Hue senkronu kendiliğinden başlar; TVQuickActions gerekmez.
