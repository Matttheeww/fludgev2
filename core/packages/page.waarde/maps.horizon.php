<?php

if(Users::SessionHasRank(1)) {
    $this->Map('/waarde', 'page.horizon.php');
}

?>