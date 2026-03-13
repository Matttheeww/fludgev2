<?php

if(Users::SessionHasRank(1)) {
    if(Users::$Session->GetFromDb('two_factor') == '1' && !isset($_SESSION['two_factor']))
    {
        if(Users::$Session->GetFromDb('secret_key_1') == "") {
            $this->Map('/auth', 'NewAuth.horizon.php');
        } else {
            $this->Map('/auth', 'Auth.horizon.php');
        }

    }
}

?>