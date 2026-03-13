<?php

if(isset($_POST['loginusername']))
{
    $Error = Users::Login($_POST['loginusername'], $_POST['loginpassword']);

    if (isset($_SESSION['username']))
    {
        if (isset($_POST['rememberme']))
        {
            setcookie('loginusername', $_POST['loginusername'], time() + 365 * 24 * 60 * 60, '/');
        }

        if (isset($_POST['page']))
        {
            Site::Redirect($_POST['page']);
        }

        Site::Redirect('/me');
    }

    $_SESSION['login_error'] = $Error;
    Site::Redirect('/index');
}

?>