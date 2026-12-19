<?php
declare(strict_types=1);

final class ProcedureRepository
{
    public function __construct(private PDO $connection)
    {
    }

    public function animals(): array
    {
        return $this->fetchAll('CALL sp_hayvanlari_listele()');
    }

    public function volunteers(): array
    {
        return $this->fetchAll('CALL sp_gonulluleri_listele()');
    }

    public function feedingPoints(): array
    {
        return $this->fetchAll('CALL sp_mama_noktalarini_listele()');
    }

    public function vaccineWarnings(): array
    {
        return $this->fetchAll('CALL sp_asi_uyarilarini_listele()');
    }

    public function createAdoptionApplication(array $input): array
    {
        $statement = $this->connection->prepare(
            'CALL sp_sahiplenme_basvurusu_ekle(?, ?, ?, ?, ?, ?, ?)'
        );
        $statement->execute([
            $input['hayvan_id'],
            $input['gonullu_id'],
            $input['ad_soyad'],
            $input['telefon'],
            $input['eposta'],
            $input['konut_tipi'],
            $input['aciklama'],
        ]);
        $result = $statement->fetch() ?: [];
        $statement->closeCursor();

        return $result;
    }

    private function fetchAll(string $procedureCall): array
    {
        $statement = $this->connection->query($procedureCall);
        $rows = $statement->fetchAll();
        $statement->closeCursor();

        return $rows;
    }
}
