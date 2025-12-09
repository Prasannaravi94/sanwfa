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
//using iTextSharp.text;
using iTextSharp.text.pdf;
using iTextSharp.text.html;
using iTextSharp.text.html.simpleparser;
using System.Text;
using Bus_EReport;
using System.Net;
using DBase_EReport;
using System.Data.SqlClient;
public partial class MasterFiles_Reports_rptAppDashboard : System.Web.UI.Page
{
    string sfCode = string.Empty;
    string sfname = string.Empty;
    string divcode = string.Empty;
    string sCurrentDate = string.Empty;
    DataTable dtrowClr = null;
    List<int> iLstMonth = new List<int>();
    List<int> iLstYear = new List<int>();
    string mode = string.Empty;
    string txtEffFrom = string.Empty;
    DateTime datee;
    DataSet dsCheck = null;
    string strQry = string.Empty;
    string JsonStr = string.Empty;
    string div_code = string.Empty;
    DB_EReporting db_ER = new DB_EReporting();
    string txtEffTo = string.Empty;
    DateTime ddate;
    string fieldforcewise = string.Empty;
    string fromdatestring = string.Empty;
    string todatestring = string.Empty;
    DataSet dsSalesforce = null;
    string Rowname = string.Empty;
    int next = 1;

    protected void Page_Load(object sender, EventArgs e)
    {

        txtEffFrom = Request.QueryString["txtEffFrom"];
        sfCode = Request.QueryString["sfcode"];
        divcode = Request.QueryString["div_Code"];
        sfname = Request.QueryString["sf_name"];
        Session["div_code"] = divcode;

        txtEffTo = Request.QueryString["txtEffTo"];

        fieldforcewise = Request.QueryString["fieldforcewise"];

        fromdatestring = Convert.ToDateTime(txtEffFrom).ToString("yyyyMMdd");
        todatestring = Convert.ToDateTime(txtEffTo).ToString("yyyyMMdd");


        if (divcode == "undefined")
        {
            divcode = Session["div_code"].ToString();
        }

        datee = Convert.ToDateTime(txtEffFrom);

        lblRegionName.Text = sfname;


        lblHead.Text = "APP - Dashboard between " + txtEffFrom + " and " + txtEffTo;


        lblIDMonth.Visible = false;
        lblIDYear.Visible = false;
        //FillSF();      
        if (!Page.IsPostBack)
        {
            FillApp();
            FillSF_Alpha();


            ViewState["next"] = 2;
            ViewState["prev"] = 1;
        }

        FillgridColor();
    }

    private void FillApp()
    {
        string date = datee.ToString("MM-dd-yyyy");

         

         if (fieldforcewise == "1")
         {
             ddlFieldForce.Visible = true;
             FillMRfor_mr();
             ddlFieldForce.Visible = true;
             btnnext.Visible = true;
             btnprev.Visible = true;
             dlAlpha.Visible = false;
             strQry = "EXEC APPSDashboard_Fieldforce '" + divcode + "','" + ddlFieldForce.SelectedValue + "','" + fromdatestring + "','" + todatestring + "'";
         }
         else
         {


             strQry = "EXEC APPSDashboard_new '" + divcode + "','" + sfCode + "','" + date + "'";
         }

        dsCheck = db_ER.Exec_DataSet(strQry);

        dtrowClr = dsCheck.Tables[0].Copy();
        if (dsCheck.Tables[0].Rows.Count > 0)
        {
            grdApp.Visible = true;
            grdApp.DataSource = dsCheck;
            grdApp.DataBind();
        }
        else
        {
            grdApp.DataSource = dsCheck;
            grdApp.DataBind();
        }
        FillgridColor();

    }

    private void FillgridColor()
    {

        foreach (GridViewRow grid_row in grdApp.Rows)
        {

            Label lblBackColor = (Label)grid_row.FindControl("lblBackColor");
            string bcolor = "#" + lblBackColor.Text;
            grid_row.BackColor = System.Drawing.Color.FromName(bcolor);


        }
    }




