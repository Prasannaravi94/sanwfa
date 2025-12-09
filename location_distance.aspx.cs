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

public partial class location_distance : System.Web.UI.Page
{
    string divcode = string.Empty;
    //public static string trtyString = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Convert.ToString(Session["div_code"]);
        //trtyString = loadtrackype();

    }
    protected string loadtrackype()
    {
        DataSet dts1 = new DataSet();
        string[] trty = { "C-IN", "C-OUT", "DP", "L", "S", "H" };
        DB_EReporting dber = new DB_EReporting();
        dts1 = dber.Exec_DataSet("Select CustSrtNd,ChmSrtNd,UnlistSrtNd,CipSrtNd,* from access_master Where division_code = " + divcode + "");
        DataTable dt = dts1.Tables[0];
        if (dt.Rows.Count > 0)
        {
            string[] cust;
            string[] chemis;
            string[] unlis;
            string[] cipper;
            if (Convert.ToInt32(dt.Rows[0]["CustSrtNd"]) == 0)
            { cust = new string[] { "DR-IN", "DR-OUT" }; }
            else { cust = new string[] { "D" }; }
            trty = trty.Concat(cust).ToArray();

            if (Convert.ToInt32(dt.Rows[0]["ChmSrtNd"]) == 0)
            { chemis = new string[] { "CH-IN", "CH-OUT" }; }
            else { chemis = new string[] { "C" }; }
            trty = trty.Concat(chemis).ToArray();

            if (Convert.ToInt32(dt.Rows[0]["UnlistSrtNd"]) == 0)
            { unlis = new string[] { "UN-IN", "UN-OUT" }; }
            else { unlis = new string[] { "U" }; }
            trty = trty.Concat(unlis).ToArray();

            if (Convert.ToInt32(dt.Rows[0]["CipSrtNd"]) == 0)
            { cipper = new string[] { "CI-IN", "CI-OUT" }; }
            else { cipper = new string[] { "CI" }; }
            trty = trty.Concat(cipper).ToArray();
        }

        string trtyString = string.Join(",", trty.Select(t => "'" + t + "'"));
        return trtyString;
    }


    [WebMethod]
    public static string loadff(string divcode)
    {
        DataSet dts = new DataSet();
        DB_EReporting dber = new DB_EReporting();
        dts = dber.Exec_DataSet("Select Sf_Code,Sf_Name +'_'+sf_Designation_Short_Name+'_'+Sf_HQ sf_name from mas_Salesforce where Division_code like '%" + divcode + "%' and SF_Status=0");
        return JsonConvert.SerializeObject(dts.Tables[0]);
    }
    [WebMethod]
    public static string getdeta(string divcode, string sfcode, string date)
    {
        DataSet dts = new DataSet();
        DataSet dts1 = new DataSet();
        string[] trty = { "C-IN", "C-OUT", "DP", "L", "S", "H" };
        DB_EReporting dber = new DB_EReporting();
        dts1 = dber.Exec_DataSet("Select isnull(CustSrtNd,1)CustSrtNd,isnull(ChmSrtNd,1)ChmSrtNd,isnull(UnlistSrtNd,1)UnlistSrtNd,CipSrtNd,* from access_master Where division_code=" + divcode + "");
        DataTable dt = dts1.Tables[0];
        if (dt.Rows.Count > 0)
        {
            string[] cust;
            string[] chemis;
            string[] unlis;
            string[] cipper;
            if (Convert.ToInt32(dt.Rows[0]["CustSrtNd"]) == 0)
            { cust = new string[] { "DR-IN", "DR-OUT" }; }
            else { cust = new string[] { "D" }; }
            trty = trty.Concat(cust).ToArray();

            if (Convert.ToInt32(dt.Rows[0]["ChmSrtNd"]) == 0)
            { chemis = new string[] { "CH-IN", "CH-OUT" }; }
            else { chemis = new string[] { "C" }; }
            trty = trty.Concat(chemis).ToArray();

            if (Convert.ToInt32(dt.Rows[0]["UnlistSrtNd"]) == 0)
            { unlis = new string[] { "UN-IN", "UN-OUT" }; }
            else { unlis = new string[] { "U" }; }
            trty = trty.Concat(unlis).ToArray();

            if (Convert.ToInt32(dt.Rows[0]["CipSrtNd"]) == 0)
            { cipper = new string[] { "CI-IN", "CI-OUT" }; }
            else { cipper = new string[] { "CI" }; }
            trty = trty.Concat(cipper).ToArray();
        }

        string trtyString = string.Join(",", trty.Select(t => "'" + t + "'"));

        dts = dber.Exec_DataSet("Select Distinct tpt.SF_code,Emp_Id,convert(varchar, tpt.DtTm, 8)DtTm,Lat,lon,Addr,Dcrcall_name,Track_type,isnull(Response_Data,'')Response_Data,isnull(Total_Distance,'')Total_Distance from sf_tbTrackLoction tpt  " +
                                "left join GPS_FieldForceDistance gps on tpt.SF_code = gps.SF_Code and convert(date,tpt.DtTm)=convert(date,gps.Activity_Date)  " +
                                //"where tpt.SF_code = '"+ sfcode + "'  and convert(date,tpt.DtTm)='"+ date + "' and Track_type in ('C-IN','C-OUT','DP','DR-IN','CH-IN','S','UN-IN','L','H','CI-IN')  order by DtTm  ");
                                "where tpt.SF_code = '" + sfcode + "'  and convert(date,tpt.DtTm)='" + date + "' and Track_type in (" + trtyString + ")  order by DtTm  ");
        return JsonConvert.SerializeObject(dts.Tables[0]);
    }
}