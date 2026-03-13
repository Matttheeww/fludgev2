<?php
if(Users::SessionHasRank(8)) {
    if(isset($_SESSION['ase'])) {

        $this->Map('/ase/feedback', 'page.horizon.php');

    } else {

    }
}
?>