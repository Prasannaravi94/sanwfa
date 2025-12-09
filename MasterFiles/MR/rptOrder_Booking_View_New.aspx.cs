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
using System.Text;
using Bus_EReport;
using System.Net;
using DBase_EReport;
using System.Data.SqlClient;

public partial class MasterFiles_MR_rptOrder_Booking_View_New : System.Web.UI.Page
{
    string sfCode = string.Empty;
    string sfname = string.Empty;
    string divcode = string.Empty;
    string Month = string.Empty;
    string Year = string.Empty;
    DataSet dsDoctor = new DataSet();
    DB_EReporting db_ER = new DB_EReporting();
    string stockist_code = string.Empty;
    string stockist_name = string.Empty;
    DataTable dt = new DataTable();
    string mode = string.Empty;
    string stockist = string.Empty;
    DataTable dtrowClr = new System.Data.DataTable();
  

    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Session["div_code"].ToString();
        sfCode = Request.QueryString["sfcode"].ToString();
        Month = Request.QueryString["FMonth"].ToString();
        Year = Request.QueryString["FYear"].ToString();
        sfname = Request.QueryString["sf_name"].ToString();
        mode = Request.QueryString["mode"];
        stockist= Request.QueryString["stockist"];
     stockist_name = Request.QueryString["stockist_name"];


