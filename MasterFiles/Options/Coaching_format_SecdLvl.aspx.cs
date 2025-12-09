using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using AjaxControlToolkit;

//select * from Trans_Coaching_Head_New
//select * from Trans_Coaching_Detail_New

public partial class MasterFiles_Options_Coaching_format_SecdLvl : System.Web.UI.Page
{
    DataSet dsSalesForce = new DataSet();
    DataSet dsListedDR = null;  
    string sf_code = string.Empty; 
    string sf_name = string.Empty;
    string div_code = string.Empty;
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
        div_code = Session["div_code"].ToString();
        sf_name = Session["SF_Name"].ToString();
        sf_type = Session["sf_type"].ToString();

        tablenorec.Visible = false;
        if (!Page.IsPostBack)
        {
            if (Session["sf_type"].ToString() == "1")
            {
                UserControl_MR_Menu c1 =
                (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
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
            }
            table2.Visible = false;

            FillMRManagers();
            SalesForce sf = new SalesForce();
            DataTable aa = sf.sales_coaching(ddlFieldForce.SelectedValue.ToString());

            getmonth_year();
   
        }

        else
        {
            if (Session["sf_type"].ToString() == "1")
            {
                UserControl_MR_Menu c1 =
                (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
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
            }
        }
    }


    private void clear()
    {
        ddlFieldForce.SelectedIndex = -1;
        lblhhq.Text = "";
        ddlMonth.SelectedIndex = -1;
        ddlyear.SelectedIndex = -1;
         
        txt_date.Text = "";


        txtTA.InnerText = "";
        txtPreCD_1.InnerText = "";
        txtPreCD_2.InnerText = "";
        txtPreCD_3.InnerText = "";
        txtPreCD_4.InnerText = "";
        txtPreCD_5.InnerText = "";
        txtDC_1.InnerText = "";

        txtPost_Call.InnerText = "";
        txtRGhealth_1.InnerText = "";
        txtRGhealth_2.InnerText = "";
        txtRGhealth_3.InnerText = "";
        txtBdhealth_1.InnerText = "";
        txtBdhealth_2.InnerText = "";
        txtBdhealth_3.InnerText = "";
        txtCus_con_1.InnerText = "";
        txtCus_con_2.InnerText = "";
        txtCus_con_3.InnerText = "";
        txtDays_wrk.InnerText = "";

        txtDev_Plan_1.InnerText = "";
        txtDev_Plan_2.InnerText = "";
        txtDev_Plan_3.InnerText = "";
        txtDev_Plan_4.InnerText = "";
        txtDev_Plan_5.InnerText = "";
        txtDev_Plan_6.InnerText = "";
        txtDev_Plan_7.InnerText = "";
        txtDev_Plan_8.InnerText = "";
        txtDev_Plan_9.InnerText = "";
        txtDev_Plan_10.InnerText = "";
        txtDev_Plan_11.InnerText = "";
        txtDev_Plan_12.InnerText = "";


        ddlTA.SelectedValue = "1";
        ddlPreCD1.SelectedValue = "1";
        ddlPreCD2.SelectedValue = "1";
        ddlPreCD3.SelectedValue = "1";
        ddlPreCD4.SelectedValue = "1";
        ddlPreCD5.SelectedValue = "1";
        ddlDC_1.SelectedValue = "1";

        ddlPost_Call.SelectedValue = "1";
        ddlRGhealth_1.SelectedValue = "1";
        ddlRGhealth_2.SelectedValue = "1";
        ddlRGhealth_3.SelectedValue = "1";
        ddlBdhealth_1.SelectedValue = "1";
        ddlBdhealth_2.SelectedValue = "1";
        ddlBdhealth_3.SelectedValue = "1";
        ddlCus_con_1.SelectedValue = "1";
        ddlCus_con_2.SelectedValue = "1";
        ddlCus_con_3.SelectedValue = "1";
        ddlDays_wrk.SelectedValue = "1";
    }

    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        int iReturn = -1;

        AdminSetup adm = new AdminSetup();
        iReturn = adm.Coaching_Entry_RBM(sf_code, ddlFieldForce.SelectedValue, sf_name, ddlFieldForce.SelectedItem.Text, Convert.ToDateTime(txt_date.Text),
                 "", "", div_code, ddlMonth.SelectedValue, ddlyear.SelectedValue,
                 txtTA.InnerText.Replace("'", ""), txtPreCD_1.InnerText.Replace("'", ""), txtPreCD_2.InnerText.Replace("'", ""), txtPreCD_3.InnerText.Replace("'", ""), txtPreCD_4.InnerText.Replace("'", ""), txtPreCD_5.InnerText.Replace("'", ""), txtDC_1.InnerText.Replace("'", ""),
                   txtPost_Call.InnerText.Replace("'", ""), txtRGhealth_1.InnerText.Replace("'", ""), txtRGhealth_2.InnerText.Replace("'", ""), txtRGhealth_3.InnerText.Replace("'", ""), txtBdhealth_1.InnerText.Replace("'", ""),
                  txtBdhealth_2.InnerText.Replace("'", ""), txtBdhealth_3.InnerText.Replace("'", ""), txtCus_con_1.InnerText.Replace("'", ""), txtCus_con_2.InnerText.Replace("'", ""), txtCus_con_3.InnerText.Replace("'", ""), txtDays_wrk.InnerText.Replace("'", ""), txtDev_Plan_1.InnerText.Replace("'", ""), txtDev_Plan_2.InnerText.Replace("'", ""),txtDev_Plan_3.InnerText.Replace("'", "")
                  , txtDev_Plan_4.InnerText.Replace("'", ""), txtDev_Plan_5.InnerText.Replace("'", ""), txtDev_Plan_6.InnerText.Replace("'", ""), txtDev_Plan_7.InnerText.Replace("'", ""), txtDev_Plan_8.InnerText.Replace("'", ""), txtDev_Plan_9.InnerText.Replace("'", ""), txtDev_Plan_10.InnerText.Replace("'", ""), txtDev_Plan_11.InnerText.Replace("'", ""), txtDev_Plan_12.InnerText.Replace("'", "")
                  , Convert.ToInt32(ddlTA.SelectedValue.ToString()), Convert.ToInt32(ddlPreCD1.SelectedValue.ToString()), Convert.ToInt32(ddlPreCD2.SelectedValue.ToString()), Convert.ToInt32(ddlPreCD3.SelectedValue.ToString()), Convert.ToInt32(ddlPreCD4.SelectedValue.ToString()), Convert.ToInt32(ddlPreCD5.SelectedValue.ToString()), Convert.ToInt32(ddlDC_1.SelectedValue.ToString())
                  , Convert.ToInt32(ddlPost_Call.SelectedValue.ToString()), Convert.ToInt32(ddlRGhealth_1.SelectedValue.ToString()), Convert.ToInt32(ddlRGhealth_2.SelectedValue.ToString()), Convert.ToInt32(ddlRGhealth_3.SelectedValue.ToString()), Convert.ToInt32(ddlBdhealth_1.SelectedValue.ToString())
                  , Convert.ToInt32(ddlBdhealth_2.SelectedValue.ToString()), Convert.ToInt32(ddlBdhealth_3.SelectedValue.ToString()), Convert.ToInt32(ddlCus_con_1.SelectedValue.ToString()), Convert.ToInt32(ddlCus_con_2.SelectedValue.ToString()), Convert.ToInt32(ddlCus_con_3.SelectedValue.ToString()), Convert.ToInt32(ddlDays_wrk.SelectedValue.ToString()));


        if (iReturn > 0)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');</script>");
        }

