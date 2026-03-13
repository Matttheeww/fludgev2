<?php
$this->Title = 'Redirect..';

use \Selly as Selly;
Selly\Client::authenticate(Config::R('selly_mail'), Config::R('selly_token'));

if(isset($_GET['step']))
{
    if($_GET['step'] == '1')
    {
        echo '<iframe src="'.$_SESSION['selly_url'].'" style="width:0;height:0;border:0; border:none;"></iframe>';
    }
    if($_GET['step'] == '2') {
        $orders = new Selly\Orders;
        $_SESSION['order_id'] = reset($orders->list(1))->id;
        Site::Redirect($_SESSION['selly_url']);
    }
}


$this->LoadTpl('redirect');
?>