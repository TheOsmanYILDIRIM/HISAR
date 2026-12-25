# HİSAR

**Durum: Askıya alındı — 25 Aralık 2026.** Proje silinmedi; mevcut tasarım korunuyor. Yeni oyun fikri sıfırdan, ayrı olarak değerlendirilecek.

## Korunan kaynaklar

- [GDD v0.1](GDD.md): İlk 29 kesin tasarım kararı, karar geçmişi, harita, roller, ekonomi, otomasyon, savunma, dalgalar ve açık konular. 30. soru yanıtlanmadı; öneri olarak belgelenmiştir.
- [İlk HTML prototipi](HISAR-demo.html): Kullanıcıya teslim edilen orijinal tek dosyalık demo, değişiklik yapılmadan saklandı. Yerel tarayıcıda açılabilir; çalışacağı garanti edilmez.
- Demo SHA-256: `58281d7165d578391d2cb54c44cf1818c7dfb3eadb992d73ac8a6520a11e18b2`.

## GDD sonrasındaki kararlar ve öneriler

**Onaylanan:** Görsel ve oyun dünyası tamamen 2D, low-poly tarzında olacak. GDD'nin önceki gerçekçi doku/görsel önerilerinden farklı olan bu son karar önceliklidir. Gerçek zamanlı 3D ve 2.5D tercih edilmedi. İlk eğlence testi HTML ile istendi.

**Teknoloji önerileri (onaylanmadı):** Godot 4.x + typed GDScript; yalnız ölçümle gerekli görülürse Rust/C++ GDExtension. Alternatif: Java/libGDX. Android ve PC, Compatibility/OpenGL ES, MultiMeshInstance2D, FastNoiseLite, Marching Squares, çoklu flow field, spatial hash, sabit simülasyon adımı, veri odaklı simülasyon, JSON içerik, ENet/UDP host-authoritative ve ilk aşamada yerel Wi-Fi önerildi. GUT/headless Godot ve GitHub Actions da adaydır. 60 FPS, 2.000+ birlik, 500+ yapı ve 20 Hz simülasyon yalnız hedef olarak konuşuldu; ölçülmüş performans değildir. Motor seçimi kesinleşmedi.

## İlk demo ve kullanıcı geri bildirimi

HTML prototipi üç rol arasında tek oyunculu geçiş, prosedürel harita, serbest inşaat, üretim/ikmal, kalıcı birlikler, dalgalar ve geçici teknoloji seçimleri içeren bir denemeydi. Gerçek multiplayer uygulanmadı. Önceki teslimde bazı tarayıcı testlerinin geçtiği bildirildi; bu, gerçek cihazda oynanabilirliği kanıtlamadı. Kullanıcı demodan hiçbir şey oynayamadığını bildirdi. Bu sorunun kök nedeni doğrulanmadı; demo kabul edilmedi.

Kullanıcı, başlangıçtaki küçük oyun hedefinden uzaklaşıldığını ve tasarımın aşırı karmaşık hale geldiğini belirtti. Asistanın sunduğu sadeleştirme taslağı (üç basit sınıf, kısa üretim zincirleri, ortak lojistik, otomatik savaş, 3–4 kaynak, 6 yapı, 4 düşman türü, bakım/erzak ve hibrit ağaçların kaldırılması) kullanıcı tarafından uygun bulunmadı. Bu taslak GDD'ye uygulanmadı ve yeni tasarım kararı değildir.

## Yeniden ele alınırsa

Mevcut tasarım kararları silinmeden, ilk hedefin küçük kapsamlı ve birlikte eğlenceli bir oyun olduğu hatırlanmalı. Önce tek bir anlaşılır temel mekanik gerçek oyuncuyla test edilmeli. Oynanabilirlik doğrulanmadan daha fazla sistem eklenmemeli. Bu proje için kullanıcı yeniden başlatma talimatı vermedikçe geliştirme yapılmayacak.
