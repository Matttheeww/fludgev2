<?php
if(Users::SessionHasRank(1)) {

    $this->Map('/store', 'store.php');
    $this->Map('/store/diamonds', 'diamonds.php');
    $this->Map('/store/vip', 'vip.php');
    $this->Map('/store/customs', 'customs.php');
    $this->Map('/store/packages', 'packages.php');
	$this->Map('/store/badges', 'badges.php');
	$this->Map('/store/statue', 'statue.php');

    if(isset($_SESSION['selly_url'])) {
        $this->Map('/store/redirect', 'redirect.php');
    }

    if(isset($_SESSION['order_id'])) {
        $this->Map('/store/status', 'status.php');
    }
}
?>