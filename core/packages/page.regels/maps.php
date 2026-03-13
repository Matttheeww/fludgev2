<?php

if(Users::SessionHasRank(1)) {
    $this->Map('/regels', 'page.php');
}

?>