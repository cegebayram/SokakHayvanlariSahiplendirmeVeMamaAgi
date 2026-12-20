-- TEK SEFERLIK KURULUM: Sokak Hayvanlari Sahiplendirme ve Mama Noktasi Agi
-- 01-06 dosyalarinin birlesimidir: tablolar, ornek veriler, 10 procedure,
-- 7 trigger, 2 view, 2 index ve sinirli kullanici kurar.
-- Yalnizca bos/ilk kurulum icin kullanin. Mevcut veritabanini sifirlamaz.

-- Sokak Hayvanlari Sahiplendirme ve Mama Noktasi Agi
-- Birinci asama: veri tabani ve tablo yapisi

CREATE DATABASE IF NOT EXISTS sokak_hayvanlari_agi
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_turkish_ci;

USE sokak_hayvanlari_agi;

CREATE TABLE hayvan_turleri (
    tur_id INT UNSIGNED AUTO_INCREMENT,
    tur_adi VARCHAR(40) NOT NULL,
    aciklama VARCHAR(200),
    kayit_zamani TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_hayvan_turleri PRIMARY KEY (tur_id),
    CONSTRAINT uq_hayvan_turleri_tur_adi UNIQUE (tur_adi)
) ENGINE=InnoDB;

CREATE TABLE hayvanlar (
    hayvan_id INT UNSIGNED AUTO_INCREMENT,
    tur_id INT UNSIGNED NOT NULL,
    hayvan_adi VARCHAR(60) NOT NULL,
    cinsiyet ENUM('Disi', 'Erkek', 'Bilinmiyor') NOT NULL DEFAULT 'Bilinmiyor',
    tahmini_dogum_tarihi DATE,
    renk VARCHAR(60),
    saglik_durumu VARCHAR(150) NOT NULL,
    bulundugu_bolge VARCHAR(150) NOT NULL,
    sahiplendirme_durumu ENUM('Uygun', 'Tedavide', 'Basvuru Var', 'Sahiplendirildi')
        NOT NULL DEFAULT 'Uygun',
    kayit_tarihi DATE NOT NULL,
    CONSTRAINT pk_hayvanlar PRIMARY KEY (hayvan_id),
    CONSTRAINT fk_hayvanlar_tur
        FOREIGN KEY (tur_id) REFERENCES hayvan_turleri (tur_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE gonulluler (
    gonullu_id INT UNSIGNED AUTO_INCREMENT,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    telefon VARCHAR(20) NOT NULL,
    eposta VARCHAR(120) NOT NULL,
    katilim_tarihi DATE NOT NULL,
    aktif_mi TINYINT(1) NOT NULL DEFAULT 1,
    CONSTRAINT pk_gonulluler PRIMARY KEY (gonullu_id),
    CONSTRAINT uq_gonulluler_telefon UNIQUE (telefon),
    CONSTRAINT uq_gonulluler_eposta UNIQUE (eposta)
) ENGINE=InnoDB;

CREATE TABLE mama_noktalari (
    nokta_id INT UNSIGNED AUTO_INCREMENT,
    nokta_adi VARCHAR(100) NOT NULL,
    ilce VARCHAR(60) NOT NULL,
    adres VARCHAR(200) NOT NULL,
    enlem DECIMAL(9, 6),
    boylam DECIMAL(9, 6),
    mama_durumu ENUM('Yeterli', 'Az', 'Bos') NOT NULL DEFAULT 'Az',
    son_kontrol_tarihi DATETIME,
    aktif_mi TINYINT(1) NOT NULL DEFAULT 1,
    CONSTRAINT pk_mama_noktalari PRIMARY KEY (nokta_id),
    CONSTRAINT uq_mama_noktalari_nokta_adi UNIQUE (nokta_adi)
) ENGINE=InnoDB;

CREATE TABLE besleme_kayitlari (
    besleme_id INT UNSIGNED AUTO_INCREMENT,
    gonullu_id INT UNSIGNED,
    nokta_id INT UNSIGNED NOT NULL,
    besleme_tarihi DATETIME NOT NULL,
    mama_miktari_kg DECIMAL(5, 2) NOT NULL,
    su_birakildi_mi TINYINT(1) NOT NULL DEFAULT 1,
    aciklama VARCHAR(200),
    CONSTRAINT pk_besleme_kayitlari PRIMARY KEY (besleme_id),
    CONSTRAINT fk_besleme_gonullu
        FOREIGN KEY (gonullu_id) REFERENCES gonulluler (gonullu_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
    CONSTRAINT fk_besleme_nokta
        FOREIGN KEY (nokta_id) REFERENCES mama_noktalari (nokta_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE asilar (
    asi_id INT UNSIGNED AUTO_INCREMENT,
    asi_adi VARCHAR(100) NOT NULL,
    tekrar_suresi_ay SMALLINT UNSIGNED,
    aciklama VARCHAR(200),
    CONSTRAINT pk_asilar PRIMARY KEY (asi_id),
    CONSTRAINT uq_asilar_asi_adi UNIQUE (asi_adi)
) ENGINE=InnoDB;

CREATE TABLE hayvan_asilari (
    hayvan_asi_id INT UNSIGNED AUTO_INCREMENT,
    hayvan_id INT UNSIGNED NOT NULL,
    asi_id INT UNSIGNED NOT NULL,
    uygulama_tarihi DATE NOT NULL,
    sonraki_asi_tarihi DATE NOT NULL,
    uygulayan_klinik VARCHAR(120) NOT NULL,
    notlar VARCHAR(200),
    CONSTRAINT pk_hayvan_asilari PRIMARY KEY (hayvan_asi_id),
    CONSTRAINT uq_hayvan_asilari_kayit
        UNIQUE (hayvan_id, asi_id, uygulama_tarihi),
    CONSTRAINT fk_hayvan_asilari_hayvan
        FOREIGN KEY (hayvan_id) REFERENCES hayvanlar (hayvan_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_hayvan_asilari_asi
        FOREIGN KEY (asi_id) REFERENCES asilar (asi_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE sahiplenme_basvurulari (
    basvuru_id INT UNSIGNED AUTO_INCREMENT,
    hayvan_id INT UNSIGNED NOT NULL,
    sorumlu_gonullu_id INT UNSIGNED,
    basvuran_ad_soyad VARCHAR(100) NOT NULL,
    telefon VARCHAR(20) NOT NULL,
    eposta VARCHAR(120) NOT NULL,
    basvuru_tarihi DATE NOT NULL,
    konut_tipi ENUM('Daire', 'Mustakil Ev', 'Diger') NOT NULL,
    durum ENUM('Beklemede', 'Inceleniyor', 'Onaylandi', 'Reddedildi')
        NOT NULL DEFAULT 'Beklemede',
    aciklama VARCHAR(250),
    CONSTRAINT pk_sahiplenme_basvurulari PRIMARY KEY (basvuru_id),
    CONSTRAINT fk_basvuru_hayvan
        FOREIGN KEY (hayvan_id) REFERENCES hayvanlar (hayvan_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_basvuru_gonullu
        FOREIGN KEY (sorumlu_gonullu_id) REFERENCES gonulluler (gonullu_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE asi_uyarilari (
    uyari_id INT UNSIGNED AUTO_INCREMENT,
    hayvan_asi_id INT UNSIGNED NOT NULL,
    uyari_tarihi DATE NOT NULL,
    uyari_turu ENUM('Tarihi Gecti', 'Yaklasiyor') NOT NULL DEFAULT 'Tarihi Gecti',
    durum ENUM('Acik', 'Kapatildi') NOT NULL DEFAULT 'Acik',
    aciklama VARCHAR(200),
    CONSTRAINT pk_asi_uyarilari PRIMARY KEY (uyari_id),
    CONSTRAINT uq_asi_uyarilari_kayit UNIQUE (hayvan_asi_id, uyari_turu),
    CONSTRAINT fk_asi_uyarilari_hayvan_asi
        FOREIGN KEY (hayvan_asi_id) REFERENCES hayvan_asilari (hayvan_asi_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;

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

-- Can Ege Bayram - Stored procedure islemleri
-- Calisma sirasi: 01_schema.sql, 02_data.sql, 03_procedures.sql
USE sokak_hayvanlari_agi;

DELIMITER $$

DROP PROCEDURE IF EXISTS sp_hayvanlari_listele$$
CREATE PROCEDURE sp_hayvanlari_listele()
BEGIN
    SELECT h.hayvan_id, h.hayvan_adi, ht.tur_adi, h.cinsiyet,
           h.saglik_durumu, h.bulundugu_bolge, h.sahiplendirme_durumu
    FROM hayvanlar AS h
    INNER JOIN hayvan_turleri AS ht ON ht.tur_id = h.tur_id
    ORDER BY h.hayvan_id;
END$$

DROP PROCEDURE IF EXISTS sp_gonulluleri_listele$$
CREATE PROCEDURE sp_gonulluleri_listele()
BEGIN
    SELECT gonullu_id, CONCAT(ad, ' ', soyad) AS ad_soyad, telefon,
           eposta, katilim_tarihi,
           IF(aktif_mi = 1, 'Aktif', 'Pasif') AS durum
    FROM gonulluler ORDER BY aktif_mi DESC, ad, soyad;
END$$

DROP PROCEDURE IF EXISTS sp_mama_noktalarini_listele$$
CREATE PROCEDURE sp_mama_noktalarini_listele()
BEGIN
    SELECT nokta_id, nokta_adi, ilce, adres, mama_durumu, son_kontrol_tarihi
    FROM mama_noktalari WHERE aktif_mi = 1
    ORDER BY FIELD(mama_durumu, 'Bos', 'Az', 'Yeterli'), nokta_adi;
END$$

DROP PROCEDURE IF EXISTS sp_asi_uyarilarini_listele$$
CREATE PROCEDURE sp_asi_uyarilarini_listele()
BEGIN
    SELECT au.uyari_id, h.hayvan_adi, a.asi_adi, ha.sonraki_asi_tarihi,
           au.uyari_turu, au.durum, au.aciklama
    FROM asi_uyarilari AS au
    INNER JOIN hayvan_asilari AS ha ON ha.hayvan_asi_id = au.hayvan_asi_id
    INNER JOIN hayvanlar AS h ON h.hayvan_id = ha.hayvan_id
    INNER JOIN asilar AS a ON a.asi_id = ha.asi_id
    ORDER BY au.durum, ha.sonraki_asi_tarihi;
END$$

DROP PROCEDURE IF EXISTS sp_sahiplenme_basvurusu_ekle$$
CREATE PROCEDURE sp_sahiplenme_basvurusu_ekle(
    IN p_hayvan_id INT UNSIGNED,
    IN p_sorumlu_gonullu_id INT UNSIGNED,
    IN p_basvuran_ad_soyad VARCHAR(100),
    IN p_telefon VARCHAR(20),
    IN p_eposta VARCHAR(120),
    IN p_konut_tipi VARCHAR(20),
    IN p_aciklama VARCHAR(250)
)
BEGIN
    DECLARE v_hayvan_sayisi INT DEFAULT 0;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    SELECT COUNT(*) INTO v_hayvan_sayisi FROM hayvanlar
    WHERE hayvan_id = p_hayvan_id
      AND sahiplendirme_durumu IN ('Uygun', 'Basvuru Var');
    IF v_hayvan_sayisi = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Hayvan bulunamadi veya basvuruya uygun degil.';
    END IF;
    IF p_konut_tipi NOT IN ('Daire', 'Mustakil Ev', 'Diger') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gecersiz konut tipi.';
    END IF;
    START TRANSACTION;
    INSERT INTO sahiplenme_basvurulari
        (hayvan_id, sorumlu_gonullu_id, basvuran_ad_soyad, telefon, eposta,
         basvuru_tarihi, konut_tipi, durum, aciklama)
    VALUES (p_hayvan_id, NULLIF(p_sorumlu_gonullu_id, 0), p_basvuran_ad_soyad,
            p_telefon, p_eposta, CURDATE(), p_konut_tipi, 'Beklemede', NULLIF(p_aciklama, ''));
    UPDATE hayvanlar SET sahiplendirme_durumu = 'Basvuru Var'
    WHERE hayvan_id = p_hayvan_id AND sahiplendirme_durumu = 'Uygun';
    COMMIT;
    SELECT LAST_INSERT_ID() AS basvuru_id, 'Basvuru basariyla kaydedildi.' AS mesaj;
END$$

-- 6: Parametreli filtre; alt sorgu ile her hayvanin basvuru sayisini da getirir.
DROP PROCEDURE IF EXISTS sp_hayvanlari_durumuna_gore_listele$$
CREATE PROCEDURE sp_hayvanlari_durumuna_gore_listele(IN p_durum VARCHAR(30))
BEGIN
    SELECT h.hayvan_id, h.hayvan_adi, ht.tur_adi, h.sahiplendirme_durumu,
           (SELECT COUNT(*) FROM sahiplenme_basvurulari sb WHERE sb.hayvan_id = h.hayvan_id) AS basvuru_sayisi
    FROM hayvanlar h
    INNER JOIN hayvan_turleri ht ON ht.tur_id = h.tur_id
    WHERE p_durum IS NULL OR h.sahiplendirme_durumu = p_durum
    ORDER BY h.hayvan_adi;
END$$

-- 7: LEFT JOIN sayesinde hic besleme yapmamis gonulluler de listelenir.
-- GROUP BY, HAVING ve SUM/COUNT toplama fonksiyonlari kullanilir.
DROP PROCEDURE IF EXISTS sp_gonullu_besleme_ozeti$$
CREATE PROCEDURE sp_gonullu_besleme_ozeti(IN p_min_toplam_kg DECIMAL(8,2))
BEGIN
    SELECT g.gonullu_id, CONCAT(g.ad, ' ', g.soyad) AS gonullu,
           COUNT(b.besleme_id) AS besleme_sayisi,
           COALESCE(SUM(b.mama_miktari_kg), 0) AS toplam_mama_kg
    FROM gonulluler g
    LEFT JOIN besleme_kayitlari b ON b.gonullu_id = g.gonullu_id
    GROUP BY g.gonullu_id, g.ad, g.soyad
    HAVING COALESCE(SUM(b.mama_miktari_kg), 0) >= COALESCE(p_min_toplam_kg, 0)
    ORDER BY toplam_mama_kg DESC;
END$$

-- 8: Transaction ile besleme kaydi ekler ve noktanin kontrol zamanini gunceller.
DROP PROCEDURE IF EXISTS sp_besleme_kaydi_ekle$$
CREATE PROCEDURE sp_besleme_kaydi_ekle(
    IN p_gonullu_id INT UNSIGNED,
    IN p_nokta_id INT UNSIGNED,
    IN p_mama_miktari_kg DECIMAL(5,2),
    IN p_su_birakildi_mi TINYINT,
    IN p_aciklama VARCHAR(200)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    IF p_mama_miktari_kg <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Mama miktari sifirdan buyuk olmalidir.';
    END IF;
    START TRANSACTION;
    INSERT INTO besleme_kayitlari
        (gonullu_id, nokta_id, besleme_tarihi, mama_miktari_kg, su_birakildi_mi, aciklama)
    VALUES (NULLIF(p_gonullu_id, 0), p_nokta_id, NOW(), p_mama_miktari_kg,
            p_su_birakildi_mi, NULLIF(p_aciklama, ''));
    UPDATE mama_noktalari SET son_kontrol_tarihi = NOW() WHERE nokta_id = p_nokta_id;
    COMMIT;
    SELECT LAST_INSERT_ID() AS besleme_id, 'Besleme kaydi eklendi.' AS mesaj;
END$$

-- 9: Basvuru durumunu gunceller; onaylanan basvurunun hayvani sahiplendirildi olur.
DROP PROCEDURE IF EXISTS sp_basvuru_durumunu_guncelle$$
CREATE PROCEDURE sp_basvuru_durumunu_guncelle(
    IN p_basvuru_id INT UNSIGNED,
    IN p_yeni_durum VARCHAR(20)
)
BEGIN
    DECLARE v_hayvan_id INT UNSIGNED DEFAULT NULL;

    -- Hata olursa islemleri geri al
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_yeni_durum NOT IN ('Inceleniyor', 'Onaylandi', 'Reddedildi') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gecersiz basvuru durumu.';
    END IF;

    START TRANSACTION;

    -- Yalnizca sonuclanmamis basvuru degistirilebilir
    SELECT hayvan_id INTO v_hayvan_id
    FROM sahiplenme_basvurulari
    WHERE basvuru_id = p_basvuru_id
      AND durum IN ('Beklemede', 'Inceleniyor')
    FOR UPDATE;

    IF v_hayvan_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Acik basvuru bulunamadi.';
    END IF;

    UPDATE sahiplenme_basvurulari
    SET durum = p_yeni_durum
    WHERE basvuru_id = p_basvuru_id;

    IF p_yeni_durum = 'Onaylandi' THEN
        UPDATE hayvanlar
        SET sahiplendirme_durumu = 'Sahiplendirildi'
        WHERE hayvan_id = v_hayvan_id;

        -- Ayni hayvanin diger acik basvurularini reddet
        UPDATE sahiplenme_basvurulari
        SET durum = 'Reddedildi'
        WHERE hayvan_id = v_hayvan_id
          AND durum IN ('Beklemede', 'Inceleniyor');
    END IF;

    -- Reddedilince baska gecerli basvuru yoksa hayvan yeniden uygun olur
    IF p_yeni_durum = 'Reddedildi' THEN
        UPDATE hayvanlar
        SET sahiplendirme_durumu = 'Uygun'
        WHERE hayvan_id = v_hayvan_id
          AND sahiplendirme_durumu = 'Basvuru Var'
          AND NOT EXISTS (
              SELECT 1 FROM sahiplenme_basvurulari
              WHERE hayvan_id = v_hayvan_id AND durum <> 'Reddedildi'
          );
    END IF;

    COMMIT;

    SELECT 'Basvuru durumu guncellendi.' AS mesaj;
END$$

-- 10: Yalnizca bekleyen basvuruyu siler (DELETE).
DROP PROCEDURE IF EXISTS sp_bekleyen_basvuruyu_sil$$
CREATE PROCEDURE sp_bekleyen_basvuruyu_sil(IN p_basvuru_id INT UNSIGNED)
BEGIN
    DECLARE v_hayvan_id INT UNSIGNED DEFAULT NULL;
    DECLARE v_durum VARCHAR(20) DEFAULT NULL;
    SELECT hayvan_id, durum INTO v_hayvan_id, v_durum
    FROM sahiplenme_basvurulari WHERE basvuru_id = p_basvuru_id;
    IF v_hayvan_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Basvuru bulunamadi.';
    END IF;
    IF v_durum <> 'Beklemede' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Yalnizca bekleyen basvurular silinebilir.';
    END IF;
    DELETE FROM sahiplenme_basvurulari WHERE basvuru_id = p_basvuru_id;
    UPDATE hayvanlar SET sahiplendirme_durumu = 'Uygun'
    WHERE hayvan_id = v_hayvan_id AND sahiplendirme_durumu = 'Basvuru Var'
      AND NOT EXISTS (SELECT 1 FROM sahiplenme_basvurulari sb
                      WHERE sb.hayvan_id = v_hayvan_id AND sb.durum IN ('Beklemede', 'Inceleniyor'));
    SELECT 'Bekleyen basvuru silindi.' AS mesaj;
END$$

DELIMITER ;

-- Can Ege Bayram - Veri dogrulama ve otomatik aşı uyarilari
-- 01_schema.sql ve 02_data.sql sonrasinda calistirilmalidir.
USE sokak_hayvanlari_agi;

DELIMITER $$

DROP TRIGGER IF EXISTS trg_hayvan_asisi_bi$$
CREATE TRIGGER trg_hayvan_asisi_bi
BEFORE INSERT ON hayvan_asilari
FOR EACH ROW
BEGIN
    IF NEW.sonraki_asi_tarihi < NEW.uygulama_tarihi THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Sonraki asi tarihi uygulama tarihinden once olamaz.';
    END IF;
END$$

-- Yeni eklenen asi kaydinin tarihi gecmisse otomatik uyari olusturur.
DROP TRIGGER IF EXISTS trg_hayvan_asisi_ai$$
CREATE TRIGGER trg_hayvan_asisi_ai
AFTER INSERT ON hayvan_asilari
FOR EACH ROW
BEGIN
    IF NEW.sonraki_asi_tarihi < CURDATE() THEN
        INSERT INTO asi_uyarilari (hayvan_asi_id, uyari_tarihi, uyari_turu, durum, aciklama)
        VALUES (NEW.hayvan_asi_id, CURDATE(), 'Tarihi Gecti', 'Acik', 'Asi tarihi gecti; yenileme gerekli.')
        ON DUPLICATE KEY UPDATE uyari_tarihi = VALUES(uyari_tarihi), durum = 'Acik', aciklama = VALUES(aciklama);
    END IF;
END$$

DROP TRIGGER IF EXISTS trg_hayvan_asisi_bu$$
CREATE TRIGGER trg_hayvan_asisi_bu
BEFORE UPDATE ON hayvan_asilari
FOR EACH ROW
BEGIN
    IF NEW.sonraki_asi_tarihi < NEW.uygulama_tarihi THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Sonraki asi tarihi uygulama tarihinden once olamaz.';
    END IF;
END$$

-- Asi tarihi ileri alinirsa acik eski uyari kapatilir; tarih gecmisse uyari acilir.
DROP TRIGGER IF EXISTS trg_hayvan_asisi_au$$
CREATE TRIGGER trg_hayvan_asisi_au
AFTER UPDATE ON hayvan_asilari
FOR EACH ROW
BEGIN
    IF NEW.sonraki_asi_tarihi < CURDATE() AND NEW.sonraki_asi_tarihi <> OLD.sonraki_asi_tarihi THEN
        INSERT INTO asi_uyarilari (hayvan_asi_id, uyari_tarihi, uyari_turu, durum, aciklama)
        VALUES (NEW.hayvan_asi_id, CURDATE(), 'Tarihi Gecti', 'Acik', 'Asi tarihi gecti; yenileme gerekli.')
        ON DUPLICATE KEY UPDATE uyari_tarihi = VALUES(uyari_tarihi), durum = 'Acik', aciklama = VALUES(aciklama);
    ELSEIF NEW.sonraki_asi_tarihi >= CURDATE() THEN
        UPDATE asi_uyarilari SET durum = 'Kapatildi', aciklama = 'Asi tarihi guncellendi.'
        WHERE hayvan_asi_id = NEW.hayvan_asi_id AND uyari_turu = 'Tarihi Gecti' AND durum = 'Acik';
    END IF;
END$$

-- Besleme miktari pozitif olmali; gonullu bos birakilabilir ancak nokta zorunludur.
DROP TRIGGER IF EXISTS trg_besleme_bi$$
CREATE TRIGGER trg_besleme_bi
BEFORE INSERT ON besleme_kayitlari
FOR EACH ROW
BEGIN
    IF NEW.mama_miktari_kg <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Mama miktari sifirdan buyuk olmalidir.';
    END IF;
    IF NEW.su_birakildi_mi NOT IN (0, 1) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Su birakildi bilgisi 0 veya 1 olmalidir.';
    END IF;
END$$

-- Ileri tarihli besleme kaydinin silinmesini engeller.
DROP TRIGGER IF EXISTS trg_besleme_bd$$
CREATE TRIGGER trg_besleme_bd
BEFORE DELETE ON besleme_kayitlari
FOR EACH ROW
BEGIN
    IF OLD.besleme_tarihi > NOW() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ileri tarihli besleme kaydi silinemez.';
    END IF;
END$$

-- Silme sonrasi mama noktasinin son kontrol tarihini kalan kayitlardan hesaplar.
DROP TRIGGER IF EXISTS trg_besleme_ad$$
CREATE TRIGGER trg_besleme_ad
AFTER DELETE ON besleme_kayitlari
FOR EACH ROW
BEGIN
    UPDATE mama_noktalari
    SET son_kontrol_tarihi = (
        SELECT MAX(besleme_tarihi) FROM besleme_kayitlari WHERE nokta_id = OLD.nokta_id
    )
    WHERE nokta_id = OLD.nokta_id;
END$$

DELIMITER ;

-- Metehan Kavdir - View ve index'ler
-- 01, 02, 03 ve 04 numarali dosyalardan sonra calistirilmalidir.

USE sokak_hayvanlari_agi;

-- View 1: Basvuru yapilabilecek hayvanlar
CREATE OR REPLACE VIEW vw_sahiplendirilebilir_hayvanlar AS
SELECT h.hayvan_id, h.hayvan_adi, t.tur_adi, h.bulundugu_bolge, h.sahiplendirme_durumu
FROM hayvanlar h
INNER JOIN hayvan_turleri t ON t.tur_id = h.tur_id
WHERE h.sahiplendirme_durumu IN ('Uygun', 'Basvuru Var');

-- View 2: Asi tarihi gecmis hayvanlar ve kac gun geciktigi
CREATE OR REPLACE VIEW vw_geciken_asilar AS
SELECT h.hayvan_adi, a.asi_adi, ha.sonraki_asi_tarihi,
       DATEDIFF(CURDATE(), ha.sonraki_asi_tarihi) AS gecikme_gun
FROM hayvan_asilari ha
INNER JOIN hayvanlar h ON h.hayvan_id = ha.hayvan_id
INNER JOIN asilar a ON a.asi_id = ha.asi_id
WHERE ha.sonraki_asi_tarihi < CURDATE();

-- Index 1: Geciken asilar tarihe gore arandigi icin
CREATE INDEX idx_sonraki_asi_tarihi ON hayvan_asilari (sonraki_asi_tarihi);

-- Index 2: Hayvanlar duruma gore filtrelendigi icin
CREATE INDEX idx_sahiplendirme_durumu ON hayvanlar (sahiplendirme_durumu);

-- Metehan Kavdir - Sinirli yetkili kullanici
-- Bu dosya root ile, 05_views_indexes.sql dosyasindan sonra calistirilmalidir.
-- Sifre yalnizca yerel ders projesi icindir.

USE sokak_hayvanlari_agi;

-- MySQL localhost ile 127.0.0.1 adresini ayri kullanici sayabilir.
CREATE USER IF NOT EXISTS 'sokak_app'@'localhost' IDENTIFIED BY 'Sokak123!';
CREATE USER IF NOT EXISTS 'sokak_app'@'127.0.0.1' IDENTIFIED BY 'Sokak123!';

-- Procedure calistirabilir
GRANT EXECUTE ON sokak_hayvanlari_agi.* TO 'sokak_app'@'localhost';
GRANT EXECUTE ON sokak_hayvanlari_agi.* TO 'sokak_app'@'127.0.0.1';

-- Yalnizca iki view'i okuyabilir
GRANT SELECT ON sokak_hayvanlari_agi.vw_sahiplendirilebilir_hayvanlar TO 'sokak_app'@'localhost';
GRANT SELECT ON sokak_hayvanlari_agi.vw_sahiplendirilebilir_hayvanlar TO 'sokak_app'@'127.0.0.1';
GRANT SELECT ON sokak_hayvanlari_agi.vw_geciken_asilar TO 'sokak_app'@'localhost';
GRANT SELECT ON sokak_hayvanlari_agi.vw_geciken_asilar TO 'sokak_app'@'127.0.0.1';

-- Tablolara dogrudan SELECT, INSERT, UPDATE, DELETE yetkisi verilmedi.
SHOW GRANTS FOR 'sokak_app'@'localhost';