  /*  private void FillApp()
    {
       

        string date = datee.ToString("MM-dd-yyyy");

        SalesForce sf = new SalesForce();
        DCR dcc = new DCR();
        DB_EReporting db = new DB_EReporting();
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        con.Open();
        SqlCommand cmd = new SqlCommand("APPSDashboard", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Div_Code", Convert.ToInt32(divcode));
        cmd.Parameters.AddWithValue("@sfCode", sfCode);
        cmd.Parameters.AddWithValue("date", date);
 
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet dsts = new DataSet();
        da.Fill(dsts);
        con.Close();
        dtrowClr = dsts.Tables[0].Copy();
        dsts.Tables[0].Columns.RemoveAt(10);
        dsts.Tables[0].Columns.RemoveAt(9);
        dsts.Tables[0].Columns.RemoveAt(8);
        dsts.Tables[0].Columns.RemoveAt(1);
        Grdprd.DataSource = dsts;
        Grdprd.DataBind();*/

    //}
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

    protected void btnClose_Click(object sender, EventArgs e)
    {

    }

    protected void Grdprd_RowCreated(object sender, GridViewRowEventArgs e)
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


            GridViewRow objgridviewrow2 = new GridViewRow(2, 0, DataControlRowType.Header, DataControlRowState.Insert);
            //Creating a table cell object
            TableCell objtablecell2 = new TableCell();
            #endregion
            //
            #region Merge cells

            //AddMergedCells(objgridviewrow, objtablecell, 3, 0, "S.No", "#0097AC", true);
            //AddMergedCells(objgridviewrow, objtablecell, 3, 0, "State", "#0097AC", true);
            //AddMergedCells(objgridviewrow, objtablecell, 3, 0, "Employee Code", "#0097AC", true);
            //AddMergedCells(objgridviewrow, objtablecell, 3, 0, "FieldForce Name", "#0097AC", true);
            //AddMergedCells(objgridviewrow, objtablecell, 3, 0, "Designation", "#0097AC", true);
            //AddMergedCells(objgridviewrow, objtablecell, 3, 0, "HQ", "#0097AC", true);
            //AddMergedCells(objgridviewrow, objtablecell, 3, 0, "Joining Date", "#0097AC", true);

            //int months = (Convert.ToInt32(Request.QueryString["cyear"].ToString()) - Convert.ToInt32(Request.QueryString["cyear"].ToString())) * 12 + Convert.ToInt32(Request.QueryString["cmon"].ToString()) - Convert.ToInt32(Request.QueryString["cmon"].ToString()); //(Date2.Year - Date1.Year) * 12 + Date2.Month - Date1.Month;
            //int cmonth = Convert.ToInt32(Request.QueryString["cmon"].ToString());
            //int cyear = Convert.ToInt32(Request.QueryString["cyear"].ToString());
            //int months = (Convert.ToInt32(TYear) - Convert.ToInt32(FYear)) * 12 + Convert.ToInt32(TMonth) - Convert.ToInt32(FMonth); //(Date2.Year - Date1.Year) * 12 + Date2.Month - Date1.Month;
            //int cmonth = Convert.ToInt32(FMonth);
            //int cyear = Convert.ToInt32(FYear);

            //  int sMode = Convert.ToInt32(Request.QueryString["cMode"].ToString());

            SalesForce sf = new SalesForce();

            //for (int i = 0; i <= months; i++)
            //{
            //    iLstMonth.Add(cmonth);
            //    iLstYear.Add(cyear);

            //DB_EReporting db_ER = new DB_EReporting();
            //DataSet dsDCR = null;
            //string strQry = string.Empty;

            //strQry = "select WorkType_Code_B,Worktype_Name_B from Mas_WorkType_BaseLevel where division_code='" + divcode + "' and active_flag=0 order by Worktype_Name_B";
            //dsDCR = db_ER.Exec_DataSet(strQry);

            //DataSet dsCateg = null;

            //strQry = "select Doc_Cat_Code,Doc_Cat_SName from Mas_Doctor_Category where division_code='" + divcode + "' and Doc_Cat_Active_Flag=0";
            //dsCateg = db_ER.Exec_DataSet(strQry);

            //string sTxt = "&nbsp;" + sf.getMonthName(FMonth.ToString()) + "-" + cyear;
            //AddMergedCells(objgridviewrow, objtablecell, 0, dsDCR.Tables[0].Rows.Count + 31 + dsCateg.Tables[0].Rows.Count, sTxt, "#0097AC", true);
            //AddMergedCells(objgridviewrow1, objtablecell1, 0, dsDCR.Tables[0].Rows.Count + 9, "Field Activty Report", "#0097AC", true);

