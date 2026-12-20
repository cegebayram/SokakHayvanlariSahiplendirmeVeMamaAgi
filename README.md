# Sokak Hayvanları Sahiplendirme ve Mama Noktası Ağı

Bu proje, MBP203 Veri Tabanı dersi dönem sonu projesi için hazırlanmıştır.
Çalışma MySQL, MAMP ve PHP ortamına göre düzenlenmiştir.

## Ekip üyeleri ve iş bölümü

- Ada Mısırlı (%33) - Veri tabanı tasarımı, normalizasyon, tablo oluşturma,
  örnek veriler, ER diyagramı, PHP arayüzü, ekran görüntüleri ve arayüz
  entegrasyon kontrolleri
- Can Ege Bayram (%33) - 10 stored procedure, 7 trigger, veri doğrulama
  kuralları ve otomatik aşı uyarısı
- Metehan Kevgir (%33) - View, index, kullanıcı yetkilendirmesi, birleşik
  kurulum dosyası, veri tabanı yedeği ve son entegrasyon

> GitHub durum notu: Ada ve Metehan kendi dosyalarını yüklemiştir. Can'ın
> `database/03_procedures.sql` ve `database/04_triggers.sql` dosyalarını kendi
> hesabından yüklemesi beklenmektedir. Bu iki dosya eklendikten sonra bu not
> kaldırılabilir.

## Senaryo

Sistem; sokak hayvanlarının temel bilgilerini, gönüllüleri, mama noktalarını,
besleme kayıtlarını, aşı geçmişini ve sahiplenme başvurularını saklar. Sonraki
aşı tarihi geçmiş bir kayıt eklendiğinde veya güncellendiğinde trigger, uyarı
tablosuna otomatik kayıt ekler.

## ER diyagramı

ER diyagramı gerçek SQL şemasıyla uyumlu olarak hazırlanmıştır. Düzenlenebilir
kaynak ve PNG çıktısı aşağıdaki dosyalardadır:

- `docs/er-diyagrami.drawio`
- `docs/er-diyagrami.png`

Diyagramda dokuz tablonun sütunları ve veri tipleri, PK/FK işaretleri, sekiz
1:N bağlantı ve iki M:N ara tablosu Crow's Foot gösterimiyle yer alır.

## Veri tabanı yapısı

Veri tabanında dokuz tablo bulunmaktadır:

1. `hayvan_turleri`
2. `hayvanlar`
3. `gonulluler`
4. `mama_noktalari`
5. `besleme_kayitlari`
6. `asilar`
7. `hayvan_asilari`
8. `sahiplenme_basvurulari`
9. `asi_uyarilari`

`hayvan_turleri` ile `hayvanlar` arasında 1:N ilişki vardır.
`hayvanlar` ile `asilar` arasındaki M:N ilişki `hayvan_asilari` ile;
`gonulluler` ile `mama_noktalari` arasındaki M:N ilişki ise
`besleme_kayitlari` ile çözülmüştür.

## Normalizasyon

Örnek başlangıç kaydı şu şekilde düşünülebilir:

`HayvanID, HayvanAdi, TurAdi, AsiID, AsiAdi, UygulamaTarihi, SonrakiAsiTarihi`

### 1NF

Bir hayvanın aşıları aynı hücrede liste olarak tutulmaz. Her aşı uygulaması
ayrı satır olur ve bütün alanlar tek değer içerir. Örneğin birden fazla uygun
hayvan türü, `asilar` tablosunda tek bir liste alanında tutulmaz. Uygulanan
hayvanın türüne ilişkiler üzerinden ulaşılır.

### 2NF

Aşı uygulamasının ayırt edici alanları `HayvanID`, `AsiID` ve
`UygulamaTarihi` olarak düşünüldüğünde, `HayvanAdi` yalnızca `HayvanID`'ye;
`AsiAdi` ise yalnızca `AsiID`'ye bağlıdır. Bu kısmi bağımlılıklar kaldırılarak
bilgiler `hayvanlar`, `asilar` ve `hayvan_asilari` tablolarına ayrılmıştır.

### 3NF

