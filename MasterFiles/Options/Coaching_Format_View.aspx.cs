using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using AjaxControlToolkit;

public partial class MasterFiles_Options_Coaching_Format_View : System.Web.UI.Page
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
                //table2.Visible = false;

                FillMRManagers();
                SalesForce sf = new SalesForce();
                DataTable aa = sf.sales_coaching(ddlFieldForce1.SelectedValue.ToString());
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
        //string[] Trans_DateSplit = Trans_Date.Split('/');
        //string Dateft = Trans_DateSplit[1] + "-" + Trans_DateSplit[0] + "-" + Trans_DateSplit[2];
        DataSet dscoach = null;
        AdminSetup ds = new AdminSetup();
        if (Session["Sf_Type"].ToString() == "2")
        {
            string[] Trans_DateSplit = ddlDate.SelectedItem.ToString().Split('/');
            string Dateft = Trans_DateSplit[1] + "-" + Trans_DateSplit[0] + "-" + Trans_DateSplit[2];
            dscoach = ds.ViewCoachingFormat(ddlFieldForce1.SelectedValue, ddlmonth.SelectedValue, ddlyear.SelectedValue, Dateft);
            if (dscoach.Tables[0].Rows.Count > 0)
            {
                table2.Visible = true;
                ddlskills1.SelectedValue = dscoach.Tables[0].Rows.Count > 0 ? dscoach.Tables[0].Rows[0]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills2.SelectedValue = dscoach.Tables[0].Rows.Count > 1 ? dscoach.Tables[0].Rows[1]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills3.SelectedValue = dscoach.Tables[0].Rows.Count > 2 ? dscoach.Tables[0].Rows[2]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills4.SelectedValue = dscoach.Tables[0].Rows.Count > 3 ? dscoach.Tables[0].Rows[3]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills5.SelectedValue = dscoach.Tables[0].Rows.Count > 4 ? dscoach.Tables[0].Rows[4]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills6.SelectedValue = dscoach.Tables[0].Rows.Count > 5 ? dscoach.Tables[0].Rows[5]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills7.SelectedValue = dscoach.Tables[0].Rows.Count > 6 ? dscoach.Tables[0].Rows[6]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills8.SelectedValue = dscoach.Tables[0].Rows.Count > 7 ? dscoach.Tables[0].Rows[7]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills9.SelectedValue = dscoach.Tables[0].Rows.Count > 8 ? dscoach.Tables[0].Rows[8]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills10.SelectedValue = dscoach.Tables[0].Rows.Count > 9 ? dscoach.Tables[0].Rows[9]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills11.SelectedValue = dscoach.Tables[0].Rows.Count > 10 ? dscoach.Tables[0].Rows[10]["Coaching_Observation_Score"].ToString() : "0";
                ddlskills12.SelectedValue = dscoach.Tables[0].Rows.Count > 11 ? dscoach.Tables[0].Rows[11]["Coaching_Observation_Score"].ToString() : "0";

                txtskills1.InnerText = dscoach.Tables[0].Rows.Count > 0 ? dscoach.Tables[0].Rows[0]["Coaching_Wayforward"].ToString() : "";
                txtskills2.InnerText = dscoach.Tables[0].Rows.Count > 1 ? dscoach.Tables[0].Rows[1]["Coaching_Wayforward"].ToString() : "";
                txtskills3.InnerText = dscoach.Tables[0].Rows.Count > 2 ? dscoach.Tables[0].Rows[2]["Coaching_Wayforward"].ToString() : "";
                txtskills4.InnerText = dscoach.Tables[0].Rows.Count > 3 ? dscoach.Tables[0].Rows[3]["Coaching_Wayforward"].ToString() : "";
                txtskills5.InnerText = dscoach.Tables[0].Rows.Count > 4 ? dscoach.Tables[0].Rows[4]["Coaching_Wayforward"].ToString() : "";
                txtskills6.InnerText = dscoach.Tables[0].Rows.Count > 5 ? dscoach.Tables[0].Rows[5]["Coaching_Wayforward"].ToString() : "";
                txtskills7.InnerText = dscoach.Tables[0].Rows.Count > 6 ? dscoach.Tables[0].Rows[6]["Coaching_Wayforward"].ToString() : "";
                txtskills9.InnerText = dscoach.Tables[0].Rows.Count > 7 ? dscoach.Tables[0].Rows[7]["Coaching_Wayforward"].ToString() : "";
                txtskills8.InnerText = dscoach.Tables[0].Rows.Count > 8 ? dscoach.Tables[0].Rows[8]["Coaching_Wayforward"].ToString() : "";
                txtskills10.InnerText = dscoach.Tables[0].Rows.Count > 9 ? dscoach.Tables[0].Rows[9]["Coaching_Wayforward"].ToString() : "";
                txtskills11.InnerText = dscoach.Tables[0].Rows.Count > 10 ? dscoach.Tables[0].Rows[10]["Coaching_Wayforward"].ToString() : "";
                txtskills12.InnerText = dscoach.Tables[0].Rows.Count > 11 ? dscoach.Tables[0].Rows[11]["Coaching_Wayforward"].ToString() : "";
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
            }
            else
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('No Data Found');window.location ='" + Request.Url.AbsoluteUri + "';</script>");
            }
        }




    }

    private void getDate()
    {
        AdminSetup sf_Coach = new AdminSetup();
        DataSet daate = null;
        if(Session["Sf_Type"].ToString() == "2")
        {
            
            daate = sf_Coach.Getcoach_Date_zoom_New1(ddlFieldForce1.SelectedValue,Division_Code,Convert.ToInt32(ddlmonth.SelectedValue), Convert.ToInt32(ddlyear.SelectedValue));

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
            dsSalesForce = sf.SalesForceList_New(Sf_Code, Division_Code);
        }

        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce1.DataTextField = "Sf_Name";
            ddlFieldForce1.DataValueField = "Sf_Code";
            ddlFieldForce1.DataSource = dsSalesForce;
            ddlFieldForce1.DataBind();
        }
    }
    protected void ddlFieldForce_SelectedIndexChanged(object sender, EventArgs e)
    {
        getDate();
    }
}