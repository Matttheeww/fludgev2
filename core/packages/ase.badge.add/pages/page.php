<?php
$this->Title = "Voeg badge toe";

ASE::NewLog('Page: add badge');

if(isset($_POST['badge_name'])) {
    if ($_POST['badge_name'] == "") {
        $Alert = Alert::Danger('Er is iets mis gegaan!', 'De titel mag niet leeg zijn.');
    } elseif ($_POST['badge_desc'] == "") {
        $Alert = Alert::Danger('Er is iets mis gegaan!', 'De beschrijving mag niet leeg zijn.');
    } else {
        $target_dir = $_SERVER['DOCUMENT_ROOT']."/swf/c_images/album1584/";
        $target_file = $target_dir . basename($_FILES["badge_file"]["name"]);
        $uploadOk = 1;
        $imageFileType = strtolower(pathinfo($target_file,PATHINFO_EXTENSION));
        // Check if image file is a actual image or fake image
        if(isset($_POST["submit"])) {
            $check = getimagesize($_FILES["badge_file"]["tmp_name"]);
            if($check !== false) {
                $uploadOk = 1;
            } else {
                $Alert = Alert::Danger('Er is iets mis gegaan!', 'Bestand is geen afbeelding');
                $uploadOk = 0;
            }
        }
        // Check if file already exists
        if (file_exists($target_file)) {
            $Alert = Alert::Danger('Er is iets mis gegaan!', 'Bestand bestaad al!');
            $uploadOk = 0;
        }
        // Check file size
        if ($_FILES["badge_file"]["size"] > 500000) {
            $Alert = Alert::Danger('Er is iets mis gegaan!', 'Bestand is te groot.');
            $uploadOk = 0;
        }
        // Allow certain file formats
        if($imageFileType != "gif") {
            $Alert = Alert::Danger('Er is iets mis gegaan!', 'Een badge moet .gif zijn!');
            $uploadOk = 0;
        }
        // Check if $uploadOk is set to 0 by an error
        if ($uploadOk == 0) {
            $Alert = Alert::Danger('Er is iets mis gegaan!', 'Je bestand is niet opgeslagen!');
            // if everything is ok, try to upload file
        } else {
            if (move_uploaded_file($_FILES["badge_file"]["tmp_name"], $target_file)) {
                CMS::$SQL->Insert('badge_texts', Array(
                    'badge_id' => basename($_FILES["badge_file"]["name"], ".gif"),
                    'badge_name' => htmlspecialchars($_POST['badge_name']),
                    'badge_desc' => htmlspecialchars($_POST['badge_desc'])
                ));

                ASE::NewLog('Badge added: '.basename($_FILES["badge_file"]["name"], ".gif"));

                $Alert = Alert::Success('Hell yeaaaaah!', 'Je badge is toegevoegd!');
            } else {
                $Alert = Alert::Danger('Er is iets mis gegaan!', 'J!');
            }
        }
    }

}


$this->LoadTpl('page');
?>