            //if (dsDCR.Tables[0].Rows.Count > 0)
            //{
            //    for (int i = 0; i < dsDCR.Tables[0].Rows.Count; i++)
            //    {
            //        AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, dsDCR.Tables[0].Rows[i]["Worktype_Name_B"].ToString(), "#0097AC", true);
            //    }
            //}

            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Doctor Calls", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Chemists Calls", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Stockist Calls", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "DCA", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "CCA", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "SCA", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "POB", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "DR.Conversion", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Remarks", "#0097AC", true);

            //AddMergedCells(objgridviewrow1, objtablecell1, 0, 5, "Reporting Compliance", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Reporting(%)", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Days Ontime", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Days Delayed", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Total Days reported", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Reporting Compliance (%)", "#0097AC", true);


            //AddMergedCells(objgridviewrow1, objtablecell1, 0, 4, "Other Doc. Rcpt. Status", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Doctor List", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Chemist List", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Tour Plan", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Exp Stmt", "#0097AC", true);

            //AddMergedCells(objgridviewrow1, objtablecell1, 0, 4, "Tour Program Compliance", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Days Planned", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Days as per TP", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Days Deviated", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "TP Compliance ( % )", "#0097AC", true);

            //AddMergedCells(objgridviewrow1, objtablecell1, 0, 4, "Market / HQ Coverage", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Mkts Avl", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Mkts Covg", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Mkts Missed", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Mkts Covg (%)", "#0097AC", true);

            //AddMergedCells(objgridviewrow1, objtablecell1, 0, dsCateg.Tables[0].Rows.Count + 1, "Doctor Coverage Details (%)", "#0097AC", true);
            ////AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Core Dr Cov (%)", "#0097AC", true);
            //if (dsCateg.Tables[0].Rows.Count > 0)
            //{
            //    for (int i = 0; i < dsCateg.Tables[0].Rows.Count; i++)
            //    {
            //        AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, dsCateg.Tables[0].Rows[i]["Doc_Cat_SName"].ToString() + " Dr.Covg ( % )", "#0097AC", true);
            //    }
            //}

            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Total Dr.Covg (%)", "#0097AC", true);

            //AddMergedCells(objgridviewrow1, objtablecell1, 0, 4, "Visit Frequency", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Once", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Twice", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Thrice & Above", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 0, 0, "Missed", "#0097AC", true);





            //cmonth = cmonth + 1;

            //    if (cmonth == 13)
            //    {
            //        cmonth = 1;
            //        cyear = cyear + 1;
            //    }
            //}
            //
            objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);
            objGridView.Controls[0].Controls.AddAt(1, objgridviewrow1);
            objGridView.Controls[0].Controls.AddAt(2, objgridviewrow2);
            //
            #endregion
            //
        }
    }

 

    protected void Grdprd_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            int iInx = e.Row.RowIndex;
            for (int i = 7, j = 0; i < e.Row.Cells.Count; i++)
            {
                //if (e.Row.Cells[i].Text != "0")
                //{
                HyperLink hLink = new HyperLink();
                hLink.Text = e.Row.Cells[i].Text;
                string sSf_code = dtrowClr.Rows[iInx][1].ToString();
                string sSf_name = dtrowClr.Rows[iInx][2].ToString();
                //int cMnth = iLstMonth[j];
                //int cYr = iLstYear[j];



                e.Row.Cells[i].Controls.Add(hLink);
                int k = Convert.ToInt32(e.Row.Cells[0].Text) - 1;
                e.Row.Attributes.Add("style", "background-color:" + "#" + Convert.ToString(dtrowClr.Rows[k][5].ToString()));
                j++;
                //}

                if (e.Row.Cells[i].Text == "&nbsp;" || e.Row.Cells[i].Text == "-")
                {
                    e.Row.Cells[i].Text = "";
                }
                e.Row.Cells[i].Attributes.Add("align", "center");
                e.Row.Cells[i].Wrap = false;

            }


            e.Row.Cells[0].Wrap = false;
            e.Row.Cells[1].Wrap = false;
            e.Row.Cells[2].Wrap = false;
            e.Row.Cells[3].Wrap = false;
            //e.Row.Cells[4].Wrap = false;
            //e.Row.Cells[5].Wrap = false;
            //e.Row.Cells[6].Wrap = false;
            //e.Row.Cells[7].Wrap = false;
            //e.Row.Cells[8].Wrap = false;
        }
    }

