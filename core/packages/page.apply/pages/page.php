<?php
$this->Title = "Solliciteren";

if(isset($_POST['contact'])) {

    if(!is_numeric($_POST['rank'])) {
        $Alert = AlertNoTitle::Danger('Er is iets misgegaan!');
    } else {
        CMS::$SQL->Insert('applications', Array(
            'user_id' => Users::$Session->GetFromDb('id'),
            'rank_id' => htmlspecialchars($_POST['rank']),
            'contact' => htmlspecialchars($_POST['contact']),
            'content' => htmlspecialchars($_POST['content']),
			'leeftijd' => htmlspecialchars($_POST['leeftijd']),
			'waarom' => htmlspecialchars($_POST['waarom']),
            'timestamp' => time()
        ));
        $Alert = Alert::Success('Success!', 'We hebben je sollicitatie ontvangen, bedankt!');
    }

}

$this->LoadTpl('page');
?>