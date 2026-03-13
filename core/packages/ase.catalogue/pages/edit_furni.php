<?php
$this->Title = "Edit furni";

if(!isset(CMS::$Router->Request->SubUrls[0])) {
    Site::Redirect('/ase');
}

//$UserID = Users::$Session->GetFromDb('id');
$url = substr(CMS::$Router->Request->SubUrls[0], 1);
$SQL1 = CMS::$SQL->Query("SELECT * FROM catalog_items WHERE id = $url LIMIT 1");
if($SQL1->num_rows > 0) {
    if(isset($_POST['page_id']))
    {
        CMS::$SQL->Prepare("
          UPDATE catalog_items SET 
          page_id = ?, 
          item_ids = ?, 
          catalog_name = ?, 
          cost_credits = ?, 
          cost_points = ?, 
          points_type = ?,
          amount = ?
          WHERE id = ?
        ");

        CMS::$SQL->Execute(
            $_POST['page_id'],
            $_POST['item_ids'],
            $_POST['catalog_name'],
            $_POST['cost_credits'],
            $_POST['cost_points'],
            $_POST['points_type'],
            $_POST['amount'],
            $_POST['edit_id']
        );

        Site::Redirect('/'.Site::Url());
    }

    while ($SQL1R = $SQL1->fetch_object()) {
        $this->Define('edit_id', $SQL1R->id);
        $this->Define('page_id', $SQL1R->page_id);
        $this->Define('catalog_name', $SQL1R->catalog_name);
        $this->Define('item_ids', $SQL1R->item_ids);
        $this->Define('cost_credits', $SQL1R->cost_credits);
        $this->Define('cost_points', $SQL1R->cost_points);
        $this->Define('points_type', $SQL1R->points_type);
        $this->Define('amount', $SQL1R->amount);
    }
} else {
    Site::Redirect('/ase');
    die;
}


$this->LoadTpl('edit_furni');

?>