<?php
$this->Title = 'Account Settings';

if(isset($_POST['theme']))
{
    Users::$Session->Update('theme', htmlspecialchars($_POST['theme']));
    Site::Redirect('/'.Site::Url());
}

$this->LoadTpl('home');
?>