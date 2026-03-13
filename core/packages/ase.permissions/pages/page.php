<?php

if(!isset(CMS::$Router->Request->SubUrls[0])) {
    Site::Redirect('/ase');
}

//$UserID = Users::$Session->GetFromDb('id');
$url = substr(CMS::$Router->Request->SubUrls[0], 1);
$SQL1 = CMS::$SQL->Query("SELECT * FROM permissions WHERE id = $url LIMIT 1");
if($SQL1->num_rows > 0) {
    while ($SQL1R = $SQL1->fetch_assoc()) {

        $this->Title = 'Permissions';
        if (isset($_POST['edit'])) {
            foreach($SQL1R as $column => $value) {
                CMS::$SQL->Prepare("UPDATE permissions SET $column = ? WHERE id = ?");
                CMS::$SQL->Execute($_POST[$column], $url);
            }
            Site::Redirect('/'.Site::Url());
        }


        $this->LoadTpl('page');
    }
} else {
    Site::Redirect('/ase');
}

?>