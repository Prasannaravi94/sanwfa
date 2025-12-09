using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Text;
using System.Globalization;

public partial class MasterFiles_MGR_Leave_Form_Mgr : System.Web.UI.Page
{
    DataSet dsListedDR = null;
    DataSet dsTerritory = null;
    DataSet dsAdminSetup = null;
    DataSet dsPolicy = new DataSet();
    DataSet dsHoliday = new DataSet();
    DataSet dsLev = new DataSet();
    string sf_code = string.Empty;
    string sfcode = string.Empty;
    string div_code = string.Empty;
    int request_type = -1;
    string Leave_code = string.Empty;
    string Leave_Id = string.Empty;
    DataSet dsLeave = new DataSet();
    string Reporting_to = string.Empty;
    DataSet dsSal = new DataSet();
    string sf_emp_id = string.Empty;
    string mgr_code = string.Empty;
    string mgr_emp_id = string.Empty;
    string state_code = string.Empty;
    string EntryMode = string.Empty;
    DataSet dsMaxCl = new DataSet();
    DataSet dsMaxCl2 = new DataSet();
    DataSet dsMaxCl3 = new DataSet();
    string mx_date = string.Empty;
    string mx_date2 = string.Empty;
    string mx_date3 = string.Empty;

    StringBuilder sb = new StringBuilder();
    StringBuilder sb1 = new StringBuilder();
    StringBuilder sb2 = new StringBuilder();
    DataSet dsLeaveDynamic = new DataSet();
    DataSet dsLeavebefore = new DataSet();
    DataSet dsLeaveafter = new DataSet();
    //DataSet dsHoliday = new DataSet();
    DataSet dsState = new DataSet();
    string Weekoff_Mode = string.Empty;
    int count = 0;
    int maxcont = 0;
    int mincount = 0;
    int HS_Inbetween = 0;
    int StartHoliday = 0;
    int EndHoliday = 0;
    int StartSunday = 0;
    int EndSunday = 0;
    int LeaveBefore = 0;
    int MaxDaysPerMonth = 0;
    int FileAttach = 0;
    string LeaveExclude = string.Empty;
    int LeaveExcludeContinuity = 0;
    string NationalHoli_Inbetween = string.Empty;
    DataSet dsHolidayNew = null;
    DataSet dsNationalHoliNew = null;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sfcode = Session["sf_code"].ToString();
        if (!Page.IsPostBack)
        {
            menu1.Visible = true;
            menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;
            FillLeaveType();
            GetHQ();
            //AdminSetup adm = new AdminSetup();
            //dsAdminSetup = adm.FillLeave_Type(div_code);
            //ddltype.DataTextField = "Leave_SName";
            //ddltype.DataValueField = "Leave_code";
            //ddltype.DataSource = dsAdminSetup;
            //ddltype.DataBind();
            LeaveBalance_Det();

            int CurrentYear = Convert.ToInt32(DateTime.Now.Year.ToString());
            int CurrentMonth = Convert.ToInt32(DateTime.Now.Month.ToString());
            if (CurrentMonth < 4)
            {
                CalendarExtender1.StartDate = new DateTime(CurrentYear, 1, 1);
                CalendarExtender2.StartDate = new DateTime(CurrentYear, 1, 1);
                CalendarExtender1.EndDate = new DateTime(CurrentYear, 3, 31);
                CalendarExtender2.EndDate = new DateTime(CurrentYear, 3, 31);
            }
            else
            {
                CalendarExtender1.StartDate = new DateTime(CurrentYear, 4, 1);
                CalendarExtender2.StartDate = new DateTime(CurrentYear, 4, 1);
                CalendarExtender1.EndDate = new DateTime((CurrentYear + 1), 3, 31);
                CalendarExtender2.EndDate = new DateTime((CurrentYear + 1), 3, 31);
            }
        }
        if (Request.QueryString["LeaveFrom"] != null)
        {
            // menu1.Visible = false;
            //  pnlleaveback.Visible = true;
            //  pnltit.Visible = true;
            string Leavedate = Request.QueryString["LeaveFrom"];
            txtLeave.Text = Leavedate.Substring(3, 2) + "/" + Leavedate.Substring(0, 2) + "/" + Leavedate.Substring(6, 4);
            Leavedate = "";
            txtLeave.Enabled = false;
            imgPopup.Enabled = false;
        }

    }
    private void FillLeaveType()
    {
        AdminSetup adm = new AdminSetup();
        DataSet dsstup = new DataSet();
        dsstup = adm.Leave_type_Setup(div_code);
        if (dsstup.Tables[0].Rows.Count > 0)
        {
            if (dsstup.Tables[0].Rows[0]["Leave_Type_Reg"].ToString() == "D")
            {
                Filltype();
            }
            else
            {
                sfcode = Session["sf_code"].ToString();
                DataSet dstype = new DataSet();
                dstype = adm.get_Mr_type(div_code, sfcode);
                if ((dstype.Tables[0].Rows[0]["Fieldforce_Type"].ToString() != "") && (dstype.Tables[0].Rows[0]["Fieldforce_Type"].ToString() != "0") && (dstype.Tables[0].Rows[0]["Fieldforce_Type"].ToString() != "NULL"))
                {
                    dsAdminSetup = adm.FillLeave_Type_stup(div_code, dstype.Tables[0].Rows[0]["Fieldforce_Type"].ToString());
                    if (dsAdminSetup.Tables[0].Rows.Count > 0)
                    {
                        ddltype.DataTextField = "Leave_SName";
                        ddltype.DataValueField = "Leave_code";
                        ddltype.DataSource = dsAdminSetup;
                        ddltype.DataBind();
                    }
                }
                else
                {
                    Filltype();
                }

            }
        }
        else
        {
            Filltype();
        }
    }

    private void Filltype()
    {
        AdminSetup adm = new AdminSetup();
        dsAdminSetup = adm.FillLeave_Type(div_code);
        if (dsAdminSetup.Tables[0].Rows.Count > 0)
        {
            ddltype.DataTextField = "Leave_SName";
            ddltype.DataValueField = "Leave_code";
            ddltype.DataSource = dsAdminSetup;
            ddltype.DataBind();
        }
    }
    //private void LeaveBalance_Det()
    //{
    //    int c_cnt = 0;
    //    int p_cnt = 0;
    //    int s_cnt = 0;
    //    int lo_cnt = 0;
    //    int t_cnt = 0;
    //    AdminSetup adm = new AdminSetup();
    //    dsAdminSetup = adm.Get_Leave_Bal(div_code, sfcode);
    //    if (dsAdminSetup.Tables[0].Rows.Count > 0)
    //    {
    //        for (int i = 0; i < dsAdminSetup.Tables[0].Rows.Count; i++)
    //        {
    //            if (dsAdminSetup.Tables[0].Rows[i]["Leave_Type_Code"].ToString() == "CL")
    //            {
    //                lblCLL.Text = dsAdminSetup.Tables[0].Rows[i]["No_Of_Days"].ToString();
    //                lblBCL.Text = dsAdminSetup.Tables[0].Rows[i]["Leave_Balance_Days"].ToString();
    //            }
    //            if (dsAdminSetup.Tables[0].Rows[i]["Leave_Type_Code"].ToString() == "PL")
    //            {
    //                lblPLL.Text = dsAdminSetup.Tables[0].Rows[i]["No_Of_Days"].ToString();
    //                lblBPL.Text = dsAdminSetup.Tables[0].Rows[i]["Leave_Balance_Days"].ToString();
    //            }
    //            if (dsAdminSetup.Tables[0].Rows[i]["Leave_Type_Code"].ToString() == "SL")
    //            {
    //                lblSLL.Text = dsAdminSetup.Tables[0].Rows[i]["No_Of_Days"].ToString();
    //                lblBSL.Text = dsAdminSetup.Tables[0].Rows[i]["Leave_Balance_Days"].ToString();
    //            }

    //            if (dsAdminSetup.Tables[0].Rows[i]["Leave_Type_Code"].ToString() == "LOP")
    //            {
    //                lblLLL.Text = dsAdminSetup.Tables[0].Rows[i]["No_Of_Days"].ToString();
    //                lblBLL.Text = dsAdminSetup.Tables[0].Rows[i]["Leave_Balance_Days"].ToString();
    //            }
    //            if (dsAdminSetup.Tables[0].Rows[i]["Leave_Type_Code"].ToString() == "TL")
    //            {
    //                lblTLL.Text = dsAdminSetup.Tables[0].Rows[i]["No_Of_Days"].ToString();
    //                lblBTL.Text = dsAdminSetup.Tables[0].Rows[i]["Leave_Balance_Days"].ToString();
    //            }
    //        }

    //    }
    //    if (lblBCL.Text == "" || lblBCL.Text == "NULL")
    //    {
    //        lblBCL.Text = "0";
    //    }
    //    if (lblBPL.Text == "" || lblBPL.Text == "NULL")
    //    {
    //        lblBPL.Text = "0";
    //    }
    //    if (lblBSL.Text == "" || lblBSL.Text == "NULL")
    //    {
    //        lblBSL.Text = "0";
    //    }
    //    if (lblBLL.Text == "" || lblBLL.Text == "NULL")
    //    {
    //        lblBLL.Text = "0";
    //    }
    //    if (lblBTL.Text == "" || lblBTL.Text == "NULL")
    //    {
    //        lblBTL.Text = "0";
    //    }
    //    AdminSetup ad = new AdminSetup();
    //    dsLeave = ad.Leave_App_Pending_Days(div_code, sfcode);
    //    if (dsLeave.Tables[0].Rows.Count > 0)
    //    {
    //        for (int i = 0; i < dsLeave.Tables[0].Rows.Count; i++)
    //        {
    //            if (dsLeave.Tables[0].Rows[i]["Leave_SName"].ToString() == "CL")
    //            {
    //              //  lblACL.Text = dsLeave.Tables[0].Rows[i]["No_Of_Days"].ToString();
    //                c_cnt += Convert.ToInt32(dsLeave.Tables[0].Rows[i]["No_Of_Days"].ToString());

    //                lblACL.Text = Convert.ToString(c_cnt);
    //            }
    //            if (dsLeave.Tables[0].Rows[i]["Leave_SName"].ToString() == "PL")
    //            {
    //               // lblAPL.Text = dsLeave.Tables[0].Rows[i]["No_Of_Days"].ToString();
    //                p_cnt += Convert.ToInt32(dsLeave.Tables[0].Rows[i]["No_Of_Days"].ToString());

    //                lblAPL.Text = Convert.ToString(p_cnt);
    //            }
    //            if (dsLeave.Tables[0].Rows[i]["Leave_SName"].ToString() == "SL")
    //            {
    //                //lblASL.Text = dsLeave.Tables[0].Rows[i]["No_Of_Days"].ToString();
    //                s_cnt += Convert.ToInt32(dsLeave.Tables[0].Rows[i]["No_Of_Days"].ToString());

    //                lblASL.Text = Convert.ToString(s_cnt);
    //            }
    //            if (dsLeave.Tables[0].Rows[i]["Leave_SName"].ToString() == "LOP")
    //            {
    //               // lblALL.Text = dsLeave.Tables[0].Rows[i]["No_Of_Days"].ToString();
    //                lo_cnt += Convert.ToInt32(dsLeave.Tables[0].Rows[i]["No_Of_Days"].ToString());

    //                lblALL.Text = Convert.ToString(lo_cnt);
    //            }
    //            if (dsLeave.Tables[0].Rows[i]["Leave_SName"].ToString() == "TL")
    //            {
    //                t_cnt += Convert.ToInt32(dsLeave.Tables[0].Rows[i]["No_Of_Days"].ToString());
    //                // lblALL.Text = dsLeave.Tables[0].Rows[i]["No_Of_Days"].ToString();
    //                lblATL.Text = Convert.ToString(t_cnt);
    //            }
    //        }


    //    }
    //    if (lblACL.Text == "" || lblACL.Text == "NULL")
    //    {
    //        lblACL.Text = "0";
    //    }
    //    if (lblAPL.Text == "" || lblAPL.Text == "NULL")
    //    {
    //        lblAPL.Text = "0";
    //    }
    //    if (lblASL.Text == "" || lblASL.Text == "NULL")
    //    {
    //        lblASL.Text = "0";
    //    }
    //    if (lblALL.Text == "" || lblALL.Text == "NULL")
    //    {
    //        lblALL.Text = "0";
    //    }
    //    if (lblATL.Text == "" || lblATL.Text == "NULL")
    //    {
    //        lblATL.Text = "0";
    //    }

    //}

    private void LeaveBalance_Det()
    {

        AdminSetup adm = new AdminSetup();
        dsAdminSetup = adm.Get_Leave_Bal(div_code, sfcode);
        if (dsAdminSetup.Tables[0].Rows.Count > 0)
        {
            for (int i = 0; i < dsAdminSetup.Tables[0].Rows.Count; i++)
            {
                string Leave_Type = dsAdminSetup.Tables[0].Rows[i]["Leave_Type_Code"].ToString();
                string days = dsAdminSetup.Tables[0].Rows[i]["No_Of_Days"].ToString();
                string Bal_Days = dsAdminSetup.Tables[0].Rows[i]["Leave_Balance_Days"].ToString();
                if (Bal_Days == "" || Bal_Days == "NULL")
                {
                    Bal_Days = "0";
                }
                sb.Append(" " + Leave_Type + ":" + days + " ");
                sb1.Append(" " + Leave_Type + ":" + Bal_Days + " ");



            }
            lblCL.Text = sb.ToString();
            Label12.Text = sb1.ToString();

        }


        AdminSetup ad = new AdminSetup();
        // dsLeave = ad.Leave_App_Pending_Days(div_code, sfcode);
        dsLeave = ad.Leave_App_Pending_Days_New(div_code, sfcode);



        for (int i = 0; i < dsAdminSetup.Tables[0].Rows.Count; i++)
        {
            string Leave_Sname = dsAdminSetup.Tables[0].Rows[i]["Leave_Type_Code"].ToString();
            int cnt = 0;
            for (int j = 0; j < dsLeave.Tables[0].Rows.Count; j++)
            {

                string Leave_Pname = dsLeave.Tables[0].Rows[j]["Leave_SName"].ToString();
                string days = dsLeave.Tables[0].Rows[j]["No_Of_Days"].ToString();
                if (Leave_Sname == Leave_Pname)
                {
                    sb2.Append(" " + Leave_Sname + ":" + days + " ");

                }
                else
                {
                    cnt += 1;

                }
                if (cnt == dsLeave.Tables[0].Rows.Count)
                {
                    sb2.Append(" " + Leave_Sname + ":" + "0" + " ");
                }
            }
            if (dsLeave.Tables[0].Rows.Count == 0)
            {
                sb2.Append(" " + Leave_Sname + ":" + "0" + " ");
            }
        }


        lblACL.Text = sb2.ToString();

    }
    private void GetHQ()
    {

        Territory terr = new Territory();
        dsTerritory = terr.getSfname_Desig(sfcode, div_code);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            lblemp.Text =
                 "<span style='font-weight: bold;color:BlueViolet; font-size:12px;font-names:Calibri'>  " + dsTerritory.Tables[0].Rows[0]["Sf_Name"].ToString() + "</span>";
            //Session["Sf_Name"] = dsTerritory.Tables[0].Rows[0]["Sf_Name"].ToString();
            lbldesig.Text =
               "<span style='font-weight: bold;color:BlueViolet; font-size:12px; font-names:Calibri'>  " + dsTerritory.Tables[0].Rows[0]["Designation_Name"].ToString() + "</span>";
            lblSfhq.Text =
                "<span style='font-weight: bold;color:BlueViolet; font-size:12px; font-names:Calibri '>  " + dsTerritory.Tables[0].Rows[0]["Sf_HQ"].ToString() + "</span>";
            lblempcode.Text =
                   "<span style='font-weight: bold;color:BlueViolet; font-size:12px; font-names:Calibri'>  " + dsTerritory.Tables[0].Rows[0]["sf_emp_id"].ToString() + "</span>";

            lbldivi.Text =
                   "<span style='font-weight: bold;color:BlueViolet; font-size:12px; font-names:Calibri'>  " + dsTerritory.Tables[0].Rows[0]["Division_Name"].ToString() + "</span>";


        }
    }
    //protected void txtLeaveto_TextChanged(object sender, EventArgs e)
    //{
    //    if (txtLeave.Text != "" && txtLeaveto.Text != "")
    //    {

    //        DateTime dold = Convert.ToDateTime(txtLeave.Text);
    //        DateTime dnew = Convert.ToDateTime(txtLeaveto.Text);
    //        TimeSpan daydif = (dnew - dold);
    //        double dayd = (daydif.TotalDays) + 1;
    //        if (dold > dnew)
    //        {
    //            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('To Date must be greater than From date');</script>");
    //            txtLeaveto.Text = "";
    //            txtLeaveto.Focus();
    //            lblDaysCount.Text = "";
    //        }
    //        lblDaysCount.Text = dayd.ToString();
    //        lblDaysCount.Style.Add("color", "Red");
    //        lblDaysCount.Style.Add("Font-Size", "14px");
    //        DataTable lv = new DataTable();
    //        AdminSetup adm1 = new AdminSetup();
    //        //if (Session["sf_type"].ToString() == "1")
    //        //{
    //        //    sfcode = Session["sf_code"].ToString();
    //        //}
    //        //else
    //        //{
    //        //    sfcode = Request.QueryString["sfcode"];
    //        //}
    //        Territory terr = new Territory();
    //        dsTerritory = terr.getSfname_Desig(sfcode, div_code);
    //        if (dsTerritory.Tables[0].Rows.Count > 0)
    //        {
    //            state_code = dsTerritory.Tables[0].Rows[0]["state_code"].ToString();
    //        }

    //        double typecnt = 0;
    //        int maxcont = 0;
    //        int Holi = 0;
    //        AdminSetup adm = new AdminSetup();
    //        dsPolicy = adm.Leave_Policy_Setup(div_code, ddltype.SelectedItem.Text.Trim());
    //        if (dsPolicy.Tables[0].Rows.Count > 0)
    //        {
    //            if (ddltype.SelectedItem.Text.Trim() == "CL" && dsPolicy.Tables[0].Rows[0]["Type"].ToString() == "CL")
    //            {
    //                typecnt = Convert.ToInt32(lblBCL.Text) - Convert.ToInt32(lblACL.Text);
    //                if (dayd > typecnt && typecnt >= 0)
    //                {
    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Not Possible to take more than " + ddltype.SelectedItem.Text + " " + typecnt + " days');</script>");
    //                    txtLeaveto.Text = "";
    //                    txtLeaveto.Focus();
    //                    lblDaysCount.Text = "";
    //                }
    //                maxcont = Convert.ToInt32(dsPolicy.Tables[0].Rows[0]["Max_Continuation_Days"].ToString());
    //                Holi = Convert.ToInt32(dsPolicy.Tables[0].Rows[0]["Holi_Sun_As_Leave"].ToString());
    //                if (dayd > maxcont && maxcont >= 0)
    //                {
    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + maxcont + " days available for Continuation');</script>");
    //                    txtLeaveto.Text = "";
    //                    txtLeaveto.Focus();
    //                    lblDaysCount.Text = "";

    //                }
    //                int mincnt = 0;
    //                mincnt = Convert.ToInt32(dsPolicy.Tables[0].Rows[0]["No_Mini_Days"].ToString());
    //                if (mincnt > dayd)
    //                {
    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert(' " + ddltype.SelectedItem.Text + " Should be availed for minimum " + mincnt + " days');</script>");
    //                    txtLeaveto.Text = "";
    //                    txtLeaveto.Focus();
    //                    lblDaysCount.Text = "";

    //                }
    //                if (Holi == 0)
    //                {

    //                    List<DateTime> dates = GetDatesBetween(dold, dnew);
    //                    List<DateTime> dates_week = GetDatesBetween_Week(dold, dnew);


    //                    Holiday hol = new Holiday();

    //                    dsHoliday = hol.getHolidays_Mr_Leave(state_code, div_code, DateTime.Now.Year.ToString());
    //                    //if (dsHoliday.Tables[0].Rows.Count > 0)
    //                    //{
    //                        var results = from myRow in dsHoliday.Tables[0].AsEnumerable()

    //                                      select myRow.Field<DateTime>("Holiday_Date");

    //                        List<DateTime> selectedCollection = results.ToList();

    //                        var mergedItems = selectedCollection.Concat(dates_week);
    //                        List<DateTime> duplicates = dates.Intersect(mergedItems).ToList();
    //                        if (duplicates.Count > 0)
    //                        {
    //                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Between Days have Holiday & Sunday. Make it as two Leave Applications');</script>");
    //                            txtLeaveto.Text = "";
    //                            txtLeaveto.Focus();
    //                            lblDaysCount.Text = "";
    //                        }
    //                   // }
    //                }
    //            }
    //            else if (ddltype.SelectedItem.Text.Trim() == "PL" && dsPolicy.Tables[0].Rows[0]["Type"].ToString() == "PL")
    //            {
    //                int mincnt = 0;
    //                typecnt = Convert.ToInt32(lblBPL.Text) - Convert.ToInt32(lblAPL.Text);
    //                if (dayd > typecnt && typecnt >= 0)
    //                {
    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Not Possible to take more than " + ddltype.SelectedItem.Text + " " + typecnt + " days');</script>");
    //                    txtLeaveto.Text = "";
    //                    txtLeaveto.Focus();
    //                    lblDaysCount.Text = "";
    //                }
    //                mincnt = Convert.ToInt32(dsPolicy.Tables[0].Rows[0]["No_Mini_Days"].ToString());
    //                if (mincnt > dayd)
    //                {
    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert(' " + ddltype.SelectedItem.Text + " Should be availed for minimum " + mincnt + " days');</script>");
    //                    txtLeaveto.Text = "";
    //                    txtLeaveto.Focus();
    //                    lblDaysCount.Text = "";

    //                }
    //                Holiday holi = new Holiday();
    //                string FR_date2 = string.Empty;
    //                DataSet dsg = new DataSet();
    //                FR_date2 = dnew.Month + "-" + dnew.Day + "-" + dnew.Year;
    //                Territory terr2 = new Territory();
    //                dsTerritory = terr2.getSfname_Desig(sfcode, div_code);
    //                if (dsTerritory.Tables[0].Rows.Count > 0)
    //                {
    //                    state_code = dsTerritory.Tables[0].Rows[0]["state_code"].ToString();
    //                }
    //                dsg = holi.getHolidays_Mr_Leave_From(state_code, div_code, DateTime.Now.Year.ToString(), FR_date2);
    //                if (dsg.Tables[0].Rows.Count > 0)
    //                {
    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + ddltype.SelectedItem.Text + " Should not End on Holiday');</script>");
    //                    txtLeave.Text = "";
    //                    txtLeaveto.Text = "";
    //                    txtLeaveto.Focus();
    //                    lblDaysCount.Text = "";
    //                }
    //                if (dnew.DayOfWeek == DayOfWeek.Sunday)
    //                {
    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + ddltype.SelectedItem.Text + " Should not End on Sunday');</script>");
    //                    txtLeaveto.Text = "";
    //                    txtLeaveto.Focus();
    //                    lblDaysCount.Text = "";
    //                }
    //            }
    //            else if (ddltype.SelectedItem.Text.Trim() == "SL")
    //            {
    //                typecnt = Convert.ToInt32(lblBSL.Text) - Convert.ToInt32(lblASL.Text);
    //                if (dayd > typecnt && typecnt >= 0)
    //                {
    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Not Possible to take more than " + ddltype.SelectedItem.Text + " " + typecnt + " days');</script>");
    //                    txtLeaveto.Text = "";
    //                    txtLeaveto.Focus();
    //                    lblDaysCount.Text = "";
    //                }
    //                int Holicnt = 0;
    //                AdminSetup adm2 = new AdminSetup();
    //                dsPolicy = adm2.Leave_Policy_Setup(div_code, ddltype.SelectedItem.Text.Trim());
    //                if (dsPolicy.Tables[0].Rows.Count > 0)
    //                {
    //                    Holicnt = Convert.ToInt32(dsPolicy.Tables[0].Rows[0]["Holi_Sun_As_Leave"].ToString());
    //                }
    //                if (Holicnt == 0)
    //                {

    //                    List<DateTime> dates = GetDatesBetween(dold, dnew);
    //                    List<DateTime> dates_week = GetDatesBetween_Week(dold, dnew);


    //                    Holiday hol = new Holiday();

    //                    dsHoliday = hol.getHolidays_Mr_Leave(state_code, div_code, DateTime.Now.Year.ToString());
    //                    //if (dsHoliday.Tables[0].Rows.Count > 0)
    //                    //{
    //                        var results = from myRow in dsHoliday.Tables[0].AsEnumerable()

    //                                      select myRow.Field<DateTime>("Holiday_Date");

    //                        List<DateTime> selectedCollection = results.ToList();

    //                        var mergedItems = selectedCollection.Concat(dates_week);
    //                        List<DateTime> duplicates = dates.Intersect(mergedItems).ToList();
    //                        if (duplicates.Count > 0)
    //                        {
    //                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Between Days have Holiday & Sunday. Make it as two Leave Applications');</script>");
    //                            txtLeaveto.Text = "";
    //                            txtLeaveto.Focus();
    //                            lblDaysCount.Text = "";
    //                        }
    //                   // }
    //                }

    //            }
    //            else if (ddltype.SelectedItem.Text.Trim() == "LOP")
    //            {
    //                typecnt = Convert.ToInt32(lblBLL.Text) - Convert.ToInt32(lblALL.Text);
    //                if (dayd > typecnt && typecnt >= 0)
    //                {
    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Not Possible to take more than " + ddltype.SelectedItem.Text + " " + typecnt + " days');</script>");
    //                    txtLeaveto.Text = "";
    //                    txtLeaveto.Focus();
    //                    lblDaysCount.Text = "";
    //                }
    //            }
    //            else if (ddltype.SelectedItem.Text.Trim() == "TL" && dsPolicy.Tables[0].Rows[0]["Type"].ToString() == "TL")
    //            {
    //                typecnt = Convert.ToInt32(lblBTL.Text) - Convert.ToInt32(lblATL.Text);
    //                if (dayd > typecnt && typecnt >= 0)
    //                {
    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Not Possible to take more than " + ddltype.SelectedItem.Text + " " + typecnt + " days');</script>");
    //                    txtLeaveto.Text = "";
    //                    txtLeaveto.Focus();
    //                    lblDaysCount.Text = "";
    //                }
    //            }
    //        }
    //    }
    //    DCR dcr = new DCR();
    //    DataSet ds = new DataSet();
    //    if (txtLeaveto.Text != "")
    //    {
    //        ds = dcr.getLeave_Mr(sfcode, Convert.ToDateTime(txtLeaveto.Text));
    //        if (ds.Tables[0].Rows.Count > 0)
    //        {
    //            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Leave already applied for the selected Date');</script>");
    //            txtLeaveto.Text = "";
    //            txtLeaveto.Focus();
    //        }
    //    }
    //}




    protected void txtLeaveto_TextChanged(object sender, EventArgs e)
    {
        AdminSetup adm = new AdminSetup();
        if (ddltype.SelectedValue == "0")
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Select the Type of Leave');</script>");

            txtLeave.Text = "";
            txtLeaveto.Text = "";

        }
        if (txtLeave.Text == "")
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Select the From Date');</script>");
            txtLeaveto.Text = "";
        }
      
        //if (Session["sf_type"].ToString() == "1")
        //{
        //    sfcode = Session["sf_code"].ToString();
        //}
        //else
        //{
        //    sfcode = Request.QueryString["sfcode"];
        //}
        DCR dcr = new DCR();
        DataSet ds = new DataSet();
        if (txtLeaveto.Text != "")
        {
            ds = dcr.getLeave_Mr(sfcode, Convert.ToDateTime(txtLeaveto.Text));
            if (ds.Tables[0].Rows.Count > 0)
            {

                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Leave already applied for the selected Date');</script>");
                txtLeaveto.Text = "";
                txtLeaveto.Focus();
            }
        }

        if (txtLeave.Text != "" && txtLeaveto.Text != "")
        {
            DateTime dold = Convert.ToDateTime(txtLeave.Text);
            DateTime dnew = Convert.ToDateTime(txtLeaveto.Text);
            TimeSpan daydif = (dnew - dold);
            double dayd = (daydif.TotalDays) + 1;

            if (dold > dnew)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('To Date must be greater than From date');</script>");
                txtLeaveto.Text = "";
                txtLeaveto.Focus();
                lblDaysCount.Text = "";
            }
            lblDaysCount.Text = dayd.ToString();
            lblDaysCount.Style.Add("color", "Red");
            lblDaysCount.Style.Add("Font-Size", "16px");



            AdminSetup dv = new AdminSetup();
            dsLeaveDynamic = dv.getLeave_Dynamic(div_code, ddltype.SelectedItem.Value);

            dsPolicy = adm.getSetup_forTargetFix(div_code);

            if (dsPolicy.Tables[0].Rows.Count > 0)
            {
                if (dsLeaveDynamic.Tables[0].Rows.Count > 0 && dsPolicy.Tables[0].Rows[0]["Leave_Policy_Needed"].ToString() == "Y")
                {

                    maxcont = Convert.ToInt32(dsLeaveDynamic.Tables[0].Rows[0]["Max_Continuous_Days"].ToString());
                    mincount = Convert.ToInt32(dsLeaveDynamic.Tables[0].Rows[0]["No_of_Min_Days"].ToString());
                    HS_Inbetween = Convert.ToInt32(dsLeaveDynamic.Tables[0].Rows[0]["Holiday_Sunday_Inbetween"].ToString());
                    StartHoliday = Convert.ToInt32(dsLeaveDynamic.Tables[0].Rows[0]["Start_On_Holiday"].ToString());
                    EndHoliday = Convert.ToInt32(dsLeaveDynamic.Tables[0].Rows[0]["End_On_Holiday"].ToString());
                    StartSunday = Convert.ToInt32(dsLeaveDynamic.Tables[0].Rows[0]["Start_On_Sunday"].ToString());
                    EndSunday = Convert.ToInt32(dsLeaveDynamic.Tables[0].Rows[0]["End_On_Sunday"].ToString());
                    LeaveBefore = Convert.ToInt32(dsLeaveDynamic.Tables[0].Rows[0]["Leave_Taken_Before"].ToString());
                    MaxDaysPerMonth = Convert.ToInt32(dsLeaveDynamic.Tables[0].Rows[0]["Max_Days_Per_Month"].ToString());
                    LeaveExclude = dsLeaveDynamic.Tables[0].Rows[0]["Leave_Code_Exclude"].ToString();
                    FileAttach = Convert.ToInt32(dsLeaveDynamic.Tables[0].Rows[0]["Max_Days_Attachment"].ToString());
                    if (dsLeaveDynamic.Tables[0].Rows[0]["Leave_Exclude_Weekoff_Continuity"].ToString() != "")
                    {
                        LeaveExcludeContinuity = Convert.ToInt32(dsLeaveDynamic.Tables[0].Rows[0]["Leave_Exclude_Weekoff_Continuity"].ToString());
                    }

                    NationalHoli_Inbetween = dsLeaveDynamic.Tables[0].Rows[0]["National_Holiday_Inbetween"].ToString();


                    Territory terr2 = new Territory();
                    dsTerritory = terr2.getSfname_Desig(sfcode, div_code);
                    if (dsTerritory.Tables[0].Rows.Count > 0)
                    {
                        state_code = dsTerritory.Tables[0].Rows[0]["state_code"].ToString();
                    }
                    AdminSetup st = new AdminSetup();
                    dsState = st.getState_WeekOff_LeaveForm(state_code, div_code);
                    Holiday hol = new Holiday();
                    dsHoliday = hol.getHolidays_Mr_Leave(state_code, div_code, DateTime.Now.Year.ToString());

                    if (HS_Inbetween == 0)
                    {

                        dsHolidayNew = hol.getHolidays_Mr_Leave_New(state_code, div_code, DateTime.Now.Year.ToString());
                        if (dsState.Tables[0].Rows.Count > 0)
                        {
                            Weekoff_Mode = dsState.Tables[0].Rows[0]["Holiday_Mode"].ToString();
                        }
                        else
                        {
                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Weekoff not fixed');</script>");
                            txtLeaveto.Text = "";
                            txtLeaveto.Focus();
                            lblDaysCount.Text = "";
                        }
                        List<DateTime> dates = GetDatesBetween(dold, dnew);
                        List<DateTime> dates_week = GetDatesBetween_Week(dold, dnew, Weekoff_Mode);


                        var results = from myRow in dsHolidayNew.Tables[0].AsEnumerable()
                                      select myRow.Field<DateTime>("Holiday_Date");
                        List<DateTime> selectedCollection = results.ToList();

                        var mergedItems = selectedCollection.Concat(dates_week);
                        List<DateTime> duplicates = dates.Intersect(mergedItems).ToList();
                        if (duplicates.Count > 0)
                        {
                            dayd = Convert.ToDouble(dayd - duplicates.Count);
                            //ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Inbetween Holiday & Sunday Available." + dayd + " days Only Considerable');</script>");
                            lblDaysCount.Text = dayd.ToString();
                            //count = true;
                            count = 1;
                        }

                        //if (duplicates.Count > 0)
                        //{
                        //    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Between Days have Holiday & Sunday. Make it as two Leave Applications');</script>");
                        //    txtLeaveto.Text = "";
                        //    txtLeaveto.Focus();
                        //    lblDaysCount.Text = "";
                        //}

                    }
                    if (NationalHoli_Inbetween == "0")
                    {

                        dsNationalHoliNew = hol.getNationalHolidays_Mr_Leave_New(state_code, div_code, DateTime.Now.Year.ToString());

                        List<DateTime> dates = GetDatesBetween(dold, dnew);

                        var results = from myRow in dsNationalHoliNew.Tables[0].AsEnumerable()
                                      select myRow.Field<DateTime>("Holiday_Date");
                        List<DateTime> selectedCollection = results.ToList();

                        var mergedItems = selectedCollection;
                        List<DateTime> duplicates = dates.Intersect(mergedItems).ToList();
                        if (duplicates.Count > 0)
                        {
                            dayd = Convert.ToDouble(dayd - duplicates.Count);
                            lblDaysCount.Text = dayd.ToString();
                            //count = true;
                            count = 2;

                        }

                    }

                    if (LeaveExclude != "")
                    {
                        var tokens = LeaveExclude.Split(',');
                        for (int i = 0; i < tokens.Length - 1; i++)
                        {
                            DateTime PreviousDay = dold.AddDays(-1);
                            DateTime NextDay = dnew.AddDays(1);
                            if (LeaveExcludeContinuity == 1)
                            {
                                if (dsState.Tables[0].Rows.Count > 0)
                                {
                                    Weekoff_Mode = dsState.Tables[0].Rows[0]["Holiday_Mode"].ToString();
                                }
                                else
                                {
                                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Weekoff not fixed');</script>");
                                    txtLeaveto.Text = "";
                                    txtLeave.Text = "";
                                    txtLeave.Focus();
                                    lblDaysCount.Text = "";
                                }
                                PreviousDay = LeaveExclude_PreviousDay(PreviousDay);
                                NextDay = LeaveExclude_NextDay(NextDay);
                            }
                            AdminSetup le = new AdminSetup();
                            dsLeavebefore = le.getLeaveExclude_Dynamic(sfcode, div_code, tokens[i], PreviousDay);
                            dsLeaveafter = le.getLeaveExclude_Dynamic(sfcode, div_code, tokens[i], NextDay);
                            if (dsLeavebefore.Tables[0].Rows.Count > 0)
                            {
                                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Not Possible to take " + ddltype.SelectedItem.Text + " after " + dsLeavebefore.Tables[0].Rows[0]["Leave_SName"].ToString() + "');</script>");
                                txtLeaveto.Text = "";
                                txtLeave.Text = "";
                                txtLeaveto.Focus();
                                lblDaysCount.Text = "";
                                break;
                            }
                            else if (dsLeaveafter.Tables[0].Rows.Count > 0)
                            {
                                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Not Possible to take " + ddltype.SelectedItem.Text + " before " + dsLeaveafter.Tables[0].Rows[0]["Leave_SName"].ToString() + "');</script>");
                                txtLeaveto.Text = "";
                                txtLeave.Text = "";
                                txtLeave.Focus();
                                lblDaysCount.Text = "";
                                break;
                            }
                        }
                    }


                    if (MaxDaysPerMonth > 0)
                    {
                        AdminSetup adm1 = new AdminSetup();
                        DataSet dsLeavedays = new DataSet();
                        if (dold.Month == dnew.Month)
                        {

                            dsLeavedays = adm1.getLeaveAppliedDays(sfcode, div_code, dold.Month, dold.Year, Convert.ToInt32(ddltype.SelectedValue));
                            if (dsLeavedays.Tables[0].Rows.Count > 0 && Convert.ToInt32(dsLeavedays.Tables[0].Rows[0]["days"].ToString()) > 0)
                            {
                                MaxDaysPerMonth = MaxDaysPerMonth - Convert.ToInt32(dsLeavedays.Tables[0].Rows[0]["days"].ToString());
                            }
                            if (dayd > MaxDaysPerMonth)
                            {
                                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + MaxDaysPerMonth + " days available for " + getFullName(dold.Month) + " month ');</script>");
                                txtLeaveto.Text = "";
                                txtLeaveto.Focus();
                                lblDaysCount.Text = "";

                            }
                        }
                        else
                        {
                            int lastday = DateTime.DaysInMonth(dold.Year, dold.Month);
                            int fromday = dold.Day;
                            int daysfirstmonth = (lastday - fromday) + 1;

                            dsLeavedays = adm1.getLeaveAppliedDays(sfcode, div_code, dold.Month, dold.Year, Convert.ToInt32(ddltype.SelectedValue));
                            if (dsLeavedays.Tables[0].Rows.Count > 0 && Convert.ToInt32(dsLeavedays.Tables[0].Rows[0]["days"].ToString()) > 0)
                            {
                                MaxDaysPerMonth = MaxDaysPerMonth - Convert.ToInt32(dsLeavedays.Tables[0].Rows[0]["days"].ToString());

                            }

                            if (daysfirstmonth > MaxDaysPerMonth)
                            {
                                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + MaxDaysPerMonth + " days available for " + getFullName(dold.Month) + " month ');</script>");
                                txtLeave.Text = "";
                                txtLeave.Focus();
                                lblDaysCount.Text = "";
                            }

                            dsLeavedays = adm1.getLeaveAppliedDays(sfcode, div_code, dnew.Month, dnew.Year, Convert.ToInt32(ddltype.SelectedValue));
                            if (dsLeavedays.Tables[0].Rows.Count > 0 && Convert.ToInt32(dsLeavedays.Tables[0].Rows[0]["days"].ToString()) > 0)
                            {
                                MaxDaysPerMonth = MaxDaysPerMonth - Convert.ToInt32(dsLeavedays.Tables[0].Rows[0]["days"].ToString());

                            }

                            if (dnew.Day > MaxDaysPerMonth)
                            {
                                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + MaxDaysPerMonth + " days available for " + getFullName(dnew.Month) + " month ');</script>");
                                txtLeaveto.Text = "";
                                txtLeaveto.Focus();
                                lblDaysCount.Text = "";
                            }

                        }

                    }


                    if (dayd > maxcont && maxcont > 0)
                    {
                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + maxcont + " days available for " + ddltype.SelectedItem.Text + " Continuation');</script>");
                        txtLeaveto.Text = "";
                        txtLeaveto.Focus();
                        lblDaysCount.Text = "";

                    }
                    if (mincount > dayd)
                    {
                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert(' " + ddltype.SelectedItem.Text + " Should be availed for minimum " + mincount + " days');</script>");
                        txtLeaveto.Text = "";
                        txtLeaveto.Focus();
                        lblDaysCount.Text = "";

                    }


                    Holiday holi = new Holiday();
                    string FR_date = string.Empty;
                    FR_date = dnew.Month + "-" + dnew.Day + "-" + dnew.Year;
                    string TO_date = string.Empty;
                    TO_date = dold.Month + "-" + dold.Day + "-" + dold.Year;


                    DataSet FRHoli = new DataSet();
                    FRHoli = holi.getHolidays_Mr_Leave_From(state_code, div_code, DateTime.Now.Year.ToString(), FR_date);

                    DataSet TOHoli = new DataSet();
                    TOHoli = holi.getHolidays_Mr_Leave_From(state_code, div_code, DateTime.Now.Year.ToString(), TO_date);


                    if (EndHoliday == 0 && FRHoli.Tables[0].Rows.Count > 0)
                    {
                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + ddltype.SelectedItem.Text + " Should not End on Holiday');</script>");
                        txtLeave.Text = "";
                        txtLeaveto.Text = "";
                        txtLeaveto.Focus();
                        lblDaysCount.Text = "";
                    }
                    if (EndSunday == 0 && dnew.DayOfWeek == DayOfWeek.Sunday)
                    {
                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + ddltype.SelectedItem.Text + " Should not End on Sunday');</script>");
                        txtLeaveto.Text = "";
                        txtLeave.Text = "";
                        txtLeaveto.Focus();
                        lblDaysCount.Text = "";

                    }
                    if (StartHoliday == 0 && TOHoli.Tables[0].Rows.Count > 0)
                    {
                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + ddltype.SelectedItem.Text + " Should not Start on Holiday');</script>");
                        txtLeave.Text = "";
                        txtLeaveto.Text = "";
                        txtLeaveto.Focus();
                        lblDaysCount.Text = "";
                    }
                    if (StartSunday == 0 && dold.DayOfWeek == DayOfWeek.Sunday)
                    {
                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + ddltype.SelectedItem.Text + " Should not Start on Sunday');</script>");
                        txtLeaveto.Text = "";
                        txtLeave.Text = "";
                        txtLeaveto.Focus();
                        lblDaysCount.Text = "";

                    }


                    if (LeaveBefore > 0)
                    {
                        TimeSpan LTB_dateif = (dold - DateTime.Now.Date);
                        double LTB_date = (LTB_dateif.TotalDays) + 1;

                        if (LTB_date < LeaveBefore)
                        {
                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + ddltype.SelectedItem.Text + " Should take before " + LeaveBefore + " days');</script>");
                            txtLeaveto.Text = "";
                            txtLeave.Text = "";
                            txtLeave.Focus();
                            lblDaysCount.Text = "";

                        }
                    }


                    if (FileAttach > 0 && dayd >= FileAttach)
                    {
                        lblAttach.Visible = true;
                        FileUpload1.Visible = true;
                        Label22.Visible = true;
                    }
                    else
                    {
                        lblAttach.Visible = false;
                        FileUpload1.Visible = false;
                        Label22.Visible = false;
                    }
                }
            }
            double typecnt = 0;
            dsAdminSetup = adm.Get_Leave_Bal(div_code, sfcode);
            for (int i = 0, k = 1; i < dsAdminSetup.Tables[0].Rows.Count; i++, k++)
            {
                string Leave_Sname = dsAdminSetup.Tables[0].Rows[i]["Leave_Type_Code"].ToString();
                if (ddltype.SelectedItem.Text.Trim() == Leave_Sname)
                {
                    string Bal_str = Label12.Text;
                    string Pend_str = lblACL.Text;
                    char[] spearator = { ':', ' ' };
                    String[] Bal_Leave = Bal_str.Split(spearator,
                          StringSplitOptions.RemoveEmptyEntries);
                    String[] Pend_Leave = Pend_str.Split(spearator,
                        StringSplitOptions.RemoveEmptyEntries);

                    typecnt = Convert.ToDouble(Bal_Leave[i + k].ToString()) - Convert.ToDouble(Pend_Leave[i + k].ToString());
                    if (dayd > typecnt || typecnt <= 0)
                    {
                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Not Possible to take " + ddltype.SelectedItem.Text + " more than  " + typecnt + " days');</script>");
                        txtLeaveto.Text = "";
                        txtLeaveto.Focus();
                        lblDaysCount.Text = "";
                        break;
                    }
                }
            }
            if (count == 1)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Inbetween Holiday & Weekoff Available." + dayd + " days Only Considerable');</script>");
            }
            else if (count == 2)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Inbetween National Holiday Available." + dayd + " days Only Considerable');</script>");
            }
        }
    }
    protected void ddltype_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        if (Request.QueryString["LeaveFrom"] != null)
        {
            txtLeaveto.Text = "";
            lblDaysCount.Text = "";
        }
        else
        {
            txtLeave.Text = "";
            txtLeaveto.Text = "";
            lblDaysCount.Text = "";
        }

        bool valid = true;
        AdminSetup dv = new AdminSetup();
        DataSet dsLeaveDy = dv.getLeave_Dynamic(div_code, "0");
        if (dsLeaveDy.Tables[0].Rows.Count > 0)
        {
            if (dsLeaveDy.Tables[0].Rows[0]["Leave_Sequencial_Deduction"].ToString() == "Y")
            {
                DataSet dsLeaveSeq = dv.Get_Leave_Bal_With_Sequence(div_code, sfcode);
                if (dsLeaveSeq.Tables[0].Rows.Count > 0)
                {
                    for (int i = 0; i < dsLeaveSeq.Tables[0].Rows.Count; i++)
                    {
                        if (dsLeaveSeq.Tables[0].Rows[i]["Leave_code"].ToString() != ddltype.SelectedItem.Value)
                        {
                            if (dsLeaveSeq.Tables[0].Rows[i]["Leave_Balance_Days"].ToString() != "0")
                            {
                                valid = false;
                                ddltype.SelectedIndex = -1;
                                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Apply " + dsLeaveSeq.Tables[0].Rows[i]["Leave_Type_Code"].ToString() + "');</script>");
                            }
                        }
                        else if (dsLeaveSeq.Tables[0].Rows[i]["Leave_code"].ToString() == ddltype.SelectedItem.Value)
                        {
                            break;
                        }
                        else
                        {
                            break;
                        }
                        if (valid == false)
                        {
                            break;
                        }
                    }
                }
            }
        }
    }
    //protected void txtLeave_TextChanged(object sender, EventArgs e)
    //{
    //    txtLeaveto.Text = "";
    //    lblDaysCount.Text = "";
    //    if (txtLeave.Text != "" && txtLeaveto.Text != "")
    //    {
    //        DateTime dold = Convert.ToDateTime(txtLeave.Text);
    //        DateTime dnew = Convert.ToDateTime(txtLeaveto.Text);
    //        TimeSpan daydif = (dnew - dold);
    //        double dayd = (daydif.TotalDays) + 1;
    //        if (dold > dnew)
    //        {
    //            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('To Date must be greater than From date');</script>");
    //            txtLeaveto.Text = "";
    //            txtLeaveto.Focus();
    //            lblDaysCount.Text = "";
    //        }
    //        lblDaysCount.Text = dayd.ToString();
    //        lblDaysCount.Style.Add("color", "Red");
    //        lblDaysCount.Style.Add("Font-Size", "14px");


    //    }
    //    //if (Session["sf_type"].ToString() == "1")
    //    //{
    //    //    sfcode = Session["sf_code"].ToString();
    //    //}
    //    //else
    //    //{
    //    //    sfcode = Request.QueryString["sfcode"];
    //    //}
    //    DCR dcr = new DCR();
    //    DataSet ds = new DataSet();
    //    if (txtLeave.Text != "")
    //    {
    //        ds = dcr.getLeave_Mr(sfcode, Convert.ToDateTime(txtLeave.Text));
    //        if (ds.Tables[0].Rows.Count > 0)
    //        {
    //            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Leave already applied for the selected Date');</script>");
    //            txtLeave.Text = "";
    //            txtLeave.Focus();
    //        }
    //    }
    //    AdminSetup adm = new AdminSetup();
    //    dsPolicy = adm.Leave_Policy_Setup(div_code, ddltype.SelectedItem.Text.Trim());
    //    int leave_before;
    //    int com_allow;
    //    int PL_com_allow;
    //    string type = string.Empty;
    //    string lt_date = string.Empty;
    //    if (dsPolicy.Tables[0].Rows.Count > 0)
    //    {
    //        if (ddltype.SelectedItem.Text.Trim() == "PL" && dsPolicy.Tables[0].Rows[0]["Type"].ToString() == "PL")
    //        {
    //            if (txtLeave.Text != "")
    //            {
    //                DateTime Fromdate = Convert.ToDateTime(txtLeave.Text);
    //                DateTime Curdate = DateTime.Today;
    //                TimeSpan daydif_dt = (Fromdate - Curdate);
    //                double day_Dif = (daydif_dt.TotalDays) + 1;
    //                leave_before = Convert.ToInt32(dsPolicy.Tables[0].Rows[0]["Leave_take_before"].ToString());
    //                com_allow = Convert.ToInt32(dsPolicy.Tables[0].Rows[0]["Combination_Allow_CL"].ToString());
    //                //if (leave_before > day_Dif)
    //                //{
    //                //    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert(' " + ddltype.SelectedItem.Text + " Should be applied before " + leave_before + " days in advance.');</script>");
    //                //    txtLeave.Text = "";

    //                //    ddltype.SelectedValue = "0";
    //                //    ddltype.Focus();
    //                //    lblDaysCount.Text = "";
    //                //}
    //                if (com_allow == 0)
    //                {
    //                    type = "CL";
    //                    DateTime LastDate = Fromdate.AddDays(-1);
    //                    lt_date = LastDate.Month + "-" + LastDate.Day + "-" + LastDate.Year;
    //                    AdminSetup admin = new AdminSetup();
    //                    dsLev = adm.getLast_date_Policy(sfcode, lt_date, type);
    //                    if (dsLev.Tables[0].Rows.Count > 0)
    //                    {
    //                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + ddltype.SelectedItem.Text + " Cannot Combine with CL');</script>");
    //                        txtLeave.Text = "";
    //                        ddltype.SelectedValue = "0";
    //                        ddltype.Focus();
    //                    }
    //                }
    //                Holiday holi = new Holiday();
    //                string FR_date = string.Empty;
    //                DataSet dsg = new DataSet();
    //                FR_date = Fromdate.Month + "-" + Fromdate.Day + "-" + Fromdate.Year;
    //                Territory terr = new Territory();
    //                dsTerritory = terr.getSfname_Desig(sfcode, div_code);
    //                if (dsTerritory.Tables[0].Rows.Count > 0)
    //                {
    //                    state_code = dsTerritory.Tables[0].Rows[0]["state_code"].ToString();
    //                }
    //                dsg = holi.getHolidays_Mr_Leave_From(state_code, div_code, DateTime.Now.Year.ToString(), FR_date);
    //                if (dsg.Tables[0].Rows.Count > 0)
    //                {
    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + ddltype.SelectedItem.Text + " Should not Start on Holiday');</script>");
    //                    txtLeave.Text = "";
    //                    ddltype.SelectedValue = "0";
    //                    ddltype.Focus();
    //                }
    //                if (Fromdate.DayOfWeek == DayOfWeek.Sunday)
    //                {
    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + ddltype.SelectedItem.Text + " Should not Start on Sunday');</script>");
    //                    txtLeave.Text = "";
    //                    ddltype.SelectedValue = "0";
    //                    ddltype.Focus();
    //                }
    //            }


    //        }
    //        else if (ddltype.SelectedItem.Text.Trim() == "CL" && dsPolicy.Tables[0].Rows[0]["Type"].ToString() == "CL")
    //        {

    //            if (txtLeave.Text != "")
    //            {
    //                DateTime Fromdate = Convert.ToDateTime(txtLeave.Text);
    //                 DateTime LastDate2 = Fromdate.AddDays(-1);
    //                mx_date = LastDate2.Month + "-" + LastDate2.Day + "-" + LastDate2.Year;
    //                AdminSetup admin = new AdminSetup();
    //                dsMaxCl = adm.getLast_date_Policy_New(sfcode, mx_date, ddltype.SelectedItem.Text.Trim());
    //                if (dsMaxCl.Tables[0].Rows.Count > 0)
    //                {
    //                    if (Convert.ToInt32(dsMaxCl.Tables[0].Rows[0]["No_of_days"]) >= 3)
    //                    {
    //                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Not Possible to take more than 3  " + ddltype.SelectedItem.Text + " in continuation');</script>");
    //                        //ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Not Possible to take more than " + ddltype.SelectedItem.Text + " days');</script>");
    //                        txtLeave.Text = "";
    //                    }
    //                    else
    //                    {
    //                        DateTime LastDate3 = Fromdate.AddDays(-2);
    //                        mx_date2 = LastDate3.Month + "-" + LastDate3.Day + "-" + LastDate3.Year;

    //                        dsMaxCl2 = adm.getLast_date_Policy_New(sfcode, mx_date2, ddltype.SelectedItem.Text.Trim());
    //                        if (dsMaxCl2.Tables[0].Rows.Count > 0)
    //                        {
    //                            if ((Convert.ToInt32(dsMaxCl.Tables[0].Rows[0]["No_of_days"]) + Convert.ToInt32(dsMaxCl2.Tables[0].Rows[0]["No_of_days"])) >= 3)
    //                            {
    //                                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Not Possible to take more than 3  " + ddltype.SelectedItem.Text + " in continuation');</script>");
    //                                txtLeave.Text = "";
    //                            }
    //                            else
    //                            {
    //                                DateTime LastDate4 = Fromdate.AddDays(-3);
    //                                mx_date3 = LastDate4.Month + "-" + LastDate4.Day + "-" + LastDate4.Year;

    //                                dsMaxCl3 = adm.getLast_date_Policy_New(sfcode, mx_date3, ddltype.SelectedItem.Text.Trim());
    //                                if (dsMaxCl3.Tables[0].Rows.Count > 0)
    //                                {
    //                                    if ((Convert.ToInt32(dsMaxCl.Tables[0].Rows[0]["No_of_days"]) + Convert.ToInt32(dsMaxCl2.Tables[0].Rows[0]["No_of_days"]) + Convert.ToInt32(dsMaxCl3.Tables[0].Rows[0]["No_of_days"])) >= 3)
    //                                    {
    //                                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Not Possible to take more than 3  " + ddltype.SelectedItem.Text + " in continuation');</script>");
    //                                        txtLeave.Text = "";
    //                                    }

    //                                }
    //                            }

    //                        }

    //                    }
    //                }
    //                PL_com_allow = Convert.ToInt32(dsPolicy.Tables[0].Rows[0]["Combination_Allow_PL"].ToString());
    //                if (PL_com_allow == 0)
    //                {
    //                    type = "PL";
    //                    DateTime LastDate = Fromdate.AddDays(-1);
    //                    lt_date = LastDate.Month + "-" + LastDate.Day + "-" + LastDate.Year;
    //                   // AdminSetup admin = new AdminSetup();
    //                    dsLev = adm.getLast_date_Policy(sfcode, lt_date, type);
    //                    if (dsLev.Tables[0].Rows.Count > 0)
    //                    {
    //                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + ddltype.SelectedItem.Text + " Cannot Combine with PL');</script>");
    //                        txtLeave.Text = "";
    //                        ddltype.SelectedValue = "0";
    //                        ddltype.Focus();
    //                    }
    //                }
    //            }
    //        }
    //    }
    //}



    protected void txtLeave_TextChanged(object sender, EventArgs e)
    {
        txtLeaveto.Text = "";
        lblDaysCount.Text = "";

        if (txtLeave.Text != "" && txtLeaveto.Text != "")
        {
            DateTime dold = Convert.ToDateTime(txtLeave.Text);
            DateTime dnew = Convert.ToDateTime(txtLeaveto.Text);
            TimeSpan daydif = (dnew - dold);
            double dayd = (daydif.TotalDays) + 1;
            if (dold > dnew)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('To Date must be greater than From date');</script>");
                txtLeaveto.Text = "";
                txtLeaveto.Focus();
                lblDaysCount.Text = "";
            }
            lblDaysCount.Text = dayd.ToString();
            lblDaysCount.Style.Add("color", "Red");
            lblDaysCount.Style.Add("Font-Size", "16px");

        }
        //if (Session["sf_type"].ToString() == "1")
        //{
        //    sfcode = Session["sf_code"].ToString();
        //}
        //else
        //{
        //    sfcode = Request.QueryString["sfcode"];
        //}
        DCR dcr = new DCR();
        DataSet ds = new DataSet();
        ds = dcr.getLeave_Mr(sfcode, Convert.ToDateTime(txtLeave.Text));
        if (ds.Tables[0].Rows.Count > 0)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Leave already applied for the selected Date');</script>");
            txtLeave.Text = "";
            txtLeave.Focus();
        }
        if (txtLeaveto.Text != "")
        {
            DateTime dold = Convert.ToDateTime(txtLeave.Text);
            DateTime dnew = Convert.ToDateTime(txtLeaveto.Text);
            TimeSpan daydif = (dnew - dold);
            double dayd = (daydif.TotalDays) + 1;
            double typecnt = 0;
            AdminSetup adm = new AdminSetup();
            dsAdminSetup = adm.Get_Leave_Bal(div_code, sfcode);
            for (int i = 0, k = 1; i < dsAdminSetup.Tables[0].Rows.Count; i++, k++)
            {
                string Leave_Sname = dsAdminSetup.Tables[0].Rows[i]["Leave_Type_Code"].ToString();
                if (ddltype.SelectedItem.Text.Trim() == Leave_Sname)
                {
                    string Bal_str = Label12.Text;
                    string Pend_str = lblACL.Text;
                    char[] spearator = { ':', ' ' };
                    String[] Bal_Leave = Bal_str.Split(spearator,
                          StringSplitOptions.RemoveEmptyEntries);
                    String[] Pend_Leave = Pend_str.Split(spearator,
                        StringSplitOptions.RemoveEmptyEntries);

                    typecnt = Convert.ToDouble(Bal_Leave[i + k].ToString()) - Convert.ToDouble(Pend_Leave[i + k].ToString());
                    if (dayd > typecnt || typecnt <= 0)
                    {
                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Not Possible to take more than " + ddltype.SelectedItem.Text + " " + typecnt + " days');</script>");
                        txtLeaveto.Text = "";
                        txtLeaveto.Focus();
                        lblDaysCount.Text = "";
                    }
                }
            }
            txtLeaveto.Text = "";
            lblDaysCount.Text = "";
        }
        if (ddltype.SelectedValue == "0")
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Select the Type of Leave');</script>");

            txtLeave.Text = "";
            txtLeaveto.Text = "";

        }
    }
    public List<DateTime> GetDatesBetween(DateTime startDate, DateTime endDate)
    {
        List<DateTime> allDates = new List<DateTime>();
        for (DateTime date = startDate; date <= endDate; date = date.AddDays(1))
            allDates.Add(date);
        return allDates;

    }

    //public List<DateTime> GetDatesBetween_Week(DateTime startDate, DateTime endDate)
    //{
    //    List<DateTime> allDates_wo = new List<DateTime>();
    //    for (DateTime date = startDate; date <= endDate; date = date.AddDays(1))
    //        if (date.DayOfWeek == DayOfWeek.Sunday)
    //        {
    //            allDates_wo.Add(date);
    //        }

    //    return allDates_wo;

    //}

    public List<DateTime> GetDatesBetween_Week(DateTime startDate, DateTime endDate, string Weekoff_Mode)
    {
        string[] Weekoff = Weekoff_Mode.ToString().Split(',');
        List<DateTime> allDates_wo = new List<DateTime>();
        for (DateTime date = startDate; date <= endDate; date = date.AddDays(1))
        //if (date.DayOfWeek == DayOfWeek.Saturday)

        {
            for (int k = 0; k < Weekoff.Length; k++)
            {
                if (Weekoff[k] != null && Weekoff[k] != "")
                {
                    if (Weekoff[k] == "0")
                    {
                        Weekoff_Mode = "Sunday";
                    }
                    else if (Weekoff[k] == "1")
                    {
                        Weekoff_Mode = "Monday";
                    }
                    else if (Weekoff[k] == "2")
                    {
                        Weekoff_Mode = "Tuesday";
                    }
                    else if (Weekoff[k] == "3")
                    {
                        Weekoff_Mode = "Wednesday";
                    }
                    else if (Weekoff[k] == "4")
                    {
                        Weekoff_Mode = "Thursday";
                    }
                    else if (Weekoff[k] == "5")
                    {
                        Weekoff_Mode = "Friday";
                    }
                    else
                    {
                        Weekoff_Mode = "Saturday";
                    }
                    if (date.DayOfWeek.ToString() == Weekoff_Mode)
                    {
                        allDates_wo.Add(date);
                    }
                }
            }
        }

        return allDates_wo;

    }
    static string getFullName(int month)
    {
        return CultureInfo.CurrentCulture.
            DateTimeFormat.GetMonthName
            (month);
    }

    private DateTime LeaveExclude_PreviousDay(DateTime PreviousDay)
    {
        for (int a = 0, b = 1; a < b; a++, b++)
        {
            int Weekoffcount = 0;
            string Weekoff_Mode1 = string.Empty;
            string[] Weekoff = Weekoff_Mode.ToString().Split(',');

            for (int k = 0; k < Weekoff.Length; k++)
            {
                if (Weekoff[k] != null && Weekoff[k] != "")
                {
                    if (Weekoff[k] == "0")
                    {
                        Weekoff_Mode1 = "Sunday";
                    }
                    else if (Weekoff[k] == "1")
                    {
                        Weekoff_Mode1 = "Monday";
                    }
                    else if (Weekoff[k] == "2")
                    {
                        Weekoff_Mode1 = "Tuesday";
                    }
                    else if (Weekoff[k] == "3")
                    {
                        Weekoff_Mode1 = "Wednesday";
                    }
                    else if (Weekoff[k] == "4")
                    {
                        Weekoff_Mode1 = "Thursday";
                    }
                    else if (Weekoff[k] == "5")
                    {
                        Weekoff_Mode1 = "Friday";
                    }
                    else
                    {
                        Weekoff_Mode1 = "Saturday";
                    }
                    if (PreviousDay.DayOfWeek.ToString() == Weekoff_Mode1)
                    {
                        Weekoffcount = 1;
                    }
                }
            }

            if (Weekoffcount == 1)
            {
                PreviousDay = PreviousDay.AddDays(-1);

            }
            else if (dsHoliday.Tables[0].Rows.Count > 0)
            {
                bool isValid = true;
                for (int i = 0; i < dsHoliday.Tables[0].Rows.Count; i++)
                {
                    if (PreviousDay.ToString() == dsHoliday.Tables[0].Rows[i]["Holiday_Date"].ToString())
                    {
                        PreviousDay = PreviousDay.AddDays(-1);
                        isValid = false;
                        break;
                    }
                }
                if (isValid == true)
                {
                    b--;
                }
            }
            else
            {
                b--;
            }

        }
        return PreviousDay;
    }
    private DateTime LeaveExclude_NextDay(DateTime NextDay)
    {
        for (int a = 0, b = 1; a < b; a++, b++)
        {
            int Weekoffcount = 0;
            string Weekoff_Mode1 = string.Empty;
            string[] Weekoff = Weekoff_Mode.ToString().Split(',');

            for (int k = 0; k < Weekoff.Length; k++)
            {
                if (Weekoff[k] != null && Weekoff[k] != "")
                {
                    if (Weekoff[k] == "0")
                    {
                        Weekoff_Mode1 = "Sunday";
                    }
                    else if (Weekoff[k] == "1")
                    {
                        Weekoff_Mode1 = "Monday";
                    }
                    else if (Weekoff[k] == "2")
                    {
                        Weekoff_Mode1 = "Tuesday";
                    }
                    else if (Weekoff[k] == "3")
                    {
                        Weekoff_Mode1 = "Wednesday";
                    }
                    else if (Weekoff[k] == "4")
                    {
                        Weekoff_Mode1 = "Thursday";
                    }
                    else if (Weekoff[k] == "5")
                    {
                        Weekoff_Mode1 = "Friday";
                    }
                    else
                    {
                        Weekoff_Mode1 = "Saturday";
                    }
                    if (NextDay.DayOfWeek.ToString() == Weekoff_Mode1)
                    {
                        Weekoffcount = 1;
                    }
                }
            }

            if (Weekoffcount == 1)
            {
                NextDay = NextDay.AddDays(1);

            }
            else if (dsHoliday.Tables[0].Rows.Count > 0)
            {
                bool isValid = true;
                for (int i = 0; i < dsHoliday.Tables[0].Rows.Count; i++)
                {
                    if (NextDay.ToString() == dsHoliday.Tables[0].Rows[i]["Holiday_Date"].ToString())
                    {
                        NextDay = NextDay.AddDays(1);
                        isValid = false;
                        break;
                    }
                }
                if (isValid == true)
                {
                    b--;
                }
            }
            else
            {
                b--;
            }

        }
        return NextDay;
    }
    protected void btnClear_Click(object sender, EventArgs e)
    {
        txtLeave.Text = "";
        txtLeaveto.Text = "";
        lblDaysCount.Text = "";
        txtreason.Text = "";

        txtAddr.Text = "";
        ddltype.SelectedValue = "0";
        lblValidreason.Text = "";
    }
    protected void btnApprove_Click(object sender, EventArgs e)
    {
        int iReturn = -1;
        SalesForce sf = new SalesForce();
        dsSal = sf.Leave_Sf_Emp_id(sfcode);
        if (dsSal.Tables[0].Rows.Count > 0)
        {
            sf_emp_id = dsSal.Tables[0].Rows[0]["sf_emp_id"].ToString();
            mgr_code = dsSal.Tables[0].Rows[0]["mgr_code"].ToString();
            mgr_emp_id = dsSal.Tables[0].Rows[0]["mgr_emp_id"].ToString();
        }
        if (Request.Browser.IsMobileDevice)
        {
            EntryMode = "Mobile";
        }
        else
        {
            EntryMode = "Desktop";
        }

        string FileName = string.Empty;
        string FileDate = System.DateTime.Now.ToString();
        if (FileUpload1.HasFile)
        {
            string strname = FileUpload1.FileName.ToString();
            FileName = "~/Leave_Upload_Document/" + FileDate + "_" + strname;
            FileUpload1.PostedFile.SaveAs(Server.MapPath("~/Leave_Upload_Document/") + FileDate + "_" + strname);


        }
        AdminSetup adm = new AdminSetup();
        iReturn = adm.Insert_Leave(ddltype.SelectedValue, Convert.ToDateTime(txtLeave.Text), Convert.ToDateTime(txtLeaveto.Text), txtreason.Text, txtAddr.Text, lblDaysCount.Text, chkmanager.SelectedValue, lblValidreason.Text, sfcode, div_code, chkho.SelectedValue, ddltype.SelectedItem.Text.Trim(), sf_emp_id, mgr_code, mgr_emp_id, EntryMode, FileName);
        DateTime dold = Convert.ToDateTime(txtLeave.Text);
        DateTime dnew = Convert.ToDateTime(txtLeaveto.Text);
        string frmdt = dold.ToString("MM/dd/yyyy");
        string todt = dnew.ToString("MM/dd/yyyy");
        DataTable dt = adm.get_All_dcr_Date_forreject(div_code, sfcode, frmdt, todt);
        if (dt.Rows.Count > 0)
        {
            DataTable dt1 = adm.get_All_dcr_Date_forreject_deletion(sfcode, frmdt, todt);
        }

        if (iReturn > 0)
        {
            if (Request.QueryString["LeaveFrom"] != null)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Created Successfully');window.location='../../DCR/DCR_Entry.aspx';</script>");
            }
            else
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Created Successfully');</script>");
                LeaveBalance_Det();
            }
        }
        txtAddr.Text = "";
        txtLeaveto.Text = "";
        txtLeave.Text = "";
        txtreason.Text = "";
        ddltype.SelectedIndex = -1;
        lblDaysCount.Text = "";
    }

}