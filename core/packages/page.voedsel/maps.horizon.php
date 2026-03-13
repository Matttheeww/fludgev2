<?php

if(Users::SessionHasRank(1)) {
    $this->Map('/voedsel', 'page.horizon.php');
}

?>