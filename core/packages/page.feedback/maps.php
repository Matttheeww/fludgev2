<?php

if(Users::SessionHasRank(1)) {
    $this->Map('/feedback', 'page.php');
}

?>