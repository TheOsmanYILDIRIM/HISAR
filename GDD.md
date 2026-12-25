# HİSAR — Oyun Tasarım Belgesi (GDD)

Sürüm: 0.1 | 2026-12-25 | Durum: Tasarım temeli; prototip öncesi

## 1. Oyun kimliği

HİSAR, 2–3 arkadaşın ortak bir merkezi savunduğu, karanlık ortaçağ fantastik atmosferinde geçen, üstten bakışlı 2D roguelite kule savunması ve otomasyon oyunudur. Mindustry'nin üretim/lojistik ve dalga sistemi, Age of Empires'ın gerçekçi görsel dili ve Warhammer Fantasy benzeri fantastik atmosfer ilham kaynaklarıdır; özgün dünya ve varlıklar hedeflenir. Ana eğlence, iyi savunma kombinasyonları tasarlamak, birlikte denemek ve beklenmedik başarısızlıklar karşısında çözüm üretmektir. Küçük kapsam korunur; rekabet ikincil, ilk odak ortak savunmadır.

- Öncelik üç kişilik tasarım; 1–3 kişi destekleme tasarım hedefi, tek kişilik ve iki kişilik denge henüz doğrulanmadı.
- Ortak merkez, ortak ekonomi ve ortak inşa alanı.
- Sonsuz dalgalar; merkez yıkılınca maç biter.
- Her maç farklı harita, rol seçimi, teknoloji açılımları ve düşman bileşimi.

## 2. Temel döngü

Rastgele rol seçenekleri → birlikte takım oluşturma → prosedürel haritada başlangıç → kaynak üretimi, lojistik, savunma tasarımı → düşman dalgası → dalga sonu teknoloji seçimi → sonraki saldırıyı inceleme ve hazırlık → tekrar.

Hazırlık süresi sınırlıdır; bütün oyuncular hazırsa erken başlatılabilir. İnşaat, tamirat ve üretim savaş sırasında da devam eder. Sonraki dalganın saldırı yönleri, düşman türleri ve sayıları hazırlık aşamasında açıkça gösterilir. Dalga bitmeden yeni teknoloji açılmaz.

## 3. Roller ve teknolojiler

- Rol, medeniyet ve mesleğin birleşimidir. Maç başında her oyuncuya rastgele iki rol sunulur; seçenekler birlikte değerlendirilir ve oyuncu birini seçer.
- Her rol kendi kaynak edinme, üretim, fiziksel lojistik, savunma işletimi, geliştirme ve aktif yetenek sistemlerine sahip olur. Tek başına bütün bir cepheyi savunabilmeli; yalnız destek veya üretim rolüne indirgenmemeli.
- İlk önce rollerin bağımsız oynanışı tasarlanacak, sonra ikili/çoklu rol kombinasyonları ve hibrit teknoloji dalları eklenecek.
- Her tur sonunda her oyuncuya üç uygun rastgele teknoloji sunulur ve birini seçer. Açılmış ön koşullar bir dalın devamını uygun havuza ekler; henüz başlanmamış dalların ilk düğümleri de gelmeye devam eder. Seçilmeyen uygun teknolojiler sonraki turlarda tekrar gelebilir.
- Hibrit teknolojiler ilgili roller takımda mevcutsa ve ön koşulları sağlanmışsa çekilebilir. Kullanımları gerekli binaları ve farklı medeniyetlerin ürünlerini gerektirebilir.
- Ortak ve hibrit yapıları herkes; medeniyete özgü yapıları yalnız ilgili rol inşa edebilir.
- Aday roller (kesin kadro değil): insan komutan, cüce mühendis, orman elfi avcı, nekromant, goblin mucit, yüce elf büyücü. Örnek hibritler: komutan+mühendis makineli tüfekli birlik; komutan+avcı vurkaç taktiği uygulayan okçular. Bunlar içerik örnekleridir, uygulanmış mekanikler değildir.
- Altı rol ve ilk prototipte daha az rol önerisi henüz kesin kapsam değildir. Rol tekrarına ilişkin kural açık.

## 4. Harita

Merkez çevresinde dairesel/radyal savunma düzeni; görünür veya inşaatı zorlayan grid yoktur. Binalar serbest koordinat ve açılarda yerleştirilir. Motor arka planda görünmez örnekleme grid'i kullanabilir; oyuncu hareketi ve inşa bununla sınırlanmaz.

