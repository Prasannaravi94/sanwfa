using DBase_EReport;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;


public partial class MasterFiles_Auto_distance_process : System.Web.UI.Page
{
    string divcode = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Session["div_code"].ToString();
    }
    [WebMethod]
    public static string loadff (string divcode)
    {
        DataSet dts = new DataSet();
        DB_EReporting dber = new DB_EReporting();
        dts = dber.Exec_DataSet("EXEC Hirarchy_User_Latest '" + divcode + "', 'admin'");
        return JsonConvert.SerializeObject(dts.Tables[0]);
    }
    [WebMethod]
    public static string processit(string sfcode,string prodate,string reason)
    {
        DataSet dts = new DataSet();
        DB_EReporting dber = new DB_EReporting();
        dts = dber.Exec_DataSet("exec AutoDistanceNB_Reprocessing '"+ sfcode + "','"+ prodate + "','"+ reason + "'");
        return JsonConvert.SerializeObject(dts.Tables[0]);
    }

} 