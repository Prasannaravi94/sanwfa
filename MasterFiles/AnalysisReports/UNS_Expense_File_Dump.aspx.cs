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
using DBase_EReport;
using ClosedXML;
public partial class MasterFiles_AnalysisReports_UNS_Expense_File_Dump : System.Web.UI.Page
{
    DataSet dsSalesForce = null;
    DataSet dsDivision = null;
    DataSet dsdiv = null;
    string div_code = string.Empty;
    string sf_code = string.Empty;
    string sf_type = string.Empty;
    DataTable dt = new DataTable();
    string strQry = string.Empty;
    DB_EReporting db_ER = new DB_EReporting();
    DataSet dsDes = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        sf_code = Session["sf_code"].ToString();
        if (!Page.IsPostBack)
        {

            if (Session["sf_type"].ToString() == "2")
            {
                div_code = Session["div_code"].ToString();
               // UserControl_MGR_Menu c1 =
               //(UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                //Divid.Controls.Add(c1);
                //c1.Title = Page.Title;
                //c1.FindControl("btnBack").Visible = false;

                //FillColor();
                // FillMRManagers1();
                BindDate();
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
                //c1.Title = Page.Title;
                //c1.FindControl("btnBack").Visible = false;

                
                BindDate();
            }
        }
        else
        {
            if (Session["sf_type"].ToString() == "2")
            {
                div_code = Session["div_code"].ToString();
               // UserControl_MGR_Menu c1 =
               //(UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                //Divid.Controls.Add(c1);
                //c1.Title = Page.Title;
                //c1.FindControl("btnBack").Visible = false;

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
                //c1.Title = Page.Title;
                //c1.FindControl("btnBack").Visible = false;

            }
        }
       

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
                ddlFrmYear.Items.Add(k.ToString());

            }

            ddlFrmYear.Text = DateTime.Now.Year.ToString();

            ddlFrmMonth.SelectedValue = DateTime.Now.Month.ToString();

        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        con.Open();
        SqlCommand cmd = new SqlCommand("Uns_Expense_file_download", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@div", div_code);
        cmd.Parameters.AddWithValue("@mnth", ddlFrmMonth.SelectedValue);
        cmd.Parameters.AddWithValue("@yr", ddlFrmYear.SelectedValue);
        //cmd.Parameters.AddWithValue("@Self", 1);
        //
        //string sDate = "";
        //if (ddlFrmMonth.SelectedValue == "12")
        //    sDate = "01-01-" + (Convert.ToInt32(ddlFrmYear.SelectedValue) + 1).ToString();
        //else
        //    sDate = (Convert.ToInt32(ddlFrmMonth.SelectedValue) + 1).ToString() + "-01-" + ddlFrmYear.SelectedValue;
        ////
        //if (sDate.Substring(0, 2).Contains("-"))
        //    sDate = "0" + sDate;
        ////
        //cmd.Parameters.AddWithValue("@cDate", sDate);
        cmd.CommandTimeout = 8000;
        SqlDataAdapter da = new SqlDataAdapter(cmd);

        DataSet ds = new DataSet();
        SalesForce sf = new SalesForce();
        da.Fill(ds);
     
        con.Close();
        dt = ds.Tables[0];
        ClosedXML.Excel.XLWorkbook wbook = new ClosedXML.Excel.XLWorkbook();
        wbook.Worksheets.Add(dt, "Expense");
        // Prepare the response
        HttpResponse httpResponse = Response;
        httpResponse.Clear();
        httpResponse.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
        //Provide you file name here
        httpResponse.AddHeader("content-disposition", "attachment;filename=\"Dump.xlsx\"");

        // Flush the workbook to the Response.OutputStream
        using (MemoryStream memoryStream = new MemoryStream())
        {
            wbook.SaveAs(memoryStream);
            memoryStream.WriteTo(httpResponse.OutputStream);
            memoryStream.Close();
        }

        httpResponse.End();

    }
    //protected void btnSubmit_Click(object sender, EventArgs e)
    //{
    //    string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
    //    SqlConnection con = new SqlConnection(strConn);
    //    con.Open();
    //    SqlCommand cmd = new SqlCommand("Uns_Expense_file_download", con);
    //    cmd.CommandType = CommandType.StoredProcedure;
    //    cmd.Parameters.AddWithValue("@div", div_code);
    //    cmd.Parameters.AddWithValue("@mnth", ddlFrmMonth.SelectedValue);
    //    cmd.Parameters.AddWithValue("@yr", ddlFrmYear.SelectedValue);

    //    cmd.CommandTimeout = 8000;
    //    SqlDataAdapter da = new SqlDataAdapter(cmd);

    //    DataSet ds = new DataSet();
    //    SalesForce sf = new SalesForce();
    //    da.Fill(ds);

    //    ClosedXML.Excel.XLWorkbook wbook = new ClosedXML.Excel.XLWorkbook();
    //    wbook.Worksheets.Add(dt, "tab1");
    //    // Prepare the response
    //    HttpResponse httpResponse = Response;
    //    httpResponse.Clear();
    //    httpResponse.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
    //    //Provide you file name here
    //    httpResponse.AddHeader("content-disposition", "attachment;filename=\"Dump.xlsx\"");

    //    // Flush the workbook to the Response.OutputStream
    //    using (MemoryStream memoryStream = new MemoryStream())
    //    {
    //        wbook.SaveAs(memoryStream);
    //        memoryStream.WriteTo(httpResponse.OutputStream);
    //        memoryStream.Close();
    //    }

    //    httpResponse.End();
    //}


}