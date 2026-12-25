# HİSAR — Blazium motor deneyi

Bu ayrı prototip GDD'yi veya ana dalı değiştirmez. Tek oyunculu, 2D, low-poly savunma döngüsünü sınar; sabit kule noktaları ve tek kaynak yalnız bu deney için seçilmiştir.

## Oyna
Blazium editöründe project.godot dosyasını aç ve F6/F5 ile çalıştır. + noktalarına dokun/tıkla (25 altın), saldırıyı başlat. Kuleler otomatik ateş eder; savaş sırasında da inşa edebilirsin. Yeniden düğmesi oyunu sıfırlar.

## Doğrulama
Motor CI commit: dd072e2ea678913ecc9615378b3c7d9ec79efad7 (Godot 4.8 tabanı).
- Kaynak ve Linux release için --headless -- --smoke: HISAR_SMOKE_PASS wave=2 hp=100 kills=10 gold=55 ve HISAR_LOSS_PASS.
- Yerel OpenGL/llvmpipe render ve ekran görüntüsü incelendi.
- Web export üretildi, tarayıcı ve Android cihaz testi yapılmadı.
- Yetkili yerel MCP ile initialize, tools/list, proje sorgusu ve script validation yapıldı. Kimlik bilgileri depoda yok.
- Export preset dosyasında çevrimdışı VM şablon yolları kullanılıyor. Farklı kurulumda kendi eş sürüm şablon yollarını belirt.
- Bu bir motor deneyi, tam GDD uygulaması değildir. Gerçek oyuncu testi bekleniyor.