`TurAdi`, doğrudan hayvan kaydının anahtarına değil `TurID` alanına bağlıdır.
Bu nedenle tür bilgileri `hayvan_turleri` tablosunda tutulmuş, `hayvanlar`
tablosuna yalnızca `tur_id` yabancı anahtarı eklenmiştir. Uyarı tablosunda
hayvan bilgisi tekrar edilmemiş; ilgili hayvana `hayvan_asilari` üzerinden
ulaşılması sağlanmıştır. Böylece anahtar olmayan alanların başka anahtar
olmayan alanlara bağımlı olması engellenmiştir.

## Dosyalar

- `database/01_schema.sql`: Veri tabanı ve dokuz tablonun yapısı
- `database/02_data.sql`: Tamamen kurgusal örnek kayıtlar
- `database/03_procedures.sql`: Toplam 10 stored procedure (5 arayüz + 5 ek işlem)
- `database/04_triggers.sql`: 7 veri doğrulama ve otomasyon trigger'ı
- `database/05_views_indexes.sql`: 2 view ve 2 index
- `database/06_users.sql`: Sınırlı yetkili `sokak_app` kullanıcısı
- `database/kurulum_tek_sorgu.sql`: 01-06 dosyalarının tek dosyada birleşimi
- `database/backup.sql`: MySQL'den alınmış tam veritabanı yedeği
- `docs/er-diyagrami.drawio`: Düzenlenebilir ER diyagramı
- `docs/er-diyagrami.png`: ER diyagramının görsel çıktısı
- `docs/normalizasyon-kontrolu.md`: 1NF, 2NF ve 3NF kontrolü
- `docs/ekran-goruntuleri/`: Çalışan arayüzün gerçek ekran görüntüleri
- `app/index.php`: Arayüz ve form işlemleri
- `app/ProcedureRepository.php`: Yalnızca stored procedure çağrıları
- `app/config.php`: PDO bağlantı ayarları
- `app/style.css`: Arayüz görünümü

## Örnek veriler

Ana tablolarda en az 10 kayıt bulunmaktadır. Aşı kayıtlarında hem tarihi
geçmiş hem de gelecekte olan örnekler vardır. `asi_uyarilari` tablosundaki
örnek kayıtlar, trigger'ın ürettiği uyarıların biçimini gösterir.

Bütün adlar, telefonlar, e-posta adresleri, klinikler ve konum kayıtları örnek
amaçlı ve kurgusaldır.

## Test edilen MAMP ortamı

Veri tabanı ve arayüz 16-17 Aralık 2026 tarihlerinde aşağıdaki yerel ortamda
çalıştırılmıştır:

- MAMP konumu: `C:\MAMP`
- Apache: 2.4.33, port 80
- MySQL: 5.7.24, port 3306
- PHP: 8.5.12
- phpMyAdmin: 5.2.2, `http://localhost/phpMyAdmin5/`
- Veri tabanı: `sokak_hayvanlari_agi`
- Arayüz test adresi: `http://127.0.0.1:8080/`

Apache ve MySQL servisleri başlatılmış, phpMyAdmin erişimi doğrulanmış,
`01_schema.sql` ve `02_data.sql` sırasıyla hatasız çalıştırılmıştır. Dokuz
tablo, dokuz Primary Key, sekiz Foreign Key ve örnek kayıtlar gerçek MySQL
sunucusunda kontrol edilmiştir. Beş procedure, arayüzdeki dört listeleme
işlemi ve parametreli başvuru formu gerçek MySQL üzerinde test edilmiştir.

## Yeniden kurulum

1. MAMP uygulamasını açın ve Apache ile MySQL sunucularını başlatın.
2. phpMyAdmin'i açın.
3. İçe Aktar bölümünden ilk olarak `database/01_schema.sql` dosyasını çalıştırın.
4. Hata yoksa `database/02_data.sql` dosyasını çalıştırın.
5. Ardından `database/03_procedures.sql` dosyasını çalıştırın.
6. `04_triggers.sql`, `05_views_indexes.sql` ve `06_users.sql` dosyalarını sırayla
   çalıştırın. `06` için root kullanıcısı gerekir.
7. Sol menüden `sokak_hayvanlari_agi` veri tabanını seçin.
8. Dokuz tablonun ve iki view'ın oluştuğunu ve örnek kayıtların geldiğini kontrol edin.

