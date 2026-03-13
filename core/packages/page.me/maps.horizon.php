<?php

if(Users::SessionHasRank(1)) {
    $this->Map('/me', 'page.horizon.php');

}

?>