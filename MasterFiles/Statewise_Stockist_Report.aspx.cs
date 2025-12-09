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
public partial class MasterFiles_Statewise_Stockist_Report : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string sf_code = Session["sf_code"].ToString();
        string div_code = Session["div_code"].ToString();

        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;
        }
    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public static List<Year_Detail> FillYear()
    {
        List<Year_Detail> objYearDel = new List<Year_Detail>();
        try
        {
            string div_code = HttpContext.Current.Session["div_code"].ToString();
            TourPlan tp = new TourPlan();

            DataSet dsYear = tp.Get_TP_Edit_Year(div_code);

            Year_Detail objYear = new Year_Detail();

            if (dsYear.Tables[0].Rows.Count > 0)
            {
                //for (int k = Convert.ToInt16(dsYear.Tables[0].Rows[0]["Year"]); k <= DateTime.Now.Year + 1; k++)
                //{
                //    objYear.Year = k.ToString();
                //    objYearDel.Add(objYear);
                //}

                foreach (DataRow dr in dsYear.Tables[0].Rows)
                {
                    objYear.Year = dr["Year"].ToString();
                    objYearDel.Add(objYear);
                }
            }
        }
        catch (Exception ex)
        {
            throw ex;
        }

        return objYearDel;
    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public static List<Stock_Det> GetStockist_List(string objStock)
    {
        string div_code = HttpContext.Current.Session["div_code"].ToString();

        List<Stock_Det> objStockist = new List<Stock_Det>();

        Stock_Det objData = new Stock_Det();
        string[] ArrDet = objStock.Split('^');

        objData.Month = ArrDet[0];
        objData.Year = ArrDet[1];

        SecSale ss = new SecSale();
        DataSet dsStock = ss.Get_Statewise_StockistDet(div_code, objData.Month, objData.Year);

        if (dsStock.Tables[0].Rows.Count > 0)
        {
            foreach (DataRow dr in dsStock.Tables[0].Rows)
            {
                Stock_Det objS = new Stock_Det();
                objS.SNo = dr["R_Id"].ToString();
                objS.StateCode = dr["State_Code"].ToString();
                objS.StateName = dr["State_Name"].ToString();
                objS.AvaStockist = dr["Ava_Stockist"].ToString();
                objS.StockistDone = dr["Stockist_Done"].ToString();
                objS.RemainStock = dr["RemainStock"].ToString();

                objStockist.Add(objS);
            }
        }

        return objStockist;

    }

}

public class Year_Detail
{
    public string Y_Id { get; set; }
    public string Year { get; set; }
}

public class Stock_Det
{
    public string SNo { get; set; }
    public string StateCode { get; set; }
    public string StateName { get; set; }
    public string AvaStockist { get; set; }
    public string StockistDone { get; set; }
    public string RemainStock { get; set; }

    public string Month { get; set; }
    public string Year { get; set; }
}
