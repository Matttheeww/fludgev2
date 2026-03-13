<?php
$this->Title = 'Dashboard';

$SQL1 = CMS::$SQL->Query("SELECT id, username, rank FROM users WHERE rank < 4 AND secret_key_2 != '-'");
if($SQL1->num_rows > 0) {
    while ($SQL1R = $SQL1->fetch_object()) {
        CMS::$SQL->Prepare("UPDATE users SET secret_key_2 = '-' WHERE id = ?");
        CMS::$SQL->Execute($SQL1R->id);

        ASE::Console('ASE access removed from: '.$SQL1R->username.'. User is no longer a staff member.');
    }
}


$this->Define('stats_1', CMS::$SQL->Query("SELECT id FROM users")->num_rows);
$this->Define('stats_2', CMS::$SQL->Query("SELECT id FROM users WHERE online = '1'")->num_rows);
$this->Define('stats_3', CMS::$SQL->Query("SELECT id FROM feedback")->num_rows);
$this->Define('stats_4', CMS::$SQL->Query("SELECT id FROM applications")->num_rows);


$this->LoadTpl('page');
?>