Alternatif olarak boş kurulumda yalnızca `database/kurulum_tek_sorgu.sql`
dosyası çalıştırılabilir.

Proje ana klasöründeyken arayüzü başlatmak için:

```powershell
C:\MAMP\bin\php\php8.5.12\php.exe -c C:\MAMP\conf\php8.5.12\php.ini -S 127.0.0.1:8080 -t app
```

Daha sonra tarayıcıdan `http://127.0.0.1:8080/` adresini açın. Arayüz
varsayılan olarak `06_users.sql` ile oluşan `sokak_app` kullanıcısıyla bağlanır;
bu yüzden `06` çalıştırılmadan açılmaz. `DB_USER` ve `DB_PASSWORD` ortam
değişkenleriyle başka bir kullanıcı seçilebilir.

Varsayılan port 3306'dır. macOS MAMP'te MySQL genellikle 8889 portundadır; bu
durumda `DB_PORT` ortam değişkeni veya `app/config.php` içindeki port
değiştirilmelidir.

Dosyaları ikinci kez çalıştırmadan önce mevcut kayıtların durumunu kontrol
edin. `02_data.sql` sabit örnek kimlikleri kullandığı için ikinci çalıştırmada
tekrarlanan anahtar hatası vermesi normaldir.

## Basit kontrol sorguları

```sql
USE sokak_hayvanlari_agi;

SHOW TABLES;

SELECT COUNT(*) AS hayvan_sayisi FROM hayvanlar;
SELECT COUNT(*) AS gonullu_sayisi FROM gonulluler;
SELECT COUNT(*) AS mama_noktasi_sayisi FROM mama_noktalari;

SELECT
    h.hayvan_adi,
    a.asi_adi,
    ha.sonraki_asi_tarihi
FROM hayvan_asilari AS ha
INNER JOIN hayvanlar AS h ON h.hayvan_id = ha.hayvan_id
INNER JOIN asilar AS a ON a.asi_id = ha.asi_id
WHERE ha.sonraki_asi_tarihi < CURDATE()
ORDER BY ha.sonraki_asi_tarihi;
```

## Stored procedure listesi

Toplam 10 procedure bulunur. İlk beş procedure mevcut PHP arayüzü tarafından kullanılır; sonraki beş procedure proje gereksinimleri için eklenmiştir.

| Procedure | Parametre | Görevi |
| --- | --- | --- |
| `sp_hayvanlari_listele` | Yok | Hayvanları tür bilgisiyle listeler. |
| `sp_gonulluleri_listele` | Yok | Gönüllüleri ve aktiflik durumunu listeler. |
| `sp_mama_noktalarini_listele` | Yok | Aktif mama noktalarını öncelik sırasıyla listeler. |
| `sp_asi_uyarilarini_listele` | Yok | Aşı uyarılarını hayvan ve aşı bilgisiyle listeler. |
| `sp_sahiplenme_basvurusu_ekle` | 7 giriş parametresi | Transaction içinde başvuru ekler ve hayvan durumunu günceller. |
| `sp_hayvanlari_durumuna_gore_listele` | 1 | Hayvanları sahiplendirme durumuna göre filtreler; alt sorguyla başvuru sayısını verir. |
| `sp_gonullu_besleme_ozeti` | 1 | LEFT JOIN, GROUP BY, HAVING, SUM ve COUNT ile gönüllü besleme özetini verir. |
| `sp_besleme_kaydi_ekle` | 5 | Transaction içinde besleme kaydı ekler ve mama noktasının kontrol zamanını günceller. |
| `sp_basvuru_durumunu_guncelle` | 2 | Başvuru durumunu ve gerekiyorsa hayvanın sahiplendirme durumunu günceller. |
| `sp_bekleyen_basvuruyu_sil` | 1 | Yalnızca beklemedeki başvuruyu siler; başka aktif başvuru yoksa hayvanı yeniden uygun yapar. |

Gereksinim kontrolü: 10 procedure; 4 parametresiz ve 6 parametreli; INNER JOIN, LEFT JOIN, GROUP BY, HAVING, toplama fonksiyonları, alt sorgu, INSERT, UPDATE, DELETE ve transaction kullanımı mevcuttur.

## Trigger listesi

`database/04_triggers.sql` içinde yedi trigger vardır:

