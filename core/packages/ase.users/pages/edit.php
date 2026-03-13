<?php

if(!isset(CMS::$Router->Request->SubUrls[0])) {
    Site::Redirect('/error');
}

//$UserID = Users::$Session->GetFromDb('id');
$url = substr(CMS::$Router->Request->SubUrls[0], 1);
$SQL1 = CMS::$SQL->Query("SELECT * FROM users WHERE id = $url");
if($SQL1->num_rows > 0) {
    while ($SQL1R = $SQL1->fetch_object()) {

        if(Users::SessionHasRank(9)) {
            if(isset($_POST['reset_password'])) {
                $new_password = Site::Hash(time());

                CMS::$SQL->Prepare('UPDATE users SET password = ? WHERE id = ?');
                CMS::$SQL->Execute($new_password, $_POST['reset_password']);

                ASE::NewLog('Password reset: '.Users::Id2Name($_POST['reset_password']));

                $Alert = Alert::Success('New password: ', time());
            }
        }

        $this->Title = "Edit user";

        ASE::NewLog('Edit user: '.$SQL1R->username);

        if(isset($_POST['pos']))
        {
            CMS::$SQL->Prepare("UPDATE users SET site_pos = ?, site_dir = ? WHERE id = ?");
            CMS::$SQL->Execute($_POST['pos'], $_POST['dir'], $SQL1R->id);
        }

//        if(isset($_POST['edit_id'])) {
//            CMS::$SQL->Prepare("UPDATE cms_news SET title = ?, longstory = ?, image = ? WHERE id = ?");
//            CMS::$SQL->Execute(htmlspecialchars($_POST['edit_title']), $_POST['content'], htmlspecialchars($_POST['image']), $url);
//
//            Site::Redirect('/ase/news?success');
//        }

        $this->Define('edit_id', $SQL1R->id);
        $this->Define('edit_username', $SQL1R->username);
        $this->Define('edit_mail', $SQL1R->mail);
        $this->Define('edit_look', $SQL1R->look);
        $this->Define('edit_ip_register', $SQL1R->ip_register);
        $this->Define('edit_ip_current', $SQL1R->ip_current);
        $this->Define('edit_credits', $SQL1R->credits);


        $this->LoadTpl('edit');
    }
} else {
    Site::Redirect('/ase/users');
}

?>