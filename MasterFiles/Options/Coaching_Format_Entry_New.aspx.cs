using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using AjaxControlToolkit;

public partial class MasterFiles_Options_Coaching_Format_Entry_New : System.Web.UI.Page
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
    }
    protected void btnsubmit_Click(object sender, EventArgs e)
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
                command.CommandText = " select Sl_No from Trans_Flm_Coaching_Head  where Trans_Month='" + Trans_Month + "' and Trans_Year='" + Trans_Year + "' and Sf_Code='" + Sf_Code + "' and convert(varchar,Trans_Date,103) ='" + Convert.ToString(Trans_Date) + "'";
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
                    command.CommandText = " SELECT isnull(max(Sl_No)+1,'1') Sl_No from Trans_Flm_Coaching_Head";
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
                    //Array.Clear(ddlSkill, 0, ddlSkill.Length);
                    //string[] txtskill = new string[]
                    //{
                    //    txtskills1.InnerText.ToString(),
                    //    txtskills2.InnerText.ToString(),
                    //    txtskills3.InnerText.ToString(),
                    //    txtskills4.InnerText.ToString(),
                    //    txtskills5.InnerText.ToString(),
                    //    txtskills6.InnerText.ToString(),
                    //    txtskills7.InnerText.ToString(),
                    //    txtskills8.InnerText.ToString(),
                    //    txtskills9.InnerText.ToString(),
                    //    txtskills10.InnerText.ToString(),
                    //    txtskills11.InnerText.ToString(),
                    //    txtskills12.InnerText.ToString(),
                    //};
                    //  string[] txtskill = 
                    //{
                    //      txtskills1.InnerText.ToString(),
                    //      txtskills2.InnerText.ToString(),
                    //      txtskills3.InnerText.ToString(),
                    //      txtskills4.InnerText.ToString(),
                    //      txtskills5.InnerText.ToString(),
                    //      txtskills6.InnerText.ToString(),
                    //      txtskills7.InnerText.ToString(),
                    //      txtskills8.InnerText.ToString(),
                    //      txtskills9.InnerText.ToString(),
                    //      txtskills10.InnerText.ToString(),
                    //      txtskills11.InnerText.ToString(),
                    //      txtskills12.InnerText.ToString(),
                    //};
                    string[] txtskill = new string[24];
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


                    AdminSetup DsCoaching = new AdminSetup();

                    string[] Trans_DateSplit = Trans_Date.Split('/');
                    string Dateft = Trans_DateSplit[1] + "-" + Trans_DateSplit[0] + "-" + Trans_DateSplit[2];
                    //string dateTime =Trans_Date;
                    //var splittedDateTime = dateTime.Split('/');
                    //DateTime myDate = new DateTime(int.Parse(splittedDateTime[1]), int.Parse(splittedDateTime[0]), int.Parse(splittedDateTime[2]));


                    iReturn = DsCoaching.InsertCoachingHead(Convert.ToInt32(NewSl_No), Sf_Code, Trans_Month, Trans_Year, Dateft, Division_Code.Replace(",", ""));
                    for (int i = 1; i <= 12; i++)
                    {
                        iReturn = DsCoaching.InsertCoachingDetail(Convert.ToInt32(NewSl_No), ddlSkill[i].ToString(),txtskill[i].ToString(), Division_Code.Replace(",", ""));
                    }
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location ='" + Request.Url.AbsoluteUri + "';</script>");
                    clear();
                }

                else
                {
                    string[] ddlSkill = new string[36];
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

                    string[] hdnCochingID = new string[36];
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
                    AdminSetup DsCoachingUpdate = new AdminSetup();
                    for (int i = 1; i <= 12; i++)
                    {
                        iReturn = DsCoachingUpdate.CoachingDetail_Update(ddlSkill[i].ToString(), txtskill[i].ToString(), hdnCochingID[i].ToString());
                    }
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');window.location ='" + Request.Url.AbsoluteUri + "';</script>");
                    clear();
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(txtskill[2].InnertText.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(txtskill[3].InnerText.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(txtskill[4].InnerText.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(txtskill[5].InnerText.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(txtskill[6].InnerText.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(txtskill[7].InnerText.ToString());[]
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(txtskill[11].InnerText.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(txtskill[12].InnerText.ToString());

                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(ddlSkill[1].SelectedValue.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(ddlSkill[2].SelectedValue.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(ddlSkill[3].SelectedValue.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(ddlSkill[4].SelectedValue.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(ddlSkill[5].SelectedValue.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(ddlSkill[6].SelectedValue.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(ddlSkill[7].SelectedValue.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(ddlSkill[8].SelectedValue.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(ddlSkill[9].SelectedValue.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(ddlSkill[10].SelectedValue.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(ddlSkill[11].SelectedValue.ToString());
                    //iReturn = DsCoachingUpdate.CoachingDetail_Update(ddlSkill[12].SelectedValue.ToString());

                    //iReturn = DsCoachingUpdate.CoachingDetail1_Update(Updated_Date);
                }

            }
        }

        catch (Exception ex)
        {

        }





    }

    protected void btn_go_Click(object sender, EventArgs e)
    {
        if (Sf_Code.Contains("MGR") || Sf_Code.Contains("MR") || Sf_Code.Contains("admin"))
        {
            table2.Visible = true;
            btnsubmit.Visible = true;
            AdminSetup aa = new AdminSetup();
            if (Request.QueryString["Sf_Code"] != null)
            {
                dsAdminSetup = aa.Fillcoach_New1(Sf_Code, Trans_Month, Trans_Year, Trans_Date);
            }
            else
            {
                dsAdminSetup = aa.Fillcoach_New1(ddlFieldForce.SelectedValue, ddlmonth.SelectedValue, ddlyear.SelectedValue, txt_date.Text);
            }
            if (dsAdminSetup.Tables[0].Rows.Count > 0)
            {
                tablenorec.Visible = false;

                DataSet dsAdminSetupDetail = aa.Fillcoach_Detail(ddlFieldForce.SelectedValue, ddlmonth.SelectedValue, ddlyear.SelectedValue, txt_date.Text);
                ddlskills1.SelectedValue = dsAdminSetupDetail.Tables[0].Rows.Count > 0 ? dsAdminSetupDetail.Tables[0].Rows[0]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills2.SelectedValue = dsAdminSetupDetail.Tables[0].Rows.Count > 1 ? dsAdminSetupDetail.Tables[0].Rows[1]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills3.SelectedValue = dsAdminSetupDetail.Tables[0].Rows.Count > 2 ? dsAdminSetupDetail.Tables[0].Rows[2]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills4.SelectedValue = dsAdminSetupDetail.Tables[0].Rows.Count > 3 ? dsAdminSetupDetail.Tables[0].Rows[3]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills5.SelectedValue = dsAdminSetupDetail.Tables[0].Rows.Count > 4 ? dsAdminSetupDetail.Tables[0].Rows[4]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills6.SelectedValue = dsAdminSetupDetail.Tables[0].Rows.Count > 5 ? dsAdminSetupDetail.Tables[0].Rows[5]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills7.SelectedValue = dsAdminSetupDetail.Tables[0].Rows.Count > 6 ? dsAdminSetupDetail.Tables[0].Rows[6]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills8.SelectedValue = dsAdminSetupDetail.Tables[0].Rows.Count > 7 ? dsAdminSetupDetail.Tables[0].Rows[7]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills9.SelectedValue = dsAdminSetupDetail.Tables[0].Rows.Count > 8 ? dsAdminSetupDetail.Tables[0].Rows[8]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills10.SelectedValue = dsAdminSetupDetail.Tables[0].Rows.Count > 9 ? dsAdminSetupDetail.Tables[0].Rows[9]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills11.SelectedValue = dsAdminSetupDetail.Tables[0].Rows.Count > 10 ? dsAdminSetupDetail.Tables[0].Rows[10]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills12.SelectedValue = dsAdminSetupDetail.Tables[0].Rows.Count > 11 ? dsAdminSetupDetail.Tables[0].Rows[11]["Coaching_Observation_Score"].ToString() : "0";

                txtskills1.InnerText = dsAdminSetupDetail.Tables[0].Rows.Count > 0 ? dsAdminSetupDetail.Tables[0].Rows[0]["Coaching_Wayforward"].ToString() : "";
                txtskills2.InnerText = dsAdminSetupDetail.Tables[0].Rows.Count > 1 ? dsAdminSetupDetail.Tables[0].Rows[1]["Coaching_Wayforward"].ToString() : "";
                txtskills3.InnerText = dsAdminSetupDetail.Tables[0].Rows.Count > 2 ? dsAdminSetupDetail.Tables[0].Rows[2]["Coaching_Wayforward"].ToString() : "";
                txtskills4.InnerText = dsAdminSetupDetail.Tables[0].Rows.Count > 3 ? dsAdminSetupDetail.Tables[0].Rows[3]["Coaching_Wayforward"].ToString() : "";
                txtskills5.InnerText = dsAdminSetupDetail.Tables[0].Rows.Count > 4 ? dsAdminSetupDetail.Tables[0].Rows[4]["Coaching_Wayforward"].ToString() : "";
                txtskills6.InnerText = dsAdminSetupDetail.Tables[0].Rows.Count > 5 ? dsAdminSetupDetail.Tables[0].Rows[5]["Coaching_Wayforward"].ToString() : "";
                txtskills7.InnerText = dsAdminSetupDetail.Tables[0].Rows.Count > 6 ? dsAdminSetupDetail.Tables[0].Rows[6]["Coaching_Wayforward"].ToString() : "";
                txtskills8.InnerText = dsAdminSetupDetail.Tables[0].Rows.Count > 7 ? dsAdminSetupDetail.Tables[0].Rows[7]["Coaching_Wayforward"].ToString() : "";
                txtskills9.InnerText = dsAdminSetupDetail.Tables[0].Rows.Count > 8 ? dsAdminSetupDetail.Tables[0].Rows[8]["Coaching_Wayforward"].ToString() : "";
                txtskills10.InnerText = dsAdminSetupDetail.Tables[0].Rows.Count > 9 ? dsAdminSetupDetail.Tables[0].Rows[9]["Coaching_Wayforward"].ToString() : "";
                txtskills11.InnerText = dsAdminSetupDetail.Tables[0].Rows.Count > 10 ? dsAdminSetupDetail.Tables[0].Rows[10]["Coaching_Wayforward"].ToString() : "";
                txtskills12.InnerText = dsAdminSetupDetail.Tables[0].Rows.Count > 11 ? dsAdminSetupDetail.Tables[0].Rows[11]["Coaching_Wayforward"].ToString() : "";



                HiddenField1.Value = dsAdminSetupDetail.Tables[0].Rows.Count > 0 ? dsAdminSetupDetail.Tables[0].Rows[0]["Coaching_Id"].ToString() : "0";
                HiddenField2.Value = dsAdminSetupDetail.Tables[0].Rows.Count > 1 ? dsAdminSetupDetail.Tables[0].Rows[1]["Coaching_Id"].ToString() : "0";
                HiddenField3.Value = dsAdminSetupDetail.Tables[0].Rows.Count > 2 ? dsAdminSetupDetail.Tables[0].Rows[2]["Coaching_Id"].ToString() : "0";
                HiddenField4.Value = dsAdminSetupDetail.Tables[0].Rows.Count > 3 ? dsAdminSetupDetail.Tables[0].Rows[3]["Coaching_Id"].ToString() : "0";
                HiddenField5.Value = dsAdminSetupDetail.Tables[0].Rows.Count > 4 ? dsAdminSetupDetail.Tables[0].Rows[4]["Coaching_Id"].ToString() : "0";
                HiddenField6.Value = dsAdminSetupDetail.Tables[0].Rows.Count > 5 ? dsAdminSetupDetail.Tables[0].Rows[5]["Coaching_Id"].ToString() : "0";
                HiddenField7.Value = dsAdminSetupDetail.Tables[0].Rows.Count > 6 ? dsAdminSetupDetail.Tables[0].Rows[6]["Coaching_Id"].ToString() : "0";
                HiddenField8.Value = dsAdminSetupDetail.Tables[0].Rows.Count > 7 ? dsAdminSetupDetail.Tables[0].Rows[7]["Coaching_Id"].ToString() : "0";
                HiddenField9.Value = dsAdminSetupDetail.Tables[0].Rows.Count > 8 ? dsAdminSetupDetail.Tables[0].Rows[8]["Coaching_Id"].ToString() : "0";
                HiddenField10.Value = dsAdminSetupDetail.Tables[0].Rows.Count > 9 ? dsAdminSetupDetail.Tables[0].Rows[9]["Coaching_Id"].ToString() : "0";
                HiddenField11.Value = dsAdminSetupDetail.Tables[0].Rows.Count > 10 ? dsAdminSetupDetail.Tables[0].Rows[10]["Coaching_Id"].ToString() : "0";
                HiddenField12.Value = dsAdminSetupDetail.Tables[0].Rows.Count > 11 ? dsAdminSetupDetail.Tables[0].Rows[11]["Coaching_Id"].ToString() : "0";
            }

            else
            {
    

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
        //    // dsSalesForce = sf.get_Coaching_declineCnt(sf_code);
        }
        else
        {
        dsSalesForce = sf.SalesForceList_New(Sf_Code, Division_Code);
        }

        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "Sf_Name";
            ddlFieldForce.DataValueField = "Sf_Code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();
        }
    }

    //protected void btn_go_Click(object sender, EventArgs e)
    //{

    //}
}
