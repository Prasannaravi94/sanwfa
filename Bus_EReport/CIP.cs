using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using DBase_EReport;
using System.Text;
using System.Configuration;

namespace Bus_EReport
{
    public class CIP
    {
        private string strQry = string.Empty;

        public int DeActivate(string id)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_CIP " +
                            " SET ActiveFlg=1 , " +
                            " Deactivated_Date = getdate() " +
                            " WHERE id = '" + id + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public DataSet FetchCIPName(string sfCode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = "  SELECT '---Select---' as name " +
                        "  UNION " +
                     " SELECT name  " +
                    "  FROM  Mas_CIP where division_Code = '" + div_code + "' and sf_code='" + sfCode + "' AND ActiveFlg='0' ";
            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }
        public DataSet Missed_List_MRcip_cnt(string div_code, string sf_code, int cmon, int cyear, DateTime dtcurrent)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;
            string swhere = string.Empty;


            //  strQry = " EXEC Missed_CIP_List '" + div_code + "', '" + sf_code + "', '" + cmon + "', '" + cyear + "', '" + dtcurrent + "'  ";
            strQry = " EXEC Missed_CIP_List_count '" + div_code + "', '" + sf_code + "', '" + cmon + "', '" + cyear + "', '" + dtcurrent + "'  ";




            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public DataSet getciprecord(string sfCode, string div_code, string name, string qualcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = "  select id,a.sf_code,name,Territory_Name,b.Hospital_Name,Qua_Name,Doc_Quacode,(IsNull([Address1],'')+','+IsNull([Address2],'')+',' " +
                     "+ IsNull([Address3],''))as Address from mas_cip a,Mas_Hospital b  where a.sf_code = '" + sfCode + "' and name = '" + name + "' " +
                     "and CHARINDEX(',' + cast(b.Hospital_Code as varchar) + ',', ',' + replace(a.Hospital_Code, ',', ','))> 0 and a.division_code = '" + div_code + "' " +
                     "and ActiveFlg = '0' and Doc_QuaCode = '" + qualcode + "'";
            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }
        public DataSet getListedCipdeativate_MR(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
                     "from DCRMain_Trans a, DCRDetail_Cip_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
                     "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
                     "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +
                     "select id,name,Qua_Name,(STUFF((SELECT ', ' + CAST(m.territory_name AS VARCHAR(10)) [text()] " +
                     "FROM Mas_Hospital a,Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and " +
                     "a.sf_code=m.sf_code and CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ',' +  " +
                     "replace(tt.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) .value('.','NVARCHAR(MAX)'),1,2,' ')) " +
                     "Territory_Name,Mobile,Type,dte from Mas_CIP tt left join #ddt1  d  " +
                     "on d.Trans_Detail_Info_Code=tt.id where Sf_Code='" + sfcode + "' and ActiveFlg='0' " +
                     "select * from #ddt1 drop table #ddt1   ";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getListedCipdeativate_MR1(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
                     "from DCRMain_Trans a, DCRDetail_Cip_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
                     "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
                     "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +
                     "select id,name,Qua_Name,(STUFF((SELECT ', ' + CAST(m.territory_name AS VARCHAR(10)) [text()] " +
                     "FROM Mas_Hospital a,Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and " +
                     "a.sf_code=m.sf_code and CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ',' +  " +
                     "replace(tt.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) .value('.','NVARCHAR(MAX)'),1,2,' ')) " +
                     "Territory_Name,Mobile,Hospital_Name,Type,dte from Mas_CIP tt left join #ddt1  d  " +
                     "on d.Trans_Detail_Info_Code=tt.id where Sf_Code='" + sfcode + "' and ActiveFlg='0' " +
                     "select * from #ddt1 drop table #ddt1   ";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getListedCipReativate_MR(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "select id,name,Designation_Name,Qua_Name,Deactivated_Date,(STUFF((SELECT ', ' + CAST(m.territory_name AS VARCHAR(10)) [text()]  " +
                     "FROM Mas_Hospital a,Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and  " +
                     "a.sf_code=m.sf_code and CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ',' +  " +
                     "replace(Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) .value('.','NVARCHAR(MAX)'),1,2,' ')) " +
                     "Territory_Name from Mas_CIP where ActiveFlg='1' and sf_code='" + sfcode + "'";

            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public int ReActivate(string id, string div_code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_CIP " +
                            " SET ActiveFlg=0 , " +
                            " Deactivated_Date = NULL " +
                            " WHERE id = '" + id + "' and division_code = '" + div_code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public int ReActivateDesig(int id)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_CIP_Designation " +
                            " SET ActiveFlg=0 ," +
                            " LastUpdate = getdate() " +
                            " WHERE id = '" + id + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public int ReActivateDepart(int id)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_CIP_Department " +
                            " SET Active_Flag=0 ," +
                            " Lastupdate_Date = getdate() " +
                            " WHERE Cip_Department_Code = '" + id + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public int DeActivate_CIP_Div(string id, int iflag, string div_code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_CIP " +
                            " SET ActiveFlg = '" + iflag + "' , " +
                            " Deactivated_Date = getdate() " +
                            " WHERE id = '" + id + "' and Division_code='" + div_code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public DataSet getListedCIP(string sfcode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id,name,Doc_Quacode,Desig_code,Territory_Code,Cls_code,Depart_code,Mobile,Email_Work,Hospital_Code FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getListedCIP_Name(string sfcode, string div_code, string name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id,name,Doc_Quacode,Desig_code,Territory_Code,Cls_code,Depart_code,Mobile,Email_Work,Hospital_Code FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0 and name='" + name + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getListedCIP_Qual(string sfcode, string div_code, string Qualification)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id,name,Doc_Quacode,Desig_code,Territory_Code,Cls_code,Depart_code,Mobile,Email_Work,Hospital_Code FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0 and Doc_QuaCode='" + Qualification + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getListedCIP_Terr(string sfcode, string div_code, string Terr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id,name,Doc_Quacode,Desig_code,Territory_Code,Cls_code,Depart_code,Mobile,Email_Work,Hospital_Code FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0 and Territory_Code='" + Terr_code + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getListedCIP_Desig(string sfcode, string div_code, string desig_name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id,name,Doc_Quacode,Desig_code,Territory_Code,Cls_code,Depart_code,Mobile,Email_Work,Hospital_Code FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0 and Designation_Name='" + desig_name + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getListedCIP_Class(string sfcode, string div_code, string type)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id,name,Doc_Quacode,Desig_code,Territory_Code,Cls_code,Depart_code,Mobile,Email_Work,Hospital_Code FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0 and Type='" + type + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getListedCIP_Department(string sfcode, string div_code, string department)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id,name,Doc_Quacode,Desig_code,Territory_Code,Cls_code,Depart_code,Mobile,Email_Work,Hospital_Code FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0 and Department_Name='" + department + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet FetchCipQual(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            //int div_code = -1;

            DataSet dsTerr = null;

            //strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
            //div_code = db_ER.Exec_Scalar(strQry);

            strQry = " SELECT 0 as  Doc_QuaCode,'---Select---' as Qua_Name " +
                         " UNION " +
                     " SELECT Doc_QuaCode,Qua_Name " +
                     " FROM  mas_cip where sf_code = '" + sf_code + "' AND ActiveFlg=0 ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }


        public DataSet getListedCIP_New(string sfcode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id,name,Doc_Quacode,Desig_code,Territory_Code,Cls_code,Depart_code,Mobile,Email_Work,Pincode,Address1,LeadStage_code,Branch_code,Tariff_code,LeadType_code,LeadSource_code,Category_Id,Gender,Hospital_Code  FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }

        public DataSet getListedCIP_Name_New(string sfcode, string div_code, string name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id,name,Doc_Quacode,Desig_code,Territory_Code,Cls_code,Depart_code,Mobile,Email_Work,Pincode,Address1,LeadStage_code,Branch_code,Tariff_code,LeadType_code,LeadSource_code,Category_Id,Gender,Hospital_Code FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0 and name='" + name + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getListedCIP_Qual_New(string sfcode, string div_code, string Qualification)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id, name, Doc_Quacode, Desig_code, Territory_Code, Cls_code, Depart_code, Mobile, Email_Work, Pincode, Address1, LeadStage_code, Branch_code, Tariff_code, LeadType_code, LeadSource_code, Category_Id, Gender, Hospital_Code  FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0 and Doc_QuaCode='" + Qualification + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getListedCIP_Terr_New(string sfcode, string div_code, string Terr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id,name,Doc_Quacode,Desig_code,Territory_Code,Cls_code,Depart_code,Mobile,Email_Work,Pincode,Address1,LeadStage_code,Branch_code,Tariff_code,LeadType_code,LeadSource_code,Category_Id,Gender,Hospital_Code  FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0 and Territory_Code='" + Terr_code + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getListedCIP_Desig_New(string sfcode, string div_code, string desig_name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id,name,Doc_Quacode,Desig_code,Territory_Code,Cls_code,Depart_code,Mobile,Email_Work,Pincode,Address1,LeadStage_code,Branch_code,Tariff_code,LeadType_code,LeadSource_code,Category_Id,Gender,Hospital_Code FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0 and Designation_Name='" + desig_name + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getListedCIP_Class_New(string sfcode, string div_code, string type)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id,name,Doc_Quacode,Desig_code,Territory_Code,Cls_code,Depart_code,Mobile,Email_Work,Pincode,Address1,LeadStage_code,Branch_code,Tariff_code,LeadType_code,LeadSource_code,Category_Id,Gender,Hospital_Code  FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0 and Type='" + type + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getListedCIP_Department_New(string sfcode, string div_code, string department)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id,name,Doc_Quacode,Desig_code,Territory_Code,Cls_code,Depart_code,Mobile,Email_Work,Pincode,Address1,LeadStage_code,Branch_code,Tariff_code,LeadType_code,LeadSource_code,Category_Id,Gender,Hospital_Code FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0 and Department_Name='" + department + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }

        public DataSet getListedCIP_Branch(string sfcode, string div_code, string branch)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id,name,Doc_Quacode,Desig_code,Territory_Code,Cls_code,Depart_code,Mobile,Email_Work,Pincode,Address1,LeadStage_code,Branch_code,Tariff_code,LeadType_code,LeadSource_code,Category_Id,Gender,Hospital_Code  FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0 and Branch_Name='" + branch + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }

        public DataSet getListedCIP_Laed(string sfcode, string div_code, string lead)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT id,name,Doc_Quacode,Desig_code,Territory_Code,Cls_code,Depart_code,Mobile,Email_Work,Pincode,Address1,LeadStage_code,Branch_code,Tariff_code,LeadType_code,LeadSource_code,Category_Id,Gender,Hospital_Code FROM Mas_CIP " +
                     "WHERE Sf_Code =  '" + sfcode + "' and Division_Code = '" + div_code + "' AND ActiveFlg = 0 and LeadStage_Name='" + lead + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getCip_Terr_Catg_Spec_Class_Qual_New(string CIP_id, string sf_code, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsProCat = null;

            strQry = " SELECT id,Territory_Code,Doc_QuaCode,Desig_code,Cls_code,Depart_code,LeadStage_code,Branch_code,Tariff_code,LeadType_code,LeadSource_code,Category_Id,Gender FROM  Mas_CIP " +
                     " WHERE id='" + CIP_id + "' and  sf_Code= '" + sf_code + "' and Division_Code = '" + div_code + "' ";
            try
            {
                dsProCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsProCat;
        }
        public DataSet FetchApplicableTariff_New(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            int div_code = -1;
            DataSet dsTerr = null;
            strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
            div_code = db_ER.Exec_Scalar(strQry);

            strQry = " SELECT 0 as ApplicableTariff_Id, '---Select---' ApplicableTariff_Name " +
                         " UNION " +
                     " SELECT ApplicableTariff_Id,ApplicableTariff_Name " +
                     " FROM  Mas_CIP_ApplicableTariff where division_Code = '" + div_code + "' AND Active_flag=0  ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public DataSet FetchCIPCategory_New(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            int div_code = -1;
            DataSet dsTerr = null;
            strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
            div_code = db_ER.Exec_Scalar(strQry);

            strQry = " SELECT 0 as Category_Id, '---Select---' Category_Name " +
                         " UNION " +
                     " SELECT Category_Id,Category_Name " +
                     " FROM  Mas_CIP_Category where division_Code = '" + div_code + "' AND Active_flag=0  ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public DataSet FetchLeadType_New(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            int div_code = -1;
            DataSet dsTerr = null;
            strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
            div_code = db_ER.Exec_Scalar(strQry);

            strQry = " SELECT 0 as LeadType_Id, '---Select---' LeadType_Name " +
                         " UNION " +
                     " SELECT LeadType_Id,LeadType_Name " +
                     " FROM  Mas_CIP_LeadType where division_Code = '" + div_code + "' AND Active_flag=0  ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public DataSet FetchLeadSource_New(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            int div_code = -1;
            DataSet dsTerr = null;
            strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
            div_code = db_ER.Exec_Scalar(strQry);

            strQry = " SELECT 0 as LeadSource_Id, '---Select---' LeadSource_Name " +
                         " UNION " +
                     " SELECT LeadSource_Id,LeadSource_Name " +
                     " FROM  Mas_CIP_LeadSource where division_Code = '" + div_code + "' AND Active_flag=0  ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public DataSet FetchLeadStage_New(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            int div_code = -1;
            DataSet dsTerr = null;
            strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
            div_code = db_ER.Exec_Scalar(strQry);

            strQry = " SELECT 0 as LeadStage_Id, '---Select---' LeadStage_Name " +
                         " UNION " +
                     " SELECT LeadStage_Id,LeadStage_Name " +
                     " FROM  Mas_CIP_LeadStage where division_Code = '" + div_code + "' AND Active_flag=0  ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }

        public DataSet FetchBranch_New(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            int div_code = -1;
            DataSet dsTerr = null;
            strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
            div_code = db_ER.Exec_Scalar(strQry);

            strQry = " SELECT 0 as LeadBranch_Id, '---Select---' LeadBranch_Name " +
                         " UNION " +
                     " SELECT LeadBranch_Id,LeadBranch_Name " +
                     " FROM  Mas_CIP_Branch where division_Code = '" + div_code + "' AND Active_flag=0  ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        //sorting for getCIPDesignationlist_DataTable
        public DataTable getCIPDesignationlist_DataTable(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtDocCat = null;

            strQry = "SELECT id,name,Short_name FROM  Mas_CIP_Designation " +
                      "WHERE ActiveFlg=0 AND Division_Code= '" + divcode + "' ORDER BY CIP_slno";
            try
            {
                dtDocCat = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dtDocCat;
        }
        public DataTable getCIPDepartmentlist_DataTable(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtDocCat = null;

            strQry = "SELECT Cip_Department_Code,Cip_Department_Name,Cip_Depart_Shortname FROM  Mas_CIP_Department " +
                      "WHERE Active_Flag=0 AND Division_Code= '" + divcode + "' ORDER BY CIP_Slno";
            try
            {
                dtDocCat = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dtDocCat;
        }
        public DataTable getCIPDetail_DataTable(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtDocCat = null;

            strQry = "SELECT id,name,Territory_Name,Hospital_Name,Qua_Name FROM  Mas_CIP " +
                      "WHERE ActiveFlg=0 AND Division_Code= '" + divcode + "' order by id desc";
            try
            {
                dtDocCat = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dtDocCat;
        }
        public DataSet getDesigCip_Re(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT id,Short_name,name FROM  Mas_CIP_Designation " +
                     " WHERE ActiveFlg=1 AND Division_Code= '" + divcode + "' " +
                     " ORDER BY CIP_slno";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public DataSet getDepartCip_Re(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT Cip_Department_Code,Cip_Depart_Shortname,Cip_Department_Name FROM  Mas_CIP_Department " +
                     " WHERE Active_Flag=1 AND Division_Code= '" + divcode + "'" +
                     " ORDER BY CIP_Slno";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public int RecordDelete(int id)
        {
            int iReturn = -1;
            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "DELETE FROM  Mas_CIP_Designation WHERE id = '" + id + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;

        }
        public int RecordDelete_depart(int id)
        {
            int iReturn = -1;
            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "DELETE FROM  Mas_CIP_Department WHERE Cip_Department_Code = '" + id + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;

        }
        public int DeActivate_Depart(int id)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_CIP_Department " +
                            " SET Active_Flag=1 ," +
                            " Lastupdate_Date = getdate() " +
                            " WHERE Cip_Department_Code = '" + id + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public int DeActivate(int id)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_CIP_Designation " +
                            " SET ActiveFlg=1 ," +
                            " LastUpdate = getdate() " +
                            " WHERE id = '" + id + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }

        public int Update_DesigCipSno(string id, string Sno)
        {
            int iReturn = -1;
            //if (!RecordExist(Product_Cat_Code, Product_Cat_SName))
            //{
            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_CIP_Designation " +
                         " SET CIP_slno = '" + Sno + "', " +
                         " LastUpdate = getdate() " +
                         " WHERE id = '" + id + "'";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public int Update_DepartCipSno(string id, string Sno)
        {
            int iReturn = -1;
            //if (!RecordExist(Product_Cat_Code, Product_Cat_SName))
            //{
            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_CIP_Department " +
                         " SET CIP_Slno = '" + Sno + "', " +
                         " Lastupdate_Date = getdate() " +
                         " WHERE Cip_Department_Code = '" + id + "'";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }

        public DataSet getCipDesig(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " select id,Short_name,name, " +
                      " (select count(d.Desig_code) from Mas_CIP d where d.Desig_code = cast(s.id as varchar) and ActiveFlg=0) as desig_Count from  " +
                      " Mas_CIP_Designation s where ActiveFlg='0' and division_code='" + divcode + "' order by CIP_Slno";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public DataSet getCipDepart(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = "select Cip_Department_Code,Cip_Depart_Shortname,Cip_Department_Name, " +
                     "(select count(d.Depart_code) from Mas_CIP d where d.Depart_code = cast(s.Cip_Department_Code as varchar) and ActiveFlg=0) as dept_Count from Mas_CIP_Department s " +
                     "where Active_Flag='0' and division_code='" + divcode + "' order by CIP_Slno";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public bool RecordExist(string Desig_CIP_SName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(id) FROM Mas_CIP_Designation WHERE Short_name='" + Desig_CIP_SName + "'AND division_code='" + divcode + "' ";
                int iRecordExist = db.Exec_Scalar(strQry);

                if (iRecordExist > 0)
                    bRecordExist = true;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return bRecordExist;
        }
        public bool sRecordExist(string DesigCipName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(id) FROM Mas_CIP_Designation WHERE name='" + DesigCipName + "'AND Division_Code='" + divcode + "' ";
                int iRecordExist = db.Exec_Scalar(strQry);

                if (iRecordExist > 0)
                    bRecordExist = true;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return bRecordExist;
        }
        public bool RecordExistDepart(string Depart_CIP_SName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Cip_Department_Code) FROM Mas_CIP_Department WHERE Cip_Depart_Shortname='" + Depart_CIP_SName + "'AND division_code='" + divcode + "' ";
                int iRecordExist = db.Exec_Scalar(strQry);

                if (iRecordExist > 0)
                    bRecordExist = true;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return bRecordExist;
        }
        public bool sRecordExistDepart(string DepartCipName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Cip_Department_Code) FROM Mas_CIP_Department WHERE Cip_Department_Name='" + DepartCipName + "'AND Division_Code='" + divcode + "' ";
                int iRecordExist = db.Exec_Scalar(strQry);

                if (iRecordExist > 0)
                    bRecordExist = true;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return bRecordExist;
        }

        public int RecordAdd(string divcode, string Desig_CIP_SName, string DesigCipName, string type)
        {
            int iReturn = -1;
            if (!RecordExist(Desig_CIP_SName, divcode))
            {
                if (!sRecordExist(DesigCipName, divcode))
                {
                    try
                    {
                        DB_EReporting db = new DB_EReporting();
                        strQry = "SELECT isnull(max(id)+1,'1') id from Mas_CIP_Designation ";
                        int id = db.Exec_Scalar(strQry);

                        strQry = "INSERT INTO Mas_CIP_Designation(id,Division_Code,Short_name,name,ActiveFlg,Created_Date,LastUpdate,type)" +
                                 "values('" + id + "','" + divcode + "','" + Desig_CIP_SName + "', '" + DesigCipName + "',0,getdate(),getdate(),'" + type + "')";


                        iReturn = db.ExecQry(strQry);
                    }
                    catch (Exception ex)
                    {
                        throw ex;
                    }
                }
                else
                {
                    iReturn = -2;
                }
            }
            else
            {
                iReturn = -3;
            }
            return iReturn;
        }
        public int RecordAddDepart(string divcode, string Depart_CIP_SName, string DepartCipName, string Type)
        {
            int iReturn = -1;
            if (!RecordExistDepart(Depart_CIP_SName, divcode))
            {
                if (!sRecordExistDepart(DepartCipName, divcode))
                {
                    try
                    {
                        DB_EReporting db = new DB_EReporting();
                        strQry = "SELECT isnull(max(Cip_Department_Code)+1,'1') Cip_Department_Code from Mas_CIP_Department ";
                        int Cip_Department_Code = db.Exec_Scalar(strQry);

                        strQry = "INSERT INTO Mas_CIP_Department(Cip_Department_Code,Division_Code,Cip_Depart_Shortname,Cip_Department_Name,Active_Flag,Created_Date,Lastupdate_Date,Type)" +
                                 "values('" + Cip_Department_Code + "','" + divcode + "','" + Depart_CIP_SName + "', '" + DepartCipName + "',0,getdate(),getdate(),'" + Type + "')";


                        iReturn = db.ExecQry(strQry);
                    }
                    catch (Exception ex)
                    {
                        throw ex;
                    }
                }
                else
                {
                    iReturn = -2;
                }
            }
            else
            {
                iReturn = -3;
            }
            return iReturn;
        }
        public DataSet FetchHospital(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            int div_code = -1;

            DataSet dsTerr = null;

            strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
            div_code = db_ER.Exec_Scalar(strQry);

            strQry = " SELECT 0 as Hospital_code, '---Select---' Hospital_Name " +
                         " UNION " +
                     " SELECT Hospital_code,Hospital_Name " +
                     " FROM  Mas_CIP where division_Code = '" + div_code + "' AND ActiveFlg=0 ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public DataSet FetchDepartment(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            int div_code = -1;

            DataSet dsTerr = null;

            strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
            div_code = db_ER.Exec_Scalar(strQry);

            strQry = " SELECT 0 as  Cip_Department_Code,'---Select---' as Cip_Department_Name " +
                         " UNION " +
                     " SELECT Cip_Department_Code,Cip_Department_Name " +
                     " FROM  Mas_CIP_Department where division_Code = '" + div_code + "' AND Active_Flag=0 ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public DataSet FetchDesignation(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            int div_code = -1;
            DataSet dsTerr = null;
            strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
            div_code = db_ER.Exec_Scalar(strQry);

            strQry = " SELECT 0 as  id,'---Select---' as name UNION " +
                     " SELECT id,name FROM  Mas_CIP_Designation where division_Code = '" + div_code + "' AND ActiveFlg=0 ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public bool RecordExist(int Designation_Code, string Designation_Short_Name, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(id) FROM Mas_CIP_Designation WHERE Short_name = '" + Designation_Short_Name + "' AND id!='" + Designation_Code + "' AND Division_Code='" + divcode + "'";

                int iRecordExist = db.Exec_Scalar(strQry);

                if (iRecordExist > 0)
                    bRecordExist = true;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return bRecordExist;
        }
        public bool sRecordExist(int Designation_Code, string Designation_Name, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(id) FROM Mas_CIP_Designation WHERE name = '" + Designation_Name + "' AND id!='" + Designation_Code + "'AND division_code='" + divcode + "'";

                int iRecordExist = db.Exec_Scalar(strQry);

                if (iRecordExist > 0)
                    bRecordExist = true;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return bRecordExist;
        }
        public bool RecordExistDepart(int Depart_Code, string Depart_Short_Name, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Cip_Department_Code) FROM Mas_CIP_Department WHERE Cip_Depart_Shortname = '" + Depart_Short_Name + "' AND Cip_Department_Code!='" + Depart_Code + "' AND Division_Code='" + divcode + "'";

                int iRecordExist = db.Exec_Scalar(strQry);

                if (iRecordExist > 0)
                    bRecordExist = true;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return bRecordExist;
        }
        public bool sRecordExistDepart(int Depart_Code, string Depart_Name, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Cip_Department_Code) FROM Mas_CIP_Department WHERE Cip_Department_Name = '" + Depart_Name + "' AND Cip_Department_Code!='" + Depart_Code + "'AND division_code='" + divcode + "'";

                int iRecordExist = db.Exec_Scalar(strQry);

                if (iRecordExist > 0)
                    bRecordExist = true;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return bRecordExist;
        }
        public int RecordUpdate(int DesigCIPCode, string Desig_CIP_SName, string DesigCipName, string divcode)
        {
            int iReturn = -1;
            if (!RecordExist(DesigCIPCode, Desig_CIP_SName, divcode))
            {
                if (!sRecordExist(DesigCIPCode, Desig_CIP_SName, divcode))
                {
                    try
                    {
                        DB_EReporting db = new DB_EReporting();


                        strQry = "UPDATE Mas_CIP_Designation " +
                                 " SET Short_name = '" + Desig_CIP_SName + "', " +
                                 " name = '" + DesigCipName + "' ," +
                                 " LastUpdate = getdate() " +
                                 " WHERE id = '" + DesigCIPCode + "'";

                        iReturn = db.ExecQry(strQry);
                    }
                    catch (Exception ex)
                    {
                        throw ex;
                    }
                }
                else
                {
                    iReturn = -2;
                }
            }
            else
            {
                iReturn = -3;
            }
            return iReturn;
        }
        public int RecordUpdatenew(int DesigCIPCode, string Desig_CIP_SName, string DesigCipName, string divcode, string type)
        {
            int iReturn = -1;
            if (!RecordExist(DesigCIPCode, Desig_CIP_SName, divcode))
            {
                if (!sRecordExist(DesigCIPCode, Desig_CIP_SName, divcode))
                {
                    try
                    {
                        DB_EReporting db = new DB_EReporting();


                        strQry = "UPDATE Mas_CIP_Designation " +
                                 " SET Short_name = '" + Desig_CIP_SName + "', " +
                                 " name = '" + DesigCipName + "' ," +
                                 " LastUpdate = getdate(),Type='" + type + "' " +
                                 " WHERE id = '" + DesigCIPCode + "'";

                        iReturn = db.ExecQry(strQry);
                    }
                    catch (Exception ex)
                    {
                        throw ex;
                    }
                }
                else
                {
                    iReturn = -2;
                }
            }
            else
            {
                iReturn = -3;
            }
            return iReturn;
        }
        public int RecordUpdateDepartnew(int DepartCIPCode, string Depart_CIP_SName, string DepartCipName, string divcode, string type)
        {
            int iReturn = -1;
            if (!RecordExistDepart(DepartCIPCode, Depart_CIP_SName, divcode))
            {
                if (!sRecordExistDepart(DepartCIPCode, Depart_CIP_SName, divcode))
                {
                    try
                    {
                        DB_EReporting db = new DB_EReporting();


                        strQry = "UPDATE Mas_CIP_Department " +
                                 " SET Cip_Depart_Shortname = '" + Depart_CIP_SName + "', " +
                                 " Cip_Department_Name = '" + DepartCipName + "' ," +
                                 " Lastupdate_Date = getdate(),Type='" + type + "' " +
                                 " WHERE Cip_Department_Code = '" + DepartCIPCode + "'";

                        iReturn = db.ExecQry(strQry);
                    }
                    catch (Exception ex)
                    {
                        throw ex;
                    }
                }
                else
                {
                    iReturn = -2;
                }
            }
            else
            {
                iReturn = -3;
            }
            return iReturn;
        }
        public int RecordUpdateDepart(int DepartCIPCode, string Depart_CIP_SName, string DepartCipName, string divcode)
        {
            int iReturn = -1;
            if (!RecordExistDepart(DepartCIPCode, Depart_CIP_SName, divcode))
            {
                if (!sRecordExistDepart(DepartCIPCode, Depart_CIP_SName, divcode))
                {
                    try
                    {
                        DB_EReporting db = new DB_EReporting();


                        strQry = "UPDATE Mas_CIP_Department " +
                                 " SET Cip_Depart_Shortname = '" + Depart_CIP_SName + "', " +
                                 " Cip_Department_Name = '" + DepartCipName + "' ," +
                                 " Lastupdate_Date = getdate() " +
                                 " WHERE Cip_Department_Code = '" + DepartCIPCode + "'";

                        iReturn = db.ExecQry(strQry);
                    }
                    catch (Exception ex)
                    {
                        throw ex;
                    }
                }
                else
                {
                    iReturn = -2;
                }
            }
            else
            {
                iReturn = -3;
            }
            return iReturn;
        }
        public DataSet FetchClass(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            int div_code = -1;

            DataSet dsTerr = null;

            strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
            div_code = db_ER.Exec_Scalar(strQry);

            strQry = " SELECT 0 as Doc_ClsCode, '---Select---' Doc_ClsName " +
                         " UNION " +
                     " SELECT Doc_ClsCode,Doc_ClsName " +
                     " FROM  Mas_Doc_Class where division_Code = '" + div_code + "' AND doc_cls_activeflag=0 and Type like '%C%'";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public DataSet FetchClassHos(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            int div_code = -1;

            DataSet dsTerr = null;

            strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
            div_code = db_ER.Exec_Scalar(strQry);

            strQry = " SELECT 0 as Doc_ClsCode, '---Select---' Doc_ClsName " +
                         " UNION " +
                     " SELECT Doc_ClsCode,Doc_ClsName " +
                     " FROM  Mas_Doc_Class where division_Code = '" + div_code + "' AND doc_cls_activeflag=0 and Type like '%H%'";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }

        public DataSet getDesigCIP(string divcode, string id)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " select Short_name,name,Type  " +
                     "from Mas_CIP_Designation " +
                     " where id='" + id + "' and division_code='" + divcode + "'";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public DataSet getDepartCIP(string divcode, string id)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " select Cip_Depart_Shortname,Cip_Department_Name,Type  " +
                     "from Mas_CIP_Department " +
                     " where Cip_Department_Code='" + id + "' and division_code='" + divcode + "'";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public DataSet FetchCip_terr(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsTerr = null;

            strQry = " SELECT '0' as Territory_Code,'---Select---' as Territory_Name " +
                         " UNION " +
                     " SELECT Territory_Code,Territory_Name " +
                     " FROM  mas_cip where Sf_Code = '" + sf_code + "' AND ActiveFlg=0 ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public int BulkEdit(string str, string CIP_id)
        {
            int iReturn = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();
                strQry = "UPDATE mas_cip SET " + str + "   Where id='" + CIP_id + "'";
                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public DataSet getCip_Terr_Catg_Spec_Class_Qual(string CIP_id, string sf_code, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsProCat = null;

            strQry = " SELECT id,Territory_Code,Doc_QuaCode,Desig_code,Cls_code,Depart_code  FROM  Mas_CIP " +
                     " WHERE id='" + CIP_id + "' and  sf_Code= '" + sf_code + "' and Division_Code = '" + div_code + "' ";
            try
            {
                dsProCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsProCat;
        }

        public bool RecordExistQual(string Qual_CIP_SName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(id) FROM mas_cip_qualification WHERE name='" + Qual_CIP_SName + "'AND division_code='" + divcode + "' ";
                int iRecordExist = db.Exec_Scalar(strQry);

                if (iRecordExist > 0)
                    bRecordExist = true;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return bRecordExist;
        }
        public bool sRecordExistQual(string QualCipName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(id) FROM Mas_CIP_Qualification WHERE name='" + QualCipName + "'AND Division_Code='" + divcode + "' ";
                int iRecordExist = db.Exec_Scalar(strQry);

                if (iRecordExist > 0)
                    bRecordExist = true;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return bRecordExist;
        }
        public DataSet getCipQual(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = "select id,Qua_short_name,name,  " +
                      "(select count(d.Doc_QuaCode) from Mas_CIP d where d.Doc_QuaCode = cast(s.id as varchar) and ActiveFlg=0) as Qual_Count " +
                      "from Mas_CIP_Qualification s " +
                      "where ActiveFlg='0' and division_code='" + divcode + "' order by CIP_Slno";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public int RecordDeleteQual(int id)
        {
            int iReturn = -1;
            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "DELETE FROM  Mas_CIP_Qualification WHERE id = '" + id + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;

        }
        public int DeActivateQual(int id)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE mas_cip_qualification " +
                            " SET ActiveFlg=1 ," +
                            " Lastupdate = getdate() " +
                            " WHERE id = '" + id + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public int RecordUpdateQual(int QualCIPCode, string Qual_CIP_SName, string QualCipName, string divcode)
        {
            int iReturn = -1;
            if (!RecordExistQual(QualCIPCode, Qual_CIP_SName, divcode))
            {
                if (!sRecordExistQual(QualCIPCode, Qual_CIP_SName, divcode))
                {
                    try
                    {
                        DB_EReporting db = new DB_EReporting();


                        strQry = "UPDATE Mas_CIP_Qualification " +
                                 " SET Qua_short_name = '" + Qual_CIP_SName + "', " +
                                 " name = '" + QualCipName + "'," +
                                 " Lastupdate = getdate() " +
                                 " WHERE id = '" + QualCIPCode + "'";

                        iReturn = db.ExecQry(strQry);
                    }
                    catch (Exception ex)
                    {
                        throw ex;
                    }
                }
                else
                {
                    iReturn = -2;
                }
            }
            else
            {
                iReturn = -3;
            }
            return iReturn;
        }
        public int RecordUpdateQual1(int QualCIPCode, string Qual_CIP_SName, string QualCipName, string divcode)
        {
            int iReturn = -1;
            if (!RecordExistQual(QualCIPCode, Qual_CIP_SName, divcode))
            {
                if (!sRecordExistQual(QualCIPCode, Qual_CIP_SName, divcode))
                {
                    try
                    {
                        DB_EReporting db = new DB_EReporting();


                        strQry = "UPDATE Mas_CIP_Qualification " +
                                 " SET Qua_short_name = '" + Qual_CIP_SName + "', " +
                                 " name = '" + QualCipName + "' ," +
                                 " Lastupdate = getdate() " +
                                 " WHERE id = '" + QualCIPCode + "'";

                        iReturn = db.ExecQry(strQry);
                    }
                    catch (Exception ex)
                    {
                        throw ex;
                    }
                }
                else
                {
                    iReturn = -2;
                }
            }
            else
            {
                iReturn = -3;
            }
            return iReturn;
        }
        public int RecordAddQual(string divcode, string Qual_CIP_SName, string QualCipName)
        {
            int iReturn = -1;
            if (!RecordExistQual(Qual_CIP_SName, divcode))
            {
                if (!sRecordExistQual(QualCipName, divcode))
                {
                    try
                    {
                        DB_EReporting db = new DB_EReporting();
                        strQry = "SELECT isnull(max(id)+1,'1') id from mas_cip_qualification ";
                        int id = db.Exec_Scalar(strQry);

                        strQry = "INSERT INTO mas_cip_qualification(id,Division_Code,Qua_short_name,name,ActiveFlg,Created_Date,Lastupdate)" +
                                 "values('" + id + "','" + divcode + "','" + Qual_CIP_SName + "', '" + QualCipName + "',0,getdate(),getdate())";


                        iReturn = db.ExecQry(strQry);
                    }
                    catch (Exception ex)
                    {
                        throw ex;
                    }
                }
                else
                {
                    iReturn = -2;
                }
            }
            else
            {
                iReturn = -3;
            }
            return iReturn;
        }
        public int Update_QualCipSno(string id, string Sno)
        {
            int iReturn = -1;
            //if (!RecordExist(Product_Cat_Code, Product_Cat_SName))
            //{
            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE mas_cip_qualification " +
                         " SET CIP_Slno = '" + Sno + "', " +
                         " Lastupdate = getdate() " +
                         " WHERE id = '" + id + "'";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public DataSet getQualCip_Re(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT id,Qua_short_name,name FROM  mas_cip_qualification " +
                     " WHERE ActiveFlg=1 AND Division_Code= '" + divcode + "' " +
                     " ORDER BY CIP_Slno";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public int ReActivateQual(int id)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE mas_cip_qualification " +
                            " SET ActiveFlg=0 ," +
                            " Lastupdate = getdate() " +
                            " WHERE id = '" + id + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public DataSet getQualCIP(string divcode, string id)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " select Qua_short_name,name " +
                     "from Mas_CIP_Qualification " +
                     " where id='" + id + "' and division_code='" + divcode + "'";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public bool RecordExistQual(int Qual_Code, string Qual_Short_Name, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(id) FROM Mas_CIP_qualification WHERE Qua_short_name = '" + Qual_Short_Name + "' AND id!='" + Qual_Code + "' AND Division_Code='" + divcode + "'";

                int iRecordExist = db.Exec_Scalar(strQry);

                if (iRecordExist > 0)
                    bRecordExist = true;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return bRecordExist;
        }
        public bool sRecordExistQual(int Qual_Code, string Qual_Name, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(id) FROM Mas_CIP_qualification WHERE name = '" + Qual_Name + "' AND id!='" + Qual_Code + "'AND division_code='" + divcode + "'";

                int iRecordExist = db.Exec_Scalar(strQry);

                if (iRecordExist > 0)
                    bRecordExist = true;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return bRecordExist;
        }
        public DataSet FetchQualification(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            int div_code = -1;

            DataSet dsTerr = null;

            strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
            div_code = db_ER.Exec_Scalar(strQry);

            strQry = " SELECT 0 as  id,'---Select---' as name " +
                         " UNION " +
                     " SELECT id,name " +
                     " FROM  Mas_CIP_Qualification where division_Code = '" + div_code + "' AND ActiveFlg=0 ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public DataSet getCIP_Cls_terr(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT Doc_ClsCode,Doc_ClsSName,Doc_ClsName FROM  Mas_Doc_Class " +
                     " WHERE Doc_Cls_ActiveFlag=0 AND Division_Code= '" + divcode + "' " +
                     " ORDER BY Doc_ClsSNo";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public DataSet getCIPQual(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = "  SELECT id Doc_ClsCode, Qua_short_name Doc_ClsSName, name Doc_ClsName FROM  Mas_CIP_Qualification " +
                     " WHERE ActiveFlg =0 AND Division_Code= '" + divcode + "' " +
                     " ORDER BY 2";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public DataSet getCIPDepart(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT Cip_Department_Code Doc_ClsCode, Cip_Department_Name Doc_ClsName, Cip_Depart_Shortname Doc_ClsSName FROM  Mas_CIP_Department " +
                     " WHERE Active_Flag =0 AND Division_Code= '" + divcode + "' " +
                     " ORDER BY 2";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public DataSet getCIPDesig(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT id Doc_ClsCode, name Doc_ClsName, Short_name Doc_ClsSName FROM  Mas_CIP_Designation " +
                     " WHERE ActiveFlg =0 AND Division_Code= '" + divcode + "' " +
                     " ORDER BY 2";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public int getTerr_Class_Count(string Territory_Code, string cls_code, string sf_code)
        {

            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                //strQry = ";with cte as (SELECT  id,name,t.Hospital_Code,STUFF((SELECT ', ' + CAST(Territory_Code AS VARCHAR(10)) [text()] " +
                //         "FROM Mas_Hospital  WHERE CHARINDEX(',' + cast(Hospital_Code as varchar) + ',', ',' + " +
                //         "replace(t.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) " +
                //         ".value('.','NVARCHAR(MAX)'),1,2,' ') Territory_Code " +
                //         "FROM Mas_CIP t,Mas_Hospital b where t.sf_code='" + sf_code + "' and cls_code='" + cls_code + "' " +
                //         "GROUP BY t.Hospital_Code,id,name) " +
                //         "select count(id) from cte where Territory_Code like '%" + Territory_Code + "%' ";
                //strQry = " ;with cte as(select id,name,a.Hospital_Code,b.Territory_Code from Mas_CIP a,Mas_Hospital b where a.sf_code='" + sf_code + "'  and a.sf_code=b.sf_code and a.cls_code='" + cls_code + "' and " +
                //         " CHARINDEX(',' + cast(b.Hospital_Code as varchar) + ',', ',' + replace(a.Hospital_Code, ',', ',')) > 0 " +
                //         " GROUP BY a.Hospital_Code,id,name,b.Territory_Code) " +
                //         " select count(id)from cte where Territory_Code like '%" + Territory_Code + "%' ";

                strQry = "; with cte as(select DISTINCT id, name, a.Hospital_Code,b.Territory_Code from Mas_CIP a INNER JOIN Mas_Hospital b " +
                       "ON cast(b.Hospital_Code as varchar) = replace(a.Hospital_Code, ',', '')  AND a.sf_code = b.sf_code WHERE " +
                       "a.sf_code ='" + sf_code + "' AND    a.cls_code ='" + cls_code + "' and Hospital_Active_Flag = 0 AND ActiveFlg = 0 " +
                       "GROUP BY a.Hospital_Code,id,name,b.Territory_Code) " +
                       "select count(id)from cte where Territory_Code like '%" + Territory_Code + "%'";



                iReturn = db.Exec_Scalar(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public int getTerr_Qual_Count(string Territory_Code, string Qua_code, string sf_code)
        {

            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();
                //strQry = ";with cte as (SELECT  id,name,t.Hospital_Code,STUFF((SELECT ', ' + CAST(Territory_Code AS VARCHAR(10)) [text()] " +
                //         "FROM Mas_Hospital  WHERE CHARINDEX(',' + cast(Hospital_Code as varchar) + ',', ',' + " +
                //         "replace(t.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) " +
                //         ".value('.','NVARCHAR(MAX)'),1,2,' ') Territory_Code " +
                //         "FROM Mas_CIP t,Mas_Hospital b where t.sf_code='" + sf_code + "' and Doc_QuaCode='" + Qua_code + "' " +
                //         "GROUP BY t.Hospital_Code,id,name) " +
                //         "select count(id) from cte where Territory_Code like '%" + Territory_Code + "%' ";

                strQry = ";with cte as(select id,name,a.Hospital_Code,b.Territory_Code from Mas_CIP a,Mas_Hospital b where a.sf_code='" + sf_code + "'  and a.sf_code=b.sf_code and a.Doc_QuaCode='" + Qua_code + "' and " +
                         " CHARINDEX(',' + cast(b.Hospital_Code as varchar) + ',', ',' + replace(a.Hospital_Code, ',', ',')) > 0 " +
                         " GROUP BY a.Hospital_Code,id,name,b.Territory_Code) " +
                         " select count(id)from cte where Territory_Code like '%" + Territory_Code + "%'";

                iReturn = db.Exec_Scalar(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public int getTerr_Depart_Count(string Territory_Code, string Depart, string sf_code)
        {

            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();
                //strQry = ";with cte as (SELECT  id,name,t.Hospital_Code,STUFF((SELECT ', ' + CAST(Territory_Code AS VARCHAR(10)) [text()] " +
                //         "FROM Mas_Hospital  WHERE CHARINDEX(',' + cast(Hospital_Code as varchar) + ',', ',' + " +
                //         "replace(t.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) " +
                //         ".value('.','NVARCHAR(MAX)'),1,2,' ') Territory_Code " +
                //         "FROM Mas_CIP t,Mas_Hospital b where t.sf_code='" + sf_code + "' and Depart_code='" + Depart + "' " +
                //         "GROUP BY t.Hospital_Code,id,name) " +
                //         "select count(id) from cte where Territory_Code like '%" + Territory_Code + "%'";
                strQry = ";with cte as(select id,name,a.Hospital_Code,b.Territory_Code from Mas_CIP a,Mas_Hospital b where a.sf_code='" + sf_code + "'  and a.sf_code=b.sf_code and a.Depart_code='" + Depart + "' and " +
                        " CHARINDEX(',' + cast(b.Hospital_Code as varchar) + ',', ',' + replace(a.Hospital_Code, ',', ',')) > 0 " +
                        " GROUP BY a.Hospital_Code,id,name,b.Territory_Code) " +
                        " select count(id)from cte where Territory_Code like '%" + Territory_Code + "%'";

                iReturn = db.Exec_Scalar(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }

        public int getTerr_Desig_Count(string Territory_Code, string Desig, string sf_code)
        {

            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();
                //strQry = ";with cte as (SELECT  id,name,t.Hospital_Code,STUFF((SELECT ', ' + CAST(Territory_Code AS VARCHAR(10)) [text()] " +
                //          "FROM Mas_Hospital  WHERE CHARINDEX(',' + cast(Hospital_Code as varchar) + ',', ',' + " +
                //          "replace(t.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) " +
                //          ".value('.','NVARCHAR(MAX)'),1,2,' ') Territory_Code " +
                //          "FROM Mas_CIP t,Mas_Hospital b where t.sf_code='" + sf_code + "' and Desig_code='" + Desig + "' " +
                //          "GROUP BY t.Hospital_Code,id,name) " +
                //          "select count(id) from cte where Territory_Code like '%" + Territory_Code + "%'";
                strQry = ";with cte as(select id,name,a.Hospital_Code,b.Territory_Code from Mas_CIP a,Mas_Hospital b where a.sf_code='" + sf_code + "'  and a.sf_code=b.sf_code and a.Desig_code='" + Desig + "' and " +
                         " CHARINDEX(',' + cast(b.Hospital_Code as varchar) + ',', ',' + replace(a.Hospital_Code, ',', ',')) > 0 " +
                         " GROUP BY a.Hospital_Code,id,name,b.Territory_Code) " +
                         " select count(id)from cte where Territory_Code like '%" + Territory_Code + "%'";

                iReturn = db.Exec_Scalar(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public DataSet getCIPMgr_list(string mgr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;


            strQry = " select distinct a.id, a.name,a.Qua_Name,a.Department_Name,a.Designation_Name,a.Type,  " +
                " (select territory_name from mas_territory_creation where sf_code='" + mgr_code + "' and Territory_Code =v.Territory_Code) as Territory_Name," +
                     " (IsNull(Address1, '') + CHAR(13) + CHAR(10) + IsNull(Address2, '') " +
                     " + CHAR(13) + CHAR(10) + IsNull(Address3, '')) Address,a.Email_Work,a.Mobile from Mas_CIP a, Mas_Doc_Class b,Mas_CIP_Department c, Mas_CIP_Designation d,Mas_CIP_Qualification e ,Mas_Hospital v  " +
                     " where a.cls_code = b.Doc_ClsCode " +
                     "  and CHARINDEX(',' + cast(v.Hospital_Code as varchar) + ',', ',' + replace(a.Hospital_Code, ',', ',')) > 0" +
                     " and a.Depart_code = c.Cip_Department_Code and a.Desig_code = d.id and a.Doc_QuaCode = e.id " +
                     " and a.sf_code = '" + mgr_code + "' and a.ActiveFlg=0     " +
                     "order by id desc";

            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public DataSet getcipZoom(string sf_code, string cls_code, string terr_code, string type)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;
            string swhere = string.Empty;
            if ((type == "0") && (cls_code != ""))
            {
                swhere = " and a.cls_code = '" + cls_code + "' ";
            }
            else if ((type == "1") && (cls_code != ""))
            {
                swhere = " and a.Doc_QuaCode = '" + cls_code + "' ";
            }
            else if ((type == "2") && (cls_code != ""))
            {
                swhere = " and a.Depart_code = '" + cls_code + "' ";
            }
            else if ((type == "3") && (cls_code != ""))
            {
                swhere = " and a.Desig_code = '" + cls_code + "' ";
            }


            if (terr_code != "-1")
            {
                swhere = swhere + " and v.Territory_Code = '" + terr_code + "' ";

            }



            strQry = " select distinct a.id, a.name,a.Qua_Name,a.Department_Name,a.Designation_Name,a.Type,  " +
                "  (select territory_name from mas_territory_creation t where sf_code= '" + sf_code + "'  and t.Territory_Code =v.Territory_Code) as Territory_Name," +
                     " (IsNull(Address1, '') + CHAR(13) + CHAR(10) + IsNull(Address2, '') " +
                     " + CHAR(13) + CHAR(10) + IsNull(Address3, '')) Address,a.Email_Work,a.Mobile from Mas_CIP a, Mas_Doc_Class b,Mas_CIP_Department c, Mas_CIP_Designation d,Mas_CIP_Qualification e " +
                     "  ,Mas_Hospital v " +
                     " where a.cls_code = b.Doc_ClsCode " +
                     "  and CHARINDEX(',' + cast(v.Hospital_Code as varchar) + ',', ',' + replace(a.Hospital_Code, ',', ',')) > 0" +
                     " and a.Depart_code = c.Cip_Department_Code and a.Desig_code = d.id and a.Doc_QuaCode = e.id " +
                     " and a.sf_code = '" + sf_code + "' and a.ActiveFlg=0     " +
                     swhere +
                     "order by id desc";

            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }


        public DataSet getcipZoomTotal(string sf_code, string terr_code, string type)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;
            string swhere = string.Empty;



            if (terr_code != "-1")
            {
                swhere = " and v.Territory_Code = '" + terr_code + "' ";
            }



            strQry = " select distinct a.id, a.name,a.Qua_Name,a.Department_Name,a.Designation_Name,a.Type, " +
                " (select territory_name from mas_territory_creation where sf_code='" + sf_code + "'  and Territory_Code =v.Territory_Code) as Territory_Name, " +
                     " (IsNull(Address1, '') + CHAR(13) + CHAR(10) + IsNull(Address2, '') " +
                     " + CHAR(13) + CHAR(10) + IsNull(Address3, '')) Address,a.Email_Work,a.Mobile from Mas_CIP a, Mas_Doc_Class b,Mas_CIP_Department c, Mas_CIP_Designation d,Mas_CIP_Qualification e, " +
                     "  Mas_Hospital v " +
                     " where a.cls_code = b.Doc_ClsCode " +
                     " and CHARINDEX(',' + cast(v.Hospital_Code as varchar) + ',', ',' + replace(a.Hospital_Code, ',', ',')) > 0 " +
                     " and a.Depart_code = c.Cip_Department_Code and a.Desig_code = d.id and a.Doc_QuaCode = e.id " +
                     " and a.sf_code = '" + sf_code + "' and a.ActiveFlg=0   " +
                    swhere +
                     "order by id desc";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public DataSet getCip_Allow_Needed(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            DataSet dsListedDR = null;

            strQry = "Select CIP_App_Needed from Admin_Setups where Division_Code='" + div_code + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getCip_Deact_Needed(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            DataSet dsListedDR = null;

            strQry = "Select CIP_Deact_Needed from Admin_Setups where Division_Code='" + div_code + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getCIP_MGR_Mode(string sfcode, int iVal, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "select distinct b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name, 'Existing' as mode " +
                     "from Mas_CIP a, Mas_Salesforce b,Mas_Salesforce_AM c  where c.LstDr_AM = '" + sfcode + "' and  " +
                     "a.Sf_Code = b.Sf_Code and b.Sf_Code=c.Sf_Code and a.ActiveFlg =" + iVal + "  and  a.Division_code in('" + div_code + "')";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getCIP_MGRNew(string sfcode, int iVal, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = " select distinct b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name   " +
                     " from Mas_CIP a, Mas_Salesforce b,Mas_Salesforce_AM c  " +
                     " where c.LstDr_AM = '" + sfcode + "' and  a.Sf_Code = b.Sf_Code and b.Sf_Code=c.Sf_Code and a.ActiveFlg = " + iVal + " and a.division_code="+div_code+" ";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet getCIP_Add_approve(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            //strQry = "SELECT d.id,d.name,d.Deactivated_Date,dc.Doc_ClsName as Type,g.name as Qua_Name, dt.Cip_Department_Name as Department_Name,dgn.name as Designation_Name, " +
            //         "stuff((select '~ '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code  " +
            //         "and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name  FROM " +
            //         "Mas_CIP d,Mas_Doc_Class dc,Mas_CIP_Qualification g ,Mas_CIP_Department dt,Mas_CIP_Designation dgn " +
            //         "WHERE d.Cls_code= dc.Doc_ClsCode and d.Doc_Quacode=g.id and d.Depart_code=dt.Cip_Department_Code and d.Desig_code=dgn.id " +
            //         "and  d.sf_code = '" + sfcode + "' and d.ActiveFlg = 2 ";



            strQry = " SELECT d.id,d.name,d.Deactivated_Date,dc.Doc_ClsName as Type,d.Hospital_Name,g.name as Qua_Name, dt.Cip_Department_Name as Department_Name,dgn.name as Designation_Name, " +
                     " stuff((select '~ '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code  " +
                     " and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name  FROM " +
                     " Mas_CIP d left join Mas_Doc_Class dc on d.Cls_code= dc.Doc_ClsCode left join Mas_CIP_Qualification g  on d.Doc_Quacode=g.id " +
                     " left join Mas_CIP_Department dt on d.Depart_code=dt.Cip_Department_Code left join Mas_CIP_Designation dgn   on d.Desig_code=dgn.id  " +
                     " WHERE     d.sf_code = '" + sfcode + "' and d.ActiveFlg = 2   ";

            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public int ApproveAddCIP(string sf_code, string id, int iVal, int oVal, string sf_name)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();



                //strQry = "UPDATE Mas_CIP SET ActiveFlg= " + iVal + ", lastupdt_date = getdate(),CIPApp_Mgr='" + sf_name + "',Created_Date = getdate() " +
                //         "WHERE sf_code = '" + sf_code + "' and id = '" + id + "' and ActiveFlg = " + oVal + "";

                strQry = "UPDATE Mas_CIP SET ActiveFlg= " + iVal + ", lastupdt_date = getdate(),CIPApp_Mgr='" + sf_name + "'  " +
                         "WHERE sf_code = '" + sf_code + "' and id = '" + id + "' and ActiveFlg = " + oVal + "";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public int RejectCIP(string sf_code, string id, int iVal, int oVal, string sf_name)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_CIP " +
                            " SET ActiveFlg= " + iVal + " , " +
                            " lastupdt_date = getdate(), CIPApp_Mgr = '" + sf_name + "',Deactivated_Date=NULL " +
                            " WHERE sf_code = '" + sf_code + "' and id = '" + id + "' and ActiveFlg = " + oVal + " ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public DataSet getCip_React_approve(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT d.id,d.name,d.Deactivated_Date ,dc.Doc_ClsName ,g.Doc_QuaName, dpt.Cip_Department_Name,dgn.name as Designation, " +
                    "stuff((select '~ '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and " +
                    "CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name  FROM  " +
                    "Mas_CIP d,Mas_Doc_Class dc, Mas_Doc_Qualification g ,Mas_CIP_Department dpt,Mas_CIP_Designation dgn " +
                    "WHERE  d.Cls_code= dc.Doc_ClsCode  and d.Doc_QuaCode = g.Doc_QuaCode and d.Depart_code=dpt.Cip_Department_Code " +
                    "and d.Desig_code=dgn.id and  d.sf_code = '" + sfcode + "' and d.ActiveFlg = 3 ";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public int ApproveCIP(string sf_code, string id, int iVal, int oVal, string sf_name)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_CIP " +
                            " SET ActiveFlg= " + iVal + " , " +
                            " lastupdt_date = getdate(), CIPApp_Mgr = '" + sf_name + "', Deactivated_Date=getdate() " +
                            " WHERE sf_code = '" + sf_code + "' and id = '" + id + "' and ActiveFlg = " + oVal + " ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public DataSet getciprecordall(string sfCode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = "select id,t.sf_code,name,t.Hospital_Code,(select territory_name from mas_territory_creation m, mas_hospital b where " +
               "m.sf_code = b.sf_code and b.territory_code = m.territory_code and charindex(cast(b.hospital_code as varchar), t.hospital_code) > 0 and " +
               "b.division_code = '" + div_code + "' and m.sf_code = '" + sfCode + "' and b.hospital_active_flag = 0)Territory_Name, " +
               "(select hospital_name from mas_hospital a where " +
               "charindex(cast(a.hospital_code as varchar), t.hospital_code) > 0 and " +
               "a.division_code = '" + div_code + "' and a.sf_code = '" + sfCode + "' and a.hospital_active_flag = 0 group by hospital_name)Hospital_Name, " +
               "t.Qua_Name,t.Doc_Quacode, " +
               "(IsNull([Address1],'')+','+IsNull([Address2],'')+','  + IsNull([Address3],''))as Address " +
               "from mas_cip t, mas_hospital b where t.division_code = '" + div_code + "' and t.sf_code = '" + sfCode + "' and activeflg = '0' " +
               "group by t.Hospital_Code,id,name,t.sf_code,t.Qua_Name,t.Doc_Quacode,t.Address1, " +
               "t.address2,t.address3 order by id";
            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }

        public DataSet getciprecordname(string sfCode, string div_code, string name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            //strQry = " select id,a.sf_code,name,(STUFF((SELECT ', ' + CAST(m.territory_name AS VARCHAR(10)) [text()] " +
            //         " FROM Mas_Hospital a,Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and a.Hospital_Active_Flag=0  and " +
            //         " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ',' +  " +
            //         " replace(a.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) " +
            //         " .value('.','NVARCHAR(MAX)'),1,2,' '))Territory_Name,(STUFF((SELECT ', ' + CAST(a.Hospital_Name AS VARCHAR(10)) [text()] " +
            //         " FROM Mas_Hospital a,Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and a.Hospital_Active_Flag=0  and" +
            //         " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ',' +  " +
            //         " replace(a.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) " +
            //         " .value('.','NVARCHAR(MAX)'),1,2,' '))Hospital_Name,Qua_Name,Doc_Quacode, " +
            //         " (IsNull([Address1],'')+','+IsNull([Address2],'')+',' + IsNull([Address3],''))as Address from mas_cip a " +
            //         " where a.sf_code = '" + sfCode + "' and name = '" + name + "' and a.division_code = '" + div_code + "' and ActiveFlg = '0' and Hospital_Active_Flag=0 ";

            strQry = "select id,t.sf_code,name,t.Hospital_Code,(select territory_name from mas_territory_creation m, " +
                     "mas_hospital b where m.sf_code = b.sf_code and b.territory_code = m.territory_code and charindex(cast(b.hospital_code as varchar), " +
                     "t.hospital_code) > 0 and b.division_code = '" + div_code + "' and m.sf_code = '" + sfCode + "' and b.hospital_active_flag = 0)Territory_Name,  " +
                     "(select hospital_name from mas_hospital a where charindex(cast(a.hospital_code as varchar), t.hospital_code) > 0  " +
                     "and a.division_code = '" + div_code + "' and a.sf_code = '" + sfCode + "' and a.hospital_active_flag = 0 group by hospital_name)Hospital_Name,  " +
                     "t.Qua_Name,t.Doc_Quacode ,(IsNull([Address1],'')+','+IsNull([Address2],'')+','  + IsNull([Address3],''))as Address from mas_cip t, " +
                     "mas_hospital b where t.division_code = '" + div_code + "' and t.sf_code = '" + sfCode + "' and activeflg = '0' and  name like '" + name + "%'   group by t.Hospital_Code,id,name, " +
                     "t.sf_code,t.Qua_Name,t.Doc_Quacode,t.Address1, t.address2,t.address3 ";
            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }

        public DataSet getciprecordnameApex(string sfCode, string div_code, string name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;


            strQry = " select id,mc.sf_code,name, isnull((STUFF((SELECT ', ' + CAST(m.territory_name AS VARCHAR(10)) [text()] FROM Mas_Hospital a," +
                     " Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and " +
                     " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ','+replace(mc.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) .value('.','NVARCHAR(MAX)'),1,2,' ')),mc.Territory_Name)" +
                     " Territory_Name,   isnull((STUFF((select ', '+Hospital_Name from Mas_hospital l where l.SF_Code=mc.Sf_Code and CHARINDEX(cast(l.Hospital_Code as varchar) +',',mc.Hospital_Code+',')>0 " +
                     " for XML path('')),1,2,'')),mc.Hospital_Name)Hospital_Name ,  mc.Qua_Name,mc.Doc_Quacode,(IsNull([Address1],'')+','+IsNull([Address2],'')+','  + IsNull([Address3],''))as Address  " +
                     " from mas_cip mc where  division_code = '" + div_code + "' and mc.sf_code = '" + sfCode + "' and mc.activeflg = '0'  and name like '" + name + "%' ";
            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }



        public DataSet getciprecordqual(string sfCode, string div_code, string qualcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            //strQry = " select id,a.sf_code,name,(STUFF((SELECT ', ' + CAST(m.territory_name AS VARCHAR(10)) [text()] " +
            //         " FROM Mas_Hospital a,Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and a.Hospital_Active_Flag=0 and" +
            //         " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ',' +  " +
            //         " replace(a.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) " +
            //         " .value('.','NVARCHAR(MAX)'),1,2,' '))Territory_Name,(STUFF((SELECT ', ' + CAST(a.Hospital_Name AS VARCHAR(10)) [text()] " +
            //         " FROM Mas_Hospital a,Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and a.Hospital_Active_Flag=0  and " +
            //         " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ',' +  " +
            //         " replace(a.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) " +
            //         " .value('.','NVARCHAR(MAX)'),1,2,' '))Hospital_Name,Qua_Name,Doc_Quacode, " +
            //         " (IsNull([Address1],'')+','+IsNull([Address2],'')+',' + IsNull([Address3],''))as Address from mas_cip a " +
            //         " where a.sf_code = '" + sfCode + "' and Doc_QuaCode = '" + qualcode + "' and a.division_code = '" + div_code + "' and ActiveFlg = '0' and Hospital_Active_Flag=0 ";

            strQry = "select id,t.sf_code,name,t.Hospital_Code,(select territory_name from mas_territory_creation m, " +
                    "mas_hospital b where m.sf_code = b.sf_code and b.territory_code = m.territory_code and charindex(cast(b.hospital_code as varchar), " +
                    "t.hospital_code) > 0 and b.division_code = '" + div_code + "' and m.sf_code = '" + sfCode + "' and b.hospital_active_flag = 0)Territory_Name,  " +
                    "(select hospital_name from mas_hospital a where charindex(cast(a.hospital_code as varchar), t.hospital_code) > 0  " +
                    "and a.division_code = '" + div_code + "' and a.sf_code = '" + sfCode + "' and a.hospital_active_flag = 0 group by hospital_name)Hospital_Name,  " +
                    "t.Qua_Name,t.Doc_Quacode ,(IsNull([Address1],'')+','+IsNull([Address2],'')+','  + IsNull([Address3],''))as Address from mas_cip t, " +
                    "mas_hospital b where t.division_code = '" + div_code + "' and t.sf_code = '" + sfCode + "' and activeflg = '0' and Doc_QuaCode = '" + qualcode + "'  group by t.Hospital_Code,id,name, " +
                    "t.sf_code,t.Qua_Name,t.Doc_Quacode,t.Address1, t.address2,t.address3 ";
            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }

        public DataSet getciprecordqualApex(string sfCode, string div_code, string qualcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;


            strQry = " select id,mc.sf_code,name, isnull((STUFF((SELECT ', ' + CAST(m.territory_name AS VARCHAR(10)) [text()] FROM Mas_Hospital a," +
                     " Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and " +
                     " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ','+replace(mc.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) .value('.','NVARCHAR(MAX)'),1,2,' ')),mc.Territory_Name)" +
                     " Territory_Name,   isnull((STUFF((select ', '+Hospital_Name from Mas_hospital l where l.SF_Code=mc.Sf_Code and CHARINDEX(cast(l.Hospital_Code as varchar) +',',mc.Hospital_Code+',')>0 " +
                     " for XML path('')),1,2,'')),mc.Hospital_Name)Hospital_Name ,  mc.Qua_Name,mc.Doc_Quacode,(IsNull([Address1],'')+','+IsNull([Address2],'')+','  + IsNull([Address3],''))as Address  " +
                     " from mas_cip mc where  division_code = '" + div_code + "' and mc.sf_code = '" + sfCode + "' and mc.activeflg = '0'  and Doc_QuaCode='" + qualcode + "' ";

            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }
        public DataSet getciprecorddesig(string sfCode, string div_code, string desig)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            //strQry = " select id,a.sf_code,name,(STUFF((SELECT ', ' + CAST(m.territory_name AS VARCHAR(10)) [text()] " +
            //         " FROM Mas_Hospital a,Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and a.Hospital_Active_Flag=0  and " +
            //         " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ',' +  " +
            //         " replace(a.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) " +
            //         " .value('.','NVARCHAR(MAX)'),1,2,' '))Territory_Name,(STUFF((SELECT ', ' + CAST(a.Hospital_Name AS VARCHAR(10)) [text()] " +
            //         " FROM Mas_Hospital a,Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and a.Hospital_Active_Flag=0 and" +
            //         " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ',' +  " +
            //         " replace(a.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) " +
            //         " .value('.','NVARCHAR(MAX)'),1,2,' '))Hospital_Name,Qua_Name,Doc_Quacode, " +
            //         " (IsNull([Address1],'')+','+IsNull([Address2],'')+',' + IsNull([Address3],''))as Address from mas_cip a " +
            //         " where a.sf_code = '" + sfCode + "' and Desig_code = '" + desig + "' and a.division_code = '" + div_code + "' and ActiveFlg = '0' and Hospital_Active_Flag=0 ";

            strQry = "select id,t.sf_code,name,t.Hospital_Code,(select territory_name from mas_territory_creation m, " +
                  "mas_hospital b where m.sf_code = b.sf_code and b.territory_code = m.territory_code and charindex(cast(b.hospital_code as varchar), " +
                  "t.hospital_code) > 0 and b.division_code = '" + div_code + "' and m.sf_code = '" + sfCode + "' and b.hospital_active_flag = 0)Territory_Name,  " +
                  "(select hospital_name from mas_hospital a where charindex(cast(a.hospital_code as varchar), t.hospital_code) > 0  " +
                  "and a.division_code = '" + div_code + "' and a.sf_code = '" + sfCode + "' and a.hospital_active_flag = 0 group by hospital_name)Hospital_Name,  " +
                  "t.Qua_Name,t.Doc_Quacode ,(IsNull([Address1],'')+','+IsNull([Address2],'')+','  + IsNull([Address3],''))as Address from mas_cip t, " +
                  "mas_hospital b where t.division_code = '" + div_code + "' and t.sf_code = '" + sfCode + "' and activeflg = '0' and Desig_code = '" + desig + "'  group by t.Hospital_Code,id,name, " +
                  "t.sf_code,t.Qua_Name,t.Doc_Quacode,t.Address1, t.address2,t.address3 ";
            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }

        public DataSet getciprecorddesigApex(string sfCode, string div_code, string desig)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;


            strQry = " select id,mc.sf_code,name, isnull((STUFF((SELECT ', ' + CAST(m.territory_name AS VARCHAR(10)) [text()] FROM Mas_Hospital a," +
                     " Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and " +
                     " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ','+replace(mc.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) .value('.','NVARCHAR(MAX)'),1,2,' ')),mc.Territory_Name)" +
                     " Territory_Name,   isnull((STUFF((select ', '+Hospital_Name from Mas_hospital l where l.SF_Code=mc.Sf_Code and CHARINDEX(cast(l.Hospital_Code as varchar) +',',mc.Hospital_Code+',')>0 " +
                     " for XML path('')),1,2,'')),mc.Hospital_Name)Hospital_Name ,  mc.Qua_Name,mc.Doc_Quacode,(IsNull([Address1],'')+','+IsNull([Address2],'')+','  + IsNull([Address3],''))as Address  " +
                     " from mas_cip mc where  division_code = '" + div_code + "' and mc.sf_code = '" + sfCode + "' and mc.activeflg = '0'  and Desig_code='" + desig + "' ";

            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }
        public DataSet getciprecorddepart(string sfCode, string div_code, string depart)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            //strQry = " select id,a.sf_code,name,(STUFF((SELECT ', ' + CAST(m.territory_name AS VARCHAR(10)) [text()] " +
            //         " FROM Mas_Hospital a,Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and a.Hospital_Active_Flag=0 and " +
            //         " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ',' +  " +
            //         " replace(a.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) " +
            //         " .value('.','NVARCHAR(MAX)'),1,2,' '))Territory_Name,(STUFF((SELECT ', ' + CAST(a.Hospital_Name AS VARCHAR(10)) [text()] " +
            //         " FROM Mas_Hospital a,Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and a.Hospital_Active_Flag=0  and " +
            //         " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ',' +  " +
            //         " replace(a.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) " +
            //         " .value('.','NVARCHAR(MAX)'),1,2,' '))Hospital_Name,Qua_Name,Doc_Quacode, " +
            //         " (IsNull([Address1],'')+','+IsNull([Address2],'')+',' + IsNull([Address3],''))as Address from mas_cip a " +
            ////         " where a.sf_code = '" + sfCode + "' and Depart_code = '" + depart + "' and a.division_code = '" + div_code + "' and ActiveFlg = '0' and Hospital_Active_Flag=0 ";

            strQry = "select id,t.sf_code,name,t.Hospital_Code,(select territory_name from mas_territory_creation m, " +
            "mas_hospital b where m.sf_code = b.sf_code and b.territory_code = m.territory_code and charindex(cast(b.hospital_code as varchar), " +
            "t.hospital_code) > 0 and b.division_code = '" + div_code + "' and m.sf_code = '" + sfCode + "' and b.hospital_active_flag = 0)Territory_Name,  " +
            "(select hospital_name from mas_hospital a where charindex(cast(a.hospital_code as varchar), t.hospital_code) > 0  " +
            "and a.division_code = '" + div_code + "' and a.sf_code = '" + sfCode + "' and a.hospital_active_flag = 0 group by hospital_name)Hospital_Name,  " +
            "t.Qua_Name,t.Doc_Quacode ,(IsNull([Address1],'')+','+IsNull([Address2],'')+','  + IsNull([Address3],''))as Address from mas_cip t, " +
            "mas_hospital b where t.division_code = '" + div_code + "' and t.sf_code = '" + sfCode + "' and activeflg = '0' and Depart_code = '" + depart + "'  group by t.Hospital_Code,id,name, " +
            "t.sf_code,t.Qua_Name,t.Doc_Quacode,t.Address1, t.address2,t.address3 ";
            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }

        public DataSet getciprecorddepartApex(string sfCode, string div_code, string depart)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = " select id,mc.sf_code,name, isnull((STUFF((SELECT ', ' + CAST(m.territory_name AS VARCHAR(10)) [text()] FROM Mas_Hospital a," +
                     " Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and " +
                     " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ','+replace(mc.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) .value('.','NVARCHAR(MAX)'),1,2,' ')),mc.Territory_Name)" +
                     " Territory_Name,   isnull((STUFF((select ', '+Hospital_Name from Mas_hospital l where l.SF_Code=mc.Sf_Code and CHARINDEX(cast(l.Hospital_Code as varchar) +',',mc.Hospital_Code+',')>0 " +
                     " for XML path('')),1,2,'')),mc.Hospital_Name)Hospital_Name ,  mc.Qua_Name,mc.Doc_Quacode,(IsNull([Address1],'')+','+IsNull([Address2],'')+','  + IsNull([Address3],''))as Address  " +
                     " from mas_cip mc where  division_code = '" + div_code + "' and mc.sf_code = '" + sfCode + "' and mc.activeflg = '0' and Depart_code = '" + depart + "' ";
            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }

        public DataSet getciprecordclass(string sfCode, string div_code, string cls)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            ////strQry = " select id,a.sf_code,name,(STUFF((SELECT ', ' + CAST(m.territory_name AS VARCHAR(10)) [text()] " +
            ////         " FROM Mas_Hospital a,Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and a.Hospital_Active_Flag=0 and " +
            ////         " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ',' +  " +
            ////         " replace(a.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) " +
            ////         " .value('.','NVARCHAR(MAX)'),1,2,' '))Territory_Name,(STUFF((SELECT ', ' + CAST(a.Hospital_Name AS VARCHAR(10)) [text()] " +
            ////         " FROM Mas_Hospital a,Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and a.Hospital_Active_Flag=0  and " +
            ////         " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ',' +  " +
            ////         " replace(a.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) " +
            ////         " .value('.','NVARCHAR(MAX)'),1,2,' '))Hospital_Name,Qua_Name,Doc_Quacode, " +
            ////         " (IsNull([Address1],'')+','+IsNull([Address2],'')+',' + IsNull([Address3],''))as Address from mas_cip a " +
            ////         " where a.sf_code = '" + sfCode + "' and Type = '" + cls + "' and a.division_code = '" + div_code + "' and ActiveFlg = '0' and  Hospital_Active_Flag=0 ";

            strQry = "select id,t.sf_code,name,t.Hospital_Code,(select territory_name from mas_territory_creation m, " +
          "mas_hospital b where m.sf_code = b.sf_code and b.territory_code = m.territory_code and charindex(cast(b.hospital_code as varchar), " +
          "t.hospital_code) > 0 and b.division_code = '" + div_code + "' and m.sf_code = '" + sfCode + "' and b.hospital_active_flag = 0)Territory_Name,  " +
          "(select hospital_name from mas_hospital a where charindex(cast(a.hospital_code as varchar), t.hospital_code) > 0  " +
          "and a.division_code = '" + div_code + "' and a.sf_code = '" + sfCode + "' and a.hospital_active_flag = 0 group by hospital_name)Hospital_Name,  " +
          "t.Qua_Name,t.Doc_Quacode ,(IsNull([Address1],'')+','+IsNull([Address2],'')+','  + IsNull([Address3],''))as Address from mas_cip t, " +
          "mas_hospital b where t.division_code = '" + div_code + "' and t.sf_code = '" + sfCode + "' and activeflg = '0' and Type = '" + cls + "'  group by t.Hospital_Code,id,name, " +
          "t.sf_code,t.Qua_Name,t.Doc_Quacode,t.Address1, t.address2,t.address3 ";
            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }

        public DataSet getciprecordclassApex(string sfCode, string div_code, string cls)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = " select id,mc.sf_code,name, isnull((STUFF((SELECT ', ' + CAST(m.territory_name AS VARCHAR(10)) [text()] FROM Mas_Hospital a," +
                     " Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and " +
                     " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ','+replace(mc.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) .value('.','NVARCHAR(MAX)'),1,2,' ')),mc.Territory_Name)" +
                     " Territory_Name,   isnull((STUFF((select ', '+Hospital_Name from Mas_hospital l where l.SF_Code=mc.Sf_Code and CHARINDEX(cast(l.Hospital_Code as varchar) +',',mc.Hospital_Code+',')>0 " +
                     " for XML path('')),1,2,'')),mc.Hospital_Name)Hospital_Name ,  mc.Qua_Name,mc.Doc_Quacode,(IsNull([Address1],'')+','+IsNull([Address2],'')+','  + IsNull([Address3],''))as Address  " +
                     " from mas_cip mc where  division_code = '" + div_code + "' and mc.sf_code = '" + sfCode + "' and mc.activeflg = '0'  and cls_code='" + cls + "' ";

            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }
        public DataSet getciprecordhospitalApex(string sfCode, string div_code, string name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;


            strQry = " select id,mc.sf_code,name, isnull((STUFF((SELECT ', ' + CAST(m.territory_name AS VARCHAR(10)) [text()] FROM Mas_Hospital a," +
                     " Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and " +
                     " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ','+replace(mc.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) .value('.','NVARCHAR(MAX)'),1,2,' ')),mc.Territory_Name)" +
                     " Territory_Name,   isnull((STUFF((select ', '+Hospital_Name from Mas_hospital l where l.SF_Code=mc.Sf_Code and CHARINDEX(cast(l.Hospital_Code as varchar) +',',mc.Hospital_Code+',')>0 " +
                     " for XML path('')),1,2,'')),mc.Hospital_Name)Hospital_Name ,  mc.Qua_Name,mc.Doc_Quacode,(IsNull([Address1],'')+','+IsNull([Address2],'')+','  + IsNull([Address3],''))as Address  " +
                     " from mas_cip mc where  division_code = '" + div_code + "' and mc.sf_code = '" + sfCode + "' and mc.activeflg = '0'  and Hospital_Name like '" + name + "%' ";
            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }
        public DataSet getciprecordTerritoryApex(string sfCode, string div_code, string name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;


            strQry = " select id,mc.sf_code,name, isnull((STUFF((SELECT ', ' + CAST(m.territory_name AS VARCHAR(10)) [text()] FROM Mas_Hospital a," +
                     " Mas_Territory_Creation m  WHERE a.territory_code=m.territory_code and a.sf_code=m.sf_code and " +
                     " CHARINDEX(',' + cast(a.Hospital_Code as varchar) + ',', ','+replace(mc.Hospital_Code, ',', ','))> 0  FOR XML PATH(''), TYPE) .value('.','NVARCHAR(MAX)'),1,2,' ')),mc.Territory_Name)" +
                     " Territory_Name,   isnull((STUFF((select ', '+Hospital_Name from Mas_hospital l where l.SF_Code=mc.Sf_Code and CHARINDEX(cast(l.Hospital_Code as varchar) +',',mc.Hospital_Code+',')>0 " +
                     " for XML path('')),1,2,'')),mc.Hospital_Name)Hospital_Name ,  mc.Qua_Name,mc.Doc_Quacode,(IsNull([Address1],'')+','+IsNull([Address2],'')+','  + IsNull([Address3],''))as Address  " +
                     " from mas_cip mc where  division_code = '" + div_code + "' and mc.sf_code = '" + sfCode + "' and mc.activeflg = '0'  and  Territory_Name like '" + name + "%' ";
            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }
        public DataSet getciprecordhospitalname(string sfCode, string div_code, string name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;



            strQry = "select id,t.sf_code,name,t.Hospital_Code,(select territory_name from mas_territory_creation m, " +
                     "mas_hospital b where m.sf_code = b.sf_code and b.territory_code = m.territory_code and charindex(cast(b.hospital_code as varchar), " +
                     "t.hospital_code) > 0 and b.division_code = '" + div_code + "' and m.sf_code = '" + sfCode + "' and b.hospital_active_flag = 0)Territory_Name,  " +
                     "(select hospital_name from mas_hospital a where charindex(cast(a.hospital_code as varchar), t.hospital_code) > 0  " +
                     "and a.division_code = '" + div_code + "' and a.sf_code = '" + sfCode + "' and a.hospital_active_flag = 0 group by hospital_name)Hospital_Name,  " +
                     "t.Qua_Name,t.Doc_Quacode ,(IsNull([Address1],'')+','+IsNull([Address2],'')+','  + IsNull([Address3],''))as Address from mas_cip t, " +
                     "mas_hospital b where t.division_code = '" + div_code + "' and t.sf_code = '" + sfCode + "' and activeflg = '0' and  t.Hospital_Name like '" + name + "%'   group by t.Hospital_Code,id,name, " +
                     "t.sf_code,t.Qua_Name,t.Doc_Quacode,t.Address1, t.address2,t.address3 ";
            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }
        public DataSet getciprecordterritoryname(string sfCode, string div_code, string name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;



            strQry = "select id,t.sf_code,name,t.Hospital_Code,(select territory_name from mas_territory_creation m, " +
                     "mas_hospital b where m.sf_code = b.sf_code and b.territory_code = m.territory_code and charindex(cast(b.hospital_code as varchar), " +
                     "t.hospital_code) > 0 and b.division_code = '" + div_code + "' and m.sf_code = '" + sfCode + "' and b.hospital_active_flag = 0)Territory_Name,  " +
                     "(select hospital_name from mas_hospital a where charindex(cast(a.hospital_code as varchar), t.hospital_code) > 0  " +
                     "and a.division_code = '" + div_code + "' and a.sf_code = '" + sfCode + "' and a.hospital_active_flag = 0 group by hospital_name)Hospital_Name,  " +
                     "t.Qua_Name,t.Doc_Quacode ,(IsNull([Address1],'')+','+IsNull([Address2],'')+','  + IsNull([Address3],''))as Address from mas_cip t, " +
                     "mas_hospital b where t.division_code = '" + div_code + "' and t.sf_code = '" + sfCode + "' and activeflg = '0' and  t.Territory_Name like '" + name + "%'   group by t.Hospital_Code,id,name, " +
                     "t.sf_code,t.Qua_Name,t.Doc_Quacode,t.Address1, t.address2,t.address3 ";
            try
            {
                dsChemists = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }
        public DataSet Missed_List_MRcip(string div_code, string sf_code, int cmon, int cyear, DateTime dtcurrent)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;
            string swhere = string.Empty;


            strQry = " EXEC Missed_CIP_List '" + div_code + "', '" + sf_code + "', '" + cmon + "', '" + cyear + "', '" + dtcurrent + "'  ";



            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public DataSet Missed_List_MR_Desig(string div_code, string sf_code, int cmon, int cyear, DateTime dtcurrent, string Desig)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dscipCat = null;
            string swhere = string.Empty;

            strQry = " EXEC Missed_CIP_List_Desig '" + div_code + "', '" + sf_code + "', '" + cmon + "', '" + cyear + "', '" + dtcurrent + "', '" + Desig + "'  ";

            try
            {
                dscipCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dscipCat;
        }
        public DataSet Missed_List_MR_Depart(string div_code, string sf_code, int cmon, int cyear, DateTime dtcurrent, string Depart)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dscipCat = null;
            string swhere = string.Empty;

            strQry = " EXEC Missed_CIP_List_Depart '" + div_code + "', '" + sf_code + "', '" + cmon + "', '" + cyear + "', '" + dtcurrent + "', '" + Depart + "'  ";

            try
            {
                dscipCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dscipCat;
        }

        public DataSet Missed_List_MR_class(string div_code, string sf_code, int cmon, int cyear, DateTime dtcurrent, string Class)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dscipCat = null;
            string swhere = string.Empty;

            strQry = " EXEC Missed_CIP_List_cls '" + div_code + "', '" + sf_code + "', '" + cmon + "', '" + cyear + "', '" + dtcurrent + "', '" + Class + "'  ";

            try
            {
                dscipCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dscipCat;
        }

        public DataSet Missed_List_MR_Qual(string div_code, string sf_code, int cmon, int cyear, DateTime dtcurrent, string Qual)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dscipCat = null;
            string swhere = string.Empty;

            strQry = " EXEC Missed_CIP_List_Qual '" + div_code + "', '" + sf_code + "', '" + cmon + "', '" + cyear + "', '" + dtcurrent + "', '" + Qual + "'  ";

            try
            {
                dscipCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dscipCat;
        }
        public DataSet Missed_Cal_Monitor_CIP(string div_code, string sf_code, int cmon, int cyear)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dscipCls = null;

            string swhere = string.Empty;

            strQry = " EXEC CIP_CallMonitor '" + div_code + "', '" + sf_code + "', '" + cmon + "', '" + cyear + "'  ";

            try
            {
                dscipCls = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dscipCls;
        }
        public DataSet getsummary(string div_code, string sf_code, int cmonth, int cyear, DateTime dte)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dscipCls = null;

            string swhere = string.Empty;

            strQry = "EXEC Missed_Call_CIPSummary '" + div_code + "','" + sf_code + "','" + cmonth + "','" + cyear + "','" + dte + "'";


            try
            {
                dscipCls = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dscipCls;
        }
        public DataSet getvisit(string div_code, string sf_code, int cmonth, int cyear)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dscipCls = null;

            string swhere = string.Empty;

            strQry = "EXEC Missed_Call_CIPVisit '" + div_code + "','" + sf_code + "','" + cmonth + "','" + cyear + "'";


            try
            {
                dscipCls = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dscipCls;
        }
        public DataSet ViewCIP(string id, string CIPname)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = " select name,Desig_code,Designation_Name,Depart_code,Department_Name,Doc_QuaCode,Qua_Name,cls_code,Type,Hospital_Code,Hospital_Name, " +
                     " Branch_code,Branch_name,Tariff_code,Tariff_name,LeadType_code,LeadType_name,LeadStage_code,LeadStage_name,LeadSource_code,LeadSource_name," +
                     " Category_Id,Category_Name," +
                     " Gender,Mobile,pincode,alternateno,Email_Work,Address1,Address2,Address3,Territory_Code,Territory_Name ,comments ,  " +
                     " convert(char(11), CIP_DOB, 106)  CIP_DOB, convert(char(11), CIP_Ann, 106) CIP_Ann, convert(char(11), CIP_Lead, 106) CIP_Lead ," +
                     " '~/Document/'+ ISNULL(Document,'0') Document  " +
                     " from Mas_CIP where id='" + id + "'";
            try
            {
                dsListedDR = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsListedDR;
        }
        public DataSet FetchLeadType(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            DataSet dsTerr = null;

            strQry = " SELECT 0 as LeadType_Id, '---Select---' LeadType_Name " +
                         " UNION " +
                     " SELECT LeadType_Id,LeadType_Name " +
                     " FROM  Mas_CIP_LeadType where division_Code = '" + div_code + "' AND Active_flag=0  ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public DataSet FetchLeadSource(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            DataSet dsTerr = null;
            strQry = " SELECT 0 as LeadSource_Id, '---Select---' LeadSource_Name " +
                         " UNION " +
                     " SELECT LeadSource_Id,LeadSource_Name " +
                     " FROM  Mas_CIP_LeadSource where division_Code = '" + div_code + "' AND Active_flag=0  ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public DataSet FetchLeadStage(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            DataSet dsTerr = null;
            strQry = " SELECT 0 as LeadStage_Id, '---Select---' LeadStage_Name " +
                         " UNION " +
                     " SELECT LeadStage_Id,LeadStage_Name " +
                     " FROM  Mas_CIP_LeadStage where division_Code = '" + div_code + "' AND Active_flag=0  ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public DataSet FetchBranch(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            DataSet dsTerr = null;
            strQry = " SELECT 0 as LeadBranch_Id, '---Select---' LeadBranch_Name " +
                         " UNION " +
                     " SELECT LeadBranch_Id,LeadBranch_Name " +
                     " FROM  Mas_CIP_Branch where division_Code = '" + div_code + "' AND Active_flag=0  ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public DataSet FetchApplicableTariff(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            DataSet dsTerr = null;
            strQry = " SELECT 0 as ApplicableTariff_Id, '---Select---' ApplicableTariff_Name " +
                         " UNION " +
                     " SELECT ApplicableTariff_Id,ApplicableTariff_Name " +
                     " FROM  Mas_CIP_ApplicableTariff where division_Code = '" + div_code + "' AND Active_flag=0  ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public DataSet FetchCIPCategory(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            DataSet dsTerr = null;

            strQry = " SELECT 0 as Category_Id, '---Select---' Category_Name " +
                         " UNION " +
                     " SELECT Category_Id,Category_Name " +
                     " FROM  Mas_CIP_Category where division_Code = '" + div_code + "' AND Active_flag=0  ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        public int RecordAddCip(string sf_code, string div_code, string DR_Name, string Clss_code, string Clsnme, string DR_Desigcode, string DR_Designation, string Depart_code, string Department, string ContactNo, string Doc_QuaCode, string Qualification, string Email, string Add1, string Add2, string Add3, string Terr_code, string Terr_Name, string Hos_code, string sChkhospital, int iflag, string cip_DOB, string cip_Anniversry, string cip_leaddate, string cip_Sex, string Branch_code, string Branch_name, string Tariff_code, string Tariff_name, string LeadType_code, string LeadType_name, string LeadStage_code, string LeadStage_name, string LeadSource_code, string LeadSource_name, string alternateno, string pincode, string comments, string document, string catid, string catname)
        {
            int iReturn = -1;


            try
            {

                DB_EReporting db = new DB_EReporting();
                strQry = "SELECT isnull(max(id)+1,'1') id from Mas_CIP ";
                int id = db.Exec_Scalar(strQry);

                strQry = "insert into Mas_CIP (id,sf_code,division_code,name,Cls_code,Type,Desig_code,Designation_Name,Depart_code,Department_Name,Mobile,Doc_QuaCode,Qua_Name,Email_Work,Address1,Address2, " +
                             "Address3,Territory_Code,Territory_Name,Hospital_Code,Hospital_Name,ActiveFlg,Created_Date,SLV_No,Gender,CIP_DOB,CIP_Ann,CIP_Lead,Branch_code,Branch_name,Tariff_code,Tariff_name,LeadType_code,LeadType_name,LeadStage_code,LeadStage_name,LeadSource_code,LeadSource_name,AlternateNo,Comments,Pincode,document,Category_Id,Category_Name)values" +
                             "('" + id + "','" + sf_code + "','" + div_code + "','" + DR_Name + "','" + Clss_code + "','" + Clsnme + "','" + DR_Desigcode + "','" + DR_Designation + "','" + Depart_code + "','" + Department + "','" + ContactNo + "','" + Doc_QuaCode + "','" + Qualification + "'," +
                             "'" + Email + "','" + Add1 + "','" + Add2 + "','" + Add3 + "','" + Terr_code + "','" + Terr_Name + "','" + Hos_code + "','" + sChkhospital + "','" + iflag + "',getdate(),'" + id + "', '" + cip_Sex + "','" + cip_DOB + "','" + cip_Anniversry + "','" + cip_leaddate + "','" + Branch_code + "','" + Branch_name + "','" + Tariff_code + "','" + Tariff_name + "','" + LeadType_code + "','" + LeadType_name + "','" + LeadStage_code + "','" + LeadStage_name + "','" + LeadSource_code + "','" + LeadSource_name + "','" + alternateno + "','" + comments + "','" + pincode + "', '" + document + "','" + catid + "','" + catname + "')";

                iReturn = db.ExecQry(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public int RecordupdateCip(string id, string sf_Code, string div_code, string DR_Name, string Clss_code, string Clsnme, string DR_Desigcode, string DR_Designation, string Depart_code, string Department, string ContactNo, string Doc_Qual_Code, string Qualification, string Email, string Add1, string Add2, string Add3,
                                string Terr_Code, string Terr_name, string Hos_code, string sChkhospital, string cip_DOB, string cip_Anniversry, string cip_leaddate, string cip_Sex, string Branch_code, string Branch_name, string Tariff_code, string Tariff_name, string LeadType_code, string LeadType_name, string LeadStage_code, string LeadStage_name, string LeadSource_code, string LeadSource_name, string alternateno, string pincode, string comments, string documents, string catid, string catname)
        {
            int iReturn = -1;


            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "update Mas_CIP set name='" + DR_Name + "',Cls_code='" + Clss_code + "',Type='" + Clsnme + "',Desig_code='" + DR_Desigcode + "',Designation_Name='" + DR_Designation + "',Depart_code='" + Depart_code + "',Department_Name='" + Department + "',Mobile='" + ContactNo + "',Doc_QuaCode='" + Doc_Qual_Code + "'," +
                         "Qua_Name='" + Qualification + "',Email_Work='" + Email + "',Address1='" + Add1 + "',Address2='" + Add2 + "',Address3='" + Add3 + "',Territory_Code='" + Terr_Code + "'," +
                         "Territory_Name='" + Terr_name + "',Hospital_Code='" + Hos_code + "',Hospital_Name='" + sChkhospital + "', " +
                           " Gender              ='" + cip_Sex + "'," +
                           " CIP_DOB             ='" + cip_DOB + "'," +
                           " CIP_Ann             ='" + cip_Anniversry + "'," +
                           " CIP_Lead            ='" + cip_leaddate + "'," +
                           " Branch_code         ='" + Branch_code + "'," +
                           " Branch_name         ='" + Branch_name + "'," +
                           " Tariff_code         ='" + Tariff_code + "'," +
                           " Tariff_name         ='" + Tariff_name + "'," +
                           " LeadType_code       ='" + LeadType_code + "'," +
                           " LeadType_name       ='" + LeadType_name + "'," +
                           " LeadStage_code      ='" + LeadStage_code + "'," +
                           " LeadStage_name      ='" + LeadStage_name + "'," +
                           " LeadSource_code     ='" + LeadSource_code + "'," +
                           " LeadSource_name     ='" + LeadSource_name + "'," +
                           " AlternateNo         ='" + alternateno + "'," +
                           " Comments            ='" + comments + "'," +
                           " Pincode             ='" + pincode + "'," +
                           " document             ='" + documents + "'," +
                           " Category_Id             ='" + catid + "'," +
                           " Category_Name             ='" + catname + "'" +


                         " where id='" + id + "' and sf_code='" + sf_Code + "' and division_code='" + div_code + "'";

                iReturn = db.ExecQry(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }

        public DataSet FetchCIPTerr(string hospitalcode)
        {
            DB_EReporting db_ER = new DB_EReporting();
            DataSet dsTerr = null;

            strQry = "select b.territory_code,b.territory_name from mas_hospital a,mas_territory_creation b where a.hospital_code='" + hospitalcode + "' and a.territory_code=b.territory_code ";
            try
            {
                dsTerr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTerr;
        }
        //add by gowri

        public DataSet getCIPMgr_list_Apex(string mgr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;


            strQry = " select distinct a.id, a.name,a.Qua_Name,a.Department_Name,a.Designation_Name,a.Type,  " +
                " (select territory_name from mas_territory_creation where sf_code='" + mgr_code + "' and Territory_Code =v.Territory_Code) as Territory_Name," +
                     " (IsNull(Address1, '') + CHAR(13) + CHAR(10) + IsNull(Address2, '') " +
                     " + CHAR(13) + CHAR(10) + IsNull(Address3, '')) Address,a.Email_Work,a.Mobile from Mas_CIP a, Mas_Doc_Class b,Mas_CIP_Department c, Mas_CIP_Designation d,Mas_CIP_Qualification e ,Mas_Hospital v  " +
                     " where a.cls_code = b.Doc_ClsCode " +
                     "  and cast(v.Hospital_Code as varchar)= replace(a.Hospital_Code, ',', '')" +
                     " and a.Depart_code = c.Cip_Department_Code and a.Desig_code = d.id and a.Doc_QuaCode = e.id " +
                     " and a.sf_code = '" + mgr_code + "' and a.ActiveFlg=0     " +
                     "order by id desc";

            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }

        public DataSet getcipZoom_Apex(string sf_code, string cls_code, string terr_code, string type)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;
            string swhere = string.Empty;
            if ((type == "0") && (cls_code != ""))
            {
                swhere = " and a.cls_code = '" + cls_code + "' ";
            }
            else if ((type == "1") && (cls_code != ""))
            {
                swhere = " and a.Doc_QuaCode = '" + cls_code + "' ";
            }
            else if ((type == "2") && (cls_code != ""))
            {
                swhere = " and a.Depart_code = '" + cls_code + "' ";
            }
            else if ((type == "3") && (cls_code != ""))
            {
                swhere = " and a.Desig_code = '" + cls_code + "' ";
            }
            else if ((type == "4") && (cls_code != ""))
            {
                swhere = " and a.Category_Id = '" + cls_code + "' ";
            }

            if (terr_code != "-1")
            {
                swhere = swhere + " and v.Territory_Code = '" + terr_code + "' ";

            }

            if(type == "4")
            {
                strQry = " select distinct a.id, a.name,a.Qua_Name,a.Department_Name,a.Designation_Name,a.Type,  " +
                     "  (select territory_name from mas_territory_creation t where sf_code= '" + sf_code + "'  and t.Territory_Code =v.Territory_Code) as Territory_Name," +
                    " (IsNull(Address1, '') + CHAR(13) + CHAR(10) + IsNull(Address2, '') " +
                    " + CHAR(13) + CHAR(10) + IsNull(Address3, '')) Address,a.Email_Work,a.Mobile from Mas_CIP a, Mas_Doc_Class b,Mas_CIP_Department c, Mas_CIP_Designation d,Mas_CIP_Qualification e,Mas_CIP_Category t " +
                    "  ,Mas_Hospital v " +
                    " where a.cls_code = b.Doc_ClsCode " +
                    "  and cast(v.Hospital_Code as varchar)=replace(a.Hospital_Code, ',', '')" +
                    " and a.Depart_code = c.Cip_Department_Code and a.Desig_code = d.id and a.Doc_QuaCode = e.id and  a.Category_Id=t.Category_Id   " +
                    " and a.sf_code = '" + sf_code + "' and a.ActiveFlg=0     " +
                    swhere +
                    "order by id desc";

            }
            else
            {
                strQry = " select distinct a.id, a.name,a.Qua_Name,a.Department_Name,a.Designation_Name,a.Type,  " +
                   "  (select territory_name from mas_territory_creation t where sf_code= '" + sf_code + "'  and t.Territory_Code =v.Territory_Code) as Territory_Name," +
                  " (IsNull(Address1, '') + CHAR(13) + CHAR(10) + IsNull(Address2, '') " +
                  " + CHAR(13) + CHAR(10) + IsNull(Address3, '')) Address,a.Email_Work,a.Mobile from Mas_CIP a, Mas_Doc_Class b,Mas_CIP_Department c, Mas_CIP_Designation d,Mas_CIP_Qualification e " +
                  "  ,Mas_Hospital v " +
                  " where a.cls_code = b.Doc_ClsCode " +
                  "  and cast(v.Hospital_Code as varchar)=replace(a.Hospital_Code, ',', '')" +
                  " and a.Depart_code = c.Cip_Department_Code and a.Desig_code = d.id and a.Doc_QuaCode = e.id   " +
                  " and a.sf_code = '" + sf_code + "' and a.ActiveFlg=0     " +
                  swhere +
                  "order by id desc";

            }

           

            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }

        public DataSet getcipZoomTotal_Apex(string sf_code, string terr_code, string type)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;
            string swhere = string.Empty;



            if (terr_code != "-1")
            {
                swhere = " and v.Territory_Code = '" + terr_code + "' ";
            }



            strQry = " select distinct a.id, a.name,a.Qua_Name,a.Department_Name,a.Designation_Name,a.Type, " +
                     " (select territory_name from mas_territory_creation where sf_code='" + sf_code + "'  and Territory_Code =v.Territory_Code) as Territory_Name, " +
                     " (IsNull(Address1, '') + CHAR(13) + CHAR(10) + IsNull(Address2, '') " +
                     " + CHAR(13) + CHAR(10) + IsNull(Address3, '')) Address,a.Email_Work,a.Mobile from Mas_CIP a, Mas_Doc_Class b,Mas_CIP_Department c, Mas_CIP_Designation d,Mas_CIP_Qualification e, " +
                     "  Mas_Hospital v " +
                     " where a.cls_code = b.Doc_ClsCode " +
                     " and cast(v.Hospital_Code as varchar) = replace(a.Hospital_Code, ',', '') " +
                     " and a.Depart_code = c.Cip_Department_Code and a.Desig_code = d.id and a.Doc_QuaCode = e.id " +
                     " and a.sf_code = '" + sf_code + "' and a.ActiveFlg=0   " +
                    swhere +
                     "order by id desc";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public DataSet getCIPCategory(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = "SELECT Category_Id Doc_ClsCode,Category_Name Doc_ClsName FROM  Mas_CIP_Category " +
                    " WHERE Active_Flag = 0 AND Division_Code = '" + divcode + "' ORDER BY Category_Id";
            try
            {
                dsDocCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCat;
        }
        public int getTerr_Class_Count_Apex(string Territory_Code, string cls_code, string sf_code)
        {

            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();
                //strQry = "; with cte as(select DISTINCT id, name, a.Hospital_Code,b.Territory_Code from Mas_CIP a INNER JOIN Mas_Hospital b " +
                //   "ON cast(b.Hospital_Code as varchar) = replace(a.Hospital_Code, ',', '')  AND a.sf_code = b.sf_code WHERE " +
                //   "a.sf_code ='" + sf_code + "' AND    a.cls_code ='" + cls_code + "' and Hospital_Active_Flag = 0 AND ActiveFlg = 0 " +
                //   "GROUP BY a.Hospital_Code,id,name,b.Territory_Code) " +
                //   "select count(id)from cte where Territory_Code like '%" + Territory_Code + "%'";


                strQry = "select COUNT(id)from mas_cip where ActiveFlg = 0 and Territory_Code like '%" + Territory_Code + "%' " +
                        "and cls_code ='" + cls_code + "' and sf_code = '" + sf_code + "'";


                iReturn = db.Exec_Scalar(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public int getTerr_Qual_Count_Apex(string Territory_Code, string Qua_code, string sf_code)
        {

            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();


                //strQry = ";with cte as(select id,name,a.Hospital_Code,b.Territory_Code from Mas_CIP a,Mas_Hospital b where a.sf_code='" + sf_code + "'  and a.sf_code=b.sf_code and a.Doc_QuaCode='" + Qua_code + "' and " +
                //         " CHARINDEX(',' + cast(b.Hospital_Code as varchar) + ',', ',' + replace(a.Hospital_Code, ',', ',')) > 0 " +
                //         " GROUP BY a.Hospital_Code,id,name,b.Territory_Code) " +
                //         " select count(id)from cte where Territory_Code like '%" + Territory_Code + "%'";


                strQry = "select COUNT(id)from mas_cip where ActiveFlg = 0 and Territory_Code like '%" + Territory_Code + "%' " +
                       "and Doc_QuaCode ='" + Qua_code + "' and sf_code = '" + sf_code + "'";


                iReturn = db.Exec_Scalar(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public int getTerr_Depart_Count_Apex(string Territory_Code, string Depart, string sf_code)
        {

            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                //strQry = ";with cte as(select id,name,a.Hospital_Code,b.Territory_Code from Mas_CIP a,Mas_Hospital b where a.sf_code='" + sf_code + "'  and a.sf_code=b.sf_code and a.Depart_code='" + Depart + "' and " +
                //        " CHARINDEX(',' + cast(b.Hospital_Code as varchar) + ',', ',' + replace(a.Hospital_Code, ',', ',')) > 0 " +
                //        " GROUP BY a.Hospital_Code,id,name,b.Territory_Code) " +
                //        " select count(id)from cte where Territory_Code like '%" + Territory_Code + "%'";

                strQry = "select COUNT(id)from mas_cip where ActiveFlg = 0 and Territory_Code like '%" + Territory_Code + "%' " +
                     "and Depart_code ='" + Depart + "' and sf_code = '" + sf_code + "'";

                iReturn = db.Exec_Scalar(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }

        public int getTerr_Desig_Count_Apex(string Territory_Code, string Desig, string sf_code)
        {

            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                //strQry = ";with cte as(select id,name,a.Hospital_Code,b.Territory_Code from Mas_CIP a,Mas_Hospital b where a.sf_code='" + sf_code + "'  and a.sf_code=b.sf_code and a.Desig_code='" + Desig + "' and " +
                //         " CHARINDEX(',' + cast(b.Hospital_Code as varchar) + ',', ',' + replace(a.Hospital_Code, ',', ',')) > 0 " +
                //         " GROUP BY a.Hospital_Code,id,name,b.Territory_Code) " +
                //         " select count(id)from cte where Territory_Code like '%" + Territory_Code + "%'";


                strQry = "select COUNT(id)from mas_cip where ActiveFlg = 0 and Territory_Code like '%" + Territory_Code + "%' " +
                        "and Desig_code ='" + Desig + "' and sf_code = '" + sf_code + "'";

                iReturn = db.Exec_Scalar(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public int getTerr_Cat_Count_Apex(string Territory_Code, string cat, string sf_code)
        {

            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                //strQry = ";with cte as(select id,name,a.Hospital_Code,b.Territory_Code from Mas_CIP a,Mas_Hospital b where a.sf_code='" + sf_code + "'  and a.sf_code=b.sf_code and a.Desig_code='" + Desig + "' and " +
                //         " CHARINDEX(',' + cast(b.Hospital_Code as varchar) + ',', ',' + replace(a.Hospital_Code, ',', ',')) > 0 " +
                //         " GROUP BY a.Hospital_Code,id,name,b.Territory_Code) " +
                //         " select count(id)from cte where Territory_Code like '%" + Territory_Code + "%'";


                strQry = "select COUNT(id)from mas_cip where ActiveFlg = 0 and Territory_Code like '%" + Territory_Code + "%' " +
                        "and Category_Id ='" + cat + "' and sf_code = '" + sf_code + "'";

                iReturn = db.Exec_Scalar(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }

    }


}
