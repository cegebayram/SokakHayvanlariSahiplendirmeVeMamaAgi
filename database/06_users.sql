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
