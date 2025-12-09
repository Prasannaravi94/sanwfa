using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using AjaxControlToolkit;
using System.Data.SqlClient;

public partial class MasterFiles_Options_Coaching_Format_Entry_RBM_To_AM : System.Web.UI.Page
{
    DataSet dsSalesForce = new DataSet();
    DataSet dsListedDR = null;
    string Sf_Code = string.Empty;
    string Sf_Name = string.Empty;
    string Division_Code = string.Empty;
    string Sf_Type = string.Empty;
    string var = string.Empty;
    string name1 = "";
    string id1 = "";
    int request_type = -1;
    DataSet dsAdminSetup = null;
    string Created_Date = string.Empty;
    string Updated_Date = string.Empty;
    string Trans_Date = string.Empty;
    string Trans_Month = string.Empty;
    string Trans_Year = string.Empty;
    string MGR_Code = string.Empty;
    string MGR_Name = string.Empty;
    protected void Page_Load(object sender, EventArgs e)

    {
        tablenorec.Visible = false;
        if (Request.QueryString[Sf_Code] != null)
        {
            Sf_Code = Request.QueryString["Sf_Code"].ToString();
            Division_Code = Request.QueryString["Division_Code"].ToString();
            Created_Date = Request.QueryString["Created_Date"].ToString();
            Trans_Month = Request.QueryString["Trans_Month"].ToString();
            Trans_Year = Request.QueryString["Trans_Year"].ToString();

            btn_go_Click(btn_go, null);
        }
        else
        {
            Sf_Code = Session["Sf_Code"].ToString();
            Division_Code = Session["Division_Code"].ToString();
            Sf_Type = Session["Sf_Type"].ToString();

            if (!Page.IsPostBack)
            {
                if (Session["Sf_Type"].ToString() == "1")
                {
                    UserControl_MR_Menu c1 =
                    (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                    Divid.Controls.Add(c1);
                    c1.FindControl("btnBack").Visible = false;
                    c1.Title = Page.Title;
                }
                else if (Session["Sf_Type"].ToString() == "2")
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
                if (Session["Sf_Type"].ToString() == "1")
                {
                    UserControl_MR_Menu c1 =
                    (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                    Divid.Controls.Add(c1);
                    c1.FindControl("btnBack").Visible = false;
                    c1.Title = Page.Title;
                }
                else if (Session["Sf_Type"].ToString() == "2")
                {
                    UserControl_MGR_TP_Menu c1 =
                   (UserControl_MGR_TP_Menu)LoadControl("~/UserControl/MGR_TP_Menu.ascx");
                    Divid.Controls.Add(c1);
                    c1.FindControl("btnBack").Visible = false;
                    c1.Title = Page.Title;
                }
            }
        }

    }
    private void clear()
    {
        ddlFieldForce.SelectedIndex = -1;
        ddlmonth.SelectedIndex = -1;
        ddlyear.SelectedIndex = -1;
        txt_date.Text = "";
        txtskills1.InnerText = "";
        txtskills2.InnerText = "";
        txtskills3.InnerText = "";
        txtskills4.InnerText = "";
        txtskills5.InnerText = "";
        txtskills6.InnerText = "";
        txtskills7.InnerText = "";
        txtskills8.InnerText = "";
        txtskills9.InnerText = "";
        txtskills10.InnerText = "";
        txtskills11.InnerText = "";
        txtskills12.InnerText = "";
        txtskills13.InnerText = "";
        txtskills14.InnerText = "";
        txtskills15.InnerText = "";
        txtskills16.InnerText = "";
        txtskills17.InnerText = "";

        txtskills21.InnerText = "";
        txtskills22.InnerText = "";
        txtskills23.InnerText = "";
        txtskills24.InnerText = "";
        txtskills25.InnerText = "";
        txtskills26.InnerText = "";
        txtskills27.InnerText = "";
        txtskills28.InnerText = "";
        txtskills29.InnerText = "";
        txtskills30.InnerText = "";
        txtskills31.InnerText = "";
        txtskills32.InnerText = "";
        txtskills33.InnerText = "";
        txtskills34.InnerText = "";
        txtskills35.InnerText = "";
        txtskills36.InnerText = "";
        txtskills37.InnerText = "";

        ddlskills1.SelectedValue = "1";
        ddlskills2.SelectedValue = "1";
        ddlskills3.SelectedValue = "1";
        ddlskills4.SelectedValue = "1";
        ddlskills5.SelectedValue = "1";
        ddlskills6.SelectedValue = "1";
        ddlskills7.SelectedValue = "1";
        ddlskills8.SelectedValue = "1";
        ddlskills9.SelectedValue = "1";
        ddlskills10.SelectedValue = "1";
        ddlskills11.SelectedValue = "1";
        ddlskills12.SelectedValue = "1";
        ddlskills13.SelectedValue = "1";
        ddlskills14.SelectedValue = "1";
        ddlskills15.SelectedValue = "1";
        ddlskills16.SelectedValue = "1";
        ddlskills17.SelectedValue = "1";
    }
    protected void btnsubmit_Click(object sender,EventArgs e)
    {
        try
        {
            if (Request.QueryString["Sf_Code"] != null)
            {

                Sf_Code = Request.QueryString["Sf_Code"].ToString();
                Sf_Name = Request.QueryString["Sf_Name"].ToString();
                MGR_Code = Request.QueryString["MGR_Code"].ToString();
                Trans_Month = Request.QueryString["Trans_Month"].ToString();
                Trans_Year = Request.QueryString["Trans_Year"].ToString();
                Trans_Date = Request.QueryString["Trans_Date"].ToString();
            }
            else
            {
                Sf_Code = ddlFieldForce.SelectedValue.ToString();
                Sf_Name = ddlFieldForce.SelectedItem.ToString();
                MGR_Code = Session["sf_code"].ToString();
                MGR_Name = Session["SF_Name"].ToString();
                Trans_Month = ddlmonth.SelectedValue.ToString();
                Trans_Year = ddlyear.SelectedValue.ToString();
                Trans_Date = Convert.ToString(txt_date.Text);
            }
            int iReturn = -1;
            string coach_date = (Convert.ToDateTime(Trans_Date)).Month.ToString() + "-" + "-" + (Convert.ToDateTime(Trans_Date)).Year;
            using (SqlConnection connection = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString))
            {
                connection.Open();
                SqlCommand command = connection.CreateCommand();
                SqlTransaction transaction;
                transaction = connection.BeginTransaction();
                command.Connection = connection;
                command.Transaction = transaction;

                DataSet dsleave = new DataSet();
                SqlConnection con1 = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);

                if (Request.QueryString["Sf_Code"] != null)
                {
                    DataSet ds_MGR_cd = new DataSet();
                    command.CommandText = " select sf_Name from mas_salesforce  where sf_code='" + MGR_Code + "' ";
                    SqlDataAdapter da_MGR_Cd = new SqlDataAdapter(command);
                    da_MGR_Cd.Fill(ds_MGR_cd);
                    if (ds_MGR_cd.Tables[0].Rows.Count > 0)
                    {
                        MGR_Name = ds_MGR_cd.Tables[0].Rows[0]["Sf_Name"].ToString();
                    }
                }
                string Ex_SNo_Hd = string.Empty;
                DataSet ds_ExTrns_No_Hd = new DataSet();
                command.CommandText = " select Sl_No from Trans_Slm_Coaching_Head  where Trans_Month='" + Trans_Month + "' and Trans_Year='" + Trans_Year + "' and Sf_Code='" + Sf_Code + "' and convert(varchar,Trans_Date,103) ='" + Convert.ToString(Trans_Date) + "'";
                SqlDataAdapter daExTrans = new SqlDataAdapter(command);
                daExTrans.Fill(ds_ExTrns_No_Hd);
                if (ds_ExTrns_No_Hd.Tables[0].Rows.Count > 0)
                {
                    Ex_SNo_Hd = ds_ExTrns_No_Hd.Tables[0].Rows[0]["Sl_No"].ToString();
                }
                if (Ex_SNo_Hd == "")
                {
                    //insert
                    string NewSl_No = string.Empty;
                    DataSet ds_NewSl_No = new DataSet();
                    command.CommandText = " SELECT isnull(max(Sl_No)+1,'1') Sl_No from Trans_Slm_Coaching_Details";
                    SqlDataAdapter daNewSl_No = new SqlDataAdapter(command);
                    daNewSl_No.Fill(ds_NewSl_No);
                    if (ds_NewSl_No.Tables[0].Rows.Count > 0)
                    {
                        NewSl_No = ds_NewSl_No.Tables[0].Rows[0]["Sl_No"].ToString();
                    }
                    string[] ddlSkill = new string[24];
                    ddlSkill[1] = ddlskills1.SelectedValue.ToString();
                    ddlSkill[2] = ddlskills2.SelectedValue.ToString();
                    ddlSkill[3] = ddlskills3.SelectedValue.ToString();
                    ddlSkill[4] = ddlskills4.SelectedValue.ToString();
                    ddlSkill[5] = ddlskills5.SelectedValue.ToString();
                    ddlSkill[6] = ddlskills6.SelectedValue.ToString();
                    ddlSkill[7] = ddlskills7.SelectedValue.ToString();
                    ddlSkill[8] = ddlskills8.SelectedValue.ToString();
                    ddlSkill[9] = ddlskills9.SelectedValue.ToString();
                    ddlSkill[10] = ddlskills10.SelectedValue.ToString();
                    ddlSkill[11] = ddlskills11.SelectedValue.ToString();
                    ddlSkill[12] = ddlskills12.SelectedValue.ToString();
                    ddlSkill[13] = ddlskills13.SelectedValue.ToString();
                    ddlSkill[14] = ddlskills14.SelectedValue.ToString();
                    ddlSkill[15] = ddlskills15.SelectedValue.ToString();
                    ddlSkill[16] = ddlskills16.SelectedValue.ToString();
                    ddlSkill[17] = ddlskills17.SelectedValue.ToString();


                    string[] txtskill = new string[36];
                    txtskill[1] = txtskills1.InnerText.ToString();
                    txtskill[2] = txtskills2.InnerText.ToString();
                    txtskill[3] = txtskills3.InnerText.ToString();
                    txtskill[4] = txtskills4.InnerText.ToString();
                    txtskill[5] = txtskills5.InnerText.ToString();
                    txtskill[6] = txtskills6.InnerText.ToString();
                    txtskill[7] = txtskills7.InnerText.ToString();
                    txtskill[8] = txtskills8.InnerText.ToString();
                    txtskill[9] = txtskills9.InnerText.ToString();
                    txtskill[10] = txtskills10.InnerText.ToString();
                    txtskill[11] = txtskills11.InnerText.ToString();
                    txtskill[12] = txtskills12.InnerText.ToString();
                    txtskill[13] = txtskills13.InnerText.ToString();
                    txtskill[14] = txtskills14.InnerText.ToString();
                    txtskill[15] = txtskills15.InnerText.ToString();
                    txtskill[16] = txtskills16.InnerText.ToString();
                    txtskill[17] = txtskills17.InnerText.ToString();

                    string[] txtskill1 = new string[24];
                    txtskill1[1] = txtskills21.InnerText.ToString();
                    txtskill1[2] = txtskills22.InnerText.ToString();
                    txtskill1[3] = txtskills23.InnerText.ToString();
                    txtskill1[4] = txtskills24.InnerText.ToString();
                    txtskill1[5] = txtskills25.InnerText.ToString();
                    txtskill1[6] = txtskills26.InnerText.ToString();
                    txtskill1[7] = txtskills27.InnerText.ToString();
                    txtskill1[8] = txtskills28.InnerText.ToString();
                    txtskill1[9] = txtskills29.InnerText.ToString();
                    txtskill1[10] = txtskills30.InnerText.ToString();
                    txtskill1[11] = txtskills31.InnerText.ToString();
                    txtskill1[12] = txtskills32.InnerText.ToString();
                    txtskill1[13] = txtskills33.InnerText.ToString();
                    txtskill1[14] = txtskills34.InnerText.ToString();
                    txtskill1[15] = txtskills35.InnerText.ToString();
                    txtskill1[16] = txtskills36.InnerText.ToString();
                    txtskill1[17] = txtskills37.InnerText.ToString();

             

                    AdminSetup DsCoaching = new AdminSetup();

                    string[] Trans_DateSplit = Trans_Date.Split('/');
                    string Dateft = Trans_DateSplit[1] + "-" + Trans_DateSplit[0] + "-" + Trans_DateSplit[2];

                    iReturn = DsCoaching.InsertCoachingHead1(Convert.ToInt32(NewSl_No), Sf_Code, Trans_Month, Trans_Year, Dateft, Division_Code.Replace(",", ""));
                    for (int i = 1; i <= 17; i++)
                    {
                        iReturn = DsCoaching.InsertCoachingDetail1(Convert.ToInt32(NewSl_No), txtskill[i].ToString(), txtskill1[i].ToString(), ddlSkill[i].ToString(), Division_Code.Replace(",", ""));
                    }
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location ='" + Request.Url.AbsoluteUri + "';</script>");
                    clear();
                }
                else
                {
                    string[] ddlSkill = new string[24];
                    ddlSkill[1] = ddlskills1.SelectedValue.ToString();
                    ddlSkill[2] = ddlskills2.SelectedValue.ToString();
                    ddlSkill[3] = ddlskills3.SelectedValue.ToString();
                    ddlSkill[4] = ddlskills4.SelectedValue.ToString();
                    ddlSkill[5] = ddlskills5.SelectedValue.ToString();
                    ddlSkill[6] = ddlskills6.SelectedValue.ToString();
                    ddlSkill[7] = ddlskills7.SelectedValue.ToString();
                    ddlSkill[8] = ddlskills8.SelectedValue.ToString();
                    ddlSkill[9] = ddlskills9.SelectedValue.ToString();
                    ddlSkill[10] = ddlskills10.SelectedValue.ToString();
                    ddlSkill[11] = ddlskills11.SelectedValue.ToString();
                    ddlSkill[12] = ddlskills12.SelectedValue.ToString();
                    ddlSkill[13] = ddlskills13.SelectedValue.ToString();
                    ddlSkill[14] = ddlskills14.SelectedValue.ToString();
                    ddlSkill[15] = ddlskills15.SelectedValue.ToString();
                    ddlSkill[16] = ddlskills16.SelectedValue.ToString();
                    ddlSkill[17] = ddlskills17.SelectedValue.ToString();


                    string[] txtskill = new string[36];
                    txtskill[1] = txtskills1.InnerText.ToString();
                    txtskill[2] = txtskills2.InnerText.ToString();
                    txtskill[3] = txtskills3.InnerText.ToString();
                    txtskill[4] = txtskills4.InnerText.ToString();
                    txtskill[5] = txtskills5.InnerText.ToString();
                    txtskill[6] = txtskills6.InnerText.ToString();
                    txtskill[7] = txtskills7.InnerText.ToString();
                    txtskill[8] = txtskills8.InnerText.ToString();
                    txtskill[9] = txtskills9.InnerText.ToString();
                    txtskill[10] = txtskills10.InnerText.ToString();
                    txtskill[11] = txtskills11.InnerText.ToString();
                    txtskill[12] = txtskills12.InnerText.ToString();
                    txtskill[13] = txtskills13.InnerText.ToString();
                    txtskill[14] = txtskills14.InnerText.ToString();
                    txtskill[15] = txtskills15.InnerText.ToString();
                    txtskill[16] = txtskills16.InnerText.ToString();
                    txtskill[17] = txtskills17.InnerText.ToString();

                    string[] txtskill1 = new string[24];
                    txtskill1[1] = txtskills21.InnerText.ToString();
                    txtskill1[2] = txtskills22.InnerText.ToString();
                    txtskill1[3] = txtskills23.InnerText.ToString();
                    txtskill1[4] = txtskills24.InnerText.ToString();
                    txtskill1[5] = txtskills25.InnerText.ToString();
                    txtskill1[6] = txtskills26.InnerText.ToString();
                    txtskill1[7] = txtskills27.InnerText.ToString();
                    txtskill1[8] = txtskills28.InnerText.ToString();
                    txtskill1[9] = txtskills29.InnerText.ToString();
                    txtskill1[10] = txtskills30.InnerText.ToString();
                    txtskill1[11] = txtskills31.InnerText.ToString();
                    txtskill1[12] = txtskills32.InnerText.ToString();
                    txtskill1[13] = txtskills33.InnerText.ToString();
                    txtskill1[14] = txtskills34.InnerText.ToString();
                    txtskill1[15] = txtskills35.InnerText.ToString();
                    txtskill1[16] = txtskills36.InnerText.ToString();
                    txtskill1[17] = txtskills37.InnerText.ToString();

                    string[] hdnCochingID = new string[24];
                    hdnCochingID[1] = HiddenField1.Value;
                    hdnCochingID[2] = HiddenField2.Value;
                    hdnCochingID[3] = HiddenField3.Value;
                    hdnCochingID[4] = HiddenField4.Value;
                    hdnCochingID[5] = HiddenField5.Value;
                    hdnCochingID[6] = HiddenField6.Value;
                    hdnCochingID[7] = HiddenField7.Value;
                    hdnCochingID[8] = HiddenField8.Value;
                    hdnCochingID[9] = HiddenField9.Value;
                    hdnCochingID[10] = HiddenField10.Value;
                    hdnCochingID[11] = HiddenField11.Value;
                    hdnCochingID[12] = HiddenField12.Value;
                    hdnCochingID[13] = HiddenField13.Value;
                    hdnCochingID[14] = HiddenField14.Value;
                    hdnCochingID[15] = HiddenField15.Value;
                    hdnCochingID[16] = HiddenField16.Value;
                    hdnCochingID[17] = HiddenField17.Value;
                    AdminSetup DsCoachingUpdate = new AdminSetup();
                    for (int i = 1; i <= 17; i++)
                    {
                        iReturn = DsCoachingUpdate.CoachingDetail_Update1(txtskill[i].ToString(),txtskill1[i].ToString(),ddlSkill[i].ToString(), hdnCochingID[i].ToString());
                    }
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');window.location ='" + Request.Url.AbsoluteUri + "';</script>");
                    clear();

                }


            }

        }
        catch (Exception ex)
        {

        }
    }

