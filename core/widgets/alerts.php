<?php
class Alert
{
    public static function Success($title, $body)
    {
        return '<div class="alert alert-success" role="alert"><b>'.$title.'</b><br />'.$body.'</div>';
    }

    public static function Danger($title, $body)
    {
        return '<div class="alert alert-danger" role="alert"><b>'.$title.'</b><br />'.$body.'</div>';
    }

    public static function Info($title, $body)
    {
        return '<div class="alert alert-info" role="alert"><b>'.$title.'</b><br />'.$body.'</div>';
    }

    public static function Primary($title, $body)
    {
        return '<div class="alert alert-primary" role="alert"><b>'.$title.'</b><br />'.$body.'</div>';
    }
}
class AlertNoTitle
{
    public static function Success($body)
    {
        return '<div class="alert alert-success" role="alert">'.$body.'</div>';
    }

    public static function Danger($body)
    {
        return '<div class="alert alert-danger" role="alert">'.$body.'</div>';
    }

    public static function Info($body)
    {
        return '<div class="alert alert-info" role="alert">'.$body.'</div>';
    }

    public static function Primary($body)
    {
        return '<div class="alert alert-primary" role="alert">'.$body.'</div>';
    }
}
?>