<?php
$this->Title = 'Authentication';

if(isset($_POST['auth']))
{
    $ga = new GoogleAuthenticator();

    if (!$ga->checkCode(Users::$Session->GetFromDb('secret_key_2'), $_POST['auth'])) {
        $Alert = AlertNoTitle::Danger('Incorrect auth code!');
        ASE::NewLog('Authentication: Incorrect code!');
    } else {
        $_SESSION['ase'] = Users::$Session->GetFromDb('password');
        ASE::NewLog('Authentication: Success!');
        Site::Redirect('/ase/dashboard');
    }
}

$this->LoadTpl('authenticate');
?>