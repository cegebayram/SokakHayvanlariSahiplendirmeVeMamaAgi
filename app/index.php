<?php
declare(strict_types=1);

require __DIR__ . '/config.php';
require __DIR__ . '/ProcedureRepository.php';

function e(mixed $value): string
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

$error = null;
$success = null;
$animals = [];
$volunteers = [];
$feedingPoints = [];
$warnings = [];

try {
    $repository = new ProcedureRepository(databaseConnection());

    // Form hatasi listelerin yuklenmesini engellemesin.
    try {
        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            $required = ['hayvan_id', 'ad_soyad', 'telefon', 'eposta', 'konut_tipi'];
            foreach ($required as $field) {
                if (trim((string) ($_POST[$field] ?? '')) === '') {
                    throw new InvalidArgumentException('Lütfen zorunlu alanların tamamını doldurun.');
                }
            }

            if (!filter_var($_POST['eposta'], FILTER_VALIDATE_EMAIL)) {
                throw new InvalidArgumentException('Geçerli bir e-posta adresi yazın.');
            }

            $result = $repository->createAdoptionApplication([
                'hayvan_id' => (int) $_POST['hayvan_id'],
                'gonullu_id' => (int) ($_POST['gonullu_id'] ?? 0),
                'ad_soyad' => trim((string) $_POST['ad_soyad']),
                'telefon' => trim((string) $_POST['telefon']),
                'eposta' => trim((string) $_POST['eposta']),
                'konut_tipi' => (string) $_POST['konut_tipi'],
                'aciklama' => trim((string) ($_POST['aciklama'] ?? '')),
            ]);
            $success = ($result['mesaj'] ?? 'Başvuru kaydedildi.')
                . ' Başvuru No: ' . ($result['basvuru_id'] ?? '-');
        }
    } catch (Throwable $exception) {
        $error = $exception->getMessage();
    }

    $animals = $repository->animals();
    $volunteers = $repository->volunteers();
    $feedingPoints = $repository->feedingPoints();
    $warnings = $repository->vaccineWarnings();
} catch (Throwable $exception) {
    $error = $exception->getMessage();
}

$availableAnimals = array_values(array_filter(
    $animals,
    fn(array $animal): bool => in_array(
        $animal['sahiplendirme_durumu'],
        ['Uygun', 'Basvuru Var'],
        true
    )
));
?>
<!doctype html>
<html lang="tr">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sokak Hayvanları Ağı</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<header class="hero">
    <div>
        <p class="eyebrow">MBP203 Veri Tabanı Projesi</p>
        <h1>Sokak Hayvanları Sahiplendirme ve Mama Ağı</h1>
        <p class="hero-copy">Hayvanları, mama noktalarını, gönüllüleri ve aşı uyarılarını tek ekrandan takip edin.</p>
    </div>
    <div class="hero-badge">MAMP · MySQL · PHP</div>
</header>

