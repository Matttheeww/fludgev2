<?php

if(!isset(CMS::$Router->Request->SubUrls[0])) {
    Site::Redirect('/ase');
}

//$UserID = Users::$Session->GetFromDb('id');
$url = substr(CMS::$Router->Request->SubUrls[0], 1);
$SQL1 = CMS::$SQL->Query("SELECT * FROM cms_news WHERE id = '$url'");
if($SQL1->num_rows > 0) {
    while ($SQL1R = $SQL1->fetch_object()) {

        $this->Title = "Edit article";

        ASE::NewLog('Edit article: '.$SQL1R->title);

        if(isset($_POST['delete_article'])) {
            CMS::$SQL->Prepare("DELETE FROM cms_news WHERE id = ?");
            CMS::$SQL->Execute($SQL1R->id);
            ASE::NewLog('Article removed: #'.$_POST['delete_article']);
            Site::Redirect('/ase/news?deleted');
        }

        if(isset($_POST['title'])) {
            CMS::$SQL->Prepare("UPDATE cms_news SET title = ?, longstory = ?, image = ? WHERE id = ?");
            CMS::$SQL->Execute(htmlspecialchars($_POST['title']), $_POST['content'], htmlspecialchars($_POST['image']), $url);

            ASE::NewLog('Article edited: '.htmlspecialchars($_POST['title']));

            Site::Redirect('/ase/news?success');
        }

        $this->Define('id', $SQL1R->id);
        $this->Define('title', $SQL1R->title);
        $this->Define('content', $SQL1R->longstory);
        $this->Define('image', $SQL1R->image);


        $this->LoadTpl('edit');
    }
} else {
    Site::Redirect('/ase/news');
}

?>