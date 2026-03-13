<?php
$this->Title = 'VIP';

if(isset($_GET['error']))
{
    if($_GET['error'] == "unknown") {
        $Alert = AlertNoTitle::Danger('Een onbekende error heeft zich opgedaan, probeer het opnieuw!');
    }

    if($_GET['error'] == "online") {
        $Alert = AlertNoTitle::Danger('Deze speler is online, je moet offline zijn om VIP te kunnen kopen.');
    }
}

if(isset($_POST['username']))
{
    if(Users::UserExists($_POST['username']))
    {
        // User exists, continue.
        $user = Users::Name2Id($_POST['username']);

        if(Users::InfoID($user, 'online') == '0')
        {
            // User must be offline to finish purchase.
            if(Users::$Session->GetFromDb('pixels') < 300)
            {
                // user does not have enough pixels. Return error.
                $Alert = AlertNoTitle::Danger('Je hebt niet genoeg muntjes om VIP te kopen!');
            } else {
                // ALL SET! CONTINUE.
                CMS::$SQL->Prepare("UPDATE users SET rank = 3 WHERE id = ?");
                CMS::$SQL->Execute($user);

                Users::$Session->Update('pixels', Users::$Session->GetFromDb('pixels') - 300);

                $Alert = AlertNoTitle::Success('We hebben je betaling ontvangen, bedankt!');
            }
        } else {
            // User is online, return error.
            $Alert = AlertNoTitle::Danger('Deze speler is online, je moet offline zijn om VIP te kunnen kopen.');
        }
    } else {
        // User does not exists. Return error.
        $Alert = AlertNoTitle::Danger('Deze speler kunnen we niet vinden.');
    }
}



$this->LoadTpl('vip');
?>