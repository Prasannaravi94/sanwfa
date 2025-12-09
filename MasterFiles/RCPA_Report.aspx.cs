using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Bus_EReport;
public partial class MasterFiles_RCPA_Report : System.Web.UI.Page
{
    String SFCode =String.Empty;
    String divisionCode = String.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
        divisionCode = Session["div_code"].ToString();
        SFCode = Session["sf_code"].ToString();
        DivisionCode.Value = divisionCode;
        if (!IsPostBack)
        {
            SetSalesForce();
        }
        
    }

    protected void SetSalesForce()
    {
        RCPA_Report_Model rcpaReportModel = new RCPA_Report_Model();

        DataSet salesFroceData = rcpaReportModel.GetSalesforceList(SFCode,divisionCode);

        SalesForceList.DataTextField = "Sf_Name";
        SalesForceList.DataValueField = "Sf_Code";
        SalesForceList.DataSource = salesFroceData;
        SalesForceList.DataBind();
    }

}