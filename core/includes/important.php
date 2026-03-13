<?php
if(Users::SessionHasRank(1)
    && Users::$Session->GetFromDb('two_factor') == '1'
    && !isset($_SESSION['two_factor'])
    && Site::Url() != "auth")
{
    Site::Redirect('/auth');
}
if(Users::SessionHasRank(1)) {
    if(!isset($_SESSION['voted'])) {
        $_SESSION['voted'] = 'set';
        Site::Redirect('https://findretros.com/servers/lebbohotel/vote');
    }
}

?>