protected void GrdApp_RowDataBound(object sender, GridViewRowEventArgs e)
    {

        if (fieldforcewise == "0")
        {

            if (e.Row.RowType == DataControlRowType.DataRow)
            {

                int iInx = e.Row.RowIndex;
                string sSf_code = dtrowClr.Rows[iInx]["SF_Code"].ToString();
                DataSet dsLocs = null;
                string date = datee.ToString("yyyy-MM-dd 00:00:00.000");
                strQry = "EXEC GetGEORouteDets '" + sSf_code + "','" + date + "'";
                dsLocs = db_ER.Exec_DataSet(strQry);
                JsonStr = "[";
                int iflag = 0;
                foreach (DataRow dr in dsLocs.Tables[0].Rows)
                {
                    if (iflag != 0) JsonStr += ",";
                    iflag = 1;
                    JsonStr += "{\"lat\":\"" + dr["lati"].ToString() + "\",\"lng\":\"" + dr["long"].ToString() + "\",\"tm\":\"" + dr["time"].ToString() + "\"}";
                }

                JsonStr += "]";//EXEC GetGEORouteDets '" + sSf_code + "','" + date + "'\"";//console.log(\"EXEC GetGEORouteDets '" + sSf_code + "','" + date + "'\")";
                e.Row.Attributes.Add("data-locs", JsonStr);
                e.Row.Attributes.Add("data-qs", strQry);



            }
        }

        if (fieldforcewise == "1")
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {

                //DateTime txtEffFrom2 = Convert.ToDateTime(txtEffFrom);
                //DateTime txtEffTo2 = Convert.ToDateTime(txtEffTo);

                //for (DateTime date2 = txtEffFrom2.Date; date2.Date <= txtEffTo2.Date; date2 = date2.AddDays(1))
                //{

                    //count += 1;

                Label lblsf_code = (Label)e.Row.FindControl("lblsf_code");

                Label lbldcr_date = (Label)e.Row.FindControl("lbldcr_date");

                DateTime date2 =Convert.ToDateTime(lbldcr_date.Text);
                


                    int iInx = e.Row.RowIndex;
                    //string sSf_code = dtrowClr.Rows[iInx]["SF_Code"].ToString();
                    DataSet dsLocs = null;
                    string date = date2.ToString("yyyy-MM-dd 00:00:00.000");
                    strQry = "EXEC GetGEORouteDets '" + lblsf_code.Text + "','" + date + "'";
                    dsLocs = db_ER.Exec_DataSet(strQry);
                    JsonStr = "[";
                    int iflag = 0;
                    foreach (DataRow dr in dsLocs.Tables[0].Rows)
                    {
                        if (iflag != 0) JsonStr += ",";
                        iflag = 1;
                        JsonStr += "{\"lat\":\"" + dr["lati"].ToString() + "\",\"lng\":\"" + dr["long"].ToString() + "\",\"tm\":\"" + dr["time"].ToString() + "\"}";
                    }

                    JsonStr += "]";//EXEC GetGEORouteDets '" + sSf_code + "','" + date + "'\"";//console.log(\"EXEC GetGEORouteDets '" + sSf_code + "','" + date + "'\")";
                    e.Row.Attributes.Add("data-locs", JsonStr);
                    e.Row.Attributes.Add("data-qs", strQry);
              //  }


                Label lblsf_name = (Label)e.Row.FindControl("lblforce");
                Label lblemp_id = (Label)e.Row.FindControl("lblemp_id");
                Label lbldesig = (Label)e.Row.FindControl("lbldesig");
                Label lblhq = (Label)e.Row.FindControl("lblhq");
                Label lblsubdiv = (Label)e.Row.FindControl("lblsubdiv");
                Label lbldatejoin = (Label)e.Row.FindControl("lbldatejoin");




                if (Rowname == lblsf_name.Text)
                {
                    lblsf_name.Text = "";
                    lblemp_id.Text = "";
                    lbldesig.Text = "";
                    lblhq.Text = "";
                    lblsubdiv.Text = "";
                    lbldatejoin.Text = "";

                }
                else
                {

                    Rowname = lblsf_name.Text;

                }
            }
        }
    }
    protected void grdApp_Rowcreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.Header)
        {

            //GridViewRow headerRow1 = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Insert);
            //GridViewRow headerRow2 = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Insert);

            //e.Row.Cells[27].Attributes.Add("colspan", "3");
            //e.Row.Attributes.Add("rowspan", "2");
            //e.Row.Cells[27].Text = "Actual Working Data";

            //TableHeaderCell No_Drs = new TableHeaderCell();
            //No_Drs.Text = "No.Dr Calls";

            //headerRow2.Controls.Add(No_Drs);

            ////e.Row.Cells[27].Controls.Add(No_Drs);
            //grdApp.Controls[27].Controls.AddAt(0, headerRow2);


            //Creating a gridview row object
            GridView objGridView = (GridView)sender;
            GridViewRow objgridviewrow = new GridViewRow(1, 0, DataControlRowType.Header, DataControlRowState.Insert);
            //Creating a table cell object
            TableCell objtablecell = new TableCell();

            GridViewRow objgridviewrow1 = new GridViewRow(2, 0, DataControlRowType.Header, DataControlRowState.Insert);
            //Creating a table cell object
            TableCell objtablecell1 = new TableCell();

            AddMergedCells(objgridviewrow, objtablecell, 0, "S.No", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "DCR Date", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Fieldforce Name", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Emp Code", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Designation", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "HQ", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Division", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Date of Joining", "#0097AC", true);

            AddMergedCells(objgridviewrow, objtablecell, 0, "Day Plan time", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "TP Area", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Joining Area -Mobile<br> (Day Plan Location)", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Lat Long", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Working Type", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Work With", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Working Clusters -Actual", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "DA Type", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "First Call", "#0097AC", true);



            AddMergedCells(objgridviewrow, objtablecell, 0, "First Call Lat-long", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "First Call Location", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Last Call", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Last Call Lat-long", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Last Call Location", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "POB", "#0097AC", true);



            AddMergedCells(objgridviewrow, objtablecell, 0, "Start Time", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Start Area-Location", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Start Area-Lat-Long", "#0097AC", true);

            AddMergedCells(objgridviewrow, objtablecell, 0, "Stop Time", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Stop Area-Location", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Stop Lat-Long", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Submited Date", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Manual KM", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Manual DA", "#0097AC", true);

            AddMergedCells(objgridviewrow, objtablecell, 3, "Master Data", "#0097AC", true);

            AddMergedCells(objgridviewrow1, objtablecell1, 0, "No.Dr Calls", "#0097AC", false);
            //AddMergedCells(objgridviewrow1, objtablecell1, 0, "No.Stockist Calls", "#0097AC", false);
            AddMergedCells(objgridviewrow1, objtablecell1, 0, "No.Chemist Calls", "#0097AC", false);        
            AddMergedCells(objgridviewrow1, objtablecell1, 0, "STP-KM", "#0097AC", false);

            AddMergedCells(objgridviewrow, objtablecell, 4, "Actual working Data", "#0097AC", true);

            AddMergedCells(objgridviewrow1, objtablecell1, 0, "No.Dr Calls", "#0097AC", false);
            // AddMergedCells(objgridviewrow1, objtablecell1, 0, "No.Stockist Calls", "#0097AC", false);
            AddMergedCells(objgridviewrow1, objtablecell1, 0, "No.Chemist Calls", "#0097AC", false);
            AddMergedCells(objgridviewrow1, objtablecell1, 0, "No.Stockist Calls", "#0097AC", false);
            AddMergedCells(objgridviewrow1, objtablecell1, 0, "GPS KM", "#0097AC", false);

            AddMergedCells(objgridviewrow, objtablecell, 3, "Summary of DCR", "#0097AC", true);
            AddMergedCells(objgridviewrow1, objtablecell1, 0, "Detail", "#0097AC", false);
            AddMergedCells(objgridviewrow1, objtablecell1, 0, "Map", "#0097AC", false);
            AddMergedCells(objgridviewrow1, objtablecell1, 0, "Photo", "#0097AC", false);

            objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);
            objGridView.Controls[0].Controls.AddAt(1, objgridviewrow1);
        }
    }

    protected void AddMergedCells(GridViewRow objgridviewrow, TableCell objtablecell, int colspan, string celltext, string backcolor, bool bRowspan)
    {
        objtablecell = new TableCell();
        objtablecell.Text = celltext;
        objtablecell.ColumnSpan = colspan;
        if ((colspan == 0) && bRowspan)
        {
            objtablecell.RowSpan = 2;
        }
        objtablecell.Style.Add("background-color", backcolor);
        objtablecell.Style.Add("color", "White");
        objtablecell.HorizontalAlign = HorizontalAlign.Center;
        objtablecell.Wrap = false;
        objgridviewrow.Cells.Add(objtablecell);
    }

    private void FillSF_Alpha()
    {
        //SalesForce sf = new SalesForce();
        //dsSalesForce = sf.getSalesForcelist_Alphabet_List_new(div_code);
        //if (dsSalesForce.Tables[0].Rows.Count > 0)
        //{
        //    dlAlpha.DataSource = dsSalesForce;
        //    dlAlpha.DataBind();
        //}

        DateTime txtEffFrom2 = Convert.ToDateTime(txtEffFrom);
        DateTime txtEffTo2 = Convert.ToDateTime(txtEffTo);

        int tot_days = Convert.ToInt16((txtEffTo2 - txtEffFrom2).TotalDays);

        DataTable dt = new DataTable();

        string[] letters = { "All", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K",
                     "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V",
                     "W", "X", "Y", "Z"};
        dt.Columns.Add(new DataColumn("Letter",
       typeof(string)));

        //for (int i = 1; i <= tot_days+1; i++)
        //{
        //    DataRow dr = dt.NewRow();
        //    //dr[0] = letters[i];

        //    dt.Rows.Add(i);
        //}


        int count = 0;

        for (DateTime date = txtEffFrom2.Date; date.Date <= txtEffTo2.Date; date = date.AddDays(1))
        {

            count += 1;

            DataRow dr = dt.NewRow();
            //dr[0] = letters[i];

            dt.Rows.Add(date.Day);
        }

        //  dlAlpha.Width = tot_days ;
        dlAlpha.DataSource = dt.DefaultView;
        dlAlpha.DataBind();

    }

    protected void dlAlpha_ItemCommand(object source, DataListCommandEventArgs e)
    {
        LinkButton lnk = (LinkButton)e.CommandSource;
        string sCmd = e.CommandArgument.ToString();
        Session["GetCmdArgChar"] = sCmd;

        DateTime txtEffFrom2 = Convert.ToDateTime(txtEffFrom);
        DateTime txtEffTo2 = Convert.ToDateTime(txtEffTo);



        // int count = 0;

        for (DateTime date = txtEffFrom2.Date; date.Date <= txtEffTo2.Date; date = date.AddDays(1))
        {

            //count += 1;

            if (Convert.ToInt16(sCmd) == date.Day)
            {
                ddate = date;
            }
        }



        FillApp_date(ddate);

    }

    private void FillApp_date(DateTime date_no)
    {
        // string date = datee.ToString("MM-dd-yyyy");
        strQry = "EXEC APPSDashboard_new '" + divcode + "','" + sfCode + "','" + date_no.ToString("MM-dd-yyyy") + "'";
        dsCheck = db_ER.Exec_DataSet(strQry);

        //  lblHead.Text = "APP - Dashboard of " + date_no.ToString("dd-MM-yyyy");

        dtrowClr = dsCheck.Tables[0].Copy();
        if (dsCheck.Tables[0].Rows.Count > 0)
        {
            grdApp.Visible = true;
            grdApp.DataSource = dsCheck;
            grdApp.DataBind();
        }
        else
        {
            grdApp.DataSource = dsCheck;
            grdApp.DataBind();
        }
        FillgridColor();

    }

    private void FillMRfor_mr()
    {
        SalesForce sf = new SalesForce();
        dsSalesforce = sf.SalesForceListMgrGet(divcode, "admin");
        if (dsSalesforce.Tables[0].Rows.Count > 0)
        {
            dsSalesforce.Tables[0].Rows[0].Delete();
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





    protected void ddlFieldForce_SelectedIndexChanged(object sender, EventArgs e)
    {
        btnnext.Visible = true;
        btnprev.Visible = true;
        dlAlpha.Visible = false;
        strQry = "EXEC APPSDashboard_Fieldforce '" + divcode + "','" + ddlFieldForce.SelectedValue + "','" + fromdatestring + "','" + todatestring + "'";


        dsCheck = db_ER.Exec_DataSet(strQry);

        if (dsCheck.Tables[0].Rows.Count > 0)
        {
            grdApp.Visible = true;
            grdApp.DataSource = dsCheck;
            grdApp.DataBind();
        }
        else
        {
            grdApp.DataSource = dsCheck;
            grdApp.DataBind();
        }
    }

    //protected void grdApp_Rowdatabound(object sender, GridViewRowEventArgs e)
    //{
    //    if (fieldforcewise == "1")
    //    {
    //        if (e.Row.RowType == DataControlRowType.DataRow)
    //        {
    //            Label lblsf_name = (Label)e.Row.FindControl("lblforce");
    //            Label lblemp_id = (Label)e.Row.FindControl("lblemp_id");
    //            Label lbldesig = (Label)e.Row.FindControl("lbldesig");
    //            Label lblhq = (Label)e.Row.FindControl("lblhq");
    //            Label lblsubdiv = (Label)e.Row.FindControl("lblsubdiv");
    //            Label lbldatejoin = (Label)e.Row.FindControl("lbldatejoin");




    //            if (Rowname == lblsf_name.Text)
    //            {
    //                lblsf_name.Text = "";
    //                lblemp_id.Text = "";
    //                lbldesig.Text = "";
    //                lblhq.Text = "";
    //                lblsubdiv.Text = "";
    //                lbldatejoin.Text = "";

    //            }
    //            else
    //            {

    //                Rowname = lblsf_name.Text;

    //            }
    //        }
    //    }
    //}
    protected void btnnext_Click(object sender, EventArgs e)
    {
        SalesForce sf = new SalesForce();
        dsSalesforce = sf.SalesForceListMgrGet(divcode, "admin");

        btnprev.Enabled = true;


        //  string sf_nn = dsSalesforce.Tables[0].Rows[5]["sf_code"].ToString();

        int test3 = Convert.ToInt16(ViewState["next"]);

        dlAlpha.Visible = false;
        strQry = "EXEC APPSDashboard_Fieldforce '" + divcode + "','" + dsSalesforce.Tables[0].Rows[Convert.ToInt16(ViewState["next"])]["sf_code"].ToString() + "','" + fromdatestring + "','" + todatestring + "'";


        dsCheck = db_ER.Exec_DataSet(strQry);

        if (dsCheck.Tables[0].Rows.Count > 0)
        {
            grdApp.Visible = true;
            grdApp.DataSource = dsCheck;
            grdApp.DataBind();
        }
        else
        {
            grdApp.DataSource = dsCheck;
            grdApp.DataBind();
        }

        int test = Convert.ToInt16(ViewState["next"]) + 1;

        ViewState["prev"] = Convert.ToInt16(ViewState["next"]) - 1;

        ViewState["next"] = Convert.ToInt16(ViewState["next"]) + 1;




    }
    protected void btnprev_Click(object sender, EventArgs e)
    {
        SalesForce sf = new SalesForce();
        dsSalesforce = sf.SalesForceListMgrGet(divcode, "admin");


        //  string sf_nn = dsSalesforce.Tables[0].Rows[5]["sf_code"].ToString();

        //if (ViewState["next"] == "-1")
        //{

        //}

        int test2 = Convert.ToInt16(ViewState["prev"]);

        if (test2 == -1)
        {
            ViewState["prev"] = 1;
        }


        dlAlpha.Visible = false;
        strQry = "EXEC APPSDashboard_Fieldforce '" + divcode + "','" + dsSalesforce.Tables[0].Rows[Convert.ToInt16(ViewState["prev"])]["sf_code"].ToString() + "','" + fromdatestring + "','" + todatestring + "'";


        dsCheck = db_ER.Exec_DataSet(strQry);

        if (dsCheck.Tables[0].Rows.Count > 0)
        {
            grdApp.Visible = true;
            grdApp.DataSource = dsCheck;
            grdApp.DataBind();
        }
        else
        {
            grdApp.DataSource = dsCheck;
            grdApp.DataBind();
        }

        //  int test = Convert.ToInt16(ViewState["prev"]) - 1;
        ViewState["prev"] = Convert.ToInt16(ViewState["prev"]) - 1;
    }


}