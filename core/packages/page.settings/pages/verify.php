<?php

if(isset($_GET['mail']))
{
    if(isset($_GET['code']))
    {
        if($_GET['mail'] == Users::$Session->GetFromDb('mail'))
        {
            if($_GET['code'] == Users::$Session->GetFromDb('account_created'))
            {
                if(Users::$Session->GetFromDb('online') == "1") {
                    // User is online, can't update rank.
                    Site::Redirect('/settings/contact?online');
                } else {
                    // ALL SET! VERIFY.
                    Users::$Session->Update('mail_verified', '1');
                    Users::$Session->Update('rank', '2');
                    Site::Redirect('/settings/contact?verified');
                }
            } else {
                // Code isn't correct.
                Site::Redirect('/settings/contact?error');
            }
        } else {
            // Mail isn't correct.
            Site::Redirect('/settings/contact?error');
        }
    } else {
        // No code set, redirect to error page.
        Site::Redirect('/settings/contact?error');
    }
} else {
    // No mail set, redirect to error page.
    Site::Redirect('/settings/contact?error');
}

?>