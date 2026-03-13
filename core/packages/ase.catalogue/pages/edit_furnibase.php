<?php

if(!isset(CMS::$Router->Request->SubUrls[0])) {
    Site::Redirect('/ase');
}

//$UserID = Users::$Session->GetFromDb('id');
$url = substr(CMS::$Router->Request->SubUrls[0], 1);
$SQL1 = CMS::$SQL->Query("SELECT * FROM items_base WHERE id = $url LIMIT 1");
if($SQL1->num_rows > 0) {
    while ($SQL1R = $SQL1->fetch_assoc()) {

        $this->Title = 'Edit item base';
        if (isset($_POST['edit'])) {
            foreach($SQL1R as $column => $value) {
                CMS::$SQL->Prepare("UPDATE items_base SET $column = ? WHERE id = ?");
                CMS::$SQL->Execute($_POST[$column], $url);
            }
            Site::Redirect('/'.Site::Url());
        }


        $this->LoadTpl('edit_furnibase');
    }
} else {
    Site::Redirect('/ase');
}

?>