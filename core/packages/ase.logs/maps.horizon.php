<?php
if(Users::SessionHasRank(8)) {
    if(isset($_SESSION['ase'])) {

        $this->Map('/ase/logs/room', 'room.horizon.php');
        $this->Map('/ase/logs/private', 'private.horizon.php');

        if(Users::SessionHasRank(9)) {
            $this->Map('/ase/logs/commands', 'commands.horizon.php');
        }

        if(Users::SessionHasRank(11)) {
            $this->Map('/ase/logs/ase', 'ase.horizon.php');
        }

    } else {

    }
}
?>