Üretim sırası:
1. Tohumdan merkezi yerleşkeyi ve dış düşman giriş noktalarını belirle.
2. Girişlerden merkeze değişken genişlik ve kıvrımlılıkta geçilebilir kanallar ve bağlantılar oluştur.
3. Çok ölçekli noise ile geçilebilir/geçilemez alanları organikleştir; ana erişim güzergâhlarını koru.
4. Biyom, doğal engeller, su, kaynak yatakları ve çevresel yapıları uygun kurallarla yerleştir.
5. Erişilebilir başlangıç alanı, kaynaklar ve saldırı yollarını doğrula; gerekli düzeltmeleri yap.
6. Gerçekçi, kesintisiz arazi dokularıyla görselleştir.

Başlangıçta tek cephe aktiftir; ilerleyen turlarda yeni cepheler açılır. Her açık cephe her tur saldırı almayabilir. Düşman ailelerine özgü giriş noktaları olabilir. Sabit simetri zorunlu değildir. Oyuncu inşaatının güzergâhları değiştirmesi mümkündür; engellerle etkileşim düşman sınıfına bağlıdır. Ortak hareket alanı/flow field ve yerel kaçınma performans için aday teknik çözümlerdir, henüz uygulanmadı.

## 5. Oyuncu ve inşaat

- Mindustry benzeri haritada dolaşan fiziksel oyuncu karakteri; ortak temel işlevler ve role özel aktif yetenekler.
- Ölümde takım arkadaşları diriltebilir veya süre sonunda merkezde otomatik yeniden doğuş.
- Serbest konumlandırılan inşaat planları; karakter yaklaştığında otomatik inşaat başlar.
- Hazırlıkta ücretsiz taşıma ve tam maliyet iadesiyle sökme; savaş sırasında sökme/taşıma kaynak kaybına neden olur.
- Yıkılan yapı enkaz bırakır; daha düşük maliyetle yeniden inşa edilebilir.
- Rol bazlı yapı geliştirme ve çalışma kuralları. Örnek: mühimmat tüketen makineler, ruh enerjisi kullanan savunmalar, canlı yapıların evrimi.
- Maliyet, süre, menzil, sağlık ve diğer sayısal değerler prototipte dengelenecek.

## 6. Ekonomi ve lojistik

- Temel inşaat kaynakları sınırsız ortak sanal depoya doğrudan aktarılır.
- Mühimmat, erzak ve özel ara ürünler fiziksel taşınır ve sınırlı yerel depolarda tutulur.
- Her rolün kendi kaynak çıkarma ve lojistik biçimi vardır; örnek raylı vagon, yük arabası, büyülü aktarım, ölümsüz taşıyıcı. Ortak depolar/aktarım istasyonları farklı ağları birbirine bağlar.
- Üretim girdiler mevcutken sürekli işler; çıkış deposu dolunca durur.
- Mindustry benzeri gelişim: yeni tesisler, tesis geliştirmeleri, genişleme ve yeni üretim zincirleri. Roller farklı üretim zincirleri kullanır; hibrit zincirler medeniyetler arası ürünleri birleştirir.
- Maden tipi kaynakların sonsuz üretimi hedeflenir; üretim tesisleri kapasiteyi belirler. Diğer kaynaklar türüne göre yenilenebilir, yeniden dolabilir veya savaş/üretim yoluyla elde edilebilir. Kesin liste ve yenilenme süreleri açık.
- Örnek kaynaklar: odun yeniden büyür, mana yeniden dolar, cesetler savaşta elde edilir. Bunlar kesin ekonomi tablosu değildir.

## 7. Savaş ve savunma

- Temel derinlik element eşleştirmelerinden değil, birlikte çalışan savunma düzeneklerinden, mimariden, lojistikten, otomasyon ve taktiklerden doğar.
- Birlikler otomatik savaşır; oyuncu davranış, formasyon ve taktikleri özelleştirir. Gelişmiş taktikler teknoloji ağacından açılabilir.
- Birlikler kalıcıdır, hayatta kalanlar sonraki dalgada devam eder; kayıplar yeniden üretilir.
- Örnek kombinasyonlar: ön hat zırh kırma + arka hat ateş desteği; surlarla yönlendirme + mekanik pusu; mühimmat ağı + kuşatma bataryası. Kesin içerikler rol tasarımından sonra belirlenir.

## 8. Düşman ve dalga üretimi