    protected void btn_go_Click(object sender, EventArgs e)
    {
        if(Sf_Code.Contains("MGR") || Sf_Code.Contains("MR") || Sf_Code.Contains("admin"))
        {
            table2.Visible = true;
            btnsubmit.Visible = true;
            AdminSetup aa = new AdminSetup();
            if (Request.QueryString["Sf_Code"] != null)
            {
                dsAdminSetup = aa.Fillcoach_New2(Sf_Code, Trans_Month, Trans_Year, Trans_Date);
            }
            else
            {
                dsAdminSetup = aa.Fillcoach_New2(ddlFieldForce.SelectedValue, ddlmonth.SelectedValue, ddlyear.SelectedValue, txt_date.Text);
            }
            if(dsAdminSetup.Tables[0].Rows.Count > 0)
            {
                tablenorec.Visible = false;
                DataSet dsAdminSetupDetail = aa.Fillcoach_Detail2(ddlFieldForce.SelectedValue, ddlmonth.SelectedValue, ddlyear.SelectedValue, txt_date.Text);

                txtskills1.InnerText = dsAdminSetupDetail.Tables[0].Rows[0]["Comment"].ToString();
                txtskills2.InnerText = dsAdminSetupDetail.Tables[0].Rows[1]["Comment"].ToString();
                txtskills3.InnerText = dsAdminSetupDetail.Tables[0].Rows[2]["Comment"].ToString();
                txtskills4.InnerText = dsAdminSetupDetail.Tables[0].Rows[3]["Comment"].ToString();
                txtskills5.InnerText = dsAdminSetupDetail.Tables[0].Rows[4]["Comment"].ToString();
                txtskills6.InnerText = dsAdminSetupDetail.Tables[0].Rows[5]["Comment"].ToString();
                txtskills7.InnerText = dsAdminSetupDetail.Tables[0].Rows[6]["Comment"].ToString();
                txtskills8.InnerText = dsAdminSetupDetail.Tables[0].Rows[7]["Comment"].ToString();
                txtskills9.InnerText = dsAdminSetupDetail.Tables[0].Rows[8]["Comment"].ToString();
                txtskills10.InnerText = dsAdminSetupDetail.Tables[0].Rows[9]["Comment"].ToString();
                txtskills11.InnerText = dsAdminSetupDetail.Tables[0].Rows[10]["Comment"].ToString();
                txtskills12.InnerText = dsAdminSetupDetail.Tables[0].Rows[11]["Comment"].ToString();
                txtskills13.InnerText = dsAdminSetupDetail.Tables[0].Rows[12]["Comment"].ToString();
                txtskills14.InnerText = dsAdminSetupDetail.Tables[0].Rows[13]["Comment"].ToString();
                txtskills15.InnerText = dsAdminSetupDetail.Tables[0].Rows[14]["Comment"].ToString();
                txtskills16.InnerText = dsAdminSetupDetail.Tables[0].Rows[15]["Comment"].ToString();
                txtskills17.InnerText = dsAdminSetupDetail.Tables[0].Rows[16]["Comment"].ToString();


                txtskills21.InnerText = dsAdminSetupDetail.Tables[0].Rows[0]["Objective"].ToString();
                txtskills22.InnerText = dsAdminSetupDetail.Tables[0].Rows[1]["Objective"].ToString();
                txtskills23.InnerText = dsAdminSetupDetail.Tables[0].Rows[2]["Objective"].ToString();
                txtskills24.InnerText = dsAdminSetupDetail.Tables[0].Rows[3]["Objective"].ToString();
                txtskills25.InnerText = dsAdminSetupDetail.Tables[0].Rows[4]["Objective"].ToString();
                txtskills26.InnerText = dsAdminSetupDetail.Tables[0].Rows[5]["Objective"].ToString();
                txtskills27.InnerText = dsAdminSetupDetail.Tables[0].Rows[6]["Objective"].ToString();
                txtskills28.InnerText = dsAdminSetupDetail.Tables[0].Rows[7]["Objective"].ToString();
                txtskills29.InnerText = dsAdminSetupDetail.Tables[0].Rows[8]["Objective"].ToString();
                txtskills30.InnerText = dsAdminSetupDetail.Tables[0].Rows[9]["Objective"].ToString();
                txtskills31.InnerText = dsAdminSetupDetail.Tables[0].Rows[10]["Objective"].ToString();
                txtskills32.InnerText = dsAdminSetupDetail.Tables[0].Rows[11]["Objective"].ToString();
                txtskills33.InnerText = dsAdminSetupDetail.Tables[0].Rows[12]["Objective"].ToString();
                txtskills34.InnerText = dsAdminSetupDetail.Tables[0].Rows[13]["Objective"].ToString();
                txtskills35.InnerText = dsAdminSetupDetail.Tables[0].Rows[14]["Objective"].ToString();
                txtskills36.InnerText = dsAdminSetupDetail.Tables[0].Rows[15]["Objective"].ToString();
                txtskills37.InnerText = dsAdminSetupDetail.Tables[0].Rows[16]["Objective"].ToString();

                ddlskills1.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[0]["Score"].ToString();
                ddlskills2.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[1]["Score"].ToString();
                ddlskills3.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[2]["Score"].ToString();
                ddlskills4.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[3]["Score"].ToString();
                ddlskills5.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[4]["Score"].ToString();
                ddlskills6.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[5]["Score"].ToString();
                ddlskills7.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[6]["Score"].ToString();
                ddlskills8.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[7]["Score"].ToString();
                ddlskills9.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[8]["Score"].ToString();
                ddlskills10.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[9]["Score"].ToString();
                ddlskills11.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[10]["Score"].ToString();
                ddlskills12.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[11]["Score"].ToString();
                ddlskills13.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[12]["Score"].ToString();
                ddlskills14.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[13]["Score"].ToString();
                ddlskills15.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[14]["Score"].ToString();
                ddlskills16.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[15]["Score"].ToString();
                ddlskills17.SelectedValue = dsAdminSetupDetail.Tables[0].Rows[16]["Score"].ToString();


                HiddenField1.Value = dsAdminSetupDetail.Tables[0].Rows[0]["Coaching_Id"].ToString();
                HiddenField2.Value = dsAdminSetupDetail.Tables[0].Rows[1]["Coaching_Id"].ToString();
                HiddenField3.Value = dsAdminSetupDetail.Tables[0].Rows[2]["Coaching_Id"].ToString();
                HiddenField4.Value = dsAdminSetupDetail.Tables[0].Rows[3]["Coaching_Id"].ToString();
                HiddenField5.Value = dsAdminSetupDetail.Tables[0].Rows[4]["Coaching_Id"].ToString();
                HiddenField6.Value = dsAdminSetupDetail.Tables[0].Rows[5]["Coaching_Id"].ToString();
                HiddenField7.Value = dsAdminSetupDetail.Tables[0].Rows[6]["Coaching_Id"].ToString();
                HiddenField8.Value = dsAdminSetupDetail.Tables[0].Rows[7]["Coaching_Id"].ToString();
                HiddenField9.Value = dsAdminSetupDetail.Tables[0].Rows[8]["Coaching_Id"].ToString();
                HiddenField10.Value = dsAdminSetupDetail.Tables[0].Rows[9]["Coaching_Id"].ToString();
                HiddenField11.Value = dsAdminSetupDetail.Tables[0].Rows[10]["Coaching_Id"].ToString();
                HiddenField12.Value = dsAdminSetupDetail.Tables[0].Rows[11]["Coaching_Id"].ToString();
                HiddenField13.Value = dsAdminSetupDetail.Tables[0].Rows[12]["Coaching_Id"].ToString();
                HiddenField14.Value = dsAdminSetupDetail.Tables[0].Rows[13]["Coaching_Id"].ToString();
                HiddenField15.Value = dsAdminSetupDetail.Tables[0].Rows[14]["Coaching_Id"].ToString();
                HiddenField16.Value = dsAdminSetupDetail.Tables[0].Rows[15]["Coaching_Id"].ToString();
                HiddenField17.Value = dsAdminSetupDetail.Tables[0].Rows[16]["Coaching_Id"].ToString();               
            }
            else
            {
                txtskills1.InnerText = "";
                txtskills2.InnerText = "";
                txtskills3.InnerText = "";
                txtskills4.InnerText = "";
                txtskills5.InnerText = "";
                txtskills6.InnerText = "";
                txtskills7.InnerText = "";
                txtskills8.InnerText = "";
                txtskills9.InnerText = "";
                txtskills10.InnerText = "";
                txtskills11.InnerText = "";
                txtskills12.InnerText = "";
                txtskills13.InnerText = "";
                txtskills14.InnerText = "";
                txtskills15.InnerText = "";
                txtskills16.InnerText = "";
                txtskills17.InnerText = "";


                txtskills21.InnerText = "";
                txtskills22.InnerText = "";
                txtskills23.InnerText = "";
                txtskills24.InnerText = "";
                txtskills25.InnerText = "";
                txtskills26.InnerText = "";
                txtskills27.InnerText = "";
                txtskills28.InnerText = "";
                txtskills29.InnerText = "";
                txtskills30.InnerText = "";
                txtskills31.InnerText = "";
                txtskills32.InnerText = "";
                txtskills33.InnerText = "";
                txtskills34.InnerText = "";
                txtskills35.InnerText = "";
                txtskills36.InnerText = "";
                txtskills37.InnerText = "";

                ddlskills1.SelectedValue = "1";
                ddlskills2.SelectedValue = "1";
                ddlskills3.SelectedValue = "1";
                ddlskills4.SelectedValue = "1";
                ddlskills5.SelectedValue = "1";
                ddlskills6.SelectedValue = "1";
                ddlskills7.SelectedValue = "1";
                ddlskills8.SelectedValue = "1";
                ddlskills9.SelectedValue = "1";
                ddlskills10.SelectedValue = "1";
                ddlskills11.SelectedValue = "1";
                ddlskills12.SelectedValue = "1";
                ddlskills13.SelectedValue = "1";
                ddlskills14.SelectedValue = "1";
                ddlskills15.SelectedValue = "1";
                ddlskills16.SelectedValue = "1";
                ddlskills17.SelectedValue = "1";

            }
        }
        else
        {
            table2.Visible = false;
            btnsubmit.Visible = false;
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
            dsSalesForce = sf.SalesForceList_MGR(Sf_Code, Division_Code);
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