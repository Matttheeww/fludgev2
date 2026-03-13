<?php
header('content-type: text/plain');

$result = CMS::$SQL->Query("SELECT * FROM badge_texts");

while ($row = $result->fetch_object())
{
    echo '
    badge_name_'.$row->badge_id.'='.$row->badge_name.'
    badge_desc_'.$row->badge_id.'='.$row->badge_desc.'
    ';
}
?>