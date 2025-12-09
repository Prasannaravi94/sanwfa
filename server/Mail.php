<?php
include "../Apps/PHPMailer/src/PHPMailer.php";
include "../Apps/PHPMailer/src/SMTP.php";
include "../Apps/PHPMailer/src/POP3.php";
include "../Apps/PHPMailer/src/OAuth.phpp";

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

function SendMail($mFrom,$mTo,$mSubject,$mMsg)
{
	$mail = new PHPMailer(true);                              
	try {

		$mail->SMTPDebug = 0;                             
		$mail->isSMTP();                                      
		$mail->Host = 'smtp.sendgrid.net'; 
		$mail->SMTPAuth = true;                               
		$mail->Username = 'apikey';                 
		$mail->Password = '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';                          
		$mail->SMTPSecure = 'tls';                            
		$mail->Port = 2525;                                    

		//Recipients
		$mail->setFrom($mFrom, $mFrom);
		$mail->addAddress($mTo, $mTo);     

		//Content
		$mail->isHTML(true);                                
		$mail->Subject = $mSubject;
		$mail->Body    = $mMsg;
		
		$mail->send();
		return true;
	} catch (Exception $e) {
		echo 'Message could not be sent. Mailer Error: ', $mail->ErrorInfo;
	}
}
?>