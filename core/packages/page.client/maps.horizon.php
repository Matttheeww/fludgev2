<?php
if (Users::$Session !== false)
{
    if(Users::$Session->GetFromDb('client_lock') == '1') {
        $this->Map('/client', 'no_access.horizon.php');
    } else {
        $this->Map('/client', 'client.horizon.php');
    }
}
?>