<?php

if(Users::SessionHasRank(1)) {
    $this->Map('/fastfood', 'fastfood.php');

}