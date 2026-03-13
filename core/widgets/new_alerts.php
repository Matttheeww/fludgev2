<?php

class newAlert
{
    public static function Execute($type, $body)
    {
        return '<div class="alert alert-'.$type.'" role="alert">'.$body.'</div>';
    }
}