| Trigger | Zaman / olay | Görevi |
| --- | --- | --- |
| `trg_hayvan_asisi_bi` | BEFORE INSERT | Sonraki aşı tarihinin uygulama tarihinden önce olmasını engeller. |
| `trg_hayvan_asisi_ai` | AFTER INSERT | Eklenen aşının tarihi geçmişse `asi_uyarilari` tablosuna otomatik uyarı ekler. |
| `trg_hayvan_asisi_bu` | BEFORE UPDATE | Aşı tarihi güncellenirken tarih tutarlılığını doğrular. |
| `trg_hayvan_asisi_au` | AFTER UPDATE | Sonraki aşı tarihi geçmiş bir tarihe değişirse uyarı açar; ileri alınırsa açık uyarıyı kapatır. |
| `trg_besleme_bi` | BEFORE INSERT | Mama miktarını ve su bilgisini doğrular. |
| `trg_besleme_bd` | BEFORE DELETE | İleri tarihli besleme kaydının silinmesini engeller. |
| `trg_besleme_ad` | AFTER DELETE | Silme sonrası mama noktasının son kontrol tarihini kalan kayıtlardan hesaplar. |

Böylece BEFORE ve AFTER zamanlamaları ile INSERT, UPDATE ve DELETE olayları kapsanır.

## View ve index açıklamaları

| View | Görevi |
| --- | --- |
| `vw_sahiplendirilebilir_hayvanlar` | Durumu `Uygun` veya `Basvuru Var` olan hayvanları türüyle gösterir. |
| `vw_geciken_asilar` | Aşı tarihi geçen hayvanları ve kaç gün geciktiğini gösterir. |

| Index | Tablo ve sütun | Seçilme nedeni |
| --- | --- | --- |
| `idx_sonraki_asi_tarihi` | `hayvan_asilari.sonraki_asi_tarihi` | Geciken aşılar `sonraki_asi_tarihi < CURDATE()` koşuluyla aranır. |
| `idx_sahiplendirme_durumu` | `hayvanlar.sahiplendirme_durumu` | Hayvanlar sık sık sahiplendirme durumuna göre filtrelenir. |

Primary Key, UNIQUE ve Foreign Key sütunlarında index zaten bulunduğu için bu
sütunlara yeniden index eklenmemiştir. Index aramayı hızlandırır, ancak ekleme ve
güncellemede ek iş çıkarır. Örnek veriler az olduğundan hız farkı hissedilmez;
kullanım `EXPLAIN` ile görülebilir:

```sql
EXPLAIN SELECT * FROM hayvan_asilari WHERE sonraki_asi_tarihi < '2026-06-01';
EXPLAIN SELECT * FROM hayvanlar WHERE sahiplendirme_durumu = 'Tedavide';
```

## Yetkilendirme

`06_users.sql`, `sokak_app` kullanıcısını oluşturur. Bu kullanıcı:

- `EXECUTE` yetkisiyle stored procedure'leri çalıştırabilir.
- `SELECT` yetkisiyle yalnızca iki view'ı okuyabilir.
- Tablolarda doğrudan SELECT, INSERT, UPDATE, DELETE veya DROP yapamaz.

