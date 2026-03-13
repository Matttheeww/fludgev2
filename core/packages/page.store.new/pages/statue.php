<?php
$this->Title = 'Standbeeld';

if(isset($_GET['error']))
{
    if($_GET['error'] == "unknown") {
        $Alert = AlertNoTitle::Danger('An unknown error occurred. Please try again!');
    }

    if($_GET['error'] == "online") {
        $Alert = AlertNoTitle::Danger('The user you filled in is online!');
    }
}

if(isset($_POST['product']))
{
    // Check if user exists.
    if(Users::UserExists($_POST['username']))
    {
        $user = Users::Name2Id($_POST['username']);

        if(Users::InfoID($user, 'online') == '1') {
            // User is online, cancel purchase.
            $Alert = AlertNoTitle::Danger('De persoon is online, laat hem/haar eerst offline gaan.');
        } else {
            $product = $_POST['product'];
            $user_pixels = Users::$Session->GetFromDb('pixels');
            $product_price = Site::ShopInfo($product, 'extra_data');

            if($user_pixels < $product_price)
            {
                // User does not have enough pixels.
                $Alert = AlertNoTitle::Danger('Je hebt hier niet genoeg muntjes voor, koop deze eerst!');
            } else {
                // ALL SET! CONTINUE.
                $statue = Site::ShopInfo($product, 'statue');
                $diamonds = Site::ShopInfo($product, 'diamonds');

                CMS::$SQL->Prepare("UPDATE users_currency SET amount = amount + ? WHERE user_id = ? AND type = '5'");
                CMS::$SQL->Execute($diamonds, $user);

                CMS::$SQL->Prepare("UPDATE users SET statue = statue + ? WHERE id = ?");
                CMS::$SQL->Execute($statue, $user);


                Users::$Session->Update('pixels', $user_pixels - $product_price);

                $Alert = AlertNoTitle::Success('Je standbeeld is gekocht, laat dit zsm aan een medewerker weten!');
            }
        }

    } else {
        $Alert = AlertNoTitle::Danger('Deze persoon kunnen we niet vinden!');
    }
}


$this->LoadTpl('statue');
?>