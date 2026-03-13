<?php
$this->Title = 'Change password';

if(isset($_POST['new_password'])) {
    if(Site::Hash($_POST['current_password']) == Users::$Session->GetFromDb('password')) {
        Users::$Session->Update('password', Site::Hash($_POST['new_password']));
        $Alert = Alert::Success('Success!', 'Your password has been changed');
    } else {
        $Alert = Alert::Danger('Something went wrong!', 'Incorrect password');
    }
}

$this->LoadTpl('password');
?>