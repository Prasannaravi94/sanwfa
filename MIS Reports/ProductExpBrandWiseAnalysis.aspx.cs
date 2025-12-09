using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Drawing.Imaging;
using DBase_EReport;
using System.Net;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;
using System.Web.Services;
using System.Text;
using iTextSharp.text;
using iTextSharp.text.pdf;
using iTextSharp.text.html;
using iTextSharp.text.html.simpleparser;
using iTextSharp.text.xml.simpleparser;
using iTextSharp.text.xml;
using iTextSharp.text.io;
using System.IO;
using System.Data.Sql;
public partial class MIS_Reports_ProductExpBrandWiseAnalysis : System.Web.UI.Page
{
    DataSet dsSalesForce = null;
    DataSet dsDivision = null;
    DataSet dsdiv = null;
    string div_code = string.Empty;
    string sf_code = string.Empty;
    string sf_type = string.Empty;
    DataTable dt = new DataTable();
    protected void Page_Load(object sender, EventArgs e)
    {

        sf_code = Session["sf_code"].ToString();
        if (!Page.IsPostBack)
        {

            if (Session["sf_type"].ToString() == "2")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MGR_Menu c1 =
               (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
                FillColor();
                FillMRManagers();
                BindDate();
                FillColor();
                FillMRManagers1();

            }
            else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                div_code = Session["div_code"].ToString();
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                UserControl_MenuUserControl c1 =
               (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

                FillColor();
                FillMRManagers();
                BindDate();
            }
        }
        else
        {
            if (Session["sf_type"].ToString() == "2")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MGR_Menu c1 =
               (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                //c1.FindControl("btnBack").Visible = false;

            }
            else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                //div_code = Session["division_code"].ToString();
                div_code = Session["div_code"].ToString();
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                UserControl_MenuUserControl c1 =
               (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

            }
        }
        FillColor();

    }
    private void FillMRManagers()
    {
        SalesForce sf = new SalesForce();
        dsSalesForce = sf.UserList_Hierarchy(div_code, "admin");
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            //dsSalesForce.Tables[0].Rows[1].Delete();
            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();

            ddlSF.DataTextField = "des_color";
            ddlSF.DataValueField = "sf_code";
            ddlSF.DataSource = dsSalesForce;
            ddlSF.DataBind();

        }

