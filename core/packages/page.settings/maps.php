<?php

if(Users::SessionHasRank(1)) {
    if(Users::$Session->GetFromDb('mail_verified') === "0") {
        $this->Map('/verify', 'verify.php');
    }

    $this->Map('/settings', 'home.php');
    $this->Map('/settings/contact', 'contact.php');
    $this->Map('/settings/profile', 'profile.php');
    $this->Map('/settings/password', 'password.php');
}

?>