<?php
if(Users::SessionHasRank(9)) {
    if(isset($_SESSION['ase'])) {

        $this->Map('/ase/users/banned', 'banned.horizon.php');
        $this->Map('/ase/users', 'list.horizon.php');
        $this->Map('/ase/users/edit', 'edit.horizon.php');

    } else {
//        Site::Redirect('/ase/auth');
    }
}
?>