<?php
$this->Title = 'Laden...';

use \Selly as Selly;
Selly\Client::authenticate(Config::R('selly_mail'), Config::R('selly_token'));

$orders = new Selly\Orders;
$status = $orders->get($_SESSION['order_id'])->status;

if($status == '100') {
    $Alert = AlertNoTitle::Success('Betaling is succesvol. Heel erg bedankt! <3');
} elseif($status == '53') {
    $Alert = AlertNoTitle::Danger('Eventuele kosten voor de vergoeding ontbreken.');
} elseif($status == '0'){
    $Alert = AlertNoTitle::Danger('We hebben je betaling nog niet ontvangen!');
} else {
    $Alert = AlertNoTitle::Danger('Een onbekende error heeft zich opgedaan!');
}

if($status == '100')
{
    $uid = Users::InfoUN($_SESSION['shop_username'], 'id');
    $pixels = Site::ShopInfo($_SESSION['product_id'], 'pixels');

    CMS::$SQL->Prepare("UPDATE users SET pixels = pixels + ? WHERE id = ?");
    CMS::$SQL->Execute($pixels, $uid);

    unset($_SESSION['product_id']);
    unset($_SESSION['shop_username']);
    unset($_SESSION['order_id']);
    unset($_SESSION['selly_url']);
}



$this->LoadTpl('status');
?>