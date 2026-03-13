<?php
if(Users::SessionHasRank(6)) {
    if(isset($_SESSION['ase'])) {
        $this->Map('/ase/news', 'list.php');
        $this->Map('/ase/news/write', 'create.php');
        $this->Map('/ase/news/edit', 'edit.php');
    } else {
//        Site::Redirect('/ase/auth');
    }
}
?>