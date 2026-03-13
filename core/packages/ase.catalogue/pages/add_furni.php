<?php
$this->Title = "Add Furni";

//$this->Define('', '');

if(isset($_POST['page_id']))
{
    $sprite_id = time();
    // Hof Furni
    $target_dir = $_SERVER['DOCUMENT_ROOT']."/swf/dcr/hof_furni/";
    $target_file = $target_dir . basename($_FILES["furniture_file"]["name"]);

    $uploadOk = 1;
    $imageFileType = strtolower(pathinfo($target_file,PATHINFO_EXTENSION));

    // Check if file already exists
    if (file_exists($target_file)) {
        unlink($target_file);
//        $Alert = Alert::Danger('Something went wrong!', 'File already exists!');
//        $uploadOk = 0;
    }
    // Check file size
    if ($_FILES["furniture_file"]["size"] > 5000000) {
        $Alert = Alert::Danger('Something went wrong!', 'File size too big!');
        $uploadOk = 0;
    }
    // Allow certain file formats
    if($imageFileType != "swf") {
        $Alert = Alert::Danger('Something went wrong!', 'Only .SWF files are allowed!');
        $uploadOk = 0;
    }
    // Check if $uploadOk is set to 0 by an error
    if ($uploadOk == 0) {
        $Alert = Alert::Danger('Something went wrong!', 'Your file could not be uploaded!');
        // if everything is ok, try to upload file
    } else {
        if (move_uploaded_file($_FILES["furniture_file"]["tmp_name"], $target_file)) {
//            $target_dir = $_SERVER['DOCUMENT_ROOT']."/swf/c_images/catalogue/";
//            $target_file = $target_dir . basename($_FILES["furniture_file"]["name"], ".swf").'_icon.png';
//            $uploadOk = 1;
//            $imageFileType = strtolower(pathinfo($target_file,PATHINFO_EXTENSION));
//            // Check if image file is a actual image or fake image
//            if(isset($_POST["submit"])) {
//                $check = getimagesize($_FILES["furniture_icon_2"]["tmp_name"]);
//                if($check !== false) {
//                    $uploadOk = 1;
//                } else {
//                    $Alert = Alert::Danger('Something went wrong!', 'File is not a image');
//                    $uploadOk = 0;
//                }
//            }
//            // Check if file already exists
//            if (file_exists($target_file)) {
//                $Alert = Alert::Danger('Something went wrong!', 'File already exists!');
//                $uploadOk = 0;
//            }
//            // Check file size
//            if ($_FILES["furniture_icon_2"]["size"] > 500000) {
//                $Alert = Alert::Danger('Something went wrong!', 'File size too big!');
//                $uploadOk = 0;
//            }
//            // Allow certain file formats
//            if($imageFileType != "png") {
//                $Alert = Alert::Danger('Something went wrong!', 'Only .PNG files are allowed!');
//                echo $imageFileType;
//                $uploadOk = 0;
//            }
//            // Check if $uploadOk is set to 0 by an error
//            if ($uploadOk == 0) {
//                $Alert = Alert::Danger('Something went wrong!', 'Your file could not be uploaded!');
//                // if everything is ok, try to upload file
//            } else {
//                if (move_uploaded_file($_FILES["furniture_icon_2"]["tmp_name"], $target_file)) {
//                    $Alert = Alert::Success('Success!', 'Image is uploaded.');
//                } else {
//                    $Alert = Alert::Danger('Something went wrong!', 'Your file could not be uploaded!');
//                }
//            }

            $target_dir = $_SERVER['DOCUMENT_ROOT']."/swf/dcr/hof_furni/icons/";
            $target_file = $target_dir . basename($_FILES["furniture_file"]["name"], ".swf").'_icon.png';
            $uploadOk = 1;
            $imageFileType = strtolower(pathinfo($target_file,PATHINFO_EXTENSION));
            // Check if image file is a actual image or fake image
            if(isset($_POST["submit"])) {
                $check = getimagesize($_FILES["furniture_icon_1"]["tmp_name"]);
                if($check !== false) {
                    $uploadOk = 1;
                } else {
                    $Alert = Alert::Danger('Something went wrong!', 'File is not a image');
                    $uploadOk = 0;
                }
            }
            // Check if file already exists
            if (file_exists($target_file)) {
                unlink($target_file);
//                $Alert = Alert::Danger('Something went wrong!', 'File already exists!');
//                $uploadOk = 0;
            }
            // Check file size
            if ($_FILES["furniture_icon_1"]["size"] > 500000) {
                $Alert = Alert::Danger('Something went wrong!', 'File size too big!');
                $uploadOk = 0;
            }
            // Allow certain file formats
            if($imageFileType != "png") {
                $Alert = Alert::Danger('Something went wrong!', 'Only .PNG files are allowed!');
                echo $imageFileType;
                $uploadOk = 0;
            }
            // Check if $uploadOk is set to 0 by an error
            if ($uploadOk == 0) {
                $Alert = Alert::Danger('Something went wrong!', 'Your file could not be uploaded!');
                // if everything is ok, try to upload file
            } else {
                if (move_uploaded_file($_FILES["furniture_icon_1"]["tmp_name"], $target_file)) {
                    $Alert = Alert::Success('Success!', 'Image is uploaded.');
                } else {
                    $Alert = Alert::Danger('Something went wrong!', 'Your file could not be uploaded!');
                }
            }

            CMS::$SQL->Insert('items_base', Array(
                'sprite_id' => $sprite_id,
                'public_name' => $_POST['catalog_name'],
                'item_name' => basename($_FILES["furniture_file"]["name"], ".swf"),
                'type' => $_POST['type'],
                'width' => $_POST['width'],
                'length' => $_POST['length'],
                'stack_height' => $_POST['stack_height'],
                'allow_stack' => $_POST['allow_stack'],
                'allow_walk' => $_POST['allow_walk'],
                'allow_sit' => $_POST['allow_sit'],
                'allow_lay' => $_POST['allow_lay'],
                'allow_recycle' => $_POST['allow_recycle'],
                'allow_trade' => $_POST['allow_trade'],
                'allow_marketplace_sell' => $_POST['allow_marketplace_sell'],
                'allow_gift' => $_POST['allow_gift'],
                'allow_inventory_stack' => $_POST['allow_inventory_stack'],
                'interaction_type' => $_POST['interaction_type'],
                'interaction_modes_count' => $_POST['interaction_modes_count'],
                'vending_ids' => $_POST['vending_ids'],
                'effect_id_male' => $_POST['effect_id_male'],
                'effect_id_female' => $_POST['effect_id_female'],
                'multiheight' => $_POST['multiheight']
            ));

            $SQL1 = CMS::$SQL->Query("SELECT id FROM items_base ORDER BY id DESC LIMIT 1");
            while ($SQL1R = $SQL1->fetch_object()) {
                CMS::$SQL->Prepare("UPDATE items_base SET sprite_id = ? WHERE id = ?");
                CMS::$SQL->Execute($SQL1R->id, $SQL1R->id);

                CMS::$SQL->Insert('catalog_items', Array(
                    'page_id' => $_POST['page_id'],
                    'item_ids' => $SQL1R->id,
                    'catalog_name' => $_POST['catalog_name'],
                    'cost_credits' => $_POST['cost_credits'],
                    'cost_points' => $_POST['cost_points'],
                    'points_type' => $_POST['points_type'],
                    'amount' => $_POST['amount'],
                    'song_id' => $_POST['song_id'],
                    'limited_stack' => $_POST['limited_stack'],
                    'limited_sells' => $_POST['limited_sells'],
                    'extradata' => $_POST['extradata'],
                    'badge' => $_POST['badge'],
                    'club_only' => $_POST['club_only'],
                    'have_offer' => '1',
                    'offer_id' => '-1'
                ));

                CMS::$SQL->Insert('ase_furnidata', Array(
                    'page_id' => $_POST['page_id'],
                    'catalog_name' => $_POST['catalog_name'],
                    'cost_credits' => $_POST['cost_credits'],
                    'cost_points' => $_POST['cost_points'],
                    'points_type' => $_POST['points_type'],
                    'amount' => $_POST['amount'],
                    'song_id' => $_POST['song_id'],
                    'limited_stack' => $_POST['limited_stack'],
                    'limited_sells' => $_POST['limited_sells'],
                    'extradata' => $_POST['extradata'],
                    'badge' => $_POST['badge'],
                    'club_only' => $_POST['club_only'],
                    'type' => $_POST['type'],
                    'width' => $_POST['width'],
                    'length' => $_POST['length'],
                    'stack_height' => $_POST['stack_height'],
                    'allow_stack' => $_POST['allow_stack'],
                    'allow_walk' => $_POST['allow_walk'],
                    'allow_sit' => $_POST['allow_sit'],
                    'allow_lay' => $_POST['allow_lay'],
                    'allow_recycle' => $_POST['allow_recycle'],
                    'allow_trade' => $_POST['allow_trade'],
                    'allow_marketplace_sell' => $_POST['allow_marketplace_sell'],
                    'allow_gift' => $_POST['allow_gift'],
                    'allow_inventory_stack' => $_POST['allow_inventory_stack'],
                    'interaction_type' => $_POST['interaction_type'],
                    'interaction_modes_count' => $_POST['interaction_modes_count'],
                    'vending_ids' => $_POST['vending_ids'],
                    'effect_id_male' => $_POST['effect_id_male'],
                    'effect_id_female' => $_POST['effect_id_female'],
                    'multiheight' => $_POST['multiheight']
                ));

                CMS::$SQL->Insert('furnidata', Array(
                    'data' => '<furnitype id="'.$SQL1R->id.'" classname="'.basename($_FILES["furniture_file"]["name"], ".swf").'"><revision>1337</revision><defaultdir>0</defaultdir><xdim>'.$_POST['width'].'</xdim><ydim>'.$_POST['length'].'</ydim><partcolors /><name>'.$_POST['catalog_name'].'</name><description>Een meubel van '.Config::R('hotel_name').'</description><adurl /><offerid>-1</offerid><buyout>0</buyout><rentofferid>-1</rentofferid><rentbuyout>0</rentbuyout><bc>0</bc><excludeddynamic>0</excludeddynamic><customparams /><specialtype>1</specialtype><canstandon>'.$_POST['allow_walk'].'</canstandon><cansiton>'.$_POST['allow_sit'].'</cansiton><canlayon>'.$_POST['allow_lay'].'</canlayon></furnitype>',
                    'type' => $_POST['wall-room']
                ));
            }

            $Alert = Alert::Success('Success!', 'Furniture added!');
        } else {
//            $Alert = Alert::Danger('Something went wrong!', 'Your file could not be uploaded!');
        }
    }
}