<main>
    <?php if ($success): ?>
        <div class="notice success"><?= e($success) ?></div>
    <?php endif; ?>
    <?php if ($error): ?>
        <div class="notice error"><strong>Bağlantı/işlem hatası:</strong> <?= e($error) ?></div>
    <?php endif; ?>

    <section class="stats" aria-label="Özet bilgiler">
        <article><span><?= count($animals) ?></span><p>Kayıtlı hayvan</p></article>
        <article><span><?= count($volunteers) ?></span><p>Gönüllü</p></article>
        <article><span><?= count($feedingPoints) ?></span><p>Aktif mama noktası</p></article>
        <article><span><?= count($warnings) ?></span><p>Aşı uyarısı</p></article>
    </section>

    <nav class="tabs" aria-label="Sayfa bölümleri">
        <a href="#hayvanlar">Hayvanlar</a>
        <a href="#mama-noktalari">Mama Noktaları</a>
        <a href="#asi-uyarilari">Aşı Uyarıları</a>
        <a href="#basvuru">Başvuru Oluştur</a>
    </nav>

    <section id="hayvanlar" class="panel">
        <div class="section-heading">
            <div><p class="eyebrow">Procedure 1</p><h2>Hayvanlar</h2></div>
        </div>
        <div class="table-wrap">
            <table>
                <thead><tr><th>Adı</th><th>Tür</th><th>Cinsiyet</th><th>Bölge</th><th>Durum</th></tr></thead>
                <tbody>
                <?php foreach ($animals as $animal): ?>
                    <tr>
                        <td><strong><?= e($animal['hayvan_adi']) ?></strong></td>
                        <td><?= e($animal['tur_adi']) ?></td>
                        <td><?= e($animal['cinsiyet']) ?></td>
                        <td><?= e($animal['bulundugu_bolge']) ?></td>
                        <td><span class="tag"><?= e($animal['sahiplendirme_durumu']) ?></span></td>
                    </tr>
                <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </section>

    <div class="two-column">
        <section id="mama-noktalari" class="panel">
            <div class="section-heading">
                <div><p class="eyebrow">Procedure 2</p><h2>Mama Noktaları</h2></div>
            </div>
            <div class="cards">
                <?php foreach ($feedingPoints as $point): ?>
                    <article class="location-card">
                        <div><strong><?= e($point['nokta_adi']) ?></strong><small><?= e($point['ilce']) ?></small></div>
                        <span class="stock stock-<?= e(strtolower($point['mama_durumu'])) ?>"><?= e($point['mama_durumu']) ?></span>
                    </article>
                <?php endforeach; ?>
            </div>
        </section>

        <section id="asi-uyarilari" class="panel warning-panel">
            <div class="section-heading">
                <div><p class="eyebrow">Procedure 3</p><h2>Aşı Uyarıları</h2></div>
            </div>
            <div class="cards">
                <?php foreach ($warnings as $warning): ?>
                    <article class="warning-card">
                        <div><strong><?= e($warning['hayvan_adi']) ?> · <?= e($warning['asi_adi']) ?></strong><small>Son tarih: <?= e($warning['sonraki_asi_tarihi']) ?></small></div>
                        <span class="tag danger"><?= e($warning['durum']) ?></span>
                    </article>
                <?php endforeach; ?>
            </div>
        </section>
    </div>

    <section id="basvuru" class="panel form-panel">
        <div class="form-copy">
            <p class="eyebrow">Procedure 4 ve 5</p>
            <h2>Sahiplenme Başvurusu</h2>
            <p>Form seçenekleri gönüllü listeleme procedure’ünden gelir. Gönderim, parametreli ekleme procedure’ünü çağırır.</p>
        </div>
        <form method="post">
            <label>Hayvan
                <select name="hayvan_id" required>
                    <option value="">Seçiniz</option>
                    <?php foreach ($availableAnimals as $animal): ?>
                        <option value="<?= e($animal['hayvan_id']) ?>"><?= e($animal['hayvan_adi']) ?> · <?= e($animal['tur_adi']) ?></option>
                    <?php endforeach; ?>
                </select>
            </label>
            <label>Sorumlu gönüllü
                <select name="gonullu_id">
                    <option value="0">Daha sonra atanacak</option>
                    <?php foreach ($volunteers as $volunteer): ?>
                        <option value="<?= e($volunteer['gonullu_id']) ?>"><?= e($volunteer['ad_soyad']) ?></option>
                    <?php endforeach; ?>
                </select>
            </label>
            <label>Başvuran ad soyad<input name="ad_soyad" maxlength="100" required></label>
            <label>Telefon<input name="telefon" maxlength="20" required></label>
            <label>E-posta<input name="eposta" type="email" maxlength="120" required></label>
            <label>Konut tipi
                <select name="konut_tipi" required>
                    <option value="Daire">Daire</option>
                    <option value="Mustakil Ev">Müstakil Ev</option>
                    <option value="Diger">Diğer</option>
                </select>
            </label>
            <label class="wide">Açıklama<textarea name="aciklama" maxlength="250" rows="3"></textarea></label>
            <button type="submit">Başvuruyu Kaydet</button>
        </form>
    </section>
</main>

<footer>Bu arayüz doğrudan tablo sorgusu göndermez; yalnızca stored procedure çağırır.</footer>
</body>
</html>
