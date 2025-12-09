using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Configuration;
using System.Data.SqlClient;
using System.Text;
using System.Xml;
using System.IO;
using DBase_EReport;

public partial class MasterFiles_Salesforce_MGR_Sub : System.Web.UI.Page
{

    DataSet dsSalesForce = null;
    DataSet dsReport = null;
    string div_code = string.Empty;
    string reporting_to = string.Empty;
    string sf_code = string.Empty;
    string dcr = string.Empty;
    string ReportingMGR = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DateTime DcrDate;
    DateTime NewDCRDate;
    int time;

    protected void Page_Load(object sender, EventArgs e)
    {
        Session["backurl"] = "SalesForceList.aspx";
        div_code = Session["div_code"].ToString();

        if (!Page.IsPostBack)
        {
            FillReporting();
        }

        FillColor();
    }

    private void FillReporting()
    {
        SalesForce sf = new SalesForce();
        dsSalesForce = sf.UserList_Hierarchy(div_code, "admin");
        //dsSalesForce = sf.sp_UserList_MGR_SFC(div_code, "admin");
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFilter.DataTextField = "Sf_Name";
            ddlFilter.DataValueField = "Sf_Code";
            ddlFilter.DataSource = dsSalesForce;
            ddlFilter.DataBind();

            ddlSF.DataTextField = "des_color";
            ddlSF.DataValueField = "sf_code";
            ddlSF.DataSource = dsSalesForce;
            ddlSF.DataBind();
        }

        FillColor();
    }
  
    private void fill_base()
    {
         SalesForce sf = new SalesForce();
         DataSet dsBase = sf.AllFieldforce_MGRSub(div_code,ddlFilter.SelectedValue);
        //dsSalesForce = sf.sp_UserList_MGR_SFC(div_code, "admin");
       if (dsBase.Tables[0].Rows.Count > 0)
        {
            ddlbase.DataTextField = "Sf_Name";
            ddlbase.DataValueField = "Sf_Code";
            ddlbase.DataSource = dsBase;
            ddlbase.DataBind();
        }
        else
        {
           
            ddlbase.DataSource = dsBase;
            ddlbase.DataBind();
        }
    }
    protected void btnSave_Click(object sender, EventArgs e)
    {

        string strQry = string.Empty;
        int iReturn = -1;
        DB_EReporting db = new DB_EReporting();

        strQry = "update mas_salesforce set MGR_Subid='" + ddlbase.SelectedValue + "' where sf_Code='" + ddlFilter.SelectedValue + "'";
        iReturn = db.ExecQry(strQry);

        if (iReturn > 0)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');</script>");
        }

        Label1.Visible = false;
        ddlbase.Visible = false;
        btnSave.Visible = false;
    }

    private void FillColor()
    {
        int j = 0;


        foreach (ListItem ColorItems in ddlSF.Items)
        {
            string bcolor = "#" + ColorItems.Text;
            ddlFilter.Items[j].Attributes.Add("style", "background-color:" + bcolor);
            j = j + 1;

        }
    }
    protected void btnsrch_Click(object sender, EventArgs e)
    {
        Label1.Visible = true;
        ddlbase.Visible = true;
        btnSave.Visible = true;
        fill_base();
    }
}