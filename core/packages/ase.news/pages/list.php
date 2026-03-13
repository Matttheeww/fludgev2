<?php
$this->Title = "News articles";

ASE::NewLog('Page: news list');

if(isset($_GET['success'])) {
    $Alert = Alert::Success('Great job!', 'Your article is updated!');
}
if(isset($_GET['deleted'])) {
    $Alert = Alert::Success('Great job!', 'Your article is deleted!');
}


$this->LoadTpl('list');
?>