-- Tamamen kurgusal ornek veriler
-- 01_schema.sql dosyasindan sonra calistirilmalidir.

USE sokak_hayvanlari_agi;

INSERT INTO hayvan_turleri (tur_id, tur_adi, aciklama) VALUES
    (1, 'Kedi', 'Sokakta yasayan veya gecici bakimdaki kediler'),
    (2, 'Kopek', 'Sokakta yasayan veya gecici bakimdaki kopekler'),
    (3, 'Kus', 'Yarali ya da bakima ihtiyaci olan kuslar'),
    (4, 'Tavsan', 'Terk edilmis evcil tavsanlar'),
    (5, 'Kirpi', 'Tedaviye ihtiyaci olan kirpiler'),
    (6, 'Kaplumbaga', 'Koruma altina alinan kaplumbagalar'),
    (7, 'Keci', 'Kirsal bolgede bulunan keciler'),
    (8, 'Esek', 'Bakima ihtiyaci olan esekler'),
    (9, 'At', 'Gecici bakima alinan atlar'),
    (10, 'Diger', 'Listede bulunmayan hayvan turleri');

INSERT INTO hayvanlar
    (hayvan_id, tur_id, hayvan_adi, cinsiyet, tahmini_dogum_tarihi,
     renk, saglik_durumu, bulundugu_bolge, sahiplendirme_durumu, kayit_tarihi)
VALUES
    (1, 1, 'Pamuk', 'Disi', '2023-04-10', 'Beyaz', 'Genel durumu iyi', 'Bornova Buyukpark', 'Uygun', '2026-01-12'),
    (2, 2, 'Karabas', 'Erkek', '2021-06-15', 'Siyah', 'Genel durumu iyi', 'Buca Hasanağa Bahcesi', 'Uygun', '2026-01-18'),
    (3, 1, 'Tekir', 'Erkek', '2024-02-01', 'Tekir', 'Kontrol altinda', 'Karsiyaka Iskele', 'Tedavide', '2026-02-05'),
    (4, 2, 'Zeytin', 'Disi', '2022-09-20', 'Kahverengi', 'Genel durumu iyi', 'Konak Kulturpark', 'Basvuru Var', '2026-02-11'),
    (5, 1, 'Boncuk', 'Disi', '2023-11-12', 'Siyah beyaz', 'Genel durumu iyi', 'Bayrakli Sahil', 'Uygun', '2026-03-02'),
    (6, 2, 'Duman', 'Erkek', '2020-05-08', 'Gri', 'Eklem kontrolu gerekiyor', 'Gaziemir Sevgi Yolu', 'Tedavide', '2026-03-16'),
    (7, 1, 'Minnos', 'Disi', '2025-01-15', 'Sarman', 'Genel durumu iyi', 'Balçova Inciralti', 'Uygun', '2026-04-07'),
    (8, 2, 'Cesur', 'Erkek', '2022-03-23', 'Acik kahverengi', 'Genel durumu iyi', 'Narlidere Sahil', 'Uygun', '2026-04-18'),
    (9, 1, 'Gece', 'Bilinmiyor', '2024-07-01', 'Siyah', 'Goz tedavisi suruyor', 'Cigli Kent Hastanesi Cevresi', 'Tedavide', '2026-05-09'),
    (10, 2, 'Tarçin', 'Disi', '2023-08-30', 'Tarçin rengi', 'Genel durumu iyi', 'Guzelbahce Meydan', 'Sahiplendirildi', '2026-05-22');

INSERT INTO gonulluler
    (gonullu_id, ad, soyad, telefon, eposta, katilim_tarihi, aktif_mi)
