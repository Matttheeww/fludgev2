<?php
class Users
{
	public static $Session = false;

	public static function CheckLogin()
	{
		if (isset($_SESSION['username']))
		{
			self::$Session = new Session($_SESSION['username']);
		}
	}

	public static function SessionHasRank($Rank)
    {
        return (self::$Session !== false && self::$Session->Data['rank'] >= $Rank);
    }

	public static function Login($Name_Mail, $Password)
	{
		CMS::$SQL->Prepare("SELECT id, username, password, rank FROM users WHERE username = ? OR mail = ?");
		CMS::$SQL->Execute($Name_Mail, $Name_Mail);
		$Row = CMS::$SQL->FetchOne('id', 'username', 'password', 'rank');

		if ($Row === false)
		{
			return 1;
		}

		if ($Row['password'] != Site::Hash($Password))
		{
			return 2;
		}


        CMS::$SQL->Prepare('SELECT user_id, ban_reason, ban_expire FROM bans WHERE user_id = ? LIMIT 1');
        CMS::$SQL->Execute($Row['id']);
        $BanRow = CMS::$SQL->FetchOne('user_id', 'ban_reason', 'ban_expire');

        if ($BanRow !== false)
        {
//            if ($BanRow['ban_expire'] > time())
//            {
//                $_SESSION['ban'] = $BanRow;
//                return 0;
//            }

            CMS::$SQL->Prepare('DELETE FROM bans WHERE ban_expire < ?');
            CMS::$SQL->Execute(time());
        }

		$_SESSION['username'] = $Row['username'];
		return 0;
	}

	public static function Logout()
	{
		unset($_SESSION['username']);
		self::$Session = false;
	}

	public static function Id2Name($Id)
	{
		CMS::$SQL->Prepare("SELECT username FROM users WHERE id = ?");
		CMS::$SQL->Execute($Id);
		$Row = CMS::$SQL->FetchOne('username');
		return $Row['username'];
	}

    public static function Name2Id($Name)
    {
        CMS::$SQL->Prepare("SELECT id FROM users WHERE username = ?");
        CMS::$SQL->Execute($Name);
        $Row = CMS::$SQL->FetchOne('id');
        return $Row['id'];
    }
	
	public static function rankName($rankId)
	{
		$sql = CMS::$SQL->Query("SELECT rank_name FROM permissions WHERE id = '".$rankId."' LIMIT 1");
		$row = $sql->fetch_object();
		return $row->rank_name;
	}

    public static function rankColor($rankId)
    {
        $sql = CMS::$SQL->Query("SELECT prefix_color FROM permissions WHERE id = '".$rankId."' LIMIT 1");
        $row = $sql->fetch_object();
        return $row->prefix_color;
    }

	public static function LastOnline($Time)
	{
		if (is_numeric($Time))
		{
			return date('d-m-y H:i:s', $Time);
		}

		return $Time;
	}

	public static function ValidName($Name)
	{
		return (ctype_alnum($Name) && strlen($Name) >= 3 && strlen($Name) <= 32);
	}

	public static function NameFree($Name)
	{
		CMS::$SQL->Prepare("SELECT COUNT(*) FROM users WHERE username = ? LIMIT 1");
		CMS::$SQL->Execute($Name);
		$Row = CMS::$SQL->FetchOne('COUNT(*)');
		return ($Row['COUNT(*)'] == 0);
	}

	public static function ValidMail($Mail)
	{
		return (preg_match("/^[a-zA-Z0-9_\.-]+@([a-zA-Z0-9]+([\-]+[a-zA-Z0-9]+)*\.)+[a-z]{2,7}$/i", $Mail)
			&& strlen($Mail) >= 3 && strlen($Mail) <= 64);
	}

	public static function MailFree($Mail)
	{
		CMS::$SQL->Prepare("SELECT COUNT(*) FROM users WHERE mail = ? LIMIT 1");
		CMS::$SQL->Execute($Mail);
		$Row = CMS::$SQL->FetchOne('COUNT(*)');
		return ($Row['COUNT(*)'] == 0);
	}

