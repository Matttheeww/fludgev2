<?php
$this->Title = 'Waardes';

if(isset($_POST['subject'])) {

    if(!is_numeric($_POST['category'])) {
        $Alert = AlertNoTitle::Danger('Er is iets misgegaan!');
    } else {
        CMS::$SQL->Insert('feedback', Array(
            'user_id' => Users::$Session->GetFromDb('id'),
            'subject' => htmlspecialchars($_POST['subject']),
            'content' => htmlspecialchars($_POST['content']),
            'category' => htmlspecialchars($_POST['category']),
            'timestamp' => time()
        ));
        $Alert = Alert::Success('Success!', 'We hebben je feedback ontvangen!');
    }

}

$this->LoadTpl('page');


?>

