<?php
$this->Title = 'Radio';

if(!isset(CMS::$Router->Request->SubUrls[0])) {
    Site::Redirect('/radio/pieter');
}

$url = substr(CMS::$Router->Request->SubUrls[0], 1);
$SQL1 = CMS::$SQL->Query("SELECT * FROM users WHERE country_code >= 7 AND username = '$url' ORDER BY country_code DESC LIMIT 1");
if($SQL1->num_rows > 0) {
    while ($SQL1R = $SQL1->fetch_object()) {
        $this->Define('staff_card', '
            <div class="card">
            <div class="card-body">
            <a href="/profile/'.$SQL1R->username.'">
            <img data-toggle="tooltip" data-placement="top" title="Go to my profile!" align="right" src="https://www.habbo.com/habbo-imaging/avatarimage?figure='.$SQL1R->look.'&direction=2&head_direction=3&action&size=0&gesture=sml" />
            </a>
			'.($SQL1R->online == '1' ? '<img src="/core/assets/images/online.gif" />' : '<img src="/core/assets/images/offline.gif" />').'
			 <br />
            <strong>Naam: '.$SQL1R->username.'</strong><br />
           
            Team: '.htmlspecialchars($SQL1R->team).'
            <br />
            Motto: '.htmlspecialchars($SQL1R->motto).'
            <br />
            </div>
            </div>
        ');
    }
} else {
    Site::Redirect('/radio/pieter');
}

$this->LoadTpl('page');
?>

