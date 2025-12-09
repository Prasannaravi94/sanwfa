using iTextSharp.text.html.simpleparser;
using System.Text;
using Bus_EReport;
using System.Net;
using DBase_EReport;
using System.Data.SqlClient;
using System.Data;
using System;
using System.Web.UI.WebControls;
using System.Web;
using System.IO;
using System.Web.UI;
using System.Web.UI.HtmlControls;

public partial class MasterFiles_MR_rptOrder_Booking_View_valuewise : System.Web.UI.Page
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
    string Value = string.Empty;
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
        Value = Request.QueryString["Value"];


        if (!Page.IsPostBack)
        {
            


            lblRegionName.Text = sfname;
            lblstockist.Text = mode;
            System.Globalization.DateTimeFormatInfo mfi = new System.Globalization.DateTimeFormatInfo();
            string strFMonthName = mfi.GetMonthName(Convert.ToInt16(Month)).ToString().Substring(0, 3);

            lblHead.Text = "Order Booking View Valuewise for the Month of " + "<span style=color:red>" + strFMonthName + " " + Year;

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


        if (Value == "1")
        {
             sProc_Name = "Order_Book_View_Pri_Valuewise";
        }
        else if (Value == "2")
        {
            // sProc_Name = "Order_Book_View_Add_S";
            sProc_Name = "Order_Book_View_Sec_Valuewise";


        }

        SqlCommand cmd = new SqlCommand(sProc_Name, con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@sf_code", sfCode);
        cmd.Parameters.AddWithValue("@div_Code", divcode.Trim());
        cmd.Parameters.AddWithValue("@month", Month.Trim());
        cmd.Parameters.AddWithValue("@year", Year.Trim());
        if (Value == "2")
        {

            cmd.Parameters.AddWithValue("@mode", mode);
        }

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
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            int indx = e.Row.RowIndex;
            int k = e.Row.Cells.Count - 8;
            int qty = 0;

            e.Row.Cells[0].Text = (indx + 1).ToString();

           


            string a1 = e.Row.Cells[1].Text;
            if (a1 == "TOTAL")
            {
                
               
            }
            else
            {
                //for (int i1 = 10; i1 < e.Row.Cells.Count; i1++)
                //{
                //    if (e.Row.Cells[i1].Text == "" || e.Row.Cells[i1].Text == "&nbsp;" || e.Row.Cells[i1].Text == "0")
                //    {

                //        e.Row.Cells[i1].Text = "-";
                //    }

                   
                //}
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
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "Mode", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "Order Value", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "Discount Value", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "Net Value", "#0097AC", true);

            //if (mode == "1")
            //{
            //    AddMergedCells(objgridviewrow, objtablecell, 0, 2, "Stockist", "#F1F5F8", true);
            //    AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Order Count", "#F1F5F8", true);
            //    AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Value", "#F1F5F8", true);

            //}
            //else if (mode == "2")
            //{




            //    AddMergedCells(objgridviewrow, objtablecell, 0, 2, "Pharmacy", "#F1F5F8", true);
            //    AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Order Count", "#F1F5F8", true);
            //    AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Value", "#F1F5F8", true);

            //    AddMergedCells(objgridviewrow, objtablecell, 0, 2, "Listed Doctor", "#F1F5F8", true);
            //    AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Order Count", "#F1F5F8", true);
            //    AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Value", "#F1F5F8", true);

            //    AddMergedCells(objgridviewrow, objtablecell, 0, 2, "Hospital", "#F1F5F8", true);
            //    AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Order Count", "#F1F5F8", true);
            //    AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Value", "#F1F5F8", true);

            //    AddMergedCells(objgridviewrow, objtablecell, 0, 2, "Unlisted Doctor", "#F1F5F8", true);
            //    AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Order Count", "#F1F5F8", true);
            //    AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Value", "#F1F5F8", true);

            //}

            objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);
            objGridView.Controls[0].Controls.AddAt(1, objgridviewrow1);
            objGridView.Controls[0].Controls.AddAt(2, objgridviewrow2);
            //
            #endregion
        }

    }

    protected void AddMergedCells(GridViewRow objgridviewrow, TableCell objtablecell, int rowSpan, int colspan, string celltext, string backcolor, bool bRowspan)
    {
        //objtablecell = new TableCell();
        //objtablecell.Text = celltext;
        //objtablecell.ColumnSpan = colspan;
        //objtablecell.RowSpan = rowSpan;
        //objtablecell.Style.Add("background-color", backcolor);
        //if (celltext == "#")
        //{
        //    objtablecell.Style.Add("color", "#fff");
        //    objtablecell.Style.Add("border-radius", "8px 0 0 8px");
        //}
        //else
        //{
        //    objtablecell.Style.Add("color", "#636d73");
        //}
        //objtablecell.Style.Add("border-bottom", "10px solid #fff");
        //objtablecell.Style.Add("font-weight", "401");
        //objtablecell.HorizontalAlign = HorizontalAlign.Center;
        //objgridviewrow.Cells.Add(objtablecell);
        //objtablecell.Wrap = false;
        objtablecell = new TableCell();
        objtablecell.Text = celltext;
        objtablecell.ColumnSpan = colspan;
      
        objtablecell.Style.Add("background-color", backcolor);
        objtablecell.Style.Add("border-color", "black");
        objtablecell.Style.Add("font-color", "black");
        objtablecell.Style.Add("color", "white");
        objtablecell.HorizontalAlign = HorizontalAlign.Center;
        objgridviewrow.Cells.Add(objtablecell);
        objtablecell.Wrap = false;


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