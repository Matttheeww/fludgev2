<?php

if(Users::SessionHasRank(1)) {
    $this->Map('/stats', 'page.horizon.php');
}

?>