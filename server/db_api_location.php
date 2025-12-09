<?php
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, GET, OPTIONS');
header('Content-Type: application/json; Charset="UTF-8"');
date_default_timezone_set("Asia/Kolkata");
include "dbConn.php";
include "utils1.php";
    $data = json_decode( $_POST[ 'data' ], true );
    $Owndiv = ( string )$data[ 'division_code' ];
	$from_month = ( string )$data[ 'from_month' ];
	$from_year = ( string )$data[ 'from_year' ];
	$to_month = ( string )$data[ 'to_month' ];
	$to_year = ( string )$data[ 'to_year' ];
	$type = ( string )$data[ 'type' ];
	if($Owndiv=="0")
		 $sql="select division_code from Access_Master where geochk=0";
    else
	     $sql="select division_code from Access_Master where geochk=0 and division_code=$Owndiv";

	$tr=performQuery($sql);

	for($j=0;$j<count($tr);$j++){
			$Owndiv=$tr[$j]['division_code'];

		if($type=="1"){
			$query="select top 100 lati,long,Trans_Detail_Slno from dcrdetail_lst_temp where division_code=$Owndiv and GeoAddrs='NA' and lati!='' and lati is not null and long!='' and long is not null and month(modtime)=cast($from_month as int) and month(modtime)=cast($to_month as int) and year(modtime)=cast($from_year as int) and year(modtime)=cast($to_year as int) order by Trans_Detail_Slno"; 
			$getlatlong=performQuery( $query );
			for($i=0;$i<count($getlatlong);$i++){
				$lat=$getlatlong[$i]['lati'];
			    $long=$getlatlong[$i]['long'];
				$transDetNo=$getlatlong[$i]['Trans_Detail_Slno'];
                $address=get_address_from_coords($lat,$long);
				$query="update dcrdetail_lst_temp set GeoAddrs='".$address."' where Trans_Detail_Slno='".$transDetNo."'";
			    performQuery( $query );
			}
			$query="select top 150 lati,long,Trans_Detail_Slno from dcrdetail_lst_trans where division_code=$Owndiv and GeoAddrs='NA' and lati!='' and lati is not null and long!='' and long is not null and month(modtime)=cast($from_month as int) and month(modtime)=cast($to_month as int) and year(modtime)=cast($from_year as int) and year(modtime)=cast($to_year as int)  order by Trans_Detail_Slno"; 
			$getlatlong=performQuery( $query );
			for($k=0;$k<count($getlatlong);$k++){
				$lat=$getlatlong[$k]['lati'];
			    $long=$getlatlong[$k]['long'];
				$transDetNo=$getlatlong[$k]['Trans_Detail_Slno'];
                $address=get_address_from_coords($lat,$long);
				$query="update dcrdetail_lst_trans set GeoAddrs='".$address."' where Trans_Detail_Slno='".$transDetNo."'";
			    performQuery( $query );
			}
		}
		if($type=="2"||$type=="3"||$type=="5"){
			$query="select top 100 lati,long,Trans_Detail_Slno from DCRDetail_CSH_Temp where division_code=$Owndiv and GeoAddrs='NA' and lati!='' and lati is not null and long!='' and long is not null and month(modtime)=cast($from_month as int) and month(modtime)=cast($to_month as int) and year(modtime)=cast($from_year as int) and year(modtime)=cast($to_year as int)";
			$getlatlong=performQuery( $query );
			for($i=0;$i<count($getlatlong);$i++){
				$lat=$getlatlong[$i]['lati'];
			    $long=$getlatlong[$i]['long'];
				$transDetNo=$getlatlong[$i]['Trans_Detail_Slno'];
                $address=get_address_from_coords($lat,$long);
				$query="update DCRDetail_CSH_Temp set GeoAddrs='".$address."' where Trans_Detail_Slno='".$transDetNo."'";
			    performQuery( $query );
			}
			$query="select top 150 lati,long,Trans_Detail_Slno from DCRDetail_CSH_Trans where division_code=$Owndiv and GeoAddrs='NA' and lati!='' and lati is not null and long!='' and long is not null and month(modtime)=cast($from_month as int) and month(modtime)=cast($to_month as int) and year(modtime)=cast($from_year as int) and year(modtime)=cast($to_year as int)";
			$getlatlong=performQuery( $query );
			for($k=0;$k<count($getlatlong);$k++){
				$lat=$getlatlong[$k]['lati'];
			    $long=$getlatlong[$k]['long'];
				$transDetNo=$getlatlong[$k]['Trans_Detail_Slno'];
                $address=get_address_from_coords($lat,$long);
				$query="update DCRDetail_CSH_Trans set GeoAddrs='".$address."' where Trans_Detail_Slno='".$transDetNo."'";
			    performQuery( $query );
			}
		}
		if($type=="4"){
			$query="select lati,long,Trans_Detail_Slno from DCRDetail_Unlst_Temp where division_code=$Owndiv and GeoAddrs='NA' and lati!='' and lati is not null and long!='' and long is not null and month(modtime)=cast($from_month as int) and month(modtime)=cast($to_month as int) and year(modtime)=cast($from_year as int) and year(modtime)=cast($to_year as int)";
			$getlatlong=performQuery( $query );
			for($i=0;$i<count($getlatlong);$i++){
				$lat=$getlatlong[$i]['lati'];
			    $long=$getlatlong[$i]['long'];
				$transDetNo=$getlatlong[$i]['Trans_Detail_Slno'];
                $address=get_address_from_coords($lat,$long);
				$query="update DCRDetail_Unlst_Temp set GeoAddrs='".$address."' where Trans_Detail_Slno='".$transDetNo."'";
			    performQuery( $query );
			}
			$query="select lati,long,Trans_Detail_Slno from DCRDetail_Unlst_Trans where division_code=$Owndiv and GeoAddrs='NA' and lati!='' and lati is not null and long!='' and long is not null and month(modtime)=cast($from_month as int) and month(modtime)=cast($to_month as int) and year(modtime)=cast($from_year as int) and year(modtime)=cast($to_year as int)";
			$getlatlong=performQuery( $query );
			for($k=0;$k<count($getlatlong);$k++){
				$lat=$getlatlong[$k]['lati'];
			    $long=$getlatlong[$k]['long'];
				$transDetNo=$getlatlong[$k]['Trans_Detail_Slno'];
                $address=get_address_from_coords($lat,$long);
				$query="update DCRDetail_Unlst_Trans set GeoAddrs='".$address."' where Trans_Detail_Slno='".$transDetNo."'";
			    performQuery( $query );
			}
		}
		if($type=="6"){
			$query="select lati,long,Trans_Detail_Slno from DCRDetail_cip_Temp where division_code=$Owndiv and GeoAddrs='NA' and lati!='' and lati is not null and long!='' and long is not null and month(modtime)>=cast($from_month as int) and month(modtime)<=cast($to_month as int) and year(modtime)>=cast($from_year as int) and year(modtime)<=cast($to_year as int)";
			$getlatlong=performQuery( $query );
			for($i=0;$i<count($getlatlong);$i++){
				$lat=$getlatlong[$i]['lati'];
			    $long=$getlatlong[$i]['long'];
				$transDetNo=$getlatlong[$i]['Trans_Detail_Slno'];
                $address=get_address_from_coords($lat,$long);
				$query="update DCRDetail_cip_Temp set GeoAddrs='".$address."' where Trans_Detail_Slno='".$transDetNo."'";
			    performQuery( $query );
			}
			$query="select lati,long,Trans_Detail_Slno from DCRDetail_cip_Trans where division_code=$Owndiv and GeoAddrs='NA' and lati!='' and lati is not null and long!='' and long is not null and month(modtime)>=cast($from_month as int) and month(modtime)<=cast($to_month as int) and year(modtime)>=cast($from_year as int) and year(modtime)<=cast($to_year as int)";
			$getlatlong=performQuery( $query );
			for($k=0;$k<count($getlatlong);$k++){
				$lat=$getlatlong[$k]['lati'];
			    $long=$getlatlong[$k]['long'];
				$transDetNo=$getlatlong[$k]['Trans_Detail_Slno'];
                $address=get_address_from_coords($lat,$long);
				$query="update DCRDetail_cip_Trans set GeoAddrs='".$address."' where Trans_Detail_Slno='".$transDetNo."'";
			    performQuery( $query );
			}
		}
	}
	
	
