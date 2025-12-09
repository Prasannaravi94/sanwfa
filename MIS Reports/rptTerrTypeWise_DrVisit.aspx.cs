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

public partial class MIS_Reports_rptTerrTypeWise_DrVisit : System.Web.UI.Page
{
    string sfCode = string.Empty;
    string sfname = string.Empty;
    string divcode = string.Empty;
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
    DataSet dsSales = new DataSet();
    DataSet dsmgrsf = new DataSet();
    DataSet dsDoc = null;
    DataSet dsLeave = null;
    string Monthsub = string.Empty;
    string tot_dr = string.Empty;
    string Days = string.Empty;
    string strSf_Code = string.Empty;
    string sCurrentDate = string.Empty;
    string strDayName = string.Empty;
    int count = 0;
    string type = string.Empty;
    int iIndex;
    string test = string.Empty;
    int iCount;

    protected void Page_Load(object sender, EventArgs e)
    {

        divcode = Session["div_code"].ToString();
        sfCode = Request.QueryString["SF_code"].ToString();
        FMonth = Request.QueryString["cmon"].ToString();
        FYear = Request.QueryString["cyear"].ToString();
        sfname = Request.QueryString["SName"].ToString();
        lblRegionName.Text = sfname;

        System.Globalization.DateTimeFormatInfo mfi = new System.Globalization.DateTimeFormatInfo();
        string strFMonthName = mfi.GetMonthName(Convert.ToInt16(FMonth)).ToString().Substring(0, 3);

        lblHead.Text = "Territory wise - Listed Doctor Visit Details for the Month of " + "<span style='color:red'>" + strFMonthName + " " + FYear + "</span>";

        //lblIDMonth.Visible = false;
        //lblIDYear.Visible = false;


        type = sfCode;

        if (type.Contains("MR"))
        {
            type = "MR";
        }
        else if (type.Contains("MGR"))
        {
            type = "MGR";
        }

        FilldrCnt();
    }

    private void FilldrCnt()
    {

        SalesForce sal = new SalesForce();
        dsSalesForce = sal.getTerr_TypeDrCnt(divcode, sfCode, Convert.ToInt16(FMonth), Convert.ToInt16(FYear), type);

        DataSet dsSale = sal.getTerr_TypeDrCnt_new(divcode, sfCode, Convert.ToInt16(FMonth), Convert.ToInt16(FYear), type);



        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            grdTerr.Visible = true;
            grdTerr.DataSource = dsSalesForce;
            grdTerr.DataBind();
        }
        else
        {
            grdTerr.DataSource = dsSalesForce;
            grdTerr.DataBind();
        }


        //foreach (DataRow Dr in dsSale.Tables[0].Rows)
        //{

        //    dsSalesForce.Tables[0].DefaultView.RowFilter = "  sf_code= '" + Dr["sf_code"].ToString() + "' ";
        //    DataTable dt = dsSalesForce.Tables[0].DefaultView.ToTable("table1");
        //    DataSet ds1 = new DataSet();
        //    DataSet dsMgr = new DataSet();
        //    dsSalesForce.Merge(dt);
        //    ds1.Merge(dt);
        //   // dsMgr.Merge(dt);



        //    Table tbl = new Table();
        //    tbl.Width = 100;
        //    tbl.Style.Add("align", "Center");
        //    tbl.Style.Add("margin-left", "300px");

        //    Table tblGrdHeader = new Table();
        //    tblGrdHeader.Width = 100;
        //    // tblGrd.Style.Add("Align", "Center");

        //    TableRow tr_tblGrdHeader = new TableRow();
        //    tr_tblGrdHeader.Width = 100;



        //    TableCell tc_tblGrdHeader = new TableCell();
        //    tc_tblGrdHeader.Width = 100;
        //    tc_tblGrdHeader.BorderStyle = BorderStyle.Solid;
        //    tc_tblGrdHeader.BorderWidth = 1;
        //    tc_tblGrdHeader.ColumnSpan = 1;
        //    tc_tblGrdHeader.HorizontalAlign = HorizontalAlign.Center;
        //    tc_tblGrdHeader.Width = 100;
        //    Literal lit_Header = new Literal();
        //    lit_Header.Text = Dr["sf_name"].ToString() + " - " + Dr["sf_designation_short_name"].ToString() + " - "  + Dr["sf_hq"].ToString();
        //    tc_tblGrdHeader.Controls.Add(lit_Header);
        //    tr_tblGrdHeader.Cells.Add(tc_tblGrdHeader);


