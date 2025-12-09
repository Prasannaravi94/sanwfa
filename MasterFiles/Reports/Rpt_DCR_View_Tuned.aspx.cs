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
using System.Xml;
using System.Xml.Linq;
using System.Xml.XPath;

using System.Net;

public partial class Reports_Rpt_DCR_View_Tuned : System.Web.UI.Page
{
    DataSet dsSalesForce = null;
    DataSet dsDCR = null;
    DataSet dsTerritory = null;
    DataSet dsdoc = new DataSet();
    DataSet dssf = null;
    string div_code = string.Empty;
    string strDelay = string.Empty;
    string sf_code = string.Empty;
    string Sf_Name = string.Empty;
    string strMode = string.Empty;
    string sURL = string.Empty;
    string FrmDate = string.Empty;
    string ToDate = string.Empty;
    string Sf_HQ = string.Empty;
    DCR dc = new DCR();
    DataSet dsDocDate = new DataSet();
    DataSet dsDocChemist = new DataSet();
    DataSet dsDocUnlist = new DataSet();
    DataSet dsDocStk = new DataSet();
    DataSet dsDocHos = new DataSet();
    string sf_Designation = string.Empty;
    string JoiningDate = string.Empty;
    string StateName = string.Empty;
    string Subdivname = string.Empty;
    string Sf_Desig = string.Empty;
    string EmpId = string.Empty;
    DataSet dsDCRem = null;
    int cmonth = -1;
    int cyear = -1;
    int tot_days = -1;
    int cday = 1;
    int iCount = -1;
    double OurValue = 0, CompetitorValue = 0;
    int iFieldWrkCount = -1;
    string sDCR = string.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
        sf_code = Request.QueryString["sf_code"].ToString();
        Sf_Name = Request.QueryString["Sf_Name"].ToString();
        strMode = Request.QueryString["Mode"].ToString();

        ExportButton();

        if (strMode != "Date Wise(With out Approval)")
        {
            div_code = Session["div_code"].ToString();
            cmonth = Convert.ToInt16(Request.QueryString["cur_month"].ToString());
            cyear = Convert.ToInt16(Request.QueryString["cur_year"].ToString());
        }
        else
        {
            div_code = Request.QueryString["Division_Code"].ToString();
            FrmDate = Request.QueryString["FrmDate"].ToString();
            ToDate = Request.QueryString["ToDate"].ToString();
            FrmDate = FrmDate.Substring(6, 4) + "-" + FrmDate.Substring(3, 2) + "-" + FrmDate.Substring(0, 2) + " 00:00:00";
            ToDate = ToDate.Substring(6, 4) + "-" + ToDate.Substring(3, 2) + "-" + ToDate.Substring(0, 2) + " 00:00:00";

        }
        strMode = strMode.Trim();

        string sMonth = getMonthName(cmonth) + " - " + cyear.ToString();

