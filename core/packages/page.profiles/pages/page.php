<?php

if(!isset(CMS::$Router->Request->SubUrls[0])) {
    $user_id = Users::$Session->GetFromDb('id');
    if(Users::SessionHasRank(1)) {
        $SQL1 = CMS::$SQL->Query("SELECT username FROM username WHERE id = '$user_id' LIMIT 1");
        if($SQL1->num_rows > 0) {
            while ($SQL1R = $SQL1->fetch_object()) {
                Site::Redirect('/profile/'.$SQL1R->username);
            }
        } else {
            Site::Redirect('/error');
        }
    } else {
        Site::Redirect('/error');
    }
}

//$UserID = Users::$Session->GetFromDb('id');
$url = substr(CMS::$Router->Request->SubUrls[0], 1);
$SQL1 = CMS::$SQL->Query("SELECT * FROM users WHERE username = '$url' LIMIT 1");
if($SQL1->num_rows > 0) {
    while ($SQL1R = $SQL1->fetch_object()) {

        $this->Title = $SQL1R->username;

        if(Users::SessionHasRank(1)) { // Logged in actions
            // Post comment
            if(isset($_POST['comment'])) {
                if($_POST['comment'] == "") {
                } else {
                    CMS::$SQL->Insert('users_profile_messages', Array(
                        'user_id_from' => Users::$Session->GetFromDb('id'),
                        'user_id_to' => Users::Name2Id($url),
                        'message' => htmlspecialchars($_POST['comment']),
                        'timestamp' => time()
                    ));
                }
            }
        }

        $this->Define('profile_id', $SQL1R->id);
        $this->Define('profile_username', $SQL1R->username);
        $this->Define('profile_motto', htmlspecialchars($SQL1R->motto));
        $this->Define('profile_look', $SQL1R->look);
        $this->Define('profile_rank', Users::rankName($SQL1R->rank));
        $this->Define('profile_registered', Site::Date($SQL1R->account_created));
        $this->Define('profile_last_online', Site::Date($SQL1R->last_online));
        $this->Define('profile_credits', $SQL1R->credits);
        $this->Define('profile_diamonds', Users::CurrencyEx('5', $SQL1R->id));

        if($SQL1R->profile_bio == '')
        {
            $this->Define('profile_biography', $SQL1R->username.' heeft nog geen profiel bericht geschreven.');
        } else {
            $this->Define('profile_biography', $SQL1R->profile_bio);
        }

        $this->Define('profile_yt', $SQL1R->profile_youtube);

        $this->LoadTpl('page');
    }
} else {
    Site::Redirect('/error');
}

?>