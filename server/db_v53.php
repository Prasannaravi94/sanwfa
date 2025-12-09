<?php

header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, GET, OPTIONS');
$URL_BASE = "/";
date_default_timezone_set("Asia/Kolkata");

include "dbConn.php";
include "utils.php";
//include "Mail.php";$resp=[];
// $resp=[];
// $resp[ "success" ] = true;
    // echo json_encode( $resp );

function send_gcm_notify($reg_id, $message) {
    define("GOOGLE_API_KEY", "AIzaSyC8LnqY6kl_sx27tGOZ_Q92L0id7I13Kyg");
    define("GOOGLE_GCM_URL", "https://android.googleapis.com/gcm/send");

    $fields = array(
        'registration_ids' => array($reg_id),
        'data' => array("message" => $message, "title" => "Leave Application"),
    );

    $headers = array(
        'Authorization: key=' . GOOGLE_API_KEY,
        'Content-Type: application/json'
    );

    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, GOOGLE_GCM_URL);
    curl_setopt($ch, CURLOPT_POST, true);
    curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
    curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($fields));

    $result = curl_exec($ch);
    if ($result === FALSE) {
        die('Problem occurred: ' . curl_error($ch));
    }

    curl_close($ch);
    //echo $result;
}
// function callApi($url,$data,$from){
  // define("GOOGLE_API_KEY", "AIzaSyC8LnqY6kl_sx27tGOZ_Q92L0id7I13Kyg");
 // $headers = array(
        // 'Authorization: key=' . GOOGLE_API_KEY,
        // 'Content-Type: application/json'
    // );
// $client = curl_init($url);
// if($from=="0")
 // curl_setopt($client, CURLOPT_GET, true);
// else
// curl_setopt($client, CURLOPT_POST, true);
  // curl_setopt($client, CURLOPT_HTTPHEADER, $headers);
 // curl_setopt($client, CURLOPT_SSL_VERIFYPEER, false);
 // curl_setopt($client,CURLOPT_RETURNTRANSFER,true);
// if($from=="1")
 // curl_setopt($client, CURLOPT_POSTFIELDS, $data);

// $response=curl_exec($client);
 // if ($response === FALSE) {
        // die('Problem occurred: ' . curl_error($client));
    // }
// curl_close($client);
// return $response;

// }
function actionLogin() {
    global $URL_BASE;
    $data = json_decode($_POST['data'], true);
    $username = (string) $data['name'];
    $password = (string) $data['password'];
    $DeviceRegId = (string) $data['DeviceRegId'];
	$version = $data['versionNo'];
	$login_mode = $data['mode'];
	$AppDeviceRegId=$data['AppDeviceRegId'];
$division=(string)$data['division'];
	// if($AppDeviceRegId==null){
	        // $respon['success'] = false;
	        // $respon['msg'] = "Please Enable Perimission into your mobile setting like goto settings->apps->sansfa app->permission-> enable all the elements";
	        // return outputJSON($respon);
	// die;
	// }
    $query = "exec LoginAPP '$username','$password'";
    global $conn;
    $arr;
    $res = sqlsrv_query($conn, $query);
    if ($res) {
        $result = array();
        while ($row = sqlsrv_fetch_array($res, SQLSRV_FETCH_ASSOC)) {
            $result[] = $row;
        }

        $arr = $result;
    }
   // sqlsrv_close();
	sqlsrv_close($conn);
    $respon = array();
    $count = count($arr);
    if ($count == 1) {
        $respon['success'] = true;
        $respon['sfCode'] = $arr[0]['SF_Code'];
        $sfName = utf8_encode(trim(preg_replace("/[\r\n]+/", " ", $arr[0]['SF_Name'])));
        $respon['sfName'] = $sfName;
	//	$respon['sftype'] = $sftype;
        $respon['divisionCode'] = $arr[0]['Division_Code'];
        $respon['call_report'] = $arr[0]['call_report'];
        $respon['desigCode'] = $arr[0]['desig_Code'];
        $respon['HlfNeed'] = $arr[0]['MGRHlfDy'];
        if (!empty($DeviceRegId)) {
            $sql = "update Access_Table set  DeviceRegId='$DeviceRegId' where sf_code='" . $arr[0]['SF_Code'] . "'";
            performQuery($sql);
        }
        if ($arr[0]['desig_Code'] == "MR") {
            $query = "Select count(SF_Code) Cnt from Salesforce_Master where sf_Tp_Reporting='" . $arr[0]['SF_Code'] . "'";
            $dsgc = performQuery($query);
            if ($dsgc[0]['Cnt'] > 0)
                $respon['desigCode'] = "AM";
            else
                $respon['HlfNeed'] = $arr[0]['MRHlfDy'];
        }
		$dat=date('Y-m-d');
		$ty = date('Y-m-d H:i:s');
$sql1 ="insert into version_ctrl select '".$arr[0]['SF_Code']."','$dat','$ty','$version','$login_mode'";
		performQuery($sql1);
		$sql="select * from TP_Attendance_App where Sf_Code='" . $arr[0]['SF_Code'] . "' and DATEADD(dd, 0, DATEDIFF(dd,0,Start_Time))='$dat'";
		$attendance=performQuery($sql);
		if(count($attendance)==0)
		$respon['attendanceView'] = 0;
		else
		$respon['attendanceView'] = 1;

        $respon['AppTyp'] = 0;
		$respon['Attendance'] = $arr[0]['Attendance'];
        $respon['TBase'] = $arr[0]['TBase'];
        $respon['GeoChk'] = $arr[0]['GeoNeed'];
        $respon['ChmNeed'] = $arr[0]['ChmNeed'];
        $respon['StkNeed'] = $arr[0]['StkNeed'];
        $respon['UNLNeed'] = $arr[0]['UNLNeed'];
        $respon['DPNeed'] = $arr[0]['DPNeed'];
        $respon['DINeed'] = $arr[0]['DINeed'];
        $respon['CPNeed'] = $arr[0]['CPNeed'];
        $respon['CINeed'] = $arr[0]['CINeed'];
        $respon['SPNeed'] = $arr[0]['SPNeed'];
        $respon['SINeed'] = $arr[0]['SINeed'];
        $respon['NPNeed'] = $arr[0]['NPNeed'];
        $respon['NINeed'] = $arr[0]['NINeed'];
        $respon['DrCap'] = $arr[0]['DrCap'];
        $respon['ChmCap'] = $arr[0]['ChmCap'];
        $respon['StkCap'] = $arr[0]['StkCap'];
        $respon['NLCap'] = $arr[0]['NLCap'];
		$respon[ 'DisRad' ] = $arr[ 0 ][ 'DisRad' ];
	    $respon['MCLDet'] = $arr[0]['MCLDet'];
		$respon['username'] = $arr[0]['UsrDfd_UserName'];
		$respon['call_report_from_date'] = $arr[0]['call_report_from_date'];
		$respon['call_report_to_date'] = $arr[0]['call_report_to_date'];


        $respon['DRxCap'] = $arr[0]['DrRxQCap'];
        $respon['DSmpCap'] = $arr[0]['DrSmpQCap'];
        $respon['CQCap'] = $arr[0]['ChmQCap'];
        $respon['SQCap'] = $arr[0]['StkQCap'];
        $respon['NRxCap'] = $arr[0]['NLRxQCap'];
        $respon['NSmpCap'] = $arr[0]['NLSmpQCap'];
        $respon['SFStat'] = $arr[0]['SFStat'];
		$respon['sftype'] = $arr[0]['sf_type'];
        $respon['days'] = $arr[0]['days'];
        $respon['No_of_TP_View'] = $arr[0]['No_of_TP_View'];
        $respon['SFTPDate'] = $arr[0]['SFTPDate'];
 		$respon['circular'] = $arr[0]['circular'];
		$respon['doctor_dobdow'] = $arr[0]['doctor_dobdow'];
		$respon['Doc_Pob_Mandatory_Need'] = $arr[0]['Doc_Pob_Mandatory_Need'];
		$respon['Chm_Pob_Mandatory_Need'] = $arr[0]['Chm_Pob_Mandatory_Need'];
		$respon['product_pob_need_msg'] = $arr[0]['product_pob_need_msg'];
		$respon['product_pob_need'] = $arr[0]['product_pob_need'];
		$respon['multiple_doc_need'] = $arr[0]['multiple_doc_need'];
		$respon['mailneed'] = $arr[0]['mailneed'];
		$respon['TPDCR_Deviation_Appr_Status'] = $arr[0]['TPDCR_Deviation_Appr_Status'];
		$respon['TPDCR_Deviation'] = $arr[0]['TPDCR_Deviation'];
		$respon['TPDCR_MGRAppr'] = $arr[0]['TPDCR_MGRAppr'];
		$respon['NextVst'] = $arr[0]['NextVst'];
		$respon['NextVst_Mandatory_Need'] = $arr[0]['NextVst_Mandatory_Need'];
                $respon['TP_Mandatory_Need'] = $arr[0]['TP_Mandatory_Need'];
                $respon['Appr_Mandatory_Need'] = $arr[0]['Appr_Mandatory_Need'];
                $respon['RCPAQty_Need'] = $arr[0]['RCPAQty_Need'];
                $respon['Prod_Stk_Need'] = $arr[0]['Prod_Stk_Need'];
$respon['Tp_Start_Date'] = $arr[0]['Tp_Start_Date'];
$respon['Tp_End_Date'] = $arr[0]['Tp_End_Date'];
$respon['currentDay'] = $arr[0]['currentDay'];
$respon['dayplan_tp_based'] = $arr[0]['dayplan_tp_based'];
$respon['cip_need'] = $arr[0]['cip_need'];
$respon['hosp_need'] = $arr[0]['hosp_need'];

$respon['DQNeed'] = $arr[0]['DQNeed'];
$respon['CQNeed'] = $arr[0]['CQNeed'];
$respon['SQNeed'] = $arr[0]['SQNeed'];
$respon['NQNeed'] = $arr[0]['NQNeed'];
$respon['HQNeed'] = $arr[0]['HQNeed'];
$respon['DENeed'] = $arr[0]['DENeed'];
$respon['CENeed'] = $arr[0]['CENeed'];
$respon['SENeed'] = $arr[0]['SENeed'];
$respon['NENeed'] = $arr[0]['NENeed'];
$respon['CIP_ENeed'] = $arr[0]['CIP_ENeed'];
$respon['HENeed'] = $arr[0]['HENeed'];

$respon['DENeed'] = $arr[0]['DENeed'];
$respon['CENeed'] = $arr[0]['CENeed'];
$respon['SENeed'] = $arr[0]['SENeed'];
$respon['NENeed'] = $arr[0]['NENeed'];
$respon['DQNeed'] = $arr[0]['DQNeed'];
$respon['DFNeed'] = $arr[0]['DFNeed'];
$respon['CFNeed'] = $arr[0]['CFNeed'];
$respon['SFNeed'] = $arr[0]['SFNeed'];
$respon['NFNeed'] = $arr[0]['NFNeed'];

$respon['Doc_Pob_Need'] = $arr[0]['Doc_Pob_Need'];
$respon['Chm_Pob_Need'] = $arr[0]['Chm_Pob_Need'];
$respon['Stk_Pob_Need'] = $arr[0]['Stk_Pob_Need'];
$respon['Ul_Pob_Need'] = $arr[0]['Ul_Pob_Need'];
$respon['Stk_Pob_Mandatory_Need'] = $arr[0]['Stk_Pob_Mandatory_Need'];
$respon['Ul_Pob_Mandatory_Need'] = $arr[0]['Ul_Pob_Mandatory_Need'];
$respon['Doc_jointwork_Need'] = $arr[0]['Doc_jointwork_Need'];
$respon['Chm_jointwork_Need'] = $arr[0]['Chm_jointwork_Need'];
$respon['Stk_jointwork_Need'] = $arr[0]['Stk_jointwork_Need'];
$respon['Ul_jointwork_Need'] = $arr[0]['Ul_jointwork_Need'];
$respon['Doc_jointwork_Mandatory_Need'] = $arr[0]['Doc_jointwork_Mandatory_Need'];
$respon['Chm_jointwork_Mandatory_Need'] = $arr[0]['Chm_jointwork_Mandatory_Need'];
$respon['Stk_jointwork_Mandatory_Need'] = $arr[0]['Stk_jointwork_Mandatory_Need'];
$respon['Ul_jointwork_Mandatory_Need'] = $arr[0]['Ul_jointwork_Mandatory_Need'];
$respon['Doc_Product_caption'] = $arr[0]['Doc_Product_caption'];
$respon['Chm_Product_caption'] = $arr[0]['Chm_Product_caption'];
$respon['Stk_Product_caption'] = $arr[0]['Stk_Product_caption'];
$respon['Ul_Product_caption'] = $arr[0]['Ul_Product_caption'];
$respon['apprMgr'] = $arr[0]['apprMgr'];
$respon['salesMgr'] = $arr[0]['salesMgr'];

$respon['ExpenceNd'] = $arr[0]['ExpenceNd'];
$respon['ExpenceNd_mandatory'] = $arr[0]['ExpenceNd_mandatory'];

$respon['SrtNd'] = $arr[0]['SrtNd'];

$respon['SrtMandNd'] = $arr[0]['SrtMandNd'];
$respon['CustSrtNd'] = $arr[0]['CustSrtNd'];
$respon['hosp_dcr'] = $arr[0]['hosp_dcr'];
$respon['single_activity'] = $arr[0]['single_activity'];
$respon['entryFormMgr'] = $arr[0]['entryFormMgr'];
$respon['entryFormNeed'] = $arr[0]['entryFormNeed'];
  $div = $respon['divisionCode'];
    $divs = explode(",", $div . ",");
    $Owndiv = (string) $divs[0];
/*if($division!=null){
if($Owndiv!=$division){
	$respon=array();
	$respon['success'] = false;
		        $respon['msg'] = "Wrong License Key..";
		        return outputJSON($respon);
}
}*/
		if($arr[0]['app_device_id']==""&&$arr[0]['SFStat']==0)
		{						
		$sql="update access_table set app_device_id='$AppDeviceRegId' where Sf_Code='" . $arr[0]['SF_Code'] . "'";
		performQuery($sql);
		}
		else if($arr[0]['app_device_id']!=$AppDeviceRegId&&$arr[0]['DeviceId_Need']==0){
		$respon=array();
		 $respon['success'] = false;
		        $respon['msg'] = "Device Not Valid..";
		        return outputJSON($respon); die;
		}
		        return outputJSON($respon);
		    } else {
				$respon['success'] = false;
		        $respon['msg'] = "Check User and Password";
		        return outputJSON($respon);
		    }
		}
function getProducts() {
    $sfCode = $_GET['sfCode'];
    $DivisionCode = $_GET['divisionCode'];

    $query = "exec getAppProd '" . $sfCode . "'"; //,'".$DivisionCode."'";
    return performQuery($query);
}

function getAPPSetups() {
    $rqSF = $_GET['rSF'];
    $query = "exec getAPPSetups '" . $rqSF . "'";
    return performQuery($query);
}

function getSubordinateMgr() {
    $sfCode = $_GET['rSF'];
    $param = array($sfCode);
    $query = "exec getHyrSF_APP '" . $sfCode . "'";
    return performQuery($query);
}

function getSubordinate() {
    $sfCode = $_GET['rSF'];
    $param = array($sfCode);
    $query = "exec getBaseLvlSFs_APP '" . $sfCode . "'";
    return performQuery($query);
}

function getJointWork() {
    $sfCode = $_GET['sfCode'];
    $rqSF = $_GET['rSF'];
    $query = "exec getJointWork_App '" . $sfCode . "','" . $rqSF . "'";
    return performQuery($query);
}

function getDtTPview() {
    $data = json_decode($_POST['data'], true);
    $sfCode = (string) $data['sfCode'];
    $t = strtotime(str_replace("Z", "", str_replace("T", " ", $data['tpDate'])));
    $TpDt = date('Y-m-d 00:00:00', $t);
    $Qry = "exec spTPViewDtws '$sfCode','$TpDt'";
    $respon = performQuery($Qry);
    return outputJSON($respon);
}

function getTPview() {
    $data = json_decode($_POST['data'], true);
    $sfCode = (string) $data['sfCode'];
    $t = strtotime(str_replace("Z", "", str_replace("T", " ", $data['mnthYr'])));
    $TpDt = date('Y-m-d 00:00:00', $t);
    $Qry = "SELECT convert(varchar,Tour_Date,103) [date],Worktype_Name_B wtype,replace(isnull(Tour_Schedule1,''),'0','') towns,replace(isnull(Tour_Schedule1,''),'0','') PlnNo,Worktype_Name_B1 wtype2,replace(isnull(Tour_Schedule2,''),'0','') towns2,replace(isnull(Tour_Schedule2,''),'0','') PlnNo2
,Worktype_Name_B2 wtype3,replace(isnull(Tour_Schedule3,''),'0','') towns3,replace(isnull(Tour_Schedule2,''),'0','') PlnNo3,SF_Code sf_code from Trans_TP T where sf_code='$sfCode' and Tour_Month=month('$TpDt') and Tour_year=year('$TpDt') order by Tour_Date";
    $respon = performQuery($Qry);
    return outputJSON($respon);
}

function getMonthSummary() {
    $sfCode = $_GET['rptSF'];
    $dyDt = $_GET['rptDt'];
$CustSrtNd=$_GET['CustSrtNd'];
if($CustSrtNd=="0")
 $query = "exec getMonthReportApp_cusAttendance '" . $sfCode . "','" . $dyDt . "'";
else
    $query = "exec getMonthSummaryApp '" . $sfCode . "','" . $dyDt . "'";
    return performQuery($query);
}

function getDayReport() {
    $sfCode = $_GET['sfCode'];
    $dyDt = $_GET['rptDt'];
  
$CustSrtNd=$_GET['CustSrtNd'];
   
if($CustSrtNd=="0")
 $query = "exec getDayReportApp_cusAttendance '" . $sfCode . "','" . $dyDt . "'";
else
 $query = "exec getDayReportApp '" . $sfCode . "','" . $dyDt . "'";

    return performQuery($query);
}

function getVstDets() {
    $ACd = $_GET['ACd'];
    $typ = $_GET['typ'];
$CustSrtNd=$_GET['CustSrtNd'];
   $sf=$_GET['sfCode'];
if($CustSrtNd=="0"&&$typ=="1"){
$query = "select convert(varchar,cast(convert(varchar,activity_date,101)  as date),20) activity_date from vwactivity_report where trans_slno='$ACd'";

$tr=performQuery($query);

$dcrdt=$tr[0]['activity_date'];
 $query = "exec spGetVstDetApp_cusAttendance '" . $dcrdt . "','" . $typ . "','$sf','" . $ACd . "'";
}
else
$query = "exec spGetVstDetApp '" . $ACd . "','" . $typ . "'"; 
    return performQuery($query);
}
function getVstOfficeWork(){
$sfCode = $_GET['sfCode'];
    $dyDt = $_GET['rptDt'];
  
$CustSrtNd=$_GET['CustSrtNd'];
 $query = "exec getOfficeWorkApp '" . $sfCode . "','" . $dyDt . "'";
    return performQuery($query);
}
function getVstOfficeMonthWork(){
$sfCode = $_GET['sfCode'];
    $dyDt = $_GET['rptDt'];
  
$CustSrtNd=$_GET['CustSrtNd'];
 $query = "exec getOfficeMonthWorkApp '" . $sfCode . "','" . $dyDt . "'";
//print_r($query);die;
    return performQuery($query);
}

function getDoctorDet(){
    $SF = $_GET['sfCode'];
    $MSL = $_GET['Msl_No'];

    $query = "select Doc_Cat_Code,Doc_Cat_ShortName,Doc_QuaCode, visit_hours,visit_days,REPLACE(visit_days,'/',',') visit_days1,REPLACE(visit_hours,'/',',') visit_hours1,ListedDr_Address3,Doc_Qua_Name,Doc_Special_Code,Doc_Spec_ShortName,Hospital_Address,convert(nvarchar(MAX), ListedDr_DOB, 23) ListedDr_DOB,convert(nvarchar(MAX), ListedDr_DOW, 23) ListedDr_DOW,ListedDr_Hospital,ListedDr_Sex,ListedDr_RegNo,Visiting_Card,Dr_Potential,Dr_Contribution from mas_listeddr where ListedDrCode='" . $MSL . "'";
$result=performQuery($query);
 return outputJSON($result);
}
function getPreCallDet() {
    $SF = $_GET['sfCode'];
    $MSL = $_GET['Msl_No'];

    $result = array();
    $query = "select SLVNo SVL,Doc_Cat_ShortName DrCat,Doc_Spec_ShortName DrSpl,isnull(stuff((select ', '+Doc_SubCatName from Mas_Doc_SubCategory S where CHARINDEX(cast(Doc_SubCatCode as varchar),D.Doc_SubCatCode)>0 for XML Path('')),1,2,''),'') DrCamp,isnull(stuff((select ', '+Product_Detail_Name from Map_LstDrs_Product M	inner join Mas_Product_Detail P on M.Product_Code=P.Product_Detail_Code and P.Division_Code=M.Division_Code where Listeddr_Code=D.ListedDrCode for XML Path('')),1,2,''),'') DrProd from mas_listeddr D where ListedDrCode='" . $MSL . "'";
    $as = performQuery($query);
    if (count($as) > 0) {
        $result['SVL'] = (string) $as[0]['SVL'];
        $result['DrCat'] = (string) $as[0]['DrCat'];
        $result['DrSpl'] = (string) $as[0]['DrSpl'];
        $result['DrCamp'] = (string) $as[0]['DrCamp'];
        $result['DrProd'] = (string) $as[0]['DrProd'];

        $result['success'] = true;

        $query = "select Trans_SlNo,Trans_Detail_Slno,convert(varchar,Activity_Date,0) Adate,Time DtTm1,convert(varchar,cast(convert(varchar,Activity_Date,101)+' '+Time  as datetime),20) as DtTm,(select top 1 call_feedback from vwActivity_Msl_Details where Trans_Detail_Info_Code='" . $MSL . "' order by DCRDt desc) CalFed,Activity_Remarks,products,gifts, line_of_action,activity_names,nextvstdate from vwLastVstDet where rw=1 and Trans_Detail_Info_Code='" . $MSL . "' and SF_Code='" . $SF . "'";
        $as = performQuery($query);
//echo $query;

        if (count($as) > 0) {
$dat=$as[0]['DtTm1'];
$nextvstdate=$as[0]['nextvstdate'];
 	$result['next_visit_date'] =$nextvstdate;
    $result['LVDt'] =date_format($dat,'d / m / Y g:i a');
 $result['line_of_action'] = (string) $as[0]['line_of_action'];
            $result['activity_names'] = (string) $as[0]['activity_names'];
            //$result['LVDt'] = date('d / m / Y g:i a', strtotime((string) $as[0]['DtTm']));
            $Prods = (string) $as[0]['products'];
            $sProds = explode("#", $Prods . '#');
            $sSmp = '';
            $sProm = '';
            for ($il = 0; $il < count($sProds); $il++) {
                if ($sProds[$il] != '') {
                    $spr = explode("~", $sProds[$il]);
                    $Qty = 0;
                    if (count($spr) > 0) {
                        $QVls = explode("$", $spr[1]);
                        $Qty = $QVls[0];
                        $Vals = $QVls[1];
                    }
                    if ($Qty > 0)
                        $sSmp = $sSmp . $spr[0] . " ( " . $Qty . " )" . (($Vals > 0) ? " ( " . $Vals . " )" : "");
                    else
                        $sProm = $sProm . $spr[0] . ", ";
                }
            }

            $result['CallFd'] = (string) $as[0]['CalFed'];
            $result['Rmks'] = (string) $as[0]['Activity_Remarks'];
            $result['ProdSmp'] = $sSmp;
            $result['Prodgvn'] = $sProm;
            $result['DrGft'] = (string) $as[0]['gifts'];
        }else {
            $result['success'] = false;
        }
    } else {
        $result['success'] = false;
    }
    return outputJSON($result);
}

