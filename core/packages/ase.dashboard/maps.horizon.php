<?php
if(Users::SessionHasRank(6)) {
    if(isset($_SESSION['ase'])) {
        $this->Map('/ase', 'page.horizon.php');
        $this->Map('/ase/dashboard', 'page.horizon.php');
    } else {
//        Site::Redirect('/ase/auth');
    }
}
?>