        clear();
    }

    protected void btn_go_click(object sender, EventArgs e)
    {
        table2.Visible = true;
        btnsubmit.Visible = true;
        AdminSetup aa = new AdminSetup();
        dsAdminSetup = aa.fillcoach_RBM(ddlFieldForce.SelectedValue, ddlMonth.SelectedValue, ddlyear.SelectedValue, txt_date.Text);

        if (dsAdminSetup.Tables[0].Rows.Count > 0)
        {
            tablenorec.Visible = false;

            ddlTA.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["TA_1_Num"].ToString();
            ddlRGhealth_1.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["RGhealth_1_Num"].ToString();
            ddlRGhealth_2.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["RGhealth_2_Num"].ToString();
            ddlRGhealth_3.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["RGhealth_3_Num"].ToString();
            ddlBdhealth_1.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Bdhealth_1_Num"].ToString();
            ddlBdhealth_2.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Bdhealth_2_Num"].ToString();
            ddlBdhealth_3.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Bdhealth_3_Num"].ToString();
            ddlCus_con_1.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Cus_con_1_Num"].ToString();
            ddlCus_con_2.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Cus_con_2_Num"].ToString();
            ddlCus_con_3.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Cus_con_3_Num"].ToString();
            ddlDays_wrk.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Days_wrk_Num"].ToString();

            ddlPreCD1.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["PreCD_1_Num"].ToString();
            ddlPreCD2.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["PreCD_2_Num"].ToString();
            ddlPreCD3.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["PreCD_3_Num"].ToString();
            ddlPreCD4.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["PreCD_4_Num"].ToString();
            ddlPreCD5.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["PreCD_5_Num"].ToString();
            ddlDC_1.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["DC_1_Num"].ToString();
            ddlPost_Call.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Post_Call_Num"].ToString();




            txtTA.InnerText = dsAdminSetup.Tables[0].Rows[0]["TA_1"].ToString();
            txtRGhealth_1.InnerText = dsAdminSetup.Tables[0].Rows[0]["RGhealth_1"].ToString();
            txtRGhealth_2.InnerText = dsAdminSetup.Tables[0].Rows[0]["RGhealth_2"].ToString();
            txtRGhealth_3.InnerText = dsAdminSetup.Tables[0].Rows[0]["RGhealth_3"].ToString();
            txtBdhealth_1.InnerText = dsAdminSetup.Tables[0].Rows[0]["Bdhealth_1"].ToString();
            txtBdhealth_2.InnerText = dsAdminSetup.Tables[0].Rows[0]["Bdhealth_2"].ToString();
            txtBdhealth_3.InnerText = dsAdminSetup.Tables[0].Rows[0]["Bdhealth_3"].ToString();
            txtCus_con_1.InnerText = dsAdminSetup.Tables[0].Rows[0]["Cus_con_1"].ToString();
            txtCus_con_2.InnerText = dsAdminSetup.Tables[0].Rows[0]["Cus_con_2"].ToString();
            txtCus_con_3.InnerText = dsAdminSetup.Tables[0].Rows[0]["Cus_con_3"].ToString();
            txtDays_wrk.InnerText = dsAdminSetup.Tables[0].Rows[0]["Days_wrk"].ToString(); 
            txtPreCD_1.InnerText = dsAdminSetup.Tables[0].Rows[0]["PreCD_1"].ToString();
            txtPreCD_2.InnerText = dsAdminSetup.Tables[0].Rows[0]["PreCD_2"].ToString();
            txtPreCD_3.InnerText = dsAdminSetup.Tables[0].Rows[0]["PreCD_3"].ToString();
            txtPreCD_4.InnerText = dsAdminSetup.Tables[0].Rows[0]["PreCD_4"].ToString();
            txtPreCD_5.InnerText = dsAdminSetup.Tables[0].Rows[0]["PreCD_4"].ToString();
            txtDC_1.InnerText = dsAdminSetup.Tables[0].Rows[0]["DC_1"].ToString();           
            txtPost_Call.InnerText = dsAdminSetup.Tables[0].Rows[0]["Post_Call"].ToString();           

            txtDev_Plan_1.InnerText = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_1"].ToString();
            txtDev_Plan_2.InnerText = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_2"].ToString();
            txtDev_Plan_3.InnerText = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_3"].ToString();
            txtDev_Plan_4.InnerText = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_4"].ToString();
            txtDev_Plan_5.InnerText = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_5"].ToString();
            txtDev_Plan_6.InnerText = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_6"].ToString();
            txtDev_Plan_7.InnerText = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_7"].ToString();
            txtDev_Plan_8.InnerText = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_8"].ToString();
            txtDev_Plan_9.InnerText = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_9"].ToString();
            txtDev_Plan_10.InnerText = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_10"].ToString();
            txtDev_Plan_11.InnerText = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_11"].ToString();
            txtDev_Plan_12.InnerText = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_12"].ToString();
        }
        else
        {
            txtTA.InnerText = "";
            txtPreCD_1.InnerText = "";
            txtPreCD_2.InnerText = "";
            txtPreCD_3.InnerText = "";
            txtPreCD_4.InnerText = "";
            txtPreCD_5.InnerText = "";
            txtDC_1.InnerText = "";
           
            txtPost_Call.InnerText = "";
            txtRGhealth_1.InnerText = "";
            txtRGhealth_2.InnerText = "";
            txtRGhealth_3.InnerText = "";
            txtBdhealth_1.InnerText = "";
            txtBdhealth_2.InnerText = "";
            txtBdhealth_3.InnerText = "";
            txtCus_con_1.InnerText = "";
            txtCus_con_2.InnerText = "";
            txtCus_con_3.InnerText = "";
            txtDays_wrk.InnerText = "";

            txtDev_Plan_1.InnerText = "";
            txtDev_Plan_2.InnerText = "";
            txtDev_Plan_3.InnerText = "";
            txtDev_Plan_4.InnerText = "";
            txtDev_Plan_5.InnerText = "";
            txtDev_Plan_6.InnerText = "";
            txtDev_Plan_7.InnerText = "";
            txtDev_Plan_8.InnerText = "";
            txtDev_Plan_9.InnerText = "";
            txtDev_Plan_10.InnerText = "";
            txtDev_Plan_11.InnerText = "";
            txtDev_Plan_12.InnerText = "";


            ddlTA.SelectedValue = "1";
            ddlPreCD1.SelectedValue = "1";
            ddlPreCD2.SelectedValue = "1";
            ddlPreCD3.SelectedValue = "1";
            ddlPreCD4.SelectedValue = "1";
            ddlPreCD5.SelectedValue = "1";
            ddlDC_1.SelectedValue = "1";
            
            ddlPost_Call.SelectedValue = "1";
            ddlRGhealth_1.SelectedValue = "1";
            ddlRGhealth_2.SelectedValue = "1";
            ddlRGhealth_3.SelectedValue = "1";
            ddlBdhealth_1.SelectedValue = "1";
            ddlBdhealth_2.SelectedValue = "1";
            ddlBdhealth_3.SelectedValue = "1";
            ddlCus_con_1.SelectedValue = "1";
            ddlCus_con_2.SelectedValue = "1";
            ddlCus_con_3.SelectedValue = "1";
            ddlDays_wrk.SelectedValue = "1";
        }
    }

    private void getmonth_year()
    {
        DateTime theDate = DateTime.Now;
        DateTime yearInTheFuture = theDate.AddYears(1);
        var next_year = yearInTheFuture.Year;

        for (int i = 3; i >= 0; i--)
        {
            ddlyear.Items.Add((next_year - i).ToString());
        }
        ddlyear.Items.Insert(0, "--Select--");
    }


    private void FillMRManagers()
    {   
        SalesForce sf = new SalesForce();

        if (var == "1")
        {
           // dsSalesForce = sf.get_Coaching_declineCnt(sf_code);
        }
        else
        {
            dsSalesForce = sf.SalesForceList_MGR(sf_code, div_code);
        }
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();
        }
    }
}