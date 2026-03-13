<?php
if(isset($_POST['username'])) {
    $username = $_POST['username'];
    $SQL1 = CMS::$SQL->Query("SELECT * FROM users WHERE username = '$username' OR mail = '$username' LIMIT 1");
    if ($SQL1->num_rows > 0) {
        while ($SQL1R = $SQL1->fetch_object()) {
            echo $SQL1R->look;
        }
    } else {
        echo '0';
    }
} else {
    echo '0';
}

?>