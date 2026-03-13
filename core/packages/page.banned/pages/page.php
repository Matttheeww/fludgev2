<?php
$this->Title = 'Verbannen';

if(Users::SessionHasRank(1))
{
    $user_id = Users::$Session->GetFromDb('id');
    $SQL1 = CMS::$SQL->Query("SELECT * FROM bans WHERE user_id = '$user_id'");
    if($SQL1->num_rows > 0) {
        while ($SQL1R = $SQL1->fetch_object()) {

            if($SQL1R->ban_reason == '') {
                $this->Define('ban_reason', 'Geen reden opgegeven.');
            } else {
                $this->Define('ban_reason', $SQL1R->ban_reason);
            }

            $this->Define('ban_expire', Site::Date($SQL1R->ban_expire));
        }
    }
}

$user_ip = CMS::GetIpAddress();
$SQL1 = CMS::$SQL->Query("SELECT * FROM bans WHERE ip = '$user_ip' AND type = 'ip'");
if($SQL1->num_rows > 0) {
    while ($SQL1R = $SQL1->fetch_object()) {
        $this->Define('Username', Users::Id2Name($SQL1R->user_id));

        if($SQL1R->ban_reason == '') {
            $this->Define('ban_reason', 'Geen reden opgegeven.');
        } else {
            $this->Define('ban_reason', $SQL1R->ban_reason);
        }

        $this->Define('ban_expire', Site::Date($SQL1R->ban_expire));
    }
}




$this->LoadTpl('page');
?>