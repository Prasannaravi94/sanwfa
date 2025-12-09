using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using AjaxControlToolkit;
public partial class MasterFiles_Options_Coaching_Format_View_RBM_To_AM : System.Web.UI.Page
{
    DataSet dsSalesForce = new DataSet();
    DataSet dsListedDR = null;
    string Sf_Code = string.Empty;
    string Sf_Name = string.Empty;
    string Division_Code = string.Empty;
    string Sf_Type = string.Empty;
    string var = string.Empty;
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
    protected void btn_go_Click(object sender, EventArgs e)
    {
        DataSet dscoach = null;
        AdminSetup ds = new AdminSetup();
        if (Session["Sf_Type"].ToString() == "2")
        {
            string[] Trans_DateSplit = ddlDate.SelectedItem.ToString().Split('/');
            string Dateft = Trans_DateSplit[1] + "-" + Trans_DateSplit[0] + "-" + Trans_DateSplit[2];
            dscoach = ds.ViewCoachingFormat1(ddlFieldForce.SelectedValue, ddlmonth.SelectedValue, ddlyear.SelectedValue, Dateft);
            if (dscoach.Tables[0].Rows.Count > 0)
            {
                table2.Visible = true;
                
                txtskills1.InnerText = dscoach.Tables[0].Rows[0]["Comment"].ToString();
                txtskills2.InnerText = dscoach.Tables[0].Rows[1]["Comment"].ToString();
                txtskills3.InnerText = dscoach.Tables[0].Rows[2]["Comment"].ToString();
                txtskills4.InnerText = dscoach.Tables[0].Rows[3]["Comment"].ToString();
                txtskills5.InnerText = dscoach.Tables[0].Rows[4]["Comment"].ToString();
                txtskills6.InnerText = dscoach.Tables[0].Rows[5]["Comment"].ToString();
                txtskills7.InnerText = dscoach.Tables[0].Rows[6]["Comment"].ToString();
                txtskills9.InnerText = dscoach.Tables[0].Rows[7]["Comment"].ToString();
                txtskills8.InnerText = dscoach.Tables[0].Rows[8]["Comment"].ToString();
                txtskills10.InnerText = dscoach.Tables[0].Rows[9]["Comment"].ToString();
                txtskills11.InnerText = dscoach.Tables[0].Rows[10]["Comment"].ToString();
                txtskills12.InnerText = dscoach.Tables[0].Rows[11]["Comment"].ToString();
                txtskills13.InnerText = dscoach.Tables[0].Rows[12]["Comment"].ToString();
                txtskills14.InnerText = dscoach.Tables[0].Rows[13]["Comment"].ToString();
                txtskills15.InnerText = dscoach.Tables[0].Rows[14]["Comment"].ToString();
                txtskills16.InnerText = dscoach.Tables[0].Rows[15]["Comment"].ToString();
                txtskills17.InnerText = dscoach.Tables[0].Rows[16]["Comment"].ToString();
                txtskills21.InnerText = dscoach.Tables[0].Rows[0]["Objective"].ToString();
                txtskills22.InnerText = dscoach.Tables[0].Rows[1]["Objective"].ToString();
                txtskills23.InnerText = dscoach.Tables[0].Rows[2]["Objective"].ToString();
                txtskills24.InnerText = dscoach.Tables[0].Rows[3]["Objective"].ToString();
                txtskills25.InnerText = dscoach.Tables[0].Rows[4]["Objective"].ToString();
                txtskills26.InnerText = dscoach.Tables[0].Rows[5]["Objective"].ToString();
                txtskills27.InnerText = dscoach.Tables[0].Rows[6]["Objective"].ToString();
                txtskills28.InnerText = dscoach.Tables[0].Rows[7]["Objective"].ToString();
                txtskills29.InnerText = dscoach.Tables[0].Rows[8]["Objective"].ToString();
                txtskills30.InnerText = dscoach.Tables[0].Rows[9]["Objective"].ToString();
                txtskills31.InnerText = dscoach.Tables[0].Rows[10]["Objective"].ToString();
                txtskills32.InnerText = dscoach.Tables[0].Rows[11]["Objective"].ToString();
                txtskills33.InnerText = dscoach.Tables[0].Rows[12]["Objective"].ToString();
                txtskills34.InnerText = dscoach.Tables[0].Rows[13]["Objective"].ToString();
                txtskills35.InnerText = dscoach.Tables[0].Rows[14]["Objective"].ToString();
                txtskills36.InnerText = dscoach.Tables[0].Rows[15]["Objective"].ToString();
                txtskills37.InnerText = dscoach.Tables[0].Rows[16]["Objective"].ToString();


                ddlskills1.SelectedValue = dscoach.Tables[0].Rows[0]["Score"].ToString();
                ddlskills2.SelectedValue = dscoach.Tables[0].Rows[1]["Score"].ToString();
                ddlskills3.SelectedValue = dscoach.Tables[0].Rows[2]["Score"].ToString();
                ddlskills4.SelectedValue = dscoach.Tables[0].Rows[3]["Score"].ToString();
                ddlskills5.SelectedValue = dscoach.Tables[0].Rows[4]["Score"].ToString();
                ddlskills6.SelectedValue = dscoach.Tables[0].Rows[5]["Score"].ToString();
                ddlskills7.SelectedValue = dscoach.Tables[0].Rows[6]["Score"].ToString();
                ddlskills8.SelectedValue = dscoach.Tables[0].Rows[7]["Score"].ToString();
                ddlskills9.SelectedValue = dscoach.Tables[0].Rows[8]["Score"].ToString();
                ddlskills10.SelectedValue = dscoach.Tables[0].Rows[9]["Score"].ToString();
                ddlskills11.SelectedValue = dscoach.Tables[0].Rows[10]["Score"].ToString();
                ddlskills12.SelectedValue = dscoach.Tables[0].Rows[11]["Score"].ToString();
                ddlskills13.SelectedValue = dscoach.Tables[0].Rows[12]["Score"].ToString();
                ddlskills14.SelectedValue = dscoach.Tables[0].Rows[13]["Score"].ToString();
                ddlskills15.SelectedValue = dscoach.Tables[0].Rows[14]["Score"].ToString();
                ddlskills16.SelectedValue = dscoach.Tables[0].Rows[15]["Score"].ToString();
                ddlskills17.SelectedValue = dscoach.Tables[0].Rows[16]["Score"].ToString();


                ddlskills1.Enabled = false;
                ddlskills2.Enabled = false;
                ddlskills3.Enabled = false;
                ddlskills4.Enabled = false;
                ddlskills5.Enabled = false;
                ddlskills6.Enabled = false;
                ddlskills7.Enabled = false;
                ddlskills8.Enabled = false;
                ddlskills9.Enabled = false;
                ddlskills10.Enabled = false;
                ddlskills11.Enabled = false;
                ddlskills12.Enabled = false;
                ddlskills13.Enabled = false;
                ddlskills14.Enabled = false;
                ddlskills15.Enabled = false;
                ddlskills16.Enabled = false;
                ddlskills17.Enabled = false;
            }
        }

    }

    private void getDate()
    {
        AdminSetup sf_Coach = new AdminSetup();
        DataSet daate = null;
        if (Session["Sf_Type"].ToString() == "2")
        {

            daate = sf_Coach.Getcoach_Date_zoom_New2(ddlFieldForce.SelectedValue, Division_Code, Convert.ToInt32(ddlmonth.SelectedValue), Convert.ToInt32(ddlyear.SelectedValue));

            if (daate.Tables[0].Rows.Count > 0)
            {

                //string[] ddlDateSplit = Trans_Date.Split('/');
                //string Dateft = ddlDateSplit[1] + "-" + ddlDateSplit[0] + "-" + ddlDateSplit[2];
                ddlDate.DataTextField = "Trans_Date";
                ddlDate.DataValueField = "Sl_No";
                ddlDate.DataSource = daate;
                ddlDate.DataBind();
            }
            else
            {
                ddlDate.DataTextField = "Trans_Date";
                ddlDate.DataValueField = "Sl_No";
                ddlDate.DataSource = daate;
                ddlDate.DataBind();


                ddlDate.Items.Insert(0, "--No Record--");
            }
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
    protected void ddlFieldForce_SelectedIndexChanged(object sender, EventArgs e)
    {
        getDate();
    }
}