        //    tbl.Rows.Add(tr_tblGrdHeader);

        //    pnlbutton.Controls.Add(tbl);


        //    Table tblGrd = new Table();
        //    tblGrd.Width = 100;
        //     tblGrd.Style.Add("align", "Center");

        //    TableRow tr_tblGrd = new TableRow();


        //    TableCell tc_tblGrd = new TableCell();
        //    tc_tblGrd.Width = 100;




        //    if (ds1.Tables[0].Rows.Count > 0)
        //    {


        //        TableRow trGrdLst = new TableRow();
        //        trGrdLst.BorderStyle = BorderStyle.Solid;
        //        trGrdLst.BorderWidth = 1;
        //        trGrdLst.Width = 100;

        //        TableCell tc_GrdLst = new TableCell();
        //        tc_GrdLst.BorderStyle = BorderStyle.Solid;
        //        tc_GrdLst.BorderWidth = 1;



        //        tc_GrdLst.HorizontalAlign = HorizontalAlign.Left;
        //        tc_GrdLst.Width = 100;

        //        //trGrdLst.Cells.Add(tc_Terr);

        //        // lit_Terr.Text = "<span style='margin-left:20px'><b> Territory Worked </b></span>" + "<span style='margin-left:15px'></span>:" + "<span style='margin-left:21px;text-align:right'>" + ds1.Tables[0].Rows[0]["che_POB_Name"].ToString() + "</span>";


               
        //        ds1.Tables[0].Columns.RemoveAt(11);
        //        ds1.Tables[0].Columns.RemoveAt(10);
        //        ds1.Tables[0].Columns.RemoveAt(9);
        //        ds1.Tables[0].Columns.RemoveAt(3);
        //        ds1.Tables[0].Columns.RemoveAt(1);                
        //        ds1.Tables[0].Columns.RemoveAt(0);
               
                

        //        GridView grd = new GridView();

        //        grd.Width = 100;
        //        //grd.AutoGenerateColumns=false;
        //        grd.ID = "GridView" + iCount.ToString();
        //        grd.HeaderStyle.BackColor = System.Drawing.ColorTranslator.FromHtml("#336277");
        //        grd.HeaderStyle.Height = 20;
        //        grd.HeaderStyle.ForeColor = System.Drawing.Color.White;
        //        grd.CellPadding = 10;
        //        grd.CellSpacing = 10;
        //        grd.Style.Add("align", "center");
        //        grd.DataSource = ds1; // some data source
        //        grd.DataBind();
        //        tc_GrdLst.Controls.Add(grd);
        //        trGrdLst.Cells.Add(tc_GrdLst);
        //        //PnlLst.Controls.Add(trGrdLst);

        //        tbl.Rows.Add(trGrdLst);
        //        tc_tblGrd.Controls.Add(tbl);
        //        tr_tblGrd.Cells.Add(tc_tblGrd);
        //        tblGrd.Rows.Add(tr_tblGrd);
        //        pnlbutton.Controls.Add(tblGrd);
        //    }
        //}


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

    protected void grdTerr_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        int index = e.Row.RowIndex;

        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblsf_name = (Label)e.Row.FindControl("lblsf_name");
            Label lblSNo = (Label)e.Row.FindControl("lblSNo");
            Label lbldesig = (Label)e.Row.FindControl("lbldesig");
            Label lblsf_hq = (Label)e.Row.FindControl("lblsf_hq");
            

            if (test == lblsf_name.Text && index != 0)
            {
                lblsf_name.Text = "";
                lblSNo.Text = "";
                lbldesig.Text = "";
                lblsf_hq.Text = "";
            }
            else
            {
                count += 1;
                lblSNo.Text = Convert.ToString(count);
                test = lblsf_name.Text;
                //lblsf_name.Text = test;
            }


        }
    }
       
}
