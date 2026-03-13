<?php
class CMS
{
	public static $Config = Array();
	public static $SQL, $Router, $Packages, $Template;

    public static function GetIpAddress()
    {
        $IP = $_SERVER['REMOTE_ADDR'];
        if (isset($_SERVER['HTTP_CF_CONNECTING_IP']))
        { $IP = $_SERVER['HTTP_CF_CONNECTING_IP']; }
        else if (isset($_SERVER['HTTP_X_FORWARDED_FOR']))
        { $IP = $_SERVER['HTTP_X_FORWARDED_FOR']; }
        return $IP;
    }

    public static function loadLibrary()
	{
		foreach (glob(CORE.'/library/*.php') as $Class)
		{
			require $Class;
		}
	}

    public static function loadWidgets()
    {
        foreach (glob(CORE.'/widgets/*.php') as $Class)
        {
            require $Class;
        }
    }

    public static function loadPackages()
    {
        self::$Packages = scandir(CORE.'/packages/', 0);
    }
}
?>