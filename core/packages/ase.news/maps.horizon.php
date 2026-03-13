<?php
if(Users::SessionHasRank(6)) {
    if(isset($_SESSION['ase'])) {
        $this->Map('/ase/news', 'list.horizon.php');
        $this->Map('/ase/news/write', 'create.horizon.php');
        $this->Map('/ase/news/edit', 'edit.horizon.php');
    } else {
//        Site::Redirect('/ase/auth');
    }
}
?>