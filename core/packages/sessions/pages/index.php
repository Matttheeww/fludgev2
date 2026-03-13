<?php

if (Users::$Session !== false)
{
    Site::Redirect('/me');
    die;
}

$this->Title = 'Index';

$this->Define('Error', '');

if(isset($_GET['done'])) {
    $_SESSION['done'] = '1';
}

if (isset($_SESSION['login_error']))
{
    $errors = Array(
        1 => 'Oops, this username does not exists...',
        2 => 'Incorrect password');

    $this->Define('Error', Alert::Info('Something went wrong!', $errors[$_SESSION['login_error']]));

    unset($_SESSION['login_error']);
}

$this->LoadTpl('index');

?>