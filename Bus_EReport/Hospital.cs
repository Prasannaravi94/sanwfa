using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data;
using DBase_EReport;
using System.Configuration;

namespace Bus_EReport
{
    public class Hospital
    {
        private string strQry = string.Empty;

        public int RecordCount(string sf_code)
        {
            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Hospital_Code) FROM Mas_Hospital WHERE Sf_Code = '" + sf_code + "' and Hospital_Active_Flag=0";
                iReturn = db.Exec_Scalar(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public int RecordAdd_ChemMap(string Hospital_Code, string Chemists_Code, string Sf_Code, string Division_Code)
        {
            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "INSERT INTO Map_Hos_Chemists(Hospital_Code,Sf_Code,Chemists_Code,Division_Code, " +
                         " Created_Date, Last_Updated_Date)VALUES('" + Hospital_Code + "', '" + Sf_Code + "', " +
                         " '" + Chemists_Code + "','" + Division_Code + "',getdate(), getdate())";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                //throw ex;
            }

            return iReturn;
        }
        public bool HosChemist_RecordExist(string Sf_Code, string Hospital_Code)
        {
            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "Select count(*) from Map_Hos_Chemists " +
                         " where Sf_Code ='" + Sf_Code + "' and Hospital_Code ='" + Hospital_Code + "' ";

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
        public int RecordUpdateHosChemistsMap(string Sf_Code, string Hospital_Code, string Division_Code)
        {
            int iReturn = -1;

            if (Sf_Code != string.Empty)
            {
                try
                {

                    DB_EReporting db = new DB_EReporting();

                    strQry = "DELETE FROM Map_Hos_Chemists WHERE Hospital_Code = '" + Hospital_Code + "' " +
                             " AND Sf_Code = '" + Sf_Code + "' AND Division_Code='" + Division_Code + "'";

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
            return iReturn;
        }
        public DataSet getChemistfor_MapHos(string Hospital_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;
            strQry = " select Chemists_Code from Map_Hos_Chemists " +
                      " where Hospital_Code ='" + Hospital_Code + "' ";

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
        public DataSet Map_Hos_Chemists(string Sf_Code, string Division_Code, string Hospital_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHos_ListedDr = null;

            strQry = "Select * from Map_Hos_Chemists " +
                         " where Sf_Code ='" + Sf_Code + "' and Division_Code ='" + Division_Code + "' " +
                         " and Hospital_Code='" + Hospital_Code + "'";

            try
            {
                dsHos_ListedDr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHos_ListedDr;
        }
        public int RecordUpdateHosLstdDrMapnew(string code, string Division_Code, string ListedDR)
        {
            int iReturn = -1;

            if (code != string.Empty)
            {
                try
                {
                    DB_EReporting db = new DB_EReporting();
                    strQry = "DELETE FROM Map_Hos_ListedDr WHERE  " +
                             " Sf_Code = '" + code + "' AND Division_Code='" + Division_Code + "' AND ListedDrCode='" + ListedDR + "'";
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
            return iReturn;
        }


        public int DeActivate_Map_Dr_Hospital(string dr_code, int iflag, string div_code, string code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Map_Hos_ListedDr " +
                         " SET MapHos_Active_Flag = '" + iflag + "' , " +
                         " Deactivated_Date = getdate() " +
                         " WHERE listeddrcode = '" + dr_code + "' and sf_code = '" + code + "' and Division_code='" + div_code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }

        public int DeActivate_Mas_Hospital(string Hos_code, int iflag, string div_code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_Hospital " +
                         "SET Hospital_Active_Flag = '" + iflag + "' ," +
                         "Hospital_DeActivate_Date = getdate() " +
                         "WHERE Hospital_Code = '" + Hos_code + "' and Division_code = '" + div_code + "'";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public bool RecordExist(string Hospital_Name, string sf_code)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Hospital_Name) FROM Mas_Hospital WHERE Hospital_Name='" + Hospital_Name + "' AND sf_code='" + sf_code + "'";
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
        public bool RecordExist(string Hospital_Code, string Hospital_Name, string sf_code)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Hospital_Name) FROM Mas_Hospital WHERE Hospital_Name = '" + Hospital_Name + "' AND Hospital_Code!='" + Hospital_Code + "' AND sf_code='" + sf_code + "' ";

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
        public DataSet getHospcls(string divcode)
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

        public DataSet getHospital_Listeddr(string divcode, string sf_code,string Drcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            strQry = "SELECT t.Hospital_Code, t.Hospital_Name, "+
                     "count(h.ListedDrCode)cnt into #temp "+ 
                     "FROM mas_hospital t,Map_Hos_ListedDr h where CHARINDEX(cast(t.Hospital_Code as varchar), h.Hospital_Code) > 0 "+
                     "and t.SF_Code = h.Sf_Code and t.Hospital_Active_Flag = 0  and t.Sf_Code = '" + sf_code + "' "+
                     "AND t.Hospital_Code  in (select distinct Hospital_Code from Map_Hos_ListedDr where ListedDrCode = '" + Drcode + "' and sf_code = '" + sf_code + "' and MapHos_Active_Flag = 1) "+
                     "and MapHos_Active_Flag = 0 group by t.Hospital_Code,t.Hospital_Name " +
                     "select* from #temp where cnt=0 ORDER BY Hospital_Name " +
                     "drop table #temp ";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        public DataSet getHospital_terrCls(string sfcode, string terr_code, string cls_code, string type)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;
            string swhere = string.Empty;
            if ((type == "0") && (cls_code != ""))
            {
                swhere = " and d.class = '" + cls_code + "' ";
            }
            if (terr_code != "-1")
            {
                swhere = swhere + " and d.Territory_Code = '" + terr_code + "' ";
            }

            strQry = "SELECT d.Hospital_Code,d.Hospital_Name,d.Hospital_Contact,c.Doc_ClsName,t.Territory_Code, t.territory_Name FROM " +
                        "Mas_Hospital d, Mas_Territory_Creation t,Mas_Doc_Class c " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code and d.class=c.Doc_ClsCode  " +
                        "and d.Hospital_Active_Flag = 0" +
                          swhere +
                     "order by Hospital_Code desc";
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

                strQry = "select COUNT(Hospital_code) from Mas_Hospital " +
                         "where Hospital_Active_Flag=0 and Territory_Code = '" + Territory_Code + "' " +
                         "and class = '" + cls_code + "' and sf_code = '" + sf_code + "'  ";

                iReturn = db.Exec_Scalar(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public int RecordAdd(string Hospital_Name, string Hospital_Address1, string Hospital_Contact, string Hospital_Phone, string Hospital_Terr, string Class_Name, string sf_code)
        {
            int iReturn = -1;

            if (!RecordExist(Hospital_Name, sf_code))
            {
                try
                {

                    DB_EReporting db = new DB_EReporting();

                    int Division_Code = -1;
                    int Hospital_Code = -1;

                    strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
                    Division_Code = db.Exec_Scalar(strQry);

                    //strQry = "SELECT ISNULL(MAX(Hospital_Code),0)+1 FROM Mas_Hospital WHERE Division_Code = '" + Division_Code + "' ";
                    strQry = "SELECT ISNULL(MAX(Hospital_Code),0)+1 FROM Mas_Hospital ";
                    Hospital_Code = db.Exec_Scalar(strQry);

                    strQry = "insert into Mas_Hospital (Hospital_Code,Hospital_Name,Hospital_Address1,Hospital_Phone,Hospital_Contact, Territory_Code,Class, " +
                             " Division_Code, Sf_Code, Hospital_Active_Flag, Created_Date,UNIQUE_ID) " +
                             " VALUES('" + Hospital_Code + "', N'" + Hospital_Name + "', N'" + Hospital_Address1 + "', '" + Hospital_Phone + "', " +
                             " N'" + Hospital_Contact + "',  '" + Hospital_Terr + "','" + Class_Name + "', '" + Division_Code + "','" + sf_code + "', 0, getdate(),(SELECT MAX( UNIQUE_ID )+1 FROM Mas_Hospital where division_code='" + Division_Code + "' ))";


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
            return iReturn;
        }

        public int DeActivate(string Hospital_code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_Hospital " +
                            " SET Hospital_Active_Flag=1 , " +
                            " Hospital_deactivate_date = getdate() " +
                            " WHERE Hospital_Code = '" + Hospital_code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public int ReActivate(string Hospital_code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_Hospital " +
                            " SET Hospital_Active_Flag=0 , " +
                            " LastUpdt_Date = getdate() " +
                            " WHERE Hospital_Code = '" + Hospital_code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }

        public int BulkEdit(string str, string Hospital_Code)
        {
            int iReturn = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();
                strQry = "UPDATE Mas_Hospital SET " + str + "  Where Hospital_Code='" + Hospital_Code + "'";
                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }

        public DataSet getTerritory_Hospital(string Hospital_code, string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            strQry = "SELECT Territory_Code,Class FROM  Mas_Hospital " +
                     " WHERE Hospital_Code='" + Hospital_code + "' AND sf_Code= '" + sf_code + "' ";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }



        public DataSet getHospitalDetails(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            strQry = "SELECT Hospital_Code, Hospital_Name, Hospital_Address1, Hospital_Contact, Territory_Code,Class, Hospital_Phone, Hospital_Fax, Hospital_EMail, Hospital_Mobile,Hospital_Special_No" +
                        " FROM Mas_Hospital " +
                        " WHERE Sf_Code =  '" + sfcode + "' " +
                        " AND Hospital_Active_Flag = 0";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        // Sorting For the HospitalList 
        public DataTable getHospitallist_DataTable(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtHospital = null;

            //strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.territory_Name FROM " +
            //            "Mas_Hospital d, Mas_Territory_Creation t " +
            //            "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
            //            "and d.Hospital_Active_Flag = 0";

            strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
                "from DCRMain_Trans a,DCRDetail_CSH_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
                "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
                "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +
                "select a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code, t.territory_Name, " +
                "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
                "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0)as cipcnt, " +
                "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
                "and h.Sf_Code='" + sfcode + "')as Drcnt ,dte " +
                "from Mas_Territory_Creation t, Mas_Hospital a left join #ddt1  d  on  d.Trans_Detail_Info_Code=a.Hospital_code where " +
                "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code " +
                "and a.Hospital_Active_Flag = 0 order by a.Hospital_code " +
                "select * from #ddt1 drop table #ddt1  ";
            try
            {
                dtHospital = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dtHospital;
        }
        public DataTable getHospitallist_DataTable1(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtHospital = null;

            //strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.territory_Name FROM " +
            //            "Mas_Hospital d, Mas_Territory_Creation t " +
            //            "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
            //            "and d.Hospital_Active_Flag = 0";

            strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
                "from DCRMain_Trans a,DCRDetail_CSH_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
                "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
                "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +
                "select a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code, t.territory_Name,c.name, " +
                "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
                "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0)as cipcnt, " +
                "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
                "and h.Sf_Code='" + sfcode + "')as Drcnt ,dte " +
                "from Mas_Territory_Creation t,Mas_CIP c, Mas_Hospital a left join #ddt1  d  on  d.Trans_Detail_Info_Code=a.Hospital_code where " +
                "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code and cast(a.Hospital_Code as varchar)=c.Hospital_Code " +
                "and a.Hospital_Active_Flag = 0 order by a.Hospital_code " +
                "select * from #ddt1 drop table #ddt1  ";
            try
            {
                dtHospital = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dtHospital;
        }


        public DataTable getHospitallist_DataTable_New(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtHospital = null;

            //strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.territory_Name FROM " +
            //            "Mas_Hospital d, Mas_Territory_Creation t " +
            //            "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
            //            "and d.Hospital_Active_Flag = 0";

            //strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
            //    "from DCRMain_Trans a,DCRDetail_CSH_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
            //    "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
            //    "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +
            //     "select l.sf_code,l.ListedDr_Name,h.Hospital_Code into #ddt2 FROM Mas_ListedDr l inner join Map_Hos_ListedDr a on l.ListedDrCode=a.ListedDrCode  and l.ListedDr_Active_Flag=0  inner join Mas_Hospital h on h.Hospital_Code=a.Hospital_Code  where h.Sf_Code=a.Sf_Code " +
            //    "select a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code, t.territory_Name,c.name,STUFF ((SELECT ',' + ListedDr_Name FROM #ddt2 h  where h.Sf_Code=a.Sf_Code   and h.Hospital_Code=a.Hospital_Code FOR XML PATH('')), 1, 1, '') ListedDr_Name,  " +
            //    "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
            //    "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0)as cipcnt, " +
            //    "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
            //    "and h.Sf_Code='" + sfcode + "')as Drcnt ,dte " +
            //    "from Mas_Territory_Creation t,Mas_CIP c, Mas_Hospital a  left join #ddt1 d  on  d.Trans_Detail_Info_Code=a.Hospital_code where " +
            //    "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code and cast(a.Hospital_Code as varchar)=c.Hospital_Code " +
            //    "and a.Hospital_Active_Flag = 0 order by a.Hospital_code " +
            //    "select * from #ddt1 drop table #ddt1  " +
            //    "select* from #ddt2 drop table #ddt2 ";

            strQry = "select a.Sf_Code,Trans_Detail_Info_Code, max(distinct convert(varchar(10), a.Activity_Date, 103)) dte into #ddt1 " +
                  " from DCRMain_Trans a,DCRDetail_CSH_Trans b  LEFT OUTER JOIN Mas_Hospital h on b.Trans_Detail_Info_Code = h.Hospital_Code where a.Trans_SlNo = b.Trans_SlNo  and  " +
                  "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date) = YEAR(GETDATE()) " +
                  "and a.Sf_Code = '" + sfcode + "' group by Trans_Detail_Info_Code, a.Sf_Code " +

                  "select l.sf_code, l.ListedDr_Name, h.Hospital_Code into #ddt2 FROM Mas_ListedDr l inner join Map_Hos_ListedDr a on l.ListedDrCode=a.ListedDrCode  and l.ListedDr_Active_Flag=0  inner join Mas_Hospital h on h.Hospital_Code=a.Hospital_Code  where h.Sf_Code=l.Sf_Code " +

                  "select name, p.sf_code, p.Hospital_Code  into #ddt3  from mas_cip p left outer join Mas_Hospital h on p.Hospital_Code=CAST(h.Hospital_Code as varchar)  where  p.sf_code=h.sf_code " +

                  "select a.Sf_Code, a.Hospital_code, a.Hospital_Name, a.Hospital_Contact, t.territory_Name,a.Hospital_Address1, (select c.name from #ddt3 c where c.sf_code=a.Sf_Code and c.Hospital_Code=cast(a.Hospital_Code as varchar)) name , " +
                  "STUFF ((SELECT  ',' +ListedDr_Name  FROM #ddt2 h  where h.Sf_Code=a.Sf_Code   and h.Hospital_Code=a.Hospital_Code FOR XML PATH('')), 1, 1, '') ListedDr_Name , " +
                  "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar), c.Hospital_Code) > 0  and c.Sf_Code ='" + sfcode + "' and ActiveFlg = 0) as cipcnt, " +
                 " (select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code = h.Hospital_Code and h.Sf_Code = '" + sfcode + "')as Drcnt , " +
                  "(select dte from #ddt1 d where d.Trans_Detail_Info_Code= a.Hospital_Code AND d.Sf_Code=a.sf_code ) dte " +
                  "from Mas_Territory_Creation t, Mas_Hospital a  where a.Sf_Code = '" + sfcode + "'  and a.Territory_Code = t.Territory_Code " +
                    "and a.Hospital_Active_Flag = 0 order by a.Hospital_code " +
                    "select* from #ddt2 drop table #ddt2 " +
                    "select* from #ddt3 drop table #ddt3 " +
                    "select* from #ddt1 drop table #ddt1 ";
            try
            {
                dtHospital = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dtHospital;
        }


        //sorting Reactivation
        public DataTable getHospitallist_DataTable_ReAct(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtHospital = null;

            strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.territory_Name FROM " +
                        "Mas_Hospital d, Mas_Territory_Creation t " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                        "and d.Hospital_Active_Flag = 1";
            try
            {
                dtHospital = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dtHospital;
        }

        public DataTable getHospitallistAlpha_DataTable(string sfcode, string sAlpha)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtHospital = null;
            //strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.territory_Name FROM " +
            //              "Mas_Hospital d, Mas_Territory_Creation t " +
            //              "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
            //              "and d.Hospital_Active_Flag = 0" +
            //              " AND LEFT(d.Hospital_Name,1) = '" + sAlpha + "' " +
            //         " ORDER BY 2";

            strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
                    "from DCRMain_Trans a,DCRDetail_CSH_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
                    "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
                    "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +
                    "select a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code, t.territory_Name, " +
                    "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
                    "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0)as cipcnt, " +
                    "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
                    "and h.Sf_Code='" + sfcode + "')as Drcnt ,dte " +
                    "from Mas_Territory_Creation t, Mas_Hospital a left join #ddt1  d  on  d.Trans_Detail_Info_Code=a.Hospital_code where " +
                    "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code " +
                    "and a.Hospital_Active_Flag = 0  and  LEFT(a.Hospital_Name,1) = '" + sAlpha + "'" +
                    "select * from #ddt1 drop table #ddt1  ";
            try
            {
                dtHospital = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dtHospital;
        }

        public DataTable getHospitallistAlpha_DataTable_New(string sfcode, string sAlpha)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtHospital = null;
            //strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.territory_Name FROM " +
            //              "Mas_Hospital d, Mas_Territory_Creation t " +
            //              "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
            //              "and d.Hospital_Active_Flag = 0" +
            //              " AND LEFT(d.Hospital_Name,1) = '" + sAlpha + "' " +
            //         " ORDER BY 2";

            //strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
            //        "from DCRMain_Trans a,DCRDetail_CSH_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
            //        "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
            //        "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +
            //        "select a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code, t.territory_Name, " +
            //        "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
            //        "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0)as cipcnt, " +
            //        "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
            //        "and h.Sf_Code='" + sfcode + "')as Drcnt ,dte " +
            //        "from Mas_Territory_Creation t, Mas_Hospital a left join #ddt1  d  on  d.Trans_Detail_Info_Code=a.Hospital_code where " +
            //        "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code " +
            //        "and a.Hospital_Active_Flag = 0  and  LEFT(a.Hospital_Name,1) = '" + sAlpha + "'" +
            //        "select * from #ddt1 drop table #ddt1  ";

            strQry = "select a.Sf_Code,Trans_Detail_Info_Code, max(distinct convert(varchar(10), a.Activity_Date, 103)) dte into #ddt1 " +
                   "from DCRMain_Trans a,DCRDetail_CSH_Trans b  LEFT OUTER JOIN Mas_Hospital h on b.Trans_Detail_Info_Code = h.Hospital_Code where a.Trans_SlNo = b.Trans_SlNo  and " +
                    "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date) = YEAR(GETDATE()) " +
                    "and a.Sf_Code ='" + sfcode + "' group by Trans_Detail_Info_Code, a.Sf_Code " +
                    "select a.Sf_Code, a.Hospital_code, a.Hospital_Name, a.Hospital_Contact, t.territory_Name, a.Hospital_Address1," +
                    "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar), c.Hospital_Code) > 0  and c.Sf_Code = '" + sfcode + "' and ActiveFlg = 0) as cipcnt, " +
                     "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code = h.Hospital_Code and h.Sf_Code ='" + sfcode + "')as Drcnt , " +
                       "(select dte from #ddt1 d where d.Trans_Detail_Info_Code= a.Hospital_Code AND d.Sf_Code=a.sf_code ) dte " +
                       "from Mas_Territory_Creation t, Mas_Hospital a  where a.Sf_Code = '" + sfcode + "'  and a.Territory_Code = t.Territory_Code " +
                       "and a.Hospital_Active_Flag = 0 " +
                       "and LEFT(a.Hospital_Name,1) = '" + sAlpha + "'" +
                       "select* from #ddt1 drop table #ddt1 ";


            try
            {
                dtHospital = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dtHospital;
        }
        public DataSet getHospital(string sfcode, string hosp_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact,d.Hospital_Address1,d.Hospital_Phone, t.territory_Name FROM " +
                        "Mas_Hospital d, Mas_Territory_Creation t " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                        "and d.Hospital_Code = '" + hosp_code + "' and d.Hospital_Active_Flag = 0";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }


        public DataSet getHospital(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            //strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.Territory_Code, t.territory_Name FROM " +
            //            "Mas_Hospital d, Mas_Territory_Creation t " +
            //            "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
            //            "and d.Hospital_Active_Flag = 0";

            //strQry = "select a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code, t.territory_Name, " +
            //        "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
            //        "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0)as cipcnt, " +
            //        "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
            //        "and h.Sf_Code='" + sfcode + "')as Drcnt " +
            //        "from Mas_Hospital a, Mas_Territory_Creation t where " +
            //        "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code  " +
            //        "and a.Hospital_Active_Flag = 0 order by a.Hospital_code";

            strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
                    "from DCRMain_Trans a,DCRDetail_CSH_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
                    "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
                    "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +

                    "select a.Sf_Code,a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code,a.Hospital_Address1, t.territory_Name, " +
                    "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
                    "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0)as cipcnt, " +
                    "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
                    "and h.Sf_Code='" + sfcode + "')as Drcnt ,dte " +
                    "from Mas_Territory_Creation t, Mas_Hospital a left join #ddt1  d  on  d.Trans_Detail_Info_Code=a.Hospital_code where " +
                    "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code " +
                    "and a.Hospital_Active_Flag = 0 order by a.Hospital_code " +
                    "select * from #ddt1 drop table #ddt1  ";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        public DataSet getHospital1(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            //strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.Territory_Code, t.territory_Name FROM " +
            //            "Mas_Hospital d, Mas_Territory_Creation t " +
            //            "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
            //            "and d.Hospital_Active_Flag = 0";

            //strQry = "select a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code, t.territory_Name, " +
            //        "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
            //        "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0)as cipcnt, " +
            //        "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
            //        "and h.Sf_Code='" + sfcode + "')as Drcnt " +
            //        "from Mas_Hospital a, Mas_Territory_Creation t where " +
            //        "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code  " +
            //        "and a.Hospital_Active_Flag = 0 order by a.Hospital_code";

            strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
                    "from DCRMain_Trans a,DCRDetail_CSH_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
                    "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
                    "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +

                    "select a.Sf_Code,a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code, t.territory_Name,c.name, " +
                    "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
                    "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0)as cipcnt, " +
                    "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
                    "and h.Sf_Code='" + sfcode + "')as Drcnt ,dte " +
                    "from Mas_Territory_Creation t,Mas_CIP c, Mas_Hospital a left join #ddt1  d  on  d.Trans_Detail_Info_Code=a.Hospital_code where " +
                    "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code and cast(a.Hospital_Code as varchar)=c.Hospital_Code " +
                    "and a.Hospital_Active_Flag = 0 order by a.Hospital_code " +
                    "select * from #ddt1 drop table #ddt1  ";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }

        public DataSet getHospital_New(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
                    "from DCRMain_Trans a,DCRDetail_CSH_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
                    "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
                    "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +

                    "select l.sf_code,l.ListedDr_Name,h.Hospital_Code into #ddt2 FROM Mas_ListedDr l inner join Map_Hos_ListedDr a on l.ListedDrCode=a.ListedDrCode  and l.ListedDr_Active_Flag=0  inner join Mas_Hospital h on h.Hospital_Code=a.Hospital_Code  where h.Sf_Code=a.Sf_Code " +
                    "select a.Sf_Code,a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code, t.territory_Name,c.name,STUFF((SELECT ',' + ListedDr_Name FROM #ddt2 h  where h.Sf_Code=a.Sf_Code   and h.Hospital_Code=a.Hospital_Code FOR XML PATH('')), 1, 1, '' ) ListedDr_Name, " +
                    "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
                    "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0)as cipcnt, " +
                    "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
                    "and h.Sf_Code='" + sfcode + "')as Drcnt ,dte " +
                    "from Mas_Territory_Creation t,Mas_CIP c,  Mas_Hospital a  left join #ddt1  d  on  d.Trans_Detail_Info_Code=a.Hospital_code where " +
                    "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code and cast(a.Hospital_Code as varchar)=c.Hospital_Code " +
                    "and a.Hospital_Active_Flag = 0 order by a.Hospital_code " +
                    "select * from #ddt1 drop table #ddt1  " +
                    "select* from #ddt2 drop table #ddt2 ";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }

        public DataSet getHospital_New_All(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;



            strQry = "select a.Sf_Code,Trans_Detail_Info_Code, max(distinct convert(varchar(10), a.Activity_Date, 103)) dte into #ddt1 " +
                    " from DCRMain_Trans a,DCRDetail_CSH_Trans b  LEFT OUTER JOIN Mas_Hospital h on b.Trans_Detail_Info_Code = h.Hospital_Code where a.Trans_SlNo = b.Trans_SlNo  and  " +
                    "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date) = YEAR(GETDATE()) " +
                    "and a.Sf_Code = '" + sfcode + "' group by Trans_Detail_Info_Code, a.Sf_Code " +

                    "select l.sf_code, l.ListedDr_Name, h.Hospital_Code into #ddt2 FROM Mas_ListedDr l inner join Map_Hos_ListedDr a on l.ListedDrCode=a.ListedDrCode  and l.ListedDr_Active_Flag=0  inner join Mas_Hospital h on h.Hospital_Code=a.Hospital_Code  where h.Sf_Code=l.Sf_Code " +

                    "select name, p.sf_code, p.Hospital_Code  into #ddt3  from mas_cip p left outer join Mas_Hospital h on p.Hospital_Code=CAST(h.Hospital_Code as varchar)  where  p.sf_code=h.sf_code " +

                    "select a.Sf_Code, a.Hospital_code, a.Hospital_Name, a.Hospital_Contact, t.territory_Name, (select c.name from #ddt3 c where c.sf_code=a.Sf_Code and c.Hospital_Code=cast(a.Hospital_Code as varchar)) name , " +
                    "STUFF ((SELECT  ',' +ListedDr_Name  FROM #ddt2 h  where h.Sf_Code=a.Sf_Code   and h.Hospital_Code=a.Hospital_Code FOR XML PATH('')), 1, 1, '') ListedDr_Name , " +
                    "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar), c.Hospital_Code) > 0  and c.Sf_Code ='" + sfcode + "' and ActiveFlg = 0) as cipcnt, " +
                   " (select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code = h.Hospital_Code and h.Sf_Code = '" + sfcode + "')as Drcnt , " +
                    "(select dte from #ddt1 d where d.Trans_Detail_Info_Code= a.Hospital_Code AND d.Sf_Code=a.sf_code ) dte " +
                    "from Mas_Territory_Creation t, Mas_Hospital a  where a.Sf_Code = '" + sfcode + "'  and a.Territory_Code = t.Territory_Code " +
                      "and a.Hospital_Active_Flag = 0 order by a.Hospital_code " +
                      "select* from #ddt2 drop table #ddt2 " +
                      "select* from #ddt3 drop table #ddt3 " +
                      "select* from #ddt1 drop table #ddt1 ";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        public DataSet getHospital_New_All_New(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;



            strQry = "EXEC Get_Hospital_Detail '" + sfcode + "'";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        //Reactivation
        public DataSet getHospital_ReAct(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.Territory_Code, t.territory_Name FROM " +
                        "Mas_Hospital d, Mas_Territory_Creation t " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                        "and d.Hospital_Active_Flag = 1";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }

        //alphabetical order  

        public DataSet getHospitaldet(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;
            strQry = "select '1' val,'All' Hospital_Name " +
                     " union " +
                     " select distinct LEFT(Hospital_Name,1) val, LEFT(Hospital_Name,1) Hospital_Name" +
                     " FROM Mas_Hospital " +
                     " WHERE Hospital_Active_Flag=0 " +
                     " AND Sf_Code =  '" + sfcode + "' " +
                     " ORDER BY 1";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        public DataSet gethoscipdrvw(string sf_code, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;
            //strQry = " with cte as(select  Hospital_code,Hospital_Name+'-'+ '('+Hospital_Address1+')' as Hospital_Name from mas_Hospital where sf_code='" + sf_code + "' and Division_Code='" + div_code + "'), " +
            //         "cte2 as " +
            //         "(select a.Hospital_code,a.Hospital_Name,b.ListedDrCode drcnt from Mas_Hospital a,Map_Hos_ListedDr b " +
            //         "where a.sf_code='" + sf_code + "'and a.Hospital_Code=b.Hospital_Code and a.sf_code=b.sf_code  " +
            //         "and a.Division_Code='" + div_code + "' and a.Division_Code=b.Division_Code group by a.Hospital_code,a.Hospital_Name,b.ListedDrCode ), " +
            //         "cte3 as " +
            //         "(select a.Hospital_code,a.Hospital_Name,b.id cipcnt from Mas_Hospital a,Mas_CIP b " +
            //         "where a.sf_code='" + sf_code + "' and (CHARINDEX(',' + CAST(a.Hospital_Code AS VARCHAR(20)) + ',', b.Hospital_Code) > 0 "+
            //         "or CHARINDEX(CAST(a.Hospital_Code AS VARCHAR(20)) + ',', b.Hospital_Code) > 0 "+
            //         "or CAST(a.Hospital_Code AS VARCHAR(20))= b.Hospital_Code) " +
            //         "and a.sf_code=b.sf_code and a.Division_Code='" + div_code + "' and a.Division_Code=b.Division_Code group by a.Hospital_code,a.Hospital_Name,b.id ) " +
            //         "select Row_Number() OVER ( ORDER BY (SELECT 1)) as sno,Hospital_code,Hospital_Name, " +
            //         "(select count(drcnt) from cte2 where Hospital_Code=a.Hospital_Code)LstDr_Cnt, " +
            //         "(select count(cipcnt) from cte3 where Hospital_Code=a.Hospital_Code)CIP_Cnt, " +
            //         "((select count(drcnt) from cte2 where Hospital_Code=a.Hospital_Code)+((select " +
            //         "count(cipcnt) from cte3 where Hospital_Code=a.Hospital_Code)))as total into tmp_tble from cte a order by Hospital_Name asc " +
            //         "select * from tmp_tble " +

            //   "union all select Row_Number() OVER (ORDER BY (SELECT 1)) as sno,10000000,'Total' as Hospital_Name, " +
            //  "sum(cast(LstDr_Cnt as float))as LstDr_Cnt,sum(cast(CIP_Cnt as float))as CIP_Cnt,sum(cast(total as float))as Total " +
            //         "from tmp_tble " +
            //        "drop table tmp_tble";

            strQry = "with cte as(select Hospital_code, Hospital_Name+'-' + '(' + Hospital_Address1 + ')' as Hospital_Name from mas_Hospital where sf_code = '" + sf_code + "' and Division_Code = '" + div_code + "' ), " +
                     "cte2 as "+
                     "(select a.Hospital_code,a.Hospital_Name,b.ListedDrCode drcnt from Mas_Hospital a,Map_Hos_ListedDr b "+
                     "where a.sf_code = '" + sf_code + "' and a.Hospital_Code = b.Hospital_Code and a.sf_code = b.sf_code " +
                     "and a.Division_Code ='" + div_code + "'  and a.Division_Code = b.Division_Code group by a.Hospital_code,a.Hospital_Name,b.ListedDrCode ), " +
                     "cte3 as "+
                    "(select a.Hospital_code,a.Hospital_Name,b.id cipcnt from Mas_Hospital a,Mas_CIP b "+
                     "where a.sf_code = '" + sf_code + "' and(CHARINDEX(',' + CAST(a.Hospital_Code AS VARCHAR(20)) + ',', b.Hospital_Code) > 0 " +
                     "or CHARINDEX(CAST(a.Hospital_Code AS VARCHAR(20)) + ',', b.Hospital_Code) > 0 or CAST(a.Hospital_Code AS VARCHAR(20)) = b.Hospital_Code) "+
                     "and a.sf_code = b.sf_code and a.Division_Code = '" + div_code + "'  and a.Division_Code = b.Division_Code group by a.Hospital_code,a.Hospital_Name,b.id ) " +
                     "select Row_Number() OVER(ORDER BY(SELECT 1)) as sno, Hospital_code, Hospital_Name, "+
                     "(select count(drcnt) from cte2 where Hospital_Code = a.Hospital_Code)LstDr_Cnt, "+
                     "(select count(cipcnt) from cte3 where Hospital_Code = a.Hospital_Code)CIP_Cnt, "+
                     "((select count(drcnt) from cte2 where Hospital_Code = a.Hospital_Code)+((select "+
                     "count(cipcnt) from cte3 where Hospital_Code = a.Hospital_Code)))as total into tmp_tble from cte a order by Hospital_Name asc "+
                     "select* from tmp_tble " +
                    "union all " +
                    "select max(sno) + 1/*Row_Number() OVER (ORDER BY 	 (select 1) ) as*/ as sno,10000000,'Total' as Hospital_Name, "+
                    "sum(cast(LstDr_Cnt as float)) as LstDr_Cnt,sum(cast(CIP_Cnt as float)) as CIP_Cnt,sum(cast(total as float)) as Total " +
                    "from tmp_tble order by sno " +
                    "drop table tmp_tble ";



            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        public DataSet Hos_record(string Hospital_Code, string sf_code, string Type, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            if (Type == "2")
            {

                if (Hospital_Code == "10000000")
                {
                    strQry = "select Row_Number() OVER (ORDER BY (SELECT 1)) as sno,name,Address1,Mobile,b.Hospital_Name,Type,Qua_Name,Department_Name,Designation_Name " +
                             "from Mas_CIP a, Mas_Hospital b where  a.division_code = '"+ div_code + "' and a.sf_code = '"+ sf_code + "' "+
                             "and CHARINDEX(',' + cast(b.Hospital_Code as varchar) + ',', ',' + replace(a.Hospital_Code, ',', ','))> 0 "+
                             "and a.sf_code = b.sf_code";
                }
                else
                {
                    strQry = "select Row_Number() OVER (ORDER BY (SELECT 1)) as sno,name,Address1,Mobile,b.Hospital_Name,Type,Qua_Name,Department_Name,Designation_Name " +
                             "from Mas_CIP a, Mas_Hospital b where (a.Hospital_Code like '"+ Hospital_Code + "' + ',' + '%' or a.Hospital_Code " +
                             "like '%' + ',' + '"+ Hospital_Code + "' + ',' + '%' )  and a.division_code = '"+ div_code + "' and a.sf_code = '"+ sf_code + "' " +
                             "and CHARINDEX(',' + cast(b.Hospital_Code as varchar) + ',', ',' + replace(a.Hospital_Code, ',', ','))> 0 " +
                             "and a.sf_code = b.sf_code";
                }
            }
            else if (Type == "1")
            {

                if (Hospital_Code == "10000000")
                {
                    strQry = "select Row_Number() OVER (ORDER BY (SELECT 1)) as sno,b.ListedDr_Name,b.Hospital_Address,b.Doc_Spec_ShortName,b.Doc_Cat_ShortName, " +
                            "b.Doc_Class_ShortName,b.Doc_Qua_Name from  Map_Hos_ListedDr a,Mas_ListedDr b  " +
                            "where  a.sf_code='" + sf_code + "' and a.Sf_Code=b.Sf_Code and a.Division_Code='" + div_code + "' " +
                            "and a.ListedDrCode=b.ListedDrCode ";
                }
                else
                {
                    strQry = "select Row_Number() OVER (ORDER BY (SELECT 1)) as sno,b.ListedDr_Name,b.Hospital_Address,b.Doc_Spec_ShortName,b.Doc_Cat_ShortName, " +
                             "b.Doc_Class_ShortName,b.Doc_Qua_Name from  Map_Hos_ListedDr a,Mas_ListedDr b  " +
                             "where a.Hospital_Code='" + Hospital_Code + "' and a.sf_code='" + sf_code + "' and a.Sf_Code=b.Sf_Code and a.Division_Code='" + div_code + "' " +
                             "and a.ListedDrCode=b.ListedDrCode ";
                }
            }

            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;

        }
        public DataSet getHospitaldet_Alphabet(string sfcode, string sAlpha)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;
            //strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.territory_Name FROM " +
            //              "Mas_Hospital d, Mas_Territory_Creation t " +
            //              "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
            //              "and d.Hospital_Active_Flag = 0" +
            //              " AND LEFT(d.Hospital_Name,1) = '" + sAlpha + "' " +
            //         " ORDER BY 2";

            strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
                 "from DCRMain_Trans a,DCRDetail_CSH_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
                 "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
                 "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +
                 "select a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code, t.territory_Name, " +
                 "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
                 "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0)as cipcnt, " +
                 "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
                 "and h.Sf_Code='" + sfcode + "')as Drcnt ,dte " +
                 "from Mas_Territory_Creation t, Mas_Hospital a left join #ddt1  d  on  d.Trans_Detail_Info_Code=a.Hospital_code where " +
                 "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code " +
                 "and a.Hospital_Active_Flag = 0  and  LEFT(a.Hospital_Name,1) = '" + sAlpha + "'" +
                 "select * from #ddt1 drop table #ddt1  ";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }

        public DataSet getHospitaldet_Alphabet_New(string sfcode, string sAlpha)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;
            //strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.territory_Name FROM " +
            //              "Mas_Hospital d, Mas_Territory_Creation t " +
            //              "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
            //              "and d.Hospital_Active_Flag = 0" +
            //              " AND LEFT(d.Hospital_Name,1) = '" + sAlpha + "' " +
            //         " ORDER BY 2";

            //strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
            //     "from DCRMain_Trans a,DCRDetail_CSH_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
            //     "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
            //     "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +
            //     "select a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code, t.territory_Name, " +
            //     "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
            //     "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0)as cipcnt, " +
            //     "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
            //     "and h.Sf_Code='" + sfcode + "')as Drcnt ,dte " +
            //     "from Mas_Territory_Creation t, Mas_Hospital a left join #ddt1  d  on  d.Trans_Detail_Info_Code=a.Hospital_code where " +
            //     "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code " +
            //     "and a.Hospital_Active_Flag = 0  and  LEFT(a.Hospital_Name,1) = '" + sAlpha + "'" +
            //     "select * from #ddt1 drop table #ddt1  ";

            strQry = "select a.Sf_Code,Trans_Detail_Info_Code, max(distinct convert(varchar(10), a.Activity_Date, 103)) dte into #ddt1 " +
                   "from DCRMain_Trans a,DCRDetail_CSH_Trans b  LEFT OUTER JOIN Mas_Hospital h on b.Trans_Detail_Info_Code = h.Hospital_Code where a.Trans_SlNo = b.Trans_SlNo  and " +
                    "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date) = YEAR(GETDATE()) " +
                    "and a.Sf_Code ='" + sfcode + "' group by Trans_Detail_Info_Code, a.Sf_Code " +
                    "select a.Sf_Code, a.Hospital_code, a.Hospital_Name, a.Hospital_Contact, t.territory_Name,a.Hospital_Address1, " +
                    "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar), c.Hospital_Code) > 0  and c.Sf_Code = '" + sfcode + "' and ActiveFlg = 0) as cipcnt, " +
                     "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code = h.Hospital_Code and h.Sf_Code ='" + sfcode + "')as Drcnt , " +
                       "(select dte from #ddt1 d where d.Trans_Detail_Info_Code= a.Hospital_Code AND d.Sf_Code=a.sf_code ) dte " +
                       "from Mas_Territory_Creation t, Mas_Hospital a  where a.Sf_Code = '" + sfcode + "'  and a.Territory_Code = t.Territory_Code  and LEFT(a.Hospital_Name,1) = '" + sAlpha + "' " +
                       "and a.Hospital_Active_Flag = 0 " +
                       "select* from #ddt1 drop table #ddt1 ";






            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }



        //
        public int RecordUpdate_Hos(string Hospital_Code, string Hospital_Name,string Hospital_Address, string Hospital_Contact, string Territory_Code, string sf_code)
        {
            int iReturn = -1;
            if (!RecordExist(Hospital_Code, Hospital_Name))
            {
                try
                {

                    DB_EReporting db = new DB_EReporting();

                    strQry = "UPDATE Mas_Hospital " +
                             " SET Hospital_Name = N'" + Hospital_Name + "', " +
                              " Hospital_Address1 = N'" + Hospital_Address + "', " +
                             " Hospital_Contact = N'" + Hospital_Contact + "', " +
                             " Territory_Code = '" + Territory_Code + "'," +
                             " LastUpdt_Date = getdate() " +
                             " WHERE Hospital_Code = '" + Hospital_Code + "' ";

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
            return iReturn;
        }

        public DataSet getEmptyHospital()
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemist = null;

            strQry = " SELECT TOP 10 '' Hospital_Name,'' Hospital_Address1, '' Hospital_Contact, '' Hospital_Phone " +
                     " FROM  sys.tables ";
            try
            {
                dsChemist = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemist;
        }

        //Changes done by Priya


        public int getTerr_Hosp_Count(string Territory_Code)
        {

            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "select COUNT(Hospital_Code) from Mas_Hospital  " +
                         " where Hospital_Active_Flag=0 and Territory_Code = '" + Territory_Code + "' ";

                iReturn = db.Exec_Scalar(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public DataSet getHospitalDetails_terr(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = "SELECT d.Hospital_Code, d.Hospital_Name,d.Hospital_Contact,c.Doc_ClsName, t.Territory_Code, t.territory_Name,Territory_Active_Flag FROM " +
                          "Mas_Hospital d, Mas_Territory_Creation t,Mas_Doc_Class c " +
                          "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code and d.class=c.Doc_ClsCode " +
                          "and d.Hospital_Active_Flag = 0 and t.Territory_Active_Flag = 0";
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

        public DataSet getHospital_terr(string sfcode, string terr_code,string cls_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;


            strQry = "SELECT d.Hospital_Code,d.Hospital_Name,d.Hospital_Contact,c.Doc_ClsName,t.Territory_Code, t.territory_Name,Territory_Active_Flag FROM " +
                        "Mas_Hospital d, Mas_Territory_Creation t,Mas_Doc_Class c " +
                        "WHERE d.Sf_Code =  '" + sfcode + "'and d.class = '" + cls_code + "' and d.Territory_Code  = t.Territory_Code and d.class=c.Doc_ClsCode and d.Territory_Code='" + terr_code + "' " +
                        "and d.Hospital_Active_Flag = 0 and t.Territory_Active_Flag = 0";
            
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

        //Changes Done by Reshmi
        public DataSet getTerritory(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsSF = null;

            strQry = " SELECT 0 as Territory_Code,'---Select---' as Territory_Name " +
                           " UNION " +
                       " SELECT Territory_Code,Territory_Name " +
                       " FROM  Mas_Territory_Creation where Sf_Code='" + sfcode + "'" +
                       " and territory_active_flag=0 ";
            try
            {
                dsSF = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsSF;
        }


        public DataSet getListedHospforName(string sfcode, string Name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            //strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.Territory_Code, t.territory_Name FROM " +
            //            "Mas_Hospital d, Mas_Territory_Creation t " +
            //            "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
            //            "and d.Hospital_Name like '" + Name + "%'" +
            //            "and d.Hospital_Active_Flag = 0";

            strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
                    "from DCRMain_Trans a,DCRDetail_CSH_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
                    "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
                    "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +
                    "select a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code, t.territory_Name, " +
                    "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
                    "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0)as cipcnt, " +
                    "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
                    "and h.Sf_Code='" + sfcode + "')as Drcnt ,dte " +
                    "from Mas_Territory_Creation t, Mas_Hospital a left join #ddt1  d  on  d.Trans_Detail_Info_Code=a.Hospital_code where " +
                    "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code " +
                    "and a.Hospital_Active_Flag = 0  and a.Hospital_Name like '" + Name + "%'" +
                    "select * from #ddt1 drop table #ddt1  ";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        public DataSet getListedHospforName_New(string sfcode, string Name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;




            strQry = "select a.Sf_Code,Trans_Detail_Info_Code, max(distinct convert(varchar(10), a.Activity_Date, 103)) dte into #ddt1 " +
                    "from DCRMain_Trans a,DCRDetail_CSH_Trans b  LEFT OUTER JOIN Mas_Hospital h on b.Trans_Detail_Info_Code = h.Hospital_Code where a.Trans_SlNo = b.Trans_SlNo  and " +
                     "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date) = YEAR(GETDATE()) " +
                     "and a.Sf_Code ='" + sfcode + "' group by Trans_Detail_Info_Code, a.Sf_Code " +
                     "select a.Sf_Code, a.Hospital_code, a.Hospital_Name, a.Hospital_Contact, t.territory_Name,a.Hospital_Address1, " +
                     "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar), c.Hospital_Code) > 0  and c.Sf_Code = '" + sfcode + "' and ActiveFlg = 0) as cipcnt, " +
                      "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code = h.Hospital_Code and h.Sf_Code ='" + sfcode + "')as Drcnt , " +
                        "(select dte from #ddt1 d where d.Trans_Detail_Info_Code= a.Hospital_Code AND d.Sf_Code=a.sf_code ) dte " +
                        "from Mas_Territory_Creation t, Mas_Hospital a  where a.Sf_Code = '" + sfcode + "'  and a.Territory_Code = t.Territory_Code  and a.Hospital_Name like '%" + Name + "%' " +
                        "and a.Hospital_Active_Flag = 0 " +
                        "select* from #ddt1 drop table #ddt1 ";




            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }

        public DataSet getListedChemforTerr(string sfcode, string terr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            //strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.Territory_Code, t.territory_Name FROM " +
            //            "Mas_Hospital d, Mas_Territory_Creation t " +
            //            "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
            //            "and d.Territory_Code = '" + terr_code + "'" +
            //            "and d.Hospital_Active_Flag = 0";



            strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
                    "from DCRMain_Trans a,DCRDetail_CSH_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
                    "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
                    "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +
                    "select a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code, t.territory_Name, " +
                    "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
                    "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0 and t.Territory_Code='" + terr_code + "')as cipcnt, " +
                    "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
                    "and h.Sf_Code='" + sfcode + "')as Drcnt ,dte " +
                    "from Mas_Territory_Creation t, Mas_Hospital a left join #ddt1  d  on  d.Trans_Detail_Info_Code=a.Hospital_code where " +
                    "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code " +
                    "and a.Hospital_Active_Flag = 0 and t.Territory_Code= '" + terr_code + "'" +
                    "select * from #ddt1 drop table #ddt1  ";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;

        }

        public DataSet getListedChemforTerr_New(string sfcode, string terr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;




            strQry = "select a.Sf_Code,Trans_Detail_Info_Code, max(distinct convert(varchar(10), a.Activity_Date, 103)) dte into #ddt1 " +
                    "from DCRMain_Trans a,DCRDetail_CSH_Trans b  LEFT OUTER JOIN Mas_Hospital h on b.Trans_Detail_Info_Code = h.Hospital_Code where a.Trans_SlNo = b.Trans_SlNo  and " +
                     "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date) = YEAR(GETDATE()) " +
                     "and a.Sf_Code ='" + sfcode + "' group by Trans_Detail_Info_Code, a.Sf_Code " +
                     "select a.Sf_Code, a.Hospital_code, a.Hospital_Name, a.Hospital_Contact, t.territory_Name,a.Hospital_Address1, " +
                     "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar), c.Hospital_Code) > 0  and c.Sf_Code = '" + sfcode + "' and ActiveFlg = 0) as cipcnt, " +
                      "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code = h.Hospital_Code and h.Sf_Code ='" + sfcode + "')as Drcnt , " +
                        "(select dte from #ddt1 d where d.Trans_Detail_Info_Code= a.Hospital_Code AND d.Sf_Code=a.sf_code ) dte " +
                        "from Mas_Territory_Creation t, Mas_Hospital a  where a.Sf_Code = '" + sfcode + "'  and a.Territory_Code = t.Territory_Code " +
                        "and a.Hospital_Active_Flag = 0 " +
                        "and t.Territory_Code = '" + terr_code + "'" +
                        "select* from #ddt1 drop table #ddt1 ";


            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;

        }
        public DataTable getDTHospital_Nam(string sfcode, string Name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dsHospital = null;

            //strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.Territory_Code, t.territory_Name FROM " +
            //            "Mas_Hospital d, Mas_Territory_Creation t " +
            //            "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
            //            "and d.Hospital_Name like '" + Name + "%'" +
            //            "and d.Hospital_Active_Flag = 0";

            strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
             "from DCRMain_Trans a,DCRDetail_CSH_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
             "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
             "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +
             "select a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code, t.territory_Name, " +
             "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
             "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0)as cipcnt, " +
             "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
             "and h.Sf_Code='" + sfcode + "')as Drcnt ,dte " +
             "from Mas_Territory_Creation t, Mas_Hospital a left join #ddt1  d  on  d.Trans_Detail_Info_Code=a.Hospital_code where " +
             "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code " +
             "and a.Hospital_Active_Flag = 0  and a.Hospital_Name like '" + Name + "%'" +
             "select * from #ddt1 drop table #ddt1  ";
            try
            {
                dsHospital = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }

        public DataTable getDTHospital_Name_New(string sfcode, string Name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dsHospital = null;

            //strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.Territory_Code, t.territory_Name FROM " +
            //            "Mas_Hospital d, Mas_Territory_Creation t " +
            //            "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
            //            "and d.Hospital_Name like '" + Name + "%'" +
            //            "and d.Hospital_Active_Flag = 0";

            


            strQry = "select a.Sf_Code,Trans_Detail_Info_Code, max(distinct convert(varchar(10), a.Activity_Date, 103)) dte into #ddt1 " +
                    "from DCRMain_Trans a,DCRDetail_CSH_Trans b  LEFT OUTER JOIN Mas_Hospital h on b.Trans_Detail_Info_Code = h.Hospital_Code where a.Trans_SlNo = b.Trans_SlNo  and " +
                     "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date) = YEAR(GETDATE()) " +
                     "and a.Sf_Code ='" + sfcode + "' group by Trans_Detail_Info_Code, a.Sf_Code " +
                     "select a.Sf_Code, a.Hospital_code, a.Hospital_Name, a.Hospital_Contact, t.territory_Name,a.Hospital_Address1, " +
                     "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar), c.Hospital_Code) > 0  and c.Sf_Code = '" + sfcode + "' and ActiveFlg = 0) as cipcnt, " +
                      "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code = h.Hospital_Code and h.Sf_Code ='" + sfcode + "')as Drcnt , " +
                        "(select dte from #ddt1 d where d.Trans_Detail_Info_Code= a.Hospital_Code AND d.Sf_Code=a.sf_code ) dte " +
                        "from Mas_Territory_Creation t, Mas_Hospital a  where a.Sf_Code = '" + sfcode + "'  and a.Territory_Code = t.Territory_Code  and a.Hospital_Name like '%" + Name + "%' " +
                        "and a.Hospital_Active_Flag = 0 " +
                        "select* from #ddt1 drop table #ddt1 ";



            try
            {
                dsHospital = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        public DataTable getDTTerr(string sfcode, string terr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dsHospital = null;

            //strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact, t.Territory_Code, t.territory_Name FROM " +
            //            "Mas_Hospital d, Mas_Territory_Creation t " +
            //            "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
            //            "and d.Territory_Code = '" + terr_code + "'" +
            //            "and d.Hospital_Active_Flag = 0";


            strQry = "select Trans_Detail_Info_Code, max(distinct convert(varchar(10),a.Activity_Date,103)) dte into #ddt1 " +
                    "from DCRMain_Trans a,DCRDetail_CSH_Trans b  where a.Trans_SlNo=b.Trans_SlNo  and  " +
                    "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date)=YEAR(GETDATE()) " +
                    "and a.Sf_Code='" + sfcode + "' group by Trans_Detail_Info_Code " +
                    "select a.Hospital_code,a.Hospital_Name, a.Hospital_Contact, t.Territory_Code, t.territory_Name, " +
                    "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar),c.Hospital_Code)>0 " +
                    "and c.Sf_Code='" + sfcode + "' and ActiveFlg=0 and t.Territory_Code='" + terr_code + "')as cipcnt, " +
                    "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code=h.Hospital_Code " +
                    "and h.Sf_Code='" + sfcode + "')as Drcnt ,dte " +
                    "from Mas_Territory_Creation t, Mas_Hospital a left join #ddt1  d  on  d.Trans_Detail_Info_Code=a.Hospital_code where " +
                    "a.Sf_Code =  '" + sfcode + "' and a.Territory_Code  = t.Territory_Code " +
                    "and a.Hospital_Active_Flag = 0 and t.Territory_Code= '" + terr_code + "'" +
                    "select * from #ddt1 drop table #ddt1  ";
            try
            {
                dsHospital = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;


        }
        public DataTable getDTTerr_New(string sfcode, string terr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dsHospital = null;

        

         


            strQry = "select a.Sf_Code,Trans_Detail_Info_Code, max(distinct convert(varchar(10), a.Activity_Date, 103)) dte into #ddt1 " +
                   "from DCRMain_Trans a,DCRDetail_CSH_Trans b  LEFT OUTER JOIN Mas_Hospital h on b.Trans_Detail_Info_Code = h.Hospital_Code where a.Trans_SlNo = b.Trans_SlNo  and " +
                    "Month(a.Activity_Date) = Month(getdate()) and YEAR (a.Activity_Date) = YEAR(GETDATE()) " +
                    "and a.Sf_Code ='" + sfcode + "' group by Trans_Detail_Info_Code, a.Sf_Code " +
                    "select a.Sf_Code, a.Hospital_code, a.Hospital_Name, a.Hospital_Contact, t.territory_Name,a.Hospital_Address1, " +
                    "(select count(c.Hospital_Code) from mas_cip c where CHARINDEX(cast(a.Hospital_Code as varchar), c.Hospital_Code) > 0  and c.Sf_Code = '" + sfcode + "' and ActiveFlg = 0) as cipcnt, " +
                     "(select count(h.Hospital_Code) from Map_Hos_ListedDr h where a.Hospital_Code = h.Hospital_Code and h.Sf_Code ='" + sfcode + "')as Drcnt , " +
                       "(select dte from #ddt1 d where d.Trans_Detail_Info_Code= a.Hospital_Code AND d.Sf_Code=a.sf_code ) dte " +
                       "from Mas_Territory_Creation t, Mas_Hospital a  where a.Sf_Code = '" + sfcode + "'  and a.Territory_Code = t.Territory_Code " +
                       "and a.Hospital_Active_Flag = 0 " +
                       "and t.Territory_Code = '" + terr_code + "'" +
                       "select* from #ddt1 drop table #ddt1 ";
            try
            {
                dsHospital = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;


        }
        #region Fetch Hospital ddl Territory
        public DataSet getHospitalTerr(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            strQry = "SELECT d.Hospital_Code, d.Hospital_Name + ' - ' + t.territory_Name " +
                    " AS Hospital_Name, " +
                    " d.Hospital_Contact, t.Territory_Code, t.territory_Name FROM " +
                    " Mas_Hospital d, Mas_Territory_Creation t WHERE d.Sf_Code =  '" + sfcode + "' and " +
                    " d.Territory_Code  = t.Territory_Code and d.Hospital_Active_Flag = 0;";

            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        #endregion

        #region get Doctors For Map Hospital
        public DataSet getDoctorsfor_MapHos(string Hospital_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;
            strQry = " select ListedDrCode from Map_Hos_ListedDr " +
                      " where Hospital_Code ='" + Hospital_Code + "' ";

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
        #endregion
        //
        #region Hospital_ListedDr_Map
        public int RecordAdd_DoctorsMap(string Hospital_Code, string Listeddr_Code, string Sf_Code, string Division_Code)
        {
            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "INSERT INTO Map_Hos_ListedDr(Hospital_Code,Sf_Code,ListedDrCode,Division_Code, " +
                         " Created_Date, Last_Updated_Date,MapHos_Active_Flag)VALUES('" + Hospital_Code + "', '" + Sf_Code + "', " +
                         " '" + Listeddr_Code + "','" + Division_Code + "',getdate(), getdate(),0)";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                //throw ex;
            }

            return iReturn;
        }
        public int RecordUpdateHosLstdDrMap(string Sf_Code, string Hospital_Code, string Division_Code)
        {
            int iReturn = -1;

            if (Sf_Code != string.Empty)
            {
                try
                {

                    DB_EReporting db = new DB_EReporting();

                    strQry = "DELETE FROM Map_Hos_ListedDr WHERE Hospital_Code = '" + Hospital_Code + "' " +
                             " AND Sf_Code = '" + Sf_Code + "' AND Division_Code='" + Division_Code + "'";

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
            return iReturn;
        }
        public bool HosDoctors_RecordExist(string Sf_Code, string Hospital_Code)
        {
            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "Select count(*) from Map_Hos_ListedDr " +
                         " where Sf_Code ='" + Sf_Code + "' and Hospital_Code ='" + Hospital_Code + "' ";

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
        public DataSet Map_Hos_ListedDr(string Sf_Code, string Division_Code, string Hospital_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHos_ListedDr = null;

            //strQry = "Select * from Map_Hos_ListedDr " +
            //             " where Sf_Code ='" + Sf_Code + "' and Division_Code ='" + Division_Code + "' " +
            //             " and Hospital_Code='" + Hospital_Code + "'";
            strQry = "Select * from Map_Hos_ListedDr a,Mas_ListedDr b "+
                     "where a.Sf_Code = '"+ Sf_Code + "' and a.Division_Code = '"+ Division_Code + "' "+
                     "and Hospital_Code = '"+ Hospital_Code + "'and a.sf_code = b.sf_code and a.ListedDrCode = b.ListedDrCode "+
                     "and b.ListedDr_Active_Flag = 0";

            try
            {
                dsHos_ListedDr = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHos_ListedDr;
        }
        public DataSet rpHospital_ListedDr_Map(string Sf_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;


            strQry = "select a.ListedDrCode, a.ListedDr_Sl_No, h.Hospital_Code, h.Hospital_Name + ' - ' + t.territory_Name AS Hospital_Name,a.ListedDr_Name, a.Doc_QuaCode,ListedDr_Address1,ListedDr_Address2,ListedDr_Address3, ListedDr_PinCode, a.Doc_Special_Code,a.Doc_Cat_Code,a.Doc_ClsCode,a.Territory_Code, " +
                        " case isnull(ListedDr_DOB,null) when '1900-01-01 00:00:00.000' then null else  ListedDr_DOB end ListedDr_DOB, " +
                        " case  isnull(ListedDr_DOW,null) when '1900-01-01 00:00:00.000'then null else ListedDr_DOW end ListedDr_DOW,ListedDr_Mobile,ListedDr_Email, b.Doc_ClsName,c.Doc_QuaName, d.Doc_Cat_Name,e.Doc_Special_Name, " +
                        " (select Sf_Name from mas_salesforce where sf_code = a.Sf_code) sf_name, " +
                        " (select sf_Designation_Short_Name from mas_salesforce where sf_code = a.Sf_code) sf_Designation_Short_Name, " +
                        " (select Sf_HQ from mas_salesforce where sf_code = a.Sf_code) Sf_HQ, stuff((select ', '+territory_Name from Mas_Territory_Creation t where a.Territory_Code = cast(t.Territory_Code as varchar) and charindex(cast(t.Territory_Code as varchar)+',',a.Territory_Code+',')>0 for XML path('')),1,2,'') Territory_Name  " +
                        " from Mas_ListedDr a, Mas_Doc_Class b, Mas_Doc_Qualification c,Mas_Doctor_Category d, Mas_Doctor_Speciality e, Map_Hos_ListedDr f, Mas_salesforce g, Mas_Hospital h, Mas_Territory_Creation t  " +
                        " where a.Doc_QuaCode = c.Doc_QuaCode and a.Doc_Special_Code = e.Doc_Special_Code and a.Doc_Cat_Code = d.Doc_Cat_Code and a.Doc_ClsCode=b.Doc_ClsCode and g.sf_code=a.sf_code and f.sf_code=a.sf_code and f.ListedDrCode=a.Listeddrcode and f.Hospital_Code = h.Hospital_Code and h.Territory_Code  = t.Territory_Code  and h.Hospital_Active_Flag=0 and (f.MapHos_Active_Flag=0 or f.MapHos_Active_Flag is NULL) and f.Sf_Code='" + Sf_Code + "' order by sf_name";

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
        #endregion
        public int GetHospitalCode()
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT isnull(max(Hospital_Code)+1,'1') Hospital_Code from Mas_Hospital";

                iReturn = db.Exec_Scalar(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public DataSet getListedHospforName_upl(string sfcode, string Name, string addr)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact FROM " +
                        "Mas_Hospital d " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' " +
                        "and d.Hospital_Name = '" + Name + "' and Hospital_Address1='" + addr + "'" +
                        "and d.Hospital_Active_Flag = 0";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        public DataSet getListedHospforName_upl_terr(string sfcode, string Name, string addr,string territory_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            strQry = "SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact FROM " +
                        "Mas_Hospital d " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' " +
                        "and d.Hospital_Name = N'" + Name + "' and Hospital_Address1=N'" + addr + "' and Territory_Code ='"+territory_code+"' " +
                        "and d.Hospital_Active_Flag = 0";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        public DataSet getHospital_transfer(string sfcode, string terr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            //strQry = " SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact,d.Hospital_Address1,d.Hospital_Phone,t.Territory_Code, t.territory_Name FROM " +
            //        " Mas_Hospital d, Mas_Territory_Creation t  " +
            //        " WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code='" + terr_code + "' and d.Territory_Code  = t.Territory_Code  " +
            //        " and d.Hospital_Active_Flag = 0";
            strQry = " SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact,d.Hospital_Address1,d.Hospital_Phone,t.Territory_Code, t.territory_Name,e.cnt TaggedDrCount,f.cnt RightlyMappedDrcount FROM " +
                   " Mas_Hospital d left join (select a.Hospital_Code,COUNT(ListedDrCode)cnt from mas_Hospital a,Map_Hos_ListedDr b where a.Territory_Code='" + terr_code + "' and a.sf_code='" + sfcode + "' and a.Hospital_Code=b.Hospital_Code and Hospital_Active_Flag=0 group by a.Hospital_Code)e on d.Hospital_Code=e.Hospital_Code left join (select a.Hospital_Code,COUNT(b.ListedDrCode)cnt from mas_Hospital a,Map_Hos_ListedDr b,Mas_ListedDr c where a.Territory_Code='" + terr_code + "' and a.sf_code='" + sfcode + "' and a.Hospital_Code=b.Hospital_Code and c.ListedDrCode=b.ListedDrCode and Hospital_Active_Flag=0 and a.Territory_Code=c.Territory_Code group by a.Hospital_Code) f on f.Hospital_Code=d.Hospital_Code, Mas_Territory_Creation t  " +
                   " WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code='" + terr_code + "' and d.Territory_Code  = t.Territory_Code  " +
                   " and d.Hospital_Active_Flag = 0";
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
        public DataTable getHos_transfer(string sfcode, string terr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtChemists = null;

            strQry = " SELECT d.Hospital_Code, d.Hospital_Name, d.Hospital_Contact,d.Hospital_Address1,d.Hospital_Phone,t.Territory_Code, t.territory_Name,'' color FROM " +
                   " Mas_Hospital d, Mas_Territory_Creation t  " +
                   " WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code='" + terr_code + "' and d.Territory_Code  = t.Territory_Code  " +
                   " and d.Hospital_Active_Flag = 0";
            try
            {
                dtChemists = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dtChemists;
        }
        public int Transfer_Hospital(string Hospital_Code,string Hospital_Name, string terr_code, string sf_code, string trans_Code, string from_terr)
        {
            int iReturn = -1;
            int Hospital_id = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();
                strQry = "SELECT ISNULL(MAX(Hospital_Code),0)+1 FROM Mas_Hospital ";
                Hospital_id = db.Exec_Scalar(strQry);

                strQry = "SELECT ISNULL(MAX(id),0)+1 FROM Mas_CIP";
                int MaxCIP_Id = db.Exec_Scalar(strQry);

                //strQry = " select count(id) from Mas_CIP where  Hospital_Code like '" + Hospital_Code + "' + ',' + '%' " +
                //         "   or Hospital_Code like '%' + '," + Hospital_Code + ",' +  '%'";

                strQry = " select id from Mas_CIP where Hospital_Code like '" + Hospital_Code + "' + ',' + '%' " +
                         "   or Hospital_Code like '%' + '," + Hospital_Code + ",' +  '%'";

                int CIP_Id = db.Exec_Scalar(strQry);

                int id = db.Exec_Scalar(strQry);

                DataTable name = null;

                TransferGeoHospital(Hospital_Code, Hospital_id);

                strQry = "insert into Mas_Hospital (Hospital_Code,Hospital_Name,Hospital_Address1,Hospital_Phone,Hospital_Contact, Territory_Code,  " +
                        "Division_Code, Sf_Code, Hospital_Active_Flag, Created_Date) " +
                        "Select '" + Hospital_id + "' - 1 + row_number() over (order by (select NULL)) as  " +
                        "Hospital_Code,Hospital_Name,Hospital_Address1,Hospital_Phone,Hospital_Contact, " +
                        " '" + terr_code + "' as Territory_Code, " +
                        " Division_Code, '" + trans_Code + "' as Sf_Code, '0' as Hospital_Active_Flag, getdate() as Created_Date  " +
                        " from Mas_Hospital a  where  Sf_Code= '" + sf_code + "' and  Territory_Code ='" + from_terr + "' and Hospital_Active_Flag=0 and Hospital_Code='" + Hospital_Code + "'";

                iReturn = db.ExecQry(strQry);


                strQry = "update Mas_Hospital set Hospital_Active_Flag=1,Transfer_MR_Hospital=getdate(), " +
                          "Hospital_DeActivate_Date=getdate() where sf_code = '" + sf_code + "' and  " +
                          "Territory_Code ='" + from_terr + "' and Hospital_Code='" + Hospital_Code + "' and Hospital_Active_Flag=0 ";

                iReturn = db.ExecQry(strQry);

                strQry = "  insert into Mas_CIP (id,sf_code,name,Designation_Name,Qua_Name,Hospital_Code,Hospital_Name,Email_Work,Doc_QuaCode, " +
                            " Deactivated_Date,Type,Department_Name,Desig_code,Depart_code,cls_code,lastupdt_date, " +
                            " Address1,Address2,Address3,Mobile,division_code,ActiveFlg,Created_Date) " +
                            " select '" + MaxCIP_Id + "'-1+ROW_NUMBER()over(order by(select null))as id,'" + trans_Code + "' as sf_code, " +
                            " name,Designation_Name,Qua_Name,'" + Hospital_id + "' as Hospital_Code,'" + Hospital_Name + "' as Hospital_Name,Email_Work,Doc_QuaCode, " +
                            "  Deactivated_Date,Type,Department_Name,Desig_code,Depart_code,cls_code,lastupdt_date, " +
                            " Address1,Address2,Address3,Mobile,division_code,'0' as ActiveFlg,getdate() from Mas_CIP a where  " +
                            " sf_code='" + sf_code + "' and ActiveFlg='0' and  Hospital_Code like '" + Hospital_Code + "' + ',' + '%' " +
                             "  or Hospital_Code like '%' + '," + Hospital_Code + ",' +  '%'";

                iReturn = db.ExecQry(strQry);


                strQry = "select Hospital_Code from Mas_CIP where Hospital_Code like '" + Hospital_Code + "' + ',' + '%' " +
                         "  or Hospital_Code like '%' + '," + Hospital_Code + ",' +  '%' ";
                name = db.Exec_DataTable(strQry);
                if (name.Rows.Count > 0)
                {
                    strQry = " update Mas_CIP set Hospital_Code=Replace('"+ Hospital_Code + "',',',''), ActiveFlg='1' " +
                       "  where sf_code='" + sf_code + "' and Hospital_Code like '" + Hospital_Code + "' + ',' + '%' " +
                         "  or Hospital_Code like '%' + '," + Hospital_Code + ",' +  '%' ";
                    iReturn = db.ExecQry(strQry);
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public int Transfer_Hospital_CIP_Ldrs(string Hospital_Code, string Hospital_Name,string terr_code, string sf_code, string trans_Code, string from_terr, string div_code)
        {
            int iReturn = -1;
            //int Hospital_id = -1;
            DB_EReporting db = new DB_EReporting();

            strQry = " EXEC Hopital_Cip_Dr_Transfer '" + Hospital_Code + "','" + Hospital_Name + "', '" + terr_code + "', '" + sf_code + "', '" + trans_Code + "', '" + from_terr + "' ,'" + div_code + "' ";

            try
            {

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public int Transfer_Hospitalcopy(string Hospital_Code, string Hospital_Name, string terr_code, string sf_code, string trans_Code, string from_terr)
        {
            int iReturn = -1;
            int Hospital_id = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();
                strQry = "SELECT ISNULL(MAX(Hospital_Code),0)+1 FROM Mas_Hospital ";
                Hospital_id = db.Exec_Scalar(strQry);

                TransferGeoHospital(Hospital_Code, Hospital_id);

                strQry = "SELECT ISNULL(MAX(id),0)+1 FROM Mas_CIP";
                int MaxCIP_Id = db.Exec_Scalar(strQry);

                strQry = " select count(id) from Mas_CIP where  Hospital_Code like '" + Hospital_Code + "' + ',' + '%' " +
                         "   or Hospital_Code like '%' + '," + Hospital_Code + ",' +  '%'";

                strQry = " select id from Mas_CIP where Hospital_Code like '" + Hospital_Code + "' + ',' + '%' " +
                         "   or Hospital_Code like '%' + '," + Hospital_Code + ",' +  '%'";

                int CIP_Id = db.Exec_Scalar(strQry);

                int id = db.Exec_Scalar(strQry);
                if (id >= 0)
                {

                    strQry = "  insert into Mas_CIP (id,sf_code,name,Designation_Name,Qua_Name,Hospital_Code,Hospital_Name,Email_Work,Doc_QuaCode, " +
                             " Deactivated_Date,Type,Department_Name,Desig_code,Depart_code,cls_code,lastupdt_date, " +
                             " Address1,Address2,Address3,Mobile,division_code,ActiveFlg,Created_Date) " +
                             " select '" + MaxCIP_Id + "'-1+ROW_NUMBER()over(order by(select null))as id,'" + trans_Code + "' as sf_code, " +
                             " name,Designation_Name,Qua_Name,'" + Hospital_Code + ",','" + Hospital_Name + ",',Email_Work,Doc_QuaCode, " +
                             "  Deactivated_Date,Type,Department_Name,Desig_code,Depart_code,cls_code,lastupdt_date, " +
                             " Address1,Address2,Address3,Mobile,division_code,'0' as ActiveFlg,getdate() from Mas_CIP a where  " +
                             " sf_code='" + sf_code + "' and ActiveFlg='0' and  id='" + CIP_Id + "'";

                    iReturn = db.ExecQry(strQry);
                }

                strQry = " insert into Mas_Hospital (Hospital_Code,Hospital_Name,Hospital_Address1,Hospital_Phone,Hospital_Contact, Territory_Code,  " +
                         " Division_Code, Sf_Code, Hospital_Active_Flag, Created_Date) " +
                         " Select '" + Hospital_id + "' - 1 + row_number() over (order by (select NULL)) as  " +
                         " Hospital_Code,Hospital_Name,Hospital_Address1,Hospital_Phone,Hospital_Contact, " +
                         " '" + terr_code + "' as Territory_Code, " +
                         " Division_Code, '" + trans_Code + "' as Sf_Code, '0' as Hospital_Active_Flag, getdate() as Created_Date  " +
                         " from Mas_Hospital a  where  Sf_Code= '" + sf_code + "' and  Territory_Code ='" + from_terr + "' and Hospital_Active_Flag=0 and Hospital_Code='" + Hospital_Code + "'";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public DataSet Missed_List_MRhos(string div_code, string sf_code, int cmon, int cyear, DateTime dtcurrent)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;
            string swhere = string.Empty;

            strQry = " EXEC Missed_Hospital_List '" + div_code + "', '" + sf_code + "', '" + cmon + "', '" + cyear + "', '" + dtcurrent + "'  ";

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
        public DataSet Missed_List_MR_Hospitalname(string div_code, string sf_code, int cmon, int cyear, DateTime dtcurrent, string hoscode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;
            string swhere = string.Empty;

            strQry = " EXEC Missed_Hospital_List_Name '" + div_code + "', '" + sf_code + "', '" + cmon + "', '" + cyear + "', '" + dtcurrent + "','" + hoscode + "'  ";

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
        public DataSet Missed_Hospital_List_terr(string div_code, string sf_code, int cmon, int cyear, DateTime dtcurrent, string terrcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;
            string swhere = string.Empty;

            strQry = " EXEC Missed_Hospital_List_terr '" + div_code + "', '" + sf_code + "', '" + cmon + "', '" + cyear + "', '" + dtcurrent + "','" + terrcode + "'  ";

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
        public DataSet Missed_HospitalCIP_List(string div_code, string sf_code, int cmon, int cyear)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;
            string swhere = string.Empty;

            strQry = " EXEC Missedcall_MissedHospitalCIP '" + div_code + "', '" + sf_code + "', '" + cmon + "', '" + cyear + "'  ";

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
        public DataSet Missed_HospitalCIP_Visitlist(string div_code, string sf_code, int cmon, int cyear)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;
            string swhere = string.Empty;

            strQry = " EXEC Missedcall_VisitHospitalCIP '" + div_code + "', '" + sf_code + "', '" + cmon + "', '" + cyear + "'  ";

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
        public DataSet getPrevious_VisitHos(string sf_code, int imon, int iyr, string Hoscode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsTP = null;
            int imnt1;
            int imnt2;
            int iyear;

            if (imon == 1)
            {
                imnt1 = 12;
                imnt2 = 11;
                iyear = iyr - 1;
            }
            else if (imon == 2)
            {
                imnt1 = 1;
                imnt2 = 12;
                iyear = iyr - 1;
            }
            else
            {
                imnt1 = imon - 1;
                imnt2 = imon - 2;
                iyear = iyr;
            }
            strQry = "select convert(char(10),max(Activity_Date),105)   from DCRMain_Trans  a,DCRDetail_CSH_Trans b  " +
                     " where a.Sf_Code = '" + sf_code + "' and (month(a.Activity_Date)='" + imnt1 + "' or  " +
                     " month(a.Activity_Date)='" + imnt2 + "') and YEAR(a.Activity_Date)='" + iyear + "'  " +
                     " and a.Trans_SlNo = b.Trans_SlNo and b.Trans_Detail_Info_Type=5 and Trans_Detail_Info_Code='" + Hoscode + "'";

            try
            {
                dsTP = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsTP;
        }
        public DataSet Missed_Cal_Monitor_Hospital(string div_code, string sf_code, int cmon, int cyear)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            string swhere = string.Empty;

            strQry = " EXEC Hospital_CallMonitor '" + div_code + "', '" + sf_code + "', '" + cmon + "', '" + cyear + "'  ";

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
        public DataSet getsummaryHos(string div_code, string sf_code, int cmonth, int cyear, DateTime dte)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dscipCls = null;

            string swhere = string.Empty;

            strQry = "EXEC Missed_Call_HospitalSummary '" + div_code + "','" + sf_code + "','" + cmonth + "','" + cyear + "','" + dte + "'";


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
        public DataSet getvisitHos(string div_code, string sf_code, int cmonth, int cyear)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dscipCls = null;

            string swhere = string.Empty;

            strQry = "EXEC Missed_Call_HospitalVisit '" + div_code + "','" + sf_code + "','" + cmonth + "','" + cyear + "'";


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
        //Hospital transfer
        public DataSet getHos_transfrom(string divcode,string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dshos = null;

            strQry = "SELECT 0 as Hospital_code,'--Select--' as Hospital_Name " +
                     "union " +
                     "select Hospital_code,Hospital_Name from mas_hospital where Hospital_Active_Flag=0 and Division_Code='" + divcode + "' and sf_code='"+sf_code+"'";
            try
            {
                dshos = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dshos;
        }

        public DataSet getHos_transto(string divcode, string hosname,string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dshos = null;

            strQry = "SELECT 0 as Hospital_code,'--Select--' as Hospital_Name " +
                     "union " +
                     "select Hospital_code,Hospital_Name from mas_hospital where Hospital_Active_Flag=0 and Division_Code='" + divcode + "' and Hospital_code!='" + hosname + "' and sf_code='"+sf_code+"'";
            try
            {
                dshos = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dshos;
        }

        public DataSet getDocHos_count(string hos_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCls = null;

            strQry = "select COUNT(Hospital_Code) as Hospital_Code from Map_Hos_ListedDr  where Hospital_Code=" + hos_code + "";
            try
            {
                dsDocCls = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCls;
        }

        public DataSet getCipHos_Count(string hos_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCls = null;

            strQry = "select COUNT(Hospital_Code) from mas_cip  where (Hospital_Code like '" + hos_code + ',' + "%'  or Hospital_Code like '%" + ',' + hos_code + ',' + "%')";
            try
            {
                dsDocCls = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocCls;
        }

        public int Update_Dr_Cip(string Hos_from, string Hos_to, string Hos_FName, string Hos_TName, string flag)
        {
            int iReturn = -1;
            //if (!RecordExist(Product_Cat_Code, Product_Cat_SName))
            //{
            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = " UPDATE Map_Hos_ListedDr SET Hospital_Code = '" + Hos_to + "',Transfered_Date = getdate(), " +
                         " Last_Updated_Date = getdate() WHERE Hospital_Code = '" + Hos_from + "' ";

                iReturn = db.ExecQry(strQry);

                strQry = "UPDATE mas_cip SET Hospital_Code = '" + Hos_to + ",', Hospital_Name = '" + Hos_TName + ",',Transfer_MR_CIP = getdate(), " +
                         "LastUpdt_Date = getdate() WHERE Hospital_Code = '" + Hos_from + ",' and Hospital_Name ='" + Hos_FName + ",'  ";

                iReturn = db.ExecQry(strQry);

                strQry = "UPDATE Mas_Hospital " +
                        " SET Hospital_Active_Flag = '" + flag + "' " +
                        " WHERE Hospital_Code = '" + Hos_from + "' and Hospital_Active_Flag=0 ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }//Hospital transfer


        public int TranscampRecordupdate(string Sl_No, string CampName, string venue, string num, string DDate,
          string NobPatientReg, string NobAtte, string nobHos, string Conversion, string treatment, string Remarks)

        {
            int iReturn = -1;


            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = " update Trans_Camp_Entry set Campaign_Name = '" + CampName + "', Camp_Venue ='" + venue + "', Contact_Num='" + num + "',Camp_Date='" + DDate + "', " +
                       " Patient_Reg ='" + NobPatientReg + "', Patient_atte = '" + NobAtte + "',No_of_Pat_Hos ='" + nobHos + "', Patient_Converted='" + Conversion + "', Patient_Treat='" + treatment + "',Patient_Remarks='" + Remarks + "' " +
                       " where  Sl_No='" + Sl_No + "'";


                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }





        public DataSet ViewListedcamp(int Sl_No)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dshstl = null;

            strQry = "select Campaign_Name,Camp_Venue,Contact_Num,convert(varchar,Camp_Date,105)Camp_Date,Patient_Reg,Patient_atte,No_of_Pat_Hos,Patient_Converted,Patient_Treat,Patient_Remarks " +
                      " FROM" + " " +
                      " Trans_Camp_Entry  " +
                        "WHERE Sl_No =  '" + Sl_No + "'  ";
            try
            {
                dshstl = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dshstl;
        }
        public DataSet getName(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;


            strQry = " SELECT 0 as Doc_SubCatCode,'---Select---' as Doc_SubCatName " +
                       " UNION " +
                    " select Doc_SubCatCode,Doc_SubCatName from Mas_Doc_SubCategory " +
                    " where Division_Code ='" + div_code + "' " +
                    " and Doc_SubCat_ActiveFlag =0 ";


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

        public int RecordUpdate(int Campcode, string CampName, string venue, string date, string divcode, string sfcode, string SNo)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Trans_Camp_Entry " +
                         " SET Campaign_Name = '" + CampName + "',Camp_Venue = '" + venue + "',Camp_Date = '" + date + "' " +
                         " WHERE Sl_No = '" + SNo + "'";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }

        public DataSet getCampDetails(string sf_code, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsProCat = null;

            strQry = " SELECT Sl_No,SF_Code,Campaign_Code,Campaign_Name,Camp_Venue,Camp_Date FROM  Trans_Camp_Entry " +
                     " WHERE SF_Code= '" + sf_code + "' and Division_code = '" + div_code + "'  order by Sl_No";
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
        public int RecordAddCampSheet(string div_code, string sf_code, string sf_Name, string Sf_HQ, string sf_Dsg_Sh, string campCode, string CampName,
                   string venue, string num, string DDate, string NobPatientReg, string obAtte, string nobHos, string Conversion, string treatment, string Remarks)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();
                int Sl_No = -1;
                strQry = "SELECT ISNULL(MAX(Sl_No),0)+1 FROM Trans_Camp_Entry ";
                Sl_No = db.Exec_Scalar(strQry);
                strQry = "insert into Trans_Camp_Entry (Sl_No,Division_code,SF_Code,SF_Name,Sf_HQ,SF_Desgn,Campaign_Code,Campaign_Name, " +
                         " Camp_Venue, Contact_Num, Camp_Date, Patient_Reg,Patient_atte,No_of_Pat_Hos, " +
                         " Patient_Converted,Patient_Treat,Patient_Remarks) " +
                         " VALUES('" + Sl_No + "','" + div_code + "', '" + sf_code + "', '" + sf_Name + "', '" + Sf_HQ + "', '" + sf_Dsg_Sh + "', '" + campCode + "', " +
                         " '" + CampName + "', '" + venue + "','" + num + "', '" + DDate + "','" + NobPatientReg + "', " +
                         " '" + obAtte + "' ,'" + nobHos + "','" + Conversion + "','" + treatment + "', '" + Remarks + "')";
                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }

        public int TransferGeoHospital(string Hospital_Code, int Hospital_id)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                DataSet dsHospital = null;
                strQry = "select * from [map_GEO_Hospital] where Hospital_Code = '" + Hospital_Code + "'";
                dsHospital = db.Exec_DataSet(strQry);

                int mapID = -1;
                foreach (DataRow dr in dsHospital.Tables[0].Rows)
                {
                    strQry = "SELECT ISNULL(MAX(MapId),0)+1 FROM map_GEO_Hospital ";
                    mapID = db.Exec_Scalar(strQry);

                    strQry = " Insert into map_GEO_Hospital " +
                            " (MapId, Hospital_Code, lat, long, addrs, StatFlag, Division_code, imge_name) " +
                            " (select '" + mapID + "', '" + Hospital_id + "', lat, long, addrs, StatFlag, Division_code, imge_name from [map_GEO_Hospital] " +
                            " where mapid = '" + dr["MapId"].ToString() + "')";

                    iReturn = db.ExecQry(strQry);
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }

        public DataSet getGeoCount_Hospital(string Hospital_code, string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            strQry = "SELECT hos_geo_count FROM  Mas_Hospital " +
                     " WHERE Hospital_Code='" + Hospital_code + "' AND sf_Code= '" + sf_code + "' ";
            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        #region Hospital business Added By Selva
        public DataSet getHospTerrList(string div_code, string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;


            strQry = "SELECT DISTINCT h.Territory_Code,  " +
                        " stuff((select ', '+territory_Name from Mas_Territory_Creation t " +
                        " where t.SF_Code = h.Sf_Code and charindex(cast(t.Territory_Code as varchar)+',',cast(h.Territory_Code as varchar)+',')>0 for XML path('')),1,2,'') territory_Name  FROM " +
                        " Mas_Hospital h " +
                        " WHERE h.Division_Code='" + div_code + "' AND h.Sf_Code =  '" + sfcode + "'" +
                        " and h.Hospital_Active_Flag = 0" +
                        " order by territory_Name";

            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        public DataSet Trans_Hospital_Business_Productwise(string div_code, string sfcode, string Trans_Month, string Trans_Year, string Terr_Code, string basedOn)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;


            strQry = "EXEC HospitalProductBusinessEntry '" + basedOn + "', '" + div_code + "','" + sfcode + "','" + Terr_Code + "','" + Trans_Month + "','" + Trans_Year + "' ";

            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        public DataSet Trans_Hosp_Bus_HeadExist(string Sf_Code, string lblHospital_Code, string div_code, int Trans_Month, int Trans_Year, string basedOn)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            strQry = "  Declare @basedOn varchar(50) = '" + basedOn + "' " +
                " SELECT h.Trans_sl_No, h.Sf_Code , h.Division_Code,h.Trans_Month,h.Trans_Year, d.Hospital_Code, d.Product_Detail_Name, d.Product_Sale_Unit, d.Product_Quantity, " +
                    " CASE WHEN @basedOn = 'R' THEN ISNULL((d.Product_Quantity * CAST(d.Retailor_Price AS float)), 0) " +
                     " WHEN @basedOn = 'M' THEN ISNULL((d.Product_Quantity * CAST(d.MRP_Price AS float)), 0) " +
                     " WHEN @basedOn = 'D' THEN ISNULL((d.Product_Quantity * CAST(d.Distributor_Price AS float)), 0) " +
                     " WHEN @basedOn = 'N' THEN ISNULL((d.Product_Quantity * CAST(d.NSR_Price AS float)), 0)  " +
                     " WHEN @basedOn = 'T' THEN ISNULL((d.Product_Quantity * CAST(d.Sample_Price AS float)), 0)  " +
                     " END AS value from Trans_hospital_BusinessEntry_Head h INNER JOIN Trans_hospital_BusinessEntry_Details d on  h.Trans_Sl_No = d.Trans_Sl_No where  " +
                    " h.Sf_Code ='" + Sf_Code + "' AND d.Hospital_Code='" + lblHospital_Code + "' AND " +
                    " h.Trans_Month ='" + Trans_Month + "' AND h.Trans_Year='" + Trans_Year + "' AND h.Division_Code ='" + div_code + "' ";

            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        public DataSet Trans_Hosp_Bus_DetailExist(string Sf_Code, string lblHospital_Code, string Product_Code, string div_code, int Trans_Month, int Trans_Year, string basedOn)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            strQry = "  Declare @basedOn varchar(50) = '" + basedOn + "' " +
                     " SELECT h.Sf_Code , h.Division_Code,h.Trans_Month,h.Trans_Year,d.Hospital_Code, d.Product_Detail_Name, d.Product_Sale_Unit, d.Product_Quantity, " +
                     " CASE WHEN @basedOn = 'R' THEN ISNULL((d.Product_Quantity * CAST(d.Retailor_Price AS float)), 0) " +
                     " WHEN @basedOn = 'M' THEN ISNULL((d.Product_Quantity * CAST(d.MRP_Price AS float)), 0) " +
                     " WHEN @basedOn = 'D' THEN ISNULL((d.Product_Quantity * CAST(d.Distributor_Price AS float)), 0) " +
                     " WHEN @basedOn = 'N' THEN ISNULL((d.Product_Quantity * CAST(d.NSR_Price AS float)), 0)  " +
                     " WHEN @basedOn = 'T' THEN ISNULL((d.Product_Quantity * CAST(d.Sample_Price AS float)), 0)  " +
                     " END AS value from Trans_hospital_BusinessEntry_Head h INNER JOIN Trans_hospital_BusinessEntry_Details d on  h.Trans_Sl_No = d.Trans_Sl_No where  " +
                     " h.Sf_Code ='" + Sf_Code + "' AND d.Hospital_Code='" + lblHospital_Code + "' AND d.Product_Code= '" + Product_Code + "' AND  " +
                     " h.Trans_Month ='" + Trans_Month + "' AND h.Trans_Year='" + Trans_Year + "' AND h.Division_Code ='" + div_code + "' ";

            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        public int RecordAddTrans_HospBus_Head(string Sf_Code, int Trans_Month, int Trans_Year, int div_code, string active,
            int lblHospital_Code, string Hospital_Name)
        {
            int iReturn = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "";
                strQry = "INSERT INTO Trans_hospital_BusinessEntry_Head(Sf_Code,Division_Code,Trans_Month,Trans_Year,Created_Date, " +
                        " Hospital_Code, Hospital_Name) VALUES ('" + Sf_Code + "','" + div_code + "','" + Trans_Month + "','" + Trans_Year + "', " +
                        " getDate(),'" + lblHospital_Code + "', '" + Hospital_Name + "')";

                if (strQry != "")
                    iReturn = db.ExecQry(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public int RecordUpdTrans_HospDrBus_Head(string Sf_Code, int Trans_Month, int Trans_Year, int div_code, string active,
           int lblHospital_Code)
        {
            int iReturn = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();

                DateTime Updated_Date = DateTime.Now;
                string sqlUpdated_Date = Updated_Date.ToString("yyyy-MM-dd HH:mm:ss.fff");

                strQry = "";
                strQry = "UPDATE Trans_hospital_BusinessEntry_Head SET Updated_Date='" + sqlUpdated_Date + "' WHERE " +
                        " Sf_Code ='" + Sf_Code + "' AND Hospital_Code='" + lblHospital_Code + "' AND Trans_Month ='" + Trans_Month + "' AND " +
                        " Trans_Year='" + Trans_Year + "' AND Division_Code ='" + div_code + "'";

                if (strQry != "")
                    iReturn = db.ExecQry(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public DataSet Trans_Hosp_Bus_HeadSlNo(string Sf_Code, string lblHospital_Code, string div_code, int Trans_Month, int Trans_Year)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;

            strQry = " SELECT Trans_sl_No from Trans_hospital_BusinessEntry_Head " +
                    " where Sf_Code ='" + Sf_Code + "' AND Hospital_Code='" + lblHospital_Code + "' AND " +
                    " Trans_Month ='" + Trans_Month + "' AND Trans_Year='" + Trans_Year + "' AND Division_Code ='" + div_code + "' ";

            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        public int RecordAddTrans_HospBus_Details(decimal Trans_sl_No, string Sf_Code, int div_code, int lblHospital_Code, string Product_Code, string Product_Detail_Name,
            string Product_Sale_Unit, string Territory_Code, string Territory_Name, int Product_Quantity, double MRP_Price, double Retailor_Price,
            double Distributor_Price, double NSR_Price, double Target_Price, double MRP_Value, double R_Value, double Distributor_Value, double Target_Value, double NSR_Value)
        {
            int iReturn = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "";
                //strQry = "INSERT INTO Trans_hospital_BusinessEntry_Details(Trans_sl_No,Division_Code,Hospital_Code,Territory_Code, Territory_Name,Product_Code, Product_Detail_Name, " +
                //         " Product_Sale_Unit, Product_Quantity,MRP_Price,Retailor_Price,Distributor_Price,NSR_Price,Target_Price,value) " +
                //         " VALUES ('" + Trans_sl_No + "','" + div_code + "','" + lblHospital_Code + "','" + Territory_Code + "', '" + Territory_Name + "', " +
                //         " '" + Product_Code + "', '" + Product_Detail_Name + "', '" + Product_Sale_Unit + "', '" + Product_Quantity + "', '" + MRP_Price + "'," + Retailor_Price + ", " +
                //         " " + Distributor_Price + ", '" + NSR_Price + "','" + Target_Price + "'," + value + ")";

                strQry = "INSERT INTO Trans_hospital_BusinessEntry_Details(Trans_sl_No,Division_Code,Hospital_Code,Territory_Code, Territory_Name,Product_Code, Product_Detail_Name, " +
                       " Product_Sale_Unit, Product_Quantity,MRP_Price,Retailor_Price,Distributor_Price,NSR_Price,Target_Price,MRP_Value,Retailor_Value,Distributor_Value,Target_Value,NSR_Value) " +
                       " VALUES ('" + Trans_sl_No + "','" + div_code + "','" + lblHospital_Code + "','" + Territory_Code + "', '" + Territory_Name + "', " +
                       " '" + Product_Code + "', '" + Product_Detail_Name + "', '" + Product_Sale_Unit + "', '" + Product_Quantity + "', '" + MRP_Price + "'," + Retailor_Price + ", " +
                       " " + Distributor_Price + ", '" + NSR_Price + "','" + Target_Price + "'," + MRP_Value + "," + R_Value + "," + Distributor_Value + "," + Target_Value + "," + NSR_Value + ")";

                if (strQry != "")
                    iReturn = db.ExecQry(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public int RecordUpdTrans_HospBus_Head(string Sf_Code, int Trans_Month, int Trans_Year, int div_code, string active,
int lblHospital_Code)
        {
            int iReturn = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();

                DateTime Updated_Date = DateTime.Now;
                string sqlUpdated_Date = Updated_Date.ToString("yyyy-MM-dd HH:mm:ss.fff");

                strQry = "";
                strQry = "UPDATE Trans_hospital_BusinessEntry_Head SET Updated_Date='" + sqlUpdated_Date + "' WHERE " +
                        " Sf_Code ='" + Sf_Code + "' AND Hospital_Code='" + lblHospital_Code + "' AND Trans_Month ='" + Trans_Month + "' AND " +
                        " Trans_Year='" + Trans_Year + "' AND Division_Code ='" + div_code + "'";

                if (strQry != "")
                    iReturn = db.ExecQry(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public int RecordUpdTrans_HospBus_Details(string Sf_Code, int Trans_Month, int Trans_Year, int div_code, int Hospital_Code, string Product_Code,
      int Product_Quantity, double MRP_Value, double R_Value, double Distributor_Value, double Target_Value, double NSR_Value)
        {
            int iReturn = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "";
                strQry = "UPDATE d SET d.Product_Quantity='" + Product_Quantity + "',d.MRP_Value='" + MRP_Value + "',d.Retailor_Value='" + R_Value + "' " +
                    " ,d.Distributor_Value='" + Distributor_Value + "',d.NSR_Value='" + NSR_Value + "',Target_Value='" + Target_Value + "' FROM " +
                    " Trans_hospital_BusinessEntry_Details d INNER JOIN Trans_hospital_BusinessEntry_Head h ON d.Trans_Sl_No = h.Trans_Sl_No " +
                    " WHERE h.Sf_Code ='" + Sf_Code + "' AND d.Hospital_Code='" + Hospital_Code + "' AND d.Product_Code='" + Product_Code + "' " +
                    " AND Trans_Month ='" + Trans_Month + "' AND Trans_Year='" + Trans_Year + "' AND h.Division_Code ='" + div_code + "'";

                if (strQry != "")
                    iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public int Delete_HospDetailsBusiness(string Sf_Code, string Hospital_Code, string Product_Code, string div_code, int Trans_Month, int Trans_Year)
        {
            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "DELETE d FROM Trans_hospital_BusinessEntry_Details d INNER JOIN Trans_hospital_BusinessEntry_Head h " +
                    " ON d.Trans_Sl_No = h.Trans_Sl_No WHERE h.Sf_Code ='" + Sf_Code + "' AND d.Hospital_Code='" + Hospital_Code + "' AND d.Product_Code= '" + Product_Code + "' " +
                    " AND h.Trans_Month ='" + Trans_Month + "' AND h.Trans_Year='" + Trans_Year + "' AND h.Division_Code ='" + div_code + "'; ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public DataSet HospBus_value(string Sf_Code, string Hospital_Code, string div_code, int Trans_Month, int Trans_Year, string basedOn)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsValue = null;

            strQry = "Declare @basedOn varchar(50) = '" + basedOn + "' " +
                    " ;with cteVal as (SELECT CASE WHEN @basedOn = 'R' THEN ISNULL((d.Product_Quantity * CAST(d.Retailor_Price AS float)), 0) " +
                    "		 WHEN @basedOn = 'M' THEN ISNULL((d.Product_Quantity * CAST(d.MRP_Price AS float)), 0) " +
                    "		 WHEN @basedOn = 'D' THEN ISNULL((d.Product_Quantity * CAST(d.Distributor_Price AS float)), 0) " +
                    "		 WHEN @basedOn = 'N' THEN ISNULL((d.Product_Quantity * CAST(d.NSR_Price AS float)), 0) " +
                    "		 WHEN @basedOn = 'T' THEN ISNULL((d.Product_Quantity * CAST(d.Sample_Price AS float)), 0) " +
                    " END AS Val FROM Trans_hospital_BusinessEntry_Head h " +
                    " INNER JOIN Trans_hospital_BusinessEntry_Details d on  h.Trans_Sl_No = d.Trans_Sl_No where " +
                    " h.Sf_Code ='" + Sf_Code + "' AND d.Hospital_Code='" + Hospital_Code + "' AND " +
                    " h.Trans_Month ='" + Trans_Month + "' AND h.Trans_Year='" + Trans_Year + "' AND h.Division_Code ='" + div_code + "') " +
                    " Select Sum(Val) from cteVal";

            try
            {
                dsValue = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsValue;
        }
        public int RecordCount_count(string sf_code, string div_code)
        {
            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "select count(*) from Mas_ListedDr a left join Map_Hos_ListedDr b on a.listeddrcode=b.ListedDrCode where a.sf_Code='" + sf_code + "' and a.Division_Code='" + div_code + "' and  ListedDr_Active_Flag=0 and b.ListedDrCode is null";
                iReturn = db.Exec_Scalar(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public DataSet RecordCount_count_dev(string sf_code, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;
            strQry = "select ListedDr_Name,Doc_Qua_Name,Doc_Cat_ShortName,Doc_Class_ShortName,Doc_Spec_ShortName,a.listeddrcode,c.Territory_Name from Mas_ListedDr a left join Map_Hos_ListedDr b on a.listeddrcode=b.ListedDrCode,Mas_Territory_Creation c where a.sf_Code='" + sf_code + "' and a.Division_Code='" + div_code + "' and  ListedDr_Active_Flag=0 and b.ListedDrCode is null and c.Territory_Code=a.Territory_Code and Territory_Active_Flag=0";

            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);

            }
            catch (Exception ex)
            {
                throw ex;

            }
            return dsHospital;
        }
        public DataSet hospital_list(string sf_code, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsHospital = null;
            strQry = "select Hospital_Code,Hospital_Name from mas_hospital where sf_code='" + sf_code + "' and Division_Code='" + div_code + "' and Hospital_Active_Flag =0";



            try
            {
                dsHospital = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsHospital;
        }
        public int HospitalDoctorsMap(string Hospital_Code, string Listeddr_Code, string Sf_Code, string Division_Code)
        {
            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "INSERT INTO Map_Hos_ListedDr(Hospital_Code,Sf_Code,ListedDrCode,Division_Code,Created_Date,MapHos_Active_Flag)" +
                    " VALUES('" + Hospital_Code + "', '" + Sf_Code + "', " +
                         " '" + Listeddr_Code + "','" + Division_Code + "',getdate(),0)";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                //throw ex;
            }

            return iReturn;
        }
        #endregion
        public DataSet getHospital_terrOnly(string sfcode, string terr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;


            strQry = "SELECT d.Hospital_Code,d.Hospital_Name,d.Hospital_Contact,c.Doc_ClsName,t.Territory_Code, t.territory_Name FROM " +
                        "Mas_Hospital d, Mas_Territory_Creation t,Mas_Doc_Class c " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code and d.class=c.Doc_ClsCode and d.Territory_Code='" + terr_code + "' " +
                        "and d.Hospital_Active_Flag = 0";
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
        public DataSet getHospital_class(string sfcode, string cls_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;


            strQry = "SELECT d.Hospital_Code,d.Hospital_Name,d.Hospital_Contact,c.Doc_ClsName,t.Territory_Code, t.territory_Name FROM " +
                        "Mas_Hospital d, Mas_Territory_Creation t,Mas_Doc_Class c " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.class = '" + cls_code + "' and d.Territory_Code  = t.Territory_Code and d.class=c.Doc_ClsCode " +
                        "and d.Hospital_Active_Flag = 0";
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
        public DataSet getHospital_terrOnly1(string sfcode, string terr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;


            strQry = "SELECT d.Hospital_Code,d.Hospital_Name,d.Hospital_Contact,c.Doc_ClsName,t.Territory_Code, t.territory_Name FROM " +
                        "Mas_Hospital d, Mas_Territory_Creation t,Mas_Doc_Class c " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code and d.class=c.Doc_ClsCode and d.Territory_Code='" + terr_code + "' " +
                        "and d.Hospital_Active_Flag = 0";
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
    }

}
