<?php
require_once 'Token.php';
# turn off whilst in production!
error_reporting(E_ALL);
ini_set('display_errors', 1);

session_start();
// Ensure there's a token set
if (!isset($_SESSION['token'])) {
    $_SESSION['token'] = Token::generate();
}

// Als het verzoek een POST verzoek is moet de token geset zijn in de POST en geldig zijn
if ($_SERVER['REQUEST_METHOD'] === 'POST' && !Token::check($_POST['token'])) {
    die('CSRF-Token is niet geldig');
}
define('CORE', dirname(__FILE__));
define('HTDOCS', dirname(CORE));

include CORE . '/composer/vendor/autoload.php';
require CORE . '/cms.php';

CMS::loadLibrary();
CMS::loadWidgets();

CMS::$SQL = new SQL(CMS::$Config);
CMS::$Router = new Router();

Users::CheckLogin();

CMS::loadPackages();

foreach (CMS::$Packages as $Package)
{
	CMS::$Router->MapPackage($Package);
}




?>
