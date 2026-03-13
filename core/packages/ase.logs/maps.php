<?php
if(Users::SessionHasRank(8)) {
    if(isset($_SESSION['ase'])) {

        $this->Map('/ase/logs/room', 'room.php');
        $this->Map('/ase/logs/private', 'private.php');

        if(Users::SessionHasRank(9)) {
            $this->Map('/ase/logs/commands', 'commands.php');
        }

        if(Users::SessionHasRank(11)) {
            $this->Map('/ase/logs/ase', 'ase.php');
        }

    } else {

    }
}
?>