Procedure'ler, onları oluşturan kullanıcının yetkisiyle çalışır (`SQL SECURITY
DEFINER`). Bu sayede arayüz tablo yetkisi olmadan procedure üzerinden kayıt
ekleyebilir. Dosyadaki şifre yalnızca yerel ders projesi içindir.

## Arayüz ekran görüntüleri

Arayüz, tablolara doğrudan sorgu göndermez; yalnızca 5 stored procedure çağırır.
Gerçek çalışan uygulamadan alınan görüntüler:

![Arayüz ana sayfa](docs/ekran-goruntuleri/arayuz-ana-sayfa.png)

![Sahiplenme başvuru formu](docs/ekran-goruntuleri/sahiplenme-basvuru-formu.png)

## Entegrasyon testi ve yedek

Son sürüm 19 Aralık 2026'da, MAMP'ten ayrı bir MySQL 5.7.24 sunucusunda test
edilmiştir.

Aynı gün macOS üzerindeki MAMP'te de (MySQL 8.0.44, port 8889) denenmiştir:

- `kurulum_tek_sorgu.sql` ile 9 tablo, 10 procedure, 7 trigger, 2 view, 2 index ve
  `sokak_app` kullanıcısı oluştu.
- Geciken aşı trigger'ı ve mama miktarı kontrolü çalıştı.
- Arayüz `sokak_app` ile açıldı; geçerli başvuruyu kaydetti, uygun olmayan hayvan
  için hata gösterdi. Test kaydı silindi.

Ayrı MySQL 5.7.24 sunucusundaki test sonuçları:

- `01`-`06` dosyaları boş sunucuda sırayla hatasız çalıştı. `kurulum_tek_sorgu.sql`
  aynı sonucu verdi: 9 tablo, 10 procedure, 7 trigger, 2 view, 2 index.
- `EXPLAIN` çıktısında iki index'in de kullanıldığı görüldü.
- `sokak_app` procedure çalıştırabildi ve view okuyabildi; tabloda SELECT, DELETE
  ve DROP denemeleri reddedildi.
- Arayüz `sokak_app` ile açıldı, listeleri gösterdi ve başvuru kaydetti.
- Hatalı başvuruda hata mesajı gösterildi ve listeler ekranda kaldı.
- `database/backup.sql`, `mysqldump` ile routines, triggers ve events seçenekleri
  kullanılarak yeniden alındı, silinen veri tabanına geri yüklendi ve doğrulandı.
  Yedek MySQL kullanıcılarını içermez; geri yüklemeden sonra kullanıcı yoksa
  `06_users.sql` çalıştırılmalıdır.

## Kullanılan yapay zekâ aracı

OpenAI Codex; yerel klasör yapısı, PHP arayüzü, test otomasyonu ve README
düzenlemesinde kullanılmıştır. Anthropic Claude; view, index ve yetkilendirme
dosyalarının hazırlanmasında kullanılmıştır.

## Görev durumu

### Ada Mısırlı

- [x] 9 tablodan oluşan veri tabanı şeması ve tablo ilişkileri hazırlandı.
- [x] Primary Key, Foreign Key, 1:N ve M:N ilişkileri oluşturuldu.
- [x] Örnek veriler eklendi ve veri bütünlüğü kontrol edildi.
- [x] Normalizasyon kontrolü yapıldı; 1NF, 2NF ve 3NF açıklamaları hazırlandı.
- [x] ER diyagramının düzenlenebilir kaynağı ve PNG çıktısı eklendi.
- [x] 5 stored procedure çağıran PHP arayüzü ve parametreli başvuru formu hazırlandı.
- [x] Arayüz ekran görüntüleri eklendi.
- [x] Arayüz entegrasyon kontrolleri tamamlandı.

### Can Ege Bayram

- [ ] 10 stored procedure dosyası kendi hesabından GitHub'a eklenecek.
- [ ] JOIN, GROUP BY, HAVING, toplama fonksiyonları ve alt sorgu kontrol edilecek.
- [ ] INSERT, UPDATE, DELETE ve transaction işlemleri kontrol edilecek.
- [ ] 7 trigger dosyası kendi hesabından GitHub'a eklenecek.
- [ ] Tarihi geçen aşı için otomatik `asi_uyarilari` kaydı kontrol edilecek.
- [x] Procedure ve trigger açıklamaları README'ye işlendi.
- [ ] Can'ın commitlerinden sonra MAMP üzerinde son kontrol yapılacak.

### Metehan Kevgir

- [x] 2 view ve 2 index oluşturuldu, gerekçeleri yazıldı.
- [x] Sınırlı yetkili kullanıcı ve GRANT komutları hazırlandı.
- [x] Arayüz sınırlı kullanıcıyla test edildi.
- [x] `01`-`06` dosyaları boş veri tabanında sırayla çalıştırıldı.
- [x] `backup.sql` yeniden alındı.
- [x] MAMP üzerinde son test yapıldı.

### Son ortak kontrol

- [x] Arayüz 5 procedure çağırıyor ve doğrudan tablo sorgusu göndermiyor.
- [x] Ekran görüntüleri son arayüz sürümüyle uyumlu.
- [ ] Bütün ekip üyeleri kodu sunumda açıklayabiliyor.
- [ ] Her ekip üyesi kendi GitHub hesabıyla commit yaptı.
