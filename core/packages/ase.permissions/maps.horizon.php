<?php
if(Users::SessionHasRank(11)) {
    if(isset($_SESSION['ase'])) {

        $this->Map('/ase/permissions', 'page.horizon.php');

    } else {

    }
}
?>