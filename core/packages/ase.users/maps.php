<?php
if(Users::SessionHasRank(9)) {
    if(isset($_SESSION['ase'])) {

        $this->Map('/ase/users/banned', 'banned.php');
        $this->Map('/ase/users', 'list.php');
        $this->Map('/ase/users/edit', 'edit.php');

    } else {
//        Site::Redirect('/ase/auth');
    }
}
?>