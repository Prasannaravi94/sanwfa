using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.Data;
using Bus_EReport;
using System.Configuration;
using System.Data.SqlClient;
using System.Text;
using System.Xml;
using System.IO;
using System.Web.Services;
using System.Web.Script.Services;
using System.Xml.Linq;
using System.Collections;
using Newtonsoft.Json;
using DBase_EReport;
public partial class Manager_MissedCall_view : System.Web.UI.Page
{
    DataSet dsSalesForce = null;
    DataSet dsDivision = null;
    DataSet sf_c = null;
    DataSet dsdiv = null;
    string div_code = string.Empty;
    string sf_code = string.Empty;
    string sf_type = string.Empty;
    DB_EReporting db = new DB_EReporting();
    protected void Page_Load(object sender, EventArgs e)
    {

        div_code = Session["div_code"].ToString();
        sf_code = Session["sf_code"].ToString();
        if (Session["sf_type"].ToString() == "1")
        {
            
        }

        else if (Session["sf_type"].ToString() == "2")
        {
            UserControl_MGR_Menu c1 =
            (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
            Divid.Controls.Add(c1);            
            c1.Title = this.Page.Title;
            c1.FindControl("btnBack").Visible = false;
            ViewState["sf_type"] = "";
            if (!Page.IsPostBack)
            {
                FillMRManagers();
                ddlFieldForce.SelectedValue = sf_code;
            }
        }
        else
        {
            ViewState["sf_type"] = "admin";
            UserControl_MenuUserControl c1 =
            (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
            Divid.Controls.Add(c1);
            c1.FindControl("btnBack").Visible = false;
            c1.Title = this.Page.Title;
            if (!Page.IsPostBack)
            {
                FillMRManagers();
            }
        }
        if (!Page.IsPostBack)
        {
            BindDate();
        }
       
    }

    private void FillMRManagers()
    {

        sf_code = Session["sf_code"].ToString();
        div_code = Session["div_code"].ToString();
        SalesForce sf = new SalesForce();
        DCR dcc = new DCR();
        DB_EReporting db = new DB_EReporting();
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        con.Open();
        SqlCommand cmd = new SqlCommand("[select_mngr_missedcall_setup_vew]", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Div_Code", Convert.ToInt32(div_code));
        cmd.Parameters.AddWithValue("@sf_code", sf_code);
        cmd.CommandTimeout = 150;
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet dsts = new DataSet();
        da.Fill(dsts);
        con.Close();
        if (dsts.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsts;
            ddlFieldForce.DataBind();
            ddlFieldForce.Items.Add("---Select---");
            ddlFieldForce.SelectedItem.Text = "---Select---";
        }
       
    }
    private void BindDate()
    {
        TourPlan tp = new TourPlan();
        DataSet dsTP = new DataSet();

        dsTP = tp.Get_TP_Edit_Year(div_code);
        if (dsTP.Tables[0].Rows.Count > 0)
        {
            for (int k = Convert.ToInt16(dsTP.Tables[0].Rows[0]["Year"]); k <= DateTime.Now.Year + 1; k++)
            {
                ddlfYear.Items.Add(k.ToString());
                ddltyear.Items.Add(k.ToString());
            }
            ddlfYear.Text = DateTime.Now.Year.ToString();
            ddlfMonth.SelectedValue = DateTime.Now.Month.ToString();

            ddltyear.Text = DateTime.Now.Year.ToString();
            ddltmonth.SelectedValue = DateTime.Now.Month.ToString();
        }
    }
   
    protected void btnSave_Click(object sender, EventArgs e)
    {

    }
    //protected void btnSubmit_Click(object sender, EventArgs e)
    //{
    //    string sURL = "";

    //    sURL = "Mngr_MissedCall_Manager_1_old.aspx?sf_code=" + ddlFieldForce.SelectedValue.ToString() +
    //           "&Frm_Month=" + ddlfMonth.SelectedValue.ToString() +
    //           "&Frm_year=" + ddlfYear.SelectedValue.ToString() +
    //            "&To_Month =" + ddlfMonth.SelectedValue.ToString() +
    //           "&To_year=" + ddlfYear.SelectedValue.ToString() +
    //           //"&sf_name=" + ddlFieldForce.SelectedItem.Text.ToString() +
    //           "&sf_name=" + ddlFieldForce.SelectedItem.Text.ToString() + "";        
    //    string newWin = "window.open('" + sURL + "',null,'resizable=yes,toolbar=no,scrollbars=yes,menubar=no,status=no,width=500,height=600,left=0,top=0');";
    //    ClientScript.RegisterStartupScript(this.GetType(), "pop", newWin, true);
    //}
    protected void ddlFFType_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
}