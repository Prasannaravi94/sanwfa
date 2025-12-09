<?php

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
?>


