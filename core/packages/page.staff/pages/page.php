<?php
$this->Title = 'Management';

if(!isset(CMS::$Router->Request->SubUrls[0])) {
    Site::Redirect('/management/Dylan');
}

$url = substr(CMS::$Router->Request->SubUrls[0], 1);
$SQL1 = CMS::$SQL->Query("SELECT * FROM users WHERE rank >= 6 AND username = '$url' ORDER BY rank DESC LIMIT 1");
if($SQL1->num_rows > 0) {
    while ($SQL1R = $SQL1->fetch_object()) {
        $this->Define('staff_card', '
            <div class="card">
            <div class="card-body">
            <a href="/profile/'.$SQL1R->username.'">
            <img data-toggle="tooltip" data-placement="top" title="Go to my profile!" align="right" src="https://www.habbo.com/habbo-imaging/avatarimage?figure='.$SQL1R->look.'&direction=2&head_direction=3&action&size=0&gesture=sml" />
            </a>
            <strong>Naam: '.$SQL1R->username.'</strong><br />
            '.($SQL1R->online == '1' ? '<img src="/core/assets/images/online.gif" />' : '<img src="/core/assets/images/offline.gif" />').'
            <span class="badge" style="background-color:'.Users::rankColor($SQL1R->rank).'; color:white;">'.Users::rankName($SQL1R->rank).'</span>
            <br />
            Motto: '.htmlspecialchars($SQL1R->motto).'
            <br />
            </div>
            </div>
        ');
    }
} else {
    Site::Redirect('/management/Elissa');
}

$this->LoadTpl('page');
?>

