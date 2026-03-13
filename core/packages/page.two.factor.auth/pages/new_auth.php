<?php
$this->Title = 'Set 2FA Auth';

$ga = new GoogleAuthenticator();
$secret = Users::$Session->GetFromDb('account_created');
$email = Users::$Session->GetFromDb('mail');

$secret = $ga->generateSecret();
$qrCodeUrl =  $ga->getQRCodeGoogleUrl($email, $secret, Config::R('hotel_name').' Hotel - '.Users::$Session->GetFromDb('username'));

if(isset($_POST['auth_code']) && isset($_POST['secret_key'])) {

    if($ga->checkCode($_POST['secret_key'], $_POST['auth_code'])) {

        Users::$Session->Update('secret_key_1', $_POST['secret_key']);
        Site::Redirect('/');

    } else {
        $Alert = AlertNoTitle::Danger('Whoops, something went wrong. Please try again!');
    }
}

$this->Define("QRCode", $qrCodeUrl);
$this->Define("Secret", $secret);


$this->LoadTpl('new_auth');
?>