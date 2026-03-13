<?php
if(Users::SessionHasRank(9)) {
    if(isset($_SESSION['ase'])) {

        $this->Map('/ase/applications', 'page.php');

    } else {

    }
}
?>