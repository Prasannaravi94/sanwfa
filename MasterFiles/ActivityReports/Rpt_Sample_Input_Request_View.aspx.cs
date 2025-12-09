using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.IO;
using System.Data;
using iTextSharp.text;
using iTextSharp.text.pdf;
using iTextSharp.text.html;
using iTextSharp.text.html.simpleparser;
using System.Text;
using Bus_EReport;
using System.Net;
using DBase_EReport;

using System.Data.SqlClient;
using System.IO;
using System.Data.Sql;
using ClosedXML;

public partial class MasterFiles_ActivityReports_Rpt_Sample_Input_Request_View : System.Web.UI.Page
{
    string sfCode = string.Empty;
    string sfname = string.Empty;
    string divcode = string.Empty;
    decimal iTotLstCount1 = 0;
    decimal iTotLstCount2 = 0;
    int iMonth = -1;
    int iYear = -1;
    DataSet dsDoctor = null;
    string sMode = string.Empty;
    string FMonth = string.Empty;
    string FYear = string.Empty;
    string TMonth = string.Empty;
    string TYear = string.Empty;
    string Prod = string.Empty;
    string Prod_Name = string.Empty;
    string sReturn = string.Empty;
    string sDay = string.Empty;
    string sCnt = string.Empty;
    string vMode = string.Empty;
    DataSet dsSalesForce = new DataSet();
    DataSet dsmgrsf = new DataSet();
    DataSet dsDoc = null;
    int fldwrk_total = 0;
    int doctor_total = 0;
    int Chemist_total = 0;
    int Stock_toatal = 0;
    int Stock_calls_Seen_Total = 0;
    int ChemistPOB_total = 0;
    int UnListDoc = 0;
    int doc_met_total = 0;
    int doc_calls_seen_total = 0;
    int CSH_calls_seen_total = 0;
    int Dcr_Sub_days = 0;
    int Dcr_Leave = 0;
    double dblCoverage = 0.00;
    int UnLstdoc_calls_seen_total = 0;
    double dblaverage = 0.00;
    DateTime dtCurrent;
    string tot_fldwrk = string.Empty;
    string ChemistPOB_visit = string.Empty;
    string tot_Sub_days = string.Empty;
    string tot_dr = string.Empty;
    string Chemist_visit = string.Empty;
    string Stock_Visit = string.Empty;
    string tot_Stock_Calls_Seen = string.Empty;
    string tot_Dcr_Leave = string.Empty;
    string UnlistVisit = string.Empty;
    string tot_dcr_dr = string.Empty;
    string tot_doc_met = string.Empty;
    string tot_doc_calls_seen = string.Empty;
    string tot_doc_Unlstcalls_seen = string.Empty;
    string tot_CSH_calls_seen = string.Empty;
    string Monthsub = string.Empty;
    string strSf_Code = string.Empty;
    string MultiSf_Code = string.Empty;
    DataSet dsprd = new DataSet();
    string MultiProd_Code = string.Empty;
    string Multi_Prod = string.Empty;

    string strQry = string.Empty;
    DataSet dsDes = new DataSet();
    DB_EReporting db_ER = new DB_EReporting();
    DataTable dt = new DataTable();
    string basedOn = string.Empty;

    DataTable dtrowClr = new DataTable();
    DB_EReporting db = new DB_EReporting();
    string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
    string sProc_Name = "";
    string sCurrentDate = string.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Session["div_code"].ToString();
        sfCode = Request.QueryString["sfcode"].ToString();
        FMonth = Request.QueryString["FMonth"].ToString();
        FYear = Request.QueryString["FYear"].ToString();

        sfname = Request.QueryString["sf_name"].ToString();
        // basedOn = Request.QueryString["basedOn"].ToString();
        lblRegionName.Text = sfname;

        System.Globalization.DateTimeFormatInfo mfi = new System.Globalization.DateTimeFormatInfo();
        string strFMonthName = mfi.GetMonthName(Convert.ToInt16(FMonth)).ToString().Substring(0, 3);

        lblHead.Text = "Sample/Input Request for_" + strFMonthName + "-" + FYear;

