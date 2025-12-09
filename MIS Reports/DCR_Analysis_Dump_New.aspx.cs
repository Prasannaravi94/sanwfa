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
//using iTextSharp.text;
//using iTextSharp.text.pdf;
//using iTextSharp.text.html;
//using iTextSharp.text.html.simpleparser;
//using iTextSharp.text.xml.simpleparser;
//using iTextSharp.text.xml;
//using iTextSharp.text.io;
using System.IO;
using System.Data.Sql;
using ClosedXML;


public partial class MIS_Reports_DCR_Analysis_Dump_New : System.Web.UI.Page
{

    string div_code = string.Empty;
    DataSet dsSalesForce = null;
    string sf_code = string.Empty;
    string sf_type = string.Empty;
    DataSet dsSalesforce = null;
    DataTable dt = new DataTable();

    protected void Page_Load(object sender, EventArgs e)
    {

        sf_code = Session["sf_code"].ToString();
        sf_type = Session["sf_type"].ToString();

        if (sf_type == "3")
        {
            div_code = Session["div_code"].ToString();
        }
        else
        {
            div_code = Session["div_code"].ToString();
        }
        if (div_code.Contains(','))
        {
            div_code = div_code.Remove(div_code.Length - 1);
        }
        if (!Page.IsPostBack)
        {            
            menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;
            FillMRfor_mr();//DCR_Analys_Dump_all_NEW            
        }

        FillColor();     

    }

    private void FillMRfor_mr()
    {
        SalesForce sf = new SalesForce();
        dsSalesforce = sf.SalesForceListMgrGet(div_code, sf_code);
        if (dsSalesforce.Tables[0].Rows.Count > 0)
        {

            ddlFieldForce.DataValueField = "SF_Code";
            ddlFieldForce.DataTextField = "Sf_Name";
            ddlFieldForce.DataSource = dsSalesforce;
            ddlFieldForce.DataBind();

            ddlSF.DataTextField = "Desig_Color";
            ddlSF.DataValueField = "sf_code";
            ddlSF.DataSource = dsSalesforce;
            ddlSF.DataBind();

        }
        FillColor();
    }

    private void FillColor()
    {
        int j = 0;

        foreach (ListItem ColorItems in ddlSF.Items)
        {
            //ddlFieldForce.Items[j].Selected = true;
            string bcolor = "#" + ColorItems.Text;
            ddlFieldForce.Items[j].Attributes.Add("style", "background-color:" + bcolor);

            j = j + 1;

        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        DateTime from_date = new DateTime();
        from_date = Convert.ToDateTime(txtFromdte.Text);

        DateTime to_date = new DateTime();
        to_date = Convert.ToDateTime(txtTodte.Text);
        string Sproc = string.Empty;

        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        con.Open();
        //SqlCommand cmd = new SqlCommand("DCR_Analys_Dump_all_NEW1", con);
        if(div_code=="13" || div_code=="14" || div_code=="9" || div_code=="7" || div_code=="15" || div_code=="4" || div_code=="63" || div_code=="27")
        {
            Sproc = "DCR_Analys_Dump_all_NEW_Neone";
        }
        else if(div_code=="124")
        {
            Sproc = "DCR_Analys_Dump_Thai";
        }
        else
        {
            Sproc = "DCR_Analys_Dump_all_NEW_Dev";
            
        }
		SqlCommand cmd = new SqlCommand(Sproc, con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Div_Code", div_code);
        cmd.Parameters.AddWithValue("@sf_code", ddlFieldForce.SelectedValue);
        cmd.Parameters.AddWithValue("@from_date", from_date.ToString("MM/dd/yyyy"));
        cmd.Parameters.AddWithValue("@to_date", to_date.ToString("MM/dd/yyyy"));
        
        cmd.CommandTimeout = 8000;
        SqlDataAdapter da = new SqlDataAdapter(cmd);

        DataSet ds = new DataSet();
        SalesForce sf = new SalesForce();
        da.Fill(ds);
        con.Close();
        dt = ds.Tables[0];

        //string attachment = "attachment; filename=DCR_Analysis_Dump.xls";
        //Response.Charset = "";
        //Response.Clear();
        //Response.ClearContent();
        //Response.AddHeader("content-disposition", attachment);
        ////Response.ContentType = "application/vnd.ms-excel";
        //Response.ContentType = "application/text";
        //string tab = "";
        //Response.Write("<table width = '100%' border='1'>");
        //Response.Write("<tr>");
        //foreach (DataColumn dc in dt.Columns)
        //{
        //    Response.Write("<th style='background-color:lightblue'>");
        //    Response.Write(tab + dc.ColumnName);
        //    Response.Write("</th>");
        //    // tab = "\t";
        //}
        ////Response.Write("\n");
        //Response.Write("</tr>");
        //int i;
        //foreach (DataRow dr in dt.Rows)
        //{
        //    tab = "";
        //    Response.Write("<tr>");
        //    for (i = 0; i < dt.Columns.Count; i++)
        //    {
        //        Response.Write("<td>");
        //        Response.Write(tab + dr[i].ToString());
        //        Response.Write("</td>");
        //        //tab = "\t";
        //    }
        //    Response.Write("</tr>");
        //}

        //Response.Buffer = true;
        ////Response.Flush();
        //Response.End();

        ClosedXML.Excel.XLWorkbook wbook = new ClosedXML.Excel.XLWorkbook();
        wbook.Worksheets.Add(dt, "tab1");
        // Prepare the response
        HttpResponse httpResponse = Response;
        httpResponse.Clear();
        httpResponse.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
        //Provide you file name here
        httpResponse.AddHeader("content-disposition", "attachment;filename=\"DCR_Analysis_Dump.xlsx\"");

        // Flush the workbook to the Response.OutputStream
        using (MemoryStream memoryStream = new MemoryStream())
        {
            wbook.SaveAs(memoryStream);
            memoryStream.WriteTo(httpResponse.OutputStream);
            memoryStream.Close();
        }

        httpResponse.End();


    }

    
}