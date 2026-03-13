<?php
$this->Map('/index', 'index.horizon.php');

if (Users::$Session === false)
{
	$this->Map('/register', 'register.horizon.php');
	$this->Map('/login_submit', 'login_submit.horizon.php');
}
else
{
	$this->Map('/logout', 'logout.horizon.php');
}
?>