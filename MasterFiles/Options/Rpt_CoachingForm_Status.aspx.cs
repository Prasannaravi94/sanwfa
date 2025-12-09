using System;
using System.Web.UI.HtmlControls;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Windows;
using System.IO;
using System.Data;
using iTextSharp.text;
using iTextSharp.text.pdf;
using iTextSharp.text.html;
using iTextSharp.text.html.simpleparser;
using iTextSharp.text.xml.simpleparser;
using iTextSharp.text.xml;
using iTextSharp.text.io;
using Bus_EReport;
using System.Net;

using System.Collections;
using DBase_EReport;
using System.Data;
using System.Data.SqlClient;

public partial class MasterFiles_Options_Rpt_CoachingForm_Status : System.Web.UI.Page
{
    DataSet dsDoctor = null;
    DataSet dsdcr = null;
    string sMode = string.Empty;
    string sf_code = string.Empty;
    string sf_codemgr = string.Empty;
    string FMonth = string.Empty;
    string FYear = string.Empty;
    string TMonth = string.Empty;
    string TYear = string.Empty;
    string div_code = string.Empty;
    string sReturn = string.Empty;
    string sDay = string.Empty;
    string Sf_Name = string.Empty;


    string Join_Date = string.Empty;
    string Seen = string.Empty;
    string Prod_No = string.Empty;
    string Cat_code = string.Empty;
    string Dr_code = string.Empty;
    DataSet dsSalesForce = null;
    DataSet dsDoc = null;
    string Target = "";
    string tot_Mor = "";
    string tot_Eve = "";
    string tot_Both = "";
    string tot_fldwrkDays = "";
    string strFieledForceName = string.Empty;
    string mode = string.Empty;
    string Sf_CodeMGR = string.Empty;
    DataTable dtrowClr = new DataTable();
    DataTable dtrowClr2 = new DataTable();
    List<int> iLstMonth = new List<int>();
    List<int> iLstYear = new List<int>();
    int seen = 0;
    int Fw = 0;

    DB_EReporting db = new DB_EReporting();
    string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
    //SqlConnection con = new SqlConnection(strConn);
    string sProc_Name = "";

    DataSet dsts = new DataSet();