$this->Define('page_id', ASE::RCD('page_id'));
$this->Define('catalog_name', ASE::RCD('catalog_name'));
$this->Define('cost_credits', ASE::RCD('cost_credits'));
$this->Define('cost_points', ASE::RCD('cost_points'));
$this->Define('points_type', ASE::RCD('points_type'));
$this->Define('amount', ASE::RCD('amount'));
$this->Define('song_id', ASE::RCD('song_id'));
$this->Define('limited_stack', ASE::RCD('limited_stack'));
$this->Define('limited_sells', ASE::RCD('limited_sells'));
$this->Define('extradata', ASE::RCD('extradata'));
$this->Define('badge', ASE::RCD('badge'));
$this->Define('club_only', ASE::RCD('club_only'));
$this->Define('type', ASE::RCD('type'));
$this->Define('width', ASE::RCD('width'));
$this->Define('length', ASE::RCD('length'));
$this->Define('stack_height', ASE::RCD('stack_height'));
$this->Define('allow_stack', ASE::RCD('allow_stack'));
$this->Define('allow_walk', ASE::RCD('allow_walk'));
$this->Define('allow_sit', ASE::RCD('allow_sit'));
$this->Define('allow_lay', ASE::RCD('allow_lay'));
$this->Define('allow_recycle', ASE::RCD('allow_recycle'));
$this->Define('allow_trade', ASE::RCD('allow_trade'));
$this->Define('allow_marketplace_sell', ASE::RCD('allow_marketplace_sell'));
$this->Define('allow_gift', ASE::RCD('allow_gift'));
$this->Define('allow_inventory_stack', ASE::RCD('allow_inventory_stack'));
$this->Define('interaction_type', ASE::RCD('interaction_type'));
$this->Define('interaction_modes_count', ASE::RCD('interaction_modes_count'));
$this->Define('vending_ids', ASE::RCD('vending_ids'));


$this->LoadTpl('add_furni');
?>