        if (strMode.Trim() == "View All DCR Date(s)")
        {
            lblTitle.Text = "Daily Call Report (<span style='color:Red'>" + "all Dates" + "</span>) view for the month of " + sMonth;
            if (!Page.IsPostBack)
            {
                lblView.Visible = true;
                dsDCR = dc.get_dcr_DCRPendingdate_Tuned(sf_code, cmonth, cyear);
                ddlDate.DataTextField = "Activity_Date";
                ddlDate.DataValueField = "Activity_Date";
                ddlDate.DataSource = dsDCR;
                ddlDate.DataBind();

                ddlDate.SelectedValue = DateTime.Now.Day + "/" + DateTime.Now.Month + "/" + DateTime.Now.Year;
               // ddlDate_SelectedIndexChanged(sender, e);
            }
            else
            {
                dsDCR = dc.get_dcr_DCRPendingdate_Tuned(sf_code, cmonth, cyear);
            }
            CreateDynamicTableDCRDate(cmonth, cyear, sf_code);
            //FillSalesForce(sf_code, cmonth, cyear);
            SalesForce sf = new SalesForce();
            DataSet dssf = sf.getSfName(sf_code);
            if (dssf.Tables[0].Rows.Count > 0)
            {
                lblHead.Text = lblHead.Text + Convert.ToString(dssf.Tables[0].Rows[0].ItemArray.GetValue(0).ToString()) + "  -  ";
            }
            //lblHead.Text = lblHead.Text + sMonth;
            lblHead.Visible = false;
            lblDate.Visible = true;
            ddlDate.Visible = true;
            btnSubmit.Visible = true;
            btnExcel.Visible = true;
        }
        else if (strMode == "Detailed View")
        {
            lblTitle.Text = "Daily Call Report (<span style='color:Red'>" + "Detail View" + "</span>) for the month of " + sMonth;
            CreateDynamicDCRDetailedView(cmonth, cyear, sf_code);
            //lblHead.Text = lblHead.Text + sMonth;
            lblHead.Visible = false;
            btnExcel.Visible = true;
            btnPrint.Visible = true;

        }




    }
    private void ExportButton()
    {
        btnClose.Visible = false;
        btnPrint.Visible = false;
        btnExcel.Visible = false;
        btnPDF.Visible = false;
    }

    private string getMonthName(int iMonth)
    {
        string sReturn = string.Empty;

        if (iMonth == 1)
        {
            sReturn = "January";
        }
        else if (iMonth == 2)
        {
            sReturn = "February";
        }
        else if (iMonth == 3)
        {
            sReturn = "March";
        }
        else if (iMonth == 4)
        {
            sReturn = "April";
        }
        else if (iMonth == 5)
        {
            sReturn = "May";
        }
        else if (iMonth == 6)
        {
            sReturn = "June";
        }
        else if (iMonth == 7)
        {
            sReturn = "July";
        }
        else if (iMonth == 8)
        {
            sReturn = "August";
        }
        else if (iMonth == 9)
        {
            sReturn = "September";
        }
        else if (iMonth == 10)
        {
            sReturn = "October";
        }
        else if (iMonth == 11)
        {
            sReturn = "November";
        }
        else if (iMonth == 12)
        {
            sReturn = "December";
        }
        return sReturn;
    }
     
    private void CreateDynamicTableDCRDate(int imonth, int iyear, string sf_code)
    {
        DCR dc = new DCR();

        dsDocDate = dc.get_DCR_View_All_Dates_View_Temp_Tuned(sf_code, imonth, iyear, div_code, 1, ""); //1-Listed Doctor

        dsDocChemist = dc.get_dcr_All_Dates_che_details_Tuned(sf_code, imonth, iyear, 2);

        dsDocUnlist = dc.get_DCR_All_Dates_unlst_doc_details_Tuned_New(sf_code, imonth, iyear, div_code, 4);

        dsDocStk = dc.get_dcr_All_Date_stk_details_Tuned(sf_code, imonth, iyear, 3); //3-Stockist

        dsDocHos = dc.get_dcr_ALL_Date_hos_details_Tuned(sf_code, imonth, iyear, 5); //5-Hospital
    }
    private void CreateDynamicDCRDetailedView(int imonth, int iyear, string sf_code)
    {
        try
        {

            DCR dc = new DCR();
            //dsDCR = dc.get_dcr_date(sf_code, imonth, iyear);
            dsDCR = dc.get_dcr_DCRPendingdate_DCRDetail(sf_code, imonth, iyear);
            if (dsDCR.Tables[0].Rows.Count > 0)
            {
                DCR dcsf = new DCR();
                DataSet dsName = new DataSet();
                dssf = dcsf.getSfName_HQ(sf_code);

                dsName = dcsf.sp_DcrViewNameGet(sf_code, imonth.ToString(), iyear.ToString());

                if (dssf.Tables[0].Rows.Count > 0)
                {
                    Sf_Name = dsName.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                    Sf_HQ = dssf.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                    sf_Designation = dssf.Tables[0].Rows[0].ItemArray.GetValue(2).ToString();
                }

                Table tbldetail_main3 = new Table();
                tbldetail_main3.BorderStyle = BorderStyle.None;
                tbldetail_main3.Width = 1100;

                TableRow tr_det_head_main3 = new TableRow();
                TableCell tc_det_head_main3 = new TableCell();
                tc_det_head_main3.Width = 100;
                Literal lit_det_main3 = new Literal();
                lit_det_main3.Text = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
                tc_det_head_main3.Controls.Add(lit_det_main3);
                tr_det_head_main3.Cells.Add(tc_det_head_main3);

                TableCell tc_det_head_main4 = new TableCell();
                tc_det_head_main4.Width = 1000;

                Table tbl = new Table();
                tbl.Width = 1000;

                TableRow tr_ff = new TableRow();
                TableCell tc_ff_name = new TableCell();
                tc_ff_name.BorderStyle = BorderStyle.None;
                tc_ff_name.Width = 500;
                Literal lit_ff_name = new Literal();
                lit_ff_name.Text = "<b>Field Force Name</b>" + "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" + Sf_Name.ToString();
                tc_ff_name.Controls.Add(lit_ff_name);
                tr_ff.Cells.Add(tc_ff_name);


                TableCell tc_Desgination = new TableCell();
                tc_Desgination.BorderStyle = BorderStyle.None;
                tc_Desgination.Width = 500;
                tc_Desgination.HorizontalAlign = HorizontalAlign.Right;
                Literal lit_Designation = new Literal();
                lit_Designation.Text = "<b>Designation </b>" + "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;" + sf_Designation.ToString();
                tc_Desgination.Controls.Add(lit_Designation);
                tr_ff.Cells.Add(tc_Desgination);


                TableCell tc_HQ = new TableCell();
                tc_HQ.BorderStyle = BorderStyle.None;
                tc_HQ.Width = 500;
                tc_HQ.HorizontalAlign = HorizontalAlign.Right;
                Literal lit_HQ = new Literal();
                lit_HQ.Text = "<b>Head Quarters</b>" + "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" + Sf_HQ.ToString();
                tc_HQ.Controls.Add(lit_HQ);
                tr_ff.Cells.Add(tc_HQ);

                tbl.Rows.Add(tr_ff);

                TableRow tr_dcr = new TableRow();
                tbl.Rows.Add(tr_dcr);

                tc_det_head_main4.Controls.Add(tbl);
                tr_det_head_main3.Cells.Add(tc_det_head_main4);
                tbldetail_main3.Rows.Add(tr_det_head_main3);

                //form1.Controls.Add(tbldetail_main3);
                ExportDiv.Controls.Add(tbldetail_main3);

                Table tbl_head_empty = new Table();
                TableRow tr_head_empty = new TableRow();
                TableCell tc_head_empty = new TableCell();
                Literal lit_head_empty = new Literal();
                lit_head_empty.Text = "<BR>";
                tc_head_empty.Controls.Add(lit_head_empty);
                tr_head_empty.Cells.Add(tc_head_empty);
                tbl_head_empty.Rows.Add(tr_head_empty);
                //form1.Controls.Add(tbl_head_empty);
                ExportDiv.Controls.Add(tbl_head_empty);

                Table tbldetail_main = new Table();
                tbldetail_main.BorderStyle = BorderStyle.None;
                tbldetail_main.GridLines = GridLines.Both;
                tbldetail_main.Width = 1000;
                //tbldetail_main.Style.Add("border-collapse", "collapse");
                //tbldetail_main.Style.Add("border", "solid 1px Black");
                tbldetail_main.Style.Add("margin-left", "100px");
                TableRow tr_det_head_main = new TableRow();
                //TableCell tc_det_head_main = new TableCell();
                //tc_det_head_main.Width = 100;
                //Literal lit_det_main = new Literal();
                //lit_det_main.Text = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
                //tc_det_head_main.Controls.Add(lit_det_main);
                //tr_det_head_main.Cells.Add(tc_det_head_main);                
                TableCell tc_det_head_main2 = new TableCell();
                tc_det_head_main2.Width = 1000;

                Table tbldetail = new Table();
                tbldetail.BorderStyle = BorderStyle.Solid;
                tbldetail.BorderWidth = 1;
                tbldetail.GridLines = GridLines.Both;
                tbldetail.Width = 1000;
                tbldetail.Style.Add("border-collapse", "collapse");
                tbldetail.Style.Add("border", "solid 1px Black");

                if (sf_code.Contains("MR"))
                {
                    dsdoc = dc.get_DCRView_Approved_All_Dates_new_Tuned(sf_code, cmonth.ToString(), cyear.ToString()); //1-Listed Doctor
                }
                else
                {
                    dsdoc = dc.get_DCRView_Approved_MGR_All_Dates_new_Tuned(sf_code, cmonth.ToString(), cyear.ToString()); //1-Listed Doctor
                }
                iCount = 0;
                if (dsdoc.Tables[0].Rows.Count > 0)
                {
                    TableRow tr_det_head = new TableRow();
                    TableCell tc_det_head_SNo = new TableCell();
                    tc_det_head_SNo.BorderStyle = BorderStyle.Solid;
                    tc_det_head_SNo.BorderWidth = 0;
                    tc_det_head_SNo.HorizontalAlign = HorizontalAlign.Center;
                    Literal lit_det_head_SNo = new Literal();
                    lit_det_head_SNo.Text = "<b>Date</b>";
                    //tc_det_head_SNo.BackColor = System.Drawing.ColorTranslator.FromHtml("#4DB8FF");
                    //tc_det_head_SNo.Style.Add("color", "White");
                    //tc_det_head_SNo.Style.Add("font-size", "10pt");
                    //tc_det_head_SNo.Style.Add("font-weight", "bold");
                    //tc_det_head_SNo.Style.Add("font-family", "Calibri");
                    tc_det_head_SNo.Attributes.Add("Class", "tr_det_head");
                    tc_det_head_SNo.Controls.Add(lit_det_head_SNo);
                    tr_det_head.Cells.Add(tc_det_head_SNo);

                    TableCell tc_det_head_Ses = new TableCell();
                    tc_det_head_Ses.BorderStyle = BorderStyle.Solid;
                    tc_det_head_Ses.BorderWidth = 1;
                    tc_det_head_Ses.HorizontalAlign = HorizontalAlign.Center;
                    //tc_det_head_Ses.Visible = false;
                    Literal lit_det_head_Ses = new Literal();
                    // lit_det_head_Ses.Text = "<b>Territory Worked</b>";
                    Territory terr = new Territory();
                    dsTerritory = terr.getWorkAreaName(div_code);
                    lit_det_head_Ses.Text = "<b>" + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString() + " Worked</b>";
                    tc_det_head_Ses.Attributes.Add("Class", "tr_det_head");
                    tc_det_head_Ses.Controls.Add(lit_det_head_Ses);
                    tr_det_head.Cells.Add(tc_det_head_Ses);

                    TableCell tc_det_head_doc = new TableCell();
                    tc_det_head_doc.BorderStyle = BorderStyle.Solid;
                    tc_det_head_doc.BorderWidth = 1;
                    tc_det_head_doc.HorizontalAlign = HorizontalAlign.Center;
                    Literal lit_det_head_doc = new Literal();
                    lit_det_head_doc.Text = "<b>Sub.Date</b>";
                    tc_det_head_doc.Attributes.Add("Class", "tr_det_head");
                    tc_det_head_doc.Controls.Add(lit_det_head_doc);
                    tr_det_head.Cells.Add(tc_det_head_doc);

                    TableCell tc_det_head_Start = new TableCell();
                    tc_det_head_Start.BorderStyle = BorderStyle.Solid;
                    tc_det_head_Start.BorderWidth = 1;
                    tc_det_head_Start.HorizontalAlign = HorizontalAlign.Center;
                    Literal lit_det_head_start = new Literal();
                    lit_det_head_start.Text = "<b>Start Time</b>";
                    tc_det_head_Start.Attributes.Add("Class", "tr_det_head");
                    tc_det_head_Start.Controls.Add(lit_det_head_start);
                    tr_det_head.Cells.Add(tc_det_head_Start);

                    TableCell tc_det_head_End = new TableCell();
                    tc_det_head_End.BorderStyle = BorderStyle.Solid;
                    tc_det_head_End.BorderWidth = 1;
                    tc_det_head_doc.HorizontalAlign = HorizontalAlign.Center;
                    Literal lit_det_head_End = new Literal();
                    lit_det_head_End.Text = "<b>End Time</b>";
                    tc_det_head_End.Attributes.Add("Class", "tr_det_head");
                    tc_det_head_End.Controls.Add(lit_det_head_End);
                    tr_det_head.Cells.Add(tc_det_head_End);

                    //TableCell tc_det_head_AR_Date = new TableCell();
                    //tc_det_head_AR_Date.BorderStyle = BorderStyle.Solid;
                    //tc_det_head_AR_Date.BorderWidth = 1;
                    //tc_det_head_AR_Date.HorizontalAlign = HorizontalAlign.Center;
                    //Literal lit_det_head_AR_Date = new Literal();
                    //lit_det_head_AR_Date.Text = "<b>App/Rej Date</b>";
                    //tc_det_head_AR_Date.Attributes.Add("Class", "tr_det_head");
                    //tc_det_head_AR_Date.Controls.Add(lit_det_head_AR_Date);
                    //tr_det_head.Cells.Add(tc_det_head_AR_Date);


                    TableCell tc_det_head_time = new TableCell();
                    tc_det_head_time.BorderStyle = BorderStyle.Solid;
                    tc_det_head_time.BorderWidth = 1;
                    tc_det_head_time.HorizontalAlign = HorizontalAlign.Center;
                    Literal lit_det_head_time = new Literal();
                    lit_det_head_time.Text = "<b>Work Type</b>";
                    tc_det_head_time.Attributes.Add("Class", "tr_det_head");
                    tc_det_head_time.Controls.Add(lit_det_head_time);
                    tr_det_head.Cells.Add(tc_det_head_time);

                    TableCell tc_det_HFday = new TableCell();
                    tc_det_HFday.BorderStyle = BorderStyle.Solid;
                    tc_det_HFday.BorderWidth = 1;
                    tc_det_HFday.Width = 200;
                    tc_det_HFday.HorizontalAlign = HorizontalAlign.Center;
                    Literal lit_det_HFday = new Literal();
                    lit_det_HFday.Text = "<b>Halfday-Work</b>";
                    tc_det_HFday.Attributes.Add("Class", "tr_det_head");
                    tc_det_HFday.Controls.Add(lit_det_HFday);
                    tr_det_head.Cells.Add(tc_det_HFday);


                    TableCell tc_det_head_ww = new TableCell();
                    tc_det_head_ww.BorderStyle = BorderStyle.Solid;
                    tc_det_head_ww.BorderWidth = 1;
                    tc_det_head_ww.Visible = false;
                    tc_det_head_ww.HorizontalAlign = HorizontalAlign.Center;
                    Literal lit_det_head_ww = new Literal();
                    lit_det_head_ww.Text = "<b>Worked With</b>";
                    tc_det_head_ww.Attributes.Add("Class", "tr_det_head");
                    tc_det_head_ww.Controls.Add(lit_det_head_ww);
                    tr_det_head.Cells.Add(tc_det_head_ww);

                    TableCell tc_det_head_visit = new TableCell();
                    tc_det_head_visit.BorderStyle = BorderStyle.Solid;
                    tc_det_head_visit.BorderWidth = 1;
                    tc_det_head_visit.HorizontalAlign = HorizontalAlign.Center;
                    Literal lit_det_head_visit = new Literal();
                    lit_det_head_visit.Text = "<b>Listed Dr(s) <br> Met</b>";
                    tc_det_head_visit.Attributes.Add("Class", "tr_det_head");
                    tc_det_head_visit.Controls.Add(lit_det_head_visit);
                    tr_det_head.Cells.Add(tc_det_head_visit);

                    TableCell tc_det_DOC_POB = new TableCell();
                    tc_det_DOC_POB.BorderStyle = BorderStyle.Solid;
                    tc_det_DOC_POB.BorderWidth = 1;
                    tc_det_DOC_POB.HorizontalAlign = HorizontalAlign.Center;
                    Literal lit_det_Doc_POB = new Literal();
                    lit_det_Doc_POB.Text = "<b>Listed Dr(s) <br> POB</b>";
                    tc_det_DOC_POB.Attributes.Add("Class", "tr_det_head");
                    tc_det_DOC_POB.Controls.Add(lit_det_Doc_POB);
                    tr_det_head.Cells.Add(tc_det_DOC_POB);

                    TableCell tc_det_head_catg = new TableCell();
                    tc_det_head_catg.BorderStyle = BorderStyle.Solid;
                    tc_det_head_catg.BorderWidth = 1;
                    tc_det_head_catg.HorizontalAlign = HorizontalAlign.Center;
                    Literal lit_det_head_catg = new Literal();
                    lit_det_head_catg.Text = "<b>Chemist <br> Met</b>";
                    tc_det_head_catg.Attributes.Add("Class", "tr_det_head");
                    tc_det_head_catg.Controls.Add(lit_det_head_catg);
                    tr_det_head.Cells.Add(tc_det_head_catg);

                    TableCell tc_det_head_POB = new TableCell();
                    tc_det_head_POB.BorderStyle = BorderStyle.Solid;
                    tc_det_head_POB.BorderWidth = 1;
                    tc_det_head_POB.HorizontalAlign = HorizontalAlign.Center;
                    //tc_det_head_POB.Visible = false;
                    Literal lit_det_head_spec = new Literal();
                    lit_det_head_spec.Text = "<b>Chemist <br> POB</b>";
                    tc_det_head_POB.Attributes.Add("Class", "tr_det_head");
                    tc_det_head_POB.Controls.Add(lit_det_head_spec);
                    tr_det_head.Cells.Add(tc_det_head_POB);

                    TableCell tc_det_head_hos = new TableCell();
                    tc_det_head_hos.BorderStyle = BorderStyle.Solid;
                    tc_det_head_hos.BorderWidth = 1;
                    tc_det_head_hos.HorizontalAlign = HorizontalAlign.Center;
                    Literal lit_det_head_hos = new Literal();
                    lit_det_head_hos.Text = "<b>Hospital <br> Met</b>";
                    tc_det_head_hos.Attributes.Add("Class", "tr_det_head");
                    tc_det_head_hos.Controls.Add(lit_det_head_hos);
                    tr_det_head.Cells.Add(tc_det_head_hos);

                    TableCell tc_det_head_cip = new TableCell();
                    tc_det_head_cip.BorderStyle = BorderStyle.Solid;
                    tc_det_head_cip.BorderWidth = 1;
                    tc_det_head_cip.HorizontalAlign = HorizontalAlign.Center;
                    Literal lit_det_head_cip = new Literal();
                    lit_det_head_cip.Text = "<b>CIP <br> Met</b>";
                    tc_det_head_cip.Attributes.Add("Class", "tr_det_head");
                    tc_det_head_cip.Controls.Add(lit_det_head_cip);
                    tr_det_head.Cells.Add(tc_det_head_cip);


                    //TableCell tc_det_hospital = new TableCell();
                    //tc_det_hospital.BorderStyle = BorderStyle.Solid;
                    //tc_det_hospital.BorderWidth = 1;
                    //tc_det_hospital.HorizontalAlign = HorizontalAlign.Center;
                    //Literal lit_det_hospital = new Literal();
                    //lit_det_hospital.Text = "<b>Hospital <br> Met</b>";
                    //tc_det_hospital.Attributes.Add("Class", "tr_det_head");
                    //tc_det_hospital.Controls.Add(lit_det_hospital);
                    //tr_det_head.Cells.Add(tc_det_hospital);

                    TableCell tc_det_head_prod = new TableCell();
                    tc_det_head_prod.BorderStyle = BorderStyle.Solid;
                    tc_det_head_prod.BorderWidth = 1;
                    tc_det_head_prod.HorizontalAlign = HorizontalAlign.Center;
                    Literal lit_det_head_prod = new Literal();
                    lit_det_head_prod.Text = "<b>Stockist <br> Met</b>";
                    tc_det_head_prod.Attributes.Add("Class", "tr_det_head");
                    tc_det_head_prod.Controls.Add(lit_det_head_prod);
                    tr_det_head.Cells.Add(tc_det_head_prod);

                    TableCell tc_det_head_gift = new TableCell();
                    tc_det_head_gift.BorderStyle = BorderStyle.Solid;
                    tc_det_head_gift.BorderWidth = 1;
                    tc_det_head_gift.HorizontalAlign = HorizontalAlign.Center;
                    Literal lit_det_head_gift = new Literal();
                    lit_det_head_gift.Text = "<b>Non Listed <br> Dr(s)Met</b>";
                    tc_det_head_gift.Attributes.Add("Class", "tr_det_head");
                    tc_det_head_gift.Controls.Add(lit_det_head_gift);
                    tr_det_head.Cells.Add(tc_det_head_gift);

                    TableCell tc_det_head_dayRemks = new TableCell();
                    tc_det_head_dayRemks.BorderStyle = BorderStyle.Solid;
                    tc_det_head_dayRemks.BorderWidth = 1;
                    tc_det_head_dayRemks.HorizontalAlign = HorizontalAlign.Center;
                    Literal lit_det_head_dayRemks = new Literal();
                    lit_det_head_dayRemks.Text = "<b>View Day Remarks</b>";
                    tc_det_head_dayRemks.Attributes.Add("Class", "tr_det_head");
                    tc_det_head_dayRemks.Controls.Add(lit_det_head_dayRemks);
                    tr_det_head.Cells.Add(tc_det_head_dayRemks);

                    tbldetail.Rows.Add(tr_det_head);

                    iCount = 0;
                    iFieldWrkCount = 0;
                    int iTotLstCal = 0;
                    double iTotChemPOB = 0.0;
                    int iTotHosCal = 0;
                    double iTotDocPOB = 0;
                    int iTotChemCal = 0;
                    int iTotHospCal = 0;
                    int iTotCipCal = 0;
                    int iTotStockCal = 0;
                    int iTotUnLstCal = 0;
                    int isum = 0;
                    double isumHosp = 0;
                    double isumCip = 0;
                    double isumChemPOB = 0.0;
                    double isumDOCPOB = 0;
                    int isumChem = 0;
                    int isumhosp = 0;
                    int isumStock = 0;
                    int isumUnLst = 0;

                    foreach (DataRow drdoctor in dsdoc.Tables[0].Rows)
                    {
                        strDelay = "";

                        SalesForce sf = new SalesForce();
                        DataSet dsVacant = new DataSet();
                        dsVacant = sf.CheckSFNameVacant_DCR_View(drdoctor["sf_code"].ToString(), imonth, iyear, drdoctor["Activity_Date"].ToString());
                        if (dsVacant.Tables[0].Rows.Count > 1)
                        {
                            //if (dsVacant.Tables[0].Rows[0]["SF_Name"].ToString() == Sf_Name)
                            //{
                            TableRow tr_det_Vacant = new TableRow();
                            TableCell tc_det_Vacant = new TableCell();
                            Literal lit_det_Vacant = new Literal();

                            int i = dsVacant.Tables[0].Rows.Count - 1;
                            string sf_name = dsVacant.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                            string[] str = sf_name.Split('(');
                            if (str.Length > 2)
                            {
                                lit_det_Vacant.Text = str[1];
                                lit_det_Vacant.Text = str[0] + lit_det_Vacant.Text.Replace(str[1], "<span style='color:Red'>" + "(" + str[1] + ")" + "</span>");
                            }
                            tc_det_Vacant.Attributes.Add("Class", "tbldetail_main");
                            //lit_det_Vacant.Text = dsVacant.Tables[0].Rows[0]["SF_Name"].ToString();
                            tc_det_Vacant.BorderStyle = BorderStyle.Solid;
                            tc_det_Vacant.HorizontalAlign = HorizontalAlign.Left;
                            tc_det_Vacant.VerticalAlign = VerticalAlign.Middle;
                            tc_det_Vacant.Width = 200;
                            tc_det_Vacant.ColumnSpan = 8;
                            //tc_det_Ses.BorderWidth = 1;
                            tc_det_Vacant.Controls.Add(lit_det_Vacant);
                            tr_det_Vacant.Cells.Add(tc_det_Vacant);
                            tbldetail.Rows.Add(tr_det_Vacant);
                            // }
                        }


                        TableRow tr_det_sno = new TableRow();
                        TableCell tc_det_SNo = new TableCell();
                        iCount += 1;
                        Literal lit_det_SNo = new Literal();
                        lit_det_SNo.Text = "<center>" + iCount.ToString() + "</center>";
                        tc_det_SNo.Visible = false;
                        tc_det_SNo.BorderStyle = BorderStyle.Solid;
                        //tc_det_SNo.BorderWidth = 1;
                        tc_det_SNo.Controls.Add(lit_det_SNo);
                        tr_det_sno.Cells.Add(tc_det_SNo);

                        TableCell tc_det_Ses = new TableCell();
                        HyperLink lit_det_Ses = new HyperLink();
                        lit_det_Ses.Text = drdoctor["Activity_Date"].ToString();
                        tc_det_Ses.Attributes.Add("Class", "tbldetail_main");

                        tc_det_Ses.BorderStyle = BorderStyle.Solid;
                        tc_det_Ses.HorizontalAlign = HorizontalAlign.Center;
                        tc_det_Ses.VerticalAlign = VerticalAlign.Middle;
                        //tc_det_Ses.BorderWidth = 1;
                        tc_det_Ses.Controls.Add(lit_det_Ses);
                        tr_det_sno.Cells.Add(tc_det_Ses);

                        TableCell tc_det_dr_name = new TableCell();
                        Literal lit_det_dr_name = new Literal();
                        //tc_det_dr_name.Visible = false;
                        if (drdoctor["che_POB_Name"].ToString() != "[]")
                        {
                            lit_det_dr_name.Text = "&nbsp;&nbsp;" + drdoctor["che_POB_Name"].ToString();
                        }
                        tc_det_dr_name.BorderStyle = BorderStyle.Solid;
                        tc_det_dr_name.Attributes.Add("Class", "tbldetail_main");
                        tc_det_dr_name.BorderWidth = 1;
                        tc_det_dr_name.Controls.Add(lit_det_dr_name);
                        tr_det_sno.Cells.Add(tc_det_dr_name);

                        TableCell tc_det_time = new TableCell();
                        Literal lit_det_time = new Literal();
                        lit_det_time.Text = "&nbsp;&nbsp;" + drdoctor["Submission_Date"].ToString();
                        tc_det_time.BorderStyle = BorderStyle.Solid;
                        tc_det_time.Attributes.Add("Class", "tbldetail_main");
                        //tc_det_time.BorderWidth = 1;
                        tc_det_time.Controls.Add(lit_det_time);
                        tr_det_sno.Cells.Add(tc_det_time);

                        TableCell tc_det_Start = new TableCell();
                        Literal lit_det_Start = new Literal();
                        lit_det_Start.Text = "&nbsp;&nbsp;" + drdoctor["Start_Time"].ToString();
                        tc_det_Start.BorderStyle = BorderStyle.Solid;
                        tc_det_Start.Attributes.Add("Class", "tbldetail_main");
                        //tc_det_time.BorderWidth = 1;
                        tc_det_Start.Controls.Add(lit_det_Start);
                        tr_det_sno.Cells.Add(tc_det_Start);


                        TableCell tc_det_End = new TableCell();
                        Literal lit_det_End = new Literal();
                        lit_det_End.Text = "&nbsp;&nbsp;" + drdoctor["End_Time"].ToString();
                        tc_det_End.BorderStyle = BorderStyle.Solid;
                        tc_det_End.Attributes.Add("Class", "tbldetail_main");
                        //tc_det_time.BorderWidth = 1;
                        tc_det_End.Controls.Add(lit_det_End);
                        tr_det_sno.Cells.Add(tc_det_End);

                        //TableCell tc_det_AR_Date = new TableCell();
                        //Literal lit_det_AR_Date = new Literal();
                        //lit_det_AR_Date.Text = "&nbsp;&nbsp;" + drdoctor["App_Reject"].ToString();
                        //tc_det_AR_Date.BorderStyle = BorderStyle.Solid;
                        //tc_det_AR_Date.Attributes.Add("Class", "tbldetail_main");
                        ////tc_det_time.BorderWidth = 1;
                        //tc_det_AR_Date.Controls.Add(lit_det_AR_Date);
                        //tr_det_sno.Cells.Add(tc_det_AR_Date);

                        string strWorktypeName = "";

                        if (sf_code.Contains("MR"))
                        {
                            strWorktypeName = drdoctor["Worktype_Name_B"].ToString();
                        }
                        else
                        {
                            strWorktypeName = drdoctor["Worktype_Name_M"].ToString();
                        }

                        DataSet dsDelay = new DataSet();

                        dsDelay = dc.get_DCR_Status_Delay_DCRView(drdoctor["sf_code"].ToString(), drdoctor["Activity_Date"].ToString(), cmonth, cyear);
                        if (dsDelay.Tables[0].Rows.Count == 0 || strWorktypeName == "Field Work")
                        {
                            if ((drdoctor["FieldWork_Indicator"].ToString().Trim() != "N" && drdoctor["FieldWork_Indicator"].ToString().Trim() != "W" && drdoctor["FieldWork_Indicator"].ToString().Trim() != "L" && drdoctor["FieldWork_Indicator"].ToString().Trim() != "H" && drdoctor["FieldWork_Indicator"].ToString().Trim() != ""))
                            {
                                iFieldWrkCount += 1;
                                sURL = "rptDCRViewApprovedDetails_New.aspx?sf_Name=" + "&sf_code=" + sf_code + "&Year=" + cyear + "&Month=" + cmonth + "&div_code=" + div_code + " &Day=" + lit_det_Ses.Text + "";

                                lit_det_Ses.Attributes["onclick"] = "window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                lit_det_Ses.NavigateUrl = "#";
                                lit_det_Ses.ForeColor = System.Drawing.ColorTranslator.FromHtml("#0052cc");
                                TableCell tc_det_work = new TableCell();
                                Literal lit_det_work = new Literal();

                                dsDelay = dc.get_DCR_Status_Delay_DCRView(drdoctor["sf_code"].ToString(), drdoctor["Activity_Date"].ToString(), cmonth, cyear);
                                if (dsDelay.Tables[0].Rows.Count > 0)
                                {
                                    strDelay = "<span style='color:red;font-family:Verdana'>( " + dsDelay.Tables[0].Rows[0][0].ToString() + " )";
                                }

                                if (drdoctor["Temp"].ToString() == "1")
                                {
                                    strDelay = "<span style='color:red;font-family:Verdana'> ( " + "Approval Pending" + " ) </span>";
                                }
                                else if (drdoctor["Temp"].ToString() == "2")
                                {
                                    strDelay = "<span style='color:red;font-family:Verdana'> ( " + "Disapproved" + " ) </span>";
                                }
                                else if (drdoctor["Temp"].ToString() == "3")
                                {
                                    strDelay = "<span style='color:red;font-family:Verdana'> ( " + "Edit - ReEntry" + " ) </span>";
                                }

                                if (sf_code.Contains("MR"))
                                {
                                    lit_det_work.Text = "&nbsp;&nbsp;" + drdoctor["Worktype_Name_B"].ToString() + strDelay;
                                }
                                else
                                {
                                    lit_det_work.Text = "&nbsp;&nbsp;" + drdoctor["Worktype_Name_M"].ToString() + strDelay;
                                }
                                tc_det_work.BorderStyle = BorderStyle.Solid;
                                tc_det_work.Attributes.Add("Class", "tbldetail_main");
                                tc_det_work.Width = 190;
                                //tc_det_work.BorderWidth = 1;
                                tc_det_work.Controls.Add(lit_det_work);
                                tr_det_sno.Cells.Add(tc_det_work);

                                TableCell tc_det_HFWork = new TableCell();
                                Literal lit_det_HFWork = new Literal();
                                lit_det_HFWork.Text = "&nbsp;&nbsp;" + drdoctor["Half_Day_FW"].ToString();
                                tc_det_HFWork.BorderStyle = BorderStyle.Solid;
                                tc_det_HFWork.Width = 200;
                                tc_det_HFWork.Attributes.Add("Class", "tbldetail_main");
                                tc_det_HFWork.Controls.Add(lit_det_HFWork);
                                tr_det_sno.Cells.Add(tc_det_HFWork);

                                TableCell tc_det_lvisit = new TableCell();
                                Literal lit_det_lvisit = new Literal();
                                lit_det_lvisit.Text = "0"; // drdoctor["lvisit"].ToString();
                                tc_det_lvisit.BorderStyle = BorderStyle.Solid;
                                tc_det_lvisit.Attributes.Add("Class", "tbldetail_main");
                                //tc_det_lvisit.BorderWidth = 1;
                                tc_det_lvisit.Visible = false;
                                tc_det_lvisit.Controls.Add(lit_det_lvisit);
                                tr_det_sno.Cells.Add(tc_det_lvisit);

                                TableCell tc_det_spec = new TableCell();
                                HyperLink Hyllit_det_spec = new HyperLink();
                                Hyllit_det_spec.Text = drdoctor["doc_cnt"].ToString();
                                if (Hyllit_det_spec.Text != "0")
                                {
                                    sURL = "rptDCRViewCompleted.aspx?sf_Name=" + "&sf_code=" + sf_code + "&Year=" + cyear + "&Month=" + cmonth + "&Day=" + lit_det_Ses.Text + "&Type=" + 1 + "";

                                    Hyllit_det_spec.Attributes["onclick"] = "window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                    Hyllit_det_spec.NavigateUrl = "#";
                                }
                                tc_det_spec.BorderStyle = BorderStyle.Solid;
                                tc_det_spec.HorizontalAlign = HorizontalAlign.Center;
                                tc_det_spec.Attributes.Add("Class", "tbldetail_main");
                                //tc_det_spec.BorderWidth = 1;
                                tc_det_spec.Controls.Add(Hyllit_det_spec);
                                tr_det_sno.Cells.Add(tc_det_spec);

                                iTotLstCal += Convert.ToInt16(Hyllit_det_spec.Text);

                                TableCell tc_det_DOC_POB_Value = new TableCell();
                                Literal lit_det_DOC_POB = new Literal();

                                if (drdoctor["Doc_POB"].ToString().ToString() != "")
                                {
                                    lit_det_DOC_POB.Text = drdoctor["Doc_POB"].ToString().ToString();
                                }
                                else
                                {
                                    lit_det_DOC_POB.Text = "0";
                                }
                                tc_det_DOC_POB_Value.BorderStyle = BorderStyle.Solid;
                                tc_det_DOC_POB_Value.Attributes.Add("Class", "tbldetail_main");
                                //tc_det_head_POB.Visible = false;
                                tc_det_DOC_POB_Value.HorizontalAlign = HorizontalAlign.Center;
                                tc_det_DOC_POB_Value.BorderWidth = 1;
                                tc_det_DOC_POB_Value.Controls.Add(lit_det_DOC_POB);
                                tr_det_sno.Cells.Add(tc_det_DOC_POB_Value);

                                iTotDocPOB += Convert.ToDouble(lit_det_DOC_POB.Text);

                                TableCell tc_det_prod = new TableCell();
                                HyperLink hyllit_det_prod = new HyperLink();
                                hyllit_det_prod.Text = drdoctor["che_cnt"].ToString().ToString();
                                if (hyllit_det_prod.Text != "0")
                                {
                                    sURL = "rptDCRViewCompleted.aspx?sf_Name=" + "&sf_code=" + sf_code + "&Year=" + cyear + "&Month=" + cmonth + "&Day=" + lit_det_Ses.Text + "&Type=" + 2 + "";
                                    hyllit_det_prod.Attributes["onclick"] = "javascript:window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                    hyllit_det_prod.NavigateUrl = "#";

                                }
                                tc_det_prod.BorderStyle = BorderStyle.Solid;
                                tc_det_prod.HorizontalAlign = HorizontalAlign.Center;
                                tc_det_prod.Attributes.Add("Class", "tbldetail_main");
                                tc_det_prod.BorderWidth = 1;
                                tc_det_prod.Controls.Add(hyllit_det_prod);
                                tr_det_sno.Cells.Add(tc_det_prod);

                                iTotChemCal += Convert.ToInt16(hyllit_det_prod.Text);

                                TableCell tc_det_Che_POB = new TableCell();
                                Literal lit_det_Che_POB = new Literal();

                                if (drdoctor["che_POB"].ToString().ToString() != "")
                                {
                                    lit_det_Che_POB.Text = drdoctor["che_POB"].ToString().ToString();
                                }
                                else
                                {
                                    lit_det_Che_POB.Text = "0";
                                }
                                tc_det_Che_POB.BorderStyle = BorderStyle.Solid;
                                tc_det_Che_POB.Attributes.Add("Class", "tbldetail_main");
                                //tc_det_head_POB.Visible = false;
                                tc_det_Che_POB.HorizontalAlign = HorizontalAlign.Center;
                                tc_det_Che_POB.BorderWidth = 1;
                                tc_det_Che_POB.Controls.Add(lit_det_Che_POB);
                                tr_det_sno.Cells.Add(tc_det_Che_POB);

                                iTotChemPOB += Convert.ToDouble(lit_det_Che_POB.Text);

                                TableCell tc_det_hos = new TableCell();
                                HyperLink hyllit_det_hos = new HyperLink();
                                hyllit_det_hos.Text = drdoctor["hos_cnt"].ToString().ToString();
                                if (hyllit_det_hos.Text != "0")
                                {
                                    sURL = "rptDCRViewCompleted.aspx?sf_Name=" + "&sf_code=" + sf_code + "&Year=" + cyear + "&Month=" + cmonth + "&Day=" + lit_det_Ses.Text + "&Type=" + 5 + "";
                                    hyllit_det_hos.Attributes["onclick"] = "javascript:window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                    hyllit_det_hos.NavigateUrl = "#";

                                }
                                tc_det_hos.BorderStyle = BorderStyle.Solid;
                                tc_det_hos.HorizontalAlign = HorizontalAlign.Center;
                                tc_det_hos.Attributes.Add("Class", "tbldetail_main");
                                tc_det_hos.BorderWidth = 1;
                                tc_det_hos.Controls.Add(hyllit_det_hos);
                                tr_det_sno.Cells.Add(tc_det_hos);

                                iTotHospCal += Convert.ToInt16(hyllit_det_hos.Text);

                                TableCell tc_det_cip = new TableCell();
                                HyperLink hyllit_det_cip = new HyperLink();
                                hyllit_det_cip.Text = drdoctor["cip_cnt"].ToString().ToString();
                                if (hyllit_det_cip.Text != "0")
                                {
                                    sURL = "rptDCRViewCompleted.aspx?sf_Name=" + "&sf_code=" + sf_code + "&Year=" + cyear + "&Month=" + cmonth + "&Day=" + lit_det_Ses.Text + "&Type=" + 6 + "";
                                    hyllit_det_cip.Attributes["onclick"] = "javascript:window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                    hyllit_det_cip.NavigateUrl = "#";

                                }
                                tc_det_cip.BorderStyle = BorderStyle.Solid;
                                tc_det_cip.HorizontalAlign = HorizontalAlign.Center;
                                tc_det_cip.Attributes.Add("Class", "tbldetail_main");
                                tc_det_cip.BorderWidth = 1;
                                tc_det_cip.Controls.Add(hyllit_det_cip);
                                tr_det_sno.Cells.Add(tc_det_cip);

                                iTotCipCal += Convert.ToInt16(hyllit_det_cip.Text);


                                //TableCell tc_hos_prod = new TableCell(); //hospital_cnt
                                //HyperLink hyllit_hos_prod = new HyperLink();
                                //hyllit_hos_prod.Text = drdoctor["hos_cnt"].ToString().ToString();
                                //if (hyllit_hos_prod.Text != "0")
                                //{
                                //    sURL = "rptDCRViewCompleted.aspx?sf_Name=" + "&sf_code=" + sf_code + "&Year=" + cyear + "&Month=" + cmonth + "&Day=" + lit_det_Ses.Text + "&Type=" + 5 + "";
                                //    hyllit_hos_prod.Attributes["onclick"] = "javascript:window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                //    hyllit_hos_prod.NavigateUrl = "#";

                                //}
                                //tc_hos_prod.BorderStyle = BorderStyle.Solid;
                                //tc_hos_prod.HorizontalAlign = HorizontalAlign.Center;
                                //tc_hos_prod.Attributes.Add("Class", "tbldetail_main");
                                //tc_hos_prod.BorderWidth = 1;
                                //tc_hos_prod.Controls.Add(hyllit_hos_prod);
                                //tr_det_sno.Cells.Add(tc_hos_prod);

                                //iTotHosCal += Convert.ToInt16(hyllit_hos_prod.Text);

                                TableCell tc_det_gift = new TableCell();
                                HyperLink hyllit_det_gift = new HyperLink();
                                hyllit_det_gift.Text = drdoctor["stk_cnt"].ToString();
                                if (hyllit_det_gift.Text != "0")
                                {
                                    sURL = "rptDCRViewCompleted.aspx?sf_Name=" + "&sf_code=" + sf_code + "&Year=" + cyear + "&Month=" + cmonth + "&Day=" + lit_det_Ses.Text + "&Type=" + 3 + "";

                                    hyllit_det_gift.Attributes["onclick"] = "javascript:window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                    hyllit_det_gift.NavigateUrl = "#";
                                }
                                tc_det_gift.BorderStyle = BorderStyle.Solid;
                                tc_det_gift.HorizontalAlign = HorizontalAlign.Center;
                                tc_det_gift.Attributes.Add("Class", "tbldetail_main");
                                tc_det_gift.BorderWidth = 1;
                                tc_det_gift.Controls.Add(hyllit_det_gift);
                                tr_det_sno.Cells.Add(tc_det_gift);

                                iTotStockCal += Convert.ToInt16(hyllit_det_gift.Text);

                                TableCell tc_det_UnDoc = new TableCell();
                                HyperLink hyllit_det_UnDoc = new HyperLink();
                                hyllit_det_UnDoc.Text = drdoctor["Undoc_cnt"].ToString();
                                if (hyllit_det_UnDoc.Text != "0")
                                {
                                    sURL = "rptDCRViewCompleted.aspx?sf_Name=" + "&sf_code=" + sf_code + "&Year=" + cyear + "&Month=" + cmonth + "&Day=" + lit_det_Ses.Text + "&Type=" + 4 + "";

                                    hyllit_det_UnDoc.Attributes["onclick"] = "javascript:window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                    hyllit_det_UnDoc.NavigateUrl = "#";
                                }

                                tc_det_UnDoc.BorderStyle = BorderStyle.Solid;
                                tc_det_UnDoc.HorizontalAlign = HorizontalAlign.Center;
                                tc_det_UnDoc.Attributes.Add("Class", "tbldetail_main");
                                //tc_det_UnDoc.BorderWidth = 1;
                                tc_det_UnDoc.Controls.Add(hyllit_det_UnDoc);
                                tr_det_sno.Cells.Add(tc_det_UnDoc);
                                iTotUnLstCal += Convert.ToInt16(hyllit_det_UnDoc.Text);

                            }
                            else
                            {
                                TableCell tc_det_NonFwk = new TableCell();
                                Literal lit_det_NonFwk = new Literal();

                                if (drdoctor["Temp"].ToString() == "1")
                                {
                                    strDelay = "<span style='color:red;font-family:Verdana'> ( " + "Approval Pending" + " ) </span>";
                                }
                                else if (drdoctor["Temp"].ToString() == "2")
                                {
                                    strDelay = "<span style='color:red;font-family:Verdana'> ( " + "Disapproved" + " ) </span>";
                                }
                                else if (drdoctor["Temp"].ToString() == "3")
                                {
                                    strDelay = "<span style='color:red;font-family:Verdana'> ( " + "Edit - ReEntry" + " ) </span>";
                                }
                                else if (drdoctor["Temp"].ToString() == "5")
                                {
                                    strDelay = "<span style='color:red;font-family:Verdana'> ( " + "Missing Date" + " ) </span>";
                                }
                                else if (drdoctor["Temp"].ToString() == "6")
                                {
                                    strDelay = "<span style='color:red;font-family:Verdana'> ( " + "Missed Released" + " ) </span>";
                                }


                                if (sf_code.Contains("MR"))
                                {
                                    lit_det_NonFwk.Text = "&nbsp;&nbsp;" + drdoctor["Worktype_Name_B"].ToString() + strDelay;
                                }
                                else
                                {
                                    lit_det_NonFwk.Text = "&nbsp;&nbsp;" + drdoctor["Worktype_Name_M"].ToString() + strDelay;
                                }
                                tc_det_NonFwk.BorderStyle = BorderStyle.Solid;
                                tc_det_NonFwk.BackColor = System.Drawing.ColorTranslator.FromHtml("#B2E0E6");
                                tc_det_NonFwk.Attributes.Add("Class", "tbldetail_main");
                                tc_det_NonFwk.ColumnSpan = 10;
                                tc_det_NonFwk.Controls.Add(lit_det_NonFwk);
                                tr_det_sno.Cells.Add(tc_det_NonFwk);
                            }

                            TableCell tc_det_day = new TableCell();
                            Literal lit_det_day = new Literal();
                            lit_det_day.Text = "&nbsp;&nbsp;" + drdoctor["Remarks"].ToString();
                            tc_det_day.BorderStyle = BorderStyle.Solid;
                            tc_det_day.Attributes.Add("Class", "tbldetail_main");
                            //tc_det_time.BorderWidth = 1;
                            tc_det_day.Controls.Add(lit_det_day);
                            tr_det_sno.Cells.Add(tc_det_day);

                            tbldetail.Rows.Add(tr_det_sno);

                            tc_det_head_main2.Controls.Add(tbldetail);
                            tr_det_head_main.Cells.Add(tc_det_head_main2);
                            tbldetail_main.Rows.Add(tr_det_head_main);

                            //form1.Controls.Add(tbldetail_main);
                            ExportDiv.Controls.Add(tbldetail_main);
                        }
                        else
                        {


                            if (dsDelay.Tables[0].Rows.Count > 0)
                            {
                                strDelay = "<span style='color:red'> " + dsDelay.Tables[0].Rows[0][0].ToString() + " ";
                            }

                            TableCell tc_det_NonFwk = new TableCell();
                            Literal lit_det_NonFwk = new Literal();

                            if (sf_code.Contains("MR"))
                            {
                                lit_det_NonFwk.Text = "&nbsp;&nbsp;" + drdoctor["Worktype_Name_B"].ToString() + strDelay;
                            }
                            else
                            {
                                lit_det_NonFwk.Text = "&nbsp;&nbsp;" + drdoctor["Worktype_Name_M"].ToString() + strDelay;
                            }
                            tc_det_NonFwk.BorderStyle = BorderStyle.Solid;
                            tc_det_NonFwk.BackColor = System.Drawing.ColorTranslator.FromHtml("#B2E0E6");
                            tc_det_NonFwk.Attributes.Add("Class", "tbldetail_main");
                            tc_det_NonFwk.ColumnSpan = 11;
                            tc_det_NonFwk.Controls.Add(lit_det_NonFwk);
                            tr_det_sno.Cells.Add(tc_det_NonFwk);
                        }

                        tbldetail.Rows.Add(tr_det_sno);

                        tc_det_head_main2.Controls.Add(tbldetail);
                        tr_det_head_main.Cells.Add(tc_det_head_main2);
                        tbldetail_main.Rows.Add(tr_det_head_main);

                        //form1.Controls.Add(tbldetail_main);
                        ExportDiv.Controls.Add(tbldetail_main);
                    }
                    TableRow tr_total = new TableRow();

                    TableCell tc_Count_Total = new TableCell();
                    tc_Count_Total.BorderStyle = BorderStyle.Solid;
                    tc_Count_Total.BorderWidth = 1;
                    //tc_catg_Total.Width = 25;
                    Literal lit_Count_Total = new Literal();
                    lit_Count_Total.Text = "<center>Total</center>";
                    tc_Count_Total.Controls.Add(lit_Count_Total);
                    tc_Count_Total.Font.Bold.ToString();
                    tc_Count_Total.BackColor = System.Drawing.Color.White;
                    tc_Count_Total.Attributes.Add("Class", "tbldetail_main");
                    tc_Count_Total.ColumnSpan = 7;
                    tc_Count_Total.Style.Add("text-align", "left");
                    tc_Count_Total.Style.Add("font-family", "Calibri");
                    tc_Count_Total.Style.Add("font-size", "10pt");

                    tr_total.Cells.Add(tc_Count_Total);

                    int[] arrTotDoc = new int[] { iTotLstCal };

                    for (int i = 0; i < arrTotDoc.Length; i++)
                    {
                        isum += arrTotDoc[i];
                    }

                    decimal RoundLstCal = new decimal();

                    double LstCal = (double)iTotLstCal / iFieldWrkCount;
                    if (LstCal.ToString() != "NaN")
                    {
                        RoundLstCal = Math.Round((decimal)LstCal, 2);
                    }

                    TableCell tc_Lst_Count_Total = new TableCell();
                    tc_Lst_Count_Total.BorderStyle = BorderStyle.Solid;
                    tc_Lst_Count_Total.BorderWidth = 1;
                    //tc_catg_Total.Width = 25;
                    Literal lit_Lst_Count_Total = new Literal();
                    lit_Lst_Count_Total.Text = Convert.ToString(RoundLstCal);
                    tc_Lst_Count_Total.Controls.Add(lit_Lst_Count_Total);
                    tc_Lst_Count_Total.HorizontalAlign = HorizontalAlign.Center;
                    tc_Lst_Count_Total.VerticalAlign = VerticalAlign.Middle;
                    tc_Lst_Count_Total.Attributes.Add("Class", "tbldetail_main");
                    tc_Lst_Count_Total.Font.Bold.ToString();
                    tc_Lst_Count_Total.Style.Add("color", "Red");
                    tc_Lst_Count_Total.Style.Add("background-color", "#ffe4b5");
                    //tc_Lst_Count_Total.Style.Add("text-align", "left");
                    //tc_Lst_Count_Total.Style.Add("font-family", "Calibri");
                    //tc_Lst_Count_Total.Style.Add("font-size", "10pt");
                    tr_total.Cells.Add(tc_Lst_Count_Total);

                    double[] arrtotDocPOB = new double[] { iTotDocPOB };

                    for (int i = 0; i < arrtotDocPOB.Length; i++)
                    {
                        isumDOCPOB += arrtotDocPOB[i];
                    }

                    TableCell DOC_POB_Count_Total = new TableCell();
                    DOC_POB_Count_Total.BorderStyle = BorderStyle.Solid;
                    DOC_POB_Count_Total.BorderWidth = 1;
                    //tc_catg_Total.Width = 25;
                    Literal lit_DOC_POB_Count_Total = new Literal();
                    lit_DOC_POB_Count_Total.Text = Convert.ToString(isumDOCPOB);
                    DOC_POB_Count_Total.Controls.Add(lit_DOC_POB_Count_Total);
                    DOC_POB_Count_Total.HorizontalAlign = HorizontalAlign.Center;
                    DOC_POB_Count_Total.Attributes.Add("Class", "tbldetail_main");
                    DOC_POB_Count_Total.Font.Bold.ToString();
                    DOC_POB_Count_Total.Style.Add("color", "Red");
                    DOC_POB_Count_Total.Style.Add("background-color", "#ffe4b5");
                    //tc_Stock_Count_Total.Style.Add("text-align", "left");
                    //tc_Stock_Count_Total.Style.Add("font-family", "Calibri");
                    //tc_Stock_Count_Total.Style.Add("font-size", "10pt");
                    tr_total.Cells.Add(DOC_POB_Count_Total);

                    int[] arrTotChem = new int[] { iTotChemCal };

                    for (int i = 0; i < arrTotChem.Length; i++)
                    {
                        isumChem += arrTotChem[i];
                    }

                    decimal RoundChemCal = new decimal();

                    double ChemCal = (double)iTotChemCal / iFieldWrkCount;
                    if (ChemCal.ToString() != "NaN")
                    {
                        RoundChemCal = Math.Round((decimal)ChemCal, 2);
                    }

                    TableCell tc_Chem_Count_Total = new TableCell();
                    tc_Chem_Count_Total.BorderStyle = BorderStyle.Solid;
                    tc_Chem_Count_Total.BorderWidth = 1;
                    //tc_catg_Total.Width = 25;
                    Literal lit_Chem_Count_Total = new Literal();
                    lit_Chem_Count_Total.Text = Convert.ToString(RoundChemCal);
                    tc_Chem_Count_Total.Controls.Add(lit_Chem_Count_Total);
                    tc_Chem_Count_Total.HorizontalAlign = HorizontalAlign.Center;
                    tc_Chem_Count_Total.Attributes.Add("Class", "tbldetail_main");
                    tc_Chem_Count_Total.Font.Bold.ToString();
                    tc_Chem_Count_Total.Style.Add("color", "Red");
                    tc_Chem_Count_Total.Style.Add("background-color", "#ffe4b5");
                    //tc_Chem_Count_Total.Style.Add("text-align", "left");
                    //tc_Chem_Count_Total.Style.Add("font-family", "Calibri");
                    //tc_Chem_Count_Total.Style.Add("font-size", "10pt");
                    tr_total.Cells.Add(tc_Chem_Count_Total);

                    double[] arrtotChemPOB = new double[] { iTotChemPOB };

                    for (int i = 0; i < arrtotChemPOB.Length; i++)
                    {
                        isumChemPOB += arrtotChemPOB[i];
                    }

                    TableCell Chemist_POB_Count_Total = new TableCell();
                    Chemist_POB_Count_Total.BorderStyle = BorderStyle.Solid;
                    Chemist_POB_Count_Total.BorderWidth = 1;
                    //tc_catg_Total.Width = 25;
                    Literal lit_Chem_POB_Count_Total = new Literal();
                    lit_Chem_POB_Count_Total.Text = Convert.ToString(isumChemPOB);
                    Chemist_POB_Count_Total.Controls.Add(lit_Chem_POB_Count_Total);
                    Chemist_POB_Count_Total.HorizontalAlign = HorizontalAlign.Center;
                    Chemist_POB_Count_Total.Attributes.Add("Class", "tbldetail_main");
                    Chemist_POB_Count_Total.Font.Bold.ToString();
                    Chemist_POB_Count_Total.Style.Add("color", "Red");
                    Chemist_POB_Count_Total.Style.Add("background-color", "#ffe4b5");
                    //tc_Stock_Count_Total.Style.Add("text-align", "left");
                    //tc_Stock_Count_Total.Style.Add("font-family", "Calibri");
                    //tc_Stock_Count_Total.Style.Add("font-size", "10pt");
                    tr_total.Cells.Add(Chemist_POB_Count_Total);

                    int[] arrtotHosp = new int[] { iTotHospCal };

                    for (int i = 0; i < arrtotHosp.Length; i++)
                    {
                        isumHosp += arrtotHosp[i];
                    }

                    decimal RoundHospCal = new decimal();

                    double HospCal = (double)iTotHospCal / iFieldWrkCount;
                    if (HospCal.ToString() != "NaN")
                    {
                        RoundHospCal = Math.Round((decimal)HospCal, 2);
                    }


                    TableCell Hospital_Total = new TableCell();
                    Hospital_Total.BorderStyle = BorderStyle.Solid;
                    Hospital_Total.BorderWidth = 1;
                    //tc_catg_Total.Width = 25;
                    Literal lit_Hospital_Count_Total = new Literal();
                    lit_Hospital_Count_Total.Text = Convert.ToString(RoundHospCal);
                    Hospital_Total.Controls.Add(lit_Hospital_Count_Total);
                    Hospital_Total.HorizontalAlign = HorizontalAlign.Center;
                    Hospital_Total.Attributes.Add("Class", "tbldetail_main");
                    Hospital_Total.Font.Bold.ToString();
                    Hospital_Total.Style.Add("color", "Red");
                    Hospital_Total.Style.Add("background-color", "#ffe4b5");
                    //tc_Stock_Count_Total.Style.Add("text-align", "left");
                    //tc_Stock_Count_Total.Style.Add("font-family", "Calibri");
                    //tc_Stock_Count_Total.Style.Add("font-size", "10pt");
                    tr_total.Cells.Add(Hospital_Total);

                    int[] arrtotCip = new int[] { iTotCipCal };

                    for (int i = 0; i < arrtotCip.Length; i++)
                    {
                        isumCip += arrtotCip[i];
                    }

                    decimal RoundCipCal = new decimal();

                    double CipCal = (double)iTotCipCal / iFieldWrkCount;
                    if (CipCal.ToString() != "NaN")
                    {
                        RoundCipCal = Math.Round((decimal)CipCal, 2);
                    }

                    TableCell CIP_Total = new TableCell();
                    CIP_Total.BorderStyle = BorderStyle.Solid;
                    CIP_Total.BorderWidth = 1;
                    //tc_catg_Total.Width = 25;
                    Literal lit_CIP_Count_Total = new Literal();
                    lit_CIP_Count_Total.Text = Convert.ToString(RoundCipCal);
                    CIP_Total.Controls.Add(lit_CIP_Count_Total);
                    CIP_Total.HorizontalAlign = HorizontalAlign.Center;
                    CIP_Total.Attributes.Add("Class", "tbldetail_main");
                    CIP_Total.Font.Bold.ToString();
                    CIP_Total.Style.Add("color", "Red");
                    CIP_Total.Style.Add("background-color", "#ffe4b5");
                    //tc_Stock_Count_Total.Style.Add("text-align", "left");
                    //tc_Stock_Count_Total.Style.Add("font-family", "Calibri");
                    //tc_Stock_Count_Total.Style.Add("font-size", "10pt");
                    tr_total.Cells.Add(CIP_Total);

                    int[] arrtotStock = new int[] { iTotStockCal };

                    for (int i = 0; i < arrtotStock.Length; i++)
                    {
                        isumStock += arrtotStock[i];
                    }

                    decimal RoundStockCal = new decimal();

                    double StockCal = (double)iTotStockCal / iFieldWrkCount;
                    if (StockCal.ToString() != "NaN")
                    {
                        RoundStockCal = Math.Round((decimal)StockCal, 2);
                    }

                    TableCell tc_Stock_Count_Total = new TableCell();
                    tc_Stock_Count_Total.BorderStyle = BorderStyle.Solid;
                    tc_Stock_Count_Total.BorderWidth = 1;
                    //tc_catg_Total.Width = 25;
                    Literal lit_Stock_Count_Total = new Literal();
                    lit_Stock_Count_Total.Text = Convert.ToString(RoundStockCal);
                    tc_Stock_Count_Total.Controls.Add(lit_Stock_Count_Total);
                    tc_Stock_Count_Total.HorizontalAlign = HorizontalAlign.Center;
                    tc_Stock_Count_Total.Attributes.Add("Class", "tbldetail_main");
                    tc_Stock_Count_Total.Font.Bold.ToString();
                    //tc_Stock_Count_Total.BackColor = System.Drawing.Color.White;
                    tc_Stock_Count_Total.Style.Add("color", "Red");
                    tc_Stock_Count_Total.Style.Add("background-color", "#ffe4b5");
                    //tc_Stock_Count_Total.Style.Add("text-align", "left");
                    //tc_Stock_Count_Total.Style.Add("font-family", "Calibri");
                    //tc_Stock_Count_Total.Style.Add("font-size", "10pt");
                    tr_total.Cells.Add(tc_Stock_Count_Total);

                    int[] arrtotUnLst = new int[] { iTotUnLstCal };

                    for (int i = 0; i < arrtotUnLst.Length; i++)
                    {
                        isumUnLst += arrtotUnLst[i];
                    }

                    decimal RoundUnLstCal = new decimal();

                    double UnLstCal = (double)iTotUnLstCal / iFieldWrkCount;

                    if (UnLstCal.ToString() != "NaN")
                    {
                        RoundUnLstCal = Math.Round((decimal)UnLstCal, 2);
                    }

                    TableCell tc_UnLst_Count_Total = new TableCell();
                    tc_UnLst_Count_Total.BorderStyle = BorderStyle.Solid;
                    tc_UnLst_Count_Total.BorderWidth = 1;
                    //tc_catg_Total.Width = 25;
                    Literal lit_UnLst_Count_Total = new Literal();
                    lit_UnLst_Count_Total.Text = Convert.ToString(RoundUnLstCal);
                    tc_UnLst_Count_Total.Controls.Add(lit_UnLst_Count_Total);
                    tc_UnLst_Count_Total.HorizontalAlign = HorizontalAlign.Center;
                    tc_UnLst_Count_Total.Attributes.Add("Class", "tbldetail_main");
                    tc_UnLst_Count_Total.Font.Bold.ToString();
                    //tc_UnLst_Count_Total.BackColor = System.Drawing.Color.White;
                    tc_UnLst_Count_Total.Style.Add("color", "Red");
                    tc_UnLst_Count_Total.Style.Add("background-color", "#ffe4b5");
                    //tc_UnLst_Count_Total.Style.Add("text-align", "left");
                    //tc_UnLst_Count_Total.Style.Add("font-family", "Calibri");
                    //tc_UnLst_Count_Total.Style.Add("font-size", "10pt");
                    tr_total.Cells.Add(tc_UnLst_Count_Total);

                    tbldetail.Rows.Add(tr_total);

                    tc_det_head_main2.Controls.Add(tbldetail);
                    tr_det_head_main.Cells.Add(tc_det_head_main2);
                    tbldetail_main.Rows.Add(tr_det_head_main);

                    //form1.Controls.Add(tbldetail_main);
                    ExportDiv.Controls.Add(tbldetail_main);
                }
            }
            else
            {
                //lblHead.Visible = true;
                //lblHead.Style.Add("margin-top", "80px");
                //lblHead.Text = "No Record Found";

                pnlbutton.Visible = false;

                Table tbldetail_mainHoliday = new Table();
                tbldetail_mainHoliday.BorderStyle = BorderStyle.None;
                tbldetail_mainHoliday.Width = 1100;
                TableRow tr_det_head_mainHoliday = new TableRow();
                TableCell tc_det_head_mainHolday = new TableCell();
                tc_det_head_mainHolday.Width = 100;
                Literal lit_det_mainHoliday = new Literal();
                lit_det_mainHoliday.Text = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
                tbldetail_mainHoliday.Style.Add("margin-top", "110px");
                tc_det_head_mainHolday.Controls.Add(lit_det_mainHoliday);
                tr_det_head_mainHoliday.Cells.Add(tc_det_head_mainHolday);

                TableCell tc_det_head_mainHoliday = new TableCell();
                tc_det_head_mainHoliday.Width = 800;

                Table tbldetailHoliday = new Table();
                tbldetailHoliday.BorderStyle = BorderStyle.Solid;
                tbldetailHoliday.BorderWidth = 1;
                tbldetailHoliday.GridLines = GridLines.Both;
                tbldetailHoliday.Width = 1000;
                tbldetailHoliday.Style.Add("border-collapse", "collapse");
                tbldetailHoliday.Style.Add("border", "solid 1px Black");

                TableRow tr_det_sno = new TableRow();
                TableCell tc_det_SNo = new TableCell();
                iCount += 1;
                Literal lit_det_SNo = new Literal();
                lit_det_SNo.Text = "No Record Found";
                tc_det_SNo.BorderStyle = BorderStyle.Solid;
                tc_det_SNo.Attributes.Add("Class", "NoRecord");

                tc_det_SNo.HorizontalAlign = HorizontalAlign.Center;
                tc_det_SNo.BorderWidth = 1;
                tc_det_SNo.BorderStyle = BorderStyle.None;
                tc_det_SNo.Controls.Add(lit_det_SNo);
                tr_det_sno.Cells.Add(tc_det_SNo);

                tbldetailHoliday.Rows.Add(tr_det_sno);

                tc_det_head_mainHoliday.Controls.Add(tbldetailHoliday);
                tr_det_head_mainHoliday.Cells.Add(tc_det_head_mainHoliday);
                tbldetail_mainHoliday.Rows.Add(tr_det_head_mainHoliday);

                //form1.Controls.Add(tbldetail_mainHoliday);
                ExportDiv.Controls.Add(tbldetail_mainHoliday);
            }


            //lblHead.Visible = true;
            //lblHead.Style.Add("margin-top", "80px");
            //lblHead.Text = "No Record Found";



        }
        catch (Exception ex)
        {
            Response.Redirect(ex.Message);
        }
    }



    private int getmaxdays_month(int imonth)
    {
        int idays = -1;

        if (imonth == 1)
            idays = 31;
        else if (imonth == 2)
            idays = 28;
        else if (imonth == 3)
            idays = 31;
        else if (imonth == 4)
            idays = 30;
        else if (imonth == 5)
            idays = 31;
        else if (imonth == 6)
            idays = 30;
        else if (imonth == 7)
            idays = 31;
        else if (imonth == 8)
            idays = 31;
        else if (imonth == 9)
            idays = 30;
        else if (imonth == 10)
            idays = 31;
        else if (imonth == 11)
            idays = 30;
        else if (imonth == 12)
            idays = 31;

        return idays;
    }

    protected void btnExcel_Click(object sender, EventArgs e)
    {
        string attachment = "attachment; filename=DCRView.xls";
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

    protected void btnPDF_Click(object sender, EventArgs e)
    {
        string strFileName = "rptDCRView";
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

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            

              foreach (System.Web.UI.WebControls.ListItem item in ddlDate.Items)
              {
                    if (item.Selected)
                    {
                        dsDCR.Tables[0].DefaultView.RowFilter = "  Activity_Date= '" + item.Value + "' ";
                        DataTable dt1 = dsDCR.Tables[0].DefaultView.ToTable("table1");
                        //dsDCR.Clear();
                        // dsDCR.Merge(dt1);
                        //DataSet ds1 = new DataSet();

                        //ds1.Merge(dt);
                      

                        if (dt1.Rows.Count > 0)
                        {
                            DCR dcsf = new DCR();
                            dssf = dcsf.getSfName_HQ_New(sf_code);

                            if (dssf.Tables[0].Rows.Count > 0)
                            {
                                Sf_Name = dssf.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                                Sf_HQ = dssf.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                                Sf_Desig = dssf.Tables[0].Rows[0].ItemArray.GetValue(2).ToString();
                                EmpId = dssf.Tables[0].Rows[0].ItemArray.GetValue(4).ToString();
                                StateName = dssf.Tables[0].Rows[0].ItemArray.GetValue(5).ToString();
                                JoiningDate = dssf.Tables[0].Rows[0].ItemArray.GetValue(6).ToString();
                                Subdivname = dssf.Tables[0].Rows[0].ItemArray.GetValue(7).ToString();
                            }

                            foreach (DataRow drdoc in dt1.Rows)
                            {
                                Table tbldetail_main3 = new Table();
                                tbldetail_main3.BorderStyle = BorderStyle.None;
                                tbldetail_main3.Width = 1100;
                                tbldetail_main3.Attributes.Add("style", "text-wrap:nowrap;");
                                TableRow tr_det_head_main3 = new TableRow();
                                TableCell tc_det_head_main3 = new TableCell();
                                tc_det_head_main3.Width = 100;
                                Literal lit_det_main3 = new Literal();
                                lit_det_main3.Text = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
                                tc_det_head_main3.Controls.Add(lit_det_main3);
                                tr_det_head_main3.Cells.Add(tc_det_head_main3);

                                TableCell tc_det_head_main4 = new TableCell();
                                tc_det_head_main4.Width = 1000;


                                Table tbl = new Table();
                                tbl.Width = 1000;
                                tbl.Style.Add("Align", "Center");

                                TableRow tr_day = new TableRow();
                                TableCell tc_day = new TableCell();
                                tc_day.BorderStyle = BorderStyle.None;
                                tc_day.ColumnSpan = 2;
                                tc_day.HorizontalAlign = HorizontalAlign.Center;
                                tc_day.Style.Add("font-name", "verdana;");
                                HyperLink lit_day = new HyperLink();
                                lit_day.Text = "<u><b>Daily Call Report - " + "<span style='color:Red'>" + drdoc["Activity_Date"].ToString() + "</span>" + "</b></u>";



                                tc_day.Controls.Add(lit_day);
                                tr_day.Cells.Add(tc_day);
                                tbl.Rows.Add(tr_day);

                                tc_det_head_main4.Controls.Add(tbl);
                                tr_det_head_main3.Cells.Add(tc_det_head_main4);
                                tbldetail_main3.Rows.Add(tr_det_head_main3);

                                //form1.Controls.Add(tbldetail_main3);

                                ExportDiv.Controls.Add(tbldetail_main3);

                                //Pending Approval 

                                Table tbldetail_mainPending = new Table();
                                tbldetail_mainPending.BorderStyle = BorderStyle.None;
                                tbldetail_mainPending.Width = 1100;
                                tbldetail_mainPending.Attributes.Add("style", "text-wrap:nowrap;");
                                TableRow tr_det_head_mainPending = new TableRow();
                                TableCell tc_det_head_mainPending = new TableCell();
                                tc_det_head_mainPending.Width = 100;
                                Literal lit_det_mainPending = new Literal();
                                lit_det_mainPending.Text = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
                                tc_det_head_mainPending.Controls.Add(lit_det_mainPending);
                                tr_det_head_mainPending.Cells.Add(tc_det_head_mainPending);

                                TableCell tc_det_head_mainPendingSub = new TableCell();
                                tc_det_head_mainPendingSub.Width = 1000;


                                Table tbldetailhosPending = new Table();
                                tbldetailhosPending.BorderStyle = BorderStyle.Solid;
                                tbldetailhosPending.BorderWidth = 1;
                                tbldetailhosPending.GridLines = GridLines.Both;
                                tbldetailhosPending.Width = 1000;
                                tbldetailhosPending.Style.Add("border-collapse", "none");
                                tbldetailhosPending.Style.Add("border", "none");


                                dsdoc = dc.get_Pending_Single_Temp_Date(sf_code, drdoc["Activity_Date"].ToString()); //1-Listed Doctor

                                iCount = 0;
                                if (dsdoc.Tables[0].Rows.Count > 0)
                                {
                                    TableRow tr_det_Pending = new TableRow();
                                    TableCell tc_det_Pending = new TableCell();
                                    iCount += 1;
                                    Literal lit_det_SNo = new Literal();
                                    lit_det_SNo.Text = "<center> <b> " + dsdoc.Tables[0].Rows[0]["Temp"].ToString() + " </b> </center>";
                                    tc_det_Pending.Style.Add("color", "Red");
                                    tc_det_Pending.Style.Add("border", "none");
                                    tc_det_Pending.BorderStyle = BorderStyle.Solid;
                                    tc_det_Pending.BorderWidth = 1;
                                    tc_det_Pending.Controls.Add(lit_det_SNo);
                                    tr_det_Pending.Cells.Add(tc_det_Pending);


                                    tbldetailhosPending.Rows.Add(tr_det_Pending);
                                }

                                tc_det_head_mainPendingSub.Controls.Add(tbldetailhosPending);
                                tr_det_head_mainPending.Cells.Add(tc_det_head_mainPendingSub);
                                tbldetail_mainPending.Rows.Add(tr_det_head_mainPending);

                                //form1.Controls.Add(tbldetail_mainPending);
                                ExportDiv.Controls.Add(tbldetail_mainPending);


                                //Pending Approval 

                                // WeekOff 

                                Table tbldetail_mainHoliday = new Table();
                                tbldetail_mainHoliday.BorderStyle = BorderStyle.None;
                                tbldetail_mainHoliday.Width = 1100;
                                tbldetail_mainHoliday.Attributes.Add("style", "text-wrap:nowrap;");
                                TableRow tr_det_head_mainHoliday = new TableRow();
                                TableCell tc_det_head_mainHolday = new TableCell();
                                tc_det_head_mainHolday.Width = 100;
                                Literal lit_det_mainHoliday = new Literal();
                                lit_det_mainHoliday.Text = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
                                tc_det_head_mainHolday.Controls.Add(lit_det_mainHoliday);
                                tr_det_head_mainHoliday.Cells.Add(tc_det_head_mainHolday);

                                TableCell tc_det_head_mainHoliday = new TableCell();
                                tc_det_head_mainHoliday.Width = 1000;


                                Table tbldetailHoliday = new Table();
                                tbldetailHoliday.BorderStyle = BorderStyle.Solid;
                                tbldetailHoliday.BorderWidth = 1;
                                tbldetailHoliday.GridLines = GridLines.Both;
                                tbldetailHoliday.Width = 1000;
                                tbldetailHoliday.Style.Add("border-collapse", "none");
                                tbldetailHoliday.Style.Add("border", "none");

                                if (sf_code.Contains("MR"))
                                {
                                    dsdoc = dc.get_DCRHoliday_Name_MR(sf_code, drdoc["Activity_Date"].ToString(), 5); //5-Hospital
                                }
                                else
                                {
                                    dsdoc = dc.get_DCRHoliday_Name(sf_code, drdoc["Activity_Date"].ToString(), 5); //5-Hospital
                                }
                                iCount = 0;
                                if (dsdoc.Tables[0].Rows.Count > 0)
                                {
                                    TableRow tr_det_head = new TableRow();
                                    iCount = 0;
                                    foreach (DataRow drdoctor in dsdoc.Tables[0].Rows)
                                    {
                                        TableRow tr_det_sno = new TableRow();
                                        TableCell tc_det_SNo = new TableCell();
                                        iCount += 1;
                                        Literal lit_det_SNo = new Literal();
                                        if (sf_code.Contains("MR"))
                                        {
                                            lit_det_SNo.Text = "<center>" + drdoctor["Worktype_Name_B"].ToString() + "</center>";
                                        }
                                        else
                                        {
                                            lit_det_SNo.Text = "<center>" + drdoctor["Worktype_Name_M"].ToString() + "</center>";
                                        }
                                        tc_det_SNo.BorderStyle = BorderStyle.Solid;
                                        tc_det_SNo.Attributes.Add("Class", "Holiday");
                                        tc_det_SNo.BorderWidth = 1;
                                        tc_det_SNo.BorderStyle = BorderStyle.None;
                                        tc_det_SNo.Controls.Add(lit_det_SNo);
                                        tr_det_sno.Cells.Add(tc_det_SNo);

                                        tbldetailHoliday.Rows.Add(tr_det_sno);

                                        tc_det_head_mainHoliday.Controls.Add(tbldetailHoliday);
                                        tr_det_head_mainHoliday.Cells.Add(tc_det_head_mainHoliday);
                                        tbldetail_mainHoliday.Rows.Add(tr_det_head_mainHoliday);

                                        Table tbl_line = new Table();
                                        tbl_line.BorderStyle = BorderStyle.None;
                                        tbl_line.Width = 1000;
                                        tbl_line.Style.Add("border-collapse", "collapse");
                                        tbl_line.Style.Add("border-top", "none");
                                        tbl_line.Style.Add("border-right", "none");
                                        tbl_line.Style.Add("margin-left", "100px");
                                        tbl_line.Style.Add("border-bottom ", "solid 1px Black");

                                        //form1.Controls.Add(tbldetail_mainHoliday);

                                        ExportDiv.Controls.Add(tbldetail_mainHoliday);

                                        TableRow tr_line = new TableRow();

                                        TableCell tc_line0 = new TableCell();
                                        tc_line0.Width = 100;
                                        Literal lit_line0 = new Literal();
                                        lit_line0.Text = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
                                        tc_line0.Controls.Add(lit_line0);
                                        tr_line.Cells.Add(tc_line0);

                                        TableCell tc_line = new TableCell();
                                        tc_line.Width = 1000;
                                        Literal lit_line = new Literal();
                                        // lit_line.Text = "<u>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</u>";
                                        tc_line.Controls.Add(lit_line);
                                        tr_line.Cells.Add(tc_line);
                                        tbl_line.Rows.Add(tr_line);
                                        //form1.Controls.Add(tbl_line);
                                        ExportDiv.Controls.Add(tbl_line);
                                    }
                                    DataSet dsdoc1 = null;
                                    dsdoc1 = dc.get_DCR_NF_latlong_MR(sf_code, drdoc["Activity_Date"].ToString(), 5); //5-Hospital
                                    if (dsdoc1.Tables[0].Rows.Count > 0)
                                    {


                                        TableRow tr_det_sno1 = new TableRow();

                                        TableCell tc_det_head_latlong = new TableCell();
                                        tc_det_head_latlong.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_latlong.Width = 100;
                                        tc_det_head_latlong.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_latlong = new Literal();
                                        lit_det_head_latlong.Text = "<b>Lat & Long</b>";
                                        tc_det_head_latlong.Attributes.Add("Class", "tr_NF_head");
                                        tc_det_head_latlong.Controls.Add(lit_det_head_latlong);
                                        tr_det_sno1.Cells.Add(tc_det_head_latlong);


                                        TableCell tc_det_Latlog = new TableCell();
                                        HyperLink lit_det_Latlog = new HyperLink();
                                        lit_det_Latlog.Text = "&nbsp;&nbsp;" + dsdoc1.Tables[0].Rows[0]["location"].ToString().Replace(":", " - ");
                                        sURL = "Location_Finder_1.aspx?sf_Name=" + "&SFCode=" + "/" + sf_code + "/" + "&DivID=" + div_code + " &StrDate=" + "/" + drdoc["Activity_Date"].ToString() + "/&Mode=" + "/" + "NF" + " ";
                                        lit_det_Latlog.Attributes["onclick"] = "window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                        lit_det_Latlog.NavigateUrl = "#";
                                        tc_det_Latlog.Attributes.Add("Class", "tblNF_Data");
                                        tc_det_Latlog.Controls.Add(lit_det_Latlog);
                                        tr_det_sno1.Cells.Add(tc_det_Latlog);

                                        tbldetailHoliday.Rows.Add(tr_det_sno1);

                                    }

                                }
                                else
                                {
                                    //form1.Controls.Add(tbldetailhos);

                                    TableRow tr_ff = new TableRow();
                                    TableCell tc_ff_name = new TableCell();
                                    tc_ff_name.BorderStyle = BorderStyle.None;
                                    tc_ff_name.Width = 500;
                                    Literal lit_ff_name = new Literal();
                                    lit_ff_name.Text = "<span><b>Field Force Name</b>" + "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" + Sf_Name.ToString();
                                    tc_ff_name.Controls.Add(lit_ff_name);
                                    tr_ff.Cells.Add(tc_ff_name);

                                    //TableRow tr_Des = new TableRow();
                                    TableCell tc_Des = new TableCell();
                                    tc_Des.BorderStyle = BorderStyle.None;
                                    tc_Des.Width = 500;
                                    Literal lit_Des = new Literal();
                                    lit_Des.Text = "<span><b>Designation Name</b>" + "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" + Sf_Desig.ToString();
                                    tc_Des.Controls.Add(lit_Des);
                                    tr_ff.Cells.Add(tc_Des);
                                   
                                    TableCell tc_HQ = new TableCell();
                                    tc_HQ.BorderStyle = BorderStyle.None;
                                    tc_HQ.Width = 500;

                                    tc_HQ.HorizontalAlign = HorizontalAlign.Left;
                                    Literal lit_HQ = new Literal();
                                    lit_HQ.Text = "<span style='margin-left:20px'><b>Head Quarters </b></span>" + "<span style='margin-left:28px'></span>:" + "<span style='margin-left:22px'>" + Sf_HQ.ToString() + "</span>";
                                    //lit_HQ.Text = "<b>Head Quarters</b>" +  Sf_HQ.ToString();
                                    tc_HQ.Controls.Add(lit_HQ);
                                    tr_ff.Cells.Add(tc_HQ);
                                    tbl.Rows.Add(tr_ff);

                                    TableRow tr_emst = new TableRow();
                                    TableCell tc_Emp = new TableCell();
                                    tc_Emp.BorderStyle = BorderStyle.None;
                                    tc_Emp.Width = 500;
                                    Literal lit_Emp = new Literal();
                                    lit_Emp.Text = "<span><b>Employee Code</b>" + "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" + EmpId.ToString();
                                    tc_Emp.Controls.Add(lit_Emp);
                                    tr_emst.Cells.Add(tc_Emp);
                                    
                                    TableCell tc_DOJ = new TableCell();
                                    tc_DOJ.BorderStyle = BorderStyle.None;
                                    tc_DOJ.Width = 500;
                                    Literal lit_DOJ = new Literal();
                                    lit_DOJ.Text = "<span><b>DOJ</b>" + "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" + JoiningDate.ToString();
                                    tc_DOJ.Controls.Add(lit_DOJ);
                                    tr_emst.Cells.Add(tc_DOJ);
                                    
                                    TableCell tc_state = new TableCell();
                                    tc_state.BorderStyle = BorderStyle.None;
                                    tc_state.Width = 500;
                                    Literal lit_state = new Literal();
                                    lit_state.Text = "<span style='margin-left:20px'><b>State Name</b>" + "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" + StateName.ToString();
                                    tc_state.Controls.Add(lit_state);
                                    tr_emst.Cells.Add(tc_state);
                                    tbl.Rows.Add(tr_emst);
                                    
                                    TableRow tr_dcr = new TableRow();
                                    TableCell tc_dcr_submit = new TableCell();
                                    tc_dcr_submit.BorderStyle = BorderStyle.None;
                                    tc_dcr_submit.Width = 500;
                                    Literal lit_dcr_submit = new Literal();
                                    lit_dcr_submit.Text = "<span><b>DCR Submitted on</b>" + "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" + drdoc["Submission_Date"].ToString();
                                    tc_dcr_submit.Controls.Add(lit_dcr_submit);
                                    tr_dcr.Cells.Add(tc_dcr_submit);

                                    TableCell tc_Terr = new TableCell();
                                    tc_Terr.BorderStyle = BorderStyle.None;
                                    tc_Terr.HorizontalAlign = HorizontalAlign.Left;
                                    tc_Terr.Width = 500;
                                    Literal lit_Terr = new Literal();
                                    Territory terr = new Territory();
                                    dsTerritory = terr.getWorkAreaName(div_code); 
                                    tc_Terr.Controls.Add(lit_Terr);
                                    tr_dcr.Cells.Add(tc_Terr);

                                    TableCell tc_subdiv = new TableCell();
                                    tc_subdiv.BorderStyle = BorderStyle.None;
                                    tc_subdiv.Width = 500;
                                    Literal lit_subdiv = new Literal();
                                    lit_subdiv.Text = "<span style='margin-left:20px'><b>SubDivision</b>" + "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" + Subdivname.ToString();
                                    tc_subdiv.Controls.Add(lit_subdiv);
                                    tr_dcr.Cells.Add(tc_subdiv);
                                   
                                    tbl.Rows.Add(tr_dcr);

                                    tc_det_head_main4.Controls.Add(tbl);
                                    tr_det_head_main3.Cells.Add(tc_det_head_main4);
                                    tbldetail_main3.Rows.Add(tr_det_head_main3);

                                    //form1.Controls.Add(tbldetail_main3);
                                    ExportDiv.Controls.Add(tbldetail_main3);

                                    Table tbl_head_empty = new Table();
                                    TableRow tr_head_empty = new TableRow();
                                    TableCell tc_head_empty = new TableCell();
                                    Literal lit_head_empty = new Literal();
                                    lit_head_empty.Text = "<BR>";
                                    tc_head_empty.Controls.Add(lit_head_empty);
                                    tr_head_empty.Cells.Add(tc_head_empty);
                                    tbl_head_empty.Rows.Add(tr_head_empty);
                                    //form1.Controls.Add(tbl_head_empty);
                                    ExportDiv.Controls.Add(tbl_head_empty);

                                    Table tbldetail_main = new Table();
                                    tbldetail_main.BorderStyle = BorderStyle.None;
                                    tbldetail_main.Width = 1100;
                                    tbldetail_main.Attributes.Add("style", "text-wrap:nowrap;");
                                    TableRow tr_det_head_main = new TableRow();
                                    TableCell tc_det_head_main = new TableCell();
                                    tc_det_head_main.Width = 100;
                                    Literal lit_det_main = new Literal();
                                    lit_det_main.Text = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
                                    tc_det_head_main.Controls.Add(lit_det_main);
                                    tr_det_head_main.Cells.Add(tc_det_head_main);

                                    TableCell tc_det_head_main2 = new TableCell();
                                    tc_det_head_main2.Width = 1000;

                                    Table tbldetail = new Table();
                                    tbldetail.BorderStyle = BorderStyle.Solid;
                                    tbldetail.BorderWidth = 1;
                                    tbldetail.GridLines = GridLines.Both;
                                    tbldetail.Width = 1500;
                                    tbldetail.Style.Add("border-collapse", "collapse");
                                    tbldetail.Style.Add("border", "solid 1px Black");



                                    //dsdoc = dc.get_dcr_details(sf_code, drdoc["Activity_Date"].ToString(), 1); //1-Listed Doctor
                                    dsDocDate.Tables[0].DefaultView.RowFilter = "  Activity_Date= '" + drdoc["Activity_Date"].ToString() + "' ";
                                    DataTable dt = dsDocDate.Tables[0].DefaultView.ToTable("table1");
                                    DataSet ds1 = new DataSet();
                                    dsDocDate.Merge(dt);
                                    ds1.Merge(dt);



                                    iCount = 0;

                                    DataSet dsRCPA = new DataSet();
                                    DCR dcr = new DCR();
                                    dsRCPA = dcr.get_RCPA_Capture_Head(sf_code, drdoc["Activity_Date"].ToString());

                                    if (ds1.Tables[0].Rows.Count > 0)
                                    {

                                        TableRow tr_det_head = new TableRow();
                                        TableCell tc_det_head_SNo = new TableCell();
                                        tc_det_head_SNo.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_SNo.BorderWidth = 1;
                                        tc_det_head_SNo.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_SNo = new Literal();
                                        tc_det_head_SNo.Attributes.Add("Class", "tr_det_head");
                                        lit_det_head_SNo.Text = "<b>S.No</b>";
                                        tc_det_head_SNo.Controls.Add(lit_det_head_SNo);
                                        tr_det_head.Cells.Add(tc_det_head_SNo);

                                        TableCell tc_det_head_Ses = new TableCell();
                                        tc_det_head_Ses.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_Ses.BorderWidth = 1;
                                        tc_det_head_Ses.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_Ses = new Literal();
                                        tc_det_head_Ses.Attributes.Add("Class", "tr_det_head");
                                        lit_det_head_Ses.Text = "<b>Session</b>";
                                        tc_det_head_Ses.Controls.Add(lit_det_head_Ses);
                                        tr_det_head.Cells.Add(tc_det_head_Ses);

                                        TableCell tc_det_head_time = new TableCell();
                                        tc_det_head_time.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_time.BorderWidth = 1;
                                        tc_det_head_time.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_time = new Literal();
                                        lit_det_head_time.Text = "<b>Time</b>";
                                        tc_det_head_time.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_time.Controls.Add(lit_det_head_time);
                                        tr_det_head.Cells.Add(tc_det_head_time);

                                        TableCell tc_det_head_doc = new TableCell();
                                        tc_det_head_doc.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_doc.BorderWidth = 1;
                                        tc_det_head_doc.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_doc = new Literal();
                                        lit_det_head_doc.Text = "<b>Listed  Doctor Name</b>";
                                        tc_det_head_doc.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_doc.Controls.Add(lit_det_head_doc);
                                        tr_det_head.Cells.Add(tc_det_head_doc);

                                    //Territory terr_View = new Territory();
                                    //DataSet dsTerritory_View = new DataSet();
                                    //dsTerritory_View = terr_View.getWorkAreaName(div_code);

                                        TableCell tc_det_head_Address = new TableCell();
                                        tc_det_head_Address.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_Address.BorderWidth = 1;
                                        tc_det_head_Address.Width = 100;
                                        tc_det_head_Address.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_Address = new Literal();
                                        lit_det_head_Address.Text = "<b>Address</b>";
                                        tc_det_head_Address.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_Address.Controls.Add(lit_det_head_Address);
                                        tr_det_head.Cells.Add(tc_det_head_Address);
                                        
                                        TableCell tc_det_head_hos = new TableCell();
                                        tc_det_head_hos.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_hos.BorderWidth = 1;
                                        tc_det_head_hos.Width = 100;
                                        tc_det_head_hos.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_hos = new Literal();
                                        lit_det_head_hos.Text = "<b>Hospital as Per Master</b>";
                                        tc_det_head_hos.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_hos.Controls.Add(lit_det_head_hos);
                                        tr_det_head.Cells.Add(tc_det_head_hos);
                                        
                                        TableCell tc_det_head_hos1 = new TableCell();
                                        tc_det_head_hos1.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_hos1.BorderWidth = 1;
                                        tc_det_head_hos1.Width = 100;
                                        tc_det_head_hos1.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_hos1 = new Literal();
                                        lit_det_head_hos1.Text = "<b>Hospital as Per Tagging</b>";
                                        tc_det_head_hos1.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_hos1.Controls.Add(lit_det_head_hos1);
                                        tr_det_head.Cells.Add(tc_det_head_hos1);

                                        TableCell tc_det_head_catg = new TableCell();
                                        tc_det_head_catg.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_catg.BorderWidth = 1;
                                        tc_det_head_catg.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_catg = new Literal();
                                        lit_det_head_catg.Text = "<b>Category</b>";
                                        tc_det_head_catg.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_catg.Controls.Add(lit_det_head_catg);
                                        tr_det_head.Cells.Add(tc_det_head_catg);

                                        TableCell tc_det_head_spec = new TableCell();
                                        tc_det_head_spec.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_spec.BorderWidth = 1;
                                        tc_det_head_spec.Width = 100;
                                        tc_det_head_spec.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_spec = new Literal();
                                        lit_det_head_spec.Text = "<b>Speciality</b>";
                                        tc_det_head_spec.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_spec.Controls.Add(lit_det_head_spec);
                                        tr_det_head.Cells.Add(tc_det_head_spec);
                                        
                                        TableCell tc_det_head_Qual = new TableCell();
                                        tc_det_head_Qual.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_Qual.BorderWidth = 1;
                                        tc_det_head_Qual.Width = 100;
                                        tc_det_head_Qual.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_Qual = new Literal();
                                        lit_det_head_Qual.Text = "<b>Qualification</b>";
                                        tc_det_head_Qual.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_Qual.Controls.Add(lit_det_head_Qual);
                                        tr_det_head.Cells.Add(tc_det_head_Qual);


                                        TableCell tc_det_head_Plan_Name = new TableCell();
                                        tc_det_head_Plan_Name.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_Plan_Name.BorderWidth = 1;
                                        tc_det_head_Plan_Name.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_Plan_Name = new Literal();
                                        tc_det_head_Plan_Name.Width = 200;
                                        if (dsTerritory.Tables[0].Rows.Count > 0)
                                        {
                                            lit_det_head_Plan_Name.Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
                                        }
                                        //lit_det_head_Plan_Name.Text = "<b>Territory Name</b>";
                                        tc_det_head_Plan_Name.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_Plan_Name.Controls.Add(lit_det_head_Plan_Name);
                                        tr_det_head.Cells.Add(tc_det_head_Plan_Name);

                                        TableCell tc_det_head_Tertype = new TableCell();
                                        tc_det_head_Tertype.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_Tertype.BorderWidth = 1;
                                        tc_det_head_Tertype.Width = 100;
                                        tc_det_head_Tertype.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_Tertype = new Literal();
                                        lit_det_head_Tertype.Text = "<b>Territory Type</b>";
                                        tc_det_head_Tertype.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_Tertype.Controls.Add(lit_det_head_Tertype);
                                        tr_det_head.Cells.Add(tc_det_head_Tertype); 

                                    //TableCell tc_det_Previous_Visit = new TableCell();
                                    //tc_det_Previous_Visit.BorderStyle = BorderStyle.Solid;
                                    //tc_det_Previous_Visit.BorderWidth = 1;
                                    //// tc_det_Previous_Visit.Width = 100;
                                    //tc_det_Previous_Visit.HorizontalAlign = HorizontalAlign.Center;
                                    //Literal lit_det_Previous_Visit = new Literal();
                                    //lit_det_Previous_Visit.Text = "<b>Previous Visit</b>";
                                    //tc_det_Previous_Visit.Wrap = false;
                                    //tc_det_Previous_Visit.Attributes.Add("Class", "tr_det_head");
                                    //tc_det_Previous_Visit.Controls.Add(lit_det_Previous_Visit);
                                    //tr_det_head.Cells.Add(tc_det_Previous_Visit);

                                        TableCell tc_det_head_ww = new TableCell();
                                        tc_det_head_ww.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_ww.BorderWidth = 1;
                                        tc_det_head_ww.Width = 500;
                                        tc_det_head_ww.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_ww = new Literal();
                                        lit_det_head_ww.Text = "<b>Worked With</b>";
                                        tc_det_head_ww.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_ww.Controls.Add(lit_det_head_ww);
                                        tr_det_head.Cells.Add(tc_det_head_ww);

                                        TableCell tc_det_head_POB = new TableCell();
                                        tc_det_head_POB.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_POB.BorderWidth = 1;
                                        tc_det_head_POB.Width = 500;
                                        tc_det_head_POB.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_POB = new Literal();
                                        lit_det_head_POB.Text = "<b>POB</b>";
                                        tc_det_head_POB.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_POB.Controls.Add(lit_det_head_POB);
                                        tr_det_head.Cells.Add(tc_det_head_POB);
                                        
                                        TableCell tc_det_head_prod = new TableCell();
                                        tc_det_head_prod.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_prod.BorderWidth = 1;
                                        tc_det_head_prod.Width = 100;
                                        tc_det_head_prod.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_prod = new Literal();
                                        lit_det_head_prod.Text = "<b>Product Detailed</b>";
                                        tc_det_head_prod.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_prod.Controls.Add(lit_det_head_prod);
                                        tr_det_head.Cells.Add(tc_det_head_prod);

                                        TableCell tc_det_head_Target = new TableCell();
                                        tc_det_head_Target.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_Target.BorderWidth = 1;
                                        tc_det_head_Target.Width = 100;
                                        tc_det_head_Target.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_Target = new Literal();
                                        lit_det_head_Target.Text = "<b>Product Sampled</b>";
                                        tc_det_head_Target.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_Target.Controls.Add(lit_det_head_Target);
                                        tr_det_head.Cells.Add(tc_det_head_Target);

                                        TableCell tc_det_head_PrdRx = new TableCell();
                                        tc_det_head_PrdRx.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_PrdRx.BorderWidth = 1;
                                        tc_det_head_PrdRx.Width = 100;
                                        tc_det_head_PrdRx.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_PrdRx = new Literal();
                                        lit_det_head_PrdRx.Text = "<b>Product Rx</b>";
                                        tc_det_head_PrdRx.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_PrdRx.Controls.Add(lit_det_head_PrdRx);
                                        tr_det_head.Cells.Add(tc_det_head_PrdRx);



                                    //TableCell tc_det_head_Remainded = new TableCell();
                                    //tc_det_head_Remainded.BorderStyle = BorderStyle.Solid;
                                    //tc_det_head_Remainded.BorderWidth = 1;
                                    //tc_det_head_Remainded.Width = 500;
                                    //tc_det_head_Remainded.HorizontalAlign = HorizontalAlign.Center;
                                    //Literal lit_det_head_Remainded = new Literal();
                                    //lit_det_head_Remainded.Text = "<b>Product Remainded</b>";
                                    //tc_det_head_Remainded.Attributes.Add("Class", "tr_det_head");
                                    //tc_det_head_Remainded.Controls.Add(lit_det_head_Remainded);
                                    //tr_det_head.Cells.Add(tc_det_head_Remainded);

                                    //TableCell tc_det_head_prod_Duration = new TableCell();
                                    //tc_det_head_prod_Duration.BorderStyle = BorderStyle.Solid;
                                    //tc_det_head_prod_Duration.BorderWidth = 1;
                                    //tc_det_head_prod_Duration.Width = 200;
                                    //tc_det_head_prod_Duration.HorizontalAlign = HorizontalAlign.Center;
                                    //Literal lit_det_head_prod_Duration = new Literal();
                                    //lit_det_head_prod_Duration.Text = "<b>Product detailing duration (in Secs)</b>";
                                    //tc_det_head_prod_Duration.Attributes.Add("Class", "tr_det_head");
                                    //tc_det_head_prod_Duration.Controls.Add(lit_det_head_prod_Duration);
                                    //tr_det_head.Cells.Add(tc_det_head_prod_Duration);

                                        TableCell tc_det_head_CallFeed = new TableCell();
                                        Literal lit_det_head_CallFeed = new Literal(); 
                                        tc_det_head_CallFeed.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_CallFeed.Width = 500;
                                        lit_det_head_CallFeed.Text = "<b>Call Feedback</b>";
                                        tc_det_head_CallFeed.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_CallFeed.BorderWidth = 1;
                                        tc_det_head_CallFeed.Controls.Add(lit_det_head_CallFeed);
                                        tr_det_head.Cells.Add(tc_det_head_CallFeed);

                                        TableCell tc_det_head_CallRemarks = new TableCell();
                                        Literal lit_det_head_CallRemarks = new Literal(); 
                                        tc_det_head_CallRemarks.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_CallRemarks.Width = 500;
                                        lit_det_head_CallRemarks.Text = "<b>Call Remarks</b>";
                                        tc_det_head_CallRemarks.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_CallRemarks.BorderWidth = 1;
                                        tc_det_head_CallRemarks.Controls.Add(lit_det_head_CallRemarks);
                                        tr_det_head.Cells.Add(tc_det_head_CallRemarks);

                                    //TableCell tc_det_head_Place_of_Work = new TableCell();
                                    //Literal lit_det_head_Place_of_Work = new Literal();
                                    //tc_det_head_Place_of_Work.Visible = false;
                                    //tc_det_head_Place_of_Work.Attributes.Add("Class", "tr_det_head");
                                    //tc_det_head_Place_of_Work.Width = 500;
                                    //lit_det_head_Place_of_Work.Text = "<b>Place of Work</b>";
                                    //tc_det_head_Place_of_Work.BorderStyle = BorderStyle.Solid;
                                    //tc_det_head_Place_of_Work.BorderWidth = 1;
                                    //tc_det_head_Place_of_Work.Controls.Add(lit_det_head_Place_of_Work);
                                    //tr_det_head.Cells.Add(tc_det_head_Place_of_Work);

                                        TableCell tc_det_head_gift = new TableCell();
                                        tc_det_head_gift.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_gift.BorderWidth = 1;
                                        tc_det_head_gift.Width = 100;
                                        tc_det_head_gift.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_gift = new Literal();
                                        lit_det_head_gift.Text = "<b>Input</b>";
                                        tc_det_head_gift.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_gift.Controls.Add(lit_det_head_gift);
                                        tr_det_head.Cells.Add(tc_det_head_gift);
                                       
                                        TableCell tc_det_head_latlong = new TableCell();
                                        tc_det_head_latlong.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_latlong.BorderWidth = 1;
                                        tc_det_head_latlong.Width = 100;
                                        tc_det_head_latlong.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_latlong = new Literal();
                                        lit_det_head_latlong.Text = "<b>Lat & Long</b>";
                                        tc_det_head_latlong.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_latlong.Controls.Add(lit_det_head_latlong);
                                        tr_det_head.Cells.Add(tc_det_head_latlong);

                                        TableCell tc_det_head_ActAddress = new TableCell();
                                        tc_det_head_ActAddress.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_ActAddress.BorderWidth = 1;
                                        tc_det_head_ActAddress.Width = 100;
                                        tc_det_head_ActAddress.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_ActAddress = new Literal();
                                        lit_det_head_ActAddress.Text = "<b>Actual Address</b>";
                                        tc_det_head_ActAddress.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_ActAddress.Controls.Add(lit_det_head_ActAddress);
                                        tr_det_head.Cells.Add(tc_det_head_ActAddress);

                                    //TableCell tc_det_head_CallFeed_Back = new TableCell();
                                    //tc_det_head_CallFeed_Back.BorderStyle = BorderStyle.Solid;
                                    //tc_det_head_CallFeed_Back.BorderWidth = 1;
                                    //tc_det_head_CallFeed_Back.Width = 100;
                                    //tc_det_head_CallFeed_Back.HorizontalAlign = HorizontalAlign.Center;
                                    //Literal lit_det_head_CallFeed_Back = new Literal();
                                    //lit_det_head_CallFeed_Back.Text = "<b>Rx</b>";
                                    //tc_det_head_CallFeed_Back.Attributes.Add("Class", "tr_det_head");
                                    //tc_det_head_CallFeed_Back.Controls.Add(lit_det_head_CallFeed_Back);
                                    //tr_det_head.Cells.Add(tc_det_head_CallFeed_Back);

                                    //TableCell tc_det_head_Doctor_Duration = new TableCell();
                                    //tc_det_head_Doctor_Duration.BorderStyle = BorderStyle.Solid;
                                    //tc_det_head_Doctor_Duration.BorderWidth = 1;
                                    //tc_det_head_Doctor_Duration.HorizontalAlign = HorizontalAlign.Center;
                                    //Literal lit_det_head_Doctor_Duration = new Literal();
                                    //lit_det_head_Doctor_Duration.Text = "<b>Detailing Duration (in Secs)</b>";
                                    //tc_det_head_Doctor_Duration.Attributes.Add("Class", "tr_det_head");
                                    //tc_det_head_Doctor_Duration.Controls.Add(lit_det_head_Doctor_Duration);
                                    //tr_det_head.Cells.Add(tc_det_head_Doctor_Duration);

                                        TableCell tc_det_head_Click = new TableCell();
                                        tc_det_head_Click.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_Click.BorderWidth = 1;
                                        tc_det_head_Click.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_Click = new Literal();
                                        lit_det_head_Click.Text = "Photo ";
                                        tc_det_head_Click.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_Click.Controls.Add(lit_det_head_Click);
                                        tr_det_head.Cells.Add(tc_det_head_Click);


                                        tbldetail.Rows.Add(tr_det_head);
                                        string strlongname = "";
                                        iCount = 0;
                                        int iReturn = -1;
                                        foreach (DataRow drdoctor in ds1.Tables[0].Rows)
                                        {
                                            lit_Terr.Text = "<span><b> Territory Worked </b></span>" + "<span style='margin-left:15px'></span>:" + "<span style='margin-left:21px;text-align:right'>" + drdoctor["che_POB_Name"].ToString() + "</span>";
                                            if ((drdoctor["GeoAddrs"].ToString().Trim() == "NA" || drdoctor["GeoAddrs"].ToString().Trim() != "") && drdoctor["lati"] != "")
                                            {
                                                //string str = "test";
                                                //ClientScript.RegisterStartupScript(GetType(), "TestAlert", "alert(\'" + str + "'\');", true);

                                                //sURL = "DCR_ShowMap.aspx?sf_Code=" + sf_code + " &strDate=" + drdoc["Activity_Date"].ToString() + "&Map=" + "0" + " ";
                                                //lit_day.Attributes["onclick"] = "javascript:window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                                //lit_day.NavigateUrl = "#";

                                                int i = 0;
                                                XmlDocument doc = new XmlDocument();

                                                WebClient client = new WebClient();

                                                //doc.Load("https://maps.googleapis.com/maps/api/geocode/xml?latlng=" + drdoctor["lati"] + "," + drdoctor["long"] + "&sensor=false");
                                                //XmlNode element = doc.SelectSingleNode("//GeocodeResponse/status");
                                                //XmlNodeList xnList = doc.SelectNodes("//GeocodeResponse/result/address_component");
                                                //strlongname = "";
                                                //foreach (XmlNode xn in xnList)
                                                //{
                                                //    i += 1;
                                                //    if (i < 8)
                                                //    {
                                                //        strlongname += xn["long_name"].InnerText + ",";
                                                //    }

                                                //}


                                            }

                                            //DCR_New dcr = new DCR_New();
                                            //iReturn = dcr.DCRView_Insert(drdoctor["trans_detail_slno"].ToString(), strlongname);


                                            // GridView grd = new GridView();
                                            // grd.ID = "GridView" + iCount.ToString();
                                            //// grd.BackColor = getColor(i);
                                            // grd.DataSource = drdoctor; // some data source
                                            // grd.DataBind();
                                            // pnlResult.Controls.Add(grd);


                                            TableRow tr_det_sno = new TableRow();
                                            TableCell tc_det_SNo = new TableCell();
                                            iCount += 1;
                                            Literal lit_det_SNo = new Literal();
                                            lit_det_SNo.Text = "<center>" + iCount.ToString() + "</center>";
                                            tc_det_SNo.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_SNo.BorderStyle = BorderStyle.Solid;
                                            tc_det_SNo.BorderWidth = 1;
                                            tc_det_SNo.Controls.Add(lit_det_SNo);
                                            tr_det_sno.Cells.Add(tc_det_SNo);

                                            TableCell tc_det_Ses = new TableCell();
                                            Literal lit_det_Ses = new Literal();
                                            lit_det_Ses.Text = "&nbsp;&nbsp;" + drdoctor["Session"].ToString();
                                            tc_det_Ses.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_Ses.BorderStyle = BorderStyle.Solid;
                                            tc_det_Ses.BorderWidth = 1;
                                            tc_det_Ses.Controls.Add(lit_det_Ses);
                                            tr_det_sno.Cells.Add(tc_det_Ses);

                                            TableCell tc_det_time = new TableCell();
                                            Literal lit_det_time = new Literal();
                                            lit_det_time.Text = "&nbsp;&nbsp;" + drdoctor["Time"].ToString().Replace("00:00", "");
                                            tc_det_time.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_time.BorderStyle = BorderStyle.Solid;
                                            tc_det_time.BorderWidth = 1;
                                            tc_det_time.Controls.Add(lit_det_time);
                                            tr_det_sno.Cells.Add(tc_det_time);

                                            TableCell tc_det_dr_name = new TableCell();
                                            Literal lit_det_dr_name = new Literal();
                                            lit_det_dr_name.Text = "&nbsp;&nbsp;" + drdoctor["ListedDr_Name"].ToString();
                                            tc_det_dr_name.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_dr_name.BorderStyle = BorderStyle.Solid;
                                            tc_det_dr_name.BorderWidth = 1;
                                            tc_det_dr_name.Width = 150;
                                            tc_det_dr_name.Controls.Add(lit_det_dr_name);
                                            tr_det_sno.Cells.Add(tc_det_dr_name);

                                            TableCell tc_det_drAddress = new TableCell();
                                            Literal lit_det_drAddress = new Literal();
                                            lit_det_drAddress.Text = "&nbsp;&nbsp;" + drdoctor["listeddr_address1"].ToString();
                                            tc_det_drAddress.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_drAddress.BorderStyle = BorderStyle.Solid;
                                            tc_det_drAddress.BorderWidth = 1;
                                            tc_det_drAddress.Width = 150;
                                            tc_det_drAddress.Controls.Add(lit_det_drAddress);
                                            tr_det_sno.Cells.Add(tc_det_drAddress);
                                            
                                            TableCell tc_det_Hos = new TableCell();
                                            Literal lit_det_Hos = new Literal();
                                            lit_det_Hos.Text = "&nbsp;&nbsp;" + drdoctor["HospitalName_Master"].ToString();
                                            tc_det_Hos.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_Hos.BorderStyle = BorderStyle.Solid;
                                            tc_det_Hos.BorderWidth = 1;
                                            tc_det_Hos.Width = 150;
                                            tc_det_Hos.Controls.Add(lit_det_Hos);
                                            tr_det_sno.Cells.Add(tc_det_Hos);
                                            
                                            
                                            TableCell tc_det_HosTag = new TableCell();
                                            Literal lit_det_HosTag = new Literal();
                                            lit_det_HosTag.Text = "&nbsp;&nbsp;" + drdoctor["HospitalName_Tag"].ToString();
                                            tc_det_HosTag.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_HosTag.BorderStyle = BorderStyle.Solid;
                                            tc_det_HosTag.BorderWidth = 1;
                                            tc_det_HosTag.Width = 150;
                                            tc_det_HosTag.Controls.Add(lit_det_HosTag);
                                            tr_det_sno.Cells.Add(tc_det_HosTag);

                                       

                                            TableCell tc_det_catg = new TableCell();
                                            Literal lit_det_catg = new Literal();
                                            lit_det_catg.Text = "&nbsp;&nbsp;" + drdoctor["Doc_Cat_Name"].ToString();
                                            tc_det_catg.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_catg.BorderStyle = BorderStyle.Solid;
                                            tc_det_catg.BorderWidth = 1;
                                            tc_det_catg.Controls.Add(lit_det_catg);
                                            tr_det_sno.Cells.Add(tc_det_catg);
                                            
                                            TableCell tc_det_spec = new TableCell();
                                            Literal lit_det_spec = new Literal();
                                            lit_det_spec.Text = "&nbsp;&nbsp;" + drdoctor["Doc_Special_Name"].ToString();
                                            tc_det_spec.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_spec.BorderStyle = BorderStyle.Solid;
                                            tc_det_spec.BorderWidth = 1;
                                            tc_det_spec.Controls.Add(lit_det_spec);
                                            tr_det_sno.Cells.Add(tc_det_spec);
                                            
                                            TableCell tc_det_Qualification = new TableCell();
                                            Literal lit_det_Qual = new Literal();
                                            lit_det_Qual.Text = "&nbsp;&nbsp;" + drdoctor["doc_qua_name"].ToString();
                                            tc_det_Qualification.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_Qualification.BorderStyle = BorderStyle.Solid;
                                            tc_det_Qualification.BorderWidth = 1;
                                            tc_det_Qualification.Controls.Add(lit_det_Qual);
                                            tr_det_sno.Cells.Add(tc_det_Qualification);

                                            TableCell tc_det_Territory = new TableCell();
                                            Literal lit_det_Territory = new Literal();
                                            lit_det_Territory.Text = "&nbsp;&nbsp;" + drdoctor["SDP_Name"].ToString();
                                            tc_det_Territory.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_Territory.BorderStyle = BorderStyle.Solid;
                                            tc_det_Territory.BorderWidth = 1;
                                            tc_det_Territory.Controls.Add(lit_det_Territory);
                                            tr_det_sno.Cells.Add(tc_det_Territory);


                                            TableCell tc_det_TerType = new TableCell();
                                            Literal lit_det_TerType = new Literal();
                                            lit_det_TerType.Text = "&nbsp;&nbsp;" + drdoctor["Territory_Cat"].ToString();
                                            tc_det_TerType.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_TerType.BorderStyle = BorderStyle.Solid;
                                            tc_det_TerType.BorderWidth = 1;
                                            tc_det_TerType.Controls.Add(lit_det_TerType);
                                            tr_det_sno.Cells.Add(tc_det_TerType);


                                        //TableCell tc_det_Prevoius_Visit = new TableCell();
                                        //Literal lit_data_Previous_Visit = new Literal();
                                        //tc_det_Prevoius_Visit.Attributes.Add("Class", "tbldetail_Data");
                                        //lit_data_Previous_Visit.Text = "&nbsp;&nbsp;" + drdoctor["dt"].ToString();
                                        //tc_det_Prevoius_Visit.BorderStyle = BorderStyle.Solid;
                                        //tc_det_Prevoius_Visit.BorderWidth = 1;
                                        //tc_det_Prevoius_Visit.Wrap = false;
                                        //tc_det_Prevoius_Visit.Controls.Add(lit_data_Previous_Visit);
                                        //tr_det_sno.Cells.Add(tc_det_Prevoius_Visit);


                                            TableCell tc_det_work = new TableCell();
                                            Literal lit_det_work = new Literal();
                                            lit_det_work.Text = "&nbsp;&nbsp;" + drdoctor["Worked_with_Name"].ToString().Replace(Sf_Name.Trim(), "Self");
                                            tc_det_work.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_work.BorderStyle = BorderStyle.Solid;
                                            tc_det_work.BorderWidth = 1;
                                            tc_det_work.Controls.Add(lit_det_work);
                                            tr_det_sno.Cells.Add(tc_det_work);





                                        //TableCell tc_det_ActualPlace = new TableCell();
                                        //Literal lit_det_ActualPlace = new Literal();
                                        //if (drdoctor["GeoAddrs"].ToString().Trim() == "NA" && drdoctor["lati"] != "")
                                        //{
                                        //    lit_det_ActualPlace.Text = strlongname;
                                        //}
                                        //else if (drdoctor["GeoAddrs"].ToString().Trim() != "NA")
                                        //{
                                        //    lit_det_ActualPlace.Text = "&nbsp;&nbsp;" + drdoctor["GeoAddrs"].ToString();
                                        //}
                                        //else if (drdoctor["GeoAddrs"].ToString().Trim() == "NA")
                                        //{
                                        //    //lit_det_ActualPlace.Text = "";
                                        //}
                                        //tc_det_ActualPlace.Attributes.Add("Class", "tbldetail_Data");
                                        //tc_det_ActualPlace.BorderStyle = BorderStyle.Solid;
                                        //tc_det_ActualPlace.Width = 250;
                                        //tc_det_ActualPlace.BorderWidth = 1;
                                        //tc_det_ActualPlace.Controls.Add(lit_det_ActualPlace);
                                        //tr_det_sno.Cells.Add(tc_det_ActualPlace);

                                            TableCell tc_det_POB = new TableCell();
                                            Literal lit_det_POB = new Literal();
                                            lit_det_POB.Text = "&nbsp;&nbsp;" + drdoctor["POB"].ToString();
                                            tc_det_POB.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_POB.BorderStyle = BorderStyle.Solid;
                                            tc_det_POB.BorderWidth = 1;
                                            tc_det_POB.Controls.Add(lit_det_POB);
                                            tr_det_sno.Cells.Add(tc_det_POB);
                                            
                                            TableCell tc_det_Target = new TableCell();
                                            Literal lit_det_Target = new Literal();
                                            lit_det_Target.Text = "&nbsp;&nbsp;" + drdoctor["Detailed"].ToString().Replace("~", "/").Trim(); 
                                            tc_det_Target.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_Target.BorderStyle = BorderStyle.Solid;
                                            tc_det_Target.BorderWidth = 1;
                                            tc_det_Target.Controls.Add(lit_det_Target);
                                            tr_det_sno.Cells.Add(tc_det_Target);

                                            TableCell tc_det_Sampled = new TableCell();
                                            Literal lit_det_Sampled = new Literal();
                                            lit_det_Sampled.Text = "&nbsp;&nbsp;" + drdoctor["Sampled"].ToString().Replace("~", "/").Trim();
                                            tc_det_Sampled.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_Sampled.BorderStyle = BorderStyle.Solid;
                                            tc_det_Sampled.BorderWidth = 1;
                                            tc_det_Sampled.Controls.Add(lit_det_Sampled);
                                            tr_det_sno.Cells.Add(tc_det_Sampled);

                                            TableCell tc_det_prod = new TableCell();
                                            Literal lit_det_prod = new Literal();
                                            tc_det_prod.Attributes.Add("Class", "tbldetail_Data"); 
                                            lit_det_prod.Text = drdoctor["PrdRx"].ToString().Replace("~", "/").Trim(); 
                                            tc_det_prod.BorderStyle = BorderStyle.Solid;
                                            tc_det_prod.BorderWidth = 1;
                                            tc_det_prod.Controls.Add(lit_det_prod);
                                            tr_det_sno.Cells.Add(tc_det_prod);

                                        //TableCell tc_det_Product_Duration = new TableCell();
                                        //Literal lit_det_Product_Duration = new Literal();
                                        //tc_det_Product_Duration.Attributes.Add("Class", "tbldetail_Data");
                                        //lit_det_Product_Duration.Text = drdoctor["Product_Duration"].ToString();
                                        //tc_det_Product_Duration.BorderStyle = BorderStyle.Solid;
                                        //tc_det_Product_Duration.BorderWidth = 1;
                                        //tc_det_Product_Duration.Controls.Add(lit_det_Product_Duration);
                                        //tr_det_sno.Cells.Add(tc_det_Product_Duration);
                                            
                                            TableCell tc_det_CallFeed = new TableCell();
                                            Literal lit_det_CallFeed = new Literal();
                                            lit_det_CallFeed.Text = "&nbsp;&nbsp;" + drdoctor["CallFeed"].ToString();
                                            tc_det_CallFeed.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_CallFeed.BorderStyle = BorderStyle.Solid;
                                            tc_det_CallFeed.BorderWidth = 1;
                                            tc_det_CallFeed.Controls.Add(lit_det_CallFeed);
                                            tr_det_sno.Cells.Add(tc_det_CallFeed);
                                            
                                            TableCell tc_det_CallRemarks = new TableCell();
                                            Literal lit_det_CallRemarks = new Literal();
                                            lit_det_CallRemarks.Text = "&nbsp;&nbsp;" + drdoctor["Activity_Remarks"].ToString();
                                            tc_det_CallRemarks.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_CallRemarks.BorderStyle = BorderStyle.Solid;
                                            tc_det_CallRemarks.BorderWidth = 1;
                                            tc_det_CallRemarks.Controls.Add(lit_det_CallRemarks);
                                            tr_det_sno.Cells.Add(tc_det_CallRemarks);
                                            
                                            TableCell tc_det_gift = new TableCell();
                                            Literal lit_det_gift = new Literal();
                                            lit_det_gift.Text = "&nbsp;&nbsp;" + drdoctor["Gift_Name"].ToString().Replace("~", "").Replace("0", "").Trim();
                                            tc_det_gift.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_gift.BorderStyle = BorderStyle.Solid;
                                            tc_det_gift.BorderWidth = 1;
                                            tc_det_gift.Controls.Add(lit_det_gift);
                                            tr_det_sno.Cells.Add(tc_det_gift); 
                                            
                                            //TableCell tc_det_CallFeedBack = new TableCell();
                                            //Literal lit_det_CallFeedBack = new Literal();
                                            //lit_det_CallFeedBack.Text = "&nbsp;&nbsp;" + drdoctor["Rx"].ToString();
                                            //tc_det_CallFeedBack.Attributes.Add("Class", "tbldetail_Data");
                                            //tc_det_CallFeedBack.BorderStyle = BorderStyle.Solid;
                                            //tc_det_CallFeedBack.BorderWidth = 1;
                                            //tc_det_CallFeedBack.Controls.Add(lit_det_CallFeedBack);
                                            //tr_det_sno.Cells.Add(tc_det_CallFeedBack);
                                            
                                            

                                            TableCell tc_det_Latlog = new TableCell();
                                            HyperLink lit_det_Latlog = new HyperLink();
                                            lit_det_Latlog.Text = drdoctor["lati"].ToString() + " - " + drdoctor["long"].ToString();
                                            sURL = "Location_Finder_1.aspx?sf_Name=" + "&SFCode=" + "/" + sf_code + "/" + "&DivID=" + div_code + " &StrDate=" + "/" + drdoc["Activity_Date"].ToString() + "/&Mode=" + "/" + "D" + " ";
                                            lit_det_Latlog.Attributes["onclick"] = "window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                            lit_det_Latlog.NavigateUrl = "#";
                                            tc_det_Latlog.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_Latlog.BorderStyle = BorderStyle.Solid;
                                            tc_det_Latlog.BorderWidth = 1;
                                            tc_det_Latlog.Controls.Add(lit_det_Latlog);
                                            tr_det_sno.Cells.Add(tc_det_Latlog);

                                            TableCell tc_det_Place_of_Work = new TableCell();
                                            Literal lit_det_Place_of_Work = new Literal(); 
                                            tc_det_Place_of_Work.Attributes.Add("Class", "tbldetail_Data");
                                            lit_det_Place_of_Work.Text = drdoctor["GeoAddrs"].ToString();
                                            tc_det_Place_of_Work.BorderStyle = BorderStyle.Solid;
                                            tc_det_Place_of_Work.BorderWidth = 1;
                                            tc_det_Place_of_Work.Controls.Add(lit_det_Place_of_Work);
                                            tr_det_sno.Cells.Add(tc_det_Place_of_Work);


                                        //TableCell tc_det_DoctorDuration = new TableCell();
                                        //Literal lit_det_DoctorDuration = new Literal();
                                        //lit_det_DoctorDuration.Text = "&nbsp;&nbsp;" + drdoctor["Doctor_Duration"].ToString();
                                        //tc_det_DoctorDuration.Attributes.Add("Class", "tbldetail_Data");
                                        //tc_det_DoctorDuration.BorderStyle = BorderStyle.Solid;
                                        //tc_det_DoctorDuration.BorderWidth = 1;
                                        //tc_det_DoctorDuration.Controls.Add(lit_det_DoctorDuration);
                                        //tr_det_sno.Cells.Add(tc_det_DoctorDuration);

                                        TableCell tc_det_dr_Click = new TableCell(); 
                                            HyperLink hyperDrClick = new HyperLink(); 

                                            for (int i = 0; i < dsRCPA.Tables[0].Rows.Count; i++)
                                            {
                                                if (dsRCPA.Tables[0].Rows[i]["Trans_Detail_Name"].ToString() == drdoctor["ListedDr_Name"].ToString())
                                                {
                                                    hyperDrClick.Text = string.Format("<img src='../../photos/" + dsRCPA.Tables[0].Rows[i]["imgurl"].ToString() + "' />");
                                                    //hyperDrClick.Text = "&nbsp;" + "Click here";

                                                    //sURL = "rptRemarks.aspx?sf_code=" + sf_code + "&Trans_Detail_Slno=" + dsRCPA.Tables[0].Rows[i]["Trans_Detail_Slno"].ToString() + "&Date=" + drdoc["Activity_Date"].ToString() + "&Doc_Name=" + drdoctor["ListedDr_Name"].ToString() + "";

                                                    //hyperDrClick.Attributes["onclick"] = "javascript:window.open('" + sURL + "' ,'','');";
                                                    //hyperDrClick.NavigateUrl = "#";
                                                    //hyperDrName.Attributes.Add("href", "javascript:showModalPopUp('" + sf_code + "','" + dsRCPA.Tables[0].Rows[i]["Trans_Detail_Slno"].ToString() + "','" + drdoc["Activity_Date"].ToString() + "')");
                                                    tc_det_dr_Click.Width = 150;
                                                    tc_det_dr_Click.Controls.Add(hyperDrClick);
                                                    break;
                                                }
                                            }

                                            tr_det_sno.Cells.Add(tc_det_dr_Click);

                                            tbldetail.Rows.Add(tr_det_sno);
                                        }
                                    }

                                    //form1.Controls.Add(tbldetail);

                                    tc_det_head_main2.Controls.Add(tbldetail);
                                    tr_det_head_main.Cells.Add(tc_det_head_main2);
                                    tbldetail_main.Rows.Add(tr_det_head_main);

                                    //form1.Controls.Add(tbldetail_main);
                                    ExportDiv.Controls.Add(tbldetail_main);

                                    if (iCount > 0)
                                    {
                                        Table tbl_doc_empty = new Table();
                                        TableRow tr_doc_empty = new TableRow();
                                        TableCell tc_doc_empty = new TableCell();
                                        Literal lit_doc_empty = new Literal();
                                        lit_doc_empty.Text = "<BR>";
                                        tc_doc_empty.Controls.Add(lit_doc_empty);
                                        tr_doc_empty.Cells.Add(tc_doc_empty);
                                        tbl_doc_empty.Rows.Add(tr_doc_empty);
                                        //form1.Controls.Add(tbl_doc_empty);
                                        ExportDiv.Controls.Add(tbl_doc_empty);
                                    }

                                    //2-Chemists

                                    Table tbldetail_main5 = new Table();
                                    tbldetail_main5.BorderStyle = BorderStyle.None;
                                    tbldetail_main5.Width = 1100;
                                    tbldetail_main5.Attributes.Add("style", "text-wrap:nowrap;");
                                    TableRow tr_det_head_main5 = new TableRow();
                                    TableCell tc_det_head_main5 = new TableCell();
                                    tc_det_head_main5.Width = 100;
                                    Literal lit_det_main5 = new Literal();
                                    lit_det_main5.Text = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
                                    tc_det_head_main5.Controls.Add(lit_det_main5);
                                    tr_det_head_main5.Cells.Add(tc_det_head_main5);

                                    TableCell tc_det_head_main6 = new TableCell();
                                    tc_det_head_main6.Width = 1000;


                                    Table tbldetailChe = new Table();
                                    tbldetailChe.BorderStyle = BorderStyle.Solid;
                                    tbldetailChe.BorderWidth = 1;
                                    tbldetailChe.GridLines = GridLines.Both;
                                    tbldetailChe.Width = 1500;
                                    tbldetailChe.Style.Add("border-collapse", "collapse");
                                    tbldetailChe.Style.Add("border", "solid 1px Black");

                                    // dsdoc = dc.get_dcr_che_details(sf_code, drdoc["Activity_Date"].ToString(), 2); //2-Chemists

                                    dsDocChemist.Tables[0].DefaultView.RowFilter = "  Activity_Date= '" + drdoc["Activity_Date"].ToString() + "' ";
                                    DataTable dtChemist = dsDocChemist.Tables[0].DefaultView.ToTable("table1");
                                    DataSet dsChemist = new DataSet();
                                    dsDocChemist.Merge(dtChemist);
                                    dsChemist.Merge(dtChemist);

                                    Table tblChemist = new Table();
                                    tblChemist.BorderStyle = BorderStyle.None;
                                    tblChemist.BorderWidth = 1;
                                    tblChemist.GridLines = GridLines.None;
                                    tblChemist.Style.Add("Align", "Center");
                                    tblChemist.Width = 1500;
                                    //tblChemist.Style.Add("border-collapse", "collapse");
                                    //tblChemist.Style.Add("border", "solid 1px Black");

                                    TableRow tr_Chemist = new TableRow();
                                    TableCell tc_Chemist = new TableCell();
                                    tc_Chemist.BorderStyle = BorderStyle.None;
                                    tc_Chemist.ColumnSpan = 2;
                                    tc_Chemist.HorizontalAlign = HorizontalAlign.Center;
                                    tc_Chemist.Style.Add("font-name", "verdana;");
                                    tc_Chemist.Style.Add("font-size", "9pt");
                                    HyperLink lit_Chemist = new HyperLink();
                                    lit_Chemist.Text = "<u><b> Chemist " + "</b></u>";
                                    lit_Chemist.Style.Add("color", "Red");
                                    //tc_Chemist.Controls.Add(lit_Chemist);
                                    //tr_Chemist.Cells.Add(tc_Chemist);
                                    //tblChemist.Rows.Add(tr_Chemist);
                                    //form1.Controls.Add(tblChemist);

                                    iCount = 0;
                                    dsRCPA = dcr.get_RCPA_Capture_Chemist(sf_code, drdoc["Activity_Date"].ToString());
                                    if (dsChemist.Tables[0].Rows.Count > 0)
                                    {
                                        TableRow tr_det_head = new TableRow();
                                        TableCell tc_det_head_SNo = new TableCell();
                                        tc_det_head_SNo.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_SNo.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_SNo.BorderWidth = 1;
                                        Literal lit_det_head_SNo = new Literal();
                                        lit_det_head_SNo.Text = "<b>S.No</b>";
                                        tc_det_head_SNo.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_SNo.Controls.Add(lit_det_head_SNo);
                                        tr_det_head.Cells.Add(tc_det_head_SNo);

                                        TableCell tc_det_head_Session = new TableCell();
                                        tc_det_head_Session.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_Session.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_Session.BorderWidth = 1;
                                        Literal lit_det_head_Session = new Literal();
                                        lit_det_head_Session.Text = "<b> Session </b>";
                                        tc_det_head_Session.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_Session.Controls.Add(lit_det_head_Session);
                                        tr_det_head.Cells.Add(tc_det_head_Session);
                                        
                                        TableCell tc_det_head_Time = new TableCell();
                                        tc_det_head_Time.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_Time.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_Time.BorderWidth = 1;
                                        Literal lit_det_head_Time = new Literal();
                                        lit_det_head_Time.Text = "<b> Time </b>";
                                        tc_det_head_Time.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_Time.Controls.Add(lit_det_head_Time);
                                        tr_det_head.Cells.Add(tc_det_head_Time);

                                        TableCell tc_det_head_doc = new TableCell();
                                        tc_det_head_doc.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_doc.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_doc.BorderWidth = 1;
                                        Literal lit_det_head_doc = new Literal();
                                        lit_det_head_doc.Text = "<b>Chemists Name</b>";
                                        tc_det_head_doc.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_doc.Controls.Add(lit_det_head_doc);
                                        tr_det_head.Cells.Add(tc_det_head_doc);

                                    //TableCell tc_det_head_Visit_Time = new TableCell();
                                    //tc_det_head_Visit_Time.BorderStyle = BorderStyle.Solid;
                                    //tc_det_head_Visit_Time.HorizontalAlign = HorizontalAlign.Center;
                                    //tc_det_head_Visit_Time.BorderWidth = 1;
                                    //Literal lit_det_head_Visit_time = new Literal();
                                    //lit_det_head_Visit_time.Text = "<b>Visit Time</b>";
                                    //tc_det_head_Visit_Time.Attributes.Add("Class", "tr_det_head");
                                    //tc_det_head_Visit_Time.Controls.Add(lit_det_head_Visit_time);
                                    //tr_det_head.Cells.Add(tc_det_head_Visit_Time);

                                    //TableCell tc_det_head_Last_Updated = new TableCell();
                                    //tc_det_head_Last_Updated.BorderStyle = BorderStyle.Solid;
                                    //tc_det_head_Last_Updated.HorizontalAlign = HorizontalAlign.Center;
                                    //tc_det_head_Last_Updated.BorderWidth = 1;
                                    //Literal lit_det_head_Last_Updated = new Literal();
                                    //lit_det_head_Last_Updated.Text = "<b>Last Updated</b>";
                                    //tc_det_head_Last_Updated.Attributes.Add("Class", "tr_det_head");
                                    //tc_det_head_Last_Updated.Controls.Add(lit_det_head_Last_Updated);
                                    //tr_det_head.Cells.Add(tc_det_head_Last_Updated);

                                        TableCell tc_det_head_Address = new TableCell();
                                        tc_det_head_Address.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_Address.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_Address.BorderWidth = 1;
                                        Literal lit_det_head_Address = new Literal();
                                        lit_det_head_Address.Text = "<b>Address</b>";
                                        tc_det_head_Address.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_Address.Controls.Add(lit_det_head_Address);
                                        tr_det_head.Cells.Add(tc_det_head_Address);

                                        TableCell tc_det_head_catg = new TableCell();
                                        tc_det_head_catg.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_catg.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_catg.BorderWidth = 1;
                                        Literal lit_det_head_catg = new Literal();
                                        lit_det_head_catg.Text = "<b>POB</b>";
                                        tc_det_head_catg.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_catg.Controls.Add(lit_det_head_catg);
                                        tr_det_head.Cells.Add(tc_det_head_catg);
                                       
                                        TableCell tc_det_head_ww = new TableCell();
                                        tc_det_head_ww.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_ww.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_ww.BorderWidth = 1;
                                        Literal lit_det_head_ww = new Literal();
                                        lit_det_head_ww.Text = "<b>Worked With</b>";
                                        tc_det_head_ww.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_ww.Controls.Add(lit_det_head_ww);
                                        tr_det_head.Cells.Add(tc_det_head_ww);

                                        TableCell tc_det_head_ProdSample = new TableCell();
                                        tc_det_head_ProdSample.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_ProdSample.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_ProdSample.BorderWidth = 1;
                                        Literal lit_det_head_ProdSample = new Literal();
                                        lit_det_head_ProdSample.Text = "<b>Product Sampled</b>";
                                        tc_det_head_ProdSample.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_ProdSample.Controls.Add(lit_det_head_ProdSample);
                                        tr_det_head.Cells.Add(tc_det_head_ProdSample);
                                        
                                        TableCell tc_det_head_Input = new TableCell();
                                        tc_det_head_Input.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_Input.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_Input.BorderWidth = 1;
                                        Literal lit_det_head_Input = new Literal();
                                        lit_det_head_Input.Text = "<b>Input</b>";
                                        tc_det_head_Input.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_Input.Controls.Add(lit_det_head_Input);
                                        tr_det_head.Cells.Add(tc_det_head_Input);

                                    //TableCell tc_det_head_Act_Place_Worked = new TableCell();
                                    //tc_det_head_Act_Place_Worked.BorderStyle = BorderStyle.Solid;
                                    //tc_det_head_Act_Place_Worked.Visible = false;
                                    //tc_det_head_Act_Place_Worked.HorizontalAlign = HorizontalAlign.Center;
                                    //tc_det_head_Act_Place_Worked.BorderWidth = 1;
                                    //Literal lit_det_head_Act_Place_Worked = new Literal();
                                    //lit_det_head_Act_Place_Worked.Text = "<b>Actual Place of Worked</b>";
                                    //tc_det_head_Act_Place_Worked.Attributes.Add("Class", "tr_det_head");
                                    //tc_det_head_Act_Place_Worked.Controls.Add(lit_det_head_Act_Place_Worked);
                                    //tr_det_head.Cells.Add(tc_det_head_Act_Place_Worked);

                                    //TableCell tc_det_head_CallFeedBack = new TableCell();
                                    //tc_det_head_CallFeedBack.BorderStyle = BorderStyle.Solid;
                                    //tc_det_head_CallFeedBack.HorizontalAlign = HorizontalAlign.Center;
                                    //tc_det_head_CallFeedBack.BorderWidth = 1;
                                    //Literal lit_det_head_CallFeedBack = new Literal();
                                    //lit_det_head_CallFeedBack.Text = "<b>Call Feedback</b>";
                                    //tc_det_head_CallFeedBack.Attributes.Add("Class", "tr_det_head");
                                    //tc_det_head_CallFeedBack.Controls.Add(lit_det_head_CallFeedBack);
                                    //tr_det_head.Cells.Add(tc_det_head_CallFeedBack);

                                        TableCell tc_det_head_LatLog = new TableCell();
                                        tc_det_head_LatLog.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_LatLog.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_LatLog.BorderWidth = 1;
                                        Literal lit_det_head_LatLog = new Literal();
                                        lit_det_head_LatLog.Text = "<b>Lat & Log</b>";
                                        tc_det_head_LatLog.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_LatLog.Controls.Add(lit_det_head_LatLog);
                                        tr_det_head.Cells.Add(tc_det_head_LatLog);

                                        TableCell tc_det_head_ActAddress = new TableCell();
                                        tc_det_head_ActAddress.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_ActAddress.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_ActAddress.BorderWidth = 1;
                                        Literal lit_det_head_ActAddress = new Literal();
                                        lit_det_head_ActAddress.Text = "<b>Actual Address</b>";
                                        tc_det_head_ActAddress.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_ActAddress.Controls.Add(lit_det_head_ActAddress);
                                        tr_det_head.Cells.Add(tc_det_head_ActAddress);

                                        TableCell tc_det_head_CallRemarks = new TableCell();
                                        tc_det_head_CallRemarks.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_CallRemarks.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_CallRemarks.BorderWidth = 1;
                                        Literal lit_det_head_CallRemarks = new Literal();
                                        lit_det_head_CallRemarks.Text = "<b>Call Remarks</b>";
                                        tc_det_head_CallRemarks.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_CallRemarks.Controls.Add(lit_det_head_CallRemarks);
                                        tr_det_head.Cells.Add(tc_det_head_CallRemarks);
                                        
                                        TableCell tc_det_head_Click = new TableCell();
                                        tc_det_head_Click.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_Click.BorderWidth = 1;
                                        tc_det_head_Click.HorizontalAlign = HorizontalAlign.Center;
                                        Literal lit_det_head_Click = new Literal();
                                        lit_det_head_Click.Text = "Photo";
                                        tc_det_head_Click.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_Click.Controls.Add(lit_det_head_Click);
                                        tr_det_head.Cells.Add(tc_det_head_Click);

                                        tbldetailChe.Rows.Add(tr_det_head);

                                        iCount = 0;
                                        foreach (DataRow drdoctor in dsChemist.Tables[0].Rows)
                                        {
                                            if (lit_Terr.Text == "")
                                            {
                                                lit_Terr.Text = "<span style='margin-left:20px'><b> Territory Worked </b></span>" + "<span style='margin-left:15px'></span>:" + "<span style='margin-left:21px;text-align:right'>" + drdoctor["che_POB_Name"].ToString() + "</span>";
                                            }
                                            if (drdoctor["GeoAddrs"].ToString() != "")
                                            {
                                                tc_Chemist.Controls.Add(lit_Chemist);
                                                tr_Chemist.Cells.Add(tc_Chemist);
                                                tblChemist.Rows.Add(tr_Chemist);
                                                //form1.Controls.Add(tblChemist);
                                                ExportDiv.Controls.Add(tblChemist);
                                            }
                                            //sURL = "DCR_ShowMap.aspx?sf_Code=" + sf_code + " &strDate=" + drdoc["Activity_Date"].ToString() + "&Map=" + "1" + " ";
                                            //lit_Chemist.Attributes["onclick"] = "javascript:window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                            //lit_Chemist.NavigateUrl = "#";

                                            TableRow tr_det_sno = new TableRow();
                                            TableCell tc_det_SNo = new TableCell();
                                            iCount += 1;
                                            Literal lit_det_SNo = new Literal();
                                            lit_det_SNo.Text = "<center>" + iCount.ToString() + "</center>";
                                            tc_det_SNo.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_SNo.BorderStyle = BorderStyle.Solid;
                                            tc_det_SNo.BorderWidth = 1;
                                            tc_det_SNo.Controls.Add(lit_det_SNo);
                                            tr_det_sno.Cells.Add(tc_det_SNo);

                                            TableCell tc_det_dr_Session = new TableCell();
                                            Literal lit_det_dr_Session = new Literal();
                                            lit_det_dr_Session.Text = "&nbsp;&nbsp;" + drdoctor["Session"].ToString();
                                            tc_det_dr_Session.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_dr_Session.BorderStyle = BorderStyle.Solid;
                                            tc_det_dr_Session.BorderWidth = 1;
                                            tc_det_dr_Session.Controls.Add(lit_det_dr_Session);
                                            tr_det_sno.Cells.Add(tc_det_dr_Session);
                                            
                                            
                                            TableCell tc_det_dr_Time = new TableCell();
                                            Literal lit_det_dr_Time = new Literal();
                                            lit_det_dr_Time.Text = "&nbsp;&nbsp;" + drdoctor["Time"].ToString();
                                            tc_det_dr_Time.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_dr_Time.BorderStyle = BorderStyle.Solid;
                                            tc_det_dr_Time.BorderWidth = 1;
                                            tc_det_dr_Time.Controls.Add(lit_det_dr_Time);
                                            tr_det_sno.Cells.Add(tc_det_dr_Time);

                                            TableCell tc_det_dr_name = new TableCell();
                                            Literal lit_det_dr_name = new Literal();
                                            lit_det_dr_name.Text = "&nbsp;&nbsp;" + drdoctor["Chemists_Name"].ToString();
                                            tc_det_dr_name.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_dr_name.BorderStyle = BorderStyle.Solid;
                                            tc_det_dr_name.BorderWidth = 1;
                                            tc_det_dr_name.Controls.Add(lit_det_dr_name);
                                            tr_det_sno.Cells.Add(tc_det_dr_name);

                                            TableCell tc_det_dr_Address = new TableCell();
                                            Literal lit_det_dr_Address = new Literal();
                                            lit_det_dr_Address.Text = "&nbsp;&nbsp;" + drdoctor["chemists_address1"].ToString();
                                            tc_det_dr_Address.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_dr_Address.BorderStyle = BorderStyle.Solid;
                                            tc_det_dr_Address.BorderWidth = 1;
                                            tc_det_dr_Address.Controls.Add(lit_det_dr_Address);
                                            tr_det_sno.Cells.Add(tc_det_dr_Address);

                                            TableCell tc_det_dr_POB = new TableCell();
                                            Literal lit_det_dr_POB = new Literal();
                                            lit_det_dr_POB.Text = "&nbsp;&nbsp;" + drdoctor["POB"].ToString();
                                            tc_det_dr_POB.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_dr_POB.BorderStyle = BorderStyle.Solid;
                                            tc_det_dr_POB.BorderWidth = 1;
                                            tc_det_dr_POB.Controls.Add(lit_det_dr_POB);
                                            tr_det_sno.Cells.Add(tc_det_dr_POB);


                                        //TableCell tc_det_dr_VisitTime = new TableCell();
                                        //Literal lit_det_dr_VisitTime = new Literal();
                                        //lit_det_dr_VisitTime.Text = "&nbsp;&nbsp;" + drdoctor["vstTime"].ToString();
                                        //tc_det_dr_VisitTime.Attributes.Add("Class", "tbldetail_Data");
                                        //tc_det_dr_VisitTime.BorderStyle = BorderStyle.Solid;
                                        //tc_det_dr_VisitTime.BorderWidth = 1;
                                        //tc_det_dr_VisitTime.Controls.Add(lit_det_dr_VisitTime);
                                        //tr_det_sno.Cells.Add(tc_det_dr_VisitTime);

                                        //TableCell tc_det_dr_LastUpdated = new TableCell();
                                        //Literal lit_det_dr_LastUpdated = new Literal();
                                        //lit_det_dr_LastUpdated.Text = "&nbsp;&nbsp;" + drdoctor["ModTime"].ToString();
                                        //tc_det_dr_LastUpdated.Attributes.Add("Class", "tbldetail_Data");
                                        //tc_det_dr_LastUpdated.BorderStyle = BorderStyle.Solid;
                                        //tc_det_dr_LastUpdated.BorderWidth = 1;
                                        //tc_det_dr_LastUpdated.Controls.Add(lit_det_dr_LastUpdated);
                                        //tr_det_sno.Cells.Add(tc_det_dr_LastUpdated);

                                            TableCell tc_det_work = new TableCell();
                                            Literal lit_det_work = new Literal();
                                            lit_det_work.Text = "&nbsp;&nbsp;" + drdoctor["Worked_with_Name"].ToString().Replace(Sf_Name.Trim(), "Self");
                                            tc_det_work.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_work.BorderStyle = BorderStyle.Solid;
                                            tc_det_work.BorderWidth = 1;
                                            tc_det_work.Controls.Add(lit_det_work);
                                            tr_det_sno.Cells.Add(tc_det_work);

                                             
                                            TableCell tc_det_dr_ProdSample = new TableCell();
                                            Literal lit_det_dr_ProdSample = new Literal(); 
                                            lit_det_dr_ProdSample.Text = "&nbsp;&nbsp;" + drdoctor["Product_Detail"].ToString();
                                            tc_det_dr_ProdSample.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_dr_ProdSample.BorderStyle = BorderStyle.Solid;
                                            tc_det_dr_ProdSample.BorderWidth = 1;
                                            tc_det_dr_ProdSample.Width = 250;
                                            tc_det_dr_ProdSample.Controls.Add(lit_det_dr_ProdSample);
                                            tr_det_sno.Cells.Add(tc_det_dr_ProdSample);
                                            
                                            TableCell tc_det_dr_Gift = new TableCell();
                                            Literal lit_det_dr_Gift = new Literal(); 
                                            lit_det_dr_Gift.Text = "&nbsp;&nbsp;" + drdoctor["additional_gift_dtl"].ToString();
                                            tc_det_dr_Gift.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_dr_Gift.BorderStyle = BorderStyle.Solid;
                                            tc_det_dr_Gift.BorderWidth = 1;
                                            tc_det_dr_Gift.Width = 250;
                                            tc_det_dr_Gift.Controls.Add(lit_det_dr_Gift);
                                            tr_det_sno.Cells.Add(tc_det_dr_Gift);

                                            TableCell tc_det_LatLog = new TableCell();
                                            HyperLink lit_det_LatLog = new HyperLink();
                                            lit_det_LatLog.Text = drdoctor["lati"].ToString() + " - " + drdoctor["long"].ToString();
                                            sURL = "Location_Finder_1.aspx?sf_Name=" + "&SFCode=" + "/" + sf_code + "/" + "&DivID=" + div_code + " &StrDate=" + "/" + drdoc["Activity_Date"].ToString() + "/&Mode=" + "/" + "C" + "";
                                            lit_det_LatLog.Attributes["onclick"] = "window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                            lit_det_LatLog.NavigateUrl = "#";
                                            tc_det_LatLog.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_LatLog.BorderStyle = BorderStyle.Solid;
                                            tc_det_LatLog.BorderWidth = 1;
                                            tc_det_LatLog.Controls.Add(lit_det_LatLog);
                                            tr_det_sno.Cells.Add(tc_det_LatLog);

                                            TableCell tc_det_dr_Act_Place_Worked = new TableCell();
                                            Literal lit_det_dr_Act_Place_Worked = new Literal();
                                            lit_det_dr_Act_Place_Worked.Text = "&nbsp;&nbsp;" + drdoctor["GeoAddrs"].ToString();
                                            tc_det_dr_Act_Place_Worked.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_dr_Act_Place_Worked.BorderStyle = BorderStyle.Solid;
                                            tc_det_dr_Act_Place_Worked.BorderWidth = 1;
                                            tc_det_dr_Act_Place_Worked.Width = 250;
                                            tc_det_dr_Act_Place_Worked.Controls.Add(lit_det_dr_Act_Place_Worked);
                                            tr_det_sno.Cells.Add(tc_det_dr_Act_Place_Worked);

                                            TableCell tc_det_dr_Act_Remarks = new TableCell();
                                            Literal lit_det_dr_Act_Remarks = new Literal();
                                            lit_det_dr_Act_Remarks.Text = "&nbsp;&nbsp;" + drdoctor["activity_remarks"].ToString();
                                            tc_det_dr_Act_Remarks.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_dr_Act_Remarks.BorderStyle = BorderStyle.Solid;
                                            tc_det_dr_Act_Remarks.BorderWidth = 1;
                                            tc_det_dr_Act_Remarks.Width = 250;
                                            tc_det_dr_Act_Remarks.Controls.Add(lit_det_dr_Act_Remarks);
                                            tr_det_sno.Cells.Add(tc_det_dr_Act_Remarks);

                                        //TableCell tc_det_dr_CallFeedBack = new TableCell();
                                        //Literal lit_det_dr_CallFeedBack = new Literal();
                                        //lit_det_dr_CallFeedBack.Text = "&nbsp;&nbsp;" + drdoctor["Rx"].ToString();
                                        //tc_det_dr_CallFeedBack.Attributes.Add("Class", "tbldetail_Data");
                                        //tc_det_dr_CallFeedBack.BorderStyle = BorderStyle.Solid;
                                        //tc_det_dr_CallFeedBack.BorderWidth = 1;
                                        //tc_det_dr_CallFeedBack.Controls.Add(lit_det_dr_CallFeedBack);
                                        //tr_det_sno.Cells.Add(tc_det_dr_CallFeedBack);

                                        //TableCell tc_det_spec = new TableCell();
                                        //Literal lit_det_spec = new Literal();
                                        //lit_det_spec.Text = "&nbsp;&nbsp;" + drdoctor["POB"].ToString();
                                        //tc_det_spec.Attributes.Add("Class", "tbldetail_Data");
                                        //tc_det_spec.BorderStyle = BorderStyle.Solid;
                                        //tc_det_spec.BorderWidth = 1;
                                        //tc_det_spec.Controls.Add(lit_det_spec);
                                        //tr_det_sno.Cells.Add(tc_det_spec);

                                            TableCell tc_det_dr_Click = new TableCell(); 
                                            HyperLink hyperDrClick = new HyperLink(); 
                                            tc_det_dr_Click.Width = 150;
                                            tc_det_dr_Click.Controls.Add(hyperDrClick);
                                            tr_det_sno.Cells.Add(tc_det_dr_Click);

                                            for (int i = 0; i < dsRCPA.Tables[0].Rows.Count; i++)
                                            {
                                                if (dsRCPA.Tables[0].Rows[i]["Trans_Detail_Name"].ToString() == drdoctor["Chemists_Name"].ToString())
                                                {

                                                    hyperDrClick.Text = "&nbsp;" + "Click here";

                                                    sURL = "rptRemarks.aspx?sf_code=" + sf_code + "&Trans_Detail_Slno=" + dsRCPA.Tables[0].Rows[i]["Trans_Detail_Slno"].ToString() + "&Date=" + drdoc["Activity_Date"].ToString() + "&Doc_Name=" + drdoctor["Chemists_Name"].ToString() + "";

                                                    hyperDrClick.Attributes["onclick"] = "javascript:window.open('" + sURL + "' ,'','');";
                                                    hyperDrClick.NavigateUrl = "#";
                                                    //hyperDrName.Attributes.Add("href", "javascript:showModalPopUp('" + sf_code + "','" + dsRCPA.Tables[0].Rows[i]["Trans_Detail_Slno"].ToString() + "','" + drdoc["Activity_Date"].ToString() + "')");
                                                    tc_det_dr_Click.Controls.Add(hyperDrClick);
                                                    break;
                                                }

                                            }

                                            tr_det_sno.Cells.Add(tc_det_dr_Click);

                                            tbldetailChe.Rows.Add(tr_det_sno);
                                        }
                                    }

                                    //form1.Controls.Add(tbldetailChe);

                                    tc_det_head_main6.Controls.Add(tbldetailChe);
                                    tr_det_head_main5.Cells.Add(tc_det_head_main6);
                                    tbldetail_main5.Rows.Add(tr_det_head_main5);

                                    //form1.Controls.Add(tbldetail_main5);
                                    ExportDiv.Controls.Add(tbldetail_main5);


                                    if (iCount > 0)
                                    {
                                        Table tbl_chem_empty = new Table();
                                        TableRow tr_chem_empty = new TableRow();
                                        TableCell tc_chem_empty = new TableCell();
                                        Literal lit_chem_empty = new Literal();
                                        lit_chem_empty.Text = "<BR>";
                                        tc_chem_empty.Controls.Add(lit_chem_empty);
                                        tr_chem_empty.Cells.Add(tc_chem_empty);
                                        tbl_chem_empty.Rows.Add(tr_chem_empty);
                                        //form1.Controls.Add(tbl_chem_empty);

                                        ExportDiv.Controls.Add(tbl_chem_empty);
                                    }

                                    //4-UnListed Doctor

                                    Table tbldetail_main7 = new Table();
                                    tbldetail_main7.BorderStyle = BorderStyle.None;
                                    tbldetail_main7.Width = 1100;
                                    tbldetail_main7.Attributes.Add("style", "text-wrap:nowrap;");
                                    TableRow tr_det_head_main7 = new TableRow();
                                    TableCell tc_det_head_main7 = new TableCell();
                                    tc_det_head_main7.Width = 100;
                                    Literal lit_det_main7 = new Literal();
                                    lit_det_main7.Text = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
                                    tc_det_head_main7.Controls.Add(lit_det_main7);
                                    tr_det_head_main7.Cells.Add(tc_det_head_main7);

                                    TableCell tc_det_head_main8 = new TableCell();
                                    tc_det_head_main8.Width = 1000;

                                    Table tblUnLstDoc = new Table();
                                    tblUnLstDoc.BorderStyle = BorderStyle.Solid;
                                    tblUnLstDoc.BorderWidth = 1;
                                    tblUnLstDoc.GridLines = GridLines.Both;
                                    tblUnLstDoc.Width = 1500;
                                    tblUnLstDoc.Style.Add("border-collapse", "collapse");
                                    tblUnLstDoc.Style.Add("border", "solid 1px Black");

                                    dsDocUnlist.Tables[0].DefaultView.RowFilter = "  Activity_Date= '" + drdoc["Activity_Date"].ToString() + "' ";
                                    DataTable dtUnlist = dsDocUnlist.Tables[0].DefaultView.ToTable("table1");
                                    DataSet dsUnlist = new DataSet();
                                    dsDocUnlist.Merge(dtUnlist);
                                    dsUnlist.Merge(dtUnlist);

                                    Table tblUnLstDocHead = new Table();
                                    tblUnLstDocHead.BorderStyle = BorderStyle.Solid;
                                    tblUnLstDocHead.BorderWidth = 1;
                                    tblUnLstDocHead.GridLines = GridLines.Both;
                                    tblUnLstDocHead.Width = 1500;
                                    //tbldetail.Width = 2000;
                                    //tblUnLstDocHead.Style.Add("border-collapse", "collapse");
                                    //tblUnLstDocHead.Style.Add("border", "solid 1px Black");

                                    TableRow tr_UnlstDocHead = new TableRow();
                                    TableCell tc_UnLstDocHead = new TableCell();
                                    tc_UnLstDocHead.BorderStyle = BorderStyle.None;
                                    tc_UnLstDocHead.ColumnSpan = 2;
                                    tc_UnLstDocHead.HorizontalAlign = HorizontalAlign.Center;
                                    tc_UnLstDocHead.Style.Add("font-name", "verdana;");
                                    tc_UnLstDocHead.Style.Add("font-name", "verdana;");
                                    tc_UnLstDocHead.Style.Add("font-size", "9pt");
                                    HyperLink lit_UnLstDocHead = new HyperLink();
                                    lit_UnLstDocHead.Text = "<u><b> UnlistedDoc " + "</b></u>";
                                    //tc_UnLstDocHead.Controls.Add(lit_UnLstDocHead);
                                    //tr_UnlstDocHead.Cells.Add(tc_UnLstDocHead);
                                    //tblUnLstDocHead.Rows.Add(tr_UnlstDocHead);
                                    //form1.Controls.Add(tblUnLstDocHead);

                                    // dsdoc = dc.get_unlst_doc_details(sf_code, drdoc["Activity_Date"].ToString(), 1); //1-Listed Doctor
                                   // dsRCPA = dcr.get_RCPA_Capture_Unlist(sf_code, drdoc["Activity_Date"].ToString());
                                    iCount = 0;
                                    if (dsUnlist.Tables[0].Rows.Count > 0)
                                    {
                                        TableRow tr_UnLst_doc_head = new TableRow();
                                        TableCell tc_UnLst_doc_head_SNo = new TableCell();
                                        tc_UnLst_doc_head_SNo.BorderStyle = BorderStyle.Solid;
                                        tc_UnLst_doc_head_SNo.HorizontalAlign = HorizontalAlign.Center;
                                        tc_UnLst_doc_head_SNo.BorderWidth = 1;
                                        Literal lit_undet_head_SNo = new Literal();
                                        lit_undet_head_SNo.Text = "<b>S.No</b>";
                                        tc_UnLst_doc_head_SNo.Attributes.Add("Class", "tr_det_head");
                                        tc_UnLst_doc_head_SNo.Controls.Add(lit_undet_head_SNo);
                                        tr_UnLst_doc_head.Cells.Add(tc_UnLst_doc_head_SNo);

                                        TableCell tc_undet_head_Ses = new TableCell();
                                        tc_undet_head_Ses.BorderStyle = BorderStyle.Solid;
                                        tc_undet_head_Ses.HorizontalAlign = HorizontalAlign.Center;
                                        tc_undet_head_Ses.BorderWidth = 1;
                                        Literal lit_undet_head_Ses = new Literal();
                                        lit_undet_head_Ses.Text = "<b>Session</b>";
                                        tc_undet_head_Ses.Attributes.Add("Class", "tr_det_head");
                                        tc_undet_head_Ses.Controls.Add(lit_undet_head_Ses);
                                        tr_UnLst_doc_head.Cells.Add(tc_undet_head_Ses);

                                        TableCell tc_det_head_time = new TableCell();
                                        tc_det_head_time.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_time.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_time.BorderWidth = 1;
                                        Literal lit_det_head_time = new Literal();
                                        lit_det_head_time.Text = "<b>Time</b>";
                                        tc_det_head_time.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_time.Controls.Add(lit_det_head_time);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_head_time);
                                        
                                        TableCell tc_det_head_doc = new TableCell();
                                        tc_det_head_doc.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_doc.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_doc.BorderWidth = 1;
                                        Literal lit_det_head_doc = new Literal();
                                        lit_det_head_doc.Text = "<b>UnListed  Doctor Name</b>";
                                        tc_det_head_doc.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_doc.Controls.Add(lit_det_head_doc);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_head_doc);

                                        TableCell tc_det_head_Address = new TableCell();
                                        tc_det_head_Address.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_Address.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_Address.BorderWidth = 1;
                                        Literal lit_det_head_Address = new Literal();
                                        lit_det_head_Address.Text = "<b>Address</b>";
                                        tc_det_head_Address.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_Address.Controls.Add(lit_det_head_Address);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_head_Address);

                                        TableCell tc_det_head_catg = new TableCell();
                                        tc_det_head_catg.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_catg.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_catg.BorderWidth = 1;
                                        Literal lit_det_head_catg = new Literal();
                                        lit_det_head_catg.Text = "<b>Category</b>";
                                        tc_det_head_catg.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_catg.Controls.Add(lit_det_head_catg);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_head_catg);
                                        
                                        TableCell tc_det_head_spec = new TableCell();
                                        tc_det_head_spec.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_spec.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_spec.BorderWidth = 1;
                                        Literal lit_det_head_spec = new Literal();
                                        lit_det_head_spec.Text = "<b>Speciality</b>";
                                        tc_det_head_spec.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_spec.Controls.Add(lit_det_head_spec);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_head_spec);

                                        TableCell tc_det_head_Qual = new TableCell();
                                        tc_det_head_Qual.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_Qual.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_Qual.BorderWidth = 1;
                                        Literal lit_det_head_Qual = new Literal();
                                        lit_det_head_Qual.Text = "<b>Qualification</b>";
                                        tc_det_head_Qual.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_Qual.Controls.Add(lit_det_head_Qual);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_head_Qual);

                                         TableCell tc_det_head_Plan_Name = new TableCell();
                                         tc_det_head_Plan_Name.BorderStyle = BorderStyle.Solid;
                                         tc_det_head_Plan_Name.BorderWidth = 1;
                                         tc_det_head_Plan_Name.HorizontalAlign = HorizontalAlign.Center;
                                         Literal lit_det_head_Plan_Name = new Literal();
                                         //tc_det_head_Plan_Name.Width = 200;
                                         if (dsTerritory.Tables[0].Rows.Count > 0)
                                         {
                                             lit_det_head_Plan_Name.Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
                                         }
                                         //lit_det_head_Plan_Name.Text = "<b>Territory Name</b>";
                                         tc_det_head_Plan_Name.Attributes.Add("Class", "tr_det_head");
                                         tc_det_head_Plan_Name.Controls.Add(lit_det_head_Plan_Name);
                                         tr_UnLst_doc_head.Cells.Add(tc_det_head_Plan_Name);

                                    //TableCell tc_det_head_LastUpdated = new TableCell();
                                    //tc_det_head_LastUpdated.BorderStyle = BorderStyle.Solid;
                                    //tc_det_head_LastUpdated.HorizontalAlign = HorizontalAlign.Center;
                                    //tc_det_head_LastUpdated.BorderWidth = 1;
                                    //Literal lit_det_head_LastUpdated = new Literal();
                                    //lit_det_head_LastUpdated.Text = "<b>Last Updated</b>";
                                    //tc_det_head_LastUpdated.Attributes.Add("Class", "tr_det_head");
                                    //tc_det_head_LastUpdated.Controls.Add(lit_det_head_LastUpdated);
                                    //tr_UnLst_doc_head.Cells.Add(tc_det_head_LastUpdated);

                                        TableCell tc_det_head_TerType = new TableCell();
                                        tc_det_head_TerType.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_TerType.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_TerType.BorderWidth = 1;
                                        Literal lit_det_head_TerType = new Literal();
                                        lit_det_head_TerType.Text = "<b>Territory Type</b>";
                                        tc_det_head_TerType.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_TerType.Controls.Add(lit_det_head_TerType);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_head_TerType);
                                        
                                        TableCell tc_det_head_ww = new TableCell();
                                        tc_det_head_ww.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_ww.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_ww.BorderWidth = 1;
                                        Literal lit_det_head_ww = new Literal();
                                        lit_det_head_ww.Text = "<b>Worked With</b>";
                                        tc_det_head_ww.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_ww.Controls.Add(lit_det_head_ww);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_head_ww);

                                        TableCell tc_det_head_POB = new TableCell();
                                        tc_det_head_POB.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_POB.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_POB.BorderWidth = 1;
                                        Literal lit_det_head_POB = new Literal();
                                        lit_det_head_POB.Text = "<b>POB</b>";
                                        tc_det_head_POB.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_POB.Controls.Add(lit_det_head_POB);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_head_POB);

                                    //TableCell tc_det_head_visit = new TableCell();
                                    //tc_det_head_visit.BorderStyle = BorderStyle.Solid;
                                    //tc_det_head_visit.HorizontalAlign = HorizontalAlign.Center;
                                    //tc_det_head_visit.BorderWidth = 1;
                                    //Literal lit_det_head_visit = new Literal();
                                    //lit_det_head_visit.Text = "<b>Latest Visit</b>";
                                    //tc_det_head_visit.Attributes.Add("Class", "tr_det_head");
                                    //tc_det_head_visit.Controls.Add(lit_det_head_visit);
                                    //tr_UnLst_doc_head.Cells.Add(tc_det_head_visit);


                                        TableCell tc_det_head_prod = new TableCell();
                                        tc_det_head_prod.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_prod.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_prod.BorderWidth = 1;
                                        Literal lit_det_head_prod = new Literal();
                                        lit_det_head_prod.Text = "<b>Product Detailed</b>";
                                        tc_det_head_prod.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_prod.Controls.Add(lit_det_head_prod);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_head_prod);
                                        
                                        TableCell tc_det_head_prodSample = new TableCell();
                                        tc_det_head_prodSample.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_prodSample.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_prodSample.BorderWidth = 1;
                                        Literal lit_det_head_prodSample = new Literal();
                                        lit_det_head_prodSample.Text = "<b>Product Sampled</b>";
                                        tc_det_head_prodSample.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_prodSample.Controls.Add(lit_det_head_prodSample);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_head_prodSample);
                                        
                                        TableCell tc_det_head_prodRx = new TableCell();
                                        tc_det_head_prodRx.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_prodRx.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_prodRx.BorderWidth = 1;
                                        Literal lit_det_head_prodRx = new Literal();
                                        lit_det_head_prodRx.Text = "<b>Product Rx</b>";
                                        tc_det_head_prodRx.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_prodRx.Controls.Add(lit_det_head_prodRx);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_head_prodRx);
                                        
                                        //TableCell tc_det_dr_Act_Place_Worked = new TableCell();
                                        //Literal lit_det_dr_Act_Place_Worked = new Literal();
                                        //lit_det_dr_Act_Place_Worked.Text = "<b>Actual_Place_of_Worked</b>";
                                        //tc_det_dr_Act_Place_Worked.Attributes.Add("Class", "tr_det_head");
                                        //tc_det_dr_Act_Place_Worked.BorderStyle = BorderStyle.Solid;
                                        //tc_det_dr_Act_Place_Worked.BorderWidth = 1;
                                        //tc_det_dr_Act_Place_Worked.Controls.Add(lit_det_dr_Act_Place_Worked);
                                        //tr_UnLst_doc_head.Cells.Add(tc_det_dr_Act_Place_Worked);

                                        TableCell tc_det_dr_CallFeedBack = new TableCell();
                                        Literal lit_det_dr_CallFeedBack = new Literal();
                                        lit_det_dr_CallFeedBack.Text = "<b>Call Feedback</b>";
                                        tc_det_dr_CallFeedBack.Attributes.Add("Class", "tr_det_head");
                                        tc_det_dr_CallFeedBack.BorderStyle = BorderStyle.Solid;
                                        tc_det_dr_CallFeedBack.BorderWidth = 1;
                                        tc_det_dr_CallFeedBack.Controls.Add(lit_det_dr_CallFeedBack);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_dr_CallFeedBack);

                                        TableCell tc_det_dr_CallRemarks = new TableCell();
                                        Literal lit_det_dr_CallRemarks = new Literal();
                                        lit_det_dr_CallRemarks.Text = "<b>Call Remarks</b>";
                                        tc_det_dr_CallRemarks.Attributes.Add("Class", "tr_det_head");
                                        tc_det_dr_CallRemarks.BorderStyle = BorderStyle.Solid;
                                        tc_det_dr_CallRemarks.BorderWidth = 1;
                                        tc_det_dr_CallRemarks.Controls.Add(lit_det_dr_CallRemarks);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_dr_CallRemarks);

                                        TableCell tc_det_head_gift = new TableCell();
                                        tc_det_head_gift.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_gift.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_gift.BorderWidth = 1;
                                        Literal lit_det_head_gift = new Literal();
                                        lit_det_head_gift.Text = "<b>Input</b>";
                                        tc_det_head_gift.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_gift.Controls.Add(lit_det_head_gift);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_head_gift);
                                        
                                        TableCell tc_det_head_LatLog = new TableCell();
                                        tc_det_head_LatLog.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_LatLog.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_LatLog.BorderWidth = 1;
                                        Literal lit_det_head_LatLog = new Literal();
                                        lit_det_head_LatLog.Text = "<b>Lat & Log</b>";
                                        tc_det_head_LatLog.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_LatLog.Controls.Add(lit_det_head_LatLog);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_head_LatLog);

                                        TableCell tc_det_head_ActAddress = new TableCell();
                                        tc_det_head_ActAddress.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_ActAddress.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_ActAddress.BorderWidth = 1;
                                        Literal lit_det_head_ActAddress = new Literal();
                                        lit_det_head_ActAddress.Text = "<b>Actual Address</b>";
                                        tc_det_head_ActAddress.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_ActAddress.Controls.Add(lit_det_head_ActAddress);
                                        tr_UnLst_doc_head.Cells.Add(tc_det_head_ActAddress); 
                                        
                                        //TableCell tc_det_dr_UnPhoto = new TableCell();
                                        //Literal lit_det_dr_UnPhoto = new Literal();
                                        //lit_det_dr_UnPhoto.Text = "<b>Photo</b>";
                                        //tc_det_dr_UnPhoto.Attributes.Add("Class", "tr_det_head");
                                        //tc_det_dr_UnPhoto.BorderStyle = BorderStyle.Solid;
                                        //tc_det_dr_UnPhoto.BorderWidth = 1;
                                        //tc_det_dr_UnPhoto.Controls.Add(lit_det_dr_UnPhoto);
                                        //tr_UnLst_doc_head.Cells.Add(tc_det_dr_UnPhoto);

                                        tblUnLstDoc.Rows.Add(tr_UnLst_doc_head);

                                        iCount = 0;
                                        foreach (DataRow drdoctor in dsUnlist.Tables[0].Rows)
                                        {
                                            if (drdoctor["GeoAddrs"].ToString() != "")
                                            {
                                                tc_UnLstDocHead.Controls.Add(lit_UnLstDocHead);
                                                tr_UnlstDocHead.Cells.Add(tc_UnLstDocHead);
                                                tblUnLstDocHead.Rows.Add(tr_UnlstDocHead);
                                                //form1.Controls.Add(tblUnLstDocHead);
                                                ExportDiv.Controls.Add(tblUnLstDocHead);
                                            }
                                            //sURL = "DCR_ShowMap.aspx?sf_Code=" + sf_code + " &strDate=" + drdoc["Activity_Date"].ToString() + "&Map=" + "2" + " ";
                                            //lit_UnLstDocHead.Attributes["onclick"] = "javascript:window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                            //lit_UnLstDocHead.NavigateUrl = "#";

                                            TableRow tr_det_sno = new TableRow();
                                            TableCell tc_det_SNo = new TableCell();
                                            iCount += 1;
                                            Literal lit_det_SNo = new Literal();
                                            lit_det_SNo.Text = "<center>" + iCount.ToString() + "</center>";
                                            tc_det_SNo.BorderStyle = BorderStyle.Solid;
                                            tc_det_SNo.BorderWidth = 1;
                                            tc_det_SNo.Controls.Add(lit_det_SNo);
                                            tr_det_sno.Cells.Add(tc_det_SNo);

                                            TableCell tc_det_Ses = new TableCell();
                                            Literal lit_det_Ses = new Literal();
                                            lit_det_Ses.Text = "&nbsp;&nbsp;" + drdoctor["Session"].ToString();
                                            tc_det_Ses.BorderStyle = BorderStyle.Solid;
                                            tc_det_Ses.BorderWidth = 1;
                                            tc_det_Ses.Controls.Add(lit_det_Ses);
                                            tr_det_sno.Cells.Add(tc_det_Ses);

                                            TableCell tc_det_time = new TableCell();
                                            Literal lit_det_time = new Literal();
                                            lit_det_time.Text = "&nbsp;&nbsp;" + drdoctor["Time"].ToString();
                                            tc_det_time.BorderStyle = BorderStyle.Solid;
                                            tc_det_time.BorderWidth = 1;
                                            tc_det_time.Controls.Add(lit_det_time);
                                            tr_det_sno.Cells.Add(tc_det_time);
                                            
                                            TableCell tc_det_dr_name = new TableCell();
                                            Literal lit_det_dr_name = new Literal();
                                            lit_det_dr_name.Text = "&nbsp;&nbsp;" + drdoctor["UnListedDr_Name"].ToString();
                                            tc_det_dr_name.BorderStyle = BorderStyle.Solid;
                                            tc_det_dr_name.BorderWidth = 1;
                                            tc_det_dr_name.Controls.Add(lit_det_dr_name);
                                            tr_det_sno.Cells.Add(tc_det_dr_name);

                                            TableCell tc_det_dr_Address = new TableCell();
                                            Literal lit_det_dr_Address = new Literal();
                                            lit_det_dr_Address.Text = "&nbsp;&nbsp;" + drdoctor["Unlisteddr_address1"].ToString();
                                            tc_det_dr_Address.BorderStyle = BorderStyle.Solid;
                                            tc_det_dr_Address.BorderWidth = 1;
                                            tc_det_dr_Address.Controls.Add(lit_det_dr_Address);
                                            tr_det_sno.Cells.Add(tc_det_dr_Address);

                                            TableCell tc_det_catg = new TableCell();
                                            Literal lit_det_catg = new Literal();
                                            lit_det_catg.Text = "&nbsp;&nbsp;" + drdoctor["Doc_Cat_Name"].ToString();
                                            tc_det_catg.BorderStyle = BorderStyle.Solid;
                                            tc_det_catg.BorderWidth = 1;
                                            tc_det_catg.Controls.Add(lit_det_catg);
                                            tr_det_sno.Cells.Add(tc_det_catg);
                                            
                                            TableCell tc_det_spec = new TableCell();
                                            Literal lit_det_spec = new Literal();
                                            lit_det_spec.Text = "&nbsp;&nbsp;" + drdoctor["Doc_Special_Name"].ToString();
                                            tc_det_spec.BorderStyle = BorderStyle.Solid;
                                            tc_det_spec.BorderWidth = 1;
                                            tc_det_spec.Controls.Add(lit_det_spec);
                                            tr_det_sno.Cells.Add(tc_det_spec);

                                            TableCell tc_det_Qual = new TableCell();
                                            Literal lit_det_Qual = new Literal();
                                            lit_det_Qual.Text = "&nbsp;&nbsp;" + drdoctor["Doc_QuaName"].ToString();
                                            tc_det_Qual.BorderStyle = BorderStyle.Solid;
                                            tc_det_Qual.BorderWidth = 1;
                                            tc_det_Qual.Controls.Add(lit_det_Qual);
                                            tr_det_sno.Cells.Add(tc_det_Qual);


                                        //TableCell tc_det_LastUpdate = new TableCell();
                                        //Literal lit_det_LastUpdate = new Literal();
                                        //lit_det_LastUpdate.Text = "&nbsp;&nbsp;" + drdoctor["ModTime"].ToString();
                                        //tc_det_LastUpdate.BorderStyle = BorderStyle.Solid;
                                        //tc_det_LastUpdate.BorderWidth = 1;
                                        //tc_det_LastUpdate.Controls.Add(lit_det_LastUpdate);
                                        //tr_det_sno.Cells.Add(tc_det_LastUpdate);

                                            TableCell tc_det_SDP = new TableCell();
                                            Literal lit_det_SDP = new Literal();
                                            lit_det_SDP.Text = "&nbsp;&nbsp;" + drdoctor["SDP_Name"].ToString();
                                            tc_det_SDP.BorderStyle = BorderStyle.Solid;
                                            tc_det_SDP.BorderWidth = 1;
                                            tc_det_SDP.Controls.Add(lit_det_SDP);
                                            tr_det_sno.Cells.Add(tc_det_SDP);

                                            TableCell tc_det_TerType = new TableCell();
                                            Literal lit_det_TerType = new Literal();
                                            lit_det_TerType.Text = "&nbsp;&nbsp;" + drdoctor["Territory_Cat"].ToString();
                                            tc_det_TerType.BorderStyle = BorderStyle.Solid;
                                            tc_det_TerType.BorderWidth = 1;
                                            tc_det_TerType.Controls.Add(lit_det_TerType);
                                            tr_det_sno.Cells.Add(tc_det_TerType);
                                            
                                            TableCell tc_det_work = new TableCell();
                                            Literal lit_det_work = new Literal();
                                            lit_det_work.Text = "&nbsp;&nbsp;" + drdoctor["Worked_with_Name"].ToString();
                                            tc_det_work.BorderStyle = BorderStyle.Solid;
                                            tc_det_work.BorderWidth = 1;
                                            tc_det_work.Controls.Add(lit_det_work);
                                            tr_det_sno.Cells.Add(tc_det_work);

                                            TableCell tc_det_POB = new TableCell();
                                            Literal lit_det_POB = new Literal();
                                            lit_det_POB.Text = "&nbsp;&nbsp;" + drdoctor["POB"].ToString();
                                            tc_det_POB.BorderStyle = BorderStyle.Solid;
                                            tc_det_POB.BorderWidth = 1;
                                            tc_det_POB.Controls.Add(lit_det_POB);
                                            tr_det_sno.Cells.Add(tc_det_POB);
                                            
                                            TableCell tc_det_Detailed = new TableCell();
                                            Literal lit_det_Detailed = new Literal();
                                            lit_det_Detailed.Text = "&nbsp;&nbsp;" + drdoctor["Detailed"].ToString();
                                            tc_det_Detailed.BorderStyle = BorderStyle.Solid;
                                            tc_det_Detailed.BorderWidth = 1;
                                            tc_det_Detailed.Controls.Add(lit_det_Detailed);
                                            tr_det_sno.Cells.Add(tc_det_Detailed);
                                            
                                            TableCell tc_det_Sampled = new TableCell();
                                            Literal lit_det_Sampled = new Literal();
                                            lit_det_Sampled.Text = "&nbsp;&nbsp;" + drdoctor["Sampled"].ToString();
                                            tc_det_Sampled.BorderStyle = BorderStyle.Solid;
                                            tc_det_Sampled.BorderWidth = 1;
                                            tc_det_Sampled.Controls.Add(lit_det_Sampled);
                                            tr_det_sno.Cells.Add(tc_det_Sampled);
                                            
                                            TableCell tc_det_PrdRx = new TableCell();
                                            Literal lit_det_PrdRx = new Literal();
                                            lit_det_PrdRx.Text = "&nbsp;&nbsp;" + drdoctor["PrdRx"].ToString();
                                            tc_det_PrdRx.BorderStyle = BorderStyle.Solid;
                                            tc_det_PrdRx.BorderWidth = 1;
                                            tc_det_PrdRx.Controls.Add(lit_det_PrdRx);
                                            tr_det_sno.Cells.Add(tc_det_PrdRx);

                                        //TableCell tc_det_lvisit = new TableCell();
                                        //Literal lit_det_lvisit = new Literal();
                                        //lit_det_lvisit.Text = ""; // drdoctor["lvisit"].ToString();
                                        //tc_det_lvisit.BorderStyle = BorderStyle.Solid;
                                        //tc_det_lvisit.BorderWidth = 1;
                                        //tc_det_lvisit.Controls.Add(lit_det_lvisit);
                                        //tr_det_sno.Cells.Add(tc_det_lvisit);


                                            TableCell tc_det_CallFeedBack = new TableCell();
                                            Literal lit_det_CallFeedBack = new Literal();
                                            lit_det_CallFeedBack.Text = "&nbsp;&nbsp;" + drdoctor["CallFeed"].ToString();
                                            tc_det_CallFeedBack.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_CallFeedBack.BorderStyle = BorderStyle.Solid;
                                            tc_det_CallFeedBack.BorderWidth = 1;
                                            tc_det_CallFeedBack.Controls.Add(lit_det_CallFeedBack);
                                            tr_det_sno.Cells.Add(tc_det_CallFeedBack);

                                            TableCell tc_det_CallRemarks = new TableCell();
                                            Literal lit_det_CallRemarks = new Literal();
                                            lit_det_CallRemarks.Text = "&nbsp;&nbsp;" + drdoctor["Activity_Remarks"].ToString();
                                            tc_det_CallRemarks.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_CallRemarks.BorderStyle = BorderStyle.Solid;
                                            tc_det_CallRemarks.BorderWidth = 1;
                                            tc_det_CallRemarks.Controls.Add(lit_det_CallRemarks);
                                            tr_det_sno.Cells.Add(tc_det_CallRemarks);
                                            
                                            TableCell tc_det_gift = new TableCell();
                                            Literal lit_det_gift = new Literal();
                                            lit_det_gift.Text = "&nbsp;&nbsp;" + drdoctor["Gift_Name"].ToString().Replace("~", " ").Trim();
                                            tc_det_gift.BorderStyle = BorderStyle.Solid;
                                            tc_det_gift.BorderWidth = 1;
                                            tc_det_gift.Controls.Add(lit_det_gift);
                                            tr_det_sno.Cells.Add(tc_det_gift);

                                        //TableCell tc_det_prod = new TableCell();
                                        //Literal lit_det_prod = new Literal();
                                        //lit_det_prod.Text = drdoctor["Gift_Name"].ToString().Replace("~", "(").Trim(); 
                                        //tc_det_prod.BorderStyle = BorderStyle.Solid;
                                        //tc_det_prod.BorderWidth = 1;
                                        //tc_det_prod.Controls.Add(lit_det_prod);
                                        //tr_det_sno.Cells.Add(tc_det_prod);

                                            TableCell tc_det_LatLog = new TableCell();
                                            HyperLink lit_det_Latlog = new HyperLink();
                                            lit_det_Latlog.Text = drdoctor["lati"].ToString() + " - " + drdoctor["long"].ToString();
                                            sURL = "Location_Finder_1.aspx?sf_Name=" + "&SFCode=" + "/" + sf_code + "/" + "&DivID=" + div_code + " &StrDate=" + "/" + drdoc["Activity_Date"].ToString() + "/&Mode=" + "/" + "ULD" + "";
                                            lit_det_Latlog.Attributes["onclick"] = "window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                            lit_det_Latlog.NavigateUrl = "#";
                                            tc_det_LatLog.BorderStyle = BorderStyle.Solid;
                                            tc_det_LatLog.BorderWidth = 1;
                                            tc_det_LatLog.Controls.Add(lit_det_Latlog);
                                            tr_det_sno.Cells.Add(tc_det_LatLog);

                                            TableCell tc_det_Act_Place_Worked = new TableCell();
                                            Literal lit_det_Act_Place_Worked = new Literal();
                                            tc_det_Act_Place_Worked.Visible = false;
                                            lit_det_Act_Place_Worked.Text = "&nbsp;&nbsp;" + drdoctor["GeoAddrs"].ToString();
                                            tc_det_Act_Place_Worked.Attributes.Add("Class", "tbldetail_Data");
                                            tc_det_Act_Place_Worked.BorderStyle = BorderStyle.Solid;
                                            tc_det_Act_Place_Worked.BorderWidth = 1;
                                            tc_det_Act_Place_Worked.Width = 250;
                                            tc_det_Act_Place_Worked.Controls.Add(lit_det_Act_Place_Worked);
                                            tr_det_sno.Cells.Add(tc_det_Act_Place_Worked);

                                       

                                            //TableCell tc_det_dr_Click = new TableCell();
                                            //HyperLink hyperDrClick = new HyperLink();
                                            //tc_det_dr_Click.Width = 150;
                                            //tc_det_dr_Click.Controls.Add(hyperDrClick);
                                            //tr_det_sno.Cells.Add(tc_det_dr_Click);
                                            //for (int i = 0; i < dsRCPA.Tables[0].Rows.Count; i++)
                                            //{
                                            //    if (dsRCPA.Tables[0].Rows[i]["Trans_Detail_Name"].ToString() == drdoctor["Chemists_Name"].ToString())
                                            //    {

                                            //        hyperDrClick.Text = "&nbsp;" + "Click here";

                                            //        sURL = "rptRemarks.aspx?sf_code=" + sf_code + "&Trans_Detail_Slno=" + dsRCPA.Tables[0].Rows[i]["Trans_Detail_Slno"].ToString() + "&Date=" + drdoc["Activity_Date"].ToString() + "&Doc_Name=" + drdoctor["Chemists_Name"].ToString() + "";

                                            //        hyperDrClick.Attributes["onclick"] = "javascript:window.open('" + sURL + "' ,'','');";
                                            //        hyperDrClick.NavigateUrl = "#";
                                            //        //hyperDrName.Attributes.Add("href", "javascript:showModalPopUp('" + sf_code + "','" + dsRCPA.Tables[0].Rows[i]["Trans_Detail_Slno"].ToString() + "','" + drdoc["Activity_Date"].ToString() + "')");
                                            //        tc_det_dr_Click.Controls.Add(hyperDrClick);
                                            //        break;
                                            //    }

                                            //}

                                            tblUnLstDoc.Rows.Add(tr_det_sno);
                                        }
                                    }

                                    //form1.Controls.Add(tblUnLstDoc);

                                    tc_det_head_main8.Controls.Add(tblUnLstDoc);
                                    tr_det_head_main7.Cells.Add(tc_det_head_main8);
                                    tbldetail_main7.Rows.Add(tr_det_head_main7);

                                    //form1.Controls.Add(tbldetail_main7);
                                    ExportDiv.Controls.Add(tbldetail_main7);


                                    if (iCount > 0)
                                    {
                                        Table tbl_undoc_empty = new Table();
                                        TableRow tr_undoc_empty = new TableRow();
                                        TableCell tc_undoc_empty = new TableCell();
                                        Literal lit_undoc_empty = new Literal();
                                        lit_undoc_empty.Text = "<BR>";
                                        tc_undoc_empty.Controls.Add(lit_undoc_empty);
                                        tr_undoc_empty.Cells.Add(tc_undoc_empty);
                                        tbl_undoc_empty.Rows.Add(tr_undoc_empty);
                                        //form1.Controls.Add(tbl_undoc_empty);
                                        ExportDiv.Controls.Add(tbl_undoc_empty);
                                    }

                                    // 3- Stockist

                                    //5-Hospitals

                                    Table tbldetail_main11 = new Table();
                                    tbldetail_main11.BorderStyle = BorderStyle.None;
                                    tbldetail_main11.Width = 1100;
                                    tbldetail_main11.Attributes.Add("style", "text-wrap:nowrap;");
                                    TableRow tr_det_head_main11 = new TableRow();
                                    TableCell tc_det_head_main11 = new TableCell();
                                    tr_det_head_main11.Width = 100;
                                    Literal lit_det_main11 = new Literal();
                                    lit_det_main11.Text = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
                                    tc_det_head_main11.Controls.Add(lit_det_main11);
                                    tr_det_head_main11.Cells.Add(tc_det_head_main11);

                                    TableCell tc_det_head_main12 = new TableCell();
                                    tc_det_head_main12.Width = 1000;


                                    Table tbldetailstk = new Table();
                                    tbldetailstk.BorderStyle = BorderStyle.Solid;
                                    tbldetailstk.BorderWidth = 1;
                                    tbldetailstk.GridLines = GridLines.Both;
                                    tbldetailstk.Width = 1500;
                                    tbldetailstk.Style.Add("border-collapse", "collapse");
                                    tbldetailstk.Style.Add("border", "solid 1px Black");

                                    dsDocStk.Tables[0].DefaultView.RowFilter = "  Activity_Date= '" + drdoc["Activity_Date"].ToString() + "' ";
                                    DataTable dtStk = dsDocStk.Tables[0].DefaultView.ToTable("table1");
                                    DataSet dsStk = new DataSet();
                                    dsDocStk.Merge(dtStk);
                                    dsStk.Merge(dtStk);

                                    //dsdoc = dc.get_dcr_stk_details(sf_code, drdoc["Activity_Date"].ToString(), 3); //3-Stockist

                                    //dsRCPA = dcr.get_RCPA_Capture_Stockist(sf_code, drdoc["Activity_Date"].ToString());
                                    iCount = 0;
                                    if (dsStk.Tables[0].Rows.Count > 0)
                                    {
                                        TableRow tr_det_head = new TableRow();
                                        TableCell tc_det_head_SNo = new TableCell();
                                        tc_det_head_SNo.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_SNo.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_SNo.BorderWidth = 1;
                                        Literal lit_det_head_SNo = new Literal();
                                        lit_det_head_SNo.Text = "<b>S.No</b>";
                                        tc_det_head_SNo.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_SNo.Controls.Add(lit_det_head_SNo);
                                        tr_det_head.Cells.Add(tc_det_head_SNo);

                                        //TableCell tc_det_head_Time = new TableCell();
                                        //tc_det_head_Time.BorderStyle = BorderStyle.Solid;
                                        //tc_det_head_Time.HorizontalAlign = HorizontalAlign.Center;
                                        //tc_det_head_Time.BorderWidth = 1;
                                        //Literal lit_det_head_Time = new Literal();
                                        //lit_det_head_Time.Text = "<b>Time</b>";
                                        //tc_det_head_Time.Attributes.Add("Class", "tr_det_head");
                                        //tc_det_head_Time.Controls.Add(lit_det_head_Time);
                                        //tr_det_head.Cells.Add(tc_det_head_Time);

                                        TableCell tc_det_head_doc = new TableCell();
                                        tc_det_head_doc.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_doc.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_doc.BorderWidth = 1;
                                        Literal lit_det_head_doc = new Literal();
                                        lit_det_head_doc.Text = "<b>Stockist Name</b>";
                                        tc_det_head_doc.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_doc.Controls.Add(lit_det_head_doc);
                                        tr_det_head.Cells.Add(tc_det_head_doc);

                                    //TableCell tc_det_head_VistTime = new TableCell();
                                    //tc_det_head_VistTime.BorderStyle = BorderStyle.Solid;
                                    //tc_det_head_VistTime.HorizontalAlign = HorizontalAlign.Center;
                                    //tc_det_head_VistTime.BorderWidth = 1;
                                    //Literal lit_det_head_VistTime = new Literal();
                                    //lit_det_head_VistTime.Text = "<b>Visit Time</b>";
                                    //tc_det_head_VistTime.Attributes.Add("Class", "tr_det_head");
                                    //tc_det_head_VistTime.Controls.Add(lit_det_head_VistTime);
                                    //tr_det_head.Cells.Add(tc_det_head_VistTime);

                                    //TableCell tc_det_head_LastUpdate = new TableCell();
                                    //tc_det_head_LastUpdate.BorderStyle = BorderStyle.Solid;
                                    //tc_det_head_LastUpdate.HorizontalAlign = HorizontalAlign.Center;
                                    //tc_det_head_LastUpdate.BorderWidth = 1;
                                    //Literal lit_det_head_LastUpdate = new Literal();
                                    //lit_det_head_LastUpdate.Text = "<b>Last Updated</b>";
                                    //tc_det_head_LastUpdate.Attributes.Add("Class", "tr_det_head");
                                    //tc_det_head_LastUpdate.Controls.Add(lit_det_head_LastUpdate);
                                    //tr_det_head.Cells.Add(tc_det_head_LastUpdate);

                                        TableCell tc_det_head_catg = new TableCell();
                                        tc_det_head_catg.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_catg.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_catg.BorderWidth = 1;
                                        Literal lit_det_head_catg = new Literal();
                                        lit_det_head_catg.Text = "<b>POB</b>";
                                        tc_det_head_catg.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_catg.Controls.Add(lit_det_head_catg);
                                        tr_det_head.Cells.Add(tc_det_head_catg);
                                        
                                        TableCell tc_det_head_ww = new TableCell();
                                        tc_det_head_ww.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_ww.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_ww.BorderWidth = 1;
                                        Literal lit_det_head_ww = new Literal();
                                        lit_det_head_ww.Text = "<b>Worked With</b>";
                                        tc_det_head_ww.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_ww.Controls.Add(lit_det_head_ww);
                                        tr_det_head.Cells.Add(tc_det_head_ww);

                                        TableCell tc_det_head_ActualPlace = new TableCell();
                                        tc_det_head_ActualPlace.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_ActualPlace.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_ActualPlace.BorderWidth = 1;
                                        tc_det_head_ActualPlace.Visible = false;
                                        Literal lit_det_head_ActualPlace = new Literal();
                                        lit_det_head_ActualPlace.Text = "<b>Actual Address</b>";
                                        tc_det_head_ActualPlace.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_ActualPlace.Controls.Add(lit_det_head_ActualPlace);
                                        tr_det_head.Cells.Add(tc_det_head_ActualPlace);

                                        //TableCell tc_det_head_CallFeedBack = new TableCell();
                                        //tc_det_head_CallFeedBack.BorderStyle = BorderStyle.Solid;
                                        //tc_det_head_CallFeedBack.HorizontalAlign = HorizontalAlign.Center;
                                        //tc_det_head_CallFeedBack.BorderWidth = 1;
                                        //Literal lit_det_head_CallFeedBack = new Literal();
                                        //lit_det_head_CallFeedBack.Text = "<b>Call Feedback</b>";
                                        //tc_det_head_CallFeedBack.Attributes.Add("Class", "tr_det_head");
                                        //tc_det_head_CallFeedBack.Controls.Add(lit_det_head_CallFeedBack);
                                        //tr_det_head.Cells.Add(tc_det_head_CallFeedBack);

                                        TableCell tc_det_head_LatLog = new TableCell();
                                        Literal lit_det_head_Latlog = new Literal();
                                        lit_det_head_Latlog.Text = "<b>Lat & Log</b>";
                                        tc_det_head_LatLog.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_LatLog.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_LatLog.BorderWidth = 1;
                                        tc_det_head_LatLog.Controls.Add(lit_det_head_Latlog);
                                        tr_det_head.Cells.Add(tc_det_head_LatLog);

                                        

                                        //TableCell tc_det_head_ChePhoto = new TableCell();
                                        //tc_det_head_ChePhoto.BorderStyle = BorderStyle.Solid;
                                        //tc_det_head_ChePhoto.HorizontalAlign = HorizontalAlign.Center;
                                        //tc_det_head_ChePhoto.BorderWidth = 1;
                                        //Literal lit_det_head_ChePhoto = new Literal();
                                        //lit_det_head_ChePhoto.Text = "<b>Photo</b>";
                                        //tc_det_head_ChePhoto.Attributes.Add("Class", "tr_det_head");
                                        //tc_det_head_ChePhoto.Controls.Add(lit_det_head_ChePhoto);
                                        //tr_det_head.Cells.Add(tc_det_head_ChePhoto);


                                        tbldetailstk.Rows.Add(tr_det_head);

                                        iCount = 0;
                                        foreach (DataRow drdoctor in dsStk.Tables[0].Rows)
                                        {
                                            TableRow tr_det_sno = new TableRow();
                                            TableCell tc_det_SNo = new TableCell();
                                            iCount += 1;
                                            Literal lit_det_SNo = new Literal();
                                            lit_det_SNo.Text = "<center>" + iCount.ToString() + "</center>";
                                            tc_det_SNo.BorderStyle = BorderStyle.Solid;
                                            tc_det_SNo.BorderWidth = 1;
                                            tc_det_SNo.Controls.Add(lit_det_SNo);
                                            tr_det_sno.Cells.Add(tc_det_SNo);

                                            //TableCell tc_det_dr_Time = new TableCell();
                                            //Literal lit_det_dr_Time = new Literal();
                                            //lit_det_dr_Time.Text = "&nbsp;&nbsp;" + drdoctor["Time"].ToString();
                                            //tc_det_dr_Time.BorderStyle = BorderStyle.Solid;
                                            //tc_det_dr_Time.BorderWidth = 1;
                                            //tc_det_dr_Time.Controls.Add(lit_det_dr_Time);
                                            //tr_det_sno.Cells.Add(tc_det_dr_Time);


                                            TableCell tc_det_dr_name = new TableCell();
                                            Literal lit_det_dr_name = new Literal();
                                            lit_det_dr_name.Text = "&nbsp;&nbsp;" + drdoctor["Stockist_Name"].ToString();
                                            tc_det_dr_name.BorderStyle = BorderStyle.Solid;
                                            tc_det_dr_name.BorderWidth = 1;
                                            tc_det_dr_name.Controls.Add(lit_det_dr_name);
                                            tr_det_sno.Cells.Add(tc_det_dr_name);


                                        //TableCell tc_det_dr_VisitTime = new TableCell();
                                        //Literal lit_det_dr_VisitTime = new Literal();
                                        //lit_det_dr_VisitTime.Text = "&nbsp;&nbsp;" + drdoctor["vstTime"].ToString();
                                        //tc_det_dr_VisitTime.BorderStyle = BorderStyle.Solid;
                                        //tc_det_dr_VisitTime.BorderWidth = 1;
                                        //tc_det_dr_VisitTime.Controls.Add(lit_det_dr_VisitTime);
                                        //tr_det_sno.Cells.Add(tc_det_dr_VisitTime);

                                        //TableCell tc_det_dr_LastUpdate = new TableCell();
                                        //Literal lit_det_dr_LastUpdate = new Literal();
                                        //lit_det_dr_LastUpdate.Text = "&nbsp;&nbsp;" + drdoctor["ModTime"].ToString();
                                        //tc_det_dr_LastUpdate.BorderStyle = BorderStyle.Solid;
                                        //tc_det_dr_LastUpdate.BorderWidth = 1;
                                        //tc_det_dr_LastUpdate.Controls.Add(lit_det_dr_LastUpdate);
                                        //tr_det_sno.Cells.Add(tc_det_dr_LastUpdate);

                                            TableCell tc_det_spec = new TableCell();
                                            Literal lit_det_spec = new Literal();
                                            lit_det_spec.Text = "&nbsp;&nbsp;" + drdoctor["POB"].ToString();
                                            tc_det_spec.BorderStyle = BorderStyle.Solid;
                                            tc_det_spec.BorderWidth = 1;
                                            tc_det_spec.Controls.Add(lit_det_spec);
                                            tr_det_sno.Cells.Add(tc_det_spec);
                                            
                                            TableCell tc_det_work = new TableCell();
                                            Literal lit_det_work = new Literal();
                                            lit_det_work.Text = "&nbsp;&nbsp;" + drdoctor["Worked_with_Name"].ToString();
                                            tc_det_work.BorderStyle = BorderStyle.Solid;
                                            tc_det_work.BorderWidth = 1;
                                            tc_det_work.Controls.Add(lit_det_work);
                                            tr_det_sno.Cells.Add(tc_det_work);

                                            TableCell tc_det_dr_Place_Worked = new TableCell();
                                            Literal lit_det_dr_Place_Worked = new Literal();
                                            tc_det_dr_Place_Worked.Visible = false;
                                            lit_det_dr_Place_Worked.Text = "&nbsp;&nbsp;" + drdoctor["GeoAddrs"].ToString();
                                            tc_det_dr_Place_Worked.BorderStyle = BorderStyle.Solid;
                                            tc_det_dr_Place_Worked.BorderWidth = 1;
                                            tc_det_dr_Place_Worked.Width = 250;
                                            tc_det_dr_Place_Worked.Controls.Add(lit_det_dr_Place_Worked);
                                            tr_det_sno.Cells.Add(tc_det_dr_Place_Worked);

                                            //TableCell tc_det_dr_Call_Feedback = new TableCell();
                                            //Literal lit_det_dr_Call_Feedback = new Literal();
                                            //lit_det_dr_Call_Feedback.Text = "&nbsp;&nbsp;" + drdoctor["Rx"].ToString();
                                            //tc_det_dr_Call_Feedback.BorderStyle = BorderStyle.Solid;
                                            //tc_det_dr_Call_Feedback.BorderWidth = 1;
                                            //tc_det_dr_Call_Feedback.Controls.Add(lit_det_dr_Call_Feedback);
                                            //tr_det_sno.Cells.Add(tc_det_dr_Call_Feedback);

                                            TableCell tc_det_LatLog = new TableCell();
                                            HyperLink lit_det_LatLog = new HyperLink();
                                            lit_det_LatLog.Text = drdoctor["lati"].ToString() + " - " + drdoctor["long"].ToString();
                                            sURL = "Location_Finder_1.aspx?sf_Name=" + "&SFCode=" + "/" + sf_code + "/" + "&DivID=" + div_code + " &StrDate=" + "/" + drdoc["Activity_Date"].ToString() + "/&Mode=" + "/" + "S" + "";
                                            lit_det_LatLog.Attributes["onclick"] = "window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                                            lit_det_LatLog.NavigateUrl = "#";
                                            tc_det_LatLog.BorderStyle = BorderStyle.Solid;
                                            tc_det_LatLog.BorderWidth = 1;
                                            tc_det_LatLog.Controls.Add(lit_det_LatLog);
                                            tr_det_sno.Cells.Add(tc_det_LatLog);


                                            

                                            //TableCell tc_det_dr_Click = new TableCell();
                                            //HyperLink hyperDrClick = new HyperLink();
                                            //tc_det_dr_Click.Width = 150;
                                            //tc_det_dr_Click.Controls.Add(hyperDrClick);
                                            //tr_det_sno.Cells.Add(tc_det_dr_Click);
                                            //for (int i = 0; i < dsRCPA.Tables[0].Rows.Count; i++)
                                            //{
                                            //    if (dsRCPA.Tables[0].Rows[i]["Trans_Detail_Name"].ToString() == drdoctor["Chemists_Name"].ToString())
                                            //    {

                                            //        hyperDrClick.Text = "&nbsp;" + "Click here";

                                            //        sURL = "rptRemarks.aspx?sf_code=" + sf_code + "&Trans_Detail_Slno=" + dsRCPA.Tables[0].Rows[i]["Trans_Detail_Slno"].ToString() + "&Date=" + drdoc["Activity_Date"].ToString() + "&Doc_Name=" + drdoctor["Chemists_Name"].ToString() + "";

                                            //        hyperDrClick.Attributes["onclick"] = "javascript:window.open('" + sURL + "' ,'','');";
                                            //        hyperDrClick.NavigateUrl = "#";
                                            //        //hyperDrName.Attributes.Add("href", "javascript:showModalPopUp('" + sf_code + "','" + dsRCPA.Tables[0].Rows[i]["Trans_Detail_Slno"].ToString() + "','" + drdoc["Activity_Date"].ToString() + "')");
                                            //        tc_det_dr_Click.Controls.Add(hyperDrClick);
                                            //        break;
                                            //    }

                                            //}

                                            tbldetailstk.Rows.Add(tr_det_sno);
                                        }
                                    }

                                    //form1.Controls.Add(tbldetailhos);

                                    tc_det_head_main12.Controls.Add(tbldetailstk);
                                    tr_det_head_main11.Cells.Add(tc_det_head_main12);
                                    tbldetail_main11.Rows.Add(tr_det_head_main11);

                                    //form1.Controls.Add(tbldetail_main11);
                                    ExportDiv.Controls.Add(tbldetail_main11);


                                    if (iCount > 0)
                                    {
                                        Table tbl_stk_empty = new Table();
                                        TableRow tr_stk_empty = new TableRow();
                                        TableCell tc_stk_empty = new TableCell();
                                        Literal lit_stk_empty = new Literal();
                                        lit_stk_empty.Text = "<BR>";
                                        tc_stk_empty.Controls.Add(lit_stk_empty);
                                        tr_stk_empty.Cells.Add(tc_stk_empty);
                                        tbl_stk_empty.Rows.Add(tr_stk_empty);
                                        // form1.Controls.Add(tbl_stk_empty);
                                        ExportDiv.Controls.Add(tbl_stk_empty);
                                    }

                                    //5-Hospitals

                                    Table tbldetail_main9 = new Table();
                                    tbldetail_main9.BorderStyle = BorderStyle.None;
                                    tbldetail_main9.Width = 1100;
                                    tbldetail_main9.Attributes.Add("style", "text-wrap:nowrap;");
                                    TableRow tr_det_head_main9 = new TableRow();
                                    TableCell tc_det_head_main9 = new TableCell();
                                    tc_det_head_main9.Width = 100;
                                    Literal lit_det_main9 = new Literal();
                                    lit_det_main9.Text = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
                                    tc_det_head_main9.Controls.Add(lit_det_main9);
                                    tr_det_head_main9.Cells.Add(tc_det_head_main9);

                                    TableCell tc_det_head_main10 = new TableCell();
                                    tc_det_head_main10.Width = 1000;


                                    Table tbldetailhos = new Table();
                                    tbldetailhos.BorderStyle = BorderStyle.Solid;
                                    tbldetailhos.BorderWidth = 1;
                                    tbldetailhos.GridLines = GridLines.Both;
                                    tbldetailhos.Width = 1500;
                                    tbldetailhos.Style.Add("border-collapse", "collapse");
                                    tbldetailhos.Style.Add("border", "solid 1px Black");

                                    dsDocHos.Tables[0].DefaultView.RowFilter = "  Activity_Date= '" + drdoc["Activity_Date"].ToString() + "' ";
                                    DataTable dtHos = dsDocHos.Tables[0].DefaultView.ToTable("table1");
                                    DataSet dsHos = new DataSet();
                                    dsDocStk.Merge(dtHos);
                                    dsHos.Merge(dtHos);

                                    // dsdoc = dc.get_dcr_hos_details(sf_code, drdoc["Activity_Date"].ToString(), 5); //5-Hospital
                                    iCount = 0;
                                    if (dsHos.Tables[0].Rows.Count > 0)
                                    {
                                        TableRow tr_det_head = new TableRow();
                                        TableCell tc_det_head_SNo = new TableCell();
                                        tc_det_head_SNo.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_SNo.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_SNo.BorderWidth = 1;
                                        Literal lit_det_head_SNo = new Literal();
                                        lit_det_head_SNo.Text = "<b>S.No</b>";
                                        tc_det_head_SNo.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_SNo.Controls.Add(lit_det_head_SNo);
                                        tr_det_head.Cells.Add(tc_det_head_SNo);

                                        TableCell tc_det_head_doc = new TableCell();
                                        tc_det_head_doc.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_doc.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_doc.BorderWidth = 1;
                                        Literal lit_det_head_doc = new Literal();
                                        lit_det_head_doc.Text = "<b>Hospital Name</b>";
                                        tc_det_head_doc.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_doc.Controls.Add(lit_det_head_doc);
                                        tr_det_head.Cells.Add(tc_det_head_doc);

                                        TableCell tc_det_head_ww = new TableCell();
                                        tc_det_head_ww.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_ww.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_ww.BorderWidth = 1;
                                        Literal lit_det_head_ww = new Literal();
                                        lit_det_head_ww.Text = "<b>Worked With</b>";
                                        tc_det_head_ww.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_ww.Controls.Add(lit_det_head_ww);
                                        tr_det_head.Cells.Add(tc_det_head_ww);

                                        TableCell tc_det_head_catg = new TableCell();
                                        tc_det_head_catg.BorderStyle = BorderStyle.Solid;
                                        tc_det_head_catg.HorizontalAlign = HorizontalAlign.Center;
                                        tc_det_head_catg.BorderWidth = 1;
                                        Literal lit_det_head_catg = new Literal();
                                        lit_det_head_catg.Text = "<b>POB</b>";
                                        tc_det_head_catg.Attributes.Add("Class", "tr_det_head");
                                        tc_det_head_catg.Controls.Add(lit_det_head_catg);
                                        tr_det_head.Cells.Add(tc_det_head_catg);


                                        tbldetailhos.Rows.Add(tr_det_head);

                                        iCount = 0;
                                        foreach (DataRow drdoctor in dsHos.Tables[0].Rows)
                                        {
                                            TableRow tr_det_sno = new TableRow();
                                            TableCell tc_det_SNo = new TableCell();
                                            iCount += 1;
                                            Literal lit_det_SNo = new Literal();
                                            lit_det_SNo.Text = "<center>" + iCount.ToString() + "</center>";
                                            tc_det_SNo.BorderStyle = BorderStyle.Solid;
                                            tc_det_SNo.BorderWidth = 1;
                                            tc_det_SNo.Controls.Add(lit_det_SNo);
                                            tr_det_sno.Cells.Add(tc_det_SNo);


                                            TableCell tc_det_dr_name = new TableCell();
                                            Literal lit_det_dr_name = new Literal();
                                            lit_det_dr_name.Text = "&nbsp;&nbsp;" + drdoctor["Hospital_Name"].ToString();
                                            tc_det_dr_name.BorderStyle = BorderStyle.Solid;
                                            tc_det_dr_name.BorderWidth = 1;
                                            tc_det_dr_name.Controls.Add(lit_det_dr_name);
                                            tr_det_sno.Cells.Add(tc_det_dr_name);


                                            TableCell tc_det_work = new TableCell();
                                            Literal lit_det_work = new Literal();
                                            lit_det_work.Text = "&nbsp;&nbsp;" + drdoctor["Worked_with_Name"].ToString();
                                            tc_det_work.BorderStyle = BorderStyle.Solid;
                                            tc_det_work.BorderWidth = 1;
                                            tc_det_work.Controls.Add(lit_det_work);
                                            tr_det_sno.Cells.Add(tc_det_work);


                                            TableCell tc_det_spec = new TableCell();
                                            Literal lit_det_spec = new Literal();
                                            lit_det_spec.Text = "&nbsp;&nbsp;" + drdoctor["POB"].ToString();
                                            tc_det_spec.BorderStyle = BorderStyle.Solid;
                                            tc_det_spec.BorderWidth = 1;
                                            tc_det_spec.Controls.Add(lit_det_spec);
                                            tr_det_sno.Cells.Add(tc_det_spec);

                                            tbldetailhos.Rows.Add(tr_det_sno);
                                        }
                                    }

                                    //form1.Controls.Add(tbldetailhos);

                                    tc_det_head_main10.Controls.Add(tbldetailhos);
                                    tr_det_head_main9.Cells.Add(tc_det_head_main10);
                                    tbldetail_main9.Rows.Add(tr_det_head_main9);

                                    //form1.Controls.Add(tbldetail_main9);

                                    ExportDiv.Controls.Add(tbldetail_main9);






                                    if (iCount > 0)
                                    {
                                        Table tbl_hosp_empty = new Table();
                                        TableRow tr_hosp_empty = new TableRow();
                                        TableCell tc_hosp_empty = new TableCell();
                                        Literal lit_hosp_empty = new Literal();
                                        lit_hosp_empty.Text = "<BR>";
                                        tc_hosp_empty.Controls.Add(lit_hosp_empty);
                                        tr_hosp_empty.Cells.Add(tc_hosp_empty);
                                        tbl_hosp_empty.Rows.Add(tr_hosp_empty);
                                        //form1.Controls.Add(tbl_hosp_empty);
                                        ExportDiv.Controls.Add(tbl_hosp_empty);
                                    }

                                    Table tbl_line = new Table();
                                    tbl_line.BorderStyle = BorderStyle.None;
                                    tbl_line.Width = 1000;
                                    tbl_line.Style.Add("border-collapse", "collapse");
                                    tbl_line.Style.Add("border-top", "none");
                                    tbl_line.Style.Add("border-right", "none");
                                    tbl_line.Style.Add("margin-left", "100px");
                                    tbl_line.Style.Add("border-bottom ", "solid 1px Black");

                                    TableRow tr_line = new TableRow();

                                    TableCell tc_line0 = new TableCell();
                                    tc_line0.Width = 100;
                                    Literal lit_line0 = new Literal();
                                    lit_line0.Text = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
                                    tc_line0.Controls.Add(lit_line0);
                                    tr_line.Cells.Add(tc_line0);

                                    TableCell tc_line = new TableCell();
                                    tc_line.Width = 1000;
                                    Literal lit_line = new Literal();
                                    // lit_line.Text = "<u>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</u>";
                                    tc_line.Controls.Add(lit_line);
                                    tr_line.Cells.Add(tc_line);
                                    tbl_line.Rows.Add(tr_line);
                                    //form1.Controls.Add(tbl_line);
                                    ExportDiv.Controls.Add(tbl_line);

                                }
                            }
                        }
                        else
                        {
                            //lblHead.Visible = true;
                            //lblHead.Style.Add("margin-top", "80px");
                            //lblHead.Text = "No Record Found";

                            //pnlbutton.Visible = false;

                            Table tbldetail_mainHoliday = new Table();
                            tbldetail_mainHoliday.BorderStyle = BorderStyle.None;
                            tbldetail_mainHoliday.Width = 1100;
                            tbldetail_mainHoliday.Attributes.Add("style", "text-wrap:nowrap;");
                            TableRow tr_det_head_mainHoliday = new TableRow();
                            TableCell tc_det_head_mainHolday = new TableCell();
                            tc_det_head_mainHolday.Width = 100;
                            Literal lit_det_mainHoliday = new Literal();
                            lit_det_mainHoliday.Text = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
                            tbldetail_mainHoliday.Style.Add("margin-top", "110px");
                            tc_det_head_mainHolday.Controls.Add(lit_det_mainHoliday);
                            tr_det_head_mainHoliday.Cells.Add(tc_det_head_mainHolday);

                            TableCell tc_det_head_mainHoliday = new TableCell();
                            tc_det_head_mainHoliday.Width = 800;

                            Table tbldetailHoliday = new Table();
                            tbldetailHoliday.BorderStyle = BorderStyle.Solid;
                            tbldetailHoliday.BorderWidth = 1;
                            tbldetailHoliday.GridLines = GridLines.Both;
                            tbldetailHoliday.Width = 1000;
                            tbldetailHoliday.Style.Add("border-collapse", "collapse");
                            tbldetailHoliday.Style.Add("border", "solid 1px Black");

                            TableRow tr_det_sno = new TableRow();
                            TableCell tc_det_SNo = new TableCell();
                            iCount += 1;
                            Literal lit_det_SNo = new Literal();
                            lit_det_SNo.Text = "No Record Found";
                            tc_det_SNo.BorderStyle = BorderStyle.Solid;
                            tc_det_SNo.Attributes.Add("Class", "NoRecord");

                            tc_det_SNo.HorizontalAlign = HorizontalAlign.Center;
                            tc_det_SNo.BorderWidth = 1;
                            tc_det_SNo.BorderStyle = BorderStyle.None;
                            tc_det_SNo.Controls.Add(lit_det_SNo);
                            tr_det_sno.Cells.Add(tc_det_SNo);

                            tbldetailHoliday.Rows.Add(tr_det_sno);

                            tc_det_head_mainHoliday.Controls.Add(tbldetailHoliday);
                            tr_det_head_mainHoliday.Cells.Add(tc_det_head_mainHoliday);
                            tbldetail_mainHoliday.Rows.Add(tr_det_head_mainHoliday);

                            //form1.Controls.Add(tbldetail_mainHoliday);
                            ExportDiv.Controls.Add(tbldetail_mainHoliday);


                        }
                    }
                }
             
        }
        catch (Exception ex)
        {
            Response.Write(ex.Message);
        }
    }
    
}