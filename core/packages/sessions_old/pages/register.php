<?php
$this->Title = 'Register';

$this->Define('Error', '');
$this->Define('ref', '');

if(isset($_GET['ref'])) {
	$this->Define('ref', htmlspecialchars($_GET['ref']));
} else {
	// No ref
}

if(isset($_POST['name']))
{
    $Name = htmlspecialchars($_POST['name']);
    $Mail = htmlspecialchars($_POST['mail']);
    $Pass = $_POST['pass'];
    $Pass2 = $_POST['pass2'];
    $Avatar = htmlspecialchars($_POST['habbo-avatar']);
    $Gender = htmlspecialchars($_POST['habbo-gender']);

    $Error = Users::CheckAdd($Name, $Mail, $Pass, $Pass2);
    if ($Error == 0)
    {
        $post_data = [
            'secret' => "6LfKEJAUAAAAAMuhlArd2Ri10hj8dtd3qEZUTDb3", // <- Your secret key
        ];

        $post_context = stream_context_create([
            'http' => [
                'header'  => "Content-type: application/x-www-form-urlencoded\r\n",
                'method'  => 'POST',
                'content' => http_build_query($post_data)
            ]
        ]);

        $response = json_decode(file_get_contents($url, false, $post_context));

        if ($response && $response->success) {
            Users::Add($Name, $Mail, $Pass, $Gender, $Avatar);
            Users::Login($Name, $Pass);
            setcookie('loginusername', $Name, time() + 365 * 24 * 60 * 60, '/');

            if (isset($_POST['ref']) && $_POST['ref'] != "") {
                $IP = $_SERVER['REMOTE_ADDR'];

                if (isset($_SERVER['HTTP_CF_CONNECTING_IP'])) {
                    $IP = $_SERVER['HTTP_CF_CONNECTING_IP'];
                } else if (isset($_SERVER['HTTP_X_FORWARDED_FOR'])) {
                    $IP = $_SERVER['HTTP_X_FORWARDED_FOR'];
                }

                CMS::$SQL->Prepare("SELECT id, username FROM users WHERE username = ? AND ip_register != '$IP'");
                CMS::$SQL->Execute($_POST['ref']);
                $Row = CMS::$SQL->Fetch('id', 'username');
                if ($Row === false) {
                    // User does not exists. Do nothing.
                } else {
                    $uid = $Row['id'];
                    CMS::$SQL->Query("UPDATE users SET referrals = referrals + 1 WHERE id = '$uid' LIMIT 1");
                }
            }

            Site::Redirect('/me');
        } else {
            Site::Redirect('/register/'.str_replace(' ', '_', 'Please finish the captcha!'));
        }
    }

    $Errors = Array(
        '1' =>  'Username is invalid',
        '2' =>  'Username is already in use',
        '3' =>  'Email address is invalid',
        '4' =>  'Email address already in use',
        '5' =>  'Passwords does not match',
        '6' =>  'Make sure your password contains between 4 - 32 characters',
        '7' =>  'Max users exceeded'
    );

    if ($Error != 1 && $Error != 2) {
        formData::Save('name', $Name);
        formData::Save('mail', $Mail);
    }

    if ($Error != 3 && $Error != 4) {
        formData::Save('name', $Name);
        formData::Save('mail', $Mail);
    }

    Site::Redirect('/register/'.str_replace(' ', '_', $Errors[$Error]).'');
}

if (isset(cms::$Router->Request->SubUrls[0]) && isset(cms::$Router->Request->SubUrls[0][1]))
{
	$Error = ucfirst(str_replace('_', ' ', substr(cms::$Router->Request->SubUrls[0], 1)));
    $this->Define('Error', Alert::Info('Something went wrong!', htmlspecialchars($Error)));
}


$this->LoadTpl('register');


?>
