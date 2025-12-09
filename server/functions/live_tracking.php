<?php

function LiveTracking_Save( $SF_Code, $DivisionCode ) {
    $data = $GLOBALS[ 'Data' ];
    $query = "SELECT sf_emp_id,Employee_Id FROM GPS_FieldForce WHERE SF_Code='" . $SF_Code . "'";
    $response = performQuery( $query );
    $empid = $response[ 0 ][ 'sf_emp_id' ];
    $employeeid = $response[ 0 ][ 'Employee_Id' ];
	$Tracking_Post_Data = json_encode($_POST['data'], true);
	$Tracking_Post_Data_1 = str_replace("'", "",$Tracking_Post_Data);
	$Today = date( 'Y-m-d 00:00:00.000' );
	$query="INSERT INTO GPS_Tracking_DCR select '$SF_Code','$DivisionCode','$Tracking_Post_Data_1', getdate(),'$Today','GPS'";
	performQuery( $query );
    for ( $ik = 0; $ik < count( $data ); $ik++ ) {
        $query = "INSERT INTO tbTrackLoction(SF_code,Emp_Id,Employee_Id,DtTm,Lat,Lon,Addr,Auc,EMod,Battery,SF_Mobile,updatetime,IsOnline) SELECT '$SF_Code ','$empid','$employeeid','" . $data[ $ik ][ 'Time' ] . "','" . $data[ $ik ][ 'Latitude' ] . "','" . $data[ $ik ][ 'Longitude' ] . "','" . $data[ $ik ][ 'Address' ] . "','','Apps','" . $data[ $ik ][ 'Battery' ] . "','" . $data[ $ik ][ 'Mobile' ] . "',getdate(),'" . $data[ $ik ][ 'IsOnline' ] . "'";
        performQuery( $query );
		// $fp = fopen('ex.txt', 'w');
		// fwrite($fp, $sql);
		// fclose($fp);
    }
	for ( $ik = 0; $ik < count( $data ); $ik++ ) {
        $query = "INSERT INTO GPS_tbTrackLoction(SF_code,Emp_Id,Employee_Id,DtTm,Lat,Lon,Addr,Auc,EMod,Battery,SF_Mobile,updatetime,IsOnline,Division_code,Track_type) SELECT '$SF_Code ','$empid','$employeeid','" . $data[ $ik ][ 'Time' ] . "','" . $data[ $ik ][ 'Latitude' ] . "','" . $data[ $ik ][ 'Longitude' ] . "','" . $data[ $ik ][ 'Address' ] . "','','Apps','" . $data[ $ik ][ 'Battery' ] . "','" . $data[ $ik ][ 'Mobile' ] . "',getdate(),'" . $data[ $ik ][ 'IsOnline' ] . "','$DivisionCode','L'";
        performQuery( $query );
		// $fp = fopen('ex.txt', 'w');
		// fwrite($fp, $sql);
		// fclose($fp);
    }
    $result = array();
    $result[ 'success' ] = true;
    outputJSON( $result );
}
?>