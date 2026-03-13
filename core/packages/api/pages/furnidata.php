<?php

// Set page as XML
header('Content-type: application/xml');

// Start!
echo '<?xml version="1.0" encoding="UTF-8"?>
<furnidata>';

echo '<roomitemtypes>';

// Get furnidata which we have inserted in the database
$SQL1 = CMS::$SQL->Query("SELECT * FROM furnidata WHERE type = 'room'");
while ($SQL1R = $SQL1->fetch_object()) {
    echo $SQL1R->data;
}

echo '</roomitemtypes>';


echo '<wallitemtypes>';
// Get furnidata which we have inserted in the database
$SQL1 = CMS::$SQL->Query("SELECT * FROM furnidata WHERE type = 'wall'");
while ($SQL1R = $SQL1->fetch_object()) {
    echo $SQL1R->data;
}
echo '</wallitemtypes>';

// Get furnidata we already had
echo file_get_contents('https://fludgehotel.nl/swf/gamedata/furni.xml');

// End
echo '</furnidata>';
?>