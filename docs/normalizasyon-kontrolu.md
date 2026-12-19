# Normalizasyon Kontrolü

Bu kontrol, `database/01_schema.sql` içindeki gerçek dokuz tablo esas alınarak
yapılmıştır. Amaç aynı bilgiyi gereksiz yere tekrar etmemek ve ekleme,
güncelleme veya silme sırasında tutarsızlık oluşmasını önlemektir.

## 1NF kontrolü

- Her tabloda satırları ayıran bir Primary Key vardır.
- Her sütun tek bir değer taşır; aşılar veya gönüllüler tek hücrede liste
  olarak tutulmaz.
- Bir hayvana uygulanan her aşı `hayvan_asilari` tablosunda ayrı satırdır.
- Bir gönüllünün yaptığı her besleme `besleme_kayitlari` tablosunda ayrı
  satırdır.
- `asilar` tablosunda birden fazla uygun türü aynı hücrede listeleyen bir
  `uygun_tur` alanı yoktur. Uygulanan hayvanın türüne ilişkiler üzerinden
  ulaşılır.

Sonuç: Şema 1NF'e uygundur.

## 2NF kontrolü

Tabloların fiziksel Primary Key'leri tek sütundur. Bunun yanında
`hayvan_asilari` tablosunda `(hayvan_id, asi_id, uygulama_tarihi)` birleşimi
benzersizdir. Bu birleşim üzerinden düşünüldüğünde:

- `hayvan_adi` yalnızca `hayvan_id` değerine bağlı olduğu için `hayvanlar`
  tablosundadır.
- `asi_adi` ve `tekrar_suresi_ay` yalnızca `asi_id` değerine bağlı olduğu için
  `asilar` tablosundadır.
- Uygulama tarihi, sonraki aşı tarihi ve klinik bilgisi uygulama kaydına ait
  olduğu için `hayvan_asilari` tablosundadır.

Aynı yaklaşım `besleme_kayitlari` için de geçerlidir. Gönüllü adı
`gonulluler`, nokta adresi `mama_noktalari`, işlem ayrıntısı ise
`besleme_kayitlari` tablosunda tutulur.

Sonuç: Kısmi bağımlılık bulunmadığı için şema 2NF'e uygundur.

## 3NF kontrolü

- `hayvanlar` tablosunda tür adı tekrar edilmez; yalnızca `tur_id` tutulur.
- `hayvan_asilari` tablosunda hayvan adı veya aşı adı tekrar edilmez.
- `besleme_kayitlari` tablosunda gönüllü iletişim bilgileri veya mama noktası
  adresi tekrar edilmez.
- `asi_uyarilari` tablosunda `hayvan_id` tekrar tutulmaz. Hayvana
  `hayvan_asi_id` üzerinden ulaşılır.
- `sahiplenme_basvurulari` tablosundaki başvuran bilgileri o başvurunun kendi
  verisidir; sorumlu gönüllünün adı ve iletişim bilgileri tekrar edilmez.

Bu ayrımlar, anahtar olmayan bir alanın başka bir anahtar olmayan alana
bağımlı olmasını engeller.

Sonuç: Şema 3NF'e uygundur.

## Tekrar ve bağımlılık sonucu

Kontrolde yapısal olarak gerekli olmayan çok değerli alan veya geçişli
bağımlılık tespit edilmemiştir. `ENUM` alanları durum ve sınırlı seçenek
bilgileri için kullanılmıştır; ayrı bir varlığa ait açıklayıcı bilgiler bu
alanlarda tekrar edilmemektedir. Telefon ve e-posta gibi proje kapsamında tek
parça olarak kullanılan değerler atomik kabul edilmiştir.

