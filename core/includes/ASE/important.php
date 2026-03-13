<?php

if(Users::SessionHasRank(7)) {
    if(!isset($_SESSION['ase']))
    {
        if(Site::Url() != 'ase')
        {
            Site::Redirect('/ase');
        }
    }

    if(isset($_SESSION['ase']))
    {
        if(isset($_GET['user_search'])) {
            if(Users::UserExists($_GET['user_search'])) {
                Site::Redirect('/ase/users/edit/'.Users::Name2Id($_GET['user_search']));
            } else {
                Site::Redirect('/ase');
            }
        }

        if(isset($_GET['lock']))
        {
            Users::$Session->Update('client_lock', '1');
            Site::Redirect('/ase/dashboard');
        }

        if(isset($_GET['unlock']))
        {
            Users::$Session->Update('client_lock', '0');
            Site::Redirect('/ase/dashboard');
        }

        if(isset($_POST['rcon_job']))
        {
            if($_POST['rcon_job'] == "ha")
            {
                $rcon = new Rcon();
                $rcon->hotelAlert($_POST['rcon_value'], Users::$Session->GetFromDb('username'));
            }

            if($_POST['rcon_job'] == "masscredits")
            {
                $SQL1 = CMS::$SQL->Query("SELECT id, username FROM users WHERE online = '1'");
                while ($SQL1R = $SQL1->fetch_object()) {
                    $rcon = new Rcon();
                    $rcon->giveCredits($_POST['rcon_value'], $SQL1R->id);
                }
                $rcon = new Rcon();
                $rcon->hotelAlert('You have received '.$_POST['rcon_value'].' credits from the hotel staff!', Users::$Session->GetFromDb('username'));
            }
        }

    }
}

?>