VALUES
    (1, 'Ayse', 'Yilmaz', '05000000001', 'ayse.yilmaz@example.com', '2025-09-01', 1),
    (2, 'Mehmet', 'Kaya', '05000000002', 'mehmet.kaya@example.com', '2025-09-15', 1),
    (3, 'Elif', 'Demir', '05000000003', 'elif.demir@example.com', '2025-10-03', 1),
    (4, 'Can', 'Aydin', '05000000004', 'can.aydin@example.com', '2025-10-22', 1),
    (5, 'Selin', 'Arslan', '05000000005', 'selin.arslan@example.com', '2025-11-08', 1),
    (6, 'Mert', 'Celik', '05000000006', 'mert.celik@example.com', '2025-11-19', 1),
    (7, 'Derya', 'Sahin', '05000000007', 'derya.sahin@example.com', '2025-12-02', 1),
    (8, 'Burak', 'Koc', '05000000008', 'burak.koc@example.com', '2025-12-18', 1),
    (9, 'Ece', 'Acar', '05000000009', 'ece.acar@example.com', '2026-01-10', 1),
    (10, 'Okan', 'Polat', '05000000010', 'okan.polat@example.com', '2026-01-27', 0);

INSERT INTO mama_noktalari
    (nokta_id, nokta_adi, ilce, adres, enlem, boylam,
     mama_durumu, son_kontrol_tarihi, aktif_mi)
VALUES
    (1, 'Buyukpark Girisi', 'Bornova', 'Kazim Dirik Mahallesi Buyukpark girisi', 38.462300, 27.216900, 'Yeterli', '2026-12-12 10:00:00', 1),
    (2, 'Hasanaga Kuzey Kapi', 'Buca', 'Adatepe Mahallesi park kuzey kapisi', 38.386000, 27.166800, 'Az', '2026-12-11 15:30:00', 1),
    (3, 'Iskele Kedi Evi', 'Karsiyaka', 'Karsiyaka Iskele arkasi', 38.455300, 27.120700, 'Bos', '2026-12-10 09:15:00', 1),
    (4, 'Kulturpark Dogu', 'Konak', 'Kulturpark dogu kapisi', 38.428500, 27.144100, 'Yeterli', '2026-12-12 13:10:00', 1),
    (5, 'Bayrakli Sahil Yolu', 'Bayrakli', 'Sahil yuruyus yolu ikinci durak', 38.463600, 27.166400, 'Az', '2026-12-11 18:00:00', 1),
    (6, 'Sevgi Yolu Noktasi', 'Gaziemir', 'Sevgi Yolu meydan girisi', 38.323200, 27.130600, 'Yeterli', '2026-12-12 11:45:00', 1),
    (7, 'Inciralti Kent Ormani', 'Balçova', 'Kent ormani bisiklet yolu basi', 38.411200, 27.042600, 'Az', '2026-12-09 16:20:00', 1),
    (8, 'Narlidere Sahil', 'Narlidere', 'Sahil parki spor alani yani', 38.397800, 27.009500, 'Yeterli', '2026-12-12 08:40:00', 1),
    (9, 'Kent Hastanesi Parki', 'Cigli', 'Hastane karsisi yesil alan', 38.506900, 27.049800, 'Bos', '2026-12-10 17:05:00', 1),
    (10, 'Guzelbahce Meydan', 'Guzelbahce', 'Merkez meydani otobus duragi arkasi', 38.370600, 26.889500, 'Az', '2026-12-11 12:25:00', 1);

INSERT INTO besleme_kayitlari
    (besleme_id, gonullu_id, nokta_id, besleme_tarihi,
     mama_miktari_kg, su_birakildi_mi, aciklama)
VALUES
    (1, 1, 1, '2026-12-12 10:00:00', 3.50, 1, 'Kuru mama birakildi'),
    (2, 2, 2, '2026-12-11 15:30:00', 2.00, 1, 'Kaplar temizlendi'),
    (3, 3, 3, '2026-12-10 09:15:00', 1.50, 1, 'Mama az oldugu icin bildirim yapildi'),
    (4, 4, 4, '2026-12-12 13:10:00', 4.00, 1, 'Iki mama kabi dolduruldu'),
    (5, 5, 5, '2026-12-11 18:00:00', 2.25, 0, 'Su kabi hasarliydi'),
    (6, 6, 6, '2026-12-12 11:45:00', 3.00, 1, 'Nokta temiz birakildi'),
    (7, 7, 7, '2026-12-09 16:20:00', 2.50, 1, 'Yedek mama depoya kondu'),
    (8, 8, 8, '2026-12-12 08:40:00', 3.75, 1, 'Sabah beslemesi tamamlandi'),
    (9, 9, 9, '2026-12-10 17:05:00', 1.25, 1, 'Mama destegi gerekiyor'),
    (10, 1, 10, '2026-12-11 12:25:00', 2.75, 1, 'Duzenli kontrol yapildi');

