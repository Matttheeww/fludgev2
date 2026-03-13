<?php
$this->Title = 'Authentication';

$ga = new GoogleAuthenticator();
$secret = Users::$Session->GetFromDb('account_created');
$email = Users::$Session->GetFromDb('mail');

$secret = $ga->generateSecret();
$qrCodeUrl =  $ga->getQRCodeGoogleUrl($email, $secret, Config::R('hotel_name').'ASE');

if(isset($_POST['auth_code']) && isset($_POST['secret_key'])) {

    if($ga->checkCode($_POST['secret_key'], $_POST['auth_code'])) {

        Users::$Session->Update('secret_key_2', $_POST['secret_key']);
        Site::Redirect('/ase');

    } else {
        $Alert = AlertNoTitle::Danger('Whoops, something went wrong. Please try again!');
    }
}

$this->Define("QRCode", $qrCodeUrl);
$this->Define("Secret", $secret);

$body = 'hold-transition login-page';

$this->LoadTpl('new_auth');
?>