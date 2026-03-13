<?php
if(Users::SessionHasRank(6)) {
    if(isset($_SESSION['ase'])) {
        $this->Map('/ase', 'page.php');
        $this->Map('/ase/dashboard', 'page.php');
    } else {
//        Site::Redirect('/ase/auth');
    }
}
?>