<?php
class Site
{
	public static function Redirect($Redirect = false)
	{
		if ($Redirect !== false)
		{
			header('Location: '.$Redirect);
		}

		exit();
	}

	public static function GetUsersOnline()
	{
		$Result = CMS::$SQL->Query("SELECT COUNT(online) AS users_online FROM users WHERE online = '1'")->fetch_assoc();
		return $Result['users_online'];
	}

	public static function Hash($input)
    {
        return md5($input.'b6t7G^&vtTV^%F45FGgB&YBNbtb&&7b');
    }

	public static function RandomMD5($Length, $Seed = '')
	{
		$Times = floor($Length / 32);
		$Hash = '';
		for ($i = 0; $i < $Times; $i++)
		{
			$Hash .= md5(sha1(microtime(true)).sha1($Seed));
		}

		return substr($Hash, 0, $Length);
	}

    public static function Url() {
        return trim($_SERVER["REQUEST_URI"],"/");
    }

    public static function Date($timestamp) {
        return date('d F Y H:i', $timestamp);
    }

    public static function ShopInfo($id, $var)
    {
        $sql = CMS::$SQL->Query("SELECT * FROM store_products WHERE id = '".$id."' LIMIT 1");
        $row = $sql->fetch_object();
        return $row->$var;
    }
}
?>