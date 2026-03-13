<?php
if(Users::SessionHasRank(9)) {
    if(isset($_SESSION['ase'])) {

        $this->Map('/ase/badge/add', 'page.horizon.php');

    } else {

    }
}
?>