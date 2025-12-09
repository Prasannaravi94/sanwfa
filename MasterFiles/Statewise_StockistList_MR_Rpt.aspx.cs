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

public partial class MasterFiles_Statewise_StockistList_MR_Rpt : System.Web.UI.Page
{


    protected void Page_Load(object sender, EventArgs e)
    {
        string sf_code = Session["sf_code"].ToString();
        string div_code = Session["div_code"].ToString();

        if (!Page.IsPostBack)
        {
            //menu1.Title = this.Page.Title;
            //menu1.FindControl("btnBack").Visible = false;
        }
    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public static List<Stockist_List> Get_Statewise_Stockist_MRDet(string objStock)
    {
        string div_code = HttpContext.Current.Session["div_code"].ToString();

        List<Stockist_List> objStockist = new List<Stockist_List>();

        Stockist_List objData = new Stockist_List();
        string[] ArrDet = objStock.Split('^');

        objData.Month = ArrDet[0];
        objData.Year = ArrDet[1];
        objData.StateCode = ArrDet[2];
        //objData.StateName = ArrDet[3];

        SecSale ss = new SecSale();
        DataSet dsStock = ss.Get_Statewise_Stock_MR_Det(div_code, objData.StateCode, objData.Month, objData.Year);

        if (dsStock.Tables[0].Rows.Count > 0)
        {
            foreach (DataRow dr in dsStock.Tables[0].Rows)
            {
                Stockist_List objS = new Stockist_List();
                // objS.SNo = dr["S_Id"].ToString();
                objS.StockName = dr["Stockist_Name"].ToString();
                objS.HqName = dr["Territory"].ToString();
                objS.SfCode = dr["MR_Name"].ToString();
                objS.StateName = dr["State"].ToString();
                objStockist.Add(objS);
            }
        }

        return objStockist;

    }

}
public class Stockist_List
{
    public string SNo { get; set; }
    public string StateCode { get; set; }
    public string StateName { get; set; }
    public string StockName { get; set; }
    public string StockistDone { get; set; }
    public string SfCode { get; set; }
    public string HqName { get; set; }
    public string Month { get; set; }
    public string Year { get; set; }
}

