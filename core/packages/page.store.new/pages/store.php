<?php
$this->Title = 'Muntjes';

if(isset($_GET['error']))
{
    if($_GET['error'] == "unknown") {
        $Alert = AlertNoTitle::Danger('An unknown error occurred. Please try again!');
    }

    if($_GET['error'] == "online") {
        $Alert = AlertNoTitle::Danger('The user you filled in is online!');
    }
}

use \Selly as Selly;
Selly\Client::authenticate(Config::R('selly_mail'), Config::R('selly_token'));

if(isset($_POST['payment_method']))
{
    if(isset($_POST['shop_username']) && Users::UserExists($_POST['shop_username']))
    {
        if(isset($_SESSION['order_id']))
        {
            unset($_SESSION['order_id']);
        }

        $_SESSION['product_id'] = $_POST['product'];
        $_SESSION['shop_username'] = $_POST['shop_username'];

        if($_POST['payment_method'] == '1') { $pay = 'PayPal'; }
//        if($_POST['payment_method'] == '2') { $pay = 'Stripe'; }
        if($_POST['payment_method'] == '3') { $pay = 'Bitcoin'; }
        if($_POST['payment_method'] == '4') { $pay = 'Litecoin'; }
        if($_POST['payment_method'] == '5') { $pay = 'Ethereum'; }
        if($_POST['payment_method'] == '6') { $pay = 'Ripple'; }

        $payment = new Selly\Payments;
        $execute = $payment->create([
            'title' => Site::ShopInfo($_POST['product'], 'name').' for '.$_POST['shop_username'],
            'product_title' => Site::ShopInfo($_POST['product'], 'name').' for '.$_POST['shop_username'],
            'gateway' => $pay,
            'email' => Users::$Session->GetFromDb('mail'),
            'value' => Site::ShopInfo($_POST['product'], 'price'),
            'currency' => 'EUR',
            'return_url' => 'https://fludgehotel.nl/store/status',
            'webhook_url' => 'https://www.fludgehotel.nl/api/store'
        ]);

        $_SESSION['selly_url'] = $execute->url;
        Site::Redirect('/store/redirect?step=1');
    } else {
        // No username is set / user does not exists!
        Site::Redirect('/store?error=unknown');
    }
}


$this->LoadTpl('store');
?>