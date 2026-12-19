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
