<?php
$this->Title = "Catalogue List";

if(isset($_POST['find'])) {
    $id = $_POST['item_id'];
    Site::Redirect('/ase/catalogue/furni/base/'.CMS::$SQL->Query("SELECT item_id FROM items WHERE id = '$id' LIMIT 1")->fetch_object()->item_id);
}

if(isset($_POST['add'])) {
    CMS::$SQL->Insert('catalog_pages', Array(
        'parent_id' => '47',
        'caption_save' => '',
        'caption' => 'NEW PAGE',
        'icon_color' => '1',
        'icon_image' => '28',
        'visible' => '1',
        'enabled' => '1',
        'min_rank' => '7',
        'club_only' => '0',
        'order_num' => '1',
        'page_layout' => 'default_3x3',
        'page_headline' => '',
        'page_teaser' => '',
        'page_special' => '',
        'page_text1' => '',
        'page_text2' => '',
        'page_text_details' => '',
        'page_text_teaser' => '',
        'vip_only' => '1',
        'includes' => '',
        'room_id' => '0',
    ));

    $Alert = AlertNoTitle::Success('New page added!');
}

$this->LoadTpl('catalog_pages');
?>
