<?php
include "../Apps/PHPMailer/src/PHPMailer.php";
include "../Apps/PHPMailer/src/SMTP.php";
include "../Apps/PHPMailer/src/POP3.php";
include "../Apps/PHPMailer/src/OAuth.phpp";

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;
	$mFrom = 'support@saneforce.com';
	$mTo='a.sirajudeenimran@gmail.com';
	$mSubject='For Test';
	$mMsg='Hi';
	$mail = new PHPMailer(true);                              // Passing `true` enables exceptions
	try {
		//Server settings
		$mail->SMTPDebug = 0;                                 // Enable verbose debug output
		$mail->isSMTP();                                      // Set mailer to use SMTP
		$mail->Host = 'smtp.sendgrid.net';
		$mail->SMTPAuth = true;                               // Enable SMTP authentication
		$mail->Username = 'apikey';                 // SMTP username
		$mail->Password = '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';                           // SMTP password
		$mail->SMTPSecure = 'tls';                            // Enable TLS encryption, `ssl` also accepted
		$mail->Port = 2525;                                    // TCP port to connect to

		//Recipients
		$mail->setFrom($mFrom, $mFrom);
		$mail->addAddress($mTo, $mTo);     // Add a recipient

		//Content
		$mail->isHTML(true);                                  // Set email format to HTML
		$mail->Subject = $mSubject;
		$mail->Body    = $mMsg;
		//$mail->AltBody = 'This is the body in plain text for non-HTML mail clients';

		$mail->send();
		return true;
	} catch (Exception $e) {
		echo 'Message could not be sent. Mailer Error: ', $mail->ErrorInfo;
	}
?>