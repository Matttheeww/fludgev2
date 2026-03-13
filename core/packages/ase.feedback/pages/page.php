<?php
$this->Title = 'Feedback';

ASE::NewLog('Page: Feedback');

if(isset($_POST['delete']))
{
    CMS::$SQL->Prepare("DELETE FROM feedback WHERE id = ?");
    CMS::$SQL->Execute($_POST['delete']);

    $Alert = Alert::Success("Success!", "Feedback got deleted successfully.");
}


$this->LoadTpl('page');
?>