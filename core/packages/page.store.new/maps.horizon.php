<?php
if(Users::SessionHasRank(1)) {

    $this->Map('/store', 'store.horizon.php');
    $this->Map('/store/diamonds', 'diamonds.horizon.php');
    $this->Map('/store/vip', 'vip.horizon.php');
    $this->Map('/store/customs', 'customs.horizon.php');
	$this->Map('/store/badges', 'badges.horizon.php');
	$this->Map('/store/statue', 'statue.horizon.php');

    if(isset($_SESSION['selly_url'])) {
        $this->Map('/store/redirect', 'redirect.horizon.php');
    }

    if(isset($_SESSION['order_id'])) {
        $this->Map('/store/status', 'status.horizon.php');
    }
}
?>