using System;
using System.Web.UI.HtmlControls;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Windows;
using System.IO;
using System.Data;
using Bus_EReport;
using DBase_EReport;
using System.Data.SqlClient;
public partial class MasterFiles_ActivityReports_rpt_Patient_Information_View : System.Web.UI.Page
{
    string div_code = string.Empty;
    string sf_code = string.Empty;
    string Fdate = string.Empty;    
    string Tdate = string.Empty;
    string strFieledForceName = string.Empty;
    DataTable dtrowClr = new DataTable();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            div_code = Session["div_code"].ToString();
            //sMode = Request.QueryString["cMode"].ToString();
            sf_code = Request.QueryString["sf_code"].ToString();
            Fdate = Request.QueryString["FDate"].ToString();
            Tdate = Request.QueryString["Tdate"].ToString();
            strFieledForceName = Request.QueryString["sf_name"].ToString();
            lblHead.Text = "Patient Information View" + " (Admission Date Between " + Fdate + " and " + Tdate + " )";
            LblForceName.Text = "Field Force Name : " + strFieledForceName;
            GetPatient();
        }
    }

    private void GetPatient()
    {
        SalesForce sf = new SalesForce();
        DCR dcc = new DCR();
        DB_EReporting db = new DB_EReporting();
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        con.Open();
        string sProc_Name = "";

        sProc_Name = "Patient_Info_View_New1";

        //string sqry = "EXEC visit_fixation_Cat " + Convert.ToInt32(div_code) + ",'" + ddlFieldForce.SelectedValue.ToString() + "',"+dtMnYr+"";
        SqlCommand cmd = new SqlCommand(sProc_Name, con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Div_Code", div_code.Trim());
        cmd.Parameters.AddWithValue("@Msf_code", sf_code.Trim());
        cmd.Parameters.AddWithValue("@Fdate", Fdate.Trim());
        cmd.Parameters.AddWithValue("@Tdate", Tdate.Trim());
        cmd.CommandTimeout = 600;
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet dsts = new DataSet();
        da.Fill(dsts);
        con.Close();
        dtrowClr = dsts.Tables[0].Copy();

        grdPatient.DataSource = dsts;
        grdPatient.DataBind();
    }
    protected void OnPageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        div_code = Session["div_code"].ToString();
        //sMode = Request.QueryString["cMode"].ToString();
        sf_code = Request.QueryString["sf_code"].ToString();
        Fdate = Request.QueryString["FDate"].ToString();
        Tdate = Request.QueryString["Tdate"].ToString();
        grdPatient.PageIndex = e.NewPageIndex;
        this.GetPatient();
    }
}