# SWENZ Client (Minecraft 1.20.1, Fabric)

> Durum: Bu kod henüz derlenmedi ve oyunda test edilmedi. İlk derleme GitHub Actions'ta yapılacak.

## Derleme (GitHub)
1. `SWENZ-Client.zip` dosyasını indir ve klasöre çıkart.
2. GitHub'da yeni bir depo aç. "uploading an existing file" bağlantısına tıkla ve klasörün **içindekileri**
   (ZIP'in kendisini değil) sürükleyip "Commit changes" de.
3. `.github/workflows/build.yml` depoda yoksa (gizli klasörler bazen yüklenmez):
   "Add file > Create new file", ad olarak `.github/workflows/build.yml` yaz, içeriği yapıştır, kaydet.
4. **Actions** sekmesine gir, `build` işinin yeşil olmasını bekle (ilk sefer birkaç dakika sürebilir).
5. Tamamlanan çalışmayı aç, en altta **Artifacts > SWENZ-JAR** dosyasını indir ve ZIP'ini çıkart.
6. JAR'ı ve Fabric API'yi (1.20.1) `.minecraft/mods` klasörüne koy (Fabric Loader 0.15+ kurulu olmalı).

Derleme kırmızı olursa `./gradlew build` adımındaki hata satırlarını kopyalayıp gönder.

## Kontroller
| Tuş | İşlev |
|---|---|
| Sağ Shift | Menü |
| Sağ Ctrl | HUD düzenleyici |
| C (basılı) | Zoom (Zoom modülü açıkken) |

Menüde sol tık modülü aç/kapatır, sağ tık yalnızca ayarlarını gösterir. Yazmaya başlayınca arama yapılır.
Bu üç tuş Minecraft'ın Kontroller ekranından, modül tuşları ise modülün ayar panelinden değiştirilir.
Ayarlar `config/swenz/config.json` dosyasında saklanır. Modüller varsayılan olarak kapalıdır.

## Bilinen sınırlar
- `gradlew`, ikili `gradle-wrapper.jar` yerine Gradle 8.7'yi kendisi indiren bir betiktir.
- "Motion Settings" hareket bulanıklığı değildir: sallanma, FOV ve bozulma efektlerini ayarlar.
- Scoreboard: yalnızca gizleme, boyut ve dikey konum.
- Saydamlık, Armor HUD'daki eşya ikonlarını etkilemez.
- Aynı işi yapan istekler tek modülde birleştirildi (ör. FPS Counter = FPS Display, Potion HUD = Potion Effects).
- Feather Client'ın tüm özellikleri yoktur; kodu veya görselleri kullanılmamıştır.
- FPS Optimizer/Chunk gibi modüller oyun ayarlarını geçici değiştirir; oyun çökerse eski değerler geri gelmeyebilir.
- Sunucu kuralları farklıdır: Hitbox, Target HUD, Fullbright, Zoom gibi özellikleri kullanmadan önce kontrol et.