INSERT INTO asilar
    (asi_id, asi_adi, tekrar_suresi_ay, aciklama)
VALUES
    (1, 'Kuduz Asisi', 12, 'Kedi ve kopekler icin yillik asi'),
    (2, 'Kedi Karma Asisi', 12, 'Kediler icin karma asi'),
    (3, 'Kopek Karma Asisi', 12, 'Kopekler icin karma asi'),
    (4, 'Bronşin Asisi', 12, 'Kopeklerde solunum yolu hastaliklarina karsi'),
    (5, 'Losemi Asisi', 12, 'Kedilerde losemiye karsi'),
    (6, 'Ic Parazit Uygulamasi', 3, 'Kedi ve kopekler icin periyodik uygulama'),
    (7, 'Dis Parazit Uygulamasi', 3, 'Kedi ve kopekler icin periyodik uygulama'),
    (8, 'Mantar Asisi', 12, 'Veteriner karariyla uygulanir'),
    (9, 'Koronavirus Asisi', 12, 'Kediler icin koruyucu uygulama'),
    (10, 'Tetanos Asisi', 12, 'At ve esekler icin koruyucu asi');

-- Ilk 10 kaydin sonraki asi tarihi gecmistir.
-- Son 5 kayit gelecekteki tarihleri test etmek icindir.
INSERT INTO hayvan_asilari
    (hayvan_asi_id, hayvan_id, asi_id, uygulama_tarihi,
     sonraki_asi_tarihi, uygulayan_klinik, notlar)
VALUES
    (1, 1, 1, '2025-05-10', '2026-05-10', 'Ornek Pati Klinigi', 'Kontrol sorunsuz'),
    (2, 2, 3, '2025-06-15', '2026-06-15', 'Ornek Dost Klinigi', 'Ikinci doz tamamlandi'),
    (3, 3, 2, '2025-07-20', '2026-07-20', 'Ornek Yasam Klinigi', 'Tedavi sonrasi uygulandi'),
    (4, 4, 1, '2025-08-05', '2026-08-05', 'Ornek Pati Klinigi', NULL),
    (5, 5, 5, '2025-09-18', '2026-09-18', 'Ornek Umut Klinigi', 'Tekrar tarihi verildi'),
    (6, 6, 7, '2026-07-01', '2026-10-01', 'Ornek Dost Klinigi', NULL),
    (7, 7, 6, '2026-08-12', '2026-11-12', 'Ornek Yasam Klinigi', 'Agirlik kontrolu yapildi'),
    (8, 8, 4, '2025-11-15', '2026-11-15', 'Ornek Umut Klinigi', NULL),
    (9, 9, 2, '2025-11-28', '2026-11-28', 'Ornek Pati Klinigi', 'Goz tedavisi dikkate alinacak'),
    (10, 10, 3, '2025-12-01', '2026-12-01', 'Ornek Dost Klinigi', NULL),
    (11, 1, 6, '2026-11-20', '2027-02-20', 'Ornek Pati Klinigi', 'Gelecek tarihli kontrol'),
    (12, 2, 7, '2026-11-25', '2027-02-25', 'Ornek Dost Klinigi', 'Gelecek tarihli kontrol'),
    (13, 4, 3, '2026-10-10', '2027-10-10', 'Ornek Umut Klinigi', 'Yillik tekrar'),
    (14, 5, 2, '2026-10-22', '2027-10-22', 'Ornek Yasam Klinigi', 'Yillik tekrar'),
    (15, 8, 1, '2026-12-05', '2027-12-05', 'Ornek Pati Klinigi', 'Yillik tekrar');

