<?php
$SSO = Site::RandomMD5(32, serialize(time()));

Users::$Session->Update('auth_ticket', $SSO);
Users::$Session->Update('ip_current', CMS::GetIpAddress());

$this->Define('website_url', Config::R('website_url'));
$this->Define('gamedata_texts', Config::R('gamedata_texts').'?v='.time());
$this->Define('gamedata_variables', Config::R('gamedata_variables').'?v='.time());
$this->Define('gamedata_override_texts', Config::R('gamedata_override_texts'));
$this->Define('gamedata_furnidata', Config::R('gamedata_furnidata').'?v='.time());
$this->Define('gamedata_figuredata', Config::R('gamedata_figuredata').'?v='.time());
$this->Define('gamedata_gordon', Config::R('gamedata_gordon'));
$this->Define('gamedata_productdata', Config::R('gamedata_productdata').'?v='.time());
$this->Define('gamedata_swf', Config::R('gamedata_swf'));

$this->Define('emulator_host', Config::R('emulator_host'));
$this->Define('emulator_port', Config::R('emulator_port'));

$this->Define('user_id', Users::$Session->GetFromDb('id'));

$this->Define('SSO', $SSO);
$this->Define('Hash', '-');
$this->Title = "Client";
$this->LoadTpl('client');
?>