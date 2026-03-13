<?php
$this->Title = 'Contact settings';

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

if(isset($_GET['verify']))
{
    if(Users::$Session->GetFromDb('mail_verified') === "0") {
        $mail = new PHPMailer(true);                              // Passing `true` enables exceptions
        try {
            //Server settings
            //$mail->SMTPDebug = 2;                                 // Enable verbose debug output
            $mail->isSMTP();                                      // Set mailer to use SMTP
            $mail->Host = 'smtp.gmail.com';  // Specify main and backup SMTP servers
            $mail->SMTPAuth = true;                               // Enable SMTP authentication
            $mail->Username = '';                 // SMTP username
            $mail->Password = '';                           // SMTP password
            $mail->SMTPSecure = 'ssl';                            // Enable TLS encryption, `ssl` also accepted
            $mail->Port = 465;                                    // TCP port to connect to

            //Recipients
            $mail->setFrom('no-reply@lebbo.pw', Config::R('hotel_name').' Hotel');
            $mail->addAddress(Users::$Session->GetFromDb('mail'), Users::$Session->GetFromDb('username'));     // Add a recipient
            //$mail->addAddress('ellen@example.com');               // Name is optional
            //$mail->addReplyTo('info@example.com', 'Information');
            //$mail->addCC('cc@example.com');
            //$mail->addBCC('bcc@example.com');

            //Content
            $mail->isHTML(true);                                  // Set email format to HTML
            $mail->Subject = 'Verify your account';
            $mail->Body    = '
            <p>Hi '.Users::$Session->GetFromDb('username').',</p>
            <p>In order to active your '.Config::R('hotel_name').' account please follow this link:</p>
            <p>---------------------
            <br />
            Username: '.Users::$Session->GetFromDb('username').'
            <br />
            Verify: 
            <a href="'.Config::R('website_url').'/verify?mail='.Users::$Session->GetFromDb('mail').'&code='.Users::$Session->GetFromDb('account_created').'">click here</a>!
            <br />
            ---------------------
            <br /><br />
            Regards,
            <br />- '.Config::R('hotel_name').' Management.</p>';
            //$mail->AltBody = 'This is the body in plain text for non-HTML mail clients';

            $mail->send();
            $Alert = Alert::Success('Please check your email for further instructions! ', 'It can take up to 10 minutes for the email to arrive.');
        } catch (Exception $e) {
            $Alert = Alert::Danger('Someting went wrong!', 'Email could not be sent, please contact a developer!');
        }
    } else {
        $Alert = AlertNoTitle::Danger('Your email is already verified. No need to do it again! (:');
    }
}

if(isset($_GET['error'])) {
    $Alert = AlertNoTitle::Danger('We could not verify your email address. Please try again.');
}

if(isset($_GET['online'])) {
    $Alert = AlertNoTitle::Danger('Please log out from the client in order to verify your email.');
}

if(isset($_GET['verified'])) {
    $Alert = AlertNoTitle::Success('All set! Your email is now verified!');
}

if(isset($_POST['mail'])) {
    $user_mail = htmlspecialchars($_POST['mail']);
    if(CMS::$SQL->query("SELECT id, mail FROM users WHERE mail = '$user_mail'")->num_rows > 0) {
        $Alert = Alert::Danger('Something went wrong!', 'Email address is already in use!');
    } else {
        if(Site::Hash($_POST['current_password']) == Users::$Session->GetFromDb('password')) {
            Users::$Session->Update('mail', htmlspecialchars($_POST['mail']));
            Users::$Session->Update('mail_verified', '0');
            $Alert = Alert::Success('Success!', 'Your email has been changed');
        } else {
            $Alert = Alert::Danger('Something went wrong!', 'Incorrect password');
        }
    }
}

$this->LoadTpl('contact');
?>