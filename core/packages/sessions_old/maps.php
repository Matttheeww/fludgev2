<?php
$this->Map('/index', 'index.php');

if (Users::$Session === false)
{
	$this->Map('/register', 'register.php');
	$this->Map('/login_submit', 'login_submit.php');
}
else
{
	$this->Map('/logout', 'logout.php');
}
?>