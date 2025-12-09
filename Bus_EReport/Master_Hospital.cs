using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Text;
using System.Data;
using DBase_EReport;
using System.Configuration;

namespace Bus_EReport
{
    public class Master_Hospital
    {
        private string strQry = string.Empty;
        //Hospital_segment Insert
        public int Hosp_Segment_RecordAdd(string divcode, string Hos_Seg_SName, string Hos_Seg_Name)
        {
            int iReturn = -1;
            if (!RecordExist_Hos_Seg(Hos_Seg_Name, divcode))
            {
                if (!sRecordExist_Hos_Seg(Hos_Seg_SName, divcode))
                {
                    try
                    {
                        DB_EReporting db = new DB_EReporting();
                        strQry = "SELECT isnull(max(Hos_Seg_Code)+1,'1') Hos_Seg_Code from mas_hospital_segment ";
                        int Hos_Seg_Code = db.Exec_Scalar(strQry);

                        strQry = "INSERT INTO Mas_Hospital_Segment(Hos_Seg_Code,Hos_Seg_SName,Hos_Seg_Name,Active_Flag,Created_Date,Updated_Date,Division_Code)" +
                                 "values('" + Hos_Seg_Code + "','" + Hos_Seg_SName + "', '" + Hos_Seg_Name + "',0,getdate(),getdate(),'" + divcode + "')";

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
        public bool sRecordExist_Hos_Seg(string Hos_Seg_SName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Hos_Seg_SName) FROM Mas_Hospital_Segment WHERE Hos_Seg_SName='" + Hos_Seg_SName + "'AND Division_Code='" + divcode + "' ";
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
        public bool RecordExist_Hos_Seg(string Hos_Seg_Name, string divcode)
        {
            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Hos_Seg_Name) FROM Mas_Hospital_Segment WHERE Hos_Seg_Name='" + Hos_Seg_Name + "'AND Division_Code='" + divcode + "' ";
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
        public DataSet getHos_Seg(string divcode, string Hos_Seg_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT Hos_Seg_SName,Hos_Seg_Name FROM  Mas_Hospital_Segment " +
                     " WHERE Hos_Seg_code='" + Hos_Seg_code + "' AND Division_Code= '" + divcode + "' " +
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
        public DataSet getHos_SegList(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT Hos_Seg_Code,Hos_Seg_SName,Hos_Seg_Name,active_flag " +
                     " FROM Mas_Hospital_Segment WHERE Division_Code= '" + divcode + "' and active_flag=0 " +
                     " ORDER BY Hos_Seg_Code";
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
        public int Segment_DeActivate(int Hos_Seg_Code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE mas_hospital_segment " +
                            " SET Active_Flag=1 ," +
                            " Updated_Date = getdate() " +
                            " WHERE Hos_Seg_Code = '" + Hos_Seg_Code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        } 
        public int Hos_Seg_RecordUpdate(int Hos_Seg_Code, string Hos_Seg_SName, string Hos_Seg_Name, string divcode)
        {
            int iReturn = -1;
            if (!RecordExist_Hos_SegUpdate(Hos_Seg_Code,Hos_Seg_Name, divcode))
            {
                if (!sRecordExist_Hos_SegUpdate(Hos_Seg_Code,Hos_Seg_SName, divcode))
                {
                    try
                    {

                        DB_EReporting db = new DB_EReporting();

                        strQry = "UPDATE Mas_Hospital_Segment " +
                                 " SET Hos_Seg_SName = '" + Hos_Seg_SName + "', " +
                                 " Hos_Seg_Name = '" + Hos_Seg_Name + "' ," +
                                 " Updated_Date = getdate() " +
                                 " WHERE Hos_Seg_Code = '" + Hos_Seg_Code + "' ";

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
        public bool sRecordExist_Hos_SegUpdate(int Hos_Seg_Code,string Hos_Seg_SName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Hos_Seg_SName) FROM Mas_Hospital_Segment WHERE Hos_Seg_SName='" + Hos_Seg_SName + "'AND Division_Code='" + divcode + "' AND Hos_Seg_Code='" + Hos_Seg_Code + "'";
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
        public bool RecordExist_Hos_SegUpdate(int Hos_Seg_Code,string Hos_Seg_Name, string divcode)
        {
            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Hos_Seg_Name) FROM Mas_Hospital_Segment WHERE Hos_Seg_Name='" + Hos_Seg_Name + "'AND Division_Code='" + divcode + "' AND Hos_Seg_Code='" + Hos_Seg_Code + "'";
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

        public DataSet getSeg_Re(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT Hos_Seg_Code,Hos_Seg_SName,Hos_Seg_Name FROM  mas_hospital_segment " +
                     " WHERE Active_Flag=1 AND Division_Code= '" + divcode + "' " +
                     " ORDER BY Hos_Seg_Code";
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
        public int SegReActivate(int Hos_Seg_Code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE mas_hospital_segment " +
                            " SET Active_Flag=0 ," +
                            " Updated_Date = getdate() " +
                            " WHERE Hos_Seg_Code = '" + Hos_Seg_Code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }


        public int Hosp_Speciality_RecordAdd(string divcode, string Hos_Spec_SName, string Hos_Spec_Name)
        {
            int iReturn = -1;
            if (!RecordExist_Hos_Spec(Hos_Spec_Name, divcode))
            {
                if (!sRecordExist_Hos_Spec(Hos_Spec_SName, divcode))
                {
                    try
                    {
                        DB_EReporting db = new DB_EReporting();
                        strQry = "SELECT isnull(max(Hos_Spec_Code)+1,'1') Hos_Spec_Code from Mas_Hospital_Speciality ";
                        int Hos_Spec_Code = db.Exec_Scalar(strQry);

                        strQry = "INSERT INTO Mas_Hospital_Speciality(Hos_Spec_Code,Hos_Spec_SName,Hos_Spec_Name,Active_Flag,Created_Date,Updated_Date,Division_Code)" +
                                 "values('" + Hos_Spec_Code + "','" + Hos_Spec_SName + "', '" + Hos_Spec_Name + "',0,getdate(),getdate(),'" + divcode + "')";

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
        public bool sRecordExist_Hos_Spec(string Hos_Spec_SName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Hos_Spec_SName) FROM Mas_Hospital_Speciality WHERE Hos_Spec_SName='" + Hos_Spec_SName + "'AND Division_Code='" + divcode + "' ";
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
        public bool RecordExist_Hos_Spec(string Hos_Spec_Name, string divcode)
        {
            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Hos_Spec_Name) FROM Mas_Hospital_Speciality WHERE Hos_Spec_Name='" + Hos_Spec_Name + "'AND Division_Code='" + divcode + "' ";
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
        public DataSet getHos_SpecList(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT Hos_Spec_Code,Hos_Spec_SName,Hos_Spec_Name,active_flag " +
                     " FROM mas_hospital_speciality WHERE Division_Code= '" + divcode + "' and active_flag=0 " +
                     " ORDER BY Hos_Spec_Code";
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
        public DataSet getHos_Spec(string divcode, string Hos_Spec_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT Hos_Spec_SName,Hos_Spec_Name FROM  mas_hospital_speciality " +
                     " WHERE Hos_Spec_code='" + Hos_Spec_code + "' AND Division_Code= '" + divcode + "' " +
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

        public int Hos_Spec_RecordUpdate(int Hos_Spec_Code, string Hos_Spec_SName, string Hos_Spec_Name, string divcode)
        {
            int iReturn = -1;
            if (!RecordExist_Hos_SpecUpdate(Hos_Spec_Code, Hos_Spec_Name, divcode))
            {
                if (!sRecordExist_Hos_SpecUpdate(Hos_Spec_Code, Hos_Spec_SName, divcode))
                {
                    try
                    {

                        DB_EReporting db = new DB_EReporting();

                        strQry = "UPDATE mas_hospital_speciality " +
                                 " SET Hos_Spec_SName = '" + Hos_Spec_SName + "', " +
                                 " Hos_Spec_Name = '" + Hos_Spec_Name + "' ," +
                                 " Updated_Date = getdate() " +
                                 " WHERE Hos_Spec_Code = '" + Hos_Spec_Code + "' ";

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
        public bool sRecordExist_Hos_SpecUpdate(int Hos_Spec_Code, string Hos_Spec_SName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Hos_Spec_SName) FROM mas_hospital_speciality WHERE Hos_Spec_SName='" + Hos_Spec_SName + "'AND Division_Code='" + divcode + "' AND Hos_Spec_Code='" + Hos_Spec_Code + "'";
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
        public bool RecordExist_Hos_SpecUpdate(int Hos_Spec_Code, string Hos_Spec_Name, string divcode)
        {
            bool bRecordExist = false;  
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Hos_Spec_Name) FROM mas_hospital_speciality WHERE Hos_Spec_Name='" + Hos_Spec_Name + "'AND Division_Code='" + divcode + "' AND Hos_Spec_Code='" + Hos_Spec_Code + "'";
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
        public int Speciality_DeActivate(int Hos_Spec_Code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE mas_hospital_speciality " +
                            " SET Active_Flag=1 ," +
                            " Updated_Date = getdate() " +
                            " WHERE Hos_Spec_Code = '" + Hos_Spec_Code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public DataSet getSpec_Re(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT Hos_Spec_Code,Hos_Spec_SName,Hos_Spec_Name FROM  mas_hospital_speciality " +
                     " WHERE Active_Flag=1 AND Division_Code= '" + divcode + "' " +
                     " ORDER BY Hos_Spec_Code";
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
        public int SpecReActivate(int Hos_Spec_Code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE mas_hospital_speciality " +
                            " SET Active_Flag=0 ," +
                            " Updated_Date = getdate() " +
                            " WHERE Hos_Spec_Code = '" + Hos_Spec_Code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }

        public int Hosp_Surgeries_RecordAdd(string divcode, string Hos_Surg_SName, string Hos_Surg_Name)
        {
            int iReturn = -1;
            if (!RecordExist_Hos_Surg(Hos_Surg_Name, divcode))
            {
                if (!sRecordExist_Hos_Surg(Hos_Surg_SName, divcode))
                {
                    try
                    {
                        DB_EReporting db = new DB_EReporting();
                        strQry = "SELECT isnull(max(Hos_Surg_Code)+1,'1') Hos_Surg_Code from Mas_Hospital_Surgeries ";
                        int Hos_Surg_Code = db.Exec_Scalar(strQry);

                        strQry = "INSERT INTO Mas_Hospital_Surgeries(Hos_Surg_Code,Hos_Surg_SName,Hos_Surg_Name,Active_Flag,Created_Date,Updated_Date,Division_Code)" +
                                 "values('" + Hos_Surg_Code + "','" + Hos_Surg_SName + "', '" + Hos_Surg_Name + "',0,getdate(),getdate(),'" + divcode + "')";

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
        public bool sRecordExist_Hos_Surg(string Hos_Surg_SName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Hos_Surg_SName) FROM Mas_Hospital_Surgeries WHERE Hos_Surg_SName='" + Hos_Surg_SName + "'AND Division_Code='" + divcode + "' ";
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
        public bool RecordExist_Hos_Surg(string Hos_Surg_Name, string divcode)
        {
            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Hos_Surg_Name) FROM Mas_Hospital_Surgeries WHERE Hos_Surg_Name='" + Hos_Surg_Name + "'AND Division_Code='" + divcode + "' ";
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
        public DataSet getHos_SurgList(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT Hos_Surg_Code,Hos_Surg_SName,Hos_Surg_Name,active_flag " +
                     " FROM Mas_Hospital_Surgeries WHERE Division_Code= '" + divcode + "' and active_flag=0 " +
                     " ORDER BY Hos_Surg_Code";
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

        public int Hos_Surg_RecordUpdate(int Hos_Surg_Code, string Hos_Surg_SName, string Hos_Surg_Name, string divcode)
        {
            int iReturn = -1;
            if (!RecordExist_Hos_SurgUpdate(Hos_Surg_Code, Hos_Surg_Name, divcode))
            {
                if (!sRecordExist_Hos_SurgUpdate(Hos_Surg_Code, Hos_Surg_SName, divcode))
                {
                    try
                    {

                        DB_EReporting db = new DB_EReporting();

                        strQry = "UPDATE Mas_Hospital_Surgeries " +
                                 " SET Hos_Surg_SName = '" + Hos_Surg_SName + "', " +
                                 " Hos_Surg_Name = '" + Hos_Surg_Name + "' ," +
                                 " Updated_Date = getdate() " +
                                 " WHERE Hos_Surg_Code = '" + Hos_Surg_Code + "' ";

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
        public bool sRecordExist_Hos_SurgUpdate(int Hos_Surg_Code, string Hos_Surg_SName, string divcode)
        {

            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Hos_Surg_SName) FROM Mas_Hospital_Surgeries WHERE Hos_Surg_SName='" + Hos_Surg_SName + "'AND Division_Code='" + divcode + "' AND Hos_Surg_Code='" + Hos_Surg_Code + "'";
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
        public bool RecordExist_Hos_SurgUpdate(int Hos_Surg_Code, string Hos_Surg_Name, string divcode)
        {
            bool bRecordExist = false;
            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT COUNT(Hos_Surg_Name) FROM Mas_Hospital_Surgeries WHERE Hos_Surg_Name='" + Hos_Surg_Name + "'AND Division_Code='" + divcode + "' AND Hos_Surg_Code='" + Hos_Surg_Code + "'";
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
        public DataSet getHos_Surg(string divcode, string Hos_Surg_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT Hos_Surg_SName,Hos_Surg_Name FROM  Mas_Hospital_Surgeries " +
                     " WHERE Hos_Surg_code='" + Hos_Surg_code + "' AND Division_Code= '" + divcode + "' " +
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
        public int Surgeries_DeActivate(int Hos_Surg_Code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_Hospital_Surgeries " +
                            " SET Active_Flag=1 ," +
                            " Updated_Date = getdate() " +
                            " WHERE Hos_Surg_Code = '" + Hos_Surg_Code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public DataSet getSurg_Re(string divcode)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsDocCat = null;

            strQry = " SELECT Hos_Surg_Code,Hos_Surg_SName,Hos_Surg_Name FROM  Mas_Hospital_Surgeries " +
                     " WHERE Active_Flag=1 AND Division_Code= '" + divcode + "' " +
                     " ORDER BY Hos_Surg_Code";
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
        public int SurgReActivate(int Hos_Surg_Code)
        {
            int iReturn = -1;

            try
            {

                DB_EReporting db = new DB_EReporting();

                strQry = "UPDATE Mas_Hospital_Surgeries " +
                            " SET Active_Flag=0 ," +
                            " Updated_Date = getdate() " +
                            " WHERE Hos_Surg_Code = '" + Hos_Surg_Code + "' ";

                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
    }
}