function getEntryCount() {
    $sfCode = $_GET['sfCode'];
    $today = date('Y-m-d 00:00:00');
$CustSrtNd=$_GET['CustSrtNd'];

    $results = array();
if($CustSrtNd=="0"){
$query="select (select count(distinct cust_code) from (select * from (SELECT *,
      ROW_NUMBER() over ( partition by  division_code,sf_code,cust_code,
	  cast(activity_date as date) order by [activity_date] desc) as rw
 FROM TP_CustAttendance_App

) T
WHERE T.rw=1 and cast(T.activity_date as date)=cast('$today' as date)  and T.sf_code=H.sf_code) c 
left join vwActivity_MSL_Details d on cast(d.Trans_Detail_Info_Code  as varchar(20))=cast(c.cust_code  as varchar(20)) and d.sf_code=c.sf_code and cast(d.dcrdt as date)=cast(c.activity_date as date) 
) doctor_count  from vwActivity_Report H 
where H.SF_Code='" . $sfCode . "' and cast(activity_date as datetime)=cast('$today' as datetime)";
//echo $query;
 $temp = performQuery($query);
    $results[] = $temp[0];
}else{
    $query = "select Count(Trans_Detail_Info_Code) doctor_count from vwActivity_MSL_Details D inner join vwActivity_Report H on H.Trans_SlNo=D.Trans_SlNo where H.SF_Code='" . $sfCode . "' and cast(activity_date as datetime)=cast('$today' as datetime)";
    $temp = performQuery($query);
    $results[] = $temp[0];
}
    $query = "select Count(Trans_Detail_Info_Code) chemist_count from vwActivity_CSH_Detail D inner join vwActivity_Report H on H.Trans_SlNo=D.Trans_SlNo where H.SF_Code='" . $sfCode . "' and cast(activity_date as datetime)=cast('$today' as datetime) and Trans_Detail_Info_Type=2";
    $temp = performQuery($query);
    $results[] = $temp[0];
    $query = "select Count(Trans_Detail_Info_Code) stockist_count from vwActivity_CSH_Detail D inner join vwActivity_Report H on H.Trans_SlNo=D.Trans_SlNo where H.SF_Code='" . $sfCode . "' and cast(activity_date as datetime)=cast('$today' as datetime) and Trans_Detail_Info_Type=3";
    $temp = performQuery($query);
    $results[] = $temp[0];
    $query = "select Count(Trans_Detail_Info_Code) uldoctor_count from vwActivity_Unlst_Detail D inner join vwActivity_Report H on H.Trans_SlNo=D.Trans_SlNo where H.SF_Code='" . $sfCode . "' and cast(activity_date as datetime)=cast('$today' as datetime) and Trans_Detail_Info_Type=4";
    $temp = performQuery($query);
    $results[] = $temp[0];
    $query = "select isnull((SELECT top 1 isnull(remarks,'') from vwActivity_Report where sf_code='" . $sfCode . "' and cast(activity_date as datetime)=cast('$today' as datetime)),'') as remarks";
    $temp = performQuery($query);
    $results[] = $temp[0];
    $query = "select isnull((SELECT top 1 Half_Day_FW from vwActivity_Report where sf_code='" . $sfCode . "' and cast(activity_date as datetime)=cast('$today' as datetime)),'') as halfdaywrk";
    $temp = performQuery($query);
    $results[] = $temp[0];
    $query = "select Count(Trans_Detail_Info_Code) hospital_count from vwActivity_CSH_Detail D inner join vwActivity_Report H on H.Trans_SlNo=D.Trans_SlNo where H.SF_Code='" . $sfCode . "' and cast(activity_date as datetime)=cast('$today' as datetime) and Trans_Detail_Info_Type=5";
    $temp = performQuery($query);
    $results[] = $temp[0];
$query = "select Count(Trans_Detail_Info_Code) cip_count from vwActivity_CIP_Details D inner join vwActivity_Report H on H.Trans_SlNo=D.Trans_SlNo where H.SF_Code='" . $sfCode . "' and cast(activity_date as datetime)=cast('$today' as datetime) and Trans_Detail_Info_Type=6";
    //echo $query;
	$temp = performQuery($query);
    $results[] = $temp[0];
   $query = "select Count(Trans_Detail_Info_Code) ambulance_count from vwActivity_CSH_Detail D inner join vwActivity_Report H on H.Trans_SlNo=D.Trans_SlNo where H.SF_Code='" . $sfCode . "' and cast(activity_date as datetime)=cast('$today' as datetime) and Trans_Detail_Info_Type=7";
    $temp = performQuery($query);
    $results[] = $temp[0];
   $query = "select Count(Trans_Detail_Info_Code) others_count from vwActivity_CSH_Detail D inner join vwActivity_Report H on H.Trans_SlNo=D.Trans_SlNo where H.SF_Code='" . $sfCode . "' and cast(activity_date as datetime)=cast('$today' as datetime) and Trans_Detail_Info_Type=8";
    $temp = performQuery($query);
    $results[] = $temp[0];
    return $results;
}

function getaddress($lat, $lng) {
    $url = 'http://maps.googleapis.com/maps/api/geocode/json?latlng=' . trim($lat) . ',' . trim($lng) . '&sensor=false';
    $json = @file_get_contents($url);
    $data = json_decode($json);
    $status = $data->status;
    if ($status == "OK") {
        return $data->results[0]->formatted_address;
    } else {
        return false;
    }
}

function updEntry() {
    $today = date('Y-m-d 00:00:00');
    $data = json_decode($_POST['data'], true);
    $SFCode = (string) $data[0]['Activity_Report']['SF_code'];
    $sql = "select SF_Code from vwActivity_report where sf_Code=" . $SFCode . " and cast(activity_date as datetime)=cast('$today' as datetime)";
//echo $sql;
    $result = performQuery($sql);
    if (count($result) < 1) {
        $result = array();
        $result['success'] = false;
        $result['type'] = 2;
        $result['msg'] = 'No Call Report Submited...';
        outputJSON($result);
        die;
    }

    $Remarks = (string) $data[0]['Activity_Report']['remarks'];
    $HalfDy = (string) $data[0]['Activity_Report']['HalfDay_FW_Type'];


    $sql = "update DCRMain_Temp set Remarks=$Remarks,Half_Day_FW=$HalfDy where sf_Code=" . $SFCode . " and cast(activity_date as datetime)=cast('$today' as datetime)";
    $result = performQuery($sql);
    $sql = "update DCRMain_Trans set Remarks=$Remarks,Half_Day_FW=$HalfDy where sf_Code=" . $SFCode . " and cast(activity_date as datetime)=cast('$today' as datetime)";
    $result = performQuery($sql);
    $resp["success"] = true;
    echo json_encode($resp);
}

function getFromTableWR($tableName, $coloumns, $divisionCode, $sfCode = null, $orderBy = null, $where = null, $join = null, $today = null, $wt = null) {

    $query = "SELECT " . join(",", $coloumns) . " FROM $tableName as tab";
    if (!is_null($join)) {
        $query.=" join " . join(" join ", $join);
    }
    $query.= " WHERE tab.Division_Code=" . $divisionCode;

    if (!is_null($where)) {
        $query.=" and " . join(" or ", $where);
    }

    if (!is_null($today)) {
        $today = date('Y-m-d 00:00:00');

        $query.="and cast(tab.activity_date as datetime)=cast('$today' as datetime)";
    }

    if (!is_null($orderBy)) {
        $query .=" ORDER BY " . join(", ", $orderBy);
    } 
    return performQuery($query);
}

function getFromTable($tableName, $coloumns, $divisionCode, $sfCode = null, $orderBy = null, $where = null, $join = null, $today = null, $wt = null) {

    $query = "SELECT " . join(",", $coloumns) . " FROM $tableName as tab";
    if (!is_null($join)) {
        $query.=" join " . join(" join ", $join);
    }

    if (!is_null($sfCode)) {
        $query .=" WHERE tab.SF_Code='$sfCode'";
    } else {
        $query.= " WHERE tab.Division_Code=" . $divisionCode;
    }



    if (!is_null($where)) {
        $query.=" and " . join(" and ", $where);
    }
    if (!is_null($today)) {
        $today = date('Y-m-d 00:00:00');
        $query.=" and cast(tab.activity_date as datetime)=cast('$today' as datetime)";
    }
    if (!is_null($orderBy)) {
        $query .=" ORDER BY " . join(",", $orderBy);
    }

//	echo $query;
    return performQuery($query);
}
function updateEntry($sfCode) {
    $dt = date('Y-m-d');
    $sql = "select SUM(cast(Amount as int)) amt from Trans_Additional_Exp where CAST(Created_Date as date)='$dt' and Cal_Type=0 and Sf_Code='$sfCode'";
    $positiveVal = performQuery($sql);
    $sql = "select SUM(cast(Amount as int)) amt from Trans_Additional_Exp where CAST(Created_Date as date)='$dt' and Cal_Type=1 and Sf_Code='$sfCode'";
    $negativeVal = performQuery($sql);
    $updateAdditionalAmt = $positiveVal[0]['amt'] - $negativeVal[0]['amt'];
    $sql = "select Expense_Allowance,Expense_Distance,Expense_Fare,Expense_Total from  Trans_FM_Expense_Detail where CAST(Created_Date as date)='$dt' and Sf_Code='$sfCode'";
    $expenseDetail = performQuery($sql);
    $query = "delete from Trans_Additional_Exp where CAST(Created_Date as date)='$dt' and Sf_Code='$sfCode'";
    performQuery($query);
    $query = "delete from Trans_FM_Expense_Detail where CAST(Created_Date as date)='$dt' and Sf_Code='$sfCode'";
    performQuery($query);
    $query = "delete from Trans_FM_Expense_Head where CAST(snd_dt as date)='$dt' and Sf_Code='$sfCode'";
    performQuery($query);
    $sql = "select Total_Allowance,Total_Distance,Total_Fare,Total_Expense,Total_Additional_Amt,Grand_Total from Trans_Expense_Amount_Detail where Month=MONTH('$dt') and Year=YEAR('$dt') and Sf_Code='$sfCode'";
    $amountDetail = performQuery($sql);
    $Total_Allowance = $amountDetail[0]['Total_Allowance'] - $expenseDetail[0]['Expense_Allowance'];
    $Total_Distance = $amountDetail[0]['Total_Distance'] - $expenseDetail[0]['Expense_Distance'];
    $Total_Fare = $amountDetail[0]['Total_Fare'] - $expenseDetail[0]['Expense_Fare'];
    $Total_Expense = $amountDetail[0]['Total_Expense'] - $expenseDetail[0]['Expense_Total'];
    $Total_Additional_Amt = $amountDetail[0]['Total_Additional_Amt'] - $updateAdditionalAmt;
    $Grand_Total = $Total_Expense - $Total_Additional_Amt;
    $sql = "update Trans_Expense_Amount_Detail set Total_Allowance=$Total_Allowance,Total_Distance=$Total_Distance,Total_Fare=$Total_Fare,Total_Expense=$Total_Expense,Total_Additional_Amt=$Total_Additional_Amt,Grand_Total=$Grand_Total where Month=MONTH('$dt') and Year=YEAR('$dt') and Sf_Code='$sfCode'";
    performQuery($sql);
}
function deleteEntry($arc, $amc) {
    if (!is_null($amc)) {
        $sql = "DELETE FROM DCRDetail_Lst_Temp where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);
        $sql = "DELETE FROM DCRDetail_Lst_Trans where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);
 $sql = "DELETE FROM DCRDetail_Lst_Activity_Details where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);
        $sql = "DELETE FROM DCRDetail_CSH_Temp where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);
        $sql = "DELETE FROM DCRDetail_CSH_Trans where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);

        $sql = "DELETE FROM DCRDetail_Unlst_Temp where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);
        $sql = "DELETE FROM DCRDetail_Unlst_Trans where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);

        $sql = "delete from Trans_LdrNxtVst_Det where trans_slno='" . $amc . "'";
        performQuery($sql);
        /* $sql = "DELETE FROM DCREvent_Captures where Trans_Detail_Slno='".$amc."'";performQuery($sql); */
 $sql = "DELETE FROM DCRDetail_cip_Temp where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);
        $sql = "DELETE FROM DCRDetail_cip_Trans where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);
	$sql ="DELETE FROM TP_CustAttendance_App where DCRDet_ID ='" . $amc . "'";
 	performQuery($sql);
    }
}
function deleteEntry_update($arc, $amc) {
    if (!is_null($amc)) {
        $sql = "DELETE FROM DCRDetail_Lst_Temp where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);
        $sql = "DELETE FROM DCRDetail_Lst_Trans where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);
 $sql = "DELETE FROM DCRDetail_Lst_Activity_Details where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);
        $sql = "DELETE FROM DCRDetail_CSH_Temp where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);
        $sql = "DELETE FROM DCRDetail_CSH_Trans where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);

        $sql = "DELETE FROM DCRDetail_Unlst_Temp where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);
        $sql = "DELETE FROM DCRDetail_Unlst_Trans where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);

        $sql = "delete from Trans_LdrNxtVst_Det where trans_slno='" . $amc . "'";
        performQuery($sql);
        /* $sql = "DELETE FROM DCREvent_Captures where Trans_Detail_Slno='".$amc."'";performQuery($sql); */
 $sql = "DELETE FROM DCRDetail_cip_Temp where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);
        $sql = "DELETE FROM DCRDetail_cip_Trans where Trans_Detail_Slno='" . $amc . "'";
        performQuery($sql);

    }
}

