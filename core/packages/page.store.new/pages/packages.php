<?php
$this->Title = 'Pakkettn';

use \Selly as Selly;
Selly\Client::authenticate(Config::R('selly_mail'), Config::R('selly_token'));


$this->LoadTpl('packages');
?>