        FillColor();
    }
    private void FillColor()
    {
        int j = 0;


        foreach (System.Web.UI.WebControls.ListItem ColorItems in ddlSF.Items)
        {
            string bcolor = "#" + ColorItems.Text;
            ddlFieldForce.Items[j].Attributes.Add("style", "background-color:" + bcolor);
            j = j + 1;

        }
    }
    private void FillMRManagers1()
    {
        SalesForce sf = new SalesForce();

        dsSalesForce = sf.SalesForceListMgrGet_MgrOnly(div_code, sf_code);
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();

            ddlSF.DataTextField = "des_color";
            ddlSF.DataValueField = "sf_code";
            ddlSF.DataSource = dsSalesForce;
            ddlSF.DataBind();
        }
        FillColor();


    }
    private void BindDate()
    {
        TourPlan tp = new TourPlan();
        DataSet dsTP = new DataSet();

        dsTP = tp.Get_TP_Edit_Year(div_code);
        if (dsTP.Tables[0].Rows.Count > 0)
        {
            for (int k = Convert.ToInt16(dsTP.Tables[0].Rows[0]["Year"]); k <= DateTime.Now.Year + 1; k++)
            {
                ddlToYear.Items.Add(k.ToString());

            }

            ddlToYear.Text = DateTime.Now.Year.ToString();

            ddlToMonth.SelectedValue = DateTime.Now.Month.ToString();

        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        //string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        //SqlConnection con = new SqlConnection(strConn);
        //con.Open();

        //SqlCommand cmd = new SqlCommand("Product_Exposure_Analysis_wmic_test", con);//with string agged for product sesc issue corrected
        //cmd.CommandType = CommandType.StoredProcedure;
        //cmd.Parameters.AddWithValue("@divcode", div_code);
        //cmd.Parameters.AddWithValue("@sfcode", ddlFieldForce.SelectedValue);
        //cmd.Parameters.AddWithValue("@month", Convert.ToInt32(ddlToMonth.SelectedValue));
        //cmd.Parameters.AddWithValue("@year", Convert.ToInt32(ddlToYear.SelectedValue));

        //cmd.CommandTimeout = 8000;
        //SqlDataAdapter da = new SqlDataAdapter(cmd);

        //DataSet ds = new DataSet();
        //SalesForce sf = new SalesForce();
        //da.Fill(ds);
        //ds.Tables[0].Columns.Remove("Fieldforce Code");
        //ds.Tables[0].Columns.Remove("starttime");
        //ds.Tables[0].Columns.Remove("endtime");

        //con.Close();
        //dt = ds.Tables[0];

        ////Developed by JASMINE
        //ClosedXML.Excel.XLWorkbook wbook = new ClosedXML.Excel.XLWorkbook();
        ////  wbook.Worksheets.Add(dt, "Chemist");

        //var ws = wbook.Worksheets.Add(dt, "Product Brandwise Exposure");

        //HttpResponse httpResponse = Response;
        //httpResponse.Clear();
        //httpResponse.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
        ////Provide you file name here
        //httpResponse.AddHeader("content-disposition", "attachment;filename=\"Product-Brandwise.xlsx\"");

        //// Flush the workbook to the Response.OutputStream
        //using (MemoryStream memoryStream = new MemoryStream())
        //{
        //    wbook.SaveAs(memoryStream);
        //    memoryStream.WriteTo(httpResponse.OutputStream);
        //    memoryStream.Close();
        //}
        //httpResponse.Flush();
        //HttpContext.Current.ApplicationInstance.CompleteRequest();

        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        con.Open();
        SqlCommand cmd = new SqlCommand("Product_Exposure_Analysis_wmic_test", con);//with string agged for product sesc issue corrected
        cmd.CommandType = CommandType.StoredProcedure; cmd.CommandTimeout = 8000;
        cmd.Parameters.AddWithValue("@divcode", div_code); SqlDataAdapter da = new SqlDataAdapter(cmd);
        cmd.Parameters.AddWithValue("@sfcode", ddlFieldForce.SelectedValue);
        cmd.Parameters.AddWithValue("@month", Convert.ToInt32(ddlToMonth.SelectedValue)); 
        cmd.Parameters.AddWithValue("@year", Convert.ToInt32(ddlToYear.SelectedValue)); 
        DataSet ds = new DataSet();
        SalesForce sf = new SalesForce();
        da.Fill(ds);
        //ds.Tables[0].Columns.Remove("DOJ");
        dt = ds.Tables[0];
        con.Close();
        int countRow = dt.Rows.Count;
        int countCol = dt.Columns.Count;

        string attachment = "attachment; filename=Product - Brandwise.xls";
        Response.Charset = "";
        Response.Clear();
        Response.ClearContent();
        Response.AddHeader("content-disposition", attachment);
        //Response.ContentType = "application/vnd.ms-excel";
        Response.ContentType = "application/text";
        string tab = "";
        Response.Write("<table width = '100%' border='1'>");
        Response.Write("<tr>");
        foreach (DataColumn dc in dt.Columns)
        {
            Response.Write("<th style='background-color:lightblue'>");
            Response.Write(tab + dc.ColumnName);
            Response.Write("</th>");
            // tab = "\t";
        }
        //Response.Write("\n");
        Response.Write("</tr>");
        int i;
        foreach (DataRow dr in dt.Rows)
        {
            tab = "";
            Response.Write("<tr>");
            for (i = 0; i < dt.Columns.Count; i++)
            {
                Response.Write("<td>");
                Response.Write(tab + dr[i].ToString());
                Response.Write("</td>");
                //tab = "\t";
            }
            Response.Write("</tr>");
        }

        Response.Buffer = true;
        //Response.Flush();
        Response.End();

    }
}