using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Data.SqlClient;
using System.Configuration;
using System.Web;
using System.Web.Services;
using System.Web.Script.Serialization;
using System.Text;

public partial class MasterFiles_ActivityReports_Patient_Information_View : System.Web.UI.Page
{
    string div_code = string.Empty;
    string sf_code = string.Empty;
    DataSet dssf = new DataSet();
    DataSet dsSf = new DataSet();
    DataSet dsSalesForce = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sf_code = Session["sf_code"].ToString();
        
            if (!Page.IsPostBack)
            {
                FillMRManagers();
            }
            

      
    }
    private void FillMRManagers()
    {
        SalesForce sf = new SalesForce();
        //ddlFFType.Visible = false;
        //ddlAlpha.Visible = false;
        DataSet dsmgrsf = new DataSet();
        SalesForce ds = new SalesForce();


        // Check if the manager has a team

        if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3" )
        {
            dsSalesForce = sf.SalesForceList_New_GetMr(div_code, sf_code);
        }
        else if (Session["sf_type"].ToString() == "2" )
        {
            dsSalesForce = sf.Get_Mr_Pat(sf_code);

        }
        else if (Session["sf_type"].ToString() == "1")
        {
           
            dsSalesForce = sf.sp_UserMRLogin_With_Vacant(div_code, sf_code);
        }


        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {


            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();
            ddlFieldForce.Items.Insert(0, new ListItem("--ALL--", ""));

        }
        // FillColor();


    }
    protected void btnBack_Click(object sender, EventArgs e)
    {
        if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
        {
            Server.Transfer("~/BasicMaster.aspx");
        }
        else if (Session["sf_type"].ToString() == "2") // MGR Login
        {
            Server.Transfer("~/MGR_Home.aspx");
        }
        else if (Session["sf_type"].ToString() == "1")
        {
            Server.Transfer("~/Default_MR.aspx");

        }
    }

}