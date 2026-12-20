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
