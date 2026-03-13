<?php
//if(!Users::SessionHasRank(1)) {
//    if(Config::R('maintenance') == '1')
//    {
//        if(Site::Url() != 'maintenance')
//        {
//            Site::Redirect('/maintenance');
//        }
//        $this->Map('/maintenance', 'page.horizon.php');
//    }
//} elseif(Users::SessionHasRank(1)) {
//    if(Config::R('maintenance') == '1')
//    {
//        if(Site::Url() != 'maintenance')
//        {
//            Site::Redirect('/maintenance');
//        }
//        $this->Map('/maintenance', 'page.horizon.php');
//    }
//} elseif(Users::SessionHasRank(5)) {
//    $this->Map('/maintenance', 'page.horizon.php');
//}
$this->Map('/maintenance', 'page.horizon.php');

if(Users::SessionHasRank(5)) {
    $this->Map('/maintenance', 'page.horizon.php');
} elseif(Users::SessionHasRank(1)) {
    if(Config::R('maintenance') == '1')
    {
        if(Site::Url() != 'maintenance')
        {
            Site::Redirect('/maintenance');
        }
        $this->Map('/maintenance', 'page.horizon.php');
    }
} else {
    if(Config::R('maintenance') == '1')
    {
        if(Site::Url() != 'maintenance')
        {
            if(Site::Url() == 'login/submit') {

            } else {
                Site::Redirect('/maintenance');
            }
        }
        $this->Map('/maintenance', 'page.horizon.php');
    }
}

?>