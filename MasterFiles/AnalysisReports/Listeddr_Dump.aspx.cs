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
public partial class MasterFiles_AnalysisReports_Listeddr_Dump : System.Web.UI.Page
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
        div_code = Session["div_code"].ToString();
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
                c1.FindControl("btnBack").Visible = false;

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

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        con.Open();
        string sql = "";
        if (ddlmode.SelectedValue == "1")
        {
            if (div_code == "29")
            {
                //sql = "Listeddr_Dump__Aster_testing";
                sql = "Listeddr_Dump__Aster_testing_Level";
            }

            else if(div_code=="124")
            {
                sql = "Listeddr_Dump_testin_level_1_Workingdays_thai";
            }
            else
            {
                //sql = "Listeddr_Dump_testin";
                //sql = "Listeddr_Dump_testin_level_1";
                sql = "Listeddr_Dump_testin_level_1_Workingdays";
                
            }
        }
        else if (ddlmode.SelectedValue == "2")
        {
            //sql = "Ambulance_Dump";
            sql = "Ambulance_Dump_level";
        }
        else if (ddlmode.SelectedValue == "3")
        {
            //sql = "OthCustmr_Dump";
            sql = "OthCustmr_Dump_level";
        }
        else{
            //sql = "Unlstddr_Dump";
            sql = "Unlstddr_Dump_level";
        }
        SqlCommand cmd = new SqlCommand(sql, con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Div_Code", div_code);
        cmd.Parameters.AddWithValue("@Msf_code", ddlFieldForce.SelectedValue);
        cmd.CommandTimeout = 8000;
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        SalesForce sf = new SalesForce();
        da.Fill(ds);
        if (ddlmode.SelectedValue == "1")
        {
            //ds.Tables[0].Columns.Remove("ListedDrCode");
            ds.Tables[0].Columns.Remove("Sf_Code");
        }
        else if(ddlmode.SelectedValue=="2")
        {
            ds.Tables[0].Columns.Remove("Ambulance_Code");
            ds.Tables[0].Columns.Remove("Sf_Code");
        }
        else if(ddlmode.SelectedValue=="3")
        {
            ds.Tables[0].Columns.Remove("Others_Code");
            ds.Tables[0].Columns.Remove("Sf_Code");
        }
        else if (ddlmode.SelectedValue == "4")
        {
            ds.Tables[0].Columns.Remove("UnlisteddrCode");
            ds.Tables[0].Columns.Remove("Sf_Code");
        }
        dt = ds.Tables[0];
        //if (div_code == "29")
        //{
        //}
        //else
        //{
        //    SqlCommand cmd = new SqlCommand("Listeddr_Dump", con);
        //    cmd.CommandType = CommandType.StoredProcedure;
        //    cmd.Parameters.AddWithValue("@Div_Code", div_code);
        //    cmd.Parameters.AddWithValue("@Msf_code", ddlFieldForce.SelectedValue);
        //    cmd.CommandTimeout = 8000;
        //    SqlDataAdapter da = new SqlDataAdapter(cmd);
        //    DataSet ds = new DataSet();
        //    SalesForce sf = new SalesForce();
        //    da.Fill(ds);
        //    ds.Tables[0].Columns.Remove("ListedDrCode");
        //    ds.Tables[0].Columns.Remove("Sf_Code");
        //    dt = ds.Tables[0];
        //}
        
        con.Close();

        ClosedXML.Excel.XLWorkbook wbook = new ClosedXML.Excel.XLWorkbook();
        var ws = wbook.Worksheets.Add(dt, "Dumpdetails");
        ws.Row(1).InsertRowsAbove(1);
        ws.Cell(1, 1).Value = "Dump (  " + ddlFieldForce.SelectedItem.Text.Trim() + " )";
        ws.Cell(1, 1).Style.Font.Bold = true;
        ws.Cell(1, 1).Style.Font.FontSize = 15;
        //  ws.Cell(1, 1).Style.Fill.BackgroundColor = ClosedXML.Excel.XLColor.LightPink;
        ws.Row(1).Style.Alignment.Horizontal = ClosedXML.Excel.XLAlignmentHorizontalValues.Center;
        ws.Range("A1:S1").Row(1).Merge();
        // Prepare the response
        HttpResponse httpResponse = Response;
        httpResponse.Clear();
        httpResponse.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
        //Provide you file name here
        if (ddlmode.SelectedValue == "1")
        {
            httpResponse.AddHeader("content-disposition", "attachment;filename=\"Listed Dr Dump.xlsx\"");
        }
        if (ddlmode.SelectedValue == "2")
        {
            httpResponse.AddHeader("content-disposition", "attachment;filename=\"Ambulance Dump.xlsx\"");
        }
        if (ddlmode.SelectedValue == "3")
        {
            httpResponse.AddHeader("content-disposition", "attachment;filename=\"Others Dump.xlsx\"");
        }
        if (ddlmode.SelectedValue == "4")
        {
            httpResponse.AddHeader("content-disposition", "attachment;filename=\"Unlisted Dr Dump.xlsx\"");
        }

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