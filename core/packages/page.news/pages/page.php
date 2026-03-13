<?php
if(!isset(CMS::$Router->Request->SubUrls[0])) {
    $SQL1 = CMS::$SQL->Query("SELECT id FROM cms_news WHERE published = '1' ORDER BY id DESC LIMIT 1");
    if($SQL1->num_rows > 0) {
        while ($SQL1R = $SQL1->fetch_object()) {
            Site::Redirect('/news/'.$SQL1R->id);
        }
    } else {
        Site::Redirect('/error');
    }
}

$url = substr(CMS::$Router->Request->SubUrls[0], 1);
$SQL1 = CMS::$SQL->Query("SELECT * FROM cms_news WHERE id = '$url' LIMIT 1");
if($SQL1->num_rows > 0) {
    while ($SQL1R = $SQL1->fetch_object()) {

        $this->Title = $SQL1R->title;

        $this->Define('id', $SQL1R->id);
        $this->Define('title', $SQL1R->title);

        if(Users::SessionHasRank(1)) {
            $this->Define('content', str_replace("{username}", Users::$Session->GetFromDb('username'), $SQL1R->longstory));
        } else {
            $this->Define('content', str_replace("{username}", "Guest", $SQL1R->longstory));
        }

        $this->Define('author', Users::InfoID($SQL1R->author, 'username'));
        $this->Define('author_look', Users::InfoID($SQL1R->author, 'look'));

        $this->LoadTpl('page');
    }
} else {
    Site::Redirect('/error');
}

?>