<?php

if(Users::SessionHasRank(1)) {
    $this->Map('/feedback', 'page.horizon.php');
}

?>