function delAREntry($SF, $WT, $Dt) {

    $sqlH = "SELECT Trans_SlNo FROM vwActivity_Report where SF_Code='" . $SF . "' and lower(Work_Type) <> lower(" . $WT . ") and cast(activity_date as datetime)=cast('$Dt' as datetime)";
    $sql = "DELETE FROM DCRDetail_Lst_Temp where Trans_SlNo in (" . $sqlH . ")";
    performQuery($sql);
    $sql = "DELETE FROM DCRDetail_Lst_Trans where Trans_SlNo in (" . $sqlH . ")";
    performQuery($sql);
    $sql = "DELETE FROM DCRDetail_Lst_Activity_Details where Trans_SlNo in (" . $sqlH . ")";
    performQuery($sql);
    $sql = "DELETE FROM DCRDetail_CSH_Temp where Trans_SlNo in (" . $sqlH . ")";
    performQuery($sql);
    $sql = "DELETE FROM DCRDetail_CSH_Trans where Trans_SlNo in (" . $sqlH . ")";
    performQuery($sql);

    $sql = "DELETE FROM DCRDetail_Unlst_Temp where Trans_SlNo in (" . $sqlH . ")";
    performQuery($sql);
    $sql = "DELETE FROM DCRDetail_Unlst_Trans where Trans_SlNo in (" . $sqlH . ")";
    performQuery($sql);

    $sql = "DELETE FROM DCREvent_Captures where Trans_SlNo in (" . $sqlH . ")";
    performQuery($sql);

    $sql = "DELETE FROM DCRMain_Temp where SF_Code='" . $SF . "' and lower(Work_Type) <> lower(" . $WT . ") and cast(activity_date as datetime)=cast('$Dt' as datetime)";
    performQuery($sql);

    $sql = "DELETE FROM DCRMain_Trans where SF_Code='" . $SF . "' and lower(Work_Type) <> lower(" . $WT . ") and cast(activity_date as datetime)=cast('$Dt' as datetime)";
    performQuery($sql);
}
function delAREntry1($SF, $Dt) {

    $sqlH = "SELECT Trans_SlNo FROM vwActivity_Report where SF_Code='" . $SF . "' and cast(activity_date as datetime)=cast('$Dt' as datetime)";
    $sql = "DELETE FROM DCRDetail_Lst_Temp where Trans_SlNo in (" . $sqlH . ")";
    performQuery($sql);
    $sql = "DELETE FROM DCRDetail_Lst_Trans where Trans_SlNo in (" . $sqlH . ")";
    performQuery($sql);

    $sql = "DELETE FROM DCRDetail_CSH_Temp where Trans_SlNo in (" . $sqlH . ")";
    performQuery($sql);
    $sql = "DELETE FROM DCRDetail_CSH_Trans where Trans_SlNo in (" . $sqlH . ")";
    performQuery($sql);

    $sql = "DELETE FROM DCRDetail_Unlst_Temp where Trans_SlNo in (" . $sqlH . ")";
    performQuery($sql);
    $sql = "DELETE FROM DCRDetail_Unlst_Trans where Trans_SlNo in (" . $sqlH . ")";
    performQuery($sql);

    $sql = "DELETE FROM DCREvent_Captures where Trans_SlNo in (" . $sqlH . ")";
    performQuery($sql);

    $sql = "DELETE FROM DCRMain_Temp where SF_Code='" . $SF . "' and  cast(activity_date as datetime)=cast('$Dt' as datetime)";
    performQuery($sql);
    $sql = "DELETE FROM DCRMain_Trans where SF_Code='" . $SF . "' and  cast(activity_date as datetime)=cast('$Dt' as datetime)";
    performQuery($sql);
}
function SvRCPAEntry($ARCd,$ARDCd,$mData,$RCPADt){
    global $data;
    $sfCode=$_GET['sfCode'];
    $sfName='';
    $CustCode=$mData['doctor_code'];
    $CustName='';

    $div = $_GET['divisionCode'];
    $divs = explode(",", $div . ",");
    $Owndiv = (string) $divs[0];

	$RCPADatas=$mData['RCPAEntry'];
    $query="select isnull(Max(EID),0)+1 EID from Trans_RCPA_Head";
    $arr = performQuery($query);
    $EID = $arr[0]["EID"]; 
	for ($Ri = 0; $Ri < count($RCPADatas); $Ri++) 
    {
		$RCPAData=$RCPADatas[$Ri];
		if($CustCode==""|| $CustCode==null){
		 $CustCode=$RCPAData["doc_id"];
		}
			  
		//$Chms=$RCPAData["Chemists"];
		$ChmIds=$RCPAData["chemist_id"];
		$ChmNms=$RCPAData["chemist_name"];
			       $VstTime="";
                  $JWWrk="";
                  $lat="";
                  $lng="";
                  $DataSF="";
          if($ARDCd!="")
          {
              $query="select Trans_Detail_Slno,convert(varchar,time,20) tmv,Worked_with_Code,lati,long,DataSF,Division_code from vwActivity_MSL_Details where Trans_Detail_Slno='".$ARDCd."'";
              $arr = performQuery($query);
             
              if(count($arr[0])>0){
                  $VstTime=$arr[0]["tmv"];
                  $JWWrk=$arr[0]["Worked_with_Code"];
                  $lat=$arr[0]["lati"];
                  $lng=$arr[0]["long"];
                  $DataSF=$arr[0]["DataSF"];
              }
          }
       
          $query="exec svDCRCSHDet_App '".$ARCd."',0,'".$sfCode."','2','".$ChmIds."','".$ChmNms."','".$VstTime."',0,'".$JWWrk."','','','','','','','".$Owndiv."',0,'".$VstTime."','".$lat."','".$lng."','".$DataSF."','NA','App'";
	    		         $params = array(array($ARDCd, SQLSRV_PARAM_INOUT, SQLSRV_PHPTYPE_STRING(SQLSRV_ENC_CHAR), SQLSRV_SQLTYPE_VARCHAR(50)));
      	          performQuery($query);
        $sXML="<ROOT>";
        $Comps=$RCPAData["compats"];
        for ($Rj = 0; $Rj < count($Comps); $Rj++) 
        {   
          $Comp=$Comps[$Rj];
          $sXML=$sXML."<Comp CCode=\"".$Comp["comptid"]."\" CName=\"".$Comp["comptname"]."\" CPCode=\"".$Comp["comptpbid"]."\" CPName=\"".$Comp["comptname"]."\" CPQty=\"".$Comp["comptbqty"]."\" CPRate=\"".$Comp["comptbprice"]."\" CPValue=\"".$Comp["comptbamount"]."\" />";
        }
        $sXML=$sXML."</ROOT>";
			  $query="exec iOS_svRCPAEntry '".$sfCode."','".$sfName."','".$RCPADt."',".$CustCode.",'".$CustName."','".$ChmIds."','".$ChmNms."','".$RCPAData["obid"]."','".$RCPAData["obname"]."','".$RCPAData["obqty"]."','".$RCPAData["obprice"]."','".$RCPAData["tamount"]."','".$ARCd."','".$ARDCd."','".$EID."','".$sXML."'";

			  performQueryWP($query,[]);
	  }
    //$result["success"]=true;
    return $result;
}
function addEntry() {
    $sfCode = $_GET['sfCode'];
    $div = $_GET['divisionCode'];
	$MSL = $_GET['Msl_No']; 
    $divs = explode(",", $div . ",");
    $Owndiv = (string) $divs[0];
    $data = json_decode($_POST['data'], true);
    $today = date('Y-m-d 00:00:00');
    $temp = array_keys($data[0]);
    $vals = $data[0][$temp[0]];

    $sql = "SELECT Employee_Id,case sf_type when 1 then 'MR' else 'MGR' End SF_Type FROM Mas_Salesforce_One where SF_code='" . $sfCode . "'";
    $as = performQuery($sql);
    $IdNo = (string) $as[0]['Employee_Id'];
    $SFTyp = (string) $as[0]['SF_Type'];
    switch ($temp[0]) {
      case "tbMyDayPlan":
				if($vals["wtype"]!="")
				{
							$sql ="select * from vwMas_WorkType_all where Division_Code='" . $Owndiv . "' and type_code=" . $vals["wtype"] . " and typ = '" . $SFTyp . "' ";
				$wr = performQuery($sql);
				$wrNm = (string) $wr[0]['Wtype']; 
				 }
				else 
				$wrNm ='';
			if ( $Owndiv == '18' || $Owndiv == '4' || $Owndiv == '7' || $Owndiv == '9' || $Owndiv == '13' || $Owndiv == '14' || $Owndiv == '15' || $Owndiv == '27'|| $Owndiv == '63' ){
				$result['success'] = false;
	        $result['msg'] = "Install the APP in Play Store. Search keyword is - SAN SFE1  ";
	        return outputJSON($result);
	die;
}
			
		if($vals["location"]==null)
		$location="";
		else
		$location=$vals["location"];

		if($vals["dcr_activity_date"]!=null&&$vals["dcr_activity_date"]!=''){
			$today=str_replace("'", "", $vals["dcr_activity_date"]);
		} 
           $sql = "insert into tbMyDayPlan select '" . $sfCode . "'," . $vals["sf_member_code"] . ",'$today'," . $vals["cluster"] . "," . $vals["remarks"] . ",'" . $Owndiv . "'," . $vals["wtype"] . "," . $vals["FWFlg"] . "," . $vals["ClstrName"].",'".$wrNm."','$location','0','','',''"; 
//echo $sql;

            performQuery($sql);
			$today = date('Y-m-d 00:00:00',strtotime($today));
		  $query = "select dcr_edit_rej from access_master where division_code='" . $Owndiv . "'";
                $rw = performQuery($query);
$dcr_edit_rej=$rw[0]['dcr_edit_rej'];
if($dcr_edit_rej==0){
 $sql = "SELECT * FROM dcrmain_temp where SF_Code='" . $sfCode . "'  and  cast(activity_date as datetime)=cast('$today' as datetime) and (confirmed=2 or confirmed=3)";
 $editrej = performQuery($sql);
 if (count($editrej) > 0) {
   delAREntry1($sfCode, $today);
}
}
            if (str_replace("'", "", $vals["FWFlg"]) != "F") {

                $sql = "SELECT * FROM vwActivity_Report where SF_Code='" . $sfCode . "'  and cast(activity_date as datetime)=cast('$today' as datetime)";
                $result1 = performQuery($sql);
                if (count($result1) > 0) {
                    if ($result1[0]['FWFlg'] == 'L' && $result1[0]['Confirmed'] != 2 && $result1[0]['Confirmed'] != 3) {
$result = array();
                    $result['success'] = false;
                        $result['msg'] = 'Leave Post Already Updated';
                        outputJSON($result);
                        die;
                    } else {
						if($result1[0]['FWFlg'] != 'F'){
							delAREntry($sfCode, $vals["wtype"], $today);

							$ARCd = "0";
							$sql = "{call  svDCRMain_App(?,?," . $vals["wtype"] . ",'" . str_replace("'", "", $vals["cluster"]) . "',?,'" . str_replace("'", "", $vals["remarks"]) . "',?)}";
							$params = array(array($sfCode, SQLSRV_PARAM_IN),
								array($today, SQLSRV_PARAM_IN),
								array($Owndiv, SQLSRV_PARAM_IN),
								array(&$ARCd, SQLSRV_PARAM_INOUT, SQLSRV_PHPTYPE_STRING(SQLSRV_ENC_CHAR), SQLSRV_SQLTYPE_VARCHAR(50)));
							performQueryWP($sql, $params);
						}
                    }
                } else {
                    delAREntry($sfCode, $vals["wtype"], $today);

                    $ARCd = "0";
                    $sql = "{call  svDCRMain_App(?,?," . $vals["wtype"] . ",'" . str_replace("'", "", $vals["cluster"]) . "',?,'" . str_replace("'", "", $vals["remarks"]) . "',?)}";
                    $params = array(array($sfCode, SQLSRV_PARAM_IN),
                        array($today, SQLSRV_PARAM_IN),
                        array($Owndiv, SQLSRV_PARAM_IN),
                        array(&$ARCd, SQLSRV_PARAM_INOUT, SQLSRV_PHPTYPE_STRING(SQLSRV_ENC_CHAR), SQLSRV_SQLTYPE_VARCHAR(50)));
                    performQueryWP($sql, $params);
                }
            }
            break;
     case "office_work":
	$check = $_GET['check']; 
		if($vals["location"]==null)
		$location="";
		else
		$location=$vals["location"];


		if($vals["dcr_activity_date"]!=null&&$vals["dcr_activity_date"]!=''){
			$today=str_replace("'", "", $vals["dcr_activity_date"]);
		} 
$dat=date('Y-m-d');
if($check!=null){

 $query = "select top 1 id from TbOfficeWork where Sf_Code='$sfCode' and cast(checkin_time as date)=cast(GETDATE() as date) order by id desc";
  		$chk = performQuery($query);
$pk = (int) $chk[0]['id'];
 $sql = "update TbOfficeWork set checkout_time=GETDATE(),remarks=" . $vals["remarks"] . " where id=$pk";
           performQuery($sql);
}
else{
     $sql = "SELECT * FROM vwActivity_Report where SF_Code='" . $sfCode . "'  and cast(activity_date as datetime)=cast('$today' as datetime)";
                $result1 = performQuery($sql);
                if (count($result1) == 0) {
	$ARCD='';
			$ARDCd=0;
			$sql = "{call  svDCRMain_App(?,?,'-1','',?,'',?)}";
            $params = array(array($sfCode, SQLSRV_PARAM_IN),
                array($dat, SQLSRV_PARAM_IN),
                array($Owndiv, SQLSRV_PARAM_IN),
				array(&$ARCd, SQLSRV_PARAM_INOUT, SQLSRV_PHPTYPE_STRING(SQLSRV_ENC_CHAR), SQLSRV_SQLTYPE_VARCHAR(50)));
            performQueryWP($sql, $params);
}
 $sql = "SELECT isNull(max(id),0)+1 as RwID FROM TbOfficeWork";
            $tRw = performQuery($sql);
            $pk = (int) $tRw[0]['RwID'];
           $sql = "insert into TbOfficeWork select '" . $sfCode . "','$today'," . $vals["remarks"] . ",'" . $Owndiv . "'," . $vals["wtype"] . "," . $vals["FWFlg"] . "," . $vals["wtypename"] . ",'$location','$today',null,$pk"; 

            performQuery($sql);
	}
            
            break;
case "office_work_off":
	$check = $_GET['check']; 
		if($vals["location"]==null)
		$location="";
		else
		$location=$vals["location"];
$in=$vals["in"];
$out=$vals["out"];

		if($vals["dcr_activity_date"]!=null&&$vals["dcr_activity_date"]!=''){
			$today=str_replace("'", "", $vals["dcr_activity_date"]);
		} 
$dat=date('Y-m-d');

if($in=="yes"){
     $sql = "SELECT * FROM vwActivity_Report where SF_Code='" . $sfCode . "'  and cast(activity_date as datetime)=cast('$today' as datetime)";
                $result1 = performQuery($sql);
                if (count($result1) == 0) {
	$ARCD='';
			$ARDCd=0;
			$sql = "{call  svDCRMain_App(?,?,'-1','',?,'',?)}";
            $params = array(array($sfCode, SQLSRV_PARAM_IN),
                array($dat, SQLSRV_PARAM_IN),
                array($Owndiv, SQLSRV_PARAM_IN),
				array(&$ARCd, SQLSRV_PARAM_INOUT, SQLSRV_PHPTYPE_STRING(SQLSRV_ENC_CHAR), SQLSRV_SQLTYPE_VARCHAR(50)));
            performQueryWP($sql, $params);
}

 $sql = "SELECT isNull(max(id),0)+1 as RwID FROM TbOfficeWork";
            $tRw = performQuery($sql);
            $pk = (int) $tRw[0]['RwID'];
           $sql = "insert into TbOfficeWork select '" . $sfCode . "','$today'," . $vals["remarks"] . ",'" . $Owndiv . "'," . $vals["wtype"] . "," . $vals["FWFlg"] . "," . $vals["wtypename"] . ",'$location','$today',null,$pk"; 

            performQuery($sql);
	}
if($out=="yes"){

 $query = "select top 1 id from TbOfficeWork where Sf_Code='$sfCode' and cast(checkin_time as date)=cast(GETDATE() as date) order by id desc";
  		$chk = performQuery($query);
$pk = (int) $chk[0]['id'];
 $sql = "update TbOfficeWork set checkout_time=GETDATE(),remarks=" . $vals["remarks"] . " where id=$pk";
           performQuery($sql);
}
            
            break;
        case "chemists_master":
            $sql = "SELECT isNull(max(Chemists_Code),0)+1 as RwID FROM Mas_Chemists";
            $tRw = performQuery($sql);
            $pk = (int) $tRw[0]['RwID'];

            $sql = "insert into Mas_Chemists(Chemists_Code,Chemists_Name,Chemists_Address1,Territory_Code,Chemists_Phone,Chemists_Contact,Division_Code,Cat_Code,Chemists_Active_Flag,Sf_Code,Created_Date,Created_By) select '" . $pk . "'," . $vals["chemists_name"] . "," . $vals["Chemists_Address1"] . "," . $vals["town_code"] . "," . $vals["Chemists_Phone"] . ",'','" . $Owndiv . "','',0,'" . $sfCode . "','" . date('Y-m-d H:i:s') . "','Apps'";
            performQuery($sql);
            break;
        case "unlisted_doctor_master":
            $sql = "SELECT isNull(max(UnListedDrCode),0)+1 as RwID FROM Mas_UnListedDr";
            $tRw = performQuery($sql);
            $pk = (int) $tRw[0]['RwID'];
			 if($vals["subordinate"]!=null&&$vals["subordinate"]!=''){
			$sfCode=$vals["subordinate"];
			}
            $sql = "insert into Mas_UnListedDr(UnListedDrCode,UnListedDr_Name,UnListedDr_Address1,Doc_Special_Code,Doc_Cat_Code,Territory_Code,UnListedDr_Active_Flag,UnListedDr_Sl_No,Division_Code,SLVNo,Doc_QuaCode,Doc_ClsCode,Sf_Code,UnListedDr_Created_Date,Created_By,UnListedDr_Phone) select '" . $pk . "'," . $vals["unlisted_doctor_name"] . "," . $vals["unlisted_address"] . "," . $vals["unlisted_specialty_code"] . "," . $vals["unlisted_cat_code"] . "," . $vals["town_code"] . ",0,'" . $pk . "','" . $Owndiv . "','" . $pk . "'," . $vals["unlisted_qulifi"] . "," . $vals["unlisted_class"] . ",'" . $sfCode . "','" . date('Y-m-d H:i:s') . "','Apps'," . $vals["unlisted_phone"] . "";  
			performQuery($sql);
            break;
		case "Quiz_Results":
			$quizresults=$vals[0];
			$first=$vals[1][0];
			$surveyId=$first['survey_id'];
			$firstStartTime=$first['start'];
			$firstEndTime=$first['end'];				 
			
			if($first['NoOfAttempts']=="2"){
				$second=$vals[2][0];
				$secStartTime=$second['start'];
				$secEndTime=$second['end'];
			}else{
				$secStartTime="";
				$secEndTime="";
			}

			for($i=0;$i<count($quizresults);$i++){
				$quesid=$quizresults[$i]['Question_Id'];
				$inputid=$quizresults[$i]['input_id'];
				$secinputid=$quizresults[$i]['Sec_input_id'];
				$sql1="select isnull(max(max_sl_no),0)+1 id from Quiz_MaxSlNo where sf_code='$sfCode'";
				$tr=performQuery($sql1);
				$id=$tr[0]['id'];
				$code=$sfCode.'-'.$id;
				$sql1="select sf_name sfName from mas_salesforce where sf_code='$sfCode'";
				$tr=performQuery($sql1);
				$sfName=$tr[0]['sfName'];

			if($id=="1"){
				$sql1="insert into Quiz_MaxSlNo select '$sfCode',$Owndiv,$id";
				performQuery($sql1);
			}
			else{
				$sql1="update Quiz_MaxSlNo set max_sl_no=$id where sf_code='$sfCode'";
				performQuery($sql1);
			}

				$sql1="delete from quiz_result where Sf_Code='$sfCode' and Quiz_Id='$quesid' and Division_Code='$Owndiv' and Survey_Id='$surveyId'";
				performQuery($sql1);
				$sql1="insert into quiz_result(Result_Id,Sf_Code,Sf_Name,Division_Code,Quiz_Id,Input_Id,Status,Survey_Id,Created_Date,Second_Input_Id,First_Start_time,First_End_time,Second_Start_time,Second_End_time) select'$code','$sfCode','$sfName','$Owndiv','$quesid','$inputid',0,'$surveyId',getdate(),'$secinputid','$firstStartTime','$firstEndTime','$secStartTime','$secEndTime'";
				performQuery($sql1);
				//echo $sql1;
				$sql1="insert into trackquiz_result(Result_Id,Sf_Code,Sf_Name,Division_Code,Quiz_Id,Input_Id,Status,Survey_Id,Created_Date,Second_Input_Id,First_Start_time,First_End_time,Second_Start_time,Second_End_time) select
				'$code','$sfCode','$sfName','$Owndiv','$quesid','$inputid',0,'$surveyId',getdate(),'$secinputid','$firstStartTime','$firstEndTime','$secStartTime','$secEndTime'";
				performQuery($sql1);

			}
				$sql="update Processing_UserList set Process_Status='F' where SurveyId='$surveyId' and sf_code='$sfCode'";           	   
				performQuery($sql);
				$result['success'] = true;
				return outputJSON($result);
			break;
    case "doctor_master":
            $sql = "SELECT isNull(max(ListedDrCode),0)+1 as RwID FROM Mas_ListedDr";
            $tRw = performQuery($sql);
            $pk = (int) $tRw[0]['RwID'];
 if($vals["subordinate"]!=null&&$vals["subordinate"]!=''){
$sfCode=$vals["subordinate"];
}
            $sql = "insert into Mas_ListedDr(ListedDrCode,ListedDr_Name,ListedDr_Address1,Doc_Special_Code,Doc_Cat_Code,Territory_Code,ListedDr_Active_Flag,ListedDr_Sl_No,Division_Code,SLVNo,Doc_QuaCode,Doc_ClsCode,Sf_Code,ListedDr_Created_Date) select '" . $pk . "'," . $vals["doctor_name"] . ",''," . $vals["listed_specialty_code"] . "," . $vals["listed_cat_code"] . "," . $vals["town_code"] . ",0,'" . $pk . "','" . $Owndiv . "','" . $pk . "'," . $vals["listed_qulifi"] . "," . $vals["listed_class"] . ",'" . $sfCode . "','" . date('Y-m-d H:i:s') . "'";
       
 performQuery($sql);
$results=[];
	$results ["id"] = $pk;
			$results ["success"] = true;
			outputJSON($results);die;
            break;
case "TP_Attendance":
$dateTime=date('Y-m-d H:i');
$date=date('Y-m-d');
$lat=$vals['lat'];
$long=$vals['long'];
$update=$_GET['update'];
if($update==0){
$sql ="exec Attendance_entry '$sfCode','$Owndiv','$dateTime',$lat,$long";
//echo $sql;
$result=performQuery($sql); 
}
else{
$sql="select id from TP_Attendance_App where Sf_Code='$sfCode' and DATEADD(dd, 0, DATEDIFF(dd,0,Start_Time))='$date' order by id desc";
$tr=performQuery($sql);
$id=$tr[0]['id'];

$sql="update TP_Attendance_App set End_Lat=$lat,End_Long=$long,End_Time='$dateTime' where id=$id";
performQuery($sql);

$sql1="select ID from Attendance_history where Sf_Code='$sfCode' and DATEADD(dd, 0, DATEDIFF(dd,0,Start_Time))='$date' order by id desc";
$tr1=performQuery($sql1);
$id1=$tr1[0]['ID'];
$sql1="update Attendance_history set End_Lat=$lat,End_Long=$long,End_Time='$dateTime' where ID=$id1";
performQuery($sql1);
$result=[];
$result["msg"]="1";
}
$result=[];
$result["msg"]="1"; 
outputJSON($result);
die;
break;
case "CustTP_Attendance":
$dateTime=date('Y-m-d H:i');
$date=date('Y-m-d');
$lat=$vals['lat'];
$long=$vals['long'];
$id=$vals['id'];
$name=$vals['name'];
$remarks=$vals['remarks'];
$update=$_GET['update'];
if($update==0){
$sql = "SELECT * FROM vwActivity_Report where SF_Code='" . $sfCode . "'  and cast(activity_date as datetime)=cast('$today' as datetime)";
                $result1 = performQuery($sql);
                if (count($result1) == 0) {
	$ARCD='';
			$ARDCd=0;
			$sql = "{call  svDCRMain_App(?,?,'-1','',?,'',?)}";
            $params = array(array($sfCode, SQLSRV_PARAM_IN),
                array($today, SQLSRV_PARAM_IN),
                array($Owndiv, SQLSRV_PARAM_IN),
				array(&$ARCd, SQLSRV_PARAM_INOUT, SQLSRV_PHPTYPE_STRING(SQLSRV_ENC_CHAR), SQLSRV_SQLTYPE_VARCHAR(50)));
            performQueryWP($sql, $params);
}
$sql ="exec CustAttendance_entry '$sfCode','$Owndiv','$dateTime',$lat,$long,$id,$remarks,$name,''";

$result=performQuery($sql); 
}
else{
$sql="select id from TP_CustAttendance_App where Sf_Code='$sfCode' and DATEADD(dd, 0, DATEDIFF(dd,0,Start_Time))='$date' order by id desc";
$tr=performQuery($sql);
$id=$tr[0]['id'];

$sql="update TP_CustAttendance_App set End_Lat=$lat,End_Long=$long,End_Time='$dateTime',checkout_remarks=$remarks where id=$id";

performQuery($sql);

$result=[];
$result["msg"]="1";
}
$result=[];
$result["success"]=true;
outputJSON($result);
die;
break;
case "CustTP_Attendance_Off":
$dateTime=date('Y-m-d H:i');
$date=date('Y-m-d');
$lat=$vals['lat'];
$long=$vals['long'];
$id=$vals['id'];
$name=$vals['name'];
$remarks=$vals['remarks'];
if($remarks=="''")
$remarks=$vals['checkinremarks'];

$in=$vals['in'];
$out=$vals['out'];

$indate=$vals['dcr_activity_date'];
$outdate=$vals['dcr_activity_date_out'];
if($in=="yes"){
$sql = "SELECT * FROM vwActivity_Report where SF_Code='" . $sfCode . "'  and cast(activity_date as datetime)=cast('$today' as datetime)";
                $result1 = performQuery($sql);
                if (count($result1) == 0) {
	$ARCD='';
			$ARDCd=0;
			$sql = "{call  svDCRMain_App(?,?,'-1','',?,'',?)}";
            $params = array(array($sfCode, SQLSRV_PARAM_IN),
                array($today, SQLSRV_PARAM_IN),
                array($Owndiv, SQLSRV_PARAM_IN),
				array(&$ARCd, SQLSRV_PARAM_INOUT, SQLSRV_PHPTYPE_STRING(SQLSRV_ENC_CHAR), SQLSRV_SQLTYPE_VARCHAR(50)));
            performQueryWP($sql, $params);
}
$sql ="exec CustAttendance_entry '$sfCode','$Owndiv',$indate,$lat,$long,$id,$remarks,$name,''";

$result=performQuery($sql); 

}
if($out=="yes"){
$sql="select id from TP_CustAttendance_App where Sf_Code='$sfCode' and DATEADD(dd, 0, DATEDIFF(dd,0,Start_Time))='$date' order by id desc";
$tr=performQuery($sql);
$id=$tr[0]['id'];

$sql="update TP_CustAttendance_App set End_Lat=$lat,End_Long=$long,End_Time=$outdate,checkout_remarks=$remarks where id=$id";
//echo $sql;
performQuery($sql);

$result=[];
$result["msg"]="1";
}
$result=[];
$result["success"]=true;
outputJSON($result);
die;
break;
case "user_update":
	$data = json_decode($_POST['data'], true);
			$pass = $data[0]['user_update']['passwd'];
			$sfCode = $_GET['sfCode'];
			$divCode = $_GET['divisionCode'];
		 $query = "update mas_salesforce set Sf_Password=".$pass." where Sf_code='" . $sfCode . "' and Division_Code='" . $divCode . "' ";
 		performQuery($query);
			$results ["name"] = str_replace("'", "",$pass);
			$results ["success"] = true;
			outputJSON($results);
			die;
			break;
case "ambulance":
$data = json_decode($_POST['data'], true);
$amb_name = $data[0]['ambulance']['amb_name'];
$amb_driv_name = $data[0]['ambulance']['amb_driv_name'];
$amb_location = $data[0]['ambulance']['amb_location'];
$contact_num = $data[0]['ambulance']['contact_num'];
			$sfCode = $_GET['sfCode'];
		
 $sql = "SELECT isNull(max(Ambulance_Code),0)+1 as RwID FROM InHouse_Ambulance_Master";
            $tRw = performQuery($sql);
            $pk = (int) $tRw[0]['RwID'];
$sql="insert into InHouse_Ambulance_Master(Ambulance_Code,Ambulance_Name,ambulance_driver_name,Ambulance_Contact_No,Ambulance_Location,Active_Flag,sf_code,created_date,Division_Code) select '$pk',$amb_name,$amb_driv_name,$contact_num,$amb_location,0,'$sfCode',getdate(),'$Owndiv'";

performQuery($sql);
		$results ["success"] = true;
			outputJSON($results);die;
break;
case "othersInsttitue":
$data = json_decode($_POST['data'], true);
		$ins_name = $data[0]['othersInsttitue']['ins_name'];
$ins_person_name = $data[0]['othersInsttitue']['ins_person_name'];
$ins_location = $data[0]['othersInsttitue']['ins_location'];
$ins_contact_num = $data[0]['othersInsttitue']['ins_contact_num'];
$ins_designation = $data[0]['othersInsttitue']['ins_designation'];
			$sfCode = $_GET['sfCode'];
		
 $sql = "SELECT isNull(max(Others_Code),0)+1 as RwID FROM InHouse_OthersInstitution_Master";
            $tRw = performQuery($sql);
            $pk = (int) $tRw[0]['RwID'];
$sql="insert into InHouse_OthersInstitution_Master(Others_Code,Institute_Name,Location_Name,Institute_ContactPerson_Name,Institute_ContactPerson_Number,Sf_Code,Active_Flag,Created_Date,Division_Code,ins_designation) select '$pk',$ins_name,$ins_location,$ins_person_name,$ins_contact_num,'$sfCode',0,GETDATE(),'$Owndiv',$ins_designation";
performQuery($sql);
		$results ["success"] = true;
			outputJSON($results);die;
break;
case "Trans_Patient_Reg_Temp":
$sql = "select sf_name,SF_Mobile from mas_salesforce where sf_code='$sfCode'";
 $det = performQuery($sql);
$sql = "select id from Referral_Status where division_code='$Owndiv' and active_flag=0 and status=0";
$results = performQuery($sql);
$sfName=$det[0]['sf_name'];
$sfMobile=$det[0]['SF_Mobile'];
$sub= "Referral mail from ".$sfName."(".$sfMobile.")";
if($data[0]['Trans_Patient_Reg_Temp']['sl_no']==0){

$sql = "SELECT isNull(max(sl_no),0)+1 as RwID FROM Trans_Patient_Reg_Temp";
            $tRw = performQuery($sql);
            $pk = (int) $tRw[0]['RwID'];
$data[0]['Trans_Patient_Reg_Temp']['sl_no']="'$pk'";
}
unset($data[0]['Trans_Patient_Reg_Temp']['edit']);
$Patient_Appmt_Date1=$data[0]['Trans_Patient_Reg_Temp']['Patient_Appmt_Date1'];
unset($data[0]['Trans_Patient_Reg_Temp']['Patient_Appmt_Date1']);
$data[0]['Trans_Patient_Reg_Temp']['Division_Code']="'$Owndiv'";
if($data[0]['Trans_Patient_Reg_Temp']['sl_no']==0){
$data[0]['Trans_Patient_Reg_Temp']['SF_Code']="'$sfCode'";
$data[0]['Trans_Patient_Reg_Temp']['Mode_Patient']="7";
}
$data[0]['Trans_Patient_Reg_Temp']['Entry_Mode']="'apps'";
$data[0]['Trans_Patient_Reg_Temp']['Active_Flag']="0";
 foreach ($data[0]['Trans_Patient_Reg_Temp'] as $col => $val) {
            $cols[] = $col;
            $values[] = $val;
$cols_updat[] = $col . " = " . $val;
        }
$cols=join(", ", $cols);
 $values=join(", ", $values);
if($data[0]['Trans_Patient_Reg_Temp']['sl_no']==0){
$sql="insert into Trans_Patient_Reg_Temp($cols,created_date) select $values,getdate()";

performQuery($sql);
}
else{
$pk=$data[0]['Trans_Patient_Reg_Temp']['sl_no'];

        $sql = "UPDATE Trans_Patient_Reg_Temp set "
                . join(", ", $cols_updat)
                . " where sl_no =$pk";

    performQuery($sql);
}
/* SendMail("parvathisde@gmail.com","parvathisde@gmail.com","test subject","empty");
  $resp["success"] = true;
            echo json_encode($resp);
            die;*/
$message="Dear Sir/Madam,<br>";
$test=str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Name_Of_Patient']);
if($data[0]['Trans_Patient_Reg_Temp']['Ref_Source_Id']=="'2'"){
$message=$message.' <table width="460" border="1" cellspacing="1" cellpadding="1">
  
   
    <tr>
      <td>   Patient Name  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Name_Of_Patient']).'</td>
    </tr>
 <tr>
      <td>   Patient Age  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Patient_Age']).'</td>
    </tr>
<tr>
      <td>    Patient Mob Number </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Patient_Mobile_No']).'</td>
    </tr>
<tr>
      <td> Appointment Date </td>
      <td>'.str_replace("'", "", $Patient_Appmt_Date1).'</td>
    </tr>
    <tr>
      <td>  Branch Name  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Hospital_Name']).'</td>
    </tr>
    <tr>
      <td> Prospect Type  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Hosp_Channel_Name']).'</td>
    </tr>
  <tr>
      <td>  Referral Source  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_Source_Name']).'</td>
    </tr>
<tr>
<tr>
      <td>  Ambulance Location  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Amb_Loc']).'</td>
    </tr>
<tr>
      <td>   Driver Name </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Amb_Driv_Name']).'</td>
    </tr>
<tr>
      <td>   Driver Contact no </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Amb_Driv_Contact']).'</td>
    </tr>
<tr>
      <td>   Ambulance Name </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Amb_Name']).'</td>
    </tr>
<tr>
      <td>  Referred to </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_To_Whome']).'</td>
    </tr>
<tr>
      <td>  Speciality </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_To_Whome_Speciality']).'</td>
    </tr>
<tr>
      <td>  Referred for </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Referred_for_Name']).'</td>
    </tr>
<tr>
      <td>  Details/Remarks </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_Doc_Remarks']).'</td>
    </tr>
  </table>';
}
if($data[0]['Trans_Patient_Reg_Temp']['Ref_Source_Id']=="'3'"){
$message=$message.' <table width="460" border="1" cellspacing="1" cellpadding="1">
  
    <tr>
      <td>    Patient Name  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Name_Of_Patient']).'</td>
    </tr>
 <tr>
      <td>    Patient Age  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Patient_Age']).'</td>
    </tr>
<tr>
      <td>   Patient Mob Number </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Patient_Mobile_No']).'</td>
    </tr>
<tr>
      <td> Appointment Date </td>
      <td>'.str_replace("'", "", $Patient_Appmt_Date1).'</td>
    </tr>
    <tr>
      <td>  Branch Name  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Hospital_Name']).'</td>
    </tr>
    <tr>
      <td> Prospect Type  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Hosp_Channel_Name']).'</td>
    </tr>
  <tr>
      <td> Referral Source  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_Source_Name']).'</td>
    </tr>
<tr>
      <td>   Name of the person referred patient </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Source_Others_Name']).'</td>
    </tr>
<tr>
      <td>   Contact no </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Source_Others_Contact_No']).'</td>
    </tr>
<tr>
      <td>   Location </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Source_Others_Location']).'</td>
    </tr>
<tr>

      <td>  Referred to </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_To_Whome']).'</td>
    </tr>
<tr>
      <td>  Speciality </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_To_Whome_Speciality']).'</td>
    </tr>
<tr>
      <td>  Referred for </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Referred_for_Name']).'</td>
    </tr>
<tr>
      <td>  Details/Remarks </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_Doc_Remarks']).'</td>
    </tr>
  </table>';
}
if($data[0]['Trans_Patient_Reg_Temp']['Ref_Source_Id']=="'1'"){
$message=$message.' <table width="460" border="1" cellspacing="1" cellpadding="1">
  
    <tr>
      <td>    Patient Name  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Name_Of_Patient']).'</td>
    </tr>
 <tr>
      <td>    Patient Age  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Patient_Age']).'</td>
    </tr>
<tr>
      <td>    Patient Mob Number </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Patient_Mobile_No']).'</td>
    </tr>
<tr>
      <td> Appointment Date </td>
      <td>'.str_replace("'", "", $Patient_Appmt_Date1).'</td>
    </tr>
    <tr>
      <td>  Branch Name  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Hospital_Name']).'</td>
    </tr>
    <tr>
      <td> Prospect Type  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Hosp_Channel_Name']).'</td>
    </tr>
  <tr>
      <td>  Referral Source </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_Source_Name']).'</td>
    </tr>
<tr>
      <td>  Referred by </td>
      <td>'.$data[0]['Trans_Patient_Reg_Temp']['Source_Doctor_Name'].'</td>
    </tr>
<tr>
      <td>   Doctor Speciality </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Source_Doctor_Special']).'</td>
    </tr>
<tr>
      <td>   Referral Dr Mobile Number </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Source_Doctor_Contact_No']).'</td>
    </tr>
<tr>
      <td>   Practicing Hospital/Clinics </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Source_Doctor_Hosp']).'</td>
    </tr>

      <td>  Referred to </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_To_Whome']).'</td>
    </tr>
<tr>
      <td>  Speciality </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_To_Whome_Speciality']).'</td>
    </tr>
<tr>
      <td>  Referred for </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Referred_for_Name']).'</td>
    </tr>
<tr>
      <td>  Details/Remarks </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_Doc_Remarks']).'</td>
    </tr>

  </table>';
}
if($data[0]['Trans_Patient_Reg_Temp']['Ref_Source_Id']=="'4'"){
$message=$message.' <table width="460" border="1" cellspacing="1" cellpadding="1">
  
    <tr>
      <td>    Patient Name  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Name_Of_Patient']).'</td>
    </tr>
 <tr>
      <td>    Patient Age  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Patient_Age']).'</td>
    </tr>
<tr>
      <td>    Patient Mob Number </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Patient_Mobile_No']).'</td>
    </tr>
<tr>
      <td> Appointment Date </td>
      <td>'.str_replace("'", "", $Patient_Appmt_Date1).'</td>
    </tr>
    <tr>
      <td>  Branch Name  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Hospital_Name']).'</td>
    </tr>
    <tr>
      <td> Prospect Type  </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Hosp_Channel_Name']).'</td>
    </tr>
  <tr>
      <td>  Referral Source </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_Source_Name']).'</td>
    </tr>
<tr>
      <td>  Unlisted Doctor </td>
      <td>'.$data[0]['Trans_Patient_Reg_Temp']['Source_ULDoctor_Name'].'</td>
    </tr>
<tr>
      <td>   Unlisted Doctor Speciality </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Source_ULDoctor_Special']).'</td>
    </tr>
<tr>
      <td>   Unlisted Dr Mobile Number </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Source_ULDoctor_Contact_No']).'</td>
    </tr>
<tr>
      <td>   Unlisted Doctor Category</td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Source_ULDoctor_Category']).'</td>
    </tr>

      <td>  Referred to </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_To_Whome']).'</td>
    </tr>
<tr>
      <td>  Speciality </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_To_Whome_Speciality']).'</td>
    </tr>
<tr>
      <td>  Referred for </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Referred_for_Name']).'</td>
    </tr>
<tr>
      <td>  Details/Remarks </td>
      <td>'.str_replace("'", "", $data[0]['Trans_Patient_Reg_Temp']['Ref_Doc_Remarks']).'</td>
    </tr>

  </table>';
}
if($data[0]['Trans_Patient_Reg_Temp']['sl_no']==0){
$msg=$message."Added Successfully,.";
}
else{
$msg=$message."Updated Successfully,.";
}
$inhouseId=$data[0]['Trans_Patient_Reg_Temp']['Ref_To_Whome_Id'];
$inhouseSpecId=$data[0]['Trans_Patient_Reg_Temp']['Ref_To_Whome_Speciality_Id'];

if($inhouseSpecId!=null&&$inhouseSpecId!="''"){
$sql="select distinct Splty_Cord_MailId,Sales_Cord_MailId_1,Sales_Cord_MailId_2,Sales_Cord_MailId_3,Sales_Cord_MailId_4,Sales_Cord_MailId_5 from Inhouse_Drs_Splty_WithCoord inh_doctors 
inner join InHouse_Splty_Coordinator coor on inh_doctors.splty_cord_code=coor.splty_cord_code where inh_doctors.Splty_Code=$inhouseSpecId";
 $tRw = performQuery($sql);

// for($i=0;$i<count($tRw);$i++){
// if($tRw[$i]['Splty_Cord_MailId']!="''"&&$tRw[$i]['Splty_Cord_MailId']!=null)
 // SendMail("apps@saneforce.com",$tRw[$i]['Splty_Cord_MailId'],$sub,$msg);
// if($tRw[$i]['Sales_Cord_MailId_1']!="''"&&$tRw[$i]['Sales_Cord_MailId_1']!=null)
 // SendMail("apps@saneforce.com",$tRw[$i]['Sales_Cord_MailId_1'],$sub,$msg);
// if($tRw[$i]['Sales_Cord_MailId_2']!="''"&&$tRw[$i]['Sales_Cord_MailId_2']!=null)
 // SendMail("apps@saneforce.com",$tRw[$i]['Sales_Cord_MailId_2'],$sub,$msg);
// if($tRw[$i]['Sales_Cord_MailId_3']!="''"&&$tRw[$i]['Sales_Cord_MailId_3']!=null)
 // SendMail("apps@saneforce.com",$tRw[$i]['Sales_Cord_MailId_3'],$sub,$msg);
// if($tRw[$i]['Sales_Cord_MailId_4']!="''"&&$tRw[$i]['Sales_Cord_MailId_4']!=null)
 // SendMail("apps@saneforce.com",$tRw[$i]['Sales_Cord_MailId_4'],$sub,$msg);
// if($tRw[$i]['Sales_Cord_MailId_5']!="''"&&$tRw[$i]['Sales_Cord_MailId_5']!=null)
 // SendMail("apps@saneforce.com",$tRw[$i]['Sales_Cord_MailId_5'],$sub,$msg);
// }
}
  
break;
case "mas_referal_doctor":
$sql = "SELECT isNull(max(Ref_Doc_ID),0)+1 as RwID FROM mas_referal_doctor";
            $tRw = performQuery($sql);
            $pk = (int) $tRw[0]['RwID'];
$data[0]['mas_referal_doctor']['Ref_Doc_ID']="'$pk'";
$data[0]['mas_referal_doctor']['Division_Code']="'$Owndiv'";
$data[0]['mas_referal_doctor']['Entry_By']="'$sfCode'";

$data[0]['mas_referal_doctor']['Entry_Mode']="'apps'";
 foreach ($data[0]['mas_referal_doctor'] as $col => $val) {
            $cols[] = $col;
            $values[] = $val;
        }
$cols=join(", ", $cols);
 $values=join(", ", $values);
$sql="insert into mas_referal_doctor($cols) select $values";

performQuery($sql);
break;
case "MCL_Details":

$primary_key="ListedDrCode";
$row_id=$data[0]['MCL_Details']['doctorCode'];
$data[0]['MCL_Details']['Update_Mode']="'Apps'";
//$data[0]['MCL_Details']['Visiting_Card']="'"."~/Visiting_Card/".str_replace("'", "", $data[0]['MCL_Details']['Visiting_Card'])."'";
unset($data[0]['MCL_Details']['doctorCode']);
 foreach ($data[0]['MCL_Details'] as $col => $val) {
//$val=str_replace("''","",$val);
            $cols[] = $col . " = " . $val;
//            $values[] = $val;
        }
        $sql = "UPDATE Mas_ListedDr set "
                . join(", ", $cols)
                . " where $primary_key = $row_id";

    performQuery($sql);
//$result = array();
                   // $result['success'] = false;
//$result['msg'] = "dsjdjhd";
 //outputJSON($result);
// die;
break;
case "Map_GEO_Customers":
					$addr="'".getaddress(str_replace("'","",$vals["lat"]),str_replace("'","",$vals["long"]))."'";
if($vals["imge_name"]!=null)
$imge_name=$vals["imge_name"];
else
$imge_name="''";
					$sql = "SELECT isNull(max(MapId),0)+1 as MapId FROM Map_GEO_Customers";
                    $topr = performQuery($sql);
                    $pk = (int) $topr[0]['MapId'];

             $sql = "insert into Map_GEO_Customers(MapId, Cust_Code, lat, long, addrs, StatFlag, Division_code,imge_name) select $pk,".$vals["Cust_Code"].",".$vals["lat"].",".$vals["long"].",".$addr.",".$vals["StatFlag"].",$Owndiv,$imge_name";

            performQuery($sql);      
					break;

        case "tbRCPADetails":
            $sql = "insert into tbRCPADetails select '" . $sfCode . "','" . date('Y-m-d H:i:s') . "'," . $vals["RCPADt"] . "," .
                    $vals["ChmId"] . "," . $vals["DrId"] . "," . $vals["CmptrName"] . "," . $vals["CmptrBrnd"] . "," . $vals["CmptrPriz"] . "," .
                    $vals["ourBrnd"] . "," . $vals["ourBrndNm"] . "," . $vals["Remark"] . ",'" . $div . "'," . $vals["CmptrQty"] . "," . $vals["CmptrPOB"] . "," . $vals["ChmName"] . "," . $vals["DrName"];
            performQuery($sql);
            break;
        case "tbRemdrCall":
            $sql = "SELECT isNull(max(cast(replace(RwID,'RC/" . $IdNo . "/','') as numeric)),0)+1 as RwID FROM tbRemdrCall where RwID like 'RC/" . $IdNo . "/%'";
            $tRw = performQuery($sql);
            $pk = (int) $tRw[0]['RwID'];

            $sql = "insert into tbRemdrCall select 'RC/" . $IdNo . "/" . $pk . "','" . $sfCode . "','" . date('Y-m-d H:i:s') . "'," . $vals["Doctor_ID"] . "," .
                    $vals["WWith"] . "," . $vals["WWithNm"] . "," . $vals["Prods"] . "," . $vals["ProdsNm"] . "," . $vals["Remarks"] . "," .
                    $vals["location"] . ",'" . $div . "'";
            performQuery($sql);
            break;

  case "expense":
            $res = $data[0]['expense'];
            $date = date('Y-m-d H:i:s');
            $update = $_GET['update'];
            $dcrdate = date('d-m-Y');

            $divCode = $_GET['divisionCode'];
            $divisionCode = explode(",", $divCode);
            $desig = $_GET['desig'];
            $sfCode = $_GET['sfCode'];
            $sfName = $res['sfName'];
            $expenseAllowance = $res['allowance'];
            $expenseDistance = $res['distance'];
            $expenseFare = $res['fare'];
            $total = $res['tot'];
            $additionalTot = $res['additionalTot'];
            $wcode = $res['worktype'];
            $wname = $res['worktype_name'];
            $place = $res['place'];
            $placeno = $res['placeno'];
            $sql = "SELECT isNull(max(sl_no),0)+1 as RwID FROM Trans_FM_Expense_Head";
            $tRw = performQuery($sql);
            $pk = (int) $tRw[0]['RwID'];
            if ($update == 1) {
                updateEntry($sfCode);
            }

            $sql = "insert into Trans_FM_Expense_Head(Sf_Code,Month,Year,sndhqfl,Division_Code,snd_dt,Sf_Name) select '$sfCode',MONTH('$date'),YEAR('$date'),0,$divisionCode[0],'$date'," . $sfName . "";
          
  performQuery($sql);

            $sql = "insert into Trans_FM_Expense_Detail(DCR_Date,Expense_wtype_Code,Expense_wtype_Name,Place_of_Work,Expense_Place_No,Division_Code,Expense_Allowance,Expense_Distance,Expense_Fare,Created_Date,LastUpdt_Date,Sf_Name,Sf_Code,Expense_Total) select '$dcrdate',$wcode,$wname,$place,$placeno,$divisionCode[0],$expenseAllowance,$expenseDistance,$expenseFare,'$date','$date',$sfName,'$sfCode',$total";
            performQuery($sql);

            $sql = "SELECT * FROM Trans_Expense_Amount_Detail where Month=MONTH('$date') and year=YEAR('$date') and Sf_Code='$sfCode'";
            $tRw = performQuery($sql);
            if (empty($tRw)) {
                $additionalAmount = $additionalTot + $total;
                $sql = "insert into Trans_Expense_Amount_Detail(Sf_Code,Month,Year,Division_Code,Sf_Name,Total_Allowance,Total_Distance,Total_Fare,Total_Expense,Total_Additional_Amt,Grand_Total) select '$sfCode',MONTH('$date'),YEAR('$date'),$divisionCode[0], $sfName,$expenseAllowance,$expenseDistance,$expenseFare,$total,$additionalTot,$additionalAmount";
                performQuery($sql);
            } else {
                $totAllowance = $tRw[0]['Total_Allowance'] + $expenseAllowance;
                $totDistance = $tRw[0]['Total_Distance'] + $expenseDistance;
                $totFare = $tRw[0]['Total_Fare'] + $expenseFare;
                $totalExpense = $tRw[0]['Total_Expense'] + $total;
                $totAdditionalAmt = $tRw[0]['Total_Additional_Amt'] + $additionalTot;
                $grandTotal = $totalExpense + $totAdditionalAmt;
                $slNo = $tRw[0]['sl_no'];
                $sql = "update Trans_Expense_Amount_Detail set Total_Allowance=$totAllowance,Total_Distance=$totDistance,Total_Fare=$totFare,Total_Expense=$totalExpense,Total_Additional_Amt=$totAdditionalAmt,Grand_Total=$grandTotal where Sl_No='$slNo'";
              
 performQuery($sql);
            }
            $extraDet = $res['extraDetails'];
            for ($i = 0; $i < count($extraDet); $i++) {
                $parameterName = $extraDet[$i]['parameter'];

                $amount = $extraDet[$i]['amount'];
                $type = $extraDet[$i]['type'];
                if ($type == true)
                    $type = 0;
                else
                    $type = 1;
                if (!empty($parameterName))
                    $sql = "insert into Trans_Additional_Exp(Sf_Code,Month,Year,Division_Code,Created_Date,LastUpdt_Date,Created_By,Parameter_Name,Amount,Cal_Type,Confirmed) select '$sfCode',MONTH('$date'),YEAR('$date'),$divisionCode[0],'$date','$date','$sfCode','$parameterName','$amount','$type',0";
                performQuery($sql);
            }
            $resp["success"] = true;
            echo json_encode($resp);
            die;
            break;
    
        case "Tour_Plan":
            $divCode = $_GET['divisionCode'];
            $divisionCode = explode(",", $divCode);
            $desig = $_GET['desig'];
            $objective = $data[0]['Tour_Plan']['objective'];
            $tourDate = $data[0]['Tour_Plan']['Tour_Date'];
            $worktype_code = $data[0]['Tour_Plan']['worktype_code'];
            $worktype_name = $data[0]['Tour_Plan']['worktype_name'];
            $worktype_code2 = $data[0]['Tour_Plan']['worktype_code2'];
            $worktype_name2 = $data[0]['Tour_Plan']['worktype_name2'];
            $worktype_code3 = $data[0]['Tour_Plan']['worktype_code3'];
            $worktype_name3 = $data[0]['Tour_Plan']['worktype_name3'];
            $worked_with_code = $data[0]['Tour_Plan']['Worked_with_Code'];
            $worked_with_name = $data[0]['Tour_Plan']['Worked_with_Name'];
            $RouteCode = $data[0]['Tour_Plan']['RouteCode'];
            $RouteName = $data[0]['Tour_Plan']['RouteName'];
            $RouteCode2 = $data[0]['Tour_Plan']['RouteCode2'];
            $RouteName2 = $data[0]['Tour_Plan']['RouteName2'];
            $RouteCode3 = $data[0]['Tour_Plan']['RouteCode3'];
            $RouteName3 = $data[0]['Tour_Plan']['RouteName3'];
            $sfName = $data[0]['Tour_Plan']['sfName'];
            $sql = "delete from Trans_TP_One WHERE SF_Code ='" . $sfCode . "' and Tour_Date=cast($tourDate as datetime)";
            //  print_r($sql);die;
            performQuery($sql);
            $sql = "insert into Trans_TP_One(SF_Code,Tour_Month,Tour_Year,Submission_date,Tour_Date,WorkType_Code_B,Worktype_Name_B,Territory_Code1,Objective,Worked_With_SF_Code,Division_Code,Tour_Schedule1,Worked_With_SF_Name,TP_Sf_Name,Confirmed,Territory_Code2,Tour_Schedule2,Territory_Code3,Tour_Schedule3,WorkType_Code_B1,Worktype_Name_B1,WorkType_Code_B2,Worktype_Name_B2,Change_Status) select '" . $sfCode . "',MONTH($tourDate),YEAR($tourDate),'" . date('Y-m-d') . "',$tourDate,$worktype_code,$worktype_name,$RouteCode,$objective,$worked_with_code," . $divisionCode[0] . ",$RouteName,$worked_with_name,$sfName,0,$RouteCode2,$RouteName2,$RouteCode3,$RouteName3,$worktype_code2,$worktype_name2,$worktype_code3,$worktype_name3,0";
            performQuery($sql);
            $resp["success"] = true;
            echo json_encode($resp);
            die;
            break;
        case "TourPlanSubmit":
            $month = $_GET['month'];
            $year = $_GET['year'];
            $sql = "update Trans_TP_One set Change_Status=1 where Tour_Month=$month and Tour_Year=$year and Sf_Code='$sfCode'";
            performQuery($sql);
            $resp["success"] = true;
            echo json_encode($resp);
            die;
            break;
        case "TPApproval":
            $month = $_GET['month'];
            $year = $_GET['year'];
            $code = $_GET['code'];

			global $data,$conn,$NeedRollBack;
			if ( sqlsrv_begin_transaction( $conn ) === false ) {
			die( print_r( sqlsrv_errors(), true ));
			}
			$NeedRollBack=false;

            //$sql = "delete from Trans_TP where sf_Code='$code' and Tour_Month=$month and Tour_Year=$year";
            //performQuery($sql);

            $sql = "insert into Trans_TP(Division_Code,SF_Code,Worked_With_SF_Code,Worked_With_SF_Name,Tour_Date,Tour_Month,Tour_Year,WorkType_Code_B,Worktype_Name_B,WorkType_Code_B1,Worktype_Name_B1,WorkType_Code_B2,Worktype_Name_B2,Objective,Confirmed,Confirmed_Date,Rejection_Reason,Territory_Code1,Territory_Code2,Territory_Code3,TP_Sf_Name,TP_Approval_MGR,Tour_Schedule1,Tour_Schedule2,Tour_Schedule3,Submission_date,Change_Status)
		                          select Division_Code,SF_Code,Worked_With_SF_Code,Worked_With_SF_Name,Tour_Date,Tour_Month,Tour_Year,WorkType_Code_B,Worktype_Name_B,WorkType_Code_B1,Worktype_Name_B1,WorkType_Code_B2,Worktype_Name_B2,Objective,1,GETDATE(),Rejection_Reason,Territory_Code1,Territory_Code2,Territory_Code3,TP_Sf_Name,TP_Approval_MGR,Tour_Schedule1,Tour_Schedule2,Tour_Schedule3,Submission_date,Change_Status
		from Trans_TP_One where sf_Code='$code' and Tour_Month=$month and Tour_Year=$year";
            $trs = performQuery($sql);

			if($NeedRollBack==true ){
		    sqlsrv_rollback( $conn );
		     	$result["success"]=false;
		    }else{
		    sqlsrv_commit( $conn );
		     	$result["success"]=true;
		    }



           if (count($trs) > 0) {
                $sql = "delete from Trans_TP_One where sf_Code='$code' and Tour_Month=$month and Tour_Year=$year";
                performQuery($sql);

if($month=="12"){
$year=$year+1;
$month=1;
}
else
$month=$month+1;
$date=$year.'-'.$month.'-01';
$sql = "update mas_salesforce_dcrtpdate set Last_TP_Date='$date' where sf_Code='$code' and '$date'>Last_TP_Date";
            performQuery($sql);

            }

            $resp["success"] = true;
            echo json_encode($resp);
            die;
            break;
        case "TPReject":
            $month = $_GET['month'];
            $year = $_GET['year'];
            $code = $_GET['code'];
            $sql = "insert into TP_Reject_B_Mgr(SF_Code,Tour_Month,Tour_Year,Reject_date,Division_Code,Rejection_Reason) select '" . $code . "',$month,$year,'" . date('Y-m-d H:i') . "',$Owndiv," . $vals['reason'] . "";
            performQuery($sql);

            $sql = "update Trans_TP_One set Change_Status=2,Confirmed=0,Rejection_Reason=" . $vals['reason'] . " where Tour_Month=$month and Tour_Year=$year and Sf_Code='$code'";
            performQuery($sql);
            $resp["success"] = true;
            echo json_encode($resp);
            die;
            break;
        case "LeaveApproval":
            $leaveid = $_GET['leaveid'];
 $sfCode = $_GET['sfCode'];
   $sql = "SELECT sf_type,Reporting_To_SF FROM Mas_Salesforce_One where Sf_Code='" . $vals['Sf_Code'] . "'";
            $sfType = performQuery($sql);
$toSF=$sfType[0]['Reporting_To_SF'];
 $sql = "SELECT sf_name FROM Mas_Salesforce_One where Sf_Code='" . $sfCode . "'";
            $sfName = performQuery($sql);
$toSFName=$sfName[0]['sf_name'];
            $sql = "update Mas_Leave_Form set Leave_App_Mgr='$toSFName',Leave_Active_Flag=0,LastUpdt_Date=getdate() where Leave_Id=$leaveid";
            performQuery($sql);
         
            $days = $vals['No_of_Days'];
            $date = preg_split("[/]", $vals['From_Date']);
            $date = $date[2] . "-" . $date[1] . "-" . $date[0];
            for ($i = 1; $i <= $days; $i++) {
                $query = "exec ChkandPostLeaveDt 0,'" . $vals['Sf_Code'] . "'," . $sfType[0]['sf_type'] . ",$Owndiv,'$date','','apps'";
                $results = performQuery($query);
                $date = date('Y-m-d', strtotime($date . ' + 1 days'));
            }
            break;

        case "LeaveReject":
            $leaveid = $_GET['leaveid'];
 $sfCode = $_GET['sfCode'];
 $sql = "SELECT sf_type,Reporting_To_SF FROM Mas_Salesforce_One where Sf_Code='" . $vals['Sf_Code'] . "'";
            $sfType = performQuery($sql);
$toSF=$sfType[0]['Reporting_To_SF'];
 $sql = "SELECT sf_name FROM Mas_Salesforce_One where Sf_Code='" . $sfCode . "'";
            $sfName = performQuery($sql);
$toSFName=$sfName[0]['sf_name'];
            $sql = "update Mas_Leave_Form set Leave_App_Mgr='$toSFName',Leave_Active_Flag=1,Rejected_Reason=" . $vals['reason'] . ",LastUpdt_Date=getdate() where Leave_Id=$leaveid";
            performQuery($sql);
           
            $days = $vals['No_of_Days'];
            $date = preg_split("[/]", $vals['From_Date']);
            $date = $date[2] . "-" . $date[1] . "-" . $date[0];
            for ($i = 1; $i <= $days; $i++) {
                $query = "exec ChkandPostLeaveDt 0,'" . $vals['Sf_Code'] . "'," . $sfType[0]['sf_type'] . ",$Owndiv,'$date','','apps'";
                $results = performQuery($query);
                $date = date('Y-m-d', strtotime($date . ' + 1 days'));
            }
            break;
         case "LeaveForm":
            $name = $_GET['sf_name'];
$LvTypCd=$vals['Leave_Type'];

$no_of_days=$vals['No_of_Days'];
	 $sql ="select Leave_SName from mas_Leave_Type where Leave_code=$LvTypCd";
$res=performQuery($sql);
$LvType=$res[0]['Leave_SName'];

		 $sql ="select isnull(Leave_Balance_Days,no_of_days) Leave_Balance_Days from vwLeaveEntitle where Sf_Code='$sfCode' and Leave_Type_Code='$LvType'";
$res=performQuery($sql);
$avoilable=$res[0]['Leave_Balance_Days'];

 $query = "select leaveEligibleMand from access_master where division_code='" . $Owndiv . "'";
                $rw = performQuery($query);
$leaveEligibleMand=$rw[0]['leaveEligibleMand'];

 if ($no_of_days>$avoilable&&$leaveEligibleMand=="0") {
$res=performQuery($sql);
  $resp["success"] = true;
$text=" Leave Balance Not Available";
 $resp["msg"] =$LvType.$text;

 $resp["approved"] =0;
            echo json_encode($resp);die;
}
            $sql = "SELECT isNull(max(Leave_Id),0)+1 as RwID FROM Mas_Leave_Form";
            $tRw = performQuery($sql);
            $pk = (int) $tRw[0]['RwID'];
            $sql = "insert into Mas_Leave_Form(Leave_Id,Leave_Type,From_Date,To_Date,Reason,sf_code,Division_Code,Leave_Active_Flag,Created_Date,No_of_Days,Address) select '$pk'," . $vals['Leave_Type'] . ",'" . $vals['From_Date'] . "'," . $vals['To_Date'] . "," . $vals['Reason'] . ",'$sfCode','$Owndiv',2,'" . date('Y-m-d') . "'," . $vals['No_of_Days'] . "," . $vals['address'] . "";
            performQuery($sql);
            $sql = "SELECT DeviceRegId FROM Access_Table where sf_code=(select Reporting_To_SF from mas_salesforce_one where Sf_Code='$sfCode')";
            $device = performQuery($sql);
            $reg_id = $device[0]['DeviceRegId'];
            if (!empty($reg_id)) {
                //   $msg = $name . " Applied Leave for " . $vals['No_of_Days'] . " days";
                $msg = "Leave Application Received";
                send_gcm_notify($reg_id, $msg);
            }
            $sql = "SELECT sf_type FROM Mas_Salesforce_One where Sf_Code='$sfCode'";
            $sfType = performQuery($sql);
            $days = $vals['No_of_Days'];
            $date = $vals['From_Date'];
            for ($i = 1; $i <= $days; $i++) {
                $query = "exec ChkandPostLeaveDt1 0,'$sfCode'," . $sfType[0]['sf_type'] . ",$Owndiv,'$date','','apps'";
                $results = performQuery($query);
                $date = date('Y-m-d', strtotime($date . ' + 1 days'));
            }
 if($leaveEligibleMand=="0"){
$NFD=$vals['No_of_Days'];
$FDt=$vals['From_Date'];
$sql="update Trans_Leave_Entitle_Details set Leave_Taken_Days=isnull(Leave_Taken_Days,0)+cast($NFD as numeric),Leave_Balance_Days=isnull(Leave_Balance_Days,0)-cast($NFD as numeric) where SL_No in(select Sl_No from Trans_Leave_Entitle_Head where SF_Code='$sfCode' and Trans_Year=Year('$FDt')) and Leave_Type_Code='$LvType'";
performQuery($sql);
}
            break;
		case "RCPAEntry" :
			$mData = json_decode($_POST['data'], true);
			$RCPADt = date('Y-m-d 00:00:00',strtotime($today));
			$ARCD='';
			$ARDCd=0;
			$sql = "{call  svDCRMain_App(?,?,'-1','',?,'',?)}";
            $params = array(array($sfCode, SQLSRV_PARAM_IN),
                array($today, SQLSRV_PARAM_IN),
                array($Owndiv, SQLSRV_PARAM_IN),
				array(&$ARCd, SQLSRV_PARAM_INOUT, SQLSRV_PHPTYPE_STRING(SQLSRV_ENC_CHAR), SQLSRV_SQLTYPE_VARCHAR(50)));
            performQueryWP($sql, $params);
			SvRCPAEntry($ARCd,$ARDCd,$mData[0]["RCPAEntry"],$RCPADt);
            break;


        case "DCRApproval":
            $date = $_GET['date'];
            $code = $_GET['code'];
            $date = str_replace('/', '-', $date);
            $date = date('Y-m-d', strtotime($date));
            $sql = "exec ApproveDCRByDt '" . $code . "','$date'";

            performQuery($sql);
            $resp["success"] = true;
            echo json_encode($resp);
            die;
            break;
        case "DCRReject":
            $date = $_GET['date'];
            $code = $_GET['code'];
            $date = str_replace('/', '-', $date);
            $date = date('Y-m-d', strtotime($date));
            $sql = "update DCRMain_Temp set Confirmed=2,ReasonforRejection=" . $vals['reason'] . " where Sf_Code='$code' and Activity_Date='$date'";
            performQuery($sql);
            $resp["success"] = true;
            echo json_encode($resp);
            die;
            break;
 case "RefDocRej":
 $code = $_GET['code'];
$sql = "update Trans_Patient_Reg_Temp set confirmed=2,rej_remarks=" . $vals['remarks'] . " where sl_no= '$code'";
            performQuery($sql);
  $resp["success"] = true;
            echo json_encode($resp);
            die;
break;
 case "RefDocAppr":
          
            $code = $_GET['code'];
if($vals['apprstatus']!="''"){
           $sql = "update Trans_Patient_Reg_Temp set Mode_Patient=" . $vals['apprstatus'] . " where sl_no= '$code'";
            performQuery($sql);


            $sql = "insert into Trans_Patient_Reg_Status select '$code'," . $vals['apprstatus'] . "," . $vals['remarks'] . ",getdate()";
            performQuery($sql);
}
if($vals['Patient_Appmt_Date']!="''"){
           $sql = "update Trans_Patient_Reg_Temp set Patient_Appmt_Date=" . $vals['Patient_Appmt_Date'] . ",AdmissionDate=" . $vals['AdmissionDate'] . ",IPNo=" . $vals['IPNo'] . ",AsterId=" . $vals['AsterId'] . ",appr_remarks=" . $vals['remarks'] . " where sl_no= '$code'";
          
  performQuery($sql);
}
            $resp["success"] = true;
            echo json_encode($resp);
            die;
            break;
 case "geoTagImage":
          
           
           
            $sql = "update Map_GEO_Customers set imge_name=" . $vals['imagename'] . " where cust_code=" . $vals['id'] . "";
            performQuery($sql);
            $resp["success"] = true;
            echo json_encode($resp);
            die;
            break;
 case "DCRTPDevReason":
		    $Reason=$vals['reason'];
			$TPWType=$vals['wtype'];
			$TPAreaCode=$vals['clusterid'];
			$TPArea=$vals['ClstrName'];
			$ADate = date('Y-m-d');
			$status=$vals['status'];
		    $sql="exec svDCRTPDevReason '$sfCode',$TPWType,$TPAreaCode,$TPArea,'$ADate',$Reason,$status";
			performQuery($sql);
			break;
case "CIP":
		        $name=$vals['name'];
                $address=$vals['address'];
                $cip_designation=$vals['cip_designation'];
				$cip_designation_id=$vals['cip_designation_id'];
				if($cip_designation_id==null)	$cip_designation_id="''";
                $cip_qualification=$vals['cip_qualification'];
				$cip_qualification_id=$vals['cip_qualification_id'];
				if($cip_qualification_id==null) 	$cip_qualification_id="''";
				$cip_department=$vals['cip_department'];
				$cip_department_id=$vals['cip_department_id'];
				if($cip_department==null){
					$cip_department="''";
					$cip_department_id="''";
				}
				$cip_class=$vals['cip_class'];
				$cip_class_id=$vals['cip_class_id'];
				if($cip_class==null){
					$cip_class="''";
					$cip_class_id="''";
				}
                $home_no=$vals['home_no'];
                $work_no=$vals['work_no'];
                $mob_no=$vals['mob_no'];
                $home_mail=$vals['home_mail'];
                $work_mail=$vals['work_mail'];
                $territory_code=$vals['territory_code'];
               $territory_name=$vals['territory_name'];
               $hospital_code=$vals['hospital_code'];
               $hospital_name=$vals['hospital_name'];
		    $sql="exec svNewCip '$sfCode',$name,$address,$cip_designation,$cip_qualification,$home_no,$work_no,$mob_no,$home_mail,$work_mail,$territory_code,$territory_name,$hospital_code,$hospital_name,$cip_designation_id,$cip_qualification_id,$cip_department,$cip_department_id,$cip_class,$cip_class_id";

//echo $sql;

			performQuery($sql);
$resp["success"] = true;
            echo json_encode($resp);
            die;
			break;
        case "Activity_Report_APP":
$username=$vals['username'];
$AppDeviceRegId=$vals['app_device_id'];

if ( $Owndiv == '18' || $Owndiv == '4' || $Owndiv == '7' || $Owndiv == '9' || $Owndiv == '13' || $Owndiv == '14' || $Owndiv == '15' || $Owndiv == '27'|| $Owndiv == '63' ){
	$respon['success'] = false;
	        $respon['msg'] = "Install the APP in Play Store. Search keyword is - SAN SFE  ";
	        return outputJSON($respon);
	die;
}

$sql="select * from mas_salesforce where Sf_Code='$sfCode' and SF_Status=0 and sf_TP_Active_Flag=0";
$tr=performQuery($sql);
if(count($tr)==0&&$AppDeviceRegId!=null){
 $respon = array();
        $respon['success'] = false;
 $respon['type'] = 3;
        $respon['msg'] = "User Status Changed,. Kindly Login Again....";
        return outputJSON($respon);
die;
}
// $sql="select app_device_id from access_table where Sf_Code='$sfCode'";
// $arr=performQuery($sql);
// if($arr[0]['app_device_id']==""&&$AppDeviceRegId!=null)
// {
// $sql="update access_table set app_device_id='$AppDeviceRegId' where Sf_Code='$sfCode'";
// performQuery($sql);
// }
// else if($arr[0]['app_device_id']!=$AppDeviceRegId&&$AppDeviceRegId!=null){
// $sql="select DeviceId_Need from Access_Master where division_code='$Owndiv'";
// $tr=performQuery($sql);
// if($tr[0]['DeviceId_Need']=="0"){
// $respon=array();
 // $respon['success'] = false;
 // $respon['type'] = 3;
        // $respon['msg'] = "Device Not Valid..";
        // return outputJSON($respon); die;
// }
// }
if($vals["dcr_activity_date"]!=null&&$vals["dcr_activity_date"]!=''){
$today=$vals["dcr_activity_date"];
}
if($vals["dcrmod_activity_date"]!=null&&$vals["dcrmod_activity_date"]!=''){
$dcrmoddate=$vals["dcrmod_activity_date"];
$sql="select cast($dcrmoddate as date) where cast(getdate() as date)=cast($dcrmoddate as date)";
 $datestr = performQuery($sql);
 if (count($datestr) == 0){
$respon=array();
 $respon['success'] = false;
 $respon['type'] = 3;
        $respon['msg'] = "Your Mobile date is Wrong!!! Please Change Current date in your Mobile Setting..";
        return outputJSON($respon); die;

}
}
$data_dcr = json_encode($_POST['data'], true);
$data_dcr1 = str_replace("'", "",$data_dcr);
$sql="insert into tracking_dcr select '$sfCode','$Owndiv','$data_dcr1',getdate(),'$today','Hybrid'";
performQuery($sql);
  $query = "select dcr_edit_rej from access_master where division_code='" . $Owndiv . "'";
                $rw = performQuery($query);
$dcr_edit_rej=$rw[0]['dcr_edit_rej'];
if($dcr_edit_rej==0){
 $sql = "SELECT * FROM dcrmain_temp where SF_Code='" . $sfCode . "' and  cast(activity_date as datetime)=cast('$today' as datetime) and (confirmed=2 or confirmed=3)";
 $editrej = performQuery($sql);
 if (count($editrej) > 0) {
   delAREntry1($sfCode, $today);
}
}
            $sql = "SELECT * FROM vwActivity_Report where SF_Code='" . $sfCode . "' and lower(Work_Type) <>lower(" . $vals["Worktype_code"] . ")  and cast(activity_date as datetime)=cast('$today' as datetime)";
            $result1 = performQuery($sql);

			$sql = "SELECT * FROM dcrmain_temp where SF_Code='" . $sfCode . "' and  cast(activity_date as datetime)=cast('$today' as datetime) and confirmed=2 and fieldwork_indicator='L'";
			$leavereg = performQuery($sql);
			if (count($leavereg) > 0) {
				$sql = "delete FROM dcrmain_temp where SF_Code='" . $sfCode . "' and  cast(activity_date as datetime)=cast('$today' as datetime) and confirmed=2 and fieldwork_indicator='L'";
				performQuery($sql);
			}
            if (count($result1) > 0) {
                if (!isset($_GET['replace'])&&$result1[0]['Work_Type'] != '-1') {
                    $result = array();
                    $result['success'] = false;
                    if ($result1[0]['FWFlg'] == 'L' && $result1[0]['Confirmed'] != 2 && $result1[0]['Confirmed'] != 3) {
                        $result['type'] = 2;
                        $result['msg'] = 'Leave Post Already Updated';
                    } else {
                        $result['type'] = 1;
                        $result['msg'] = 'Already There is a Data For other Work do you want to replace....?';
                    }
                    $result['data'] = $data;
                    outputJSON($result);
                    die;
                } else {

                    delAREntry($sfCode, $vals["Worktype_code"], $today);
                }
            }

            $pProd = '';
            $npProd = '';
            $pGCd = '';
            $pGNm = '';
            $pGQty = '';
            $SPProds = '';
            $nSPProds = '';
            $Inps = '';
            $nInps = '';
            $vTyp = 0;
			$VstFlag = 0;
			$Ydat=date("Y");
			$Mdat= date('m');
            for ($i = 1; $i < count($data); $i++) {
                $tableData = $data[$i]; 
                if (isset($tableData['Activity_Doctor_Report'])) { 
                    $vTyp = 1;
                    $DetTB = $tableData['Activity_Doctor_Report'];
                    $cCode = $DetTB["doctor_code"];
                    $vTm = $DetTB["Doc_Meet_Time"];
                    $pob = $DetTB["Doctor_POB"];
					$tvist = $DetTB["Tlvst"];
					$tvs = str_replace("'", "",$tvist);

$nextVisitDate=$DetTB['nextVisitDate'];
					if($nextVisitDate==null)
						$nextVisitDate="''";
$checkinremarks=$DetTB['checkinremarks'];
	if($checkinremarks==null)
						$checkinremarks="''";
$hospitalcode=$DetTB['hospital_code'];

$hospitalname=$DetTB['hospital_name'];
if($hospitalcode==null){
						$hospitalcode="''";
$hospitalname="''";
}
$lineOfAction=$DetTB['lineOfAction'];
					if($lineOfAction==null)
						$lineOfAction="''";
$activityNames=$DetTB['activityNames'];

$activityIds=$DetTB['activityIds'];
if($activityNames==null){
						$activityNames="''";
$activityIds="''";
}
                    $proc = "svDCRLstDet_App";
					//echo $tvs;
					//print_r($tvs);	
			/*	$query = "SELECT COUNT(Trans_Detail_Info_Code) as Visit_tl FROM vwActivity_MSL_Details WHERE division_code='$Owndiv' and SF_Code='$sfCode' and Trans_Detail_Info_Code=$cCode and year(time) = '$Ydat' and month(time) ='$Mdat'";
				//echo $query;
					//	print_r($c_no);
  					$c_no = performQuery($query);
					$check=$c_no[0]["Visit_tl"];
					//	print_r($check);	
					if($check >= $tvs)	$VstFlag = 1;
					//echo $VstFlag;	*/
					$check=0;
 $VstFlag =0;
                    $sql = "SELECT Doctor_Name name from vwDoctor_Master_APP where Doctor_Code=" . $cCode;

                }
                if (isset($tableData['Activity_Chemist_Report'])) {
                    $vTyp = 2;
                    $DetTB = $tableData['Activity_Chemist_Report'];
                    $cCode = $DetTB["chemist_code"];
                    $vTm = $DetTB["Chm_Meet_Time"];
                    $pob = $DetTB["Chemist_POB"];
                    $sql = "SELECT Chemists_Name name from vwChemists_Master_APP where Chemists_Code=" . $cCode;
                }
                if (isset($tableData['Activity_Stockist_Report'])) {
                    $vTyp = 3;
                    $DetTB = $tableData['Activity_Stockist_Report'];
                    $cCode = $DetTB["stockist_code"];
                    $vTm = $DetTB["Stk_Meet_Time"];
                    $pob = $DetTB["Stockist_POB"];
                    $sql = "SELECT stockiest_name name from vwstockiest_Master_APP where stockiest_code=" . $cCode;
                }
                if (isset($tableData['Activity_UnListedDoctor_Report'])) {
                    $vTyp = 4;
                    $DetTB = $tableData['Activity_UnListedDoctor_Report'];
                    $cCode = $DetTB["uldoctor_code"];
                    $vTm = $DetTB["UnListed_Doc_Meet_Time"];
                    $pob = $DetTB["UnListed_Doctor_POB"];
                    $proc = "svDCRUnlstDet_App";
                    $sql = "SELECT unlisted_doctor_name name from vwunlisted_doctor_master_APP where unlisted_doctor_code=" . $cCode;
                }
if (isset($tableData['Activity_Hosp_Report'])) {
                    $vTyp = 5;
                    $DetTB = $tableData['Activity_Hosp_Report'];
                    $cCode = $DetTB["hospital_code"];
                    $vTm = $DetTB["Hosp_Meet_Time"];
                    $pob = $DetTB["Hosp_POB"];
                    $sql = "SELECT hospital_name name from vwHosp_Master_APP where hospital_code=" . $cCode;
                }
 if (isset($tableData['Activity_Cip_Report'])) {
                    $vTyp = 6;

                    $DetTB = $tableData['Activity_Cip_Report'];
                    $cCode = $DetTB["doctor_code"];
                    $vTm = $DetTB["Doc_Meet_Time"];
                    $pob = $DetTB["Doctor_POB"];
					$tvist = $DetTB["Tlvst"];
					$tvs = str_replace("'", "",$tvist);

$nextVisitDate=$DetTB['nextVisitDate'];
					if($nextVisitDate==null)
						$nextVisitDate="''";

$hospitalcode=$DetTB['hospital_code'];

$hospitalname=$DetTB['hospital_name'];
if($hospitalcode==null){
						$hospitalcode="''";
$hospitalname="''";
}

                    $proc = "svDCRCIPDet_App";
					//echo $tvs;
					//print_r($tvs);	
				$query = "SELECT COUNT(Trans_Detail_Info_Code) as Visit_tl FROM vwActivity_MSL_Details WHERE division_code='$Owndiv' and SF_Code='$sfCode' and Trans_Detail_Info_Code=$cCode and year(time) = '$Ydat' and month(time) ='$Mdat'";
				//echo $query;
					//	print_r($c_no);
  					$c_no = performQuery($query);
					$check=$c_no[0]["Visit_tl"];
					//	print_r($check);	
					if($check >= $tvs)	$VstFlag = 1;
					//echo $VstFlag;	
 
                    $sql = "SELECT name from vwCIP_APP where id=" . $cCode;

                }
if (isset($tableData['Activity_Amb_Report'])) {
                    $vTyp = 7;
                    $DetTB = $tableData['Activity_Amb_Report'];
                    $cCode = $DetTB["ambulance_code"];
                    $vTm = $DetTB["Amb_Meet_Time"];
                    $pob = $DetTB["Amb_POB"];
                    $sql = "select Ambulance_Name name from InHouse_Ambulance_Master where Ambulance_Code=" . $cCode;
               $tRw = performQuery($sql);
 $cName = $tRw[0]["name"];
 }

if (isset($tableData['Activity_Other_Report'])) {
                    $vTyp = 8;
                    $DetTB = $tableData['Activity_Other_Report'];
                    $cCode = $DetTB["others_code"];
                    $vTm = $DetTB["Other_Meet_Time"];
                    $pob = $DetTB["Other_POB"];
                    $sql = "SELECT Institute_ContactPerson_Name name from InHouse_OthersInstitution_Master where others_code=" . $cCode;
                $tRw = performQuery($sql);
 $cName = $tRw[0]["name"];
  }
	if(isset($tableData["Activity_Event_Captures"]))
				{
					$Event_Captures = $tableData["Activity_Event_Captures"];
					
				}

                $tRw = performQuery($sql);
if( $vTyp != 7&&$vTyp != 8)
                $cName = $tRw[0]["name"];

                if (isset($tableData['Activity_Sample_Report']) || isset($tableData['Activity_Unlistedsample_Report'])) {

                    if (isset($tableData['Activity_Sample_Report']))
                        $samp = $tableData['Activity_Sample_Report'];
                    if (isset($tableData['Activity_Unlistedsample_Report']))
                        $samp = $tableData['Activity_Unlistedsample_Report'];

                    for ($j = 0; $j < count($samp); $j++) {
                        $feedback=$samp[$j]["feedback"];
		        if($feedback==null)
			$feedback="0";
                        $rcpa_qty=$samp[$j]["Product_Rcpa_Qty"];
		        if($rcpa_qty==null)
			$rcpa_qty="0";

                        if ($j < 3) {
                            $pProd = $pProd . (($pProd != "") ? "#" : '') . $samp[$j]["product_code"] . "~" . $samp[$j]["Product_Sample_Qty"] . "$" . $samp[$j]["Product_Rx_Qty"] . "$" . $feedback. "^" . $rcpa_qty;
                            $npProd = $npProd . (($npProd != "") ? "#" : '') . $samp[$j]["product_Name"] . "~" . $samp[$j]["Product_Sample_Qty"] . "$" . $samp[$j]["Product_Rx_Qty"] . "$" . $feedback. "^" . $rcpa_qty;
                        } else {
                            $SPProds = $SPProds . $samp[$j]["product_code"] . "~" . $samp[$j]["Product_Sample_Qty"] . "$" . $samp[$j]["Product_Rx_Qty"] . "$" . $feedback . "^" . $rcpa_qty. "#";
                            $nSPProds = $nSPProds . $samp[$j]["product_Name"] . "~" . $samp[$j]["Product_Sample_Qty"] . "$" . $samp[$j]["Product_Rx_Qty"] . "$" . $feedback. "^" . $rcpa_qty . "#";
                        }
                    }
                }

                if (isset($tableData['Activity_POB_Report'])||isset($tableData['Activity_Hosp_POB_Report'])) {

                    if (isset($tableData['Activity_POB_Report']))
                        $samp = $tableData['Activity_POB_Report'];
                    if (isset($tableData['Activity_Stk_POB_Report']))
                        $samp = $tableData['Activity_Stk_POB_Report'];
if (isset($tableData['Activity_Hosp_POB_Report']))
                        $samp = $tableData['Activity_Hosp_POB_Report'];
                    for ($j = 0; $j < count($samp); $j++) {
                        $SPProds = $SPProds . $samp[$j]["product_code"] . "~" . $samp[$j]["Qty"] . "#";
                        $nSPProds = $nSPProds . $samp[$j]["product_Name"] . "~" . $samp[$j]["Qty"] . "#";
                    }
                }
                if (isset($tableData['Activity_Input_Report']) || isset($tableData['Activity_Chm_Sample_Report']) || isset($tableData['Activity_Chm_Sample_Report']) || isset($tableData['activity_unlistedGift_Report'])) {
                    if (isset($tableData['Activity_Input_Report']))
                        $inp = $tableData['Activity_Input_Report'];
                    if (isset($tableData['Activity_Chm_Sample_Report']))
                        $inp = $tableData['Activity_Chm_Sample_Report'];
                    if (isset($tableData['Activity_Stk_Sample_Report']))
                        $inp = $tableData['Activity_Stk_Sample_Report'];
                    if (isset($tableData['activity_unlistedGift_Report']))
                        $inp = $tableData['activity_unlistedGift_Report'];

                    for ($j = 0; $j < count($inp); $j++) {
                        if ($j == 0 && ($vTyp == 1 || $vTyp == 4 || $vTyp == 6)) {
                            $pGCd = $inp[$j]["Gift_Code"];
                            $pGNm = $inp[$j]["Gift_Name"];
                            $pGQty = $inp[$j]["Gift_Qty"];
                        } else {
                            $Inps = $Inps . $inp[$j]["Gift_Code"] . "~" . $inp[$j]["Gift_Qty"] . "#";
                            $nInps = $nInps . $inp[$j]["Gift_Name"] . "~" . $inp[$j]["Gift_Qty"] . "#";
                        }
                    }
                }
            }


            $ARCd = "";
            $ARDCd = (strlen($_GET['amc']) == 0) ? "0" : $_GET['amc'];
            $sql = "{call  svDCRMain_App(?,?," . $vals["Worktype_code"] . ",'" . str_replace("'", "", $vals["Town_code"]) . "',?,'" . str_replace("'", "", $vals["Daywise_Remarks"]) . "',?)}";
            $params = array(array($sfCode, SQLSRV_PARAM_IN),
                array($today, SQLSRV_PARAM_IN),
                array($Owndiv, SQLSRV_PARAM_IN),
				array(&$ARCd, SQLSRV_PARAM_INOUT, SQLSRV_PHPTYPE_STRING(SQLSRV_ENC_CHAR), SQLSRV_SQLTYPE_VARCHAR(50)));
            performQueryWP($sql, $params);
            $loc = explode(":", str_replace("'", "", $DetTB["location"]) . ":");
            $lat = $loc[0]; //latitude
            $lng = $loc[1]; //longitude
            $address = getaddress($lat, $lng);
            if ($address) {
                $DetTB["geoaddress"] = $address;
            } else {
                $DetTB["geoaddress"] = "NA";
            }
$apps="'261'";
$vst="0";
            $sqlsp = "{call  ";
            if ($vTyp != 0) {
                if ($vTyp == 2 || $vTyp == 3|| $vTyp == 5|| $vTyp == 7|| $vTyp == 8)
                    $proc = "svDCRCSHDet_App";

                if ($pob == '')
                    $pob = '0';
                $sqlsp = $sqlsp . $proc . " (?,?,?," . $vTyp . "," . $cCode . ",'" . $cName . "'," . $vTm . "," . $pob . ",'" . str_replace("'", "", $DetTB["Worked_With"]) . "',?,?,?,?,";

                if ($vTyp == 1 || $vTyp == 4|| $vTyp == 6)
                    $sqlsp = $sqlsp . "?,?,?,?,?,";
         	if ($vTyp == 1)   {

if($vals["Daywise_Remarks"]=="''")
$vals["Daywise_Remarks"]= $DetTB["checkinremarks"];
//else $vals["Daywise_Remarks"]='';

  $sqlsp = $sqlsp . "'" . str_replace("'", "", $vals["Town_code"]) . "','" . str_replace("'", "", $vals["Daywise_Remarks"]) . "',?,'" . str_replace("'", "", $vals["rx_t"]) . "','" . date('Y-m-d H:i:s') . "',?,?," . $vals["DataSF"] . ",'" . $DetTB["geoaddress"] . "',".$apps.",".$vst."," . $nextVisitDate . "," . $hospitalcode. "," . $hospitalname . ",".$lineOfAction.",".$activityIds.",".$activityNames.",".$checkinremarks.")}";
//echo $sqlsp;
 
}
               else if ($vTyp == 6)   {
  $sqlsp = $sqlsp . "'" . str_replace("'", "", $vals["Town_code"]) . "','" . str_replace("'", "", $vals["Daywise_Remarks"]) . "',?,'" . str_replace("'", "", $vals["rx_t"]) . "','" . date('Y-m-d H:i:s') . "',?,?," . $vals["DataSF"] . ",'" . $DetTB["geoaddress"] . "',".$apps.",".$vst."," . $nextVisitDate . "," . $hospitalcode. "," . $hospitalname . ")}";

} 
  else{
 $sqlsp = $sqlsp . "'" . str_replace("'", "", $vals["Town_code"]) . "','" . str_replace("'", "", $vals["Daywise_Remarks"]) . "',?,'" . str_replace("'", "", $vals["rx_t"]) . "','" . date('Y-m-d H:i:s') . "',?,?," . $vals["DataSF"] . ",'" . $DetTB["geoaddress"] . "')}";
}
   
   $params = array(array($ARCd, SQLSRV_PARAM_IN),
                    array(&$ARDCd, SQLSRV_PARAM_INOUT, SQLSRV_PHPTYPE_STRING(SQLSRV_ENC_CHAR), SQLSRV_SQLTYPE_NVARCHAR(50)),
                    array($sfCode, SQLSRV_PARAM_IN));
				
                if ($vTyp == 1 || $vTyp == 4|| $vTyp == 6) {
                    array_push($params, array($pProd, SQLSRV_PARAM_IN));
                    array_push($params, array($npProd, SQLSRV_PARAM_IN));
                }

                array_push($params, array($SPProds, SQLSRV_PARAM_IN));
                array_push($params, array($nSPProds, SQLSRV_PARAM_IN));

                if ($vTyp == 1 || $vTyp == 4|| $vTyp == 6) {
                    array_push($params, array($pGCd, SQLSRV_PARAM_IN));
                    array_push($params, array($pGNm, SQLSRV_PARAM_IN));
                    array_push($params, array($pGQty, SQLSRV_PARAM_IN));
                }
                array_push($params, array($Inps, SQLSRV_PARAM_IN));
                array_push($params, array($nInps, SQLSRV_PARAM_IN));
                array_push($params, array($Owndiv, SQLSRV_PARAM_IN));
                array_push($params, array($loc[0], SQLSRV_PARAM_IN));
                array_push($params, array($loc[1], SQLSRV_PARAM_IN));
                performQueryWP($sqlsp, $params); 

				for ($j = 0; $j < count($Event_Captures); $j++) {
	                	
						$ev_imgurl=$sfCode."_".$Event_Captures[$j]["imgurl"];
				 		$ev_title=$Event_Captures[$j]["title"];
				 		$ev_remarks=$Event_Captures[$j]["remarks"];
						$sql = "insert into DCREvent_Captures(Trans_slno,Trans_detail_slno,imgurl,title,remarks,Division_Code,sf_code) select '" . $ARCd . "','" . $ARDCd . "','" . $ev_imgurl . "'," . $ev_title . "," . $ev_remarks . ",'" . $Owndiv . "','$sfCode'";
		            	performQuery($sql);
	
					}	
				SvRCPAEntry($ARCd,$ARDCd,$DetTB,$today);
                if (sqlsrv_errors() != null) {
                    // echo($sqlsp . "<br>");
                    outputJSON($params . "<br>");
                    outputJSON(sqlsrv_errors());
                    die;
                }
                if ($ARDCd == "Exists") {
                    $resp["msg"] = "Call Already Exists";
                    $resp["success"] = false;
                    echo json_encode($resp);
                    die;
                }
            }
            break;
    }
    $resp["success"] = true;
    echo json_encode($resp);
}