        lblIDMonth.Visible = false;
        lblIDYear.Visible = false;
        //FillSF();
        FillReport();
    }


    #region GrdFixation
    private void FillReport()
    {
        SqlConnection con = new SqlConnection(strConn);
        DataSet dsts = new DataSet();

        sProc_Name = "sp_Sampl_Input_Reqst";

        SqlCommand cmd = new SqlCommand(sProc_Name, con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@div_code", Convert.ToInt32(divcode));
        cmd.Parameters.AddWithValue("@Msf_code", sfCode);
        cmd.Parameters.AddWithValue("@FMonth", FMonth);
        cmd.Parameters.AddWithValue("@FYear", FYear);


        cmd.CommandTimeout = 600;
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        da.Fill(dsts);
        dtrowClr = dsts.Tables[0].Copy();
        dsts.Tables[0].Columns.Remove("Sf_Code");

        GrdFixation.DataSource = dsts;
        GrdFixation.DataBind();
    }


    protected void GrdFixation_RowCreated(object sender, GridViewRowEventArgs e)
    {
        SalesForce sf = new SalesForce();
        if (e.Row.RowType == DataControlRowType.Header)
        {
            //Creating a gridview object            
            GridView objGridView = (GridView)sender;

            //Creating a gridview row object
            GridViewRow objgridviewrow = new GridViewRow(1, 0, DataControlRowType.Header, DataControlRowState.Insert);

            //Creating a table cell object
            TableCell objtablecell = new TableCell();
            HyperLink hlink = new HyperLink();

            #region Merge cells

            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Sl No", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "FieldForce Name", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Designation", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "HQ", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Employee ID", "#0097AC", true);

            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Sample", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Input", "#0097AC", true);

            //Lastly add the gridrow object to the gridview object at the 0th position
            //Because, the header row position is 0.

            objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);
            //objGridView.Controls[0].Controls.AddAt(1, objgridviewrow2);
            #endregion
        }
    }

    protected void AddMergedCells(GridViewRow objgridviewrow, TableCell objtablecell, int rowSpan, int colspan, string celltext, string backcolor, bool bRowspan)
    {
        objtablecell = new TableCell();
        objtablecell.Text = celltext;
        objtablecell.ColumnSpan = colspan;
        objtablecell.RowSpan = rowSpan;
        objtablecell.Font.Size = 8;
        objtablecell.Style.Add("background-color", backcolor);
        objtablecell.Style.Add("color", "white");
        objtablecell.Style.Add("border-color", "black");
        objtablecell.HorizontalAlign = HorizontalAlign.Center;
        objtablecell.VerticalAlign = VerticalAlign.Middle;
        objtablecell.Wrap = false;
        objgridviewrow.Cells.Add(objtablecell);
    }

    protected void AddMergedCellsLink(GridViewRow objgridviewrow, TableCell objtablecell, HyperLink hlink, int rowSpan, int colspan, string celltext, string backcolor, bool bRowspan)
    {
        objtablecell = new TableCell();
        hlink = new HyperLink();
        objtablecell.Text = celltext;
        hlink.Text = celltext;
        objtablecell.ColumnSpan = colspan;
        objtablecell.RowSpan = rowSpan;
        objtablecell.Font.Size = 8;
        objtablecell.Style.Add("background-color", backcolor);
        hlink.Font.Underline = true;
        hlink.Attributes.Add("style", "cursor:pointer");
        hlink.Attributes.Add("onClick", "callServerButtonEvent('" + celltext + "','" + "" + "')");
        objtablecell.Style.Add("color", "white");
        objtablecell.Style.Add("border-color", "black");
        objtablecell.HorizontalAlign = HorizontalAlign.Center;
        objtablecell.VerticalAlign = VerticalAlign.Middle;
        objtablecell.Wrap = false;
        objtablecell.Controls.Add(hlink);
        objgridviewrow.Cells.Add(objtablecell);

    }

    protected void GrdFixation_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            int indx = e.Row.RowIndex;
            int k = e.Row.Cells.Count - 5;
            int qty = 0;

            e.Row.Cells[0].Text = (indx + 1).ToString();

            string a1 = e.Row.Cells[1].Text;
            if (a1 == "ZZZZ")
            {
                e.Row.Cells[0].Visible = false;
                e.Row.Cells[1].Visible = false;
                e.Row.Cells[2].Visible = false;
                e.Row.Cells[3].Visible = false;
                // e.Row.Cells[4].Visible = false;
                e.Row.Cells[4].ColumnSpan = 5;
                e.Row.Cells[4].Text = "Total";
                for (int n = 0; n <= e.Row.Cells.Count - 1; n++)
                {
                    e.Row.Cells[n].HorizontalAlign = HorizontalAlign.Center;
                    e.Row.Cells[n].Height = 20;
                    e.Row.Cells[n].Attributes.Add("style", "font-weight:bold;");
                    e.Row.Cells[n].Style.Add("font-size", "10pt");
                    //e.Row.Cells[n].Style.Add("font-size", "12pt");

                    e.Row.Cells[n].Style.Add("color", "Red");
                    e.Row.Cells[n].Style.Add("border-color", "black");
                }

                if (e.Row.Cells[5].Text == "&nbsp;" || e.Row.Cells[5].Text == "0" || e.Row.Cells[5].Text == "-")
                {
                    e.Row.Cells[5].Text = "-";
                }
                if (e.Row.Cells[6].Text == "&nbsp;" || e.Row.Cells[6].Text == "0" || e.Row.Cells[6].Text == "-")
                {
                    e.Row.Cells[6].Text = "-";
                }
                int a = 5;

                if (e.Row.Cells[a].Text != "&nbsp;" && e.Row.Cells[a].Text != "0" && e.Row.Cells[a].Text != "-")
                {
                    HyperLink hLink = new HyperLink();
                    hLink.Text = e.Row.Cells[a].Text;
                    hLink.Attributes.Add("class", "btnDrSn");
                    hLink.Attributes.Add("onClick", "callServerButtonEvent('" + "S" + "')");
                    hLink.ToolTip = "Click here";
                    hLink.Attributes.Add("style", "cursor:pointer");
                    hLink.Font.Underline = true;
                    hLink.ForeColor = System.Drawing.Color.Brown;
                    e.Row.Cells[a].Controls.Add(hLink);
                    e.Row.Cells[a].Attributes.Add("align", "center");
                }

                if (e.Row.Cells[a + 1].Text != "&nbsp;" && e.Row.Cells[a + 1].Text != "0" && e.Row.Cells[a + 1].Text != "-")
                {
                    HyperLink hLink = new HyperLink();
                    hLink.Text = e.Row.Cells[a + 1].Text;
                    hLink.Attributes.Add("class", "btnDrSn");
                    hLink.Attributes.Add("onClick", "callServerButtonEvent('" + "I" + "')");
                    hLink.ToolTip = "Click here";
                    hLink.Attributes.Add("style", "cursor:pointer");
                    hLink.Font.Underline = true;
                    hLink.ForeColor = System.Drawing.Color.Brown;
                    e.Row.Cells[a + 1].Controls.Add(hLink);
                    e.Row.Cells[a + 1].Attributes.Add("align", "center");
                }
            }
            else
            {
                for (int i1 = 0; i1 < e.Row.Cells.Count; i1++)
                {
                    e.Row.Cells[i1].Style.Add("font-size", "8pt");
                    if (i1 >= 5)
                    {
                        e.Row.Cells[i1].Attributes.Add("align", "center");
                        e.Row.Cells[i1].Style.Add("background-color", "White");
                        e.Row.Cells[i1].Style.Add("color", "black");
                        e.Row.Cells[i1].Style.Add("border-color", "black");
                        e.Row.Cells[i1].Attributes.Add("style", "font-weight:bold;");
                    }
                }

                if (e.Row.Cells[5].Text == "&nbsp;" || e.Row.Cells[5].Text == "0" || e.Row.Cells[5].Text == "-")
                {
                    e.Row.Cells[5].Text = "-";
                }
                if (e.Row.Cells[6].Text == "&nbsp;" || e.Row.Cells[6].Text == "0" || e.Row.Cells[6].Text == "-")
                {
                    e.Row.Cells[6].Text = "-";
                }

                int a = 5;

                if (e.Row.Cells[a].Text != "&nbsp;" && e.Row.Cells[a].Text != "0" && e.Row.Cells[a].Text != "-")
                {
                    HyperLink hLink = new HyperLink();
                    hLink.Text = e.Row.Cells[a].Text;
                    hLink.Attributes.Add("class", "btnDrSn");
                    hLink.Attributes.Add("onclick", "javascript:showModalPopUp('" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "', '" + Convert.ToString(dtrowClr.Rows[indx][2].ToString()) + "', '" + FMonth + "', '" + FYear + "','" + "S" + "')");
                    hLink.ToolTip = "Click here";
                    hLink.Attributes.Add("style", "cursor:pointer");
                    hLink.Font.Underline = true;
                    hLink.ForeColor = System.Drawing.Color.Blue;
                    e.Row.Cells[a].Controls.Add(hLink);
                    e.Row.Cells[a].Attributes.Add("align", "center");
                }

                if (e.Row.Cells[e.Row.Cells.Count - 1].Text != "&nbsp;" && e.Row.Cells[e.Row.Cells.Count - 1].Text != "0" && e.Row.Cells[e.Row.Cells.Count - 1].Text != "-")
                {
                    HyperLink hLink = new HyperLink();
                    hLink.Text = e.Row.Cells[e.Row.Cells.Count - 1].Text;
                    hLink.Attributes.Add("class", "btnDrSn");
                    hLink.Attributes.Add("onclick", "javascript:showModalPopUp('" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "', '" + Convert.ToString(dtrowClr.Rows[indx][2].ToString()) + "', '" + FMonth + "', '" + FYear + "', '" + "I" + "')");
                    hLink.ToolTip = "Click here";
                    hLink.Attributes.Add("style", "cursor:pointer");
                    hLink.Font.Underline = true;
                    hLink.ForeColor = System.Drawing.Color.Fuchsia;
                    e.Row.Cells[e.Row.Cells.Count - 1].Controls.Add(hLink);
                    e.Row.Cells[e.Row.Cells.Count - 1].Attributes.Add("align", "center");
                }
            }
            e.Row.Cells[0].Attributes.Add("align", "center");
            //e.Row.Cells[2].Attributes.Add("align", "center");
            //e.Row.Cells[3].Attributes.Add("align", "center");

            //e.Row.Cells[1].Wrap = false;
            //e.Row.Cells[4].Wrap = true;
        }
    }
    #endregion



    protected void btnPrint_Click(object sender, EventArgs e)
    {
        Session["ctrl"] = pnlContents;
        Control ctrl = (Control)Session["ctrl"];
        PrintWebControl(ctrl);
    }
    public static void PrintWebControl(Control ControlToPrint)
    {
        StringWriter stringWrite = new StringWriter();
        System.Web.UI.HtmlTextWriter htmlWrite = new System.Web.UI.HtmlTextWriter(stringWrite);
        if (ControlToPrint is WebControl)
        {
            Unit w = new Unit(100, UnitType.Percentage);
            ((WebControl)ControlToPrint).Width = w;
        }
        Page pg = new Page();
        pg.EnableEventValidation = false;
        HtmlForm frm = new HtmlForm();
        pg.Controls.Add(frm);
        frm.Attributes.Add("runat", "server");
        frm.Controls.Add(ControlToPrint);
        pg.DesignerInitialize();
        pg.RenderControl(htmlWrite);
        string strHTML = stringWrite.ToString();
        HttpContext.Current.Response.Clear();
        HttpContext.Current.Response.Write(strHTML);
        HttpContext.Current.Response.Write("<script>window.print();</script>");
        HttpContext.Current.Response.End();
    }

    protected void btnExcel_Click(object sender, EventArgs e)
    {
        string attachment = "attachment; filename=" + lblHead.Text + ".xls";
        Response.ClearContent();
        Response.AddHeader("content-disposition", attachment);
        Response.ContentType = "application/ms-excel";
        StringWriter sw = new StringWriter();
        HtmlTextWriter htw = new HtmlTextWriter(sw);
        HtmlForm frm = new HtmlForm();
        form1.Parent.Controls.Add(frm);
        frm.Attributes["runat"] = "server";
        frm.Controls.Add(pnlContents);
        frm.RenderControl(htw);
        Response.Write(sw.ToString());
        Response.End();
    }

    protected void btnClose_Click(object sender, EventArgs e)
    {

    }
    protected void btnExcelGrid_Click(object sender, EventArgs e)
    {
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        con.Open();
        SqlCommand cmd = new SqlCommand("sp_Sampl_Input_Reqst_Zoom", con);
        cmd.CommandType = CommandType.StoredProcedure;

        cmd.Parameters.AddWithValue("@div_code", Convert.ToInt32(divcode));
        cmd.Parameters.AddWithValue("@Msf_code", sfCode);
        cmd.Parameters.AddWithValue("@FMonth", Request.QueryString["FMonth"].ToString());
        cmd.Parameters.AddWithValue("@FYear", Request.QueryString["FYear"].ToString());
        cmd.Parameters.AddWithValue("@Mode", lblModeExc.Text);

        cmd.CommandTimeout = 8000;
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        SalesForce sf = new SalesForce();
        da.Fill(ds);
        ds.Tables[0].Columns.Remove("Sf_Code");
        ds.Tables[0].Columns.Remove("Sample_Input_Code");
        dt = ds.Tables[0];

        System.Globalization.DateTimeFormatInfo mfi = new System.Globalization.DateTimeFormatInfo();
        string strFMonthName = mfi.GetMonthName(Convert.ToInt16(Request.QueryString["FMonth"].ToString())).ToString().Substring(0, 3);

        ClosedXML.Excel.XLWorkbook wbook = new ClosedXML.Excel.XLWorkbook();
        var ws = wbook.Worksheets.Add(dt, "Sample Input Request View");

        ws.Row(1).InsertRowsAbove(1);
        ws.Cell(1, 1).Value = "Sample Input Request View For  " + strFMonthName + " " + Request.QueryString["FYear"].ToString() + " ";
        ws.Cell(1, 1).Style.Font.Bold = true;
        ws.Cell(1, 1).Style.Font.FontSize = 15;
        //  ws.Cell(1, 1).Style.Fill.BackgroundColor = ClosedXML.Excel.XLColor.LightPink;
        ws.Row(1).Style.Alignment.Horizontal = ClosedXML.Excel.XLAlignmentHorizontalValues.Center;
        ws.Range("A1:K1").Row(1).Merge();

        // Prepare the response
        HttpResponse httpResponse = Response;
        httpResponse.Clear();
        httpResponse.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
        //Provide you file name here
        httpResponse.AddHeader("content-disposition", "attachment;filename=\"Sample/Input Request View.xlsx\"");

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