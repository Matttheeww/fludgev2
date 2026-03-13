<?php
class ASE
{
    public static function NewLog($data)
    {
        CMS::$SQL->Insert('ase_logs', Array(
            'user_id' => Users::$Session->GetFromDb('id'),
            'information' => $data,
            'ip_address' => CMS::GetIpAddress(),
            'timestamp' => time()
        ));
    }
    public static function Console($data)
    {
        CMS::$SQL->Insert('ase_logs', Array(
            'user_id' => '0',
            'information' => $data,
            'ip_address' => '0.0.0.0',
            'timestamp' => time()
        ));
    }

    public static function RCD($variable) // Read Catalogue Data
    {
        $sql = CMS::$SQL->Query("SELECT * FROM ase_furnidata ORDER BY id DESC LIMIT 1");
        $row = $sql->fetch_object();
        return $row->$variable;
    }
}
