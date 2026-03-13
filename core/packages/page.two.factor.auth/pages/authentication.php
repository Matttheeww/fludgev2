<?php
$this->Title = '2FA Authentication';

if(isset($_POST['auth']))
{
    $ga = new GoogleAuthenticator();

    if (!$ga->checkCode(Users::$Session->GetFromDb('secret_key_1'), $_POST['auth'])) {
        $Alert = AlertNoTitle::Danger('Wrong auth code!');
        ASE::NewLog('USER Auth: Incorrect code!');
    } else {
        $_SESSION['two_factor'] = Users::$Session->GetFromDb('password');
        ASE::NewLog('USER Auth: Success!');
        Site::Redirect('/me');
    }
}



$this->LoadTpl('authentication');
?>