INSERT INTO sahiplenme_basvurulari
    (basvuru_id, hayvan_id, sorumlu_gonullu_id, basvuran_ad_soyad,
     telefon, eposta, basvuru_tarihi, konut_tipi, durum, aciklama)
VALUES
    (1, 1, 1, 'Deniz Aksoy', '05550000001', 'deniz.aksoy@example.com', '2026-10-02', 'Daire', 'Beklemede', 'Evde baska hayvan yok'),
    (2, 2, 2, 'Emre Gun', '05550000002', 'emre.gun@example.com', '2026-10-08', 'Mustakil Ev', 'Inceleniyor', 'Bahce kosullari incelenecek'),
    (3, 4, 3, 'Seda Uysal', '05550000003', 'seda.uysal@example.com', '2026-10-15', 'Daire', 'Onaylandi', 'On gorusme tamamlandi'),
    (4, 5, 4, 'Kerem Ekin', '05550000004', 'kerem.ekin@example.com', '2026-10-23', 'Daire', 'Reddedildi', 'Konut kosullari uygun bulunmadi'),
    (5, 7, 5, 'Ipek Tan', '05550000005', 'ipek.tan@example.com', '2026-11-01', 'Mustakil Ev', 'Beklemede', 'Ilk gorusme planlanacak'),
    (6, 8, 6, 'Tolga Kurt', '05550000006', 'tolga.kurt@example.com', '2026-11-09', 'Daire', 'Inceleniyor', 'Aile gorusmesi bekleniyor'),
    (7, 1, 7, 'Naz Erol', '05550000007', 'naz.erol@example.com', '2026-11-16', 'Diger', 'Reddedildi', 'Basvuru geri cekildi'),
    (8, 2, 8, 'Arda Sezer', '05550000008', 'arda.sezer@example.com', '2026-11-24', 'Mustakil Ev', 'Beklemede', 'Bahce fotograflari beklenecek'),
    (9, 5, 9, 'Ceren Isik', '05550000009', 'ceren.isik@example.com', '2026-12-02', 'Daire', 'Inceleniyor', 'Veteriner referansi kontrol edilecek'),
    (10, 10, 1, 'Bora Tekin', '05550000010', 'bora.tekin@example.com', '2026-09-12', 'Mustakil Ev', 'Onaylandi', 'Sahiplendirme tamamlandi');

-- Bu kayitlar, daha sonra yazilacak trigger icin beklenen sonucu gosterir.

INSERT INTO asi_uyarilari
    (uyari_id, hayvan_asi_id, uyari_tarihi, uyari_turu, durum, aciklama)
VALUES
    (1, 1, '2026-05-11', 'Tarihi Gecti', 'Acik', 'Kuduz asisi yenilenmeli'),
    (2, 2, '2026-06-16', 'Tarihi Gecti', 'Acik', 'Karma asi yenilenmeli'),
    (3, 3, '2026-07-21', 'Tarihi Gecti', 'Acik', 'Kedi karma asisi yenilenmeli'),
    (4, 4, '2026-08-06', 'Tarihi Gecti', 'Kapatildi', 'Asi randevusu olusturuldu'),
    (5, 5, '2026-09-19', 'Tarihi Gecti', 'Acik', 'Losemi asisi yenilenmeli'),
    (6, 6, '2026-10-02', 'Tarihi Gecti', 'Acik', 'Dis parazit uygulamasi yenilenmeli'),
    (7, 7, '2026-11-13', 'Tarihi Gecti', 'Acik', 'Ic parazit uygulamasi yenilenmeli'),
    (8, 8, '2026-11-16', 'Tarihi Gecti', 'Acik', 'Bronsin asisi yenilenmeli'),
    (9, 9, '2026-11-29', 'Tarihi Gecti', 'Acik', 'Kedi karma asisi yenilenmeli'),
    (10, 10, '2026-12-02', 'Tarihi Gecti', 'Acik', 'Kopek karma asisi yenilenmeli');
