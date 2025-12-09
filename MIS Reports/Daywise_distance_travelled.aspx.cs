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

public partial class MIS_Reports_Daywise_distance_travelled : System.Web.UI.Page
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
        Divcode = Session["div_code"].ToString();
        labelname.Value =  sf_name;
    }
    [WebMethod]
    public static string loaddata()
    {
        DataTable dt = new DataTable();
        DBase_EReport.DB_EReporting dber = new DBase_EReport.DB_EReporting();
        dt = dber.Exec_DataTable(" Select Sf_Code,convert(varchar,Activity_date,23) Activity_date,round((Total_Distance/1000),2)Total_Distance,round((Total_Duration/3600),2)ms,Total_Duration from GPS_FieldForceDistance " +
            " where SF_code = '" + sf_code + "'  and Month(Activity_Date)='" + FMonth + "' and year(Activity_Date)='" + fyr + "' and Division_Code='" + Divcode + "'");
        return JsonConvert.SerializeObject(dt);
    }
}