        if (!Page.IsPostBack)
        {



            lblRegionName.Text = sfname;
          lblstockist.Text = stockist_name;
            System.Globalization.DateTimeFormatInfo mfi = new System.Globalization.DateTimeFormatInfo();
            string strFMonthName = mfi.GetMonthName(Convert.ToInt16(Month)).ToString().Substring(0, 3);

            lblHead.Text = "Order Booking View for the Month of " + "<span style=color:red>" + strFMonthName + " " + Year;
           
            Fill_Order();
        }

    }



    private void Fill_Order()
    {

        SalesForce sf = new SalesForce();
        DCR dcc = new DCR();
        DB_EReporting db = new DB_EReporting();
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        string sProc_Name = "";


        if (mode == "1")
        {
            sProc_Name = "Order_Book_View_Add_P";
        }
        else if (mode == "2")
        {
            sProc_Name = "Order_Book_View_Add_S";
        }

        SqlCommand cmd = new SqlCommand(sProc_Name, con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@sf_code", sfCode);
        cmd.Parameters.AddWithValue("@Div_Code", divcode.Trim());
        cmd.Parameters.AddWithValue("@month", Month.Trim());
        cmd.Parameters.AddWithValue("@year", Year.Trim());
        cmd.Parameters.AddWithValue("@stockist_code", stockist);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet dsts = new DataSet();
        da.Fill(dsts);
        dtrowClr = dsts.Tables[0].Copy();
        dsts.Tables[0].Columns.Remove("Sf_Code");
        dsts.Tables[0].Columns.Remove("Desig_Color");
      
        grddr.DataSource = dsts;
        grddr.DataBind();
       
    }

    protected void grddr_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        int indx = e.Row.RowIndex;
        int k = e.Row.Cells.Count - 5;
        int qty = 0;
        if (mode == "1")
        {
            e.Row.Cells[0].Text = (indx + 1).ToString();
            int a = 7;
            string a1 = e.Row.Cells[1].Text;


            if (a1 == "TOTAL")
            {
                // e.Row.Cells[0].Visible = false;
                // e.Row.Cells[1].Visible = false;
                e.Row.Cells[1].Text = "Total";
                //e.Row.Cells[2].Visible = false;
                //e.Row.Cells[3].Visible = false;
                //e.Row.Cells[4].Visible = false;
                //e.Row.Cells[5].Visible = false;
                //e.Row.Cells[6].Visible = false;


                //if (e.Row.Cells[a].Text != "&nbsp;" && e.Row.Cells[a].Text != "0" && e.Row.Cells[a].Text != "-")
                //{
                HyperLink hLink = new HyperLink();
                hLink.Text = e.Row.Cells[a].Text;
                //  hLink.Attributes.Add("class", "btnDrSn"); 
                hLink.Attributes.Add("onClick", "callServerButtonEvent('" + sfCode + "','" + Month + "','" + Year + "','" + sfname + "','" + mode + "','" + stockist + "','" + stockist_name + "')");
                hLink.ToolTip = "Click here";
                hLink.Attributes.Add("style", "cursor:pointer");
                hLink.Font.Underline = true;
                hLink.ForeColor = System.Drawing.Color.Blue;
                e.Row.Cells[a].Controls.Add(hLink);
                e.Row.Cells[a].Attributes.Add("align", "center");

                //j = j + 1;
                // }
            }
        }
        else if (mode == "2")
        {
            if (sfCode.Contains("admin") && stockist != "-2")
            {

            }
            else
            {


                e.Row.Cells[0].Text = (indx + 1).ToString();
                int b = 1;
                string a2 = e.Row.Cells[1].Text;
                if (a2 == "TOTAL")
                {

                    e.Row.Cells[1].Text = "Total";


                    HyperLink hLink = new HyperLink();
                    hLink.Text = e.Row.Cells[b].Text;

                    hLink.Attributes.Add("onClick", "callServerButtonEvent('" + sfCode + "','" + Month + "','" + Year + "','" + sfname + "','" + mode + "','" + stockist + "','" + stockist_name + "')");
                    hLink.ToolTip = "Click here";
                    hLink.Attributes.Add("style", "cursor:pointer");
                    hLink.Font.Underline = true;
                    hLink.ForeColor = System.Drawing.Color.Blue;
                    e.Row.Cells[b].Controls.Add(hLink);
                    e.Row.Cells[b].Attributes.Add("align", "center");


                }
            }
        }
    }



    protected void grddr_RowCreated(object sender, GridViewRowEventArgs e)
    {


        if (e.Row.RowType == DataControlRowType.Header)
        {

            //
            #region Object
            //Creating a gridview object            
            GridView objGridView = (GridView)sender;

            //Creating a gridview row object
            GridViewRow objgridviewrow = new GridViewRow(1, 0, DataControlRowType.Header, DataControlRowState.Insert);
            //Creating a table cell object
            TableCell objtablecell = new TableCell();
            GridViewRow objgridviewrow1 = new GridViewRow(2, 0, DataControlRowType.Header, DataControlRowState.Insert);
            //Creating a table cell object
            TableCell objtablecell1 = new TableCell();
            GridViewRow objgridviewrow2 = new GridViewRow(3, 0, DataControlRowType.Header, DataControlRowState.Insert);
            //Creating a table cell object
            TableCell objtablecell2 = new TableCell();
            #endregion
            //
            #region Merge cells

            

            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "S No", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "Fieldforce Name", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "Designation", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "HQ", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "Employee Code", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "DOJ", "#0097AC", true);


            if (mode == "1")
            {
                AddMergedCells(objgridviewrow, objtablecell, 0, 2, "Stockist", "#0097AC", true);
                AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Order Count", "#0097AC", true);
                AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Value", "#0097AC", true);

            }
            else if (mode == "2")
            {

              

               
                AddMergedCells(objgridviewrow, objtablecell, 0, 2, "Pharmacy", "#0097AC", true);
                AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Order Count", "#0097AC", true);
                AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Value", "#0097AC", true);

                AddMergedCells(objgridviewrow, objtablecell, 0, 2, "Listed Doctor", "#0097AC", true);
                AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Order Count", "#0097AC", true);
                AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Value", "#0097AC", true);

                AddMergedCells(objgridviewrow, objtablecell, 0, 2, "Hospital", "#0097AC", true);
                AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Order Count", "#0097AC", true);
                AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Value", "#0097AC", true);

            }

            objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);
            objGridView.Controls[0].Controls.AddAt(1, objgridviewrow1);
            objGridView.Controls[0].Controls.AddAt(2, objgridviewrow2);
            //
            #endregion
        }

    }

    protected void AddMergedCells(GridViewRow objgridviewrow, TableCell objtablecell, int rowSpan, int colspan, string celltext, string backcolor, bool bRowspan)
    {

        objtablecell = new TableCell();
        objtablecell.Text = celltext;
        objtablecell.ColumnSpan = colspan;
        objtablecell.RowSpan = rowSpan;
        objtablecell.Style.Add("background-color", backcolor);
        if (celltext == "#")
        {
           // objtablecell.Style.Add("color", "#fff");
           // objtablecell.Style.Add("border-radius", "8px 0 0 8px");
        }
        else
        {
            objtablecell.Style.Add("color", "white");
        }
     //   objtablecell.Style.Add("border-bottom", "10px solid #fff");
        objtablecell.Style.Add("font-weight", "401");
       // objtablecell.Style.Add("border-color", "black");
        objtablecell.Style.Add("font-color", "black");
        objtablecell.Style.Add("color", "white");
        objtablecell.HorizontalAlign = HorizontalAlign.Center;
        objgridviewrow.Cells.Add(objtablecell);
        objtablecell.Wrap = false;

        //objtablecell = new TableCell();
        //objtablecell.Text = celltext;
        //objtablecell.ColumnSpan = colspan;

        //objtablecell.Style.Add("background-color", backcolor);
        //objtablecell.Style.Add("border-color", "black");
        //objtablecell.Style.Add("font-color", "black");
        //objtablecell.Style.Add("color", "white");
        //objtablecell.HorizontalAlign = HorizontalAlign.Center;
        //objgridviewrow.Cells.Add(objtablecell);
        //objtablecell.Wrap = false;


    }

    protected void btnExcelGrid_Click(object sender, EventArgs e)
    {
        //string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        //SqlConnection con = new SqlConnection(strConn);
        //con.Open();
        //SqlCommand cmd = new SqlCommand("OrderBookingDump_New", con);

        //cmd.CommandType = CommandType.StoredProcedure;
        //cmd.Parameters.AddWithValue("@Div_Code", divcode);
        //cmd.Parameters.AddWithValue("@Sf_Code", sfCode);
        //cmd.Parameters.AddWithValue("@Month", Month);
        //cmd.Parameters.AddWithValue("@Year", Year);

        //cmd.CommandTimeout = 8000;
        //SqlDataAdapter da = new SqlDataAdapter(cmd);

        //DataSet ds = new DataSet();
        //SalesForce sf = new SalesForce();
        //da.Fill(ds);
        //dt = ds.Tables[0];
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        string sProc_Name = "";

        if (mode == "1")
        {
            sProc_Name = "OrderBookingDump_New_Primary";


        }
        else if (mode == "2")
        {
           // sProc_Name = "OrderBookingDump_New";
            sProc_Name = "OrderBookingDump_New_1";
            
        }
        SqlCommand cmd = new SqlCommand(sProc_Name, con);
        cmd.CommandType = CommandType.StoredProcedure;

        cmd.Parameters.AddWithValue("@Div_Code", divcode.Trim());
        cmd.Parameters.AddWithValue("@sf_code", sfCode);
        cmd.Parameters.AddWithValue("@month", Month.Trim());
        cmd.Parameters.AddWithValue("@year", Year.Trim());
        cmd.Parameters.AddWithValue("@stockist_code", stockist);
        //if (mode == "1")
        //{
        //    cmd.Parameters.AddWithValue("@stockist_code", stockist);
        //}

        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet dsts = new DataSet();
        da.Fill(dsts);

        if (dsts.Tables.Count > 0)
        {
            Label2.Visible = false;
            dt = dsts.Tables[0];

            ClosedXML.Excel.XLWorkbook wbook = new ClosedXML.Excel.XLWorkbook();
            wbook.Worksheets.Add(dt, "tab1");
            // Prepare the response
            HttpResponse httpResponse = Response;
            httpResponse.Clear();
            httpResponse.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
            //Provide you file name here
            httpResponse.AddHeader("content-disposition", "attachment;filename=\"Order Booking View.xlsx\"");

            // Flush the workbook to the Response.OutputStream
            using (MemoryStream memoryStream = new MemoryStream())
            {
                wbook.SaveAs(memoryStream);
                memoryStream.WriteTo(httpResponse.OutputStream);
                memoryStream.Close();
            }
          httpResponse.End();
        }
        else
        {
            Label2.Visible =true ;
            grddr.Visible = false;
            lblIdRegionName.Visible = false;
            lblRegionName.Visible = false;
            Label1.Visible = false;
            lblstockist.Visible = false;
        }







    }



    protected void btnExcel_Click(object sender, EventArgs e)
    {
        string strFileName = Page.Title;
        string attachment = "attachment; filename='" + strFileName + "'.xls";
        Response.ClearContent();
        Response.AddHeader("content-disposition", attachment);
        Response.ContentType = "application/ms-excel";
        StringWriter sw = new StringWriter();
        HtmlTextWriter htw = new HtmlTextWriter(sw);
        HtmlForm frm = new HtmlForm();
        pnlContents.Parent.Controls.Add(frm);
        frm.Attributes["runat"] = "server";
        frm.Controls.Add(pnlContents);
        frm.RenderControl(htw);
        Response.Write(sw.ToString());
        Response.End();
    }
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

    protected void btnClose_Click(object sender, EventArgs e)
    {

    }
}