- Sonsuz prosedürel dalga üretimi, Mindustry'nin aile/kademe ve örtüşen saldırı grupları yaklaşımından esinlenir.
- Her düşman ailesi birden çok güç kademesine sahiptir; ilerleyen dalgalarda aileler ve kademeler farklı kombinasyonlarla birlikte saldırır.
- Zorluk artışı sayı, çeşitlilik, yön ve saldırı kombinasyonlarından gelir; mevcut türlere tur bazlı yapay sağlık/hasar çarpanları eklenmez.
- Sınıfa özel hedefleme ve güzergâh: sürü merkeze, kuşatmacı tahkimata, sabotajcı üretime, avcı oyuncuya yönelebilir. Bazıları açık yoldan ilerler, bazıları engelleri yıkar veya aşar.
- Düşmanlar kolay üretilebilir küçük top-down 2D sprite'lar olmalı; karmaşık animasyonlar gerektirmemeli. Düşman teması ve ailelerin kesin listesi henüz seçilmedi.
- Soru 30 ayrıca sorulmadan türetilen uygulama önerisi (onaylı ayrıntı değil): ailelere göre farklı grup yoğunlukları ve zamanlamaları, aynı dalgada birden çok saldırı grubu; önceden bilinen tür/sayı/yön bilgisiyle uyumlu.

## 9. Görsel dil

Tamamen 2D, doğrudan tepeden görünüş (izometrik değil). Age of Empires benzeri gerçekçi, ayrıntılı yüzey dokuları; basit geometri, küçük ölçekte okunabilir silüetler. Karanlık ortaçağ fantastik atmosferi. Yapılar ve birlikler 2D sprite; önceden render edilmiş basit geometriler aday varlık üretim yöntemi. Doğal çimen, taş, toprak, ahşap ve metal dokuları; görsel grid çizgileri yok. Çok sayıda eş zamanlı düşmana uygun minimal animasyon ve efektler.

## 10. İlk prototip sınırları ve açık işler

İlk demo için önerilen sıra (kesin içerik kapsamı henüz onaylanmadı):
1. Tohumlu harita üretimi, merkez, girişler, doğal geçilebilir alanlar ve doğrulama.
2. Oyuncu hareketi, serbest yapı planı, çakışma ve inşaat.
3. Temel otomatik üretim, fiziksel teslimat, savunma ve düşman dalgaları.
4. Bir rolün bağımsız oynanabilir dikey dilimi; sonra farklı roller ve hibrit teknoloji.
5. 2–3 oyunculu test, dengeleme ve görsel iyileştirme.

Motor, platform, ağ mimarisi, kesin rol/düşman kadrosu, sayısal denge, hazırlık süresi, kesin kaynak reçeteleri ve ilk demo teslim kapsamı açıktır. Önceki kararlardan doğal olarak çıkan ayrıntılar için yeni gereksiz soru üretilmez; gerçek tasarım ayrımları sorulur. GDD geliştirme ilerledikçe güncellenir.

## 11. Karar geçmişi (son geçerli seçimler)

| No | Karar |
|---|---|
| 1 | A — fiziksel karakter |
| 2 | D — ortak temel işlevler, role özgü aktif yetenek |
| 3 | E — rol bazlı kaynak toplama |
| 4 | C+D — rol bazlı hibrit lojistik |
| 5 | B — savaş sırasında inşaat/üretim/tamir |
| 6 | D — sınıfa özgü düşman hedefleme |
| 7 | E — takım diriltmesi veya otomatik yeniden doğma |
| 8 | D — süreli hazırlık, herkes hazırsa erken başlatma |
| 9 | A + ön koşullu ağaç — üç rastgele uygun seçenekten birini seçme |
| 10 | A — gelecek saldırı yönü, tür ve sayısı bilinir |
| 11 | D — sınıfa özgü güzergâh |
| 12 | D — otomatik birlikler, özelleştirilebilir taktik |
| 13 | A — kalıcı birlik |
| 14 | D — rol bazlı savunma işletimi |
| 15 | E — rol bazlı geliştirme |
| 16 | D (B yerine) — hazırlıkta ücretsiz taşıma ve tam iade |
| 17 | A — sonsuz dalgalar |
| 18 | C — çeşitlilik ve sayıyla artan zorluk |
| 19 | D — düşman aileleri ve kademeleri |
| 20 | A + tür bazlı yenilenme — sonsuz madenler, farklı kaynak davranışları |
| 21 | E — çeşitli ekonomik gelişim yöntemleri |
| 22 | E — rol bazlı ve hibrit üretim zincirleri |
| 23 | D (E yerine) — ortak/hibrit yapıları herkes inşa eder |
| 24 | E — bağlantılı rol lojistiği |
| 25 | D — plan ve yakınlıkla otomatik inşaat |
| 26 | E — sınırsız ortak temel stok, sınırlı yerel fiziksel stok |
| 27 | A — girdiler varken sürekli üretim |
| 28 | C — enkaz ve indirimli yeniden inşa |
| 29 | E — açılan cepheler ve aileye özgü girişler |
| 30 | Doğrudan seçilmedi; mevcut kararlardan türetilen öneri, bkz. 8 |
