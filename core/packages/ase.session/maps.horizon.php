<?php
if(Users::SessionHasRank(6)) {
    if(isset($_SESSION['ase'])) {
        $this->Map('/ase/logout', 'logout.horizon.php');
    } else {

        if(Users::$Session->GetFromDb('secret_key_2') != "")
        {
            $this->Map('/ase', 'authenticate.horizon.php');
        } else {
            $this->Map('/ase', 'new_auth.horizon.php');
        }

    }
}
?>