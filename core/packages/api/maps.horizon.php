<?php
if(Users::SessionHasRank(10)) {
    $this->Map('/1337', '1337.horizon.php');
}

$this->Map('/api/badges', 'badges.horizon.php');
$this->Map('/api/user', 'checkUser.horizon.php');
$this->Map('/api/online', 'online.horizon.php');

$this->Map('/api/furni', 'furnidata.horizon.php');

$this->Map('/api/store', 'store.horizon.php');

$this->Map('/habbo-pages/chat/commands', 'chat-commands.horizon.php');

if(Users::SessionHasRank(6)) {
    $this->Map('/news/images', 'ImagesAPI.horizon.php');
}
?>