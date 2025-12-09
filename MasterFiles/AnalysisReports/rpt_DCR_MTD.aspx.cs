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
public partial class MasterFiles_AnalysisReports_rpt_Coverage_2_Pivot : System.Web.UI.Page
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
    string chkvacant = string.Empty;
    string exc_specval = string.Empty;
    string exc_specname = string.Empty;
    string inc_specval = string.Empty;
    string inc_specname = string.Empty;
    string drcnt = string.Empty;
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
            chkvacant = Request.QueryString["vacant"].ToString();
            strFieledForceName = Request.QueryString["sf_name"].ToString();
            exc_specval = Request.QueryString["specvalue"].ToString();
            exc_specname = Request.QueryString["specname"].ToString();
            inc_specval = Request.QueryString["specincvalue"].ToString();
            inc_specname = Request.QueryString["specincname"].ToString();
            drcnt = Request.QueryString["drcnt"].ToString();
            exc_specval = exc_specval.TrimEnd(',');
            exc_specname = exc_specname.TrimEnd(',');
            inc_specval = inc_specval.TrimEnd(',');
            inc_specname = inc_specname.TrimEnd(',');
            SalesForce sf = new SalesForce();
            string strFrmMonth = sf.getMonthName(FMonth);
            //string strToMonth = sf.getMonthName(TMonth);
            lblHead.Text = "Referrals - " + strFrmMonth + " " + FYear;
            LblForceName.Text = "Field Force Name : " + strFieledForceName;
            FillReport();
        }
    }

    private void FillReport()
    {
        // int months = (Convert.ToInt32(TYear) - Convert.ToInt32(FYear)) * 12 + Convert.ToInt32(TMonth) - Convert.ToInt32(FMonth); //(Date2.Year - Date1.Year) * 12 + Date2.Month - Date1.Month;
        int cmonth = Convert.ToInt32(FMonth);
        int cyear = Convert.ToInt32(FYear);

        SalesForce sf = new SalesForce();
        DCR dcc = new DCR();
        DB_EReporting db = new DB_EReporting();
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        con.Open();
        string sProc_Name = "";

        //sProc_Name = "sp_MTD_Referral";
        sProc_Name = "sp_MTD_Referral_test";


        //string sqry = "EXEC visit_fixation_Cat " + Convert.ToInt32(div_code) + ",'" + ddlFieldForce.SelectedValue.ToString() + "',"+dtMnYr+"";
        SqlCommand cmd = new SqlCommand(sProc_Name, con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Div_Code", Convert.ToInt32(div_code));
        cmd.Parameters.AddWithValue("@Msf_code", sf_code);
        cmd.Parameters.AddWithValue("@cMnth", cmonth);
        cmd.Parameters.AddWithValue("@cYrs", cyear);
        cmd.Parameters.AddWithValue("@chkvacant", chkvacant);
        cmd.Parameters.AddWithValue("@excl_specval", exc_specval);
        cmd.Parameters.AddWithValue("@excl_specname", exc_specname);
        cmd.Parameters.AddWithValue("@inc_specval", inc_specval);
        cmd.Parameters.AddWithValue("@inc_specname", inc_specname);
        cmd.Parameters.AddWithValue("@drcnt", drcnt);
        cmd.CommandTimeout = 600;
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet dsts = new DataSet();
        da.Fill(dsts);
        con.Close();
        dtrowClr = dsts.Tables[0].Copy();
        dsts.Tables[0].Columns.RemoveAt(5);
        GrdFixation.DataSource = dsts;
        GrdFixation.DataBind();
    }
    protected void GrdFixation_RowDataBound(object sender, GridViewRowEventArgs e)
    {

        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            int indx = e.Row.RowIndex;
            e.Row.Cells[0].Text = (indx + 1).ToString();

            #region Calculations
           
            for (int i = 5; i < e.Row.Cells.Count; i++)
            {
                if (e.Row.Cells[i].Text == "0.00" || e.Row.Cells[i].Text == "&nbsp;" || e.Row.Cells[i].Text == null)
                {
                    e.Row.Cells[i].Text = "-";
                }
                else if (e.Row.Cells[i].Text.Contains(".00"))
                {
                    e.Row.Cells[i].Text = e.Row.Cells[i].Text.Substring(0, (e.Row.Cells[i].Text.Length - 3));
                    //int P = Convert.ToInt32(e.Row.Cells[i].Text);
                }
                e.Row.Cells[i].Attributes.Add("align", "center");
            }
            if (e.Row.Cells[1].Text == "Total")
            {
                e.Row.Cells[0].Text = "";
                e.Row.Attributes.Add("style", "color:red");
            }

            //for (int i = 0; i < e.Row.Cells.Count; i++)
            //{
            //    e.Row.Cells[i].BackColor = Color.Bisque;
            //}
            #endregion

            e.Row.Cells[1].Wrap = false;
        }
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
            string strQry = "";
            strQry = "SELECT ID,Name FROM Referral_Status WHERE DIVISION_CODE=" + div_code + " AND ACTIVE_FLAG=0 order by status";
            DB_EReporting db = new DB_EReporting();
            dsDoctor = db.Exec_DataSet(strQry);
            #region Merge cells

            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "S.No", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "FieldForce Name", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "HQ", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "Active Drs", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "Fieldwork Days", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, (((dsDoctor.Tables[0].Rows.Count)*2)+17), "MTD", "#0097AC", true);

            GridViewRow objgridviewrow2 = new GridViewRow(2, 0, DataControlRowType.Header, DataControlRowState.Insert);
            TableCell objtablecell2 = new TableCell();
            
            AddMergedCells(objgridviewrow2, objtablecell2, 0, (dsDoctor.Tables[0].Rows.Count + 3), "Doctors Excluding(" + inc_specname + ")", "#0097AC", true);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, (dsDoctor.Tables[0].Rows.Count + 3), "Doctors("+inc_specname+")", "#0097AC", true);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, 2, "Unlisted Dr", "#0097AC", true);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, 2, "Ambulance", "#0097AC", true);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, 2, "Other Customer", "#0097AC", true);
            
            AddMergedCells(objgridviewrow2, objtablecell2, 2, 0, "Daily Avg Calls(Tot)", "#0097AC", true);
            AddMergedCells(objgridviewrow2, objtablecell2, 2, 0, "Daily Avg Calls(Dr)", "#0097AC", true);
            //AddMergedCells(objgridviewrow2, objtablecell2, 2, 0, "Ref Drs Strike Rate(Cvg)", "#0097AC", true);
            AddMergedCells(objgridviewrow2, objtablecell2, 2, 0, "Total Calls", "#0097AC", true);
            AddMergedCells(objgridviewrow2, objtablecell2, 2, 0, "Total Referrals", "#0097AC", true);
            GridViewRow objgridviewrow3 = new GridViewRow(3, 0, DataControlRowType.Header, DataControlRowState.Insert);
            TableCell objtablecell3 = new TableCell();
            
            //for drs excluding
            AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, "Actual Calls", "#0097AC", false);
            AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, "Unique Drs Ref Met", "#0097AC", false);
            AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, "Referrals", "#0097AC", false);
            if (dsDoctor.Tables[0].Rows.Count > 0)
            {
                for (int i = 0; i < dsDoctor.Tables[0].Rows.Count; i++)
                {
                    AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, dsDoctor.Tables[0].Rows[i][1].ToString(), "#0097AC", false);
                }
            }
            //for drs including
            AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, "Actual Calls", "#0097AC", false);
            AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, "Unique Drs Ref Met", "#0097AC", false);
            AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, "Referrals", "#0097AC", false);
            if (dsDoctor.Tables[0].Rows.Count > 0)
            {
                for (int i = 0; i < dsDoctor.Tables[0].Rows.Count; i++)
                {
                    AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, dsDoctor.Tables[0].Rows[i][1].ToString(), "#0097AC", false);
                }
            }
            //for unlisted
            AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, "Actual Calls", "#0097AC", false);
            AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, "Referrals", "#0097AC", false);
            //FOR AMBULANCE
            AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, "Actual Calls", "#0097AC", false);
            AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, "Referrals", "#0097AC", false);
            //for other
            AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, "Actual Calls", "#0097AC", false);
            AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, "Referrals", "#0097AC", false);
           
                        
            objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);
            objGridView.Controls[0].Controls.AddAt(1, objgridviewrow2);
            objGridView.Controls[0].Controls.AddAt(2, objgridviewrow3);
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
        objtablecell.Wrap = true;
        objgridviewrow.Cells.Add(objtablecell);
    }

}