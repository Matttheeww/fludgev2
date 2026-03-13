<?php
class Config
{
    public static function W($variable, $value) // Write Config Value
    {
//        CMS::$SQL->Insert('cms_settings', Array(
//            'variable' => $variable,
//            'value' => $value
//        ));
//        Disabled.
    }

    public static function E($variable, $value) // Edit Config Value
    {
//        CMS::$SQL->Prepare("UPDATE cms_settings SET $value WHERE variable = $variable");
//        CMS::$SQL->Execute($variable, $value);
//        Disabled
    }

    public static function R($variable) // Read Config Value
    {
        $sql = CMS::$SQL->Query("SELECT value FROM cms_settings WHERE variable = '" . $variable . "' LIMIT 1");
        $row = $sql->fetch_object();
        return $row->value;
    }

    public static function D($variable) // Delete Config Value
    {
        // Not finished yet.
    }
}
?>