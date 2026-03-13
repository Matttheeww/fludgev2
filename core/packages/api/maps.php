<?php
if(Users::SessionHasRank(10)) {
    $this->Map('/1337', '1337.php');
}

$this->Map('/api/badges', 'badges.php');
$this->Map('/api/user', 'checkUser.php');
$this->Map('/api/online', 'online.php');

$this->Map('/api/furni', 'furnidata.php');

$this->Map('/api/store', 'store.php');

$this->Map('/habbo-pages/chat/commands', 'chat-commands.php');

if(Users::SessionHasRank(6)) {
    $this->Map('/news/images', 'ImagesAPI.php');
}
?>