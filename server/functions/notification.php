<?php

function Send_Notify( $SFCode, $Message, $SF_Type ) {
    if ( $SF_Type == '1' ) {
        $sql = "SELECT MS.Sf_Name SFName, ACT.DeviceRegId RegFCM_ID from Mas_Salesforce MS LEFT JOIN Access_table ACT ON MS.Sf_Code = ACT.Sf_Code WHERE MS.Sf_Code='" . $SFCode . "'";
    } else if ( $SF_Type == '2' ) {
		$sql1 = "SELECT Sf_Name SFName WHERE Sf_Code='" . $SFCode . "'";
		$response_1 = performQuery( $sql1 );
        $sql = "SELECT MS.Sf_Name SFName, ACT.DeviceRegId RegFCM_ID from Mas_Salesforce MS LEFT JOIN Access_table ACT ON MS.Sf_Code = ACT.Sf_Code WHERE MS.Sf_Code=(SELECT Reporting_To_SF FROM Mas_Salesforce WHERE sf_Code='" . $SFCode . "')";
    }
    $response = performQuery( $sql );
    $SFName = $response_1[ 0 ][ 'SFName' ];
    $RegFCM_ID = $response[ 0 ][ 'RegFCM_ID' ];
    $Message = 'Hi ' . $SFName . ' ,' . $Message;
    FCM( $RegFCM_ID, $Message, 'SAN MED' );
}

function FCM( $FCMToken, $Message, $Title ) {
    define( "GOOGLE_API_KEY", "AAAATHBNn8o:APA91bHWIYnu34aQYPiRWCaDLCCM8soD_F3FqLZhaI_dYvHYMCQsA2d_l92iLIndIo-wdByIRmsl9hcAhG-6eW4wmz6eM5Yz_gN0Lybf3OOYoSC6rrpPR-Lirv8cTN6qeoiWLFxL8dvQ" );
    define( "GOOGLE_FCM_URL", "https://fcm.googleapis.com/fcm/send" );
    $postobject = array( 'registration_ids' => array( $FCMToken ), 'notification' => array( "body" => $Message, "title" => $Title ), 'priority' => 'high' );
    $headers = array( 'Authorization: key=' . GOOGLE_API_KEY, 'Content-Type: application/json' );
    $ch = curl_init();
    curl_setopt( $ch, CURLOPT_URL, GOOGLE_FCM_URL );
    curl_setopt( $ch, CURLOPT_POST, true );
    curl_setopt( $ch, CURLOPT_HTTPHEADER, $headers );
    curl_setopt( $ch, CURLOPT_RETURNTRANSFER, true );
    curl_setopt( $ch, CURLOPT_SSL_VERIFYPEER, false );
    curl_setopt( $ch, CURLOPT_POSTFIELDS, json_encode( $postobject ) );
    $result = curl_exec( $ch );
    if ( $result === FALSE ) {
        die( 'Problem occurred: ' . curl_error( $ch ) );
    }
    curl_close( $ch );
}
?>