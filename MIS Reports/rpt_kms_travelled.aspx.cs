using Newtonsoft.Json;
using Newtonsoft.Json.Serialization;
using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class MIS_Reports_rpt_kms_travelled : System.Web.UI.Page
{
    static string Divcode = string.Empty;
    static string sf_code = string.Empty;
    static string FMonth = string.Empty;
    static string fyr = string.Empty;
    static string sf_name = string.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
        sf_code = Request.QueryString["sf_code"].ToString();
        FMonth = Request.QueryString["FMonth"].ToString();
        fyr = Request.QueryString["Fyear"].ToString();
        sf_name = Request.QueryString["sf_name"].ToString();
        Divcode= Session["div_code"].ToString();
        labelname.Value = "Km Report For "+ sf_name;
    }
    [WebMethod]
    public static string loaddata()
    {
        DataTable dt = new DataTable();
        DBase_EReport.DB_EReporting dber = new DBase_EReport.DB_EReporting();
        dt = dber.Exec_DataTable("Exec rpt_kms_traveled '"+ Divcode + "','"+ sf_code + "','"+ FMonth + "','"+ fyr + "'");
        return JsonConvert.SerializeObject(dt);
    }
}