$axn = $_GET['axn'];
$value = explode(":", $axn);
switch ($value[0]) {
    case "login":
        actionLogin();
        break;

    case "deleteEntry":
        $data = json_decode($_POST['data'], true);
        $arc = (isset($data['arc']) && strlen($data['arc']) == 0) ? null : $data['arc'];
        $amc = (isset($data['amc']) && strlen($data['amc']) == 0) ? null : $data['amc'];
        $result = deleteEntry($arc, $amc);
        break;
    case "get/doctorCount":
        outputJSON(getDoctorPCount());
        break;
    case "get/setup":
        outputJSON(getAPPSetups());
        break;
   case "fileAttachment_mail":
        $sf = $_GET['sf_code'];
        $file = $_FILES['imgfile']['name'];
        $info = pathinfo($file);
        $file_name = basename($file, '.' . $info['extension']);
        $ext = $info['extension'];
        $fileName = $file_name . "_" . $sf . "_" . date('d_m_Y') . "." . $ext;
        $file_src = '../MasterFiles/Mails/Attachment/' . $fileName;
        move_uploaded_file($_FILES['imgfile']['tmp_name'], $file_src);
        break;
case "fileAttachment":
 $doctorCode = $_GET['doctor_code'];
        $file = $_FILES['imgfile']['name'];
        $info = pathinfo($file);
        $file_name = basename($file, '.' . $info['extension']);
        $ext = $info['extension'];
        $fileName =$doctorCode . "_" . date('d-m-Y') . "_". $file_name . "." . $ext;
        $file_src = '../Visiting_Card/' . $fileName;
        move_uploaded_file($_FILES['imgfile']['tmp_name'], $file_src);
break;
    case "imgupload":
        $sf = $_GET['sf_code'];
        print_r(sf);
        move_uploaded_file($_FILES["imgfile"]["tmp_name"], "../photos/" . $sf . "_" . $_FILES["imgfile"]["name"]);
        break;

	case "fileAttachment_record":
	        $sf = $_GET['sfCode'];
			$div = $_GET['divisionCode'];
	  		$contentype= $_GET['contenttype'];
	        $divs = explode(",", $div . ",");
	        $Owndiv = (string) $divs[0];
	        $file = $_FILES['mediafile']['name'];
	        $info = pathinfo($file);
	      
	        $file_name = basename($file, '.' . $info['extension']); 
			$file_name = str_replace("%20", "_",$file_name);
	        $ext = $info['extension'];
	        $fileName = $file_name . "_" . $sf . "_" . date('d_m_Y') . "." . $ext;
	        $file_src = '../MasterFiles/media_recorder/' . $fileName;
	   		 $result=array();
	        if(move_uploaded_file($_FILES['mediafile']['tmp_name'], $file_src)){
	 		$query = "select reporting_to_sf from mas_salesforce where sf_code='" . $sf . "'";
			$rep=performQuery($query);
			$reprtTo=$rep[0]['reporting_to_sf'];
			 $query = "insert into Mas_MediaFiles_Info select '" . $sf . "','" . $reprtTo . "','".$contentype."','".  $fileName."',getdate(),'".$Owndiv."',0";
	               performQuery($query);
	 $result['success'] = true;
$result['msg'] = $file_name;
	}
	else{
	 $result['success'] = $_FILES['mediafile']['error'];
	
	
	
	}
	  outputJSON($result);die;
	        break;

    case "get/jointwork":
        outputJSON(getJointWork());
        break;
    case "get/subordinate":
        outputJSON(getSubordinate());
        break;
    case "get/submgr":
        outputJSON(getSubordinateMgr());
        break;
    case "get/uldoctorCount":
        outputJSON(getUlDoctorPCount());
        break;
    case "get/chemistCount":
        outputJSON(getChemistPCount());
        break;
    case "get/stockistCount":
        outputJSON(getStockistPCount());
        break;
    case "table/list":
        $results;
        $data = json_decode($_POST['data'], true);
        $sfCode = $_GET['sfCode'];
        $RSF = $_GET['rSF'];
        $div = $_GET['divisionCode'];
        $divs = explode(",", $div . ",");
        $Owndiv = (string) $divs[0];
        switch (strtolower($data['tableName'])) {
            case "mas_worktype":
                $query = "exec GetWorkTypes_App '" . $RSF . "'";
                $results = performQuery($query);
for($i=0;$i<count($results);$i++) {
if($results[$i]['name']=="Leave"){
unset( $results[$i]);
   
}
}
$results = array_values($results);
                break;

            case "product_master":
                $results = getProducts();
                break;
	case "vwmydayplan1":
				 $date=date("Y-m-d");
                $query = "exec getTodayTP '" . $RSF. "','" . $date . "'"; 
	$results = performQuery($query);	

			
                break;
case "quiz":

                $query = "select survey_id,quiz_title,substring(filepath,charindex(')',filepath)+1,len(filepath)) FileName from QuizTitleCreation where division_code='" . $Owndiv . "' and active=0 order by survey_id desc";
				
                $quiztitle = performQuery($query);
$k=0;
$quiztitle1=array();
$processUser1=array();
for($i=0;$i<count($quiztitle);$i++){
$surveyid=$quiztitle[$i]['survey_id'];
 $query = "select NoOfAttempts type,Type NoOfAttempts,timelimit from Processing_UserList where surveyid='" . $surveyid . "' and sf_code='" . $sfCode . "' and process_status='P'";
                $processUser = performQuery($query);

if(count($processUser)>0&&$k==0){
$k=1;
$processUser1=$processUser;
$quiztitle1=$quiztitle[$i];

$quiztitle=array();
}
}
$processUser=array();
$processUser=$processUser1;
$quiztitle=array();	
$quiztitle[0]=$quiztitle1;	

	$surveyid=$quiztitle[0]['survey_id'];
if($quiztitle[0]['FileName']!=""){
$extn=end(explode('.', $quiztitle[0]['FileName']));

 if ($extn == "png" || $extn == "jpg")
             $quiztitle[0]['mimetype']= "image/png";
 else if($extn=="doc"||$extn=="dot")
			  $quiztitle[0]['mimetype']= "application/msword";
 else if($extn=="docx"|| $extn == "DOCX")
			  $quiztitle[0]['mimetype']="application/msword";
 else if ($extn == "xls"||$extn == "xlt"||$extn == "xla")
             $quiztitle[0]['mimetype']= "application/vnd.ms-excel";
		  else if ($extn == "xlsx")
             $quiztitle[0]['mimetype']= "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
         else if ($extn == "mp4")
             $quiztitle[0]['mimetype']= "video/mp4";
else if($extn == "pptx")
  $quiztitle[0]['mimetype']= "application/vnd.openxmlformats-officedocument.presentationml.presentation";
         else
             $quiztitle[0]['mimetype']= "application/" + $extn;

}
 

               
                $query = "select Question_Type_id,Question_Id,Question_Text,surveyid from AddQuestions where surveyid='" . $surveyid . "' order by question_id asc";
                $questions = performQuery($query);
                $query = "select input_id,Question_Id,Input_Text,Correct_Ans from AddInputOptions where question_id in (select question_id from AddQuestions where surveyid='" . $surveyid . "') order by question_id asc";
                $answers = performQuery($query);
				$results=array();
				$results['quiztitle'][0]=$quiztitle[0];
				$results['processUser']=$processUser;
				$results['questions']=$questions;
				$results['answers']=$answers;
if(count($processUser)==0)
$results=array();
                break;
 	case "questionnaire": 
$questionType=$_GET['questionType'];
             
$query="exec getQuestionnaire '".$Owndiv."',$questionType";
echo $query;
//$query="exec getQuestionnaire '".$Owndiv."'";
                $results = performQuery($query);



     break;
            case "category_master":
                $query = "exec GetProdBrand_App '" . $div . "'";
                $results = performQuery($query);
                break;
           /* case "dcr_misseddates":
                $query = "exec Get_MissedDates_App '" . $sfCode . "'";
                $results = performQuery($query);
                break;*/
		     case "vwdcr_misseddates":
 $sfCode = $_GET['rSF'];
 $query = "select dcr_edit_rej from access_master where division_code='" . $Owndiv . "'";
                $rw = performQuery($query);
$dcr_edit_rej=$rw[0]['dcr_edit_rej'];
if($dcr_edit_rej==0)
                $query = "exec Get_MissedDates_EditRej_App '" . $sfCode . "'";
else
                $query = "exec Get_MissedDates_App '" . $sfCode . "'";
                $results = performQuery($query);
                break;
            case "gift_master":
                $query = "exec getAppGift '" . $sfCode . "'";
                $results = performQuery($query);
                break;
            case "doctor_category":
                $query = "select Doc_Cat_Code id,Doc_Cat_Name name from Mas_Doctor_Category where Division_code='" . $Owndiv . "' and Doc_Cat_Active_Flag=0";
                $results = performQuery($query);
                break;
	case "chemist_category":
                $query = "select Cat_Code id,Chem_Cat_Name name from Mas_Chemist_Category where Division_code='" . $Owndiv . "' and Chem_Cat_Active_Flag=0";
                $results = performQuery($query);
                break;
            case "doctor_specialty":

                $query = "select Doc_Special_Code id,Doc_Special_Name name from Mas_Doctor_Speciality where Division_code='" . $Owndiv . "' and Doc_Special_Active_Flag=0";
                $results = performQuery($query);
                break; 
case "vwinhouse_doctors":
                $query = "select Inhouse_Dr_Code id,Inhouse_Dr_Name name,s.Splty_Name speciality,s.Splty_Code speciality_id from Inhouse_Drs_Splty_WithCoord h
inner join InHouse_Splty_Master s on s.Splty_Code=h.Splty_Code  where division_code='" . $Owndiv . "'";
                $results = performQuery($query);
                break;
case "vwinhouse_doctors_speciality":
                $query = "select Splty_Name name,Splty_Code id from InHouse_Splty_Master  where division_code='" . $Owndiv . "'";
                $results = performQuery($query);
                break;
case "vwappointment_count":
 $desigCode = $_GET['desigCode'];
	 $apprMgr = $_GET['apprMgr'];
  $div = $_GET['divisionCode'];
        $divs = explode(",", $div . ",");
        $Owndiv = (string) $divs[0];

 $sql = "exec getPatientMgrApprCount_APP '$sfCode',0";
            $today = performQuery($sql);
 $sql = "exec getPatientMgrApprCount_APP '$sfCode',1";
            $tmrw = performQuery($sql);

$results=array();
$results[0]['today']=$today[0]['today'];
$results[0]['tmrw']=$tmrw[0]['today'];
                break;
case "vwambulance_master":
$sfCode=$_GET['rSF'];
if($sfCode=="MGR1015")
 $sql = "select Ambulance_Code id,Ambulance_Name name,ambulance_driver_name Amb_Driv_Name,Ambulance_Contact_No Amb_Driv_Contact,Ambulance_Location Amb_Loc from InHouse_Ambulance_Master where division_code='$Owndiv' and active_flag=0";

else
 $sql = "select Ambulance_Code id,Ambulance_Name name,ambulance_driver_name Amb_Driv_Name,Ambulance_Contact_No Amb_Driv_Contact,Ambulance_Location Amb_Loc from InHouse_Ambulance_Master where division_code='$Owndiv' and sf_code='$sfCode' and active_flag=0";
$results = performQuery($sql);
break;
case "vwothers_master":
$sfCode=$_GET['rSF'];
if($sfCode=="MGR1015")
$sql = "select Others_Code id,Institute_Name,Location_Name Source_Others_Location,Institute_ContactPerson_Name name,Institute_ContactPerson_Number Source_Others_Contact_No from InHouse_OthersInstitution_Master where division_code='$Owndiv' and active_flag=0";

else
$sql = "select Others_Code id,Institute_Name,Location_Name Source_Others_Location,Institute_ContactPerson_Name name,Institute_ContactPerson_Number Source_Others_Contact_No from InHouse_OthersInstitution_Master where division_code='$Owndiv' and sf_code='$sfCode' and active_flag=0";
$results = performQuery($sql);
break;
case "vwrefstatus":

$sql = "select id,name,column_split sub_name,sub_name sub_name1,status,column_split from Referral_Status where active_flag=0 order by id";
$results = performQuery($sql);
break;
       case "vwreferred_for":

                $query = "select Referred_For_Code id,Referred_For_Name name from InHouse_Reference_Name where Division_code='" . $Owndiv . "' and Active_Flag=0";
                $results = performQuery($query);
                break; 
case "vwcipclass":
                $query = "select Doc_ClsCode id,Doc_ClsSName name from Mas_Doc_Class where Division_code='" . $Owndiv . "' and Doc_Cls_ActiveFlag=0 and charindex(',c,', ',' + type + ',') > 0";
                $results = performQuery($query);
                break;
case "vwactivity_master":
                $query = "select id,name from mas_activity_master where Division_code='" . $Owndiv . "'";
                $results = performQuery($query);
                break;
case "vwcipdepartment":
                $query = "select cip_department_code id,cip_department_name name from Mas_CIP_Department where Division_code='" . $Owndiv . "' and Active_Flag=0";
                $results = performQuery($query);
                break;
case "mas_cip_designation":
                $query = "select id, name from Mas_CIP_Designation where Division_code='" . $Owndiv . "' and ActiveFlg=0";
                $results = performQuery($query);
                break;
case "mas_cip_qualification":
                $query = "select id, name from Mas_CIP_Qualification where Division_code='" . $Owndiv . "' and ActiveFlg=0";
                $results = performQuery($query);
                break;
case "mas_hospital_branch":
    $query = "select hospital_branch_id  id,hospital_name name from mas_hospital_branch where Division_code='" . $Owndiv . "' and charindex(',$sfCode,', ',' + sf_code+ ',') > 0";

                $results = performQuery($query);
$results=[];
$results = array (
      
    array(
        "id" => "1",
        "name" => "Manipal Hospitals-Old airport Road, Bengaluru"
    ),
    array(
        "id" => "2",
        "name" => "Manipal Hospitals-Whitefield, Bengaluru"
    ),
    array(
        "id" => "3",
        "name" => "Manipal Hospitals-Goa"
    ),
  array(
        "id" => "4",
        "name" => "KMC Hospitals-Mangalore"
    ),
    array(
        "id" => "5",
        "name" => "Manipal Hospitals-Jayanagar, Bengaluru"
    ),
    array(
        "id" => "6",
        "name" => "Manipal Hospitals-Salem"
    ),
    array(
        "id" => "7",
        "name" => "Manipal Hospitals-Jaipur"
    ),
  array(
        "id" => "8",
        "name" => "Manipal Super Speciality Hospitals-Vijayawada"
    ),
    array(
        "id" => "9",
        "name" => "Manipal Hospitals-Dwarka"
    ),
    array(
        "id" => "10",
        "name" => "Manipal Hospitals-Malleshwaram"
    )
);
   outputJSON($results);
 
            die;
break;
            case "mas_doc_class":
                $query = "select Doc_ClsCode id,Doc_ClsSName name from Mas_Doc_Class where Division_code='" . $Owndiv . "' and Doc_Cls_ActiveFlag=0";
                $results = performQuery($query);
                break;
            case "mas_doc_qualification":
                $query = "select Doc_QuaCode id,Doc_QuaName name from Mas_Doc_Qualification where Division_code='" . $Owndiv . "' and Doc_Qua_ActiveFlag=0";
                $results = performQuery($query);
                break;
case "vwfolders":
            $result = array();
            $sql = "select Move_MailFolder_Id id,Move_MailFolder_Name name from Mas_Mail_Folder_Name where division_code='$Owndiv'";
          
$result = performQuery($sql);

            array_unshift($result, array("id" => "inbox", "name" => "Inbox"), array("id" => "sent", "name" => "Sent Item"), array("id" => "view", "name" => "Viewed"));
            outputJSON($result);
 
            die;
break;
        case "getmailsf":
            $sfCode = $_GET['sfCode'];
            $divCode = $_GET['divisionCode'];
            $sql = "exec getFullHryList '$sfCode'";
            $mailsSF = performQuery($sql);
           /* foreach ($mailsSF as $k => $v) {
                $mailsSF[$k] ['id'] = $mailsSF[$k] ['sf_code'];
                unset($mailsSF[$k]['sf_code']);
                $mailsSF[$k] ['name'] = $mailsSF[$k] ['Sf_Name'];
                unset($mailsSF[$k]['Sf_Name']);
            }*/
            outputJSON($mailsSF);
            die;
        break;
            case "vwtourplan":
$sfCode=$_GET['rSF'];
$current=array();
$next=array();
$previous=array();
                $query = "select  * from vwTourPlan where SF_Code='$sfCode' and worktype_code!='0'";
                $next = performQuery($query);
$query = "select  * from vwTourPlan_current where SF_Code='$sfCode'  and worktype_code!='0'";
                $current = performQuery($query);
$today=date('Y-m-d');
if(in_array($today, array_column($current, 'date'))) { // search value in the array
   // echo "FOUND";
}
else
{
$current[count($current)]['Confirmed']=0;
$current[count($current)-1]['date']=$today;
}
$query = "select  * from vwTourPlan_previous where SF_Code='$sfCode'  and worktype_code!='0'";
                $previous = performQuery($query);
$result=array();
$result['current']=$current;
$result['next']=$next;
$result['previous']=$previous;
                outputJSON($result);
                die;
                break;

            case "gettpdet":
                $date = date('Y-m-d');
                $query = "select * from vwGetTodayTP where Sf_Code='$RSF'";
                $results = performQuery($query);
                outputJSON($results);
                die;
            case "getexpensedet":
                $date = date('Y-m-d');
                $sfCode = $_GET['rSF'];
                $query = "select Expense_Allowance,Expense_Distance,Expense_Fare,Expense_Total from  Trans_FM_Expense_Detail where cast(Created_Date as date)='$date' and Sf_Code='$sfCode'";
                $head = performQuery($query);
                $query = "select Cal_Type type,Parameter_Name parameter,cast(Amount as int) amount from Trans_Additional_Exp
             		where cast(Created_Date as date)='$date' and Sf_Code='$sfCode'";
                $additional = performQuery($query);
                $results = array();
                if (!empty($head)) {
                    $results['head'] = $head[0];
                    $results['extraDetails'] = $additional;
                }
                outputJSON($results);
                die;
				break;
        
 case "vwtp_custattendance_app":
$activityDate=$_GET['activityDate'];
$rSF=$_GET['rSF'];
                $query = "select t.sf_code,cust_name name,SUBSTRING(CONVERT(varchar,t.start_time,0),12,8) start_time,SUBSTRING(CONVERT(varchar,t.end_time,0),12,8) end_time,
checkin_remarks,checkout_remarks from TP_CustAttendance_App  t
left join vwactivity_msl_details msl on cast(msl.Trans_Detail_Info_Code as varchar)=t.cust_code and msl.sf_code=t.sf_code and cast(dcrdt as date)=cast('$activityDate' as date)
where t.Division_code='$Owndiv' and t.Sf_Code='$rSF' and cast(activity_date as date)=cast('$activityDate' as date) and  msl.Trans_Detail_Info_Code is null";
      // echo $query;     
 $results = performQuery($query);
                break;
            case "vwleavetype":

                $query = "select Leave_Code id,Leave_SName name,Leave_Name from vwLeaveType where Division_code='" . $Owndiv . "'";
                $results = performQuery($query);
                break;
/*nainar */
			case "map_competitor_product":
				$query = "select Comp_Sl_No as id,Comp_Name as name,Comp_Prd_Sl_No as pid,Comp_Prd_name as pname from Map_Competitor_Product where Division_code='" . $Owndiv . "' and Active_Flag=0";	
 $results = performQuery($query);
                break;
/*nainar */

            case "vwactivity_csh_detail":
                $or = (isset($data['or']) && $data['or'] == 0) ? null : $data['or'];
                $where = isset($data['where']) ? json_decode($data['where']) : null;
                $query = "select * from vwActivity_CSH_Detail where Trans_Detail_Info_Type=" . $or . " and " . join(" or ", $where) . " order by vstTime";
                $results = performQuery($query);
                break;
            default:
                $sfCode = (isset($data['sfCode']) && $data['sfCode'] == 0) ? null : $_GET['sfCode'];
                $divisionCode = (int) $Owndiv;
                //$divisionCode = 1;

                $today = (isset($data['today']) && $data['today'] == 0) ? null : $data['today'];
                $or = (isset($data['or']) && $data['or'] == 0) ? null : $data['or'];
                $wt = (isset($data['wt']) && $data['wt'] == 0) ? null : $data['wt'];
                $tableName = $data['tableName'];
                $coloumns = json_decode($data['coloumns']);

                $where = isset($data['where']) ? json_decode($data['where']) : null;

                $join = isset($data['join']) ? $data['join'] : null;
                $orderBy = isset($data['orderBy']) ? json_decode($data['orderBy']) : null;

                if (!is_null($or)) {
                    $results = getFromTableWR($tableName, $coloumns, $divisionCode, $sfCode, $orderBy, $where, $join, $today, $wt);
                } else {
                    $results = getFromTable($tableName, $coloumns, $divisionCode, $sfCode, $orderBy, $where, $join, $today, $wt);
                }
                break;
        }

        outputJson($results);
        break;
    case "dcr/updateEntry":
        $data = json_decode($_POST['data'], true);
        $arc = (isset($_GET['arc']) && strlen($_GET['arc']) == 0) ? null : $_GET['arc'];
        $amc = (isset($_GET['amc']) && strlen($_GET['amc']) == 0) ? null : $_GET['amc'];
        deleteEntry_update($arc, $amc);
        addEntry();
        break;
    case "dcr/callReport":
        outputJSON(getCallReport());
        break;
    case "tpview":
        getTPview();
        break;
    case "tpviewdt":
        getDtTPview();
        break;
    case "dcr/updRem":
        updEntry();
        break;
case "get/doctor":
        getDoctorDet();
        break;

    case "dcr/save":
        addEntry();
        break;
case "mailView":
$date=date('Y-m-d H:i:s');
        $id = $_GET['id'];
        $sql = "update trans_mail_detail set Mail_Active_Flag='10',Mail_Read_Date='$date' where Trans_Sl_No=$id";
        performQuery($sql);
        $result['success'] = true;
        outputJSON($result);
        break;
    case "mailMove":
        $folder = $_GET['folder'];
        $id = $_GET['id'];
$date=date('Y-m-d H:i:s');
        $sql = "update trans_mail_detail set Mail_moved_to='$folder',Mail_Active_Flag='12',mail_moved_date='$date' where Trans_Sl_No=$id";
        performQuery($sql);
        $result['success'] = true;
        outputJSON($result);
        break;
    case "mailDel":
        $folder = $_GET['folder'];
$date=date('Y-m-d H:i:s');
        $id = $_GET['id'];
        if ($folder == "Sent")
            $sql = "update MailBox_Details set Mail_SentItem_DelFlag=1 where Trans_Sl_No=$id";
        else
            $sql = "update trans_mail_detail set Mail_Active_Flag='-1',mail_delete_date='$date' where Trans_Sl_No=$id";

        performQuery($sql);
        $result['success'] = true;
        outputJSON($result);
        break;

case "createMail":
        $sf = $_GET['sfCode'];
        $date = date('Y-m-d H:i');
        $divCode = $_GET['divisionCode'];
        $file = $_POST['fileName'];
        if (!empty($file)) {
            $info = pathinfo($file);
            $file_name = basename($file, '.' . $info['extension']);
            $ext = $info['extension'];
            $fileName = $file_name . "_" . $sf . "_" . date('d_m_Y') . "." . $ext;
        } else
            $fileName = "";
        $msg1 = urldecode($_POST['message']);
        $msg = trim($msg1, '"');
        $sub1 = urldecode($_POST['subject']);
        $sub = trim($sub1, '"');
$sql="select max(isnull(Trans_sl_no,0))+1 transslno from trans_mail_head";
  $tr=performQuery($sql);
$transslno=$tr[0]['transslno'];
        $sql = "insert into trans_mail_head(Trans_sl_no,System_ip,Mail_SF_From,Mail_SF_To,Mail_Subject,Mail_Content,Mail_Attachement,Mail_CC,Mail_BCC,Division_Code,Mail_Sent_Time,To_SFName,CC_Sfname,Bcc_SfName,Mail_SF_Name,sent_flag)
        select '$transslno','','$sf'," . $_POST['to_id'] . ",'$sub','$msg','$fileName'," . $_POST['cc_id'] . "," . $_POST['bcc_id'] . ",'$Owndiv','$date','" . $_POST['to'] . "'," . $_POST['cc'] . "," . $_POST['bcc'] . ",'" . $_POST['from'] . "',0";
   
   performQuery($sql);
      
      
        $ToCcBcc = explode(', ', $_POST['ToCcBcc']);
        for ($i = 0; $i < count($ToCcBcc); $i++) {
            if ($ToCcBcc[$i]) {
                //  Mail_int_Det_No,Mail_View_Color
                $sql = "insert into trans_mail_detail(Trans_Sl_no,open_mail_id,mail_active_flag,Division_code)
                                                   select '$transslno','" . $ToCcBcc[$i] . "',0,'$Owndiv'";

                performQuery($sql);
            }
        }
        $result["success"] = true;
        outputJSON($result);
        break;
    case "fileAttachment":
        $sf = $_GET['sf_code'];
        $file = $_FILES['imgfile']['name'];
        $info = pathinfo($file);
        $file_name = basename($file, '.' . $info['extension']);
        $ext = $info['extension'];
        $fileName = $file_name . "_" . $sf . "_" . date('d_m_Y') . "." . $ext;
        $file_src = '../MasterFiles/Mails/Attachment/' . $fileName;
        move_uploaded_file($_FILES['imgfile']['tmp_name'], $file_src);
        break;
 
    case "get/precall":
        getPreCallDet();
        break;
    case "get/MnthSumm":
        outputJSON(getMonthSummary());
        break;
    case "get/DayRpt":
        outputJSON(getDayReport());
        break;
    case "get/vwVstDet":
        outputJSON(getVstDets());
        break;
case "get/OfficeWorkRpt":
 outputJSON(getVstOfficeWork());
break;
case "get/OfficeWorkMonthRpt":
 outputJSON(getVstOfficeMonthWork());
break;
 case "getDoctor_Dob_Dow111":
        $sfCode = $_GET['sfCode'];
      //$sfCode = $_GET['month'];
        $sql = "exec getDoctor_Dob_Dow '$sfCode'";
        $result = performQuery($sql);
        outputJSON($result);
        break;
	 case "getDoctor_Dob_Dow":
        $result = [];
        outputJSON($result);
        break;	
case "getDoctorNextVisit":
         $sfCode = $_GET['sfCode'];
         $month= $_GET['month'];
 $year= $_GET['year'];
        $sql = "select * from vwDoctorNextVisit where sfcode='$sfCode' and month(date)=$month and year(date)=$year";
        $result = performQuery($sql);
        outputJSON($result);
        break;
case "getTPAppr":
        $sfCode = $_GET['sfCode'];
	

  $div = $_GET['divisionCode'];
        $divs = explode(",", $div . ",");
        $Owndiv = (string) $divs[0];
	
		$sql = "select cast(DT.tp_date as date) tp_date,DT.NextMonth monthname,DT.tpmonth from vwTP_Current_Next DT where DT.sf_code='$sfCode'";
		$currnext= performQuery($sql);

		
        $tp = array();
        
         $tp['currnext'] = $currnext;
          
         $results = array();
  $apprCount = array();
         $query = "select Count(*) dcrappr_count  from DCRMain_Temp d
            inner join Mas_Salesforce_AM s on d.Sf_Code=s.Sf_Code
             where d.Confirmed=1 and s.LstDr_AM='$sfCode' and cast(Activity_Date as date)<cast(GETDATE() as date)";
    $temp = performQuery($query);
    $apprCount[] = $temp[0];
    $query = "select Count(*) tpappr_count from vwChkTransApproval where Reporting_To_SF='$sfCode'";
    $temp = performQuery($query);
    $apprCount[] = $temp[0];
    $query = "select Count(*) leaveappr_count from vwLeave vl INNER JOIN vwLeaveType vw ON vl.Leave_Type = vw.leave_code where Reporting_To_SF='$sfCode'";
    $temp = performQuery($query);
    $apprCount[] = $temp[0];
 $query = "select count(*) devappr_count from DCR_MissedDates d inner join Mas_Salesforce_One s on d.Sf_Code=s.Sf_Code where  d.status=3 and Reporting_To_SF='$sfCode'";
    $temp = performQuery($query);
    $apprCount[] = $temp[0];
$month = date('m');
$year = date('Y');
$query="exec getPatientAppr_APP '$sfCode','$month','$year','$month','$year','','','All','$Owndiv'";
       
    $temp = performQuery($query);
    $apprCount[]['patientappr_count'] = count($temp);
$results['tp']=$tp;
$results['apprCount']=$apprCount;
   outputJSON($results);
		break;
    case "vwLeaveStatus":
        $sfCode = $_GET['sfCode'];
        $sql = "select * from vwLeaveEntitle where Sf_Code='$sfCode'";
        $leave = performQuery($sql);
        outputJSON($leave);
        break;

case "getMailsApp":
        $sfCode = $_GET['sfCode'];
          $div = $_GET['divisionCode'];
        $divs = explode(",", $div . ",");
        $Owndiv = (string) $divs[0];
        $folder = $_GET['folder'];
        $month = $_GET['month'];
        $year = $_GET['year'];
       // $sql = "exec GetMails '$sfCode','$Owndiv','','$folder',$month,$year";
$fldr=$folder;
if($folder!='Inbox'&&$folder!='Sent Item'&&$folder!='Viewed'){
$folder='Flder';
}

$sql = "exec MailInbox_App '$sfCode','$Owndiv','$folder','$fldr','$year','$month', 'Mail_Sent_Time', 'Desc',''";
//print_r($sql);die;
        $mails = performQuery($sql);
        outputJSON($mails);
        die;
        break;
	case "vwProductDetailing":
		      $sfCode = $_GET['sfCode'];
		   		$div = $_GET['divisionCode'];
		        $divs = explode(",", $div . ",");
		        $Owndiv = (string) $divs[0];
		        $sql = "select * from File_info where div_code='$Owndiv'";
				//print_r($sql);die;
		        $medUpload = performQuery($sql);
		        outputJSON($medUpload);
		        die;
		        break;
	case "media_inbox":
		        $sfCode = $_GET['sfCode'];
		   		$div = $_GET['divisionCode'];
		        $divs = explode(",", $div . ",");
		        $Owndiv = (string) $divs[0];
		        $sql = "select *,(case when media_sf_from='$sfCode' then 1 else 0 end) mode from Mas_MediaFiles_Info where (media_sf_from='$sfCode' or media_sf_to='$sfCode') and active_flag=0";
				//print_r($sql);die;
		        $medUpload = performQuery($sql);
		        outputJSON($medUpload);
		        die;
		        break;
		 case "vwMedUpdateUpload":
		        $sfCode = $_GET['sfCode'];
		   		$div = $_GET['divisionCode'];
		        $divs = explode(",", $div . ",");
		        $Owndiv = (string) $divs[0];
		        $sql = "select * from vwMedUpdateUpload where Division_Code='$Owndiv'";
				//print_r($sql);die;
		        $medUpload = performQuery($sql);
		        outputJSON($medUpload);
		        die;
		        break;
		case "vaccancyList":            
			$divCode = $_GET['divisionCode'];
	        $sql = "select Sf_HQ HQName,sf_name from  Mas_Salesforce where sf_tp_active_flag=1 and sf_type=1 and division_code='$divCode'";
	        $vaccancyList = performQuery($sql);
	        outputJSON($vaccancyList);
	        die;
	        break;
      case "vwLeave":
            $sfCode = $_GET['sfCode'];
            //$sql = "select * from vwLeave where Reporting_To_SF='$sfCode'";
		$sql = "select * from vwLeave vl INNER JOIN vwLeaveType vw ON vl.Leave_Type = vw.leave_code where Reporting_To_SF='$sfCode'";
        
            $leave = performQuery($sql);
            outputJSON($leave);
            break;
    case "vwCheckLeave":
        $sfCode = $_GET['sfCode'];
        $date = date('Y-m-d');
        $sql = "select From_Date,To_Date,No_of_Days from mas_Leave_Form where To_Date>='$date' and sf_code='$sfCode' order by From_Date";
        $leaveDays = performQuery($sql);
        $currentDate = date_create($date);
        $disableDates = array();
        $sql = "SELECT * FROM vwActivity_Report where SF_Code='" . $sfCode . "' and cast(activity_date as datetime)=cast('$date' as datetime)";
        $dcrEntry = performQuery($sql);
        if (count($dcrEntry) > 0)
            array_push($disableDates, $currentDate->format('d/m/Y'));
        for ($i = 0; $i < count($leaveDays); $i++) {
            $fromDate = $leaveDays[$i]['From_Date'];
            $toDate = $leaveDays[$i]['To_Date'];
            $noOfDays = $leaveDays[$i]['No_of_Days'];
            if ($currentDate > $fromDate)
                $fromDate = $currentDate;
            $diff = date_diff($fromDate, $toDate, TRUE);
            $days = $diff->format("%a") + 1;
            for ($j = 0; $j < $days; $j++) {
                array_push($disableDates, $fromDate->format('d/m/Y'));
                $fromDate->modify('+1 day');
            }
        }
        outputJSON($disableDates);
        break;
    case "vwLeave":
        $sfCode = $_GET['sfCode'];
        $sql = "select * from vwLeave where Reporting_To_SF='$sfCode'";
        $leave = performQuery($sql);
        outputJSON($leave);
        break;
    case "vwDcr":
        $sfCode = $_GET['sfCode'];
        $sql = "select d.Plan_Name,d.Trans_SlNo,d.Sf_Code,d.FieldWork_Indicator,d.WorkType_Name,d.Sf_Name,convert(varchar,Activity_Date,103) Activity_Date,s.LstDr_AM from DCRMain_Temp d
            inner join Mas_Salesforce_am s on d.Sf_Code=s.Sf_Code
             where d.Confirmed=1 and s.LstDr_AM='$sfCode' and cast(Activity_Date as date)<cast(GETDATE() as date)";
        $dcr = performQuery($sql);
        outputJSON($dcr);
        break;
    case "vwDcrOne":
        $TransSlNo = $_GET['Trans_SlNo'];
        $sql = "exec getDCRApprovalApp '" . $TransSlNo . "'";
        $dcr = performQuery($sql);
        outputJSON($dcr);

        break;
    case "vwChkTransApproval":
        $sfCode = $_GET['sfCode'];
        $sql = "select * from vwChkTransApproval where Reporting_To_SF='$sfCode'";
        $tp = performQuery($sql);
        outputJSON($tp);
        break;
    case "vwChkTransApprovalOne":
        $sfCode = $_GET['code'];
        $month = $_GET['month'];
        $year = $_GET['year'];
        $sql = "select Objective,Worked_With_SF_Name,Worktype_Name_B,Worktype_Name_B1,Worktype_Name_B2,Tour_Schedule1,Tour_Schedule2,Tour_Schedule3,convert(varchar,Tour_Date,103) Tour_Date from Trans_TP_One where Sf_Code='$sfCode' and Tour_Month = '$month' and tour_year='$year' order by Tour_Date";
        $tp = performQuery($sql);
        outputJSON($tp);
        break;
case "vwpatientappointment":
     $sfCode = $_GET['sfCode'];
 $desigCode = $_GET['desigCode'];
$startDate = $_GET['startDate'];
$endDate = $_GET['endDate'];	 
 $day = $_GET['day'];
 $div = $_GET['divisionCode'];
        $divs = explode(",", $div . ",");
        $Owndiv = (string) $divs[0];
$apprMgr = $_GET['apprMgr'];

if($startDate==0){
if( $day==1){
$sql="exec getPatientAppointmentMGR_APP '$sfCode','1','0','$startDate','$endDate'";
}
else{
$sql="exec getPatientAppointmentMGR_APP '$sfCode','2','0','$startDate','$endDate'";
}
}
else{
$sql="exec getPatientAppointmentMGR_APP '$sfCode','0','0','$startDate','$endDate'";
}



        $tp = performQuery($sql);
        outputJSON($tp);
        break;
case "vwpatient":
        $sfCode = $_GET['sfCode'];
 $desigCode = $_GET['desigCode'];
	 $month = $_GET['monthfrom'];
$startDate = $_GET['startDate'];
$endDate = $_GET['endDate'];
 $year = $_GET['yearfrom'];
 $div = $_GET['divisionCode'];
        $divs = explode(",", $div . ",");
        $Owndiv = (string) $divs[0];
$apprMgr = $_GET['apprMgr'];

$sql="exec getPatientMGR_APP '$sfCode','$month','$year','$startDate','$endDate','All'";

        $tp = performQuery($sql);
        outputJSON($tp);
        break;
case "vwChkpatientApproval":
        $sfCode = $_GET['sfCode'];
		$monthfrom = $_GET['monthfrom'];
		$yearfrom = $_GET['yearfrom'];
$monthto = $_GET['monthto'];
		$yearto = $_GET['yearto'];
$desigCode = $_GET['desigCode'];
$startDate = $_GET['startDate'];
$endDate = $_GET['endDate'];
$refSource = $_GET['refSource'];
$apprMgr = $_GET['apprMgr'];
 $div = $_GET['divisionCode'];
 $new = $_GET['new'];
        $divs = explode(",", $div . ",");
        $Owndiv = (string) $divs[0];
 	$refSources = explode("/", $refSource);
$arr=[];
$res=array();
$res1=array();
for($i=0;$i<count($refSources);$i++){
$refSource=$refSources[$i];

if($refSource!=''){
$sql="exec getPatientMGR_APP '$sfCode','$monthfrom','$yearfrom','$startDate','$endDate','$refSource'";
$tp = performQuery($sql);
$res = array_merge_recursive($res, $tp);
}
}
for($i=0;$i<count($refSources);$i++){
$refSource=$refSources[$i];

if($refSource!=''){
$sql="exec getPatientMGR_Rej_APP '$sfCode','$monthfrom','$yearfrom','$startDate','$endDate','$refSource'";
$tp = performQuery($sql);
$res1 = array_merge_recursive($res1, $tp);
}
}
$results=array();
$results['data']=$res;
$results['data_rej']=$res1;
if($new=="1")
 outputJSON($results);
else
        outputJSON($res);
        break;
case "vwChkDevApproval":
        $sfCode = $_GET['sfCode'];
		$month = $_GET['month'];
		$year = $_GET['year'];
        $sql = "select Dcr_Missed_Date,CONVERT(VARCHAR(10), Dcr_Missed_Date, 103) missed_date,s.sf_code,s.sf_name,sl_no from DCR_MissedDates d
            inner join Mas_Salesforce_One s on d.Sf_Code=s.Sf_Code
             where d.status=3 and Reporting_To_SF='$sfCode' and month(Dcr_Missed_Date)=$month and year(Dcr_Missed_Date)=$year";

        $tp = performQuery($sql);
        outputJSON($tp);die;
        break;
    case "entry/count":
        $today = date('Y-m-d 00:00:00');
        $sfCode = $_GET['sfCode'];

        $sql = "SELECT Employee_Id,case sf_type when 1 then 'MR' else 'MGR' End SF_Type FROM Mas_Salesforce_One where SF_code='" . $sfCode . "'";
        $as = performQuery($sql);
        $SFTyp = (string) $as[0]['SF_Type'];

        $query = "SELECT work_Type worktype_code,Remarks daywise_remarks,Half_Day_FW halfdaywrk from vwActivity_Report H where SF_Code='" . $sfCode . "' and FWFlg <> 'F' and cast(activity_date as datetime)=cast('$today' as datetime)";
//echo $sql;echo $query;
        $data = performQuery($query);
        $result = array();
        if (count($data) > 0) {
            $result["success"] = false;
            $result['data'] = $data;
            outputJSON($result);
            die;
        }
        $result["success"] = true;
        $result['data'] = getEntryCount();
        outputJSON($result);
        break;

	case "callCount":
	        $sfCode = $_GET['code'];
	        $month = $_GET['month'];
	        $year = $_GET['year'];	
			$divCode = $_GET['divisionCode'];
			$divisionCode = explode(",", $divCode);
			$MSL = $_GET['Msl_No'];	
			$trs_code =$_GET['trs_code'];	
			$sql = "SELECT '$MSL' Msl_No,COUNT(Trans_Detail_Info_Code) as Visit_tl FROM vwActivity_MSL_Details WHERE division_code='$divisionCode[0]' and sf_code='$sfCode' and Trans_Detail_Info_Code='$MSL' and year(time) = '$year' and month(time) ='$month' and Trans_Detail_Slno!='$trs_code' ";
//echo $sql;		
	        $cct = performQuery($sql);
        	outputJSON($cct);
			//$results = performQuery($sql);
			 //echo $results;
			//return $results;
	        break;
	case "mulGeotag":
		$sfCode = $_GET['sfCode'];
		$sql ="select ListedDrCode as id,count(ListedDrCode) tagcnt  from  Mas_ListedDr D INNER JOIN  vwMap_GEO_Customers g ON Cust_Code = ListedDrCode where sf_code='$sfCode' group by ListedDrCode";
  		$mtag = performQuery($sql);
		outputJSON($mtag);
		break;
	case "CountRefresh":

	$data = json_decode($_POST['data'], true);
    $sfCode = (string) $data['sfCode'];
		$sql ="select ListedDrCode as id,count(ListedDrCode) tagcnt  from  Mas_ListedDr D INNER JOIN  vwMap_GEO_Customers g ON Cust_Code = ListedDrCode where sf_code='$sfCode' group by ListedDrCode";
//echo $sql;

  		$mtag = performQuery($sql);
		outputJSON($mtag);
		break;
	case "checkin_details":
		$sfCode = $_GET['rSF'];
		$date=date("Y-m-d");
               $query = "select top 1 id,LTRIM(RIGHT(CONVERT(VARCHAR(20), Start_Time, 100), 7)) name, 0 status from Attendance_history where Sf_Code='$sfCode' and DATEADD(dd, 0, DATEDIFF(dd,0,Start_Time))='" . $date . "' order by id desc";
  		$chk = performQuery($query);
		outputJSON($chk);
		break;

	case "Leavevalidate1":
	$data = json_decode($_POST['data'], true);
		$sf_code = (string) $data['sf_code'];
		$lv_type = (string) $data['lv_type'];
		$fdate = strtotime(str_replace("Z", "", str_replace("T", " ", $data['fdate'])));
		$todate = strtotime(str_replace("Z", "", str_replace("T", " ", $data['todate'])));
		$from =date('Y-m-d 00:00:00', $fdate);
		$todt =date('Y-m-d 00:00:00', $todate);
		$query = "exec iOS_getLvlValidate '".$sf_code."','".$from."','".$todt."','".$lv_type."' ";
		$result=performQuery($query); 
		outputJSON($result);	
		break;
	// case "testIntSearch_back":

  // $from=$_GET['from'];
 // $phone=$_GET['mobileNo'];
	// $postSearchData = json_decode($_POST['postSearchData'], true);
// if($from=="PHONE"){
// $fromData=0;
// $dataEmpty=[];
    // // $url ='https://api-in21.leadsquared.com/v2/LeadManagement.svc/RetrieveLeadByPhoneNumber?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf&phone='.$phone.'&searchByOtherField=true';
// $url ='https://api-in21.leadsquared.com/v2/LeadManagement.svc/Leads.GetByQuickSearch?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf&key='.$phone.'';
 // $result = callApi($url,$dataEmpty,$fromData);
// $result=json_decode($result,true);
// }
 // else if($from=="UHID"){
// $url ='https://api-in21.leadsquared.com/v2/LeadManagement.svc/Leads/Retrieve/BySearchParameter?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf';
// $data=$postSearchData;
// $data=json_encode($data);
 // $result = callApi($url,$data,1);

// $result=json_decode($result,true);
// }
// $resultAll["success"] = true;
        // $resultAll['data'] =$result;
 // $resultAll['msg'] ="Lead Created Successfully";
        // outputJSON($resultAll);
// break;
	// case "testInt_back":

  // $from=$_GET['from'];
	// $entityBody = json_decode($_POST['dataAll'], true);
// $leadData=$entityBody[0]['leadData'];
// $postSearchData=$entityBody[0]['postSearchData'];
// $phone=$leadData['LeadDetails'][3]['Value'];
// $uhid=$leadData['LeadDetails'][2]['Value'];
// $leadData['Activity']['ActivityDateTime']=date('Y-m-d H:i:s');
// $leadData['LeadDetails'][3]['Value']="+91-".$leadData['LeadDetails'][3]['Value'];
// if($from=="PHONE"){
// $fromData=0;
// $dataEmpty=[];
    // // $url ='https://api-in21.leadsquared.com/v2/LeadManagement.svc/RetrieveLeadByPhoneNumber?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf&phone='.$phone.'&searchByOtherField=true';
 // $url ='https://api-in21.leadsquared.com/v2/LeadManagement.svc/Leads.GetByQuickSearch?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf&key='.$phone.'';
// $result = callApi($url,$dataEmpty,$fromData);
// $result=json_decode($result,true);
// //echo 'search by phone('.$phone.') 1st Api count='.count($result);
// //die;
// if(count($result)==0){
// //Call API-4
// $url ='https://api-in21.leadsquared.com/v2/ProspectActivity.svc/CreateCustom?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf';
// $leadDataFour=$leadData;
// $leadDet=$leadDataFour['LeadDetails'];
// unset($leadDet[0]);
// $leadDet = array_values($leadDet); 
// $leadDataFour['LeadDetails']=$leadDet;
// $leadDataFour=json_encode($leadDataFour);
  // $results = callApi($url,$leadDataFour,1);
// }
// else
// {
// $url ='https://api-in21.leadsquared.com/v2/ProspectActivity.svc/CreateCustom?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf';
// $leadFound=1;
// for($i=0;$i<count($result);$i++){
// $name=$result[$i]['FirstName'];
// if($name==$leadData['LeadDetails'][1]['Value']){
// $leed=$i;
// $leadFound=0;
// $ProspectID=$result[$i]['ProspectID'];

// }
// }

// if($leadFound==0){
// //Call API-3
// //echo 'Api-3';die;
// $leadDataOne=$leadData;
// $leadDet=$leadDataOne['LeadDetails'];
// unset($leadDet[6]);
// $leadDet = array_values($leadDet); 
// $leadDet[0]['Value']=$ProspectID;

// $leadDataOne['LeadDetails']=$leadDet;
// $leadDataOne=json_encode($leadDataOne);
 // $results = callApi($url,$leadDataOne,1);

// }
// else{

// //echo 'Api-5';
// $leadDataFive=$leadData;
// $leadDet=$leadDataFive['LeadDetails'];
// $leadDet[3]['Attribute']="Mobile";
// unset($leadDet[0]);
// unset($leadDet[6]);
// $leadDet = array_values($leadDet); 
// $leadDataFive['LeadDetails']=$leadDet;
// $leadDataFive=json_encode($leadDataFive);

// $url ='https://api-in21.leadsquared.com/v2/ProspectActivity.svc/CreateCustom?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf';
 // $results = callApi($url,$leadDataFive,1);

// }
// }
// }
 // else if($from=="UHID"){
// $url ='https://api-in21.leadsquared.com/v2/LeadManagement.svc/Leads/Retrieve/BySearchParameter?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf';
// $data=$postSearchData;
// $data=json_encode($data);
 // $result = callApi($url,$data,1);

// $result=json_decode($result,true);
// //echo 'search by UHID&PHONE('.$phone.') 2nd Api count is='.count($result['Leads']);
// //die;
// if(count($result['Leads'])==0){
// //Call API-4
 // $url ='https://api-in21.leadsquared.com/v2/ProspectActivity.svc/CreateCustom?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf';

// $leadDataFour=$leadData;
// $leadDet=$leadDataFour['LeadDetails'];
// unset($leadDet[0]);
// $leadDet = array_values($leadDet); 
// $leadDataFour['LeadDetails']=$leadDet;
// $leadDataFour=json_encode($leadDataFour);
 
 // $results = callApi($url,$leadDataFour,1);

// }
// else{

// $leadFound=1;
// for($i=0;$i<count($result['Leads']);$i++){
// $name=$result['Leads'][$i]['LeadPropertyList'][26]['Value'];

// if($name==$leadData['LeadDetails'][1]['Value']){
// $leed=$i;
// $leadFound=0;
// }
// }

// if($leadFound==0){
// //Call API-3
// //echo 'Api-3';die;
// $leadDataOne=$leadData;
// $leadDet=$leadDataOne['LeadDetails'];
// unset($leadDet[6]);
// $leadDet = array_values($leadDet); 
// $leadDet[0]['Value']=$result['Leads'][$leed]['LeadPropertyList'][0]['Value'];
// $leadDataOne['LeadDetails']=$leadDet;
// $leadDataOne=json_encode($leadDataOne);
// $url ='https://api-in21.leadsquared.com/v2/ProspectActivity.svc/CreateCustom?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf';
 // $results = callApi($url,$leadDataOne,1);
// }
// else{
// //Call API-5
// //echo 'Api-5';die;
// $leadDataFive=$leadData;
// $leadDet=$leadDataFive['LeadDetails'];
// $leadDet[3]['Attribute']="Mobile";
// unset($leadDet[0]);
// unset($leadDet[6]);
// $leadDet = array_values($leadDet); 
// $leadDataFive['LeadDetails']=$leadDet;
// $leadDataFive=json_encode($leadDataFive);

// $url ='https://api-in21.leadsquared.com/v2/ProspectActivity.svc/CreateCustom?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf';
 // $results = callApi($url,$leadDataFive,1);
// }
// }
// }

// $result=json_decode($results,true);
// $resultAll["success"] = true;
// if($result==null||$result=="null"){
// $result=[];
// }
        // $resultAll['data'] =$result;
 // $resultAll['msg'] ="Lead Created Successfully";
        // outputJSON($resultAll);

    // break;

	// case "testInt10":

    
         // $from=$_GET['from'];
// $entityBody = file_get_contents('php://input');
 // if($from=="PHONE")
     // $url ='https://api-in21.leadsquared.com/v2/LeadManagement.svc/RetrieveLeadByPhoneNumber?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf&phone=7300219118&searchByOtherField=true';
 // else if($from=="UHID")
 // $url ='https://api-in21.leadsquared.com/v2/LeadManagement.svc/Leads/Retrieve/BySearchParameter?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf';

 // $client = curl_init($url);
// if($from=="PHONE")
 // curl_setopt($client, CURLOPT_GET, true);
// else
// curl_setopt($client, CURLOPT_POST, true);
 // curl_setopt($client, CURLOPT_SSL_VERIFYPEER, false);
 // curl_setopt($client,CURLOPT_RETURNTRANSFER,false);
 // curl_setopt($client, CURLOPT_HTTPHEADER, $headers);
// if($from!="PHONE"){

 // curl_setopt($client, CURLOPT_POSTFIELDS, $entityBody);
// }
 // $response = curl_exec($client);

 // $result = json_decode($response);
 // if ($response === FALSE) {
        // die('Problem occurred: ' . curl_error($client));
    // }
// print_r($result);
// die;
 // $result = json_decode($response);

// break;
	// case "testInt1":
// $from=$_GET['from'];
// $entityBody = file_get_contents('php://input');

  // define("GOOGLE_API_KEY", "AIzaSyC8LnqY6kl_sx27tGOZ_Q92L0id7I13Kyg");
    // define("GOOGLE_GCM_URL", "https://android.googleapis.com/gcm/send");


    // $headers = array(
        // 'Authorization: key=' . GOOGLE_API_KEY,
        // 'Content-Type: application/json'
    // );
// if($from=="PHONE")
 // $url = "https://api-in21.leadsquared.com/v2/LeadManagement.svc/RetrieveLeadByPhoneNumber?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf&phone=9845369852&searchByOtherField=true";
 // else if($from=="UHID")
// $url = "https://api-in21.leadsquared.com/v2/LeadManagement.svc/Leads/Retrieve/BySearchParameter?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf";
 // else
 // $url ='https://api-in21.leadsquared.com/v2/ProspectActivity.svc/CreateCustom?accessKey=u$rdef4c6e7ae22261b7ccf92cb1fb0cbff&secretKey=3a9cc5c23c8fb445fedc834e0db50a6a1cfce6bf';

 // $client = curl_init($url);
// if($from=="PHONE")
 // curl_setopt($client, CURLOPT_GET, true);
// else
// curl_setopt($client, CURLOPT_POST, true);
 // curl_setopt($client, CURLOPT_SSL_VERIFYPEER, false);
 // curl_setopt($client,CURLOPT_RETURNTRANSFER,false);
 // curl_setopt($client, CURLOPT_HTTPHEADER, $headers);
// if($from!="PHONE")
 // curl_setopt($client, CURLOPT_POSTFIELDS, $entityBody);
 // $response = curl_exec($client);
  // /*  $ch = curl_init();
    // curl_setopt($ch, CURLOPT_URL, GOOGLE_GCM_URL);
    // curl_setopt($ch, CURLOPT_POST, true);
    // curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);
    // curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    // curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
    // curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($fields));

    // $result = curl_exec($ch);
    // if ($result === FALSE) {
        // die('Problem occurred: ' . curl_error($ch));
    // }

    // curl_close($ch);*/
 // $result = json_decode($response);
 // if ($response === FALSE) {
        // die('Problem occurred: ' . curl_error($client));
    // }
// print_r($result);
// die;
 // $result = json_decode($response);


// break;
    case "save/trackloc1":
		$data1 = json_decode($_POST['data'], true);
		$TrcLocs=$data1[0]['TrackLoction'];
		$sfCode=$TrcLocs['SF_code'];
		$TLocs=$TrcLocs['TLocations'];
		$sql = "select sf_emp_id,Employee_Id from Mas_Salesforce where Sf_Code='$sfCode'";
        $sf = performQuery($sql);
        $empid = $sf[0]['sf_emp_id'];
        $employeeid = $sf[0]['Employee_Id'];
		for($ik=0;$ik<count($TLocs);$ik++){
        	$lng = $TLocs[$ik]['Longitude'];
        	$lat = $TLocs[$ik]['Latitude'];
			
        	$address = getaddress($lat, $lng);
        	$sql = "insert into tbTrackLoction(SF_code,Emp_Id,Employee_Id,DtTm,Lat,Lon,Addr,Auc,deg,DvcID) select '$sfCode','$empid','$employeeid','" . $TLocs[$ik]['Time'] . "','$lat','$lng','','" . str_replace("'", "", $TLocs[$ik]['Accuracy']) . "','" . str_replace("'", "", $TLocs[$ik]['Bearing']) . "','" . str_replace("'", "", $TrcLocs['DvcID']) . "'";
			
        	performQuery($sql);
		}
        break;
}

?>