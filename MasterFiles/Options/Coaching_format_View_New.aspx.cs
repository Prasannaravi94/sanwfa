using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using AjaxControlToolkit;


public partial class MasterFiles_Options_Coaching_format_View_New : System.Web.UI.Page
{
    DataSet dsSalesForce = new DataSet();
    DataSet dsListedDR = null;
    string sf_code = string.Empty;
    string sf_name = string.Empty;
    string div_code = string.Empty;
    string To_Sf_Code = string.Empty;
    string To_Sf_Name = string.Empty;
    string sl_No = string.Empty;
    string type = string.Empty;
    string coach_type = string.Empty;
    string sf_type = string.Empty;
    string var = string.Empty;
    string name1 = "";
    string id1 = "";
    int request_type = -1;
    string request_doctor = string.Empty;
    DataSet dsAdminSetup = null;

    protected void Page_Load(object sender, EventArgs e)
    {

        sf_code = Session["sf_code"].ToString();
        sl_No = Request.QueryString["Sl_No"];
        coach_type = Request.QueryString["Coach_type"];
        sf_type = Request.QueryString["Sf_type"];
        div_code = Session["div_code"].ToString();
        type = Request.QueryString["type"];
        To_Sf_Name = Request.QueryString["To_Sf_Name"];
        To_Sf_Code = Request.QueryString["To_Sf_Code"];


        if (!Page.IsPostBack)
        {
            if (Session["sf_type"].ToString() == "1")
            {
                UserControl_MR_TP_Menu c1 =
                (UserControl_MR_TP_Menu)LoadControl("~/UserControl/MR_TP_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.FindControl("btnBack").Visible = false;
                c1.Title = Page.Title;

            }
            else if (Session["sf_type"].ToString() == "2")
            {
                UserControl_MGR_TP_Menu c1 =
               (UserControl_MGR_TP_Menu)LoadControl("~/UserControl/MGR_TP_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.FindControl("btnBack").Visible = false;
                c1.Title = Page.Title;
                //updte_coach();

            }
            else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                div_code = Session["div_code"].ToString();
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                UserControl_MenuUserControl_TP c1 =
               (UserControl_MenuUserControl_TP)LoadControl("~/UserControl/MenuUserControl_TP.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

            }
            if (coach_type == "3")//Admin
            {
                getmonth_year();
                table1.Visible = true;
                table.Visible = false;
                coach_mr.Visible = true;
                table2.Visible = false;
                //table3.Visible = false;
                //btnsave.Visible = false;


                //fdbk.Visible = false;
                // rmk.Visible = false;
                //SalesForce sf = new SalesForce();
                //dsSalesForce = sf.AllMR_Novacant(div_code, sf_code);
                //if (dsSalesForce.Tables[0].Rows.Count > 0)
                //{
                //    ddlFieldForce.DataTextField = "sf_name";
                //    ddlFieldForce.DataValueField = "sf_code";
                //    ddlFieldForce.DataSource = dsSalesForce;
                //    ddlFieldForce.DataBind();
                //}
                FillAudit_MR();
            }
           else if (coach_type == "2")//MGR
            {
                getmonth_year();
                table1.Visible = true;
                table.Visible = false;
                coach_mr.Visible = true;
                table2.Visible = false;
                //table3.Visible = false;
                //btnsave.Visible = false;


                //fdbk.Visible = false;
                // rmk.Visible = false;
                //SalesForce sf = new SalesForce();
                //dsSalesForce = sf.AllMR_Novacant( div_code, sf_code);
                //if (dsSalesForce.Tables[0].Rows.Count > 0)
                //{
                //    ddlFieldForce.DataTextField = "sf_name";
                //    ddlFieldForce.DataValueField = "sf_code";
                //    ddlFieldForce.DataSource = dsSalesForce;
                //    ddlFieldForce.DataBind();
                //}
                FillAudit_MR();
            }
            else if (coach_type == "1")//MR
            {
                getmonth_year();
                table.Visible = true;
                table1.Visible = true;
                coach_mr.Visible = false;
                table2.Visible = false ;
               // btnsave.Visible = false;


                AdminSetup sf_coach = new AdminSetup();
                dsSalesForce = sf_coach.get_MgrCoach(sf_code, div_code);
                if (dsSalesForce.Tables[0].Rows.Count > 0)
                {
                    ddl_Fieldforce_mgr.DataTextField = "From_Sf_Name";
                    ddl_Fieldforce_mgr.DataValueField = "From_Sf_Code";
                    ddl_Fieldforce_mgr.DataSource = dsSalesForce;
                    ddl_Fieldforce_mgr.DataBind();
                }

            }

            getDate();
        }

        else
        {

            if (Session["sf_type"].ToString() == "1")
            {
                UserControl_MR_TP_Menu c1 =
                (UserControl_MR_TP_Menu)LoadControl("~/UserControl/MR_TP_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.FindControl("btnBack").Visible = false;
                c1.Title = Page.Title;
               // txtdecline.Disabled = true;
            }
            else if (Session["sf_type"].ToString() == "2")
            {
                UserControl_MGR_TP_Menu c1 =
               (UserControl_MGR_TP_Menu)LoadControl("~/UserControl/MGR_TP_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.FindControl("btnBack").Visible = false;
                c1.Title = Page.Title;
                //txtdecline.Visible = true;
            }
            else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                div_code = Session["div_code"].ToString();
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                UserControl_MenuUserControl_TP c1 =
               (UserControl_MenuUserControl_TP)LoadControl("~/UserControl/MenuUserControl_TP.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

            }
        }
    }



    private void FillAudit_MR()
    {
        SalesForce sf = new SalesForce();

     

            // chkDeactive.Visible = false;
            DataSet dsmgrsf = new DataSet();
            SalesForce ds = new SalesForce();

            // Check if the manager has a team
            DataSet DsAudit = ds.SF_Hierarchy(div_code, sf_code);
            if (DsAudit.Tables[0].Rows.Count > 0)
            {
                // dsSalesForce = sf.UserList_Hierarchy(div_code, sfCode);
                dsSalesForce = sf.UserList_getMR(div_code, sf_code);
            }
            else
            {
                // Fetch Managers Audit Team
                DataTable dt = ds.getAuditManagerTeam_GetMR_Sfname(div_code, sf_code, 0);
                dsmgrsf.Tables.Add(dt);
                dsSalesForce = dsmgrsf;
            }
            if (dsSalesForce.Tables[0].Rows.Count > 1)
            {
                ddlFieldForce.DataTextField = "sf_name";
                ddlFieldForce.DataValueField = "sf_code";
                ddlFieldForce.DataSource = dsSalesForce;
                ddlFieldForce.DataBind();

                //ddlSF.DataTextField = "desig_color";
                //ddlSF.DataValueField = "sf_code";
                //ddlSF.DataSource = dsSalesForce;
                //ddlSF.DataBind();

            
        }
    }

    private void getDate()
    {
        AdminSetup sf_coach = new AdminSetup();
        DataSet dsDate = null;
        if (Session["sf_type"].ToString() == "1")
        {
            dsDate = sf_coach.Getcoach_Date_zoom_New(sf_code, div_code,ddlMonth.SelectedValue,ddlyear.SelectedValue);
        }
        else 
        {
            dsDate = sf_coach.Getcoach_Date_zoom_New(ddlFieldForce.SelectedValue, div_code, ddlMonth.SelectedValue, ddlyear.SelectedValue);
        }

        if (dsDate.Tables[0].Rows.Count > 0)
        {
            ddlDate.DataTextField = "Coaching_Date";
            ddlDate.DataValueField = "Sl_No";
            ddlDate.DataSource = dsDate;
            ddlDate.DataBind();
        }
        else
        {
            ddlDate.DataTextField = "Coaching_Date";
            ddlDate.DataValueField = "Sl_No";
            ddlDate.DataSource = dsDate;
            ddlDate.DataBind();


            ddlDate.Items.Insert(0, "--No Record--");
        }

    }


    private void getmonth_year()
    {
        DateTime theDate = DateTime.Now;
        DateTime yearInTheFuture = theDate.AddYears(1);
        var next_year = yearInTheFuture.Year;

        //var currentYear = DateTime.Today.Year;
        for (int i = 3; i >= 0; i--)
        {
            // Now just add an entry that's the current year minus the counter
            ddlyear.Items.Add((next_year - i).ToString());
        }
        ddlyear.Items.Insert(0, "--Select--");
    }


    protected void btn_go_click(object sender, EventArgs e)
    {
        DataSet dscoach = null;
        if (coach_type == "2" || coach_type == "3")
        {
            table2.Visible = true;
            AdminSetup ds = new AdminSetup();
            dscoach = ds.fillcoach_View_New(ddlFieldForce.SelectedValue, ddlMonth.SelectedValue, ddlyear.SelectedValue, ddlDate.SelectedItem.ToString(), ddlDate.SelectedValue.ToString());
         
            //txtdecline.Disabled = true;
        }
        else if (coach_type == "1")
        {
            AdminSetup dc = new AdminSetup();
            dscoach = dc.fillcoach_View_New(sf_code, ddlMonth.SelectedValue, ddlyear.SelectedValue,  ddlDate.SelectedItem.ToString(), ddlDate.SelectedValue.ToString());
            //tblfeed.Visible = true;
            //txtdecline.Disabled = true;
            table2.Visible = true;
        }
        if (dscoach.Tables[0].Rows.Count > 0)
        {
            fldfname.Visible = true;
            fldfnme.Visible = true;
            fldfname.Text= "&nbsp;&nbsp;" + dscoach.Tables[0].Rows[0]["from_sf_Name"].ToString();

            lblsubdate.Visible = true;
            lblsubmdate.Visible = true;
            lblsubmdate.Text = "&nbsp;&nbsp;" + dscoach.Tables[0].Rows[0]["Created_Date"].ToString();

            table2.Visible = true;
            tablenorec.Visible = false;
            ddlRCPA1.SelectedValue = dscoach.Tables[0].Rows[0]["RCPA_1_Num"].ToString();
            ddlRCPA2.SelectedValue = dscoach.Tables[0].Rows[0]["RCPA_2_Num"].ToString();
            ddlPreCD1.SelectedValue = dscoach.Tables[0].Rows[0]["PreCD_1_Num"].ToString();
            ddlPreCD2.SelectedValue = dscoach.Tables[0].Rows[0]["PreCD_2_Num"].ToString();
            ddlPreCD3.SelectedValue = dscoach.Tables[0].Rows[0]["PreCD_3_Num"].ToString();
            ddlDC_1.SelectedValue = dscoach.Tables[0].Rows[0]["DC_1_Num"].ToString();
            ddlDC_2.SelectedValue = dscoach.Tables[0].Rows[0]["DC_2_Num"].ToString();
            ddlDC_3.SelectedValue = dscoach.Tables[0].Rows[0]["DC_3_Num"].ToString();
            ddlDC_4.SelectedValue = dscoach.Tables[0].Rows[0]["DC_4_Num"].ToString();
            ddlPost_Call.SelectedValue = dscoach.Tables[0].Rows[0]["Post_Call_Num"].ToString();
            ddlHdhealth_1.SelectedValue = dscoach.Tables[0].Rows[0]["Hdhealth_1_Num"].ToString();
            ddlHdhealth_2.SelectedValue = dscoach.Tables[0].Rows[0]["Hdhealth_2_Num"].ToString();
            ddlHdhealth_3.SelectedValue = dscoach.Tables[0].Rows[0]["Hdhealth_3_Num"].ToString();
            ddlBdhealth_1.SelectedValue = dscoach.Tables[0].Rows[0]["Bdhealth_1_Num"].ToString();
            ddlBdhealth_2.SelectedValue = dscoach.Tables[0].Rows[0]["Bdhealth_2_Num"].ToString();
            ddlBdhealth_3.SelectedValue = dscoach.Tables[0].Rows[0]["Bdhealth_3_Num"].ToString();
            ddlCus_con_1.SelectedValue = dscoach.Tables[0].Rows[0]["Cus_con_1_Num"].ToString();
            ddlCus_con_2.SelectedValue = dscoach.Tables[0].Rows[0]["Cus_con_2_Num"].ToString();
            ddlCus_con_3.SelectedValue = dscoach.Tables[0].Rows[0]["Cus_con_3_Num"].ToString();
            ddlDays_wrk.SelectedValue = dscoach.Tables[0].Rows[0]["Days_wrk_Num"].ToString();
            ddlDev_Plan_Num.SelectedValue = dscoach.Tables[0].Rows[0]["Dev_Plan_Num"].ToString();



            txtRCPA1.InnerText = dscoach.Tables[0].Rows[0]["RCPA_1"].ToString();
            txtRCPA2.InnerText = dscoach.Tables[0].Rows[0]["RCPA_2"].ToString();
            txtPreCD_1.InnerText = dscoach.Tables[0].Rows[0]["PreCD_1"].ToString();
            txtPreCD_2.InnerText = dscoach.Tables[0].Rows[0]["PreCD_2"].ToString();
            txtPreCD_3.InnerText = dscoach.Tables[0].Rows[0]["PreCD_3"].ToString();
            txtDC_1.InnerText = dscoach.Tables[0].Rows[0]["DC_1"].ToString();
            txtDC_2.InnerText = dscoach.Tables[0].Rows[0]["DC_2"].ToString();
            txtDC_3.InnerText = dscoach.Tables[0].Rows[0]["DC_3"].ToString();
            txtDC_4.InnerText = dscoach.Tables[0].Rows[0]["DC_4"].ToString();
            txtPost_Call.InnerText = dscoach.Tables[0].Rows[0]["Post_Call"].ToString();
            txtHdhealth_1.InnerText = dscoach.Tables[0].Rows[0]["Hdhealth_1"].ToString();
            txtHdhealth_2.InnerText = dscoach.Tables[0].Rows[0]["Hdhealth_2"].ToString();
            txtHdhealth_3.InnerText = dscoach.Tables[0].Rows[0]["Hdhealth_3"].ToString();
            txtBdhealth_1.InnerText = dscoach.Tables[0].Rows[0]["Bdhealth_1"].ToString();
            txtBdhealth_2.InnerText = dscoach.Tables[0].Rows[0]["Bdhealth_2"].ToString();
            txtBdhealth_3.InnerText = dscoach.Tables[0].Rows[0]["Bdhealth_3"].ToString();
            txtCus_con_1.InnerText = dscoach.Tables[0].Rows[0]["Cus_con_1"].ToString();
            txtCus_con_2.InnerText = dscoach.Tables[0].Rows[0]["Cus_con_2"].ToString();
            txtCus_con_3.InnerText = dscoach.Tables[0].Rows[0]["Cus_con_3"].ToString();
            txtDays_wrk.InnerText = dscoach.Tables[0].Rows[0]["Days_wrk"].ToString();
            txtDev_Plan_1.InnerText = dscoach.Tables[0].Rows[0]["Dev_Plan_1"].ToString();
            txtDev_Plan_2.InnerText = dscoach.Tables[0].Rows[0]["Dev_Plan_2"].ToString();
            txtDev_Plan_3.InnerText = dscoach.Tables[0].Rows[0]["Dev_Plan_3"].ToString();
            //txtdecline.InnerText = dscoach.Tables[0].Rows[0].ItemArray.GetValue(24).ToString();


            ddlRCPA1.Enabled = false;
            ddlRCPA2.Enabled = false;
            ddlPreCD1.Enabled = false;
            ddlPreCD2.Enabled = false;
            ddlPreCD3.Enabled = false;
            ddlDC_1.Enabled = false;
            ddlDC_2.Enabled = false;
            ddlDC_3.Enabled = false;
            ddlDC_4.Enabled = false;
            ddlPost_Call.Enabled = false;
            ddlHdhealth_1.Enabled = false;
            ddlHdhealth_2.Enabled = false;
            ddlHdhealth_3.Enabled = false;
            ddlBdhealth_1.Enabled = false;
            ddlBdhealth_2.Enabled = false;
            ddlBdhealth_3.Enabled = false;
            ddlCus_con_1.Enabled = false;
            ddlCus_con_2.Enabled = false;
            ddlCus_con_3.Enabled = false;
            ddlDays_wrk.Enabled = false;
            ddlDev_Plan_Num.Enabled = false;
        }
        //else
        //{
        //     table2.Visible = false;
        //    tablenorec.Visible = true;
        //    lblnorec.Text = "No Record Found!";
        //    //tblfeed.Visible = false;
        //    //txtdecline.Disabled = false;
        //}
    }
    protected void ddlFieldForce_SelectedIndexChanged(object sender, EventArgs e)
    {
        getDate();

        table2.Visible = false;
        fldfname.Visible = false;
        fldfnme.Visible = false;
        lblsubdate.Visible = false;
        lblsubmdate.Visible = false;
    }
    
}