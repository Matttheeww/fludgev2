<?php
$this->Title = "New(s) article";

ASE::NewLog('Page: new article');

if(isset($_POST['title'])) {
    CMS::$SQL->Insert('cms_news', Array(
        'title' => htmlspecialchars($_POST['title']),
        'shortstory' => 'NA',
        'longstory' => $_POST['content'],
        'comments' => htmlspecialchars($_POST['comments']),
        'image' => htmlspecialchars($_POST['image']),
        'author' => Users::$Session->GetFromDb('id'),
        'date' => date("Y-m-d H:i")
    ));

    ASE::NewLog('Article created: '.htmlspecialchars($_POST['title']));

    $Alert = AlertNoTitle::Success( 'Your article has been posted with success');
}


$this->LoadTpl('create');
?>