    ArrayList Values = new ArrayList();

    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        if (!Page.IsPostBack)
        {
            sf_code = Request.QueryString["sfcode"].ToString();

            FMonth = Request.QueryString["FMonth"].ToString();
            TMonth = Request.QueryString["TYear"].ToString();
            Sf_Name = Request.QueryString["sf_name"].ToString();
            SalesForce sf = new SalesForce();
            string strFrmMonth = sf.getMonthName(FMonth.Trim());

            LblForceName.Text = "FieldForce Name : &nbsp;&nbsp;" + Sf_Name;
            lblHead.Text = "Coaching Format Status  For &nbsp;" + strFrmMonth + " - " + TMonth;



            FillReport();
        }
    }



    private void FillReport()
    {
        SqlConnection con = new SqlConnection(strConn);
        SalesForce sf = new SalesForce();

        sProc_Name = "Rpt_Coaching_MGR_wrkHrs";
        SqlCommand cmd = new SqlCommand(sProc_Name, con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@div_code", Convert.ToInt32(div_code));
        cmd.Parameters.AddWithValue("@sf_code", sf_code);
        cmd.Parameters.AddWithValue("@Month", FMonth);
        cmd.Parameters.AddWithValue("@Year", TMonth);

        cmd.CommandTimeout = 600;
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        da.Fill(dsts);


        dtrowClr = dsts.Tables[0].Copy();
        dsts.Tables[0].Columns.Remove("From_Sf");
        dsts.Tables[0].Columns.Remove("Sf_Code");
        //dsts.Tables[0].Columns.Remove("From_Sf_Code");

        if (dsts.Tables[0].Rows.Count > 0)
        {
            GrdFixation.DataSource = dsts;
            GrdFixation.DataBind();
        }
        else
        {
            GrdFixation.DataSource = dsts;
            GrdFixation.DataBind();
        }
    }


    protected void LinkBtn_Click(object sender, EventArgs e)
    {
       
    }


    protected void btnPDF_Click(object sender, EventArgs e)
    {
        string strFileName = "rptTPView";
        Response.ContentType = "application/pdf";
        Response.AddHeader("content-disposition", "attachment;filename=" + strFileName + ".pdf");
        Response.Cache.SetCacheability(HttpCacheability.NoCache);
        StringWriter sw = new StringWriter();
        HtmlTextWriter hw = new HtmlTextWriter(sw);
        HtmlForm frm = new HtmlForm();
        pnlContents.Parent.Controls.Add(frm);
        frm.Attributes["runat"] = "server";
        frm.Controls.Add(pnlContents);
        frm.RenderControl(hw);
        StringReader sr = new StringReader(sw.ToString());
        Document pdfDoc = new Document(PageSize.A4, 10f, 10f, 10f, 4f);
        iTextSharp.text.html.simpleparser.HTMLWorker htmlparser = new iTextSharp.text.html.simpleparser.HTMLWorker(pdfDoc);
        PdfWriter.GetInstance(pdfDoc, Response.OutputStream);
        pdfDoc.Open();
        htmlparser.Parse(sr);
        pdfDoc.Close();
        Response.Write(pdfDoc);
        Response.End();
    }

    public override void VerifyRenderingInServerForm(Control txt_salutaion)
    {
        /* Verifies that the control is rendered */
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

            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "S.No", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Division Nome", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Manager Name", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Manager Designation", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Manager HQ", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Manager EmpCode", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Worked with", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Designation", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "HQ worked", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "EmpCode worked", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Date/Dates", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Report Submission Date", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "No of report Submitted", "#0097AC", true);


            objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);

            #endregion
        }
    }
    protected void AddMergedCells(GridViewRow objgridviewrow, TableCell objtablecell, int rowSpan, int colspan, string celltext, string backcolor, bool bRowspan)
    {
        objtablecell = new TableCell();
        objtablecell.Text = celltext;
        objtablecell.ColumnSpan = colspan;
        objtablecell.RowSpan = rowSpan;
        objtablecell.Font.Size = 10;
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
        objtablecell.Font.Size = 10;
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
            //
            #region Calculations
            e.Row.Cells[0].Text = (indx + 1).ToString();
            #endregion
            e.Row.Cells[0].Attributes.Add("align", "center");

            e.Row.Cells[e.Row.Cells.Count - 2].Attributes.Add("align", "center");
            e.Row.Cells[e.Row.Cells.Count - 1].Attributes.Add("align", "center");


            e.Row.Cells[0].Wrap = false;
            e.Row.Cells[1].Wrap = false;
            e.Row.Cells[2].Wrap = false;
            e.Row.Cells[3].Wrap = false;

        }
    }


    protected void btnPrint_Click(object sender, EventArgs e)
    {
        Session["ctrl"] = pnlContents;
        Control ctrl = (Control)Session["ctrl"];
        PrintWebControl(ctrl);
    }

    public SortDirection dir
    {
        get
        {
            if (ViewState["dirState"] == null)
            {
                ViewState["dirState"] = SortDirection.Ascending;
            }
            return (SortDirection)ViewState["dirState"];
        }
        set
        {
            ViewState["dirState"] = value;
        }
    }

    public SortDirection dir1
    {
        get
        {
            if (ViewState["dirState"] == null)
            {
                ViewState["dirState"] = SortDirection.Ascending;
            }
            return (SortDirection)ViewState["dirState"];
        }
        set
        {
            ViewState["dirState"] = value;
        }
    }

    protected void ExportCSV(object sender, EventArgs e)
    {
        //FillReport();

        int sl_no = 1;

        //Build the CSV file data as a Comma separated string.
        string csv = string.Empty;

        foreach (DataColumn column in dtrowClr.Columns)
        {
            //Add the Header row for CSV file.
            csv += column.ColumnName + ',';
        }

        //Add new line.
        csv += "\r\n";

        foreach (DataRow row in dtrowClr.Rows)
        {
            foreach (DataColumn column in dtrowClr.Columns)
            {
                //Add the Data rows.
                if (column.ToString() == "S_No")
                {
                    row[column.ColumnName] = sl_no;
                    sl_no = sl_no + 1;
                }
                csv += row[column.ColumnName].ToString().Replace(",", ";") + ',';
            }
            //Add new line.
            csv += "\r\n";
        }

        //Download the CSV file.
        //csv.Style.IsTextWrapped = true;
        Response.Clear();
        Response.Buffer = true;
        Response.AddHeader("content-disposition", "attachment;filename=SqlExport.csv");
        //Response.AddHeader.WrapText = true;
        Response.Charset = "";
        Response.ContentType = "application/text";

        Response.ContentEncoding = System.Text.Encoding.Unicode;
        Response.Output.Write(csv);

        Response.Flush();
        Response.End();
    }

}