// function get_address_from_coords1($lat, $lng) {
    // $url = "https://nominatim.openstreetmap.org/reverse?format=json&lat={$lat}&lon={$lng}";
    // $options = [
    // 'http' => [
    // 'header' => "User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/58.0.3029.110 Safari/537.3\r\n"
    // ]
    // ];
    // $context = stream_context_create($options);
	
	// //echo $context;die;
    // $response = file_get_contents($url,false,$context);

    // if ($response === false) {
       // echo "Error fetching data: " . error_get_last()['message'];
       // $address = 'Address not found';
    // } else {
       // $data = json_decode($response, true);
       // $address = isset($data['display_name']) ? $data['display_name'] : 'Address not found';
    // }
    // return $address;
// }

function get_address_from_coords($latitude, $longitude) {
    $url = "https://nominatim.openstreetmap.org/reverse?format=json&lat={$latitude}&lon={$longitude}";

    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, $url);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
    curl_setopt($ch, CURLOPT_USERAGENT, 'PHP script');
    curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
    $response = curl_exec($ch);

    if (curl_errno($ch)) {
        return 'Error: ' . curl_error($ch);
    }

    curl_close($ch);
	if ($response === false) {
       echo "Error fetching data: " . error_get_last()['message'];
       $address = 'Address not found';
    } else {
    $data = json_decode($response, true);
    $address = isset($data['display_name']) ? $data['display_name'] : 'Address not found';
	}
    return $address;
}
 

?>

