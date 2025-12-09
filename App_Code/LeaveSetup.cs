using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using DBase_EReport;
using System.Data.SqlClient;

namespace Bus_EReport
{
    public class LeaveSetup
    {
        private string strQry = string.Empty;
        private int Sl_No;

        public DataSet FillLeave_Type(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsAdmin = null;
            //strQry = "SELECT 0 as Leave_code,'--Select--' as Leave_SName,'' as Leave_Name " +
            //           " UNION " +
            //           " SELECT Leave_code,Leave_SName,Leave_Name " +
            //           " FROM mas_Leave_Type where Active_Flag = 0 and Division_Code='" + div_code + "' ";

            strQry = "SELECT 0 as Leave_code,'Common' as Leave_SName,'' as Leave_Name " +
                     " UNION " +                   
                     " SELECT Leave_code,Leave_SName,Leave_Name " +
                     " FROM mas_Leave_Type where Active_Flag = 0 and Division_Code='" + div_code + "' ";

            try
            {
                dsAdmin = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsAdmin;
        }

        public DataSet getLeave_Dynamic(string divcode, string Leave_Code)
        {

            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsAdmin = null;
            strQry = "select * from Mas_Leave_Policy_Dynamic where Division_Code = '" + divcode + "' and Leave_Code='" + Leave_Code + "'";

            try
            {
                dsAdmin = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsAdmin;
        }
        public int Leave_Dynamic_Entry(string div_code, string Leave_Code, string MaxContdays, string MaxdaysMonth, string MinDays, int HolidayInbetween, int StartHoliday, int EndHoliday, int StartSunday, int EndSunday, string LeaveExclude, string LeaveTakenBefore, string Attachment, int LeaveExcludeHWContinuity, int NationalHolidayInbetween)
        {
            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT ISNULL(MAX(Sl_No),0)+1 FROM Mas_Leave_Policy_Dynamic";
                Sl_No = db.Exec_Scalar(strQry);

                strQry = "SELECT count(*) FROM Mas_Leave_Policy_Dynamic where Division_Code='" + div_code + "' and Leave_Code='" + Leave_Code + "'";
                int cnt = db.Exec_Scalar(strQry);
                if (cnt > 0)
                {
                    strQry = " UPDATE Mas_Leave_Policy_Dynamic  SET  Max_Continuous_Days = '" + MaxContdays + "' , " +
                                  " Max_Days_Per_Month = '" + MaxdaysMonth + "' , " +
                                  " No_of_Min_Days = '" + MinDays + "' , " +
                                  " Holiday_Sunday_Inbetween = '" + HolidayInbetween + "' , " +
                                  " Start_On_Holiday = '" + StartHoliday + "' , " +
                                  " End_On_Holiday = '" + EndHoliday + "' , " +
                                  " Start_On_Sunday = '" + StartSunday + "' , " +
                                  " End_On_Sunday = '" + EndSunday + "' , " +
                                  " Leave_Code_Exclude='" + LeaveExclude + "'," +
                                  " Leave_Taken_Before='" + LeaveTakenBefore + "'," +
                                  " Max_Days_Attachment = '" + Attachment + "', " +
                                  " Leave_Exclude_Weekoff_Continuity = '" + LeaveExcludeHWContinuity + "'," +
                                   " National_Holiday_Inbetween ='" + NationalHolidayInbetween + "' " +

                                  " WHERE Division_Code = '" + div_code + "' and Leave_Code='" + Leave_Code + "' ";
                }
                else
                {

                    strQry = "insert into Mas_Leave_Policy_Dynamic(Sl_No,Leave_Code,Division_Code,Created_Date,Max_Continuous_Days,Max_Days_Per_Month,No_of_Min_Days,Holiday_Sunday_Inbetween,Start_On_Holiday,End_On_Holiday,Start_On_Sunday,End_On_Sunday,Leave_Code_Exclude,Leave_Taken_Before,Max_Days_Attachment,Leave_Exclude_Weekoff_Continuity,National_Holiday_Inbetween)" +
                                                           " VALUES('" + Sl_No + "','" + Leave_Code + "' ," +
                                                           " '" + div_code + "',getdate(),'" + MaxContdays + "','" + MaxdaysMonth + "','" + MinDays + "','" + HolidayInbetween + "'," +
                                                           " '" + StartHoliday + "','" + EndHoliday + "','" + StartSunday + "','" + EndSunday + "','" + LeaveExclude + "','" + LeaveTakenBefore + "','" + Attachment + "','" + LeaveExcludeHWContinuity + "','"+ NationalHolidayInbetween + "')";
                }
                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public DataSet getLeaveExclude_Dynamic(string sf_code, string Div_Code, string Leave_Code, DateTime leavedate)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsTP = null;
            string leave_date = leavedate.Month.ToString() + "-" + leavedate.Day + "-" + leavedate.Year;
            strQry = "select Leave_id,Leave_SName,Leave_Active_Flag from mas_Leave_Form f " +
                     "inner join mas_Leave_Type on Leave_Type=Leave_code where sf_code = '" + sf_code + "' and " +
                     "Leave_Type='" + Leave_Code + "' and f.Division_Code='" + Div_Code + "' and " +
                     "'" + leave_date + "' between From_Date and To_Date and Leave_Active_Flag != 1";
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

        public int Insert_Leave_Mgr_New(string Leave_Type, DateTime From_Date, DateTime To_Date, string Reason, string Address, string No_of_Days, string Inform_by, string Valid_Reason, string sf_code, string Division_Code, string Informed_Ho, string Leave_Type_text, string sf_emp_id, string mgr_code, string mgr_emp_id, string Entry_Mode, string Sf_Name)
        {
            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT isnull(max(Leave_Id)+1,'1') Leave_Id from mas_Leave_Form ";
                int Leave_Id = db.Exec_Scalar(strQry);

                string leave_From_Date = From_Date.Month.ToString() + "-" + From_Date.Day + "-" + From_Date.Year;
                string leave_To_Date = To_Date.Month.ToString() + "-" + To_Date.Day + "-" + To_Date.Year;

                strQry = " INSERT INTO mas_Leave_Form(Leave_Id,Leave_Type, From_Date,To_Date,Reason,Address,No_of_Days,Inform_by,Valid_Reason,Leave_Active_Flag,Created_Date,sf_code,Division_Code,Informed_Ho,Sf_Emp_Id,Mgr_Code,Mgr_Emp_Id,Entry_Mode,Sf_Name) " +
                         " VALUES ('" + Leave_Id + "', '" + Leave_Type + "' , '" + leave_From_Date + "' , '" + leave_To_Date + "', '" + Reason + "' , '" + Address + "', " +
                         " '" + No_of_Days + "','" + Inform_by + "','" + Valid_Reason + "',2, getdate(),'" + sf_code + "','" + Division_Code + "','" + Informed_Ho + "','" + sf_emp_id + "','" + mgr_code + "','" + mgr_emp_id + "','" + Entry_Mode + "','" + Sf_Name + "' ) ";

                iReturn = db.ExecQry(strQry);

                if (iReturn > 0)
                {
                    strQry = "SELECT MAX(Leave_Id) FROM mas_Leave_Form";
                    iReturn = db.Exec_Scalar(strQry);
                }

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }

        public int Leave_SerialNo_Generate(string div_code, string Serial_No, string Leave_Code)
        {
            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();


                strQry = "insert into Mas_Leave_Type_SerialNo(Leave_Code,Leave_Sl_No,Division_Code,Created_Date)" +
                                                           " VALUES('" + Leave_Code + "','" + Serial_No + "' ," +
                                                           " '" + div_code + "',getdate())";


                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }

        public DataSet Get_Leave_Status(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsProCat = null;



            strQry = " select LE_MR, LE_MGR, Leave_entitlement_need from Setup_Others a inner join " +
                      " access_master b on a.division_code = b.division_code " +
                     " where LE_MR='Y' and LE_MGR='Y' and Leave_entitlement_need = 0 and a.Division_Code='" + div_code + "' ";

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

        public int Delete_Record(string div_code)
        {
            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "delete from Mas_Leave_Type_SerialNo where Division_Code='" + div_code + "'";
                iReturn = db.Exec_Scalar(strQry);

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }


        public DataSet FillLeave_WithSerialNo(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsAdmin = null;
            strQry = " SELECT a.Leave_code,Leave_SName,Leave_Name ,Leave_Sl_No FROM mas_Leave_Type a " +
                     " left join Mas_Leave_Type_SerialNo b on a.Leave_code = b.Leave_Code and a.Division_Code = b.Division_Code " +
                     " where Active_Flag = 0 and a.Division_Code = '" + div_code + "'";

            try
            {
                dsAdmin = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsAdmin;
        }

        public int Leave_Dynamic_Entry_For_Common(string div_code, string Leave_Code, string Leave_Deduction, string Calender_Year)
        {
            int iReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "SELECT ISNULL(MAX(Sl_No),0)+1 FROM Mas_Leave_Policy_Dynamic";
                Sl_No = db.Exec_Scalar(strQry);

                strQry = "SELECT count(*) FROM Mas_Leave_Policy_Dynamic where Division_Code='" + div_code + "' and Leave_Code='" + Leave_Code + "'";
                int cnt = db.Exec_Scalar(strQry);
                if (cnt > 0)
                {
                    strQry = " UPDATE Mas_Leave_Policy_Dynamic  SET  Leave_Sequencial_Deduction = '" + Leave_Deduction + "' , " +
                                  " Calender_Year = '" + Calender_Year + "' " +
                                  " WHERE Division_Code = '" + div_code + "' and Leave_Code='" + Leave_Code + "' ";
                }
                else
                {

                    strQry = "insert into Mas_Leave_Policy_Dynamic(Sl_No,Leave_Code,Division_Code,Created_Date,Leave_Sequencial_Deduction,Calender_Year)" +
                                                           " VALUES('" + Sl_No + "','" + Leave_Code + "' ," +
                                                           " '" + div_code + "',getdate(),'" + Leave_Deduction + "','" + Calender_Year + "')";

                }
                iReturn = db.ExecQry(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return iReturn;
        }
        public int Leave_HalfMonthProcess(string div_code, string FromMonth, string ToMonth)
        {
            int iReturn = -1;
            int jReturn = -1;

            try
            {
                DB_EReporting db = new DB_EReporting();

                strQry = "update Mas_Leave_Policy_Dynamic set From_HalfMonth = '" + FromMonth + "',To_HalfMonth = '" + ToMonth + "', " +
                    "Process_Year = Year(GETDATE()),Process_Date=GETDATE() where Division_Code = '" + div_code + "' and Leave_Code=0 ";

                iReturn = db.ExecQry(strQry);

                if (iReturn > 0)
                {
                    strQry = "update Trans_Leave_Entitle_Head set active_flag = 1 where Division_Code ='" + div_code + "' ";
                    jReturn = db.ExecQry(strQry);
                }

            }
            catch (Exception ex)
            {
                throw ex;
            }

            return jReturn;
        }
        public DataSet FillHMProcess(string div_code)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsAdmin = null;
            strQry = "select Process_Year from Mas_Leave_Policy_Dynamic where Division_Code='" + div_code + "' and Leave_Code=0";

            try
            {
                dsAdmin = db_ER.Exec_DataSet(strQry);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return dsAdmin;
        }



        public DataSet get_Leave_Info(string sf_code, string Div_Code, DateTime leavedate)
        {
            DB_EReporting db_ER = new DB_EReporting();

            DataSet dsTP = null;
            string leave_date = leavedate.Month.ToString() + "-" + leavedate.Day + "-" + leavedate.Year;
            strQry = "select Leave_id,Leave_Active_Flag from mas_Leave_Form f " +
                     " where sf_code = '" + sf_code + "' and " +
                     " f.Division_Code='" + Div_Code + "' and " +
                     "'" + leave_date + "' between From_Date and To_Date and Leave_Active_Flag != 1";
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
    }
}
