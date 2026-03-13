<?php
$this->Title = 'Diamanten';

if(isset($_GET['error']))
{
    if($_GET['error'] == "unknown") {
        $Alert = AlertNoTitle::Danger('Een onbekende error heeft zich opgedaan!');
    }

    if($_GET['error'] == "online") {
        $Alert = AlertNoTitle::Danger('De persoon waar je diamanten voor wilt kopen is online. ');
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
            $Alert = AlertNoTitle::Danger('De persoon waar je diamanten voor wilt kopen is online.');
        } else {
            $product = $_POST['product'];
            $user_pixels = Users::$Session->GetFromDb('pixels');
            $product_price = Site::ShopInfo($product, 'extra_data');

            if($user_pixels < $product_price)
            {
                // User does not have enough pixels.
                $Alert = AlertNoTitle::Danger('Je hebt niet genoeg muntjes om dit te kopen!');
            } else {
                // ALL SET! CONTINUE.
                $credits = Site::ShopInfo($product, 'credits');
                $diamonds = Site::ShopInfo($product, 'diamonds');

                CMS::$SQL->Prepare("UPDATE users_currency SET amount = amount + ? WHERE user_id = ? AND type = '5'");
                CMS::$SQL->Execute($diamonds, $user);

                CMS::$SQL->Prepare("UPDATE users SET credits = credits + ? WHERE id = ?");
                CMS::$SQL->Execute($credits, $user);

                Users::$Session->Update('pixels', $user_pixels - $product_price);

                $Alert = AlertNoTitle::Success('Bedankt voor je aankoop!');
            }
        }

    } else {
        $Alert = AlertNoTitle::Danger('Deze Fludge kunnen we niet vinden.!');
    }
}


$this->LoadTpl('diamonds');
?>