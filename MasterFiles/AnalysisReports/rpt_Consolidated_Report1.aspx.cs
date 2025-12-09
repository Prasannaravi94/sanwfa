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
using System.Drawing;
using DBase_EReport;
using System.Data;
using System.Data.SqlClient;

public partial class MasterFiles_AnalysisReports_rpt_Consolidated_Report1 : System.Web.UI.Page
{
    DataSet dsDoctor = null;
    string sMode = string.Empty;
    string sf_code = string.Empty;
    string FMonth = string.Empty;
    string FYear = string.Empty;
    string TMonth = string.Empty;
    string TYear = string.Empty;
    string div_code = string.Empty;
    string sReturn = string.Empty;
    string sDay = string.Empty;
    string sCnt = string.Empty;
    string vMode = string.Empty;
    DataSet dsSalesForce = null;
    DataSet dsDocMet = null;
    DataSet dsCov = null;
    string strmode = string.Empty;
    string strFieledForceName = string.Empty;
    string sCurrentDate = string.Empty;
    DataSet dsFF = new DataSet();
    DataSet dsdoc = new DataSet();
    DataSet dsUndoc = new DataSet();
    DataSet dsFw = new DataSet();
    DataSet dsField = new DataSet();
    DataSet dsNoFW = new DataSet();
    DataSet dsleave = new DataSet();
    DataSet dsCall = new DataSet();
    DataSet dsworkday = new DataSet();
    DataSet dsJwMet = new DataSet();
    DataSet dsJwSeen = new DataSet();
    DataSet dsdocseen = new DataSet();
    SalesForce dcrdoc = new SalesForce();
    List<int> iLstVstCnt = new List<int>();
    DataSet dschem = new DataSet();
    DataTable dtrowClr = new System.Data.DataTable();
    int imissed_dr = 0;
    protected void Page_Load(object sender, EventArgs e)
    {

        if (!Page.IsPostBack)
        {

            div_code = Session["div_code"].ToString();
            //sMode = Request.QueryString["cMode"].ToString();
            sf_code = Request.QueryString["sf_code"].ToString();
            FMonth = Request.QueryString["FMonth"].ToString();
            FYear = Request.QueryString["Fyear"].ToString();

            strFieledForceName = Request.QueryString["sf_name"].ToString();
            SalesForce sf = new SalesForce();
            string strFrmMonth = sf.getMonthName(FMonth);
            //string strToMonth = sf.getMonthName(TMonth);
            lblHead.Text = "Work Hygeine Report - " + strFrmMonth + " " + FYear;
            LblForceName.Text = "Field Force Name : " + strFieledForceName;
            FillReport();
        }
    }
    private void FillReport()
    {
        // int months = (Convert.ToInt32(TYear) - Convert.ToInt32(FYear)) * 12 + Convert.ToInt32(TMonth) - Convert.ToInt32(FMonth); //(Date2.Year - Date1.Year) * 12 + Date2.Month - Date1.Month;
        int cmonth = Convert.ToInt32(FMonth);
        int cyear = Convert.ToInt32(FYear);

        //int iMn = 0, iYr = 0;
        //DataTable dtMnYr = new DataTable();
        //dtMnYr.Columns.Add("INX", typeof(int)).AutoIncrement = true;
        //dtMnYr.Columns.Add("MNTH", typeof(int));
        //dtMnYr.Columns.Add("YR", typeof(int));
        ////
        //while (months >= 0)
        //{
        //    if (cmonth == 13)
        //    {
        //        cmonth = 01; iMn = cmonth; cyear = cyear + 1; iYr = cyear;
        //    }
        //    else
        //    {
        //        iMn = cmonth; iYr = cyear;
        //    }
        //    dtMnYr.Rows.Add(null, iMn, iYr);
        //    months--; cmonth++;
        //}
        //
        SalesForce sf = new SalesForce();
        DCR dcc = new DCR();
        DB_EReporting db = new DB_EReporting();
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        con.Open();
        string sProc_Name = "";

        // sProc_Name = "Consolidated_Report";
        sProc_Name = "Consolidated_Report_new_demo1";
        //string sqry = "EXEC visit_fixation_Cat " + Convert.ToInt32(div_code) + ",'" + ddlFieldForce.SelectedValue.ToString() + "',"+dtMnYr+"";
        SqlCommand cmd = new SqlCommand(sProc_Name, con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Div_Code", Convert.ToInt32(div_code));
        cmd.Parameters.AddWithValue("@Msf_code", sf_code);
        cmd.Parameters.AddWithValue("@cMnth", cmonth);
        cmd.Parameters.AddWithValue("@cYrs", cyear);
        cmd.CommandTimeout = 600;
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet dsts = new DataSet();
        da.Fill(dsts);
        con.Close();
        dtrowClr = dsts.Tables[0].Copy();

        dsts.Tables[0].Columns.RemoveAt(1);
        dsts.Tables[0].Columns.RemoveAt(6);
        dsts.Tables[0].Columns.RemoveAt(9);
        dsts.Tables[0].Columns.RemoveAt(28);
        dsts.Tables[0].Columns.RemoveAt(29);
        // dsts.Tables[0].Columns.RemoveAt(1);
        // dsts.Tables[0].Columns.RemoveAt(6);
        // dsts.Tables[0].Columns.RemoveAt(9);
        //dsts.Tables[0].Columns.RemoveAt(17);
        // dsts.Tables[0].Columns.RemoveAt(18);
        //dsts.Tables[0].Columns.RemoveAt(19);
        // dsts.Tables[0].Columns.RemoveAt(20);

        GrdFixation.DataSource = dsts;
        GrdFixation.DataBind();
    }
    protected void GrdFixation_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.Header)
        {
            //Creating a gridview object            
            GridView objGridView = (GridView)sender;

            //Creating a gridview row object
            GridViewRow objgridviewrow = new GridViewRow(1, 0, DataControlRowType.Header, DataControlRowState.Insert);

            //Creating a table cell object
            TableCell objtablecell = new TableCell();

            #region Merge cells

            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "S.No", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Emp.Code", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "DOJ", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "FieldForce Name", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Designation Name", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "HQ", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "First Level Manager", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Second Level Manager", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Last DCR Date", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "No of FWD", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Leave", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "No Listed Dr", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "No Listed Dr Met", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Customer Coverage (%)", "#0097AC", true);


            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Listed Dr. Visits", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Lst. Call Avg", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Unlisted Dr.Visits", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Unlst. Call Avg", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Cumulative Call Avg", "#0097AC", true);

            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Chemist Call", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Chemist Call Average", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Core Dr", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Non Core Dr", "#0097AC", true);
            ////new

            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "DCR Submitted days", "#0097AC", true);

            //AddMergedCells(objgridviewrow, objtablecell, 0, 0, "App. Pending Dates", "#0097AC", true);
            //AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Delay Reporting Dates", "#0097AC", true);
            //AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Total Delay Reporting", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "No Of joint field working Days", "#0097AC", true);
           
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Holidays", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Week off", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "NFW", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Missing Date", "#0097AC", true);
            string strQry = "";
            strQry = " select Designation_Code,Designation_Short_Name,Designation_Name,type,Report_Level  from Mas_SF_Designation " +
                    " where Division_Code= '" + div_code + "' and type='2' order by Designation_Short_Name    ";

            DB_EReporting db = new DB_EReporting();
            dsDoctor = db.Exec_DataSet(strQry);
            SalesForce sf = new SalesForce();

            //    GridViewRow objgridviewrow2 = new GridViewRow(2, 0, DataControlRowType.Header, DataControlRowState.Insert);

            int iColSpan = 0;
            //  AddMergedCells(objgridviewrow, objtablecell, 2, sf.getMonthName(cmonth1.ToString()).Substring(0, 3) + " - " + cyear1, "#0097AC", true);

            TableCell objtablecell2 = new TableCell();
            if (dsDoctor.Tables[0].Rows.Count > 0)
            {
                foreach (DataRow dtRow in dsDoctor.Tables[0].Rows)
                {
                    AddMergedCells(objgridviewrow, objtablecell, 0, 0, dtRow["Designation_Short_Name"].ToString(), "#0097AC", true);
                    // AddMergedCells(objgridviewrow2, objtablecell2, iCnt, dtRow["Designation_Short_Name"].ToString(), "#0097AC", false);
                }

                //AddMergedCells(objgridviewrow, objtablecell, 2, "Repeated Calls", "#0097AC", true);
                //Lastly add the gridrow object to the gridview object at the 0th position
                //Because, the header row position is 0.
                objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);
            }

            #endregion
        }
    }
    protected void GrdFixation_RowDataBound(object sender, GridViewRowEventArgs e)
    {

        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            int indx = e.Row.RowIndex;
            int k = e.Row.Cells.Count - 5;
            for (int l = 8; l < e.Row.Cells.Count; l++)
            {
                e.Row.Cells[l].Attributes.Add("align", "center");
                if (l == 9)
                {
                    if (dtrowClr.Rows[indx][1].ToString().Contains("MR"))
                    {
                        HyperLink hLink = new HyperLink();
                        hLink.Text = e.Row.Cells[l].Text;
                        hLink.Attributes.Add("class", "btnDrSn");
                        hLink.Attributes.Add("onclick", "javascript:showModalPopUp('" + dtrowClr.Rows[indx][1].ToString() + "',  '" + FMonth + "', '" + FYear + "', '" + dtrowClr.Rows[indx][4].ToString() + "',1,'" + "')");     //Convert.ToString(dtrowClr.Rows[indx][1].ToString())
                        hLink.ToolTip = "Click here";
                        hLink.Font.Underline = true;
                        hLink.Attributes.Add("style", "cursor:pointer");
                        hLink.ForeColor = System.Drawing.Color.Blue;
                        e.Row.Cells[l].Controls.Add(hLink);
                    }
                    else if (dtrowClr.Rows[indx][1].ToString().Contains("MGR"))
                    {
                        HyperLink hLink = new HyperLink();
                        hLink.Text = e.Row.Cells[l].Text;
                        hLink.Attributes.Add("class", "btnDrSn");
                        hLink.Attributes.Add("onclick", "javascript:showModalPopUp('" + dtrowClr.Rows[indx][1].ToString() + "',  '" + FMonth + "', '" + FYear + "', '" + dtrowClr.Rows[indx][4].ToString() + "',0,'" + "')");     //Convert.ToString(dtrowClr.Rows[indx][1].ToString())
                        hLink.ToolTip = "Click here";
                        hLink.Font.Underline = true;
                        hLink.Attributes.Add("style", "cursor:pointer");
                        hLink.ForeColor = System.Drawing.Color.Blue;
                        e.Row.Cells[l].Controls.Add(hLink);
                    }
                }
                if(l==12)
                {
                    HyperLink hLink = new HyperLink();
                    hLink.Text = e.Row.Cells[12].Text;
                    hLink.Attributes.Add("class", "btnmet");
                    hLink.Attributes.Add("onclick", "javascript:showModalPopUp_Met('" + sf_code + "',  '" + FMonth + "', '" + FYear + "', '" + FMonth + "', '" + FYear + "','" + "5" + "','" + Request.QueryString["sf_name"].ToString() + "','" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "')");
                    hLink.ToolTip = "Click here";
                    hLink.Font.Underline = true;
                    hLink.Attributes.Add("style", "cursor:pointer");
                    hLink.ForeColor = System.Drawing.Color.Blue;
                    e.Row.Cells[12].Controls.Add(hLink);

                }

                if (l == 13)
                {
                   
                    int iDys = (e.Row.Cells[l - 1].Text == "-" || e.Row.Cells[l - 1].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 1].Text);
                    int iDrs_Mt = (e.Row.Cells[l - 2].Text == "-" || e.Row.Cells[l - 2].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 2].Text);

                    if (iDrs_Mt != 0)

                        e.Row.Cells[l].Text = (Decimal.Divide(iDys, iDrs_Mt) * 100).ToString("#");
                }
                if (l == 15)
                {
                    int iDys = (e.Row.Cells[l - 6].Text == "-" || e.Row.Cells[l - 6].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 6].Text);
                    int iDrs_Mt = (e.Row.Cells[l - 1].Text == "-" || e.Row.Cells[l - 1].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 1].Text);

                    if (iDys != 0)
                        e.Row.Cells[l].Text = (Decimal.Divide(iDrs_Mt, iDys)).ToString("#.##");
                }
                if (l == 17)
                {
                    int iDys = (e.Row.Cells[l - 8].Text == "-" || e.Row.Cells[l - 8].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 8].Text);
                    int iDrs_Mt = (e.Row.Cells[l - 1].Text == "-" || e.Row.Cells[l - 1].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 1].Text);

                    if (iDys != 0)
                        e.Row.Cells[l].Text = (Decimal.Divide(iDrs_Mt, iDys)).ToString("#.##");
                }
                if (l == 18)
                {
                    int iDystot = (e.Row.Cells[l - 9].Text == "-" || e.Row.Cells[l - 9].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 9].Text);
                    int iDrs_Cnt = (e.Row.Cells[l - 4].Text == "-" || e.Row.Cells[l - 4].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 4].Text);
                    int iUnDrs_Cnt = (e.Row.Cells[l - 2].Text == "-" || e.Row.Cells[l - 2].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 2].Text);
                    int itot = iDrs_Cnt + iUnDrs_Cnt;
                    if (iDystot != 0)
                        e.Row.Cells[l].Text = (Decimal.Divide(itot, iDystot)).ToString("#.##");
                }
                if (l == 20)
                {
                    int iDys = (e.Row.Cells[l - 11].Text == "-" || e.Row.Cells[l - 11].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 11].Text);
                    int iDrs_Mt = (e.Row.Cells[l - 1].Text == "-" || e.Row.Cells[l - 1].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 1].Text);

                    if (iDys != 0)
                        e.Row.Cells[l].Text = (Decimal.Divide(iDrs_Mt, iDys)).ToString("#.##");
                }
                //if (l == 12)
                //{
                //    int iDys = (e.Row.Cells[l - 3].Text == "-" || e.Row.Cells[l - 3].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 3].Text);
                //    int iDrs_Mt = (e.Row.Cells[l - 1].Text == "-" || e.Row.Cells[l - 1].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 1].Text);

                //    if (iDys != 0)
                //        e.Row.Cells[l].Text = (Decimal.Divide(iDrs_Mt, iDys)).ToString("#.##");
                //}
                //if (l == 14)
                //{
                //    int iDys = (e.Row.Cells[l - 5].Text == "-" || e.Row.Cells[l - 5].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 5].Text);
                //    int iDrs_Mt = (e.Row.Cells[l - 1].Text == "-" || e.Row.Cells[l - 1].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 1].Text);

                //    if (iDys != 0)
                //        e.Row.Cells[l].Text = (Decimal.Divide(iDrs_Mt, iDys)).ToString("#.##");
                //}
                //if (l == 15)
                //{
                //    int iDystot = (e.Row.Cells[l - 6].Text == "-" || e.Row.Cells[l - 6].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 6].Text);
                //    int iDrs_Cnt = (e.Row.Cells[l - 4].Text == "-" || e.Row.Cells[l - 4].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 4].Text);
                //    int iUnDrs_Cnt = (e.Row.Cells[l - 2].Text == "-" || e.Row.Cells[l - 2].Text == "&nbsp;") ? 0 : Convert.ToInt32(e.Row.Cells[l - 2].Text);
                //    int itot = iDrs_Cnt + iUnDrs_Cnt;
                //    if (iDystot != 0)
                //        e.Row.Cells[l].Text = (Decimal.Divide(itot, iDystot)).ToString("#.##");
                //}
            }
        }
        try
        {
            int j = Convert.ToInt32(e.Row.Cells[0].Text) - 1;
            e.Row.Attributes.Add("style", "background-color:" + "#" + Convert.ToString(dtrowClr.Rows[j][7].ToString()));
        }
        catch
        {
            e.Row.Attributes.Add("style", "background-color:" + "#FFFFFF");
        }


        //
        e.Row.Cells[1].Wrap = false;
        e.Row.Cells[2].Wrap = false;
        e.Row.Cells[3].Wrap = false;
        e.Row.Cells[4].Wrap = false;
        e.Row.Cells[5].Wrap = false;
        e.Row.Cells[6].Wrap = false;
        e.Row.Cells[7].Wrap = false;
        e.Row.Cells[8].Wrap = false;
        e.Row.Cells[9].Wrap = false;
        e.Row.Cells[10].Wrap = false;
        e.Row.Cells[11].Wrap = false;
        e.Row.Cells[12].Wrap = false;
        e.Row.Cells[13].Wrap = false;
        e.Row.Cells[14].Wrap = false;
        e.Row.Cells[15].Wrap = false;
        e.Row.Cells[16].Wrap = false;
        e.Row.Cells[17].Wrap = false;
        e.Row.Cells[18].Wrap = false;
        e.Row.Cells[19].Wrap = false;
        e.Row.Cells[20].Wrap = false;
        e.Row.Cells[21].Wrap = false;
        e.Row.Cells[22].Wrap = false;
        e.Row.Cells[23].Wrap = false;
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
        objtablecell.Wrap = true;
        objgridviewrow.Cells.Add(objtablecell);
    }
}