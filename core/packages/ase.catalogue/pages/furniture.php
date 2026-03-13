<?php
$this->Title = "Catalogue Furniture";

if(!isset(CMS::$Router->Request->SubUrls[0])) {
    Site::Redirect('/ase/catalogue');
}

$url = substr(CMS::$Router->Request->SubUrls[0], 1);
$SQL1 = CMS::$SQL->Query("SELECT * FROM catalog_pages WHERE id = $url");
if($SQL1->num_rows > 0) {

    while ($SQL1R = $SQL1->fetch_object()) {
        $this->Define('catalog_name', $SQL1R->caption);
    }

    if(isset($_POST['delete_furni']))
    {
        CMS::$SQL->Prepare("UPDATE catalog_items SET page_id = ? WHERE id = ?");
        CMS::$SQL->Execute('171', $_POST['delete_furni']);
    }
} else {
    Site::Redirect('/ase/catalogue');
}


$this->LoadTpl('furniture');
?>