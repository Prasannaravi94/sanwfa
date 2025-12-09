using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data;
using DBase_EReport;
using System.Configuration;

namespace Bus_EReport
{
    public class Chemist
    {
        private string strQry = string.Empty;

        public int RecordAdd(string Chemists_Name, string Chemists_Address1, string Chemists_Contact, string Chemists_Phone, string Chemists_Terr,string Chemists_Cat, string Hospital_code, string sf_code)
        {
            int iReturn = -1;
            
            if (!sRecordExist(Chemists_Name, sf_code))
            {
            try
            {

                DB_EReporting db = new DB_EReporting();

                int Division_Code = -1;
                int chemists_code = -1;

                Chemists_Name = Chemists_Name.Replace("  ", " ");

                strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
                Division_Code = db.Exec_Scalar(strQry);

             //   strQry = "SELECT ISNULL(MAX(Chemists_Code),0)+1 FROM Mas_Chemists WHERE Division_Code = '" + Division_Code + "' ";
                strQry = "SELECT ISNULL(MAX(Chemists_Code),0)+1 FROM Mas_Chemists "; 
                chemists_code = db.Exec_Scalar(strQry);

                strQry = "insert into Mas_Chemists (Chemists_Code,Chemists_Name,Chemists_Address1,Chemists_Phone,Chemists_Contact, Territory_Code, " +
                         " Division_Code, Sf_Code, Chemists_Active_Flag, Created_Date,Cat_Code,Hospital_code) " +
                         " VALUES('" + chemists_code + "', N'" + Chemists_Name + "', N'" + Chemists_Address1 + "', '" + Chemists_Phone + "', " +
                         " N'" + Chemists_Contact + "',  '" + Chemists_Terr + "', '" + Division_Code + "','" + sf_code + "', 0, getdate(),'" + Chemists_Cat + "','"+ Hospital_code + "')";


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

        public bool RecordExist(string Chemists_Name)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Chemists_Name) FROM Mas_Chemists WHERE Chemists_Name='" + Chemists_Name + "' ";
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
 
        public int DeActivate(string chem_code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_Chemists " +
                            " SET Chemists_Active_Flag=1 , " +
                            " chemists_deactivate_date = getdate() " +
                            " WHERE Chemists_Code = '" + chem_code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }

        public int ReActivate(string chem_code)
        {
            int iReturn = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = " UPDATE Mas_Chemists" +
                         " SET Chemists_Active_Flag=0, " +
                         " LastUpdt_Date = getdate() " +
                         " where Chemists_Code = '" + chem_code + "' ";
                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public int BulkEdit(string str, string chem_Code)
        {
            int iReturn = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();
                strQry = "UPDATE Mas_Chemists SET " + str + "  Where Chemists_Code='" + chem_Code + "'";
                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }

        public DataSet getTerritory_Chemists(string chem_code, string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = " SELECT Territory_Code,Hospital_Code FROM  Mas_Chemists " +
                      " WHERE Chemists_Code='" + chem_code + "' AND sf_Code= '" + sf_code + "' ";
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

        public DataSet getChemistsDetails(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = "SELECT Chemists_Code, Chemists_Name, Chemists_Address1, Chemists_Contact, Territory_Code, Chemists_Phone, Chemists_Fax, Chemists_EMail, Chemists_Mobile,Hospital_Code" +
                        " FROM Mas_Chemists " +
                        " WHERE Sf_Code =  '" + sfcode + "' " +
                        " AND Chemists_Active_Flag = 0";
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

        public DataSet getChemists(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = "SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Contact,d.Chemists_Address1,d.Chemists_Phone,t.Territory_Code, t.territory_Name FROM " +
                        "Mas_Chemists d, Mas_Territory_Creation t " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                        "and d.Chemists_Active_Flag = 0 order by Chemists_Name";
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
        
        // Sorting For ChemistsList 
        public DataTable getChemistslist_DataTable(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtChemists = null;

            strQry = " SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Contact,d.Chemists_Address1,d.Chemists_Phone, t.territory_Name, "+
                " convert(char(11),d.Created_Date ,103)Created_Date FROM " +
                         "Mas_Chemists d, Mas_Territory_Creation t " +
                         " WHERE d.Sf_Code = '" + sfcode + "' and d.Territory_Code = t.Territory_Code " +
                         " and d.Chemists_Active_Flag = 0";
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

        //sorting Reactivation

        public DataTable getChemistslist_DataTable_ReAct(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtChemists = null;

            strQry = " SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Contact,d.Chemists_Address1,d.Chemists_Phone, t.territory_Name FROM " +
                         "Mas_Chemists d, Mas_Territory_Creation t " +
                         " WHERE d.Sf_Code = '" + sfcode + "' and d.Territory_Code = t.Territory_Code " +
                         " and d.Chemists_Active_Flag = 1";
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

        public DataTable getChemistsAlpha_DataTable(string sfcode, string sAlpha)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtChemists = null;
            strQry = "SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Contact,d.Chemists_Address1,d.Chemists_Phone, t.territory_Name, "+
                " convert(char(11),d.Created_Date ,103)Created_Date FROM " +
                         "Mas_Chemists d, Mas_Territory_Creation t " +
                         "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                         "and d.Chemists_Active_Flag = 0" +
                     " AND LEFT(Chemists_Name,1) = '" + sAlpha + "' " +
                     " ORDER BY 2";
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
        public int RecordCount(string sf_code)
        {
            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Chemists_Code) FROM Mas_Chemists WHERE Sf_Code = '" + sf_code + "' and Chemists_Active_Flag = 0";
                iReturn = db.Exec_Scalar(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }

        public DataSet getChemists(string sfcode,string chemists_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = "SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Contact,d.Chemists_Address1,d.Chemists_Phone, t.territory_Name FROM " +
                        "Mas_Chemists d, Mas_Territory_Creation t " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                        "and d.Chemists_Code = '" + chemists_code + "' and d.Chemists_Active_Flag = 0";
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

        //alphabetical order

        public DataSet getChemist_Alphabet(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();
           
            DataSet dsChemists = null;
            strQry = "select '1' val,'All' Chemists_Name " +
                     " union " +
                     " select distinct LEFT(Chemists_Name,1) val, LEFT(Chemists_Name,1) Chemists_Name" +
                     " FROM Mas_Chemists " +
                     " WHERE Chemists_Active_Flag=0 " +
                     " AND Sf_Code =  '" + sfcode + "' " +
                     " ORDER BY 1";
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

        public DataSet getChemist_Alphabet(string sfcode, string sAlpha)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;
            strQry = "SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Contact,d.Chemists_Address1,d.Chemists_Phone, t.territory_Name FROM " +
                         "Mas_Chemists d, Mas_Territory_Creation t " +
                         "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                         "and d.Chemists_Active_Flag = 0"+
                     " AND LEFT(Chemists_Name,1) = '" + sAlpha + "' " +
                     " ORDER BY 2";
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


        //
        public int RecordUpdate_Chem(string Chemists_Code, string Chemists_Name, string Chemists_Contact, string Territory_Code, string sf_code)
        {
            int iReturn = -1; 
              if (!RecordExist(Chemists_Code,Chemists_Name, sf_code))
            {
            try
            {

                DB_EReporting db = new DB_EReporting();
                Chemists_Name = Chemists_Name.Replace("  ", " ");

                strQry = "UPDATE Mas_Chemists " +
                         " SET Chemists_Name = '" + Chemists_Name + "', " +
                         " Chemists_Contact = '" + Chemists_Contact + "', " +
                         " Territory_Code = '" + Territory_Code + "'," +
                         " LastUpdt_Date = getdate() " +
                         " WHERE Chemists_Code = '" + Chemists_Code + "'  and  sf_code = '" + sf_code + "'";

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
        public DataSet get_Territory(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsSF = null;

            strQry = " SELECT 0 as Territory_Code,'---Select---' as Territory_Name " +
                           " UNION " +
                       " SELECT Territory_Code,Territory_Name " +
                       " FROM  Mas_Territory_Creation where Sf_Code='" + sfcode + "'"+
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

        public DataSet getEmptyChemist()
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemist = null;

            strQry = "SELECT TOP 10 '' Chemists_Code,'' Chemists_Name,'' Chemists_Address1, '' Chemists_Contact, '' Chemists_Phone " +
                     " FROM  sys.tables";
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

        //Chemists Reactivation
        public DataSet getChemists_React(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = "SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Contact,d.Chemists_Address1,d.Chemists_Phone,t.Territory_Code, t.territory_Name FROM " +
                        "Mas_Chemists d, Mas_Territory_Creation t " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                        "and d.Chemists_Active_Flag = 1";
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

        //Changes done by Priya

        public int getTerr_Chem_Count(string Territory_Code)
        {

            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "select COUNT(Chemists_Code) from Mas_Chemists  " +
                         " where Chemists_Active_Flag=0 and Territory_Code = '" + Territory_Code + "' ";

                iReturn = db.Exec_Scalar(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }

        public DataSet getChemist_terr(string sfcode, string terr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            //strQry = " SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Address1, d.Chemists_Contact, " +
            //         " d.Territory_Code, d.Chemists_Phone, d.Chemists_Fax, " +
            //         " d.Chemists_EMail, d.Chemists_Mobile,t.territory_Name " +
            //         " FROM Mas_Chemists d, Mas_Territory_Creation t  WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code = '" + terr_code + "'" +
            //         " and d.Territory_Code =t.Territory_Code AND d.Chemists_Active_Flag = 0 and t.Territory_Active_Flag=0 ";

            strQry = " SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Address1, d.Chemists_Contact, " +
" d.Territory_Code, d.Chemists_Phone, d.Chemists_Fax, " +
" d.Chemists_EMail, d.Chemists_Mobile,t.territory_Name, " +
" (select c.Hospital_Name  from mas_Hospital c where c.Hospital_Code=g.Hospital_Code)as Hospital_Name " +
" FROM Mas_Chemists d inner join  Mas_Territory_Creation t  on d.Sf_Code = '" + sfcode + "' " +
" left join Map_Hos_Chemists g on d.chemists_code=g.chemists_code where d.Territory_Code = '" + terr_code + "' " +
" and d.Territory_Code =t.Territory_Code AND d.Chemists_Active_Flag = 0 and t.Territory_Active_Flag=0 ";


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
        public DataSet getChemistsDetails_terr(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;
            //strQry = " SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Address1, d.Chemists_Contact, " +
            //                   " d.Territory_Code, d.Chemists_Phone, d.Chemists_Fax, " +
            //                   " d.Chemists_EMail, d.Chemists_Mobile,t.territory_Name " +
            //                   " FROM Mas_Chemists d, Mas_Territory_Creation t  WHERE d.Sf_Code =  '" + sfcode + "'" +
            //                   " and d.Territory_Code =t.Territory_Code AND d.Chemists_Active_Flag = 0  and t.Territory_Active_Flag=0";

            strQry = "   SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Address1, d.Chemists_Contact, " +
                           " d.Territory_Code, d.Chemists_Phone, d.Chemists_Fax, " +
                           " d.Chemists_EMail, d.Chemists_Mobile, " +
                            " (select b.Territory_Name from Mas_Territory_Creation b where d.Territory_Code=b.Territory_Code and  b.Territory_Active_Flag=0)as territory_Name, " +
                            " (select c.Hospital_Name  from mas_Hospital c where c.Hospital_Code=g.Hospital_Code)as Hospital_Name " +
                            " FROM Mas_Chemists d left join Map_Hos_Chemists g on d.chemists_code=g.chemists_code WHERE d.Sf_Code = '" + sfcode + "'" +
                            " AND d.Chemists_Active_Flag = 0 ";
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
        public int GetChemistCode()
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT isnull(Max(Chemists_Code)+1,'1') Chemists_Code from Mas_Chemists";

                iReturn = db.Exec_Scalar(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }

        //Changes done by Priya

        public DataSet getChemists_transfer(string sfcode, string terr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = "SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Contact,d.Chemists_Address1,d.Chemists_Phone,t.Territory_Code, t.territory_Name FROM " +
                        "Mas_Chemists d, Mas_Territory_Creation t " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code='" + terr_code + "' and d.Territory_Code  = t.Territory_Code " +
                        "and d.Chemists_Active_Flag = 0";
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
        public DataTable getChem_transfer(string sfcode, string terr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtChemists = null;

            strQry = "SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Contact,d.Chemists_Address1,d.Chemists_Phone,t.Territory_Code, t.territory_Name,'' color FROM " +
                        "Mas_Chemists d, Mas_Territory_Creation t " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code='" + terr_code + "' and d.Territory_Code  = t.Territory_Code " +
                        "and d.Chemists_Active_Flag = 0";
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

        //Changes done by Priya
        public int Transfer_Chemists(string Chemists_Code, string terr_code, string sf_code, string trans_Code, string from_terr)
        {
            int iReturn = -1;
            int chemists_cd = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();
                strQry = "SELECT ISNULL(MAX(Chemists_Code),0)+1 FROM Mas_Chemists ";
                chemists_cd = db.Exec_Scalar(strQry);

                //strQry = "Update Mas_Chemists " +
                //         " Set Territory_Code ='" + terr_code + "', sf_code = '" + trans_Code + "', Transfer_MR_Chemist = getdate()" +
                //         " WHERE Chemists_Code='" + Chemists_Code + "' AND sf_code = '" + sf_code + "' ";

                //iReturn = db.ExecQry(strQry);
                strQry = "insert into Mas_Chemists (Chemists_Code,Chemists_Name,Chemists_Address1,Chemists_Phone,Chemists_Contact, Territory_Code, " +
  " Division_Code, Sf_Code, Chemists_Active_Flag, Created_Date,Cat_Code) " +
  " Select '" + chemists_cd + "' - 1 + row_number() over (order by (select NULL)) as Chemists_Code,Chemists_Name,Chemists_Address1,Chemists_Phone,Chemists_Contact,  " +

  "'" + terr_code + "' as Territory_Code, " +
  " Division_Code, '" + trans_Code + "' as Sf_Code, '0' as Chemists_Active_Flag, getdate() as Created_Date,Cat_Code " +
   " from Mas_Chemists a  where  Sf_Code= '" + sf_code + "' and  Territory_Code ='" + from_terr + "' and Chemists_Active_Flag=0 and Chemists_Code='"+ Chemists_Code + "'  ";

                iReturn = db.ExecQry(strQry);

                TransferGeoChemist(Chemists_Code, chemists_cd);

                strQry = "update Mas_Chemists set Chemists_Active_Flag=1,Transfer_MR_Chemist=getdate(),Chemists_DeActivate_Date=getdate() where sf_code = '" + sf_code + "' and Territory_Code ='" + from_terr + "' and Chemists_Active_Flag=0 and Chemists_Code='" + Chemists_Code + "' ";

                iReturn = db.ExecQry(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        // Changes Done by Reshmi
        public DataSet getListedChemforName(string sfcode, string Name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = "SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Contact,d.Chemists_Address1,d.Chemists_Phone,t.Territory_Code, t.territory_Name, "+
                " convert(char(11),d.Created_Date ,103)Created_Date FROM " +
                        "Mas_Chemists d, Mas_Territory_Creation t " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                        "and d.Chemists_Name like '" + Name + "%'" +
                        "and d.Chemists_Active_Flag = 0";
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


        public DataSet getListedChemforTerr(string sfcode, string terr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = "SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Contact,d.Chemists_Address1,d.Chemists_Phone, t.territory_Name, "+
                " convert(char(11),d.Created_Date ,103)Created_Date FROM " +
                        "Mas_Chemists d, Mas_Territory_Creation t " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                        "and d.Territory_Code = '" + terr_code + "' and d.Chemists_Active_Flag = 0";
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
        public DataTable getDTChemist_Nam(string sfcode, string Name)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dsChemists = null;

            strQry = "SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Contact,d.Chemists_Address1,d.Chemists_Phone,t.Territory_Code, t.territory_Name, "+
                " convert(char(11),d.Created_Date ,103)Created_Date FROM " +
                        "Mas_Chemists d, Mas_Territory_Creation t " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                        "and d.Chemists_Name like '" + Name + "%'" +
                        "and d.Chemists_Active_Flag = 0";
            try
            {
                dsChemists = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }
        public DataTable getDTTerr(string sfcode, string terr_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dsChemists = null;

            strQry = "SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Contact,d.Chemists_Address1,d.Chemists_Phone, t.territory_Name, "+
                " convert(char(11),d.Created_Date ,103)Created_Date FROM " +
                        "Mas_Chemists d, Mas_Territory_Creation t " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                        "and d.Territory_Code = '" + terr_code + "' and d.Chemists_Active_Flag = 0";
            try
            {
                dsChemists = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemists;
        }
        //Added by Sri - For DCR - New Chemists
        public int RecordAdd_DcrChem(string Chemists_Name, string Chemists_Address1, string Chemists_Contact, string Chemists_Phone, string Chemists_Terr, string Chemists_Cat, string sf_code,string dcr_date,string created_by)
        {
            int iReturn = -1;
            DB_EReporting db = new DB_EReporting();
            if (!sRecordExist(Chemists_Name, sf_code))
            {
                try
                {

                    

                    int Division_Code = -1;
                    int chemists_code = -1;

                    strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
                    Division_Code = db.Exec_Scalar(strQry);

                    // strQry = "SELECT ISNULL(MAX(Chemists_Code),0)+1 FROM Mas_Chemists WHERE Division_Code = '" + Division_Code + "' ";
                    strQry = "SELECT ISNULL(MAX(Chemists_Code),0)+1 FROM Mas_Chemists ";
                    chemists_code = db.Exec_Scalar(strQry);

                    strQry = "insert into Mas_Chemists (Chemists_Code,Chemists_Name,Chemists_Address1,Chemists_Phone,Chemists_Contact, Territory_Code, " +
                             " Division_Code, Sf_Code, Chemists_Active_Flag, Created_Date,Cat_Code,dcr_date,created_by) " +
                             " VALUES('" + chemists_code + "', '" + Chemists_Name + "', '" + Chemists_Address1 + "', '" + Chemists_Phone + "', " +
                             " '" + Chemists_Contact + "',  '" + Chemists_Terr + "', '" + Division_Code + "','" + sf_code + "', 0, getdate(),'" + Chemists_Cat + "','" + dcr_date  + "','" + created_by  + "')";


                    iReturn = db.ExecQry(strQry);
                    if (iReturn > 0)
                    {
                        iReturn = chemists_code;
                    }

                }

                catch (Exception ex)
                {
                    throw ex;
                }
            }
            else
            {
                strQry = "SELECT Chemists_Code FROM Mas_Chemists WHERE Chemists_Name ='" + Chemists_Name + "' and sf_code = '" + sf_code + "'  ";
                int iRecordExist = db.Exec_Scalar(strQry);

                if (iRecordExist > 0)
                {
                    //strQry = "delete from Mas_Chemists where sf_code = '" + sf_code + "' and  Chemists_Code = " + iRecordExist;
                    //iReturn = db.ExecQry(strQry);

                    //int Division_Code = -1;
                    //int chemists_code = -1;

                    //strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
                    //Division_Code = db.Exec_Scalar(strQry);

                    //// strQry = "SELECT ISNULL(MAX(Chemists_Code),0)+1 FROM Mas_Chemists WHERE Division_Code = '" + Division_Code + "' ";
                    //strQry = "SELECT ISNULL(MAX(Chemists_Code),0)+1 FROM Mas_Chemists ";
                    //chemists_code = db.Exec_Scalar(strQry);

                    //strQry = "insert into Mas_Chemists (Chemists_Code,Chemists_Name,Chemists_Address1,Chemists_Phone,Chemists_Contact, Territory_Code, " +
                    //         " Division_Code, Sf_Code, Chemists_Active_Flag, Created_Date,Cat_Code,dcr_date,created_by) " +
                    //         " VALUES('" + chemists_code + "', '" + Chemists_Name + "', '" + Chemists_Address1 + "', '" + Chemists_Phone + "', " +
                    //         " '" + Chemists_Contact + "',  '" + Chemists_Terr + "', '" + Division_Code + "','" + sf_code + "', 0, getdate(),'" + Chemists_Cat + "','" + dcr_date + "','" + created_by + "')";


                    //iReturn = db.ExecQry(strQry);
                    //if (iReturn > 0)
                    //{
                          iReturn = iRecordExist;
                    }


                //}
                //else
                //{
                //    iReturn = -2;
                //}
                
            }
            return iReturn;
        }
        //changes done by reshmi
        public DataSet getChemist_Allow_Admin(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemist = null;

            strQry = "Select No_Of_Sl_ChemistsAllowed from  Admin_Setups where Division_Code='" + div_code + "' ";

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

        public DataSet getChemist_Count(string sf_code, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            DataSet dsChemist = null;

            strQry = "SELECT COUNT(Chemists_Code) from Mas_Chemists WHERE Sf_Code = '" + sf_code + "' and Division_Code='" + div_code + "' and Chemists_Active_Flag= 0 ";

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
        public bool RecordExist(string Chemists_Code, string Chemists_Name, string sf_code)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Chemists_Name) FROM Mas_Chemists WHERE Chemists_Name = '" + Chemists_Name + "' AND Chemists_Code!='" + Chemists_Code + "' AND Sf_Code ='" + sf_code + "' ";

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

        public bool sRecordExist(string Chemists_Name, string sf_code)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Chemists_Name) FROM Mas_Chemists WHERE Chemists_Name='" + Chemists_Name + "' AND Sf_Code='" + sf_code + "'";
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

        //start for chemist category
        public DataSet getChemCat(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemCat = null;

            strQry = " SELECT Cat_Code,c.Chem_Cat_SName,c.Chem_Cat_Name, " +
                     " (select count(d.Cat_Code) from Mas_Chemists d where d.Cat_Code = c.Cat_Code and Division_Code='" + divcode + "') as Cat_Count" +
                     "  FROM  Mas_Chemist_Category c" +
                     " WHERE c.Chem_Cat_Active_Flag=0 AND c.Division_Code= '" + divcode + "' " +
                     " ORDER BY c.Chem_Cat_Sl_No";
            try
            {
                dsChemCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemCat;
        }

        public int RecordUpdate_Chem_code(int Chem_Cat_Code, string Chem_Cat_SName, string Chem_Cat_Name, string divcode)
        {
            int iReturn = -1;
            if (!RecordExistS(Chem_Cat_Code, Chem_Cat_SName, divcode))
            {
                if (!sRecordExistN(Chem_Cat_Code, Chem_Cat_Name, divcode))
                {
                    try
                    {

                        DB_EReporting db = new DB_EReporting();

                        //strQry = "UPDATE Mas_Chemists " +
                        //      "SET Chem_Cat_ShortName = '" + Chem_Cat_SName + "'" +
                        //      "WHERE Chem_Cat_Code = '" + Chem_Cat_Code + "' AND Division_Code='" + divcode + "' ";

                        //iReturn = db.ExecQry(strQry);

                        strQry = "UPDATE Mas_Chemist_Category " +
                                 " SET Chem_Cat_SName = '" + Chem_Cat_SName + "', " +
                                 " Chem_Cat_Name = '" + Chem_Cat_Name + "' ," +
                                 " LastUpdt_Date = getdate() " +
                                 " WHERE Cat_Code = '" + Chem_Cat_Code + "' ";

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

        public DataSet getChemCat_Re(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT Cat_Code,Chem_Cat_SName,Chem_Cat_Name FROM  Mas_Chemist_Category " +
                     " WHERE Chem_Cat_Active_Flag=1 AND Division_Code= '" + divcode + "' " +
                     " ORDER BY Chem_Cat_Sl_No";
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

        public int ReActivate_Chemcat(int Chem_Cat_Code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_Chemist_Category " +
                            " SET Chem_Cat_Active_Flag=0 ," +
                            " LastUpdt_Date = getdate() " +
                            " WHERE Cat_Code = '" + Chem_Cat_Code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }

        public DataSet getChemCat_trans(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemCat = null;
            strQry = "SELECT 0 as Cat_Code,'--Select--' as Chem_Cat_SName,'' as Chem_Cat_Name " +
                     " UNION " +
                     " SELECT Cat_Code,Chem_Cat_SName, Chem_Cat_Name FROM  Mas_Chemist_Category " +
                     " WHERE Chem_Cat_Active_Flag=0 AND Division_Code= '" + divcode + "' " +
                     " ORDER BY 2";
            try
            {
                dsChemCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemCat;
        }

        public DataSet getChemCat_Transfer(string divcode, string Chem_Cat_SName)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemCls = null;

            strQry = "SELECT 0 as Cat_Code,'--Select--' as Chem_Cat_SName,'' as Chem_Cat_Name " +
                     " UNION " +
                     " SELECT Cat_Code,Chem_Cat_SName,Chem_Cat_Name FROM  Mas_Chemist_Category " +
                     " WHERE Chem_Cat_Active_Flag=0 AND Division_Code=  '" + divcode + "' and Chem_Cat_SName!='" + Chem_Cat_SName + "'  " +
                     " ORDER BY 2";
            try
            {
                dsChemCls = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemCls;
        }

        public DataSet getChemCat_count(string Chem_Cat_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCls = null;

            strQry = "select COUNT(Cat_Code) as Cat_Code from Mas_Chemists  where Cat_Code=" + Chem_Cat_Code + " and Chemists_Active_Flag =0";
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

        public int Update_ChemCat_Chemists(string Chem_Cat_from, string Chem_cat_to, string chkdel)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_Chemists " +
                         " SET Cat_Code = '" + Chem_cat_to + "',  " +
                         " LastUpdt_Date = getdate() " +
                         " WHERE Cat_Code = '" + Chem_Cat_from + "'  ";

                iReturn = db.ExecQry(strQry);

                strQry = "UPDATE Mas_Chemist_Category " +
                        " SET Chem_Cat_Active_Flag = '" + chkdel + "' " +
                        " WHERE Cat_Code = '" + Chem_Cat_from + "' and Chem_Cat_Active_Flag=0 ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }

        public DataTable getChemistCategorylist_DataTable(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtChemCat = null;

            strQry = " SELECT Cat_Code,c.Chem_Cat_SName,c.Chem_Cat_Name, " +
                    " (select count(d.Cat_Code) from Mas_Chemists d where d.Cat_Code = c.Cat_Code) as Cat_Count" +
                    "  FROM  Mas_Chemist_Category c" +
                    " WHERE c.Chem_Cat_Active_Flag=0 AND c.Division_Code= '" + divcode + "' " +
                    " ORDER BY c.Chem_Cat_Sl_No";
            try
            {
                dtChemCat = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dtChemCat;
        }

        public int Update_ChemCatSno(string Chem_Cat_Code, string Sno)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_Chemist_Category " +
                         " SET Chem_Cat_Sl_No = '" + Sno + "', " +
                         " LastUpdt_Date = getdate() " +
                         " WHERE Cat_Code = '" + Chem_Cat_Code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }

        public DataSet getChemCat_code(string divcode, string Chem_Cat_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemCat = null;

            strQry = " SELECT Chem_Cat_SName,Chem_Cat_Name FROM  Mas_Chemist_Category " +
                     " WHERE Cat_Code='" + Chem_Cat_Code + "' AND Division_Code= '" + divcode + "' " +
                     " ORDER BY 2";
            try
            {
                dsChemCat = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemCat;
        }

        public int RecordAdd_chem(string divcode, string Chem_Cat_SName, string Chem_Cat_Name)
        {
            int iReturn = -1;
            int Chem_Cat_Code = -1;
            if (!RecordExistche(Chem_Cat_SName, divcode))
            {
                if (!sRecordExistname(Chem_Cat_Name, divcode))
                {
                    try
                    {

                        DB_EReporting db = new DB_EReporting();

                        strQry = "SELECT ISNULL(COUNT(Cat_Code),0)+1 FROM Mas_Chemist_Category ";
                        Chem_Cat_Code = db.Exec_Scalar(strQry);

                        strQry = "INSERT INTO Mas_Chemist_Category(Cat_Code,Division_Code,Chem_Cat_SName,Chem_Cat_Name,Chem_Cat_Active_Flag,Created_Date,LastUpdt_Date)" +
                                 "values('" + Chem_Cat_Code + "','" + divcode + "','" + Chem_Cat_SName + "', '" + Chem_Cat_Name + "',0,getdate(),getdate())";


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

        public bool RecordExistche(string Chem_Cat_SName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Chem_Cat_SName) FROM Mas_Chemist_Category WHERE Chem_Cat_SName='" + Chem_Cat_SName + "' AND Division_Code='" + divcode + "' ";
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

        public bool sRecordExistname(string Chem_Cat_Name, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Chem_Cat_Name) FROM Mas_Chemist_Category WHERE Chem_Cat_Name='" + Chem_Cat_Name + "' AND Division_Code='" + divcode + "' ";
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
        public int RecordDeleteChem(int Chem_Cat_Code)
        {
            int iReturn = -1;
            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "DELETE FROM  Mas_Chemist_Category WHERE Cat_Code = '" + Chem_Cat_Code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;

        }

        public int DeActivateChem(int Chem_Cat_Code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_Chemist_Category " +
                            " SET Chem_Cat_Active_Flag=1 ," +
                            " LastUpdt_Date = getdate() " +
                            " WHERE Cat_Code = '" + Chem_Cat_Code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }

        public DataSet FetchCategory(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();
            int div_code = -1;

            DataSet dsTerr = null;

            strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
            div_code = db_ER.Exec_Scalar(strQry);

            strQry = " SELECT 0 as Cat_Code,'---Select---' as Chem_Cat_SName, '' as Chem_Cat_Name " +
                         " UNION " +
                     " SELECT Cat_Code,Chem_Cat_SName,Chem_Cat_Name " +
                     " FROM  Mas_Chemist_Category where division_Code = '" + div_code + "' AND Chem_Cat_Active_Flag=0 ";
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

        public bool RecordExistS(int Chem_Cat_Code, string Chem_Cat_SName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Chem_Cat_SName) FROM Mas_Chemist_Category WHERE Chem_Cat_SName = '" + Chem_Cat_SName + "' AND Cat_Code!='" + Chem_Cat_Code + "' AND Division_Code='" + divcode + "' ";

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

        public bool sRecordExistN(int Chem_Cat_Code, string Chem_Cat_Name, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Chem_Cat_Name) FROM Mas_Chemist_Category WHERE Chem_Cat_Name = '" + Chem_Cat_Name + "' AND Cat_Code!='" + Chem_Cat_Code + "'AND Division_Code='" + divcode + "' ";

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
        //
        #region get Chemists For Map Doctor
        public DataSet getChemistsfor_Mappdr(string Listeddr_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;
            strQry = " select Chemists_Code as Chemists_Code, Chemists_Name  from Map_LstDrs_Chemists " +
                      " where Listeddr_Code ='" + Listeddr_Code + "' ";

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
        #region ListedDr_Chemist_Map
        public int RecordAdd_ChemistsMap_New(string Listeddr_Code, string Chemists_Code, string Doctor_Name, string Sf_Code, string Division_Code)
        {
            int iReturn = -1;
            DataSet dsChemists_Name;

            try
            {
                DB_EReporting db = new DB_EReporting();

                int Sl_No = -1;
                //string Product_Name = string.Empty;

                strQry = "SELECT MAX(CAST(Sl_No AS Int))+1 FROM Map_LstDrs_Chemists ";
                Sl_No = db.Exec_Scalar(strQry);

                strQry = "select Chemists_Name  from Mas_Chemists where Division_Code='" + Division_Code + "' ";
                dsChemists_Name = db.Exec_DataSet(strQry);

                if (DocChemists_RecordExist_New(Listeddr_Code, Sf_Code, Chemists_Code))
                {
                    strQry = "update Map_LstDrs_Chemists set Chemists_Code ='" + Chemists_Code + "',Chemists_Name='" + dsChemists_Name.Tables[0].Rows[0][0].ToString() + "'  " +
                        " where Listeddr_Code = '" + Listeddr_Code + "' and Sf_Code ='" + Sf_Code + "' and Chemists_Code ='" + Chemists_Code + "' and Product_Priority=1 ";
                }
                else
                {
                    strQry = " insert into Map_LstDrs_Chemists (Sl_No,Listeddr_Code,Chemists_Code,Chemists_Name,Doctor_Name, " +
                       " Sf_Code,Division_Code,Created_Date,Chemists_Priority) " +
                       " VALUES('" + Sl_No + "','" + Listeddr_Code + "', '" + Chemists_Code + "', '" + dsChemists_Name.Tables[0].Rows[0][0].ToString() + "', '" + Doctor_Name + "', '" + Sf_Code + "', " +
                       " '" + Division_Code + "',  getdate(),'1' )";
                }

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                //throw ex;
            }

            return iReturn;
        }

        private bool DocChemists_RecordExist_New(string Listeddr_Code, string Sf_Code, string Chemists_Code)
        {
            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "Select count(*) from Map_LstDrs_Chemists " +
                         " where Listeddr_Code = '" + Listeddr_Code + "' and Sf_Code ='" + Sf_Code + "' and Chemists_Code ='" + Chemists_Code + "' ";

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
        #endregion
        //
        #region Delete_ChemistsMap
        public int Delete_ChemistsMap(string Listeddr_Code, string Chemists_Code, string Sf_Code, string Division_Code)
        {
            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();
                if (DocChemists_RecordExist_New(Listeddr_Code, Sf_Code, Chemists_Code))
                {
                    strQry = "delete from Map_LstDrs_Chemists  " +
                        " where Listeddr_Code = '" + Listeddr_Code + "' and Sf_Code ='" + Sf_Code + "' and Chemists_Code ='" + Chemists_Code + "' ";
                }


                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        #endregion
        //
        public DataSet getChemistsTerr(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = "SELECT d.Chemists_Code, d.Chemists_Name +' - '+ t.territory_Name as Chemists_Name FROM " +
                      "Mas_Chemists d, Mas_Territory_Creation t " +
                      "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                      "and d.Chemists_Active_Flag = 0";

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
        //
	#region ChemistProductwiseBusinessEntry
	public DataSet Trans_ChPr_Bus_HeadExist(string Sf_Code, string Chemists_Code, string div_code, int Trans_Month, int Trans_Year)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = " SELECT h.Sf_Code , h.Division_Code,h.Trans_Month,h.Trans_Year, d.Chemists_Code, d.Product_Detail_Name, d.Product_Sale_Unit, d.Product_Quantity, d.value FROM " +
                    " Trans_Ch_Prd_BusinessEntry_Head h " +
                    " INNER JOIN Trans_Ch_Prd_BusinessEntry_Details d on  h.Trans_Sl_No = d.Trans_Sl_No where " +
                    " h.Sf_Code ='" + Sf_Code + "' AND d.Chemists_Code='" + Chemists_Code + "' AND " +
                    " h.Trans_Month ='" + Trans_Month + "' AND h.Trans_Year='" + Trans_Year + "' AND h.Division_Code ='" + div_code + "' ";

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
        public DataSet Trans_ChPr_Bus_DetailExist(string Sf_Code, string Chemists_Code, string Product_Code, string div_code, int Trans_Month, int Trans_Year)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = " SELECT h.Sf_Code , h.Division_Code,h.Trans_Month,h.Trans_Year,d.Chemists_Code, d.Product_Detail_Name, d.Product_Sale_Unit, d.Product_Quantity, d.value FROM " +
                    " Trans_Ch_Prd_BusinessEntry_Head h " +
                    " INNER JOIN Trans_Ch_Prd_BusinessEntry_Details d on  h.Trans_Sl_No = d.Trans_Sl_No where " +
                    " h.Sf_Code ='" + Sf_Code + "' AND d.Chemists_Code='" + Chemists_Code + "' AND d.Product_Code= '" + Product_Code + "' AND " +
                    " h.Trans_Month ='" + Trans_Month + "' AND h.Trans_Year='" + Trans_Year + "' AND h.Division_Code ='" + div_code + "' ";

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

        public int RecordAddTrans_ChPrBus_Head(string Sf_Code, int Trans_Month, int Trans_Year, int div_code, string active,
            int Chemists_Code, string Chemists_Name)
        {
            int iReturn = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "";
                strQry = "INSERT INTO Trans_Ch_Prd_BusinessEntry_Head(Sf_Code,Division_Code,Trans_Month,Trans_Year,Active,Created_Date, " +
                        " Chemists_Code, Chemists_Name) VALUES ('" + Sf_Code + "','" + div_code + "','" + Trans_Month + "','" + Trans_Year + "','" + active + "', " +
                        " getDate(),'" + Chemists_Code + "', '" + Chemists_Name + "')";

                if (strQry != "")
                    iReturn = db.ExecQry(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public int RecordAddTrans_ChPrBus_Details(string Sf_Code, int div_code, int Chemists_Code, string Product_Code, string Product_Detail_Name, 
            string Product_Sale_Unit, string Territory_Code, string Territory_Name, int Product_Quantity, int? MRP_Price, decimal Retailor_Price,
            int? Distributor_Price, int? NSR_Price, int? Sample_Price, decimal value)
        {
            int iReturn = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();

                decimal Trans_sl_No;

                strQry = "SELECT MAX(Trans_sl_No) FROM Trans_Ch_Prd_BusinessEntry_Head";
                Trans_sl_No = db.Exec_Scalar(strQry);

                strQry = "";
                strQry = "INSERT INTO Trans_Ch_Prd_BusinessEntry_Details(Trans_sl_No,Division_Code,Chemists_Code,Territory_Code, Territory_Name,Product_Code, Product_Detail_Name, " +
                         " Product_Sale_Unit, Product_Quantity,MRP_Price,Retailor_Price,Distributor_Price,NSR_Price,Sample_Price,value) " +
                         " VALUES ('" + Trans_sl_No + "','" + div_code + "','" + Chemists_Code + "','" + Territory_Code + "', '" + Territory_Name + "', " +
                         " '" + Product_Code + "', '" + Product_Detail_Name + "', '" + Product_Sale_Unit + "', '" + Product_Quantity + "', NULL," + Retailor_Price + ", " +
                         " NULL, NULL,NULL," + value + ")";

                if (strQry != "")
                    iReturn = db.ExecQry(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public int RecordUpdTrans_ChPrBus_Head(string Sf_Code, int Trans_Month, int Trans_Year, int div_code, string active,
            int Chemists_Code)
        {
            int iReturn = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();

                DateTime Updated_Date = DateTime.Now;
                string sqlUpdated_Date = Updated_Date.ToString("yyyy-MM-dd HH:mm:ss.fff");

                strQry = "";
                strQry = "UPDATE Trans_Ch_Prd_BusinessEntry_Head SET Updated_Date='" + sqlUpdated_Date + "' WHERE " +
                        " Sf_Code ='" + Sf_Code + "' AND Chemists_Code='" + Chemists_Code + "' AND Trans_Month ='" + Trans_Month + "' AND " +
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
        public int RecordUpdTrans_ChPrBus_Details(string Sf_Code, int Trans_Month, int Trans_Year, int div_code, int Chemists_Code, string Product_Code,
            string Territory_Code, int Product_Quantity, int? MRP_Price, decimal Retailor_Price,
            int? Distributor_Price, int? NSR_Price, int? Sample_Price, decimal value)
        {
            int iReturn = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "";
                strQry = "UPDATE d SET d.Product_Quantity='" + Product_Quantity + "',d.value='" + value + "' FROM " +
                    " Trans_Ch_Prd_BusinessEntry_Details d INNER JOIN Trans_Ch_Prd_BusinessEntry_Head h ON d.Trans_Sl_No = h.Trans_Sl_No " +
                    " WHERE h.Sf_Code ='" + Sf_Code + "' AND d.Chemists_Code='" + Chemists_Code + "' AND d.Product_Code='" + Product_Code + "' " +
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
        public DataSet ChPrBus_value(string Sf_Code, string Chemists_Code, string div_code, int Trans_Month, int Trans_Year)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsValue = null;

            strQry = "SELECT SUM(d.value) FROM " +
                    " Trans_Ch_Prd_BusinessEntry_Head h " +
                    " INNER JOIN Trans_Ch_Prd_BusinessEntry_Details d on  h.Trans_Sl_No = d.Trans_Sl_No where " +
                    " h.Sf_Code ='" + Sf_Code + "' AND d.Chemists_Code='" + Chemists_Code + "' AND " +
                    " h.Trans_Month ='" + Trans_Month + "' AND h.Trans_Year='" + Trans_Year + "' AND h.Division_Code ='" + div_code + "'";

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
        public DataSet ChPrBus_valueMR(string Sf_Code, string Chemists_Code, string div_code, int FYear, int FMonth, int TYear, int TMonth)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsValue = null;

            strQry = "SELECT SUM(d.value) FROM " +
                    " Trans_Ch_Prd_BusinessEntry_Head h " +
                    " INNER JOIN Trans_Ch_Prd_BusinessEntry_Details d on  h.Trans_Sl_No = d.Trans_Sl_No where " +
                    " h.Sf_Code ='" + Sf_Code + "' AND d.Chemists_Code='" + Chemists_Code + "' AND " +
                    " h.Division_Code ='" + div_code + "' AND h.Trans_Year + h.Trans_Month BETWEEN " + FYear + "+" + FMonth + " AND " + TYear + "+" + TMonth + " ";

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
        public DataSet rpChPrBus_value(string Sf_Code, string div_code, int Trans_Month, int Trans_Year)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsValue = null;

            strQry = "SELECT SUM(d.value) FROM " +
                    " Trans_Ch_Prd_BusinessEntry_Head h " +
                    " INNER JOIN Trans_Ch_Prd_BusinessEntry_Details d on  h.Trans_Sl_No = d.Trans_Sl_No where " +
                    " h.Sf_Code ='" + Sf_Code + "' AND " +
                    " h.Trans_Month ='" + Trans_Month + "' AND h.Trans_Year='" + Trans_Year + "' AND h.Division_Code ='" + div_code + "'";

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
        public DataSet Trans_ChPr_Bus_View(string Sf_Code, string div_code, int Trans_Month, int Trans_Year)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = " SELECT Distinct h.Sf_Code , h.Division_Code,h.Trans_Month,h.Trans_Year,h.Chemists_Code, h.Chemists_Name, d.Territory_Code, d.Territory_Name FROM " +
                    " Trans_Ch_Prd_BusinessEntry_Head h " +
                    " INNER JOIN Trans_Ch_Prd_BusinessEntry_Details d on  h.Trans_Sl_No = d.Trans_Sl_No where " +
                    " h.Sf_Code ='" + Sf_Code + "' AND " +
                    " h.Trans_Month ='" + Trans_Month + "' AND h.Trans_Year='" + Trans_Year + "' AND h.Division_Code ='" + div_code + "' ";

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
        public DataSet Trans_ChPr_Bus_ViewMR(string Sf_Code, string div_code, int FYear, int FMonth, int TYear, int TMonth)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsProBrd = null;

            strQry = " SELECT Distinct h.Sf_Code , h.Division_Code,h.Trans_Month,h.Trans_Year,h.Chemists_Code, h.Chemists_Name, d.Territory_Code, d.Territory_Name FROM " +
                    " Trans_Ch_Prd_BusinessEntry_Head h " +
                    " INNER JOIN Trans_Ch_Prd_BusinessEntry_Details d on  h.Trans_Sl_No = d.Trans_Sl_No where " +
                    " h.Sf_Code ='" + Sf_Code + "' AND " +
                    " h.Division_Code ='" + div_code + "' AND h.Trans_Year + h.Trans_Month BETWEEN " + FYear + "+" + FMonth + " AND " + TYear + "+" + TMonth + " ";

            try
            {
                dsProBrd = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsProBrd;

        }

        public int Delete_ChemistProductBusiness(string Sf_Code, string Chemists_Code, string div_code, int Trans_Month, int Trans_Year)
        {
            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "DELETE d FROM Trans_Ch_Prd_BusinessEntry_Details d INNER JOIN Trans_Ch_Prd_BusinessEntry_Head h " +
                    " ON d.Trans_Sl_No = h.Trans_Sl_No WHERE h.Sf_Code ='" + Sf_Code + "' AND d.Chemists_Code='" + Chemists_Code + "' " +
                    " AND h.Trans_Month ='" + Trans_Month + "' AND h.Trans_Year='" + Trans_Year + "' AND h.Division_Code ='" + div_code + "'; " +
                    " DELETE h FROM Trans_Ch_Prd_BusinessEntry_Head h INNER JOIN Trans_Ch_Prd_BusinessEntry_Details d ON h.Trans_Sl_No = d.Trans_Sl_No " +
                    " WHERE h.Sf_Code ='" + Sf_Code + "' AND h.Chemists_Code='" + Chemists_Code + "' AND h.Trans_Month ='" + Trans_Month + "' " +
                    " AND h.Trans_Year='" + Trans_Year + "' AND h.Division_Code ='" + div_code + "';";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }

        public int Delete_ChemistProductDetailsBusiness(string Sf_Code, string Chemists_Code, string Product_Code, string div_code, int Trans_Month, int Trans_Year)
        {
            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "DELETE d FROM Trans_Ch_Prd_BusinessEntry_Details d INNER JOIN Trans_Ch_Prd_BusinessEntry_Head h " +
                    " ON d.Trans_Sl_No = h.Trans_Sl_No WHERE h.Sf_Code ='" + Sf_Code + "' AND d.Chemists_Code='" + Chemists_Code + "' AND d.Product_Code= '" + Product_Code + "' " +
                    " AND h.Trans_Month ='" + Trans_Month + "' AND h.Trans_Year='" + Trans_Year + "' AND h.Division_Code ='" + div_code + "'; ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
	#endregion
	//
        #region Chemist Class
        public DataSet getChemClass(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemClass = null;

            strQry = " SELECT Class_Code,c.Chem_Class_SName,c.Chem_Class_Name, " +
                     " (select count(d.Class_Code) from Mas_Chemists d where d.Class_Code = c.Class_Code and Division_Code='" + divcode + "') as Class_Count" +
                     "  FROM  Mas_Chemist_Class c" +
                     " WHERE c.Chem_Class_Active_Flag=0 AND c.Division_Code= '" + divcode + "' " +
                     " ORDER BY c.Chem_Class_Sl_No";
            try
            {
                dsChemClass = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemClass;
        }

        public int RecordUpdate_ChemClass_code(int Chem_Class_Code, string Chem_Class_SName, string Chem_Class_Name, string divcode)
        {
            int iReturn = -1;
            if (!RecordExistSChemClass(Chem_Class_Code, Chem_Class_SName, divcode))
            {
                if (!sRecordExistNChemClass(Chem_Class_Code, Chem_Class_Name, divcode))
                {
                    try
                    {

                        DB_EReporting db = new DB_EReporting();

                        strQry = "UPDATE Mas_Chemist_Class " +
                                 " SET Chem_Class_SName = '" + Chem_Class_SName + "', " +
                                 " Chem_Class_Name = '" + Chem_Class_Name + "' ," +
                                 " LastUpdt_Date = getdate() " +
                                 " WHERE Class_Code = '" + Chem_Class_Code + "' ";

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

        public DataSet getChemClass_Re(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocClass = null;

            strQry = " SELECT Class_Code,Chem_Class_SName,Chem_Class_Name FROM  Mas_Chemist_Class " +
                     " WHERE Chem_Class_Active_Flag=1 AND Division_Code= '" + divcode + "' " +
                     " ORDER BY Chem_Class_Sl_No";
            try
            {
                dsDocClass = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsDocClass;
        }

        public int ReActivate_Chemclass(int Chem_Class_Code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_Chemist_Class " +
                            " SET Chem_Class_Active_Flag=0 ," +
                            " LastUpdt_Date = getdate() " +
                            " WHERE Class_Code = '" + Chem_Class_Code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }

        public DataSet getChemClass_trans(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemClass = null;
            strQry = "SELECT 0 as Class_Code,'--Select--' as Chem_Class_SName,'' as Chem_Class_Name " +
                     " UNION " +
                     " SELECT Class_Code,Chem_Class_SName, Chem_Class_Name FROM  Mas_Chemist_Class " +
                     " WHERE Chem_Class_Active_Flag=0 AND Division_Code= '" + divcode + "' " +
                     " ORDER BY 2";
            try
            {
                dsChemClass = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemClass;
        }

        public DataSet getChemClass_Transfer(string divcode, string Chem_Class_SName)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemCls = null;

            strQry = "SELECT 0 as Class_Code,'--Select--' as Chem_Class_SName,'' as Chem_Class_Name " +
                     " UNION " +
                     " SELECT Class_Code,Chem_Class_SName,Chem_Class_Name FROM  Mas_Chemist_Class " +
                     " WHERE Chem_Class_Active_Flag=0 AND Division_Code=  '" + divcode + "' and Chem_Class_SName!='" + Chem_Class_SName + "'  " +
                     " ORDER BY 2";
            try
            {
                dsChemCls = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemCls;
        }

        public DataSet getChemClass_Count(string Chem_Class_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCls = null;

            strQry = "select COUNT(Class_Code) as Class_Code from Mas_Chemists  where Class_Code=" + Chem_Class_Code + " and Chemists_Active_Flag =0";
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

        public int Update_ChemClass_Chemists(string Chem_Class_from, string Chem_class_to, string chkdel)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_Chemists " +
                         " SET Class_Code = '" + Chem_class_to + "',  " +
                         " LastUpdt_Date = getdate() " +
                         " WHERE Class_Code = '" + Chem_Class_from + "'  ";

                iReturn = db.ExecQry(strQry);

                strQry = "UPDATE Mas_Chemist_Class " +
                        " SET Chem_Class_Active_Flag = '" + chkdel + "' " +
                        " WHERE Class_Code = '" + Chem_Class_from + "' and Chem_Class_Active_Flag=0 ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }

        public DataTable getChemistClasslist_DataTable(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataTable dtChemClass = null;

            strQry = " SELECT Class_Code,c.Chem_Class_SName,c.Chem_Class_Name, " +
                    " (select count(d.Class_Code) from Mas_Chemists d where d.Class_Code = c.Class_Code) as Class_Count" +
                    "  FROM  Mas_Chemist_Class c" +
                    " WHERE c.Chem_Class_Active_Flag=0 AND c.Division_Code= '" + divcode + "' " +
                    " ORDER BY c.Chem_Class_Sl_No";
            try
            {
                dtChemClass = db_ER.Exec_DataTable(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dtChemClass;
        }

        public int Update_ChemClassSno(string Chem_Class_Code, string Sno)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_Chemist_Class " +
                         " SET Chem_Class_Sl_No = '" + Sno + "', " +
                         " LastUpdt_Date = getdate() " +
                         " WHERE Class_Code = '" + Chem_Class_Code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }

        public DataSet getChemClass_code(string divcode, string Chem_Class_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemClass = null;

            strQry = " SELECT Chem_Class_SName,Chem_Class_Name FROM  Mas_Chemist_Class " +
                     " WHERE Class_Code='" + Chem_Class_Code + "' AND Division_Code= '" + divcode + "' " +
                     " ORDER BY 2";
            try
            {
                dsChemClass = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsChemClass;
        }

        public int RecordAdd_chemClass(string divcode, string Chem_Class_SName, string Chem_Class_Name)
        {
            int iReturn = -1;
            int Chem_Class_Code = -1;
            if (!RecordExistchmClass(Chem_Class_SName, divcode))
            {
                if (!sRecordExistnameChmClass(Chem_Class_Name, divcode))
                {
                    try
                    {

                        DB_EReporting db = new DB_EReporting();

                        strQry = "SELECT ISNULL(COUNT(Class_Code),0)+1 FROM Mas_Chemist_Class ";
                        Chem_Class_Code = db.Exec_Scalar(strQry);

                        strQry = "INSERT INTO Mas_Chemist_Class(Class_Code,Division_Code,Chem_Class_SName,Chem_Class_Name,Chem_Class_Active_Flag,Created_Date,LastUpdt_Date)" +
                                 "values('" + Chem_Class_Code + "','" + divcode + "','" + Chem_Class_SName + "', '" + Chem_Class_Name + "',0,getdate(),getdate())";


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

        public bool RecordExistchmClass(string Chem_Class_SName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Chem_Class_SName) FROM Mas_Chemist_Class WHERE Chem_Class_SName='" + Chem_Class_SName + "' AND Division_Code='" + divcode + "' ";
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

        public bool sRecordExistnameChmClass(string Chem_Class_Name, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Chem_Class_Name) FROM Mas_Chemist_Class WHERE Chem_Class_Name='" + Chem_Class_Name + "' AND Division_Code='" + divcode + "' ";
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
        public int RecordDeleteChemClass(int Chem_Class_Code)
        {
            int iReturn = -1;
            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "DELETE FROM  Mas_Chemist_Class WHERE Class_Code = '" + Chem_Class_Code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;

        }

        public int DeActivateChemClass(int Chem_Class_Code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_Chemist_Class " +
                            " SET Chem_Class_Active_Flag=1 ," +
                            " LastUpdt_Date = getdate() " +
                            " WHERE Class_Code = '" + Chem_Class_Code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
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

            strQry = " SELECT 0 as Class_Code,'---Select---' as Chem_Class_SName, '' as Chem_Class_Name " +
                         " UNION " +
                     " SELECT Class_Code,Chem_Class_SName,Chem_Class_Name " +
                     " FROM  Mas_Chemist_Class where division_Code = '" + div_code + "' AND Chem_Class_Active_Flag=0 ";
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

        public bool RecordExistSChemClass(int Chem_Class_Code, string Chem_Class_SName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Chem_Class_SName) FROM Mas_Chemist_Class WHERE Chem_Class_SName = '" + Chem_Class_SName + "' AND Class_Code!='" + Chem_Class_Code + "' AND Division_Code='" + divcode + "' ";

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

        public bool sRecordExistNChemClass(int Chem_Class_Code, string Chem_Class_Name, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Chem_Class_Name) FROM Mas_Chemist_Class WHERE Chem_Class_Name = '" + Chem_Class_Name + "' AND Class_Code!='" + Chem_Class_Code + "'AND Division_Code='" + divcode + "' ";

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
        #endregion

        public int GetCommonChemCode()
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT ISNULL(MAX(C_Chemist_Code),0)+1 FROM Mas_Common_Chms ";

                iReturn = db.Exec_Scalar(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public DataSet getChem_Unique_admin_cnt(int iVal, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = " select distinct b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name, COUNT(Chemists_Code)  Chem_cnt, 'New' as mode  " +
                        " from Mas_Chemists_One a, Mas_Salesforce b,Mas_Salesforce_AM c " +
                        " where  a.Sf_Code = b.Sf_Code and b.Sf_Code=c.Sf_Code and a.Chemists_Active_Flag = " + iVal + " and  a.Division_code in('" + div_code + "')" +
                        " group by b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name " +
                 " Union " +

                " select distinct b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name, COUNT(Chemists_Code)  Chem_cnt, 'Existing' as mode  " +
                        " from Mas_Chemists a, Mas_Salesforce b,Mas_Salesforce_AM c " +
                        " where  a.Sf_Code = b.Sf_Code and b.Sf_Code=c.Sf_Code and a.Chemists_Active_Flag = " + iVal + " and  a.Division_code in('" + div_code + "')" +
                        " group by b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name ";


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
        public int GetCommonChemCode_Unique(string div_code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT ISNULL(MAX(Unique_No),0)+1 FROM Mas_Common_Chms where Division_Code='" + div_code + "' ";

                iReturn = db.Exec_Scalar(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public int GetChemistCode_one()
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT isnull(max(Chemists_Code)+1,'1') Chemists_Code from Mas_Chemists_One";

                iReturn = db.Exec_Scalar(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public DataSet GetArea_Chem(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsTerr = null;

            strQry =
                     " SELECT distinct C_Area_Name " +
                     " FROM  Mas_Common_Chms where ( C_Area_Name!= '' and C_Area_Name is not null) and Division_Code='" + div_code + "' order by C_Area_Name ";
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
        public DataSet FindChem_ALL(string sFindQry, string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = " SELECT C_Chemist_Code,C_Chemist_Name,C_Chemist_Hospital,C_Chemist_Address_One,C_Chemist_Address_Two " +
                     " ,C_Chemist_City,C_Pincode,C_Chemist_Contact_Person,C_Chemist_Mobile,C_Email_ID,C_Area_Name " +
                     " ,C_Created_Date,C_Approved_Date,Allocated_IDs,Allocated_Id_Name,C_Territory_Code,C_Territory_Name " +
                     " ,C_Active_Flag,Division_Code,MR_HQ_Name,Unique_No  FROM [dbo].[Mas_Common_Chms] " +
                     "  where  Allocated_IDs Not like '%" + sf_code + "%' and C_Active_Flag=0 " +
                      sFindQry +
                       " ORDER BY C_Chemist_Name";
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
        public DataSet Get_Uni_Chem_Unique(string C_Chemist_Code, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = " SELECT C_Chemist_Code,C_Chemist_Name,C_Chemist_Hospital,C_Chemist_Address_One,C_Chemist_Address_Two " +
                     " ,C_Chemist_City,C_Pincode,C_Chemist_Contact_Person,C_Chemist_Mobile,C_Email_ID,C_Area_Name " +
                     " ,C_Created_Date,C_Approved_Date,Allocated_IDs,Allocated_Id_Name,C_Territory_Code,C_Territory_Name " +
                     " ,C_Active_Flag,Division_Code,MR_HQ_Name,Unique_No  FROM [dbo].[Mas_Common_Chms] " +
                     "  where Unique_No='" + C_Chemist_Code + "' and C_Active_Flag=0 and Division_Code='" + div_code + "'";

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
               
        public DataSet FetchCategory_Div(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();


            DataSet dsTerr = null;



            strQry = " SELECT 0 as Cat_Code,'---Select---' as Chem_Cat_SName, '' as Chem_Cat_Name " +
                         " UNION " +
                     " SELECT Cat_Code,Chem_Cat_SName,Chem_Cat_Name " +
                     " FROM  Mas_Chemist_Category where division_Code = '" + div_code + "' AND Chem_Cat_Active_Flag=0 ";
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
        public DataSet Chem_Pending(string sfcode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;


            strQry = "SELECT Chemists_Code, Chemists_Name, Chemists_Address1, Chemists_Contact, Territory_Code, Chemists_Phone, Chemists_Fax, Chemists_EMail, Chemists_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = e.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),e.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Chemist_Code,Chemists_address3,'Existing' mode,'' Reject_Reason " +
                     " FROM Mas_Chemists e " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Chemists_Active_Flag in (2) " +
                     " Union " +
                     " SELECT Chemists_Code, Chemists_Name, Chemists_Address1, Chemists_Contact, Territory_Code, Chemists_Phone, Chemists_Fax, Chemists_EMail, Chemists_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Chemist_Code,Chemists_address3,'New' mode,'' Reject_Reason " +
                     " FROM Mas_Chemists_One d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Chemists_Active_Flag in (2) ";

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
        public DataSet Chem_Rej_List(string sfcode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;


            strQry = "SELECT Chemists_Code, Chemists_Name, Chemists_Address1, Chemists_Contact, Territory_Code, Chemists_Phone, Chemists_Fax, Chemists_EMail, Chemists_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Chemist_Code,Chemists_address3, " +
                       " case when d.Chemists_Active_Flag=1 then 'New' " +
                       " else case when d.Chemists_Active_Flag=4 then 'Existing' " +
                       " end end as mode,Reject_Reason " +
                     " FROM Mas_Chemists_One d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Chemists_Active_Flag in (1,4) ";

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
        public DataSet Get_Uni_Chem(string C_Chemist_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = " SELECT C_Chemist_Code,C_Chemist_Name,C_Chemist_Hospital,C_Chemist_Address_One,C_Chemist_Address_Two " +
                     " ,C_Chemist_City,C_Pincode,C_Chemist_Contact_Person,C_Chemist_Mobile,C_Email_ID,C_Area_Name " +
                     " ,C_Created_Date,C_Approved_Date,Allocated_IDs,Allocated_Id_Name,C_Territory_Code,C_Territory_Name " +
                     " ,C_Active_Flag,Division_Code,MR_HQ_Name,Unique_No  FROM [dbo].[Mas_Common_Chms] " +
                     "  where C_Chemist_Code='" + C_Chemist_Code + "' and C_Active_Flag=0 ";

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
        public DataSet getChem_Ex(string sfcode, string div_code, string chem_code, string c_chem_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT Chemists_Code, Chemists_Name, Chemists_Address1, Chemists_Contact, Territory_Code, Chemists_Phone, Chemists_Fax, Chemists_EMail, Chemists_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Chemist_Code,Chemists_Address3 " +
                     " FROM Mas_Chemists d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Chemists_Active_Flag = 2 and Chemists_Code='" + chem_code + "' and C_Chemist_Code ='" + c_chem_code + "' ";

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
        public DataSet getChem_Ex_admin(string sfcode, string div_code, string chem_code, string c_chem_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT Chemists_Code, Chemists_Name, Chemists_Address1, Chemists_Contact, Territory_Code, Chemists_Phone, Chemists_Fax, Chemists_EMail, Chemists_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Chemist_Code,Chemists_Address3 " +
                     " FROM Mas_Chemists d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Chemists_Active_Flag = 5 and Chemists_Code='" + chem_code + "' and C_Chemist_Code ='" + c_chem_code + "' ";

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
        public int ApproveAdd_Chemist(string sf_code, string chem_code, int iVal, int oVal, string sf_name, string C_chem_dr)
        {
            int iReturn = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = " UPDATE Mas_Chemists" +
                       " SET Chemists_Active_Flag=" + iVal + ", " +
                       " LastUpdt_Date = getdate() " +
                       " where Chemists_Code = '" + chem_code + "' and Chemists_Active_Flag = " + oVal + " and C_Chemist_Code ='" + C_chem_dr + "'";
                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public int Reject_Chemists_Unique(string sf_code, string dr_code, int iVal, int oVal, string reason, string common)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "Exec Chemist_Reject '" + sf_code + "','" + dr_code + "'," + iVal + "," + oVal + ",'" + reason + "' ,'" + common + "'";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public DataSet getNew_Chem_admin_Edit(string sfcode, string div_code, string Chem_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;


            strQry = "SELECT Chemists_Code, Chemists_Name, Chemists_Address1, Chemists_Contact, Territory_Code, Chemists_Phone, Chemists_Fax, Chemists_EMail, Chemists_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Chemist_Code,Chemists_address3 " +
                     " FROM Mas_Chemists_One d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Chemists_Active_Flag = 5  and Chemists_Code='" + Chem_Code + "'";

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
        public DataSet getNew_Chem_mgr_Edit(string sfcode, string div_code, string Chem_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;


            strQry = "SELECT Chemists_Code, Chemists_Name, Chemists_Address1, Chemists_Contact, Territory_Code, Chemists_Phone, Chemists_Fax, Chemists_EMail, Chemists_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Chemist_Code,Chemists_address3 " +
                     " FROM Mas_Chemists_One d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Chemists_Active_Flag = 2  and Chemists_Code='" + Chem_Code + "'";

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
        public int Reject_New_Chem_Reason(string sf_code, string chem_code, int iVal, int oVal, string sf_name, string Common_chem, string Reject)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();



                strQry = "UPDATE Mas_chemists_One " +
                            " SET Chemists_Active_Flag= " + iVal + " , " +
                            " LastUpdt_Date = getdate(), C_Chemist_Code=NULL, Reject_Reason ='" + Reject + "' " +
                            " WHERE sf_code = '" + sf_code + "' and Chemists_Code = '" + chem_code + "' and Chemists_Active_Flag = " + oVal + " ";

                iReturn = db.ExecQry(strQry);

                strQry = "delete from Mas_Common_Chms where C_Chemist_Code='" + Common_chem + "'";
                iReturn = db.ExecQry(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public DataSet getNew_Chem_mgr_List(string sfcode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;


            strQry = "SELECT Chemists_Code, Chemists_Name, Chemists_Address1, Chemists_Contact, Territory_Code, Chemists_Phone, Chemists_Fax, Chemists_EMail, Chemists_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Chemist_Code,Chemists_address3 " +
                     " FROM Mas_Chemists_One d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Chemists_Active_Flag = 2  ";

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
        public DataSet getNew_Chem_admin_List(string sfcode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;


            strQry = "SELECT Chemists_Code, Chemists_Name, Chemists_Address1, Chemists_Contact, Territory_Code, Chemists_Phone, Chemists_Fax, Chemists_EMail, Chemists_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Chemist_Code,Chemists_address3 " +
                     " FROM Mas_Chemists_One d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Chemists_Active_Flag = 5  ";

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
        public DataSet getChem_mgr_List_Ex(string sfcode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT Chemists_Code, Chemists_Name, Chemists_Address1, Chemists_Contact, Territory_Code, Chemists_Phone, Chemists_Fax, Chemists_EMail, Chemists_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Chemist_Code,Chemists_Address3 " +
                     " FROM Mas_Chemists d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Chemists_Active_Flag = 2";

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
        public DataSet getChem_admin_List_Ex(string sfcode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT Chemists_Code, Chemists_Name, Chemists_Address1, Chemists_Contact, Territory_Code, Chemists_Phone, Chemists_Fax, Chemists_EMail, Chemists_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Chemist_Code,Chemists_Address3 " +
                     " FROM Mas_Chemists d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Chemists_Active_Flag = 5";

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
        public DataSet getChem_Unique_Mgr_cnt(string sf_code, int iVal, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = " select distinct b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name, COUNT(Chemists_Code)  Chem_cnt, 'New' as mode  " +
                        " from Mas_Chemists_One a, Mas_Salesforce b,Mas_Salesforce_AM c " +
                        " where c.LstDr_AM='" + sf_code + "' and  a.Sf_Code = b.Sf_Code and b.Sf_Code=c.Sf_Code and a.Chemists_Active_Flag = " + iVal + " and  a.Division_code in('" + div_code + "')" +
                        " group by b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name " +
                 " Union " +

                " select distinct b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name, COUNT(Chemists_Code)  Chem_cnt, 'Existing' as mode  " +
                        " from Mas_Chemists a, Mas_Salesforce b,Mas_Salesforce_AM c " +
                        " where c.LstDr_AM='" + sf_code + "' and  a.Sf_Code = b.Sf_Code and b.Sf_Code=c.Sf_Code and a.Chemists_Active_Flag = " + iVal + " and  a.Division_code in('" + div_code + "')" +
                        " group by b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name ";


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

        //Hospital
        public int Reject_New_Hsptl_Reason(string sf_code, string Hsptl_code, int iVal, int oVal, string sf_name, string Common_hsptl, string Reject)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();



                strQry = "UPDATE Mas_Hospitals_One " +
                            " SET Hospitals_Active_Flag= " + iVal + " , " +
                            " LastUpdt_Date = getdate(), C_Hospital_Code=NULL, Reject_Reason ='" + Reject + "' " +
                            " WHERE sf_code = '" + sf_code + "' and Hospitals_Code = '" + Hsptl_code + "' and Hospitals_Active_Flag = " + oVal + " ";

                iReturn = db.ExecQry(strQry);

                strQry = "delete from Mas_Common_Hsptl where C_Hospital_Code='" + Common_hsptl + "'";
                iReturn = db.ExecQry(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }

        public DataSet FetchClass_Div(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();


            DataSet dsTerr = null;



            strQry = " SELECT 0 as Doc_Clscode,'---Select---' as Doc_ClsSName, '' as Chem_Cat_Name " +
                         " UNION " +
                     " SELECT Doc_Clscode,Doc_ClsSName,Doc_ClsName " +
                     " FROM  Mas_Doc_Class where division_Code = '" + div_code + "' AND Doc_Cls_ActiveFlag=0 AND 'H' in (select * from  dbo.splitstring(type,','))";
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
        public DataSet GetArea_Hsptl(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsTerr = null;

            strQry =
                     " SELECT distinct C_Area_Name " +
                     " FROM  Mas_Common_Hsptl where ( C_Area_Name!= '' and C_Area_Name is not null) and Division_Code='" + div_code + "' order by C_Area_Name ";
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

        public DataSet GetHospital_City(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsTerr = null;

            strQry =
                     " SELECT distinct C_Hospital_City " +
                     " FROM  Mas_Common_Hsptl where ( C_Hospital_City!= '' and C_Hospital_City is not null) and Division_Code='" + div_code + "' order by C_Hospital_City ";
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
        public DataSet getNew_Hsptl_admin_Edit(string sfcode, string div_code, string Hsptl_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;


            strQry = "SELECT Hospitals_Code, Hospitals_Name, Hospitals_Address, Territory_Code, Hospitals_EMail, Hospitals_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Hospital_Code " +
                     " FROM Mas_Hospitals_One d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Hospitals_Active_Flag = 5  and Hospitals_Code='" + Hsptl_Code + "'";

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
        public DataSet getNew_Hsptl_mgr_Edit(string sfcode, string div_code, string Hsptl_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;


            strQry = "SELECT Hospitals_Code, Hospitals_Name, Hospitals_Address, Territory_Code, Hospitals_EMail, Hospitals_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Hospital_Code " +
                     " FROM Mas_Hospitals_One d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Hospitals_Active_Flag = 2  and Hospitals_Code='" + Hsptl_Code + "'";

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

        public DataSet getHsptl_Ex_admin(string sfcode, string div_code, string hsptl_code, string c_hsptl_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT Hospital_Code, Hospital_Name, Hospital_Address, Hospital_Contact, Territory_Code, Hospital_Phone, Hospital_Fax, Hospital_EMail, Hospital_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Hospital_Code,Hospital_Address3 " +
                     " FROM Mas_Hospital d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Hospital_Active_Flag = 5 and Hospital_Code='" + hsptl_code + "' and C_Hospital_Code ='" + c_hsptl_code + "' ";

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
        public DataSet getHsptl_Unique_admin_cnt(int iVal, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = " select distinct b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name, COUNT(Hospitals_Code)  Chem_cnt, 'New' as mode  " +
                        " from mas_hospitals_one a, Mas_Salesforce b,Mas_Salesforce_AM c " +
                        " where  a.Sf_Code = b.Sf_Code and b.Sf_Code=c.Sf_Code and a.Hospitals_Active_Flag = " + iVal + " and  a.Division_code in('" + div_code + "')" +
                        " group by b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name " +
                 " Union " +

                " select distinct b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name, COUNT(Hospital_Code)  Chem_cnt, 'Existing' as mode  " +
                        " from mas_hospital a, Mas_Salesforce b,Mas_Salesforce_AM c " +
                        " where  a.Sf_Code = b.Sf_Code and b.Sf_Code=c.Sf_Code and a.Hospital_Active_Flag = " + iVal + " and  a.Division_code in('" + div_code + "')" +
                        " group by b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name ";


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

        public DataSet Get_Uni_Hsptl(string C_Hospital_Code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = " SELECT C_Hospital_Code,C_Hospital_Name,C_Hospital_Address " +
                     " ,C_Hospital_City,C_Pincode,C_Hospital_Mobile,C_Email_ID,C_Area_Name " +
                     " ,C_Created_Date,C_Approved_Date,Allocated_IDs,Allocated_Id_Name,C_Territory_Code,C_Territory_Name " +
                     " ,C_Active_Flag,Division_Code,MR_HQ_Name,Unique_No  FROM [dbo].[Mas_Common_Hsptl] " +
                     "  where C_Hospital_Code='" + C_Hospital_Code + "' and C_Active_Flag=0 ";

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
        public DataSet getHsptl_Ex(string sfcode, string div_code, string hsptl_code, string c_hsptl_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT Hospital_Code, Hospital_Name, Hospital_Address, Hospital_Contact, Territory_Code, Hospital_Phone, Hospital_Fax, Hospital_EMail, Hospital_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Hospital_Code,Hospital_Address3 " +
                     " FROM Mas_Hospital d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Hospital_Active_Flag = 2 and Hospital_Code='" + hsptl_code + "' and C_Hospital_Code ='" + c_hsptl_code + "' ";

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
        public int ApproveAdd_Hospital(string sf_code, string hsptl_code, int iVal, int oVal, string sf_name, string C_hsptl_dr)
        {
            int iReturn = -1;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = " UPDATE Mas_Hospital" +
                       " SET Hospital_Active_Flag=" + iVal + ", " +
                       " LastUpdt_Date = getdate() " +
                       " where Hospital_Code = '" + hsptl_code + "' and Hospital_Active_Flag = " + oVal + " and C_Hospital_Code ='" + C_hsptl_dr + "'";
                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        public int Reject_Hospitals_Unique(string sf_code, string dr_code, int iVal, int oVal, string reason, string common)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "Exec Hospital_Reject '" + sf_code + "','" + dr_code + "'," + iVal + "," + oVal + ",'" + reason + "' ,'" + common + "'";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }

        public DataSet FindHsptl_ALL(string sFindQry, string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = " SELECT C_Hospital_Code,C_Hospital_Name,C_Hospital_Address " +
                     " ,C_Hospital_City,C_Pincode,C_Hospital_Mobile,C_Email_ID,C_Area_Name " +
                     " ,C_Created_Date,C_Approved_Date,Allocated_IDs,Allocated_Id_Name,C_Territory_Code,C_Territory_Name " +
                     " ,C_Active_Flag,Division_Code,MR_HQ_Name,Unique_No  FROM [dbo].[Mas_Common_Hsptl] " +
                     "  where  Allocated_IDs like '%" + sf_code + "%' and C_Active_Flag=0 " +
                      sFindQry +
                       " ORDER BY C_Hospital_Name";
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

        public DataSet Get_Uni_Hsptl_Unique(string C_Hospital_Code, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = " SELECT C_Hospital_Code,C_Hospital_Name,C_Hospital_Address " +
                     " ,C_Hospital_City,C_Pincode,C_Hospital_Mobile,C_Email_ID " +
                     " ,C_Created_Date,C_Approved_Date,C_Territory_Code,C_Territory_Name " +
                     " ,C_Active_Flag,Division_Code,Unique_No  FROM [dbo].[Mas_Common_Hsptl] " +
                     "  where Unique_No='" + C_Hospital_Code + "' and C_Active_Flag=0 and Division_Code='" + div_code + "'";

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
        public int GetCommonHsptlCode()
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT ISNULL(MAX(C_Hospital_Code),0)+1 FROM Mas_Common_Hsptl ";

                iReturn = db.Exec_Scalar(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }

        public int GetCommonHsptlCode_Unique(string div_code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT ISNULL(MAX(Unique_No),0)+1 FROM Mas_Common_Hsptl where Division_Code='" + div_code + "' ";

                iReturn = db.Exec_Scalar(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public int GetHospitalCode()
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT isnull(Max(Hospital_Code)+1,'1') Hospital_Code from Mas_Hospital";

                iReturn = db.Exec_Scalar(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public int GetHospitalCode_one()
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT isnull(max(Hospitals_Code)+1,'1') Hospitals_Code from Mas_Hospitals_One";

                iReturn = db.Exec_Scalar(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;

        }
        public DataSet getNew_Hsptl_mgr_List(string sfcode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;


            strQry = "SELECT Hospitals_Code, Hospitals_Name, Hospitals_Address, Territory_Code, Hospitals_EMail, Hospitals_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Hospital_Code " +
                     " FROM Mas_Hospitals_One d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Hospitals_Active_Flag = 2  ";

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
        public DataSet getNew_Hsptl_admin_List(string sfcode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;


            strQry = "SELECT Hospitals_Code, Hospitals_Name, Hospitals_Address, Territory_Code, Hospitals_EMail, Hospitals_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Hospital_Code " +
                     " FROM Mas_Hospitals_One d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Hospitals_Active_Flag = 5  ";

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
        public DataSet getHsptl_mgr_List_Ex(string sfcode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT Hospitals_Code, Hospitals_Name, Hospitals_Address1, Hospitals_Contact, Territory_Code, Hospitals_Phone, Hospitals_Fax, Hospitals_EMail, Hospitals_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Hospital_Code,Hospitals_Address3 " +
                     " FROM Mas_Hospital d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Hospitals_Active_Flag = 2";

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
        public DataSet getHsptl_admin_List_Ex(string sfcode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = "SELECT Hospitals_Code, Hospitals_Name, Hospitals_Address1, Hospitals_Contact, Territory_Code, Hospitals_Phone, Hospitals_Fax, Hospitals_EMail, Hospitals_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Hospital_Code,Hospitals_Address3 " +
                     " FROM Mas_Hospital d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Hospitals_Active_Flag = 5";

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
        public DataSet getHsptl_Unique_Mgr_cnt(string sf_code, int iVal, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;

            strQry = " select distinct b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name, COUNT(Hospitals_Code)  Hsptl_cnt, 'New' as mode  " +
                        " from Mas_Hospitals_One a, Mas_Salesforce b,Mas_Salesforce_AM c " +
                        " where c.LstDr_AM='" + sf_code + "' and  a.Sf_Code = b.Sf_Code and b.Sf_Code=c.Sf_Code and a.Hospitals_Active_Flag = " + iVal + " and  a.Division_code in('" + div_code + "')" +
                        " group by b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name " +
                 " Union " +

                " select distinct b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name, COUNT(Hospital_Code)  Hsptl_cnt, 'Existing' as mode  " +
                        " from Mas_Hospital a, Mas_Salesforce b,Mas_Salesforce_AM c " +
                        " where c.LstDr_AM='" + sf_code + "' and  a.Sf_Code = b.Sf_Code and b.Sf_Code=c.Sf_Code and a.Hospital_Active_Flag = " + iVal + " and  a.Division_code in('" + div_code + "')" +
                        " group by b.Sf_Code,b.Sf_Name, b.Sf_HQ, b.sf_Designation_Short_Name ";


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
        public DataSet Hsptl_Pending(string sfcode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;


            strQry = "SELECT Hospital_Code, Hospital_Name, Hospital_Address, Territory_Code, Hospital_EMail, Hospital_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = e.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),e.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Hospital_Code,'Existing' mode,'' Reject_Reason " +
                     " FROM Mas_Hospital e " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Hospitals_Active_Flag in (2) " +
                     " Union " +
                     " SELECT Hospitals_Code, Hospitals_Name, Hospitals_Address, Territory_Code, Hospitals_EMail, Hospitals_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Hospital_Code,'New' mode,'' Reject_Reason " +
                     " FROM Mas_Hospitals_One d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Hospitals_Active_Flag in (2) ";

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
        public DataSet Hsptl_Rej_List(string sfcode, string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsListedDR = null;


            strQry = "SELECT Hospitals_Code, Hospitals_Name, Hospitals_Address, Territory_Code, Hospitals_EMail, Hospitals_Mobile," +
                     " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and t.sf_code = '" + sfcode + "' and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,C_Hospital_Code, " +
                       " case when d.Hospitals_Active_Flag=1 then 'New' " +
                       " else case when d.Hospitals_Active_Flag=4 then 'Existing' " +
                       " end end as mode,Reject_Reason " +
                     " FROM Mas_Hospitals_One d " +
                     " WHERE Sf_Code =  '" + sfcode + "' and Division_code='" + div_code + "' " +
                     " AND Hospitals_Active_Flag in (1,4) ";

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

        public DataSet GetArea_Hos(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsTerr = null;

            strQry =
                     " SELECT distinct C_Area_Name " +
                     " FROM  Mas_Common_Hsptl where ( C_Area_Name!= '' and C_Area_Name is not null) and Division_Code='" + div_code + "' order by C_Area_Name ";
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
        public DataSet getChemists1(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = "SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Contact,d.Chemists_Address1,d.Chemists_Phone,t.Territory_Code, " +
                        " t.territory_Name,convert(char(11),d.Created_Date ,103)Created_Date FROM " +
                        "Mas_Chemists d, Mas_Territory_Creation t " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                        "and d.Chemists_Active_Flag = 0 order by Chemists_Name";//convert(char(11),ListedDr_Deactivate_Date,103)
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
        public DataSet getTerritory_New(string sf_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsTerr = null;

            //strQry = " SELECT a.Territory_Code, a.Territory_Name, a.Territory_SName, " +
            //         " case when a.Territory_Cat=1 then 'HQ' " +
            //         " else case when a.Territory_Cat=2 then 'EX' " +
            //         " else case when a.Territory_Cat=3 then 'OS' " +
            //         " else 'OS-EX' " +
            //         " end end end as Territory_Cat, " +
            //    //   " (select COUNT(b.ListedDrCode) from Mas_ListedDr b where a.Territory_Code=b.Territory_Code " +
            //    //" (select COUNT(b.ListedDrCode) from Mas_ListedDr b where " +
            //    //" (b.Territory_Code like cast(a.Territory_Code as varchar) +','+'%' or b.Territory_Code like '%'+','+ cast(a.Territory_Code as varchar) +','+'%'" +
            //    //" or b.Territory_Code like cast(a.Territory_Code as varchar ) )" +
            //    //" and b.ListedDr_Active_Flag=0) ListedDR_Count, " +
            //           " (select COUNT(b.ListedDrCode) from Mas_ListedDr b where b.Territory_Code = cast(a.Territory_Code as varchar ) " +
            //         " and b.ListedDr_Active_Flag=0) ListedDR_Count, " +
            //         " (select COUNT(b.Chemists_Code) from Mas_Chemists b where a.Territory_Code=b.Territory_Code " +
            //         " and b.Chemists_Active_Flag=0) Chemists_Count, " +
            //         " (select COUNT(b.Hospital_Code) from Mas_Hospital b where a.Territory_Code=b.Territory_Code " +
            //         " and b.Hospital_Active_Flag =0) Hospital_Count, " +
            //         " (select COUNT(b.UnListedDrCode) from Mas_UnListedDr b where a.Territory_Code=b.Territory_Code " +
            //         " and b.UnListedDr_Active_Flag=0) UnListedDR_Count " +
            //         " FROM  Mas_Territory_Creation a where a.Sf_Code = '" + sf_code + "'  and a.Territory_Active_Flag=0";
            strQry = " SELECT a.Territory_Code, a.Territory_Name, a.Territory_SName, " +
       " case when a.Territory_Cat=1 then 'HQ' " +
       " else case when a.Territory_Cat=2 then 'EX' " +
       " else case when a.Territory_Cat=3 then 'OS' " +
       " else 'OS-EX'  " +
       " end end end as Territory_Cat, " +
       " (select COUNT(b.ListedDrCode) from Mas_ListedDr b where CHARINDEX(cast(a.Territory_Code as varchar),b.Territory_Code) > 0 and a.SF_Code = b.Sf_Code " +
       "  and b.ListedDr_Active_Flag=0) ListedDR_Count, " +
       "  (select COUNT(b.Chemists_Code) from Mas_Chemists b where  CHARINDEX(cast(a.Territory_Code as varchar),b.Territory_Code) > 0 and  a.SF_Code = b.Sf_Code " +
       " and b.Chemists_Active_Flag=0) Chemists_Count, " +
       " (select COUNT(b.Hospital_Code) from Mas_Hospital b where  CHARINDEX(cast(a.Territory_Code as varchar),b.Territory_Code) > 0 and  a.SF_Code = b.Sf_Code " +
       " and b.Hospital_Active_Flag =0) Hospital_Count, " +
       " (select COUNT(b.UnListedDrCode) from Mas_UnListedDr b where  CHARINDEX(cast(a.Territory_Code as varchar),b.Territory_Code) > 0 and  a.SF_Code = b.Sf_Code " +
       " and b.UnListedDr_Active_Flag=0) UnListedDR_Count, " +
       " (select sf_name from mas_salesforce b where a.sf_code=b.sf_code ) sf_name,Alias_Name " +
       " FROM  Mas_Territory_Creation a where a.Sf_Code = '" + sf_code + "'  and a.Territory_Active_Flag=0 " +
       " order by Territory_Name";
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

        public DataSet getChemists_React1(string sfcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;

            strQry = "SELECT d.Chemists_Code, d.Chemists_Name, d.Chemists_Contact,d.Chemists_Address1,d.Chemists_Phone,t.Territory_Code, t.territory_Name," +
                        "convert(char(11),d.Chemists_DeActivate_Date,103) Chemists_DeActivate_Date FROM " +
                        "Mas_Chemists d, Mas_Territory_Creation t " +
                        "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                        "and d.Chemists_Active_Flag = 1";//convert(char(11),ListedDr_Deactivate_Date,103)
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
        public DataSet FetchCategory_chem(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsTerr = null;


            strQry = " SELECT Cat_Code,Chem_Cat_SName,Chem_Cat_Name " +
                  " FROM  Mas_Chemist_Category where division_Code = '" + div_code + "' AND Chem_Cat_Active_Flag=0 ";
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
        public int TransferGeoChemist(string Chemists_Code, int chemists_cd)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                DataSet dsChemists = null;
                strQry = "select * from [map_GEO_ChemiCustomers] where Cust_Code = '" + Chemists_Code + "'";
                dsChemists = db.Exec_DataSet(strQry);

                int mapID = -1;
                foreach (DataRow dr in dsChemists.Tables[0].Rows)
                {
                    strQry = "SELECT ISNULL(MAX(MapId),0)+1 FROM map_GEO_ChemiCustomers ";
                    mapID = db.Exec_Scalar(strQry);

                    strQry = " Insert into map_GEO_ChemiCustomers " +
                            " (MapId, Cust_Code, lat, long, addrs, StatFlag, Division_code, imge_name) " +
                            " (select '" + mapID + "', '" + chemists_cd + "', lat, long, addrs, StatFlag, Division_code, imge_name from [map_GEO_ChemiCustomers] " +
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
        // start - mary - 19/12/2022
        public DataSet getChemists_New(string sfcode, string chemists_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;




            strQry = " Select Chemists_Code,Chemists_Name,Class_Code,Cat_Code,Chemists_Type,Chemists_DOB,Chemists_DOA,Chemists_Title,Chemists_Address1,Chemists_address2,Chemists_address3,Chemists_PinCode, " +
                    " stuff((select '~ '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,d.Territory_Code, " +
                    " Chemists_Phone,Chemists_Fax,Chemists_Email,Chemists_Contact,Chemists_Contact_Desg, " +
                    " d.Sf_Code,Chemists_Mobile,Name_Of_Pharmacy,National_Chemist1,PurChase_Charge, " +
                    " Name_Of_Owner,I_C_P_A,Cat_Code_Potential,Chemist_Customer,Chemist_Approx,Nationality_purchase,Nationality_Owner, " +
                    " Staff_Total,Chemist_ERP_Code " +

                    "  FROM " +
                     "Mas_Chemists d, Mas_Territory_Creation t " +
                     "WHERE d.Sf_Code =  '" + sfcode + "' and d.Territory_Code  = t.Territory_Code " +
                     "and d.Chemists_Code = '" + chemists_code + "' and d.Chemists_Active_Flag = 0";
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
        public DataSet ViewChemists(string chemists_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsChemists = null;




            strQry = " Select Chemists_Code,Chemists_Name,Class_Code,Cat_Code,Chemists_Type,Chemists_Zone,Chemists_DOB,Chemists_DOA,Chemists_Title,Chemists_Address1,Chemists_address2,Chemists_address3,Chemists_PinCode, " +
                    " stuff((select '~ '+territory_Name from Mas_Territory_Creation t where t.SF_Code = d.Sf_Code and CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0 for XML path('')),1,2,'') territory_Name,d.Territory_Code, " +
                    " Chemists_Phone,Chemists_Fax,Chemists_Email,Chemists_Contact,Chemists_Contact_Desg, " +
                    " d.Sf_Code,Chemists_Mobile,Name_Of_Pharmacy,National_Chemist1,PurChase_Charge, " +
                    " Name_Of_Owner,I_C_P_A,Cat_Code_Potential,Chemist_Customer,Chemist_Approx,Nationality_purchase,Nationality_Owner, " +
                    " Staff_Total,Chemist_ERP_Code,UTC " +

                    "  FROM " +
                     "Mas_Chemists d " +
                     "WHERE  d.Chemists_Code = '" + chemists_code + "' and d.Chemists_Active_Flag = 0";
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
        public int Detailadd(string Name, string contact, string address, string place,
                        string phone, string Email, string Mobile, string ERP_Code, string class_code, string category, string title, string DR, string DOB, string DOA, string sf_code)
        {

            int iReturn = -1;

            DB_EReporting db = new DB_EReporting();

            try
            {

                int Division_Code = -1;
                int chemists_code = -1;

                strQry = "select division_code from Mas_Salesforce_AM where Sf_Code = '" + sf_code + "' ";
                Division_Code = db.Exec_Scalar(strQry);

                strQry = "SELECT ISNULL(MAX(Chemists_Code),0)+1 FROM Mas_Chemists";
                chemists_code = db.Exec_Scalar(strQry);


                strQry = "insert into Mas_Chemists(Chemists_Email,Chemists_Phone,Chemists_Contact,Chemists_Name,Chemists_Fax, Division_Code,Sf_Code,Chemists_Active_Flag," +
                          " Chemists_Title, Chemists_Mobile, Class_Code, Cat_Code,Territory_Code,Chemists_Address1,Chemist_ERP_Code,Chemists_DOB,Chemists_DOA,Created_Date,Chemists_Code) " +
                          " VALUES('" + Email + "', '" + phone + "', N'" + contact + "', N'" + Name + "', " +
                          " '" + place + "', '" + Division_Code + "','" + sf_code + "',0, '" + title + "','" + Mobile + "','" + class_code + "','" + category + "','" + DR + "',N'" + address + "','" + ERP_Code + "','" + DOB + "','" + DOA + "',getdate(),'" + chemists_code + "')";


                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }


        public int RecordUpdate(string Name, string contact, string address, string place,
                          string phone, string Email, string Mobile, string ERP_Code, string class_code, string category, string title, string DR, string DOB, string DOA, string sf_code, string chem_code)
        {

            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_Chemists " +
                       "Set Chemists_Email = '" + Email + "', Chemists_Phone = '" + phone + "',Chemists_Contact= N'" + contact + "'," +
                       " Chemists_Name = N'" + Name + "', Chemists_Fax = '" + place + "'," +
                        " Chemists_Title = '" + title + "',Chemists_Mobile = '" + Mobile + "',Class_Code = '" + class_code + "',Cat_Code='" + category + "'," +
                           " Territory_Code = '" + DR + "',Chemists_Address1 = N'" + address + "',Chemist_ERP_Code = '" + ERP_Code + "'," +
                         " LastUpdt_Date = getdate(),Chemists_DOB= '" + DOB + "',Chemists_DOA= '" + DOA + "' " +
                         " WHERE Chemists_Code = '" + chem_code + "'  and  sf_code = '" + sf_code + "'";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return iReturn;
        }
        // end
    }
}
