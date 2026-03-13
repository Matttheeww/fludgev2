<?php
class formData
{
    public static function Save($session_name, $field_name) {
        $_SESSION[$session_name] = htmlspecialchars($_POST[$field_name]);
    }

    public static function Write($session_name) {
        if(isset($_SESSION[$session_name])) {
            return $_SESSION[$session_name];
        } else { return ''; }
    }

    public static function Remove($session_name) {
        if(isset($_SESSION[$session_name])) {
            unset($_SESSION[$session_name]);
        }
    }

}
?>