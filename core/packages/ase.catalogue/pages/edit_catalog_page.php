<?php

if(!isset(CMS::$Router->Request->SubUrls[0])) {
    Site::Redirect('/ase/catalogue');
}

//$UserID = Users::$Session->GetFromDb('id');
$url = substr(CMS::$Router->Request->SubUrls[0], 1);
$SQL1 = CMS::$SQL->Query("SELECT * FROM catalog_pages WHERE id = $url");
if($SQL1->num_rows > 0) {
    while ($SQL1R = $SQL1->fetch_object()) {

        $this->Title = "Edit catalog page";

        if(isset($_POST['edit_id'])) {
            CMS::$SQL->Prepare("UPDATE catalog_pages SET
            caption = ?,
            parent_id = ?,
            icon_color = ?,
            icon_image = ?,
            visible = ?,
            enabled = ?,
            min_rank = ?,
            order_num = ?,
            page_text1 = ?,
            page_text2 = ?,
            page_text_details = ?,
            page_teaser = ?
            WHERE id = ?");

            CMS::$SQL->Execute(
                $_POST['caption'],
                $_POST['parent_id'],
                $_POST['icon_color'],
                $_POST['icon_image'],
                $_POST['visible'],
                $_POST['enabled'],
                $_POST['min_rank'],
                $_POST['order_num'],
                $_POST['page_text1'],
                $_POST['page_text2'],
                $_POST['page_text_details'],
                $_POST['page_teaser'],
                $_POST['edit_id']);

            Site::Redirect('/ase/catalogue/edit/'.$SQL1R->id);
        }

        $this->Define('id', htmlspecialchars($SQL1R->id));
        $this->Define('caption', htmlspecialchars($SQL1R->caption));
        $this->Define('parent_id', htmlspecialchars($SQL1R->parent_id));
        $this->Define('icon_color', htmlspecialchars($SQL1R->icon_color));
        $this->Define('icon_image', htmlspecialchars($SQL1R->icon_image));
        $this->Define('visible', htmlspecialchars($SQL1R->visible));
        $this->Define('enabled', htmlspecialchars($SQL1R->enabled));
        $this->Define('min_rank', htmlspecialchars($SQL1R->min_rank));
        $this->Define('club_only', htmlspecialchars($SQL1R->club_only));
        $this->Define('order_num', htmlspecialchars($SQL1R->order_num));
        $this->Define('page_text1', htmlspecialchars($SQL1R->page_text1));
        $this->Define('page_text2', htmlspecialchars($SQL1R->page_text2));
        $this->Define('page_text_details', htmlspecialchars($SQL1R->page_text_details));
        $this->Define('page_teaser', htmlspecialchars($SQL1R->page_teaser));


        $this->LoadTpl('edit_catalog_page');
    }
} else {
    Site::Redirect('/ase/catalogue');
}

?>