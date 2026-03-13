<?php

if(Users::SessionHasRank(1))
{
    $user_id = Users::$Session->GetFromDb('id');
    $SQL1 = CMS::$SQL->Query("SELECT * FROM bans WHERE user_id = '$user_id'");
    if($SQL1->num_rows > 0) {
        while ($SQL1R = $SQL1->fetch_object()) {

            if(Site::Url() != 'banned')
            {
                if(Site::Url() != 'logout')
                {
                    Site::Redirect('/banned');
                }
            }

            $this->Map('/banned', 'page.horizon.php');

        }
    }
}

$user_ip = CMS::GetIpAddress();
$SQL1 = CMS::$SQL->Query("SELECT * FROM bans WHERE ip = '$user_ip' AND type = 'ip'");
if($SQL1->num_rows > 0) {
    while ($SQL1R = $SQL1->fetch_object()) {

        if(Site::Url() != 'banned')
        {
            if(Site::Url() != 'logout')
            {
                Site::Redirect('/banned');
            }
        }

        $this->Map('/banned', 'page.horizon.php');

    }
}

?>