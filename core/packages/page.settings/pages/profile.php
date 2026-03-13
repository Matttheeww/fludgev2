<?php
$this->Title = 'Profile settings';

if(isset($_POST['biography'])) {
    if(Site::Hash($_POST['current_password']) == Users::$Session->GetFromDb('password')) {
        Users::$Session->Update('profile_bio', htmlspecialchars($_POST['biography']));
        $Alert = Alert::Success('Success!', 'Your bio has been updated!');
    } else {
        $Alert = Alert::Danger('Something went wrong!', 'Password is incorrect!');
    }
}

if(isset($_POST['youtube'])) {
    if(Site::Hash($_POST['current_password']) == Users::$Session->GetFromDb('password')) {
        Users::$Session->Update('profile_youtube', htmlspecialchars($_POST['youtube']));
        $Alert = Alert::Success('Success!', 'Settings saved!');
    } else {
        $Alert = Alert::Danger('Something went wrong!', 'Password is incorrect!');
    }
}

$this->LoadTpl('profile');
?>