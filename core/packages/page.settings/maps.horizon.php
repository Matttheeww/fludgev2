<?php

if(Users::SessionHasRank(1)) {
    if(Users::$Session->GetFromDb('mail_verified') === "0") {
        $this->Map('/verify', 'verify.horizon.php');
    }

    $this->Map('/settings', 'home.horizon.php');
    $this->Map('/settings/contact', 'contact.horizon.php');
    $this->Map('/settings/profile', 'profile.horizon.php');
    $this->Map('/settings/password', 'password.horizon.php');
}

?>