	public static function ToMuchIP()
	{
		CMS::$SQL->Prepare("SELECT COUNT(*) FROM users WHERE ip_register = ?");
		CMS::$SQL->Execute(CMS::GetIpAddress());
		$Row = CMS::$SQL->FetchOne('COUNT(*)');
		return ($Row['COUNT(*)'] > 11);
	}

    public static function UserExists($username)
    {
        CMS::$SQL->Prepare("SELECT COUNT(*) FROM users WHERE username = ?");
        CMS::$SQL->Execute($username);
        $Row = CMS::$SQL->FetchOne('COUNT(*)');
        return ($Row['COUNT(*)'] > 0);
    }

	public static function CheckAdd($Name, $Mail, $Pass, $Pass2 = false)
	{
		if (!self::ValidName($Name))
		{
			return 1;
		}

		if (!self::NameFree($Name))
		{
			return 2;
		}

		if (!self::ValidMail($Mail))
		{
			return 3;
		}

		if (!self::MailFree($Mail))
		{
			return 4;
		}

		if ($Pass2 !== false && $Pass != $Pass2)
		{
			return 5;
		}

		if (!isset($Pass[5]) || isset($Pass[32]))
		{
			return 6;
		}

		if (self::ToMuchIP())
		{
			return 7;
		}

		return 0;
	}
	
	public static function Currency($type)
	{
		$sql = CMS::$SQL->Query("SELECT * FROM users_currency WHERE user_id = '".self::$Session->Data['id']."' AND type = '".$type."' LIMIT 1");
		$row = $sql->fetch_object();
		return $row->amount;
	}

    public static function CurrencyEx($type, $userid)
    {
        $sql = CMS::$SQL->Query("SELECT * FROM users_currency WHERE user_id = '".$userid."' AND type = '".$type."' LIMIT 1");
        $row = $sql->fetch_object();
        return $row->amount;
    }
	
	public static function InfoUN($username, $var)
	{
		$sql = CMS::$SQL->Query("SELECT * FROM users WHERE username = '".$username."' LIMIT 1");
		$row = $sql->fetch_object();
		return $row->$var;
	}
	
	public static function InfoID($id, $var)
	{
		$sql = CMS::$SQL->Query("SELECT * FROM users WHERE id = '".$id."' LIMIT 1");
        $row = $sql->fetch_object();
        return $row->$var;
	}

//	public static function checkUser($username) {
//        $sql = CMS::$SQL->Query("SELECT username FROM users WHERE username = '".$username."' LIMIT 1");
//        if($sql->num_rows > 0) {
//
//        } else {
//            return 1;
//        }
//    }

	public static function Add($Name, $Mail, $Pass, $Gender, $Avatar)
	{
		CMS::$SQL->Insert('users', Array(
			'username' => $Name,
			'password' => Site::Hash($Pass),
			'mail' => $Mail,
			'auth_ticket' => '-',
			'rank' => 1,
			'credits' => '7500',
			'points' => 0,
			'pixels' => '0',
			'look' => $Avatar,
			'gender' => $Gender,
			'motto' => Config::R('register_motto'),
			'last_online' => time(),
			'online' => '0',
			'ip_current' => CMS::GetIpAddress(),
			'ip_register' => CMS::GetIpAddress(),
			'home_room' => '0',
			'account_created' => time(),
            'secret_key_2' => '-'
		));

        CMS::$SQL->Insert('users_currency', Array(
            'user_id' => Users::Name2Id($Name),
            'type' => '5',
            'amount' => '0'
        ));

        CMS::$SQL->Insert('users_currency', Array(
            'user_id' => Users::Name2Id($Name),
            'type' => '103',
            'amount' => '0'
        ));

        CMS::$SQL->Insert('users_currency', Array(
            'user_id' => Users::Name2Id($Name),
            'type' => '0',
            'amount' => '0'
        ));
	}
}
?>