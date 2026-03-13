<?php
class Session
{
	public $Name;
	public $Data;

	private static $fields = Array(
		'id',
		'username',
        'rank'
	);

	public function __construct($Username)
	{
		$this->Name = $Username;

		CMS::$SQL->Prepare('SELECT '.implode(',', self::$fields).' FROM users WHERE username = ? LIMIT 1');
		CMS::$SQL->Execute($this->Name);
		$this->Data = CMS::$SQL->FetchOne(self::$fields);

		if ($this->Data === false)
		{
			Users::Logout();
		}
	}

	public function Update($Var, $Value)
	{
		CMS::$SQL->Prepare('UPDATE users SET '.$Var.' = ? WHERE id = ?');
		CMS::$SQL->Execute($Value, $this->Data['id']);

		if (isset($this->Data[$Var]))
		{
			$this->Data[$Var] = $Value;
		}
	}

	public function GetFromDb($Var)
	{
	    if(isset($_SESSION['username'])) {
            CMS::$SQL->Prepare('SELECT '.$Var.' FROM users WHERE username = ?');
            CMS::$SQL->Execute($this->Name);
            $Row = CMS::$SQL->FetchOne($Var);
            return $Row[$Var];
        } else {
	        return 'Unknown';
        }
	}
}
?>