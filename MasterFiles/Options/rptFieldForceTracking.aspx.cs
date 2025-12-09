using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;
using System.Data;
using Bus_EReport;
using Newtonsoft.Json;
using System.Web.Services;
using System.Data.SqlClient;

public partial class MIS_Reports_rptFieldForceTracking : System.Web.UI.Page
{
    #region "Declaration"      
    DataSet dsSalesForce = null;
    string sf_code = string.Empty;
    string div_code = string.Empty;
    string SubDiv = string.Empty;
    string FDates = string.Empty;
    string TDates = string.Empty;
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sf_code = Request.QueryString["SFCode"].ToString();
        FDates = Request.QueryString["FDate"].ToString();
        TDates = Request.QueryString["TDate"].ToString();

        ddlFieldForce.Value = sf_code;
        ddlFDate.Value = FDates;
        ddlTDate.Value = TDates;
        Label1.Text = "Field Force Tracking of From :  " + FDates + " To  " + TDates;
        Label2.Text = "Field Force : " + Request.QueryString["SFName"].ToString();
    }

    [WebMethod(EnableSession = true)]
    public static LatLong[] GetEmployees(string SF_Code, string FDate, string TDate)
    {
        List<LatLong> LL = new List<LatLong>();
        SalesForce sf = new SalesForce();


        DateTime dtsd = DateTime.ParseExact(FDate, "dd/MM/yyyy", null);
        string stD = dtsd.ToString("yyyy-MM-dd");


        DateTime dted = DateTime.ParseExact(TDate, "dd/MM/yyyy", null);
        string etD = dted.ToString("yyyy-MM-dd");

        DataSet dsPro = sf.GetSFTracking(SF_Code, stD, etD);
        foreach (DataRow row in dsPro.Tables[0].Rows)
        {
            LatLong ll = new LatLong();
            ll.sfCode = row["sf_Code"].ToString();
            ll.ROWNUMBER = row["ROWNUMBER"].ToString();
            ll.Lat = row["Lat"].ToString();
            ll.Long = row["Long"].ToString();
            ll.DtTm = Convert.ToDateTime(row["DtTm"]).ToString("dd-MM-yyyy hh:mm:ss tt "); // row["DtTm"].ToString();
			ll.Battery=row["Battery"].ToString();
            ll.chdate = Convert.ToDateTime(row["DtTm"]).ToString("yyyy-MM-dd hh:mm:ss");
            LL.Add(ll);
        }
        return LL.ToArray();
    }

    public class LatLong
    {
        public string sfCode { get; set; }
        public string ROWNUMBER { get; set; }
        public string Lat { get; set; }
        public string Long { get; set; }
        public string Battery { get; set; }
        public string DtTm { get; set; }
        public string chdate { get; set; }
    }
}
