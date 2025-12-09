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

public partial class MasterFiles_MR_ListedDoctor_Doctor_Service_CRM_Analysis : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);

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
    public static List<FieldForce_Name> GetFieldForceName()
    {
        List<FieldForce_Name> objField = new List<FieldForce_Name>();
        try
        {
            string div_code = HttpContext.Current.Session["div_code"].ToString();
            string sf_code = HttpContext.Current.Session["sf_code"].ToString();

            SalesForce sf = new SalesForce();
            DataSet dsSalesForce = sf.UserList_Hierarchy(div_code, "admin");

            if (dsSalesForce.Tables[0].Rows.Count > 0)
            {
                foreach (DataRow dr in dsSalesForce.Tables[0].Rows)
                {
                    FieldForce_Name objFFDet = new FieldForce_Name();
                    objFFDet.Field_Sf_Code = dr["sf_code"].ToString();
                    objFFDet.Field_Sf_Name = dr["sf_name"].ToString();
                    objField.Add(objFFDet);
                }
            }

        }
        catch (Exception ex)
        {
            throw ex;
        }

        return objField;
    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public static List<Hospital_Detail> GetHospital(string objSfCode)
    {
        List<Hospital_Detail> objStockData = new List<Hospital_Detail>();
        try
        {
            string div_code = HttpContext.Current.Session["div_code"].ToString();
            string sf_code = objSfCode;

            SecSale ss = new SecSale();
            DataSet dsSale = ss.Get_Hospital(sf_code, div_code);
            if (dsSale.Tables[0].Rows.Count > 0)
            {
                foreach (DataRow dr in dsSale.Tables[0].Rows)
                {
                    Hospital_Detail objch = new Hospital_Detail();
                    objch.Hospital_Code = dr["Hospital_Code"].ToString();
                    objch.Hospital_Name = dr["Hospital_Name"].ToString();
                    objStockData.Add(objch);
                }
            }
        }
        catch (Exception ex)
        {
            throw ex;
        }

        return objStockData;
    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public static List<Product_Detail> GetProductDel(string objPrdSf)
    {
        List<Product_Detail> objStockData = new List<Product_Detail>();
        try
        {
            string div_code = HttpContext.Current.Session["div_code"].ToString();
            string sf_code = objPrdSf;

            SecSale ss = new SecSale();
            DataSet dsSale = ss.Get_rpt_Product(sf_code, div_code);
            if (dsSale.Tables[0].Rows.Count > 0)
            {
                foreach (DataRow dr in dsSale.Tables[0].Rows)
                {
                    Product_Detail objch = new Product_Detail();
                    objch.Product_Code = dr["Product_Detail_Code"].ToString();
                    objch.Product_Name = dr["Product_Detail_Name"].ToString();
                    objStockData.Add(objch);
                }
            }
        }
        catch (Exception ex)
        {
            throw ex;
        }

        return objStockData;
    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public static List<Doctor_Detail> GetDoctorList(string objDrLst)
    {
        List<Doctor_Detail> objStockData = new List<Doctor_Detail>();
        try
        {
            string div_code = HttpContext.Current.Session["div_code"].ToString();
            string sf_code = objDrLst;

            SecSale ss = new SecSale();
            DataSet dsSale = ss.Get_rpt_DoctorList(sf_code, div_code);
            if (dsSale.Tables[0].Rows.Count > 0)
            {
                foreach (DataRow dr in dsSale.Tables[0].Rows)
                {
                    Doctor_Detail objch = new Doctor_Detail();
                    objch.ListedDrCode = dr["ListedDrCode"].ToString();
                    objch.ListedDr_Name = dr["ListedDr_Name"].ToString();
                    objStockData.Add(objch);
                }
            }
        }
        catch (Exception ex)
        {
            throw ex;
        }

        return objStockData;
    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public static List<Year_Det> FillYear()
    {
        List<Year_Det> objYearDel = new List<Year_Det>();
        try
        {
            string div_code = HttpContext.Current.Session["div_code"].ToString();
            TourPlan tp = new TourPlan();

            DataSet dsYear = tp.Get_TP_Edit_Year(div_code);

            Year_Det objYear = new Year_Det();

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
    public static List<Chemist_DDL> GetChemist_DDL(string objSfCode)
    {
        List<Chemist_DDL> objChemist = new List<Chemist_DDL>();
        try
        {
            string div_code = HttpContext.Current.Session["div_code"].ToString();
            string sf_code = objSfCode;

            SecSale ss = new SecSale();
            DataSet dsSale = ss.Bind_Chemist_DDL(sf_code, div_code);
            if (dsSale.Tables[0].Rows.Count > 0)
            {
                foreach (DataRow dr in dsSale.Tables[0].Rows)
                {
                    Chemist_DDL objch = new Chemist_DDL();
                    objch.Chemists_Code = dr["Chemists_Code"].ToString();
                    objch.Chemists_Name = dr["Chemists_Name"].ToString();
                    objChemist.Add(objch);
                }
            }
        }
        catch (Exception ex)
        {
            throw ex;
        }

        return objChemist;
    }

}
public class FieldForce_Name
{
    public string Field_Sf_Code { get; set; }
    public string Field_Sf_Name { get; set; }
}
public class Hospital_Detail
{
    public string Hospital_Code { get; set; }
    public string Hospital_Name { get; set; }
}
public class Product_Detail
{
    public string Product_Code { get; set; }
    public string Product_Name { get; set; }
}
public class Doctor_Detail
{
    public string ListedDrCode { get; set; }
    public string ListedDr_Name { get; set; }
}
public class Year_Det
{
    public string Y_Id { get; set; }
    public string Year { get; set; }
}

public class Chemist_DDL
{
    public string Chemists_Code { get; set; }
    public string Chemists_Name { get; set; }
}