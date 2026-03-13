<?php

require './core/bootstrap.php';

$Route = CMS::$Router->Load($_SERVER['REQUEST_URI']);

CMS::$Template = new Template($Route['Package']);

CMS::$Template->Title = substr($Route['Page'], 0, -4);

CMS::$Template->Define('Sitename', Config::R('hotel_name'));

CMS::$Template->Define('Online', Site::GetUsersOnline() + '0');

if (Users::$Session !== false)
{
	CMS::$Template->Define('Username', Users::$Session->Name);
	CMS::$Template->DefineArray('User', Users::$Session->Data);
}

CMS::$Template->SetFavicon('/core/assets/images/status_hotel_icon.png');

CMS::$Template->Output($Route['Page'], 'page.htm');
?>
