<?php

if(Users::SessionHasRank(1)) {
//    if(Users::$Session->GetFromDb('mail_verified') === "1") {
        $this->Map('/apply', 'page.php');
//    }
}

?>