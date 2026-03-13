<?php
$this->Title = 'Sollicitaties';

ASE::NewLog('Page: Applications');

if(isset($_POST['delete']))
{
    CMS::$SQL->Prepare("DELETE FROM applications WHERE id = ?");
    CMS::$SQL->Execute($_POST['delete']);

    $Alert = Alert::Success("Success!", "Sollicitatie is verwijderd.");
}


$this->LoadTpl('page');
?>