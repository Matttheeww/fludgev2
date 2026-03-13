<?php
$this->Title = 'Customs';

if(isset($_GET['error']))
{
    if($_GET['error'] == "unknown") {
        $Alert = AlertNoTitle::Danger('An unknown error occurred. Please try again!');
    }

    if($_GET['error'] == "online") {
        $Alert = AlertNoTitle::Danger('The user you filled in is online!');
    }
}

if(isset($_POST['direction'])) {
    $direction = $_POST['direction'];

    if (Users::$Session->GetFromDb('online') == '1') {
        $Alert = AlertNoTitle::Danger('Sluit het hotel af, anders werkt het niet!');
    } elseif (Users::$Session->GetFromDb('pixels') < 125) {
        $Alert = AlertNoTitle::Danger('Je hebt niet genoeg muntjes, deze moet je eerst kopen.');
    } else {
        // Download and put image in folder
        $map = HTDOCS . '/swf/c_images/album1584/'; // badge folder
        $figure = Users::$Session->GetFromDb('look');
        $file_name = Users::$Session->GetFromDb('username') . time();
        if (file_exists("$map/$file_name.gif")) {
        } else {
            function downloadavatar($image_url, $image_file)
            {
                $fp = fopen($image_file, 'w+');
                $ch = curl_init($image_url);
                curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
                curl_setopt($ch, CURLOPT_FILE, $fp);
                curl_setopt($ch, CURLOPT_FOLLOWLOCATION, 1);
                curl_setopt($ch, CURLOPT_TIMEOUT, 1000);
                curl_setopt($ch, CURLOPT_USERAGENT, 'Mozilla/5.0');
                curl_exec($ch);
                curl_close($ch);
                fclose($fp);
            }

				downloadavatar("https://images.weserv.nl/?url=www.habbo.nl/habbo-imaging/avatarimage?figure=" . $figure . "&size=m&gesture=sml&direction=" . $direction . "&head_direction=" . $direction . "&headonly=1", "$map/$file_name.gif");

            // Put details in db -- first create title and description for new badge
            CMS::$SQL->Insert('badge_texts', Array(
                'badge_id' => $file_name,
                'badge_name' => 'Persoonlijke badge: ' . Users::$Session->GetFromDb('username'),
                'badge_desc' => 'Motto: ' . Users::$Session->GetFromDb('motto')
            ));

            // Give user the badge
            CMS::$SQL->Insert('users_badges', Array(
                'user_id' => Users::$Session->GetFromDb('id'),
                'slot_id' => '0',
                'badge_code' => $file_name
            ));

            CMS::$SQL->Insert('items_base', Array(
                'sprite_id' => '0',
                'public_name' => 'Persoonlijke badge: ' . Users::$Session->GetFromDb('username'),
                'item_name' => $file_name,
                'type' => 'b',
                'width' => '1',
                'length' => '1',
                'stack_height' => '0',
                'allow_stack' => '0',
                'allow_walk' => '0',
                'allow_sit' => '0',
                'allow_lay' => '0',
                'allow_recycle' => '0',
                'allow_trade' => '0',
                'allow_marketplace_sell' => '0',
                'allow_gift' => '0',
                'allow_inventory_stack' => '0',
                'vending_ids' => '0',
                'effect_id_male' => '0',
                'effect_id_female' => '0',
                'multiheight' => '0',
                'customparams' => '0'
            ));

            $get_badge_id = CMS::$SQL->Query("SELECT id FROM items_base ORDER BY id DESC LIMIT 1")->fetch_object()->id;
            CMS::$SQL->Insert('catalog_items', Array(
                'page_id' => '1600162',
                'item_ids' => $get_badge_id,
                'catalog_name' => 'Persoonlijke badge: ' . Users::$Session->GetFromDb('username'),
                'cost_credits' => '0',
                'cost_points' => '100',
                'points_type' => '5',
                'amount' => '1'
            ));

            // Take pixels.
            Users::$Session->Update('pixels', Users::$Session->GetFromDb('pixels') - 125);
            $Alert = AlertNoTitle::Success('Je hebt je badge ontvangen!');
        }
    }
}


$this->LoadTpl('customs');
?>