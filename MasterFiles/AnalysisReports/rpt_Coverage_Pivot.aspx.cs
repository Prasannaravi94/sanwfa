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
public partial class MasterFiles_AnalysisReports_rpt_Coverage_Pivot : System.Web.UI.Page
{
    DataSet dsDoctor = null;
    DataSet dsMailCompose = null;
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
    DataSet dschemstk = new DataSet();
    DataTable dtrowClr = new System.Data.DataTable();
    string chemist = string.Empty;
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
            lblHead.Text = "Coverage Analysis 1 - " + strFrmMonth + " " + FYear;
            LblForceName.Text = "Field Force Name : " + strFieledForceName;
            lblFrom.Text = strFieledForceName;
            txtsub.Text = "Coverage Analysis - " + strFrmMonth + " " + FYear;
            FillList();
            FillReport();
            

        }
    }
    private void FillList()
    {
        SalesForce sf = new SalesForce();
        dsSalesForce = sf.SalesForceListMgrGet(div_code, sf_code);
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            
            lstFruits.DataTextField = "sf_name";
            lstFruits.DataValueField = "sf_code";
            lstFruits.DataSource = dsSalesForce;
            lstFruits.DataBind();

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

        SalesForce sales = new SalesForce();
        dschemstk = sales.getchmstk(div_code);
        if (dschemstk.Tables[0].Rows.Count > 0)
        {
            chemist = dschemstk.Tables[0].Rows[0]["C_N"].ToString();
        }
        if(chemist=="N")
        {
            sProc_Name = "Coverage_Analysis_nochem";
        }
        else
        {
            // sProc_Name = "Coverage_Analysis";
            sProc_Name = "Coverage_Analysis_Bharat";
        }

       
      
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
        dsts.Tables[0].Columns.RemoveAt(7);
        dsts.Tables[0].Columns.RemoveAt(9);
        dsts.Tables[0].Columns.RemoveAt(1);
        GrdFixation.DataSource = dsts;
        GrdFixation.DataBind();
    }
    //protected void GrdFixation_RowDataBound(object sender, GridViewRowEventArgs e)
    //{

    //    if (e.Row.RowType == DataControlRowType.DataRow)
    //    {
    //        int indx = e.Row.RowIndex;
    //        int k = e.Row.Cells.Count - 5;
    //        int iChem_Sn = 0;
    //        //
    //        #region Calculations

    //        if (dtrowClr.Rows[indx][1].ToString().Substring(0, 3) == "MGR" || dtrowClr.Rows[indx][1].ToString().ToLower().Trim() == "admin")
    //        {
    //        }

    //        for (int l = 8; l < e.Row.Cells.Count; l++)
    //        {
    //            int iDys = (e.Row.Cells[l+6].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l+6].Text);
    //            int iTtl_Drs = (e.Row.Cells[l].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l].Text);
    //            int iDrs_Mt = (e.Row.Cells[l + 1].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l + 1].Text);
    //           int iDrs_Sn = (e.Row.Cells[l + 9].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l + 9].Text);
    //            if(chemist=="N")
    //            {

    //            }
    //            else
    //            {
    //                iChem_Sn = (e.Row.Cells[l + 11].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l + 11].Text);
    //            }

    //            int iDrs_Msd = iTtl_Drs - iDrs_Mt;
    //            e.Row.Cells[l + 3].Text = iDrs_Msd.ToString();
    //            int iJDys = (e.Row.Cells[l + 13].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l + 13].Text);
    //            int iJDrs_Seen = (e.Row.Cells[l + 15].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l + 15].Text);


    //            int iDrs_Rpt = (e.Row.Cells[l + 17].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l + 17].Text);
    //            if (iTtl_Drs != 0)
    //            {
    //                e.Row.Cells[l +2].Text = (Decimal.Divide((iDrs_Mt * 100), iTtl_Drs)).ToString("0.##");
    //                e.Row.Cells[l + 18].Text = (Decimal.Divide((iDrs_Rpt * 100), iTtl_Drs)).ToString("0.##");
    //              // e.Row.Cells[l + 9].Text = (Decimal.Divide((iDrs_Msd * 100), iTtl_Drs)).ToString("0.##");
    //              //  e.Row.Cells[l + 9].Text = (Decimal.Divide((iDrs_Rpt * 100), iTtl_Drs)).ToString("0.##");
    //            }
    //            if (iDys != 0)
    //            {
    //                e.Row.Cells[l + 10].Text = (Decimal.Divide(iDrs_Sn, iDys)).ToString("0.##");
    //                if(chemist=="N")
    //                {

    //                }
    //                else
    //                {
    //                    e.Row.Cells[l + 12].Text = (Decimal.Divide(iChem_Sn, iDys)).ToString("0.##");
    //                }


    //            }
    //            if (iJDys != 0)
    //            {
    //                e.Row.Cells[l + 16].Text = (Decimal.Divide(iJDrs_Seen, iJDys)).ToString("0.##");    
    //            }

    //            l += 19;
    //        }

    //        for (int i = 8, j = 0; i < e.Row.Cells.Count; i++)
    //        {

    //            if (e.Row.Cells[i].Text != "0" && e.Row.Cells[i].Text != "-")
    //            {/*
    //                HyperLink hLnk = new HyperLink();
    //                hLnk.Text = e.Row.Cells[i].Text;
    //                hLnk.NavigateUrl = "#";
    //                hLnk.ForeColor = System.Drawing.Color.Black;
    //                hLnk.Font.Underline = false;
    //                hLnk.ToolTip = "Click to View Details";
    //                e.Row.Cells[i].Controls.Add(hLnk);*/
    //            }
    //            else if (e.Row.Cells[i].Text == "0")
    //            {
    //                if (e.Row.Cells[i].Text == "0")
    //                {
    //                    e.Row.Cells[i].Text = "-";
    //                    e.Row.Cells[i].Attributes.Add("style", "color:black;font-weight:normal;");
    //                }
    //            }
    //            e.Row.Cells[i].Attributes.Add("align", "center");
    //        }
    //        try
    //        {
    //            int j = Convert.ToInt32(e.Row.Cells[0].Text) - 1;
    //            e.Row.Attributes.Add("style", "background-color:" + "#" + Convert.ToString(dtrowClr.Rows[j][7].ToString()));
    //        }
    //        catch
    //        {
    //            e.Row.Attributes.Add("style", "background-color:" + "#FFFFFF");
    //        }

    //        #endregion
    //        //
    //        e.Row.Cells[1].Wrap = false;
    //        e.Row.Cells[2].Wrap = false;
    //        e.Row.Cells[3].Wrap = false;
    //        e.Row.Cells[4].Wrap = false;
    //        e.Row.Cells[5].Wrap = false;
    //        e.Row.Cells[6].Wrap = false;
    //        e.Row.Cells[7].Wrap = false;
    //    }
    //}


    protected void GrdFixation_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            int indx = e.Row.RowIndex;
            int iChem_Sn = 0;
            if (dtrowClr.Rows[indx][1].ToString().Substring(0, 3) == "MGR" ||
                dtrowClr.Rows[indx][1].ToString().ToLower().Trim() == "admin")
            {

            }

            int startIndex = 8;


            int groupLength = 24;

            for (int l = startIndex; l < e.Row.Cells.Count; l += groupLength)
            {
                int iDys = (e.Row.Cells[l + 6].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l + 6].Text);
                int iTtl_Drs = (e.Row.Cells[l].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l].Text);
                int iDrs_Mt = (e.Row.Cells[l + 1].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l + 1].Text);
                int iDrs_Sn = (e.Row.Cells[l + 9].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l + 9].Text);

                if (chemist != "N")
                {
                    iChem_Sn = (e.Row.Cells[l + 11].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l + 11].Text);
                }

                int iDrs_Msd = iTtl_Drs - iDrs_Mt;
                e.Row.Cells[l + 3].Text = iDrs_Msd.ToString();

                int iJDys = (e.Row.Cells[l + 13].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l + 13].Text);
                int iJDrs_Seen = (e.Row.Cells[l + 15].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l + 15].Text);
                int iDrs_Rpt = (e.Row.Cells[l + 17].Text == "-") ? 0 : Convert.ToInt32(e.Row.Cells[l + 17].Text);

                if (iTtl_Drs != 0)
                {
                    e.Row.Cells[l + 2].Text = (Decimal.Divide((iDrs_Mt * 100), iTtl_Drs)).ToString("0.##");
                    e.Row.Cells[l + 18].Text = (Decimal.Divide((iDrs_Rpt * 100), iTtl_Drs)).ToString("0.##");
                }

                if (iDys != 0)
                {
                    e.Row.Cells[l + 10].Text = (Decimal.Divide(iDrs_Sn, iDys)).ToString("0.##");
                    if (chemist != "N")
                    {
                        e.Row.Cells[l + 12].Text = (Decimal.Divide(iChem_Sn, iDys)).ToString("0.##");
                    }
                }

                if (iJDys != 0)
                {
                    e.Row.Cells[l + 16].Text = (Decimal.Divide(iJDrs_Seen, iJDys)).ToString("0.##");
                }
            }


            for (int i = 8; i < e.Row.Cells.Count; i++)
            {
                if (e.Row.Cells[i].Text == "0")
                {
                    e.Row.Cells[i].Text = "-";
                    e.Row.Cells[i].Attributes.Add("style", "color:black;font-weight:normal;");
                }
                e.Row.Cells[i].Attributes.Add("align", "center");
            }

            try
            {
                int j = Convert.ToInt32(e.Row.Cells[0].Text) - 1;
                e.Row.Attributes.Add("style", "background-color:#" + Convert.ToString(dtrowClr.Rows[j][7].ToString()));
            }
            catch
            {
                e.Row.Attributes.Add("style", "background-color:#FFFFFF");
            }


            for (int i = 1; i <= 12; i++)
            {
                e.Row.Cells[i].Wrap = false;
            }
        }
    }
    //protected void GrdFixation_RowCreated(object sender, GridViewRowEventArgs e)
    //{
    //    if (e.Row.RowType == DataControlRowType.Header)
    //    {
    //        //Creating a gridview object            
    //        GridView objGridView = (GridView)sender;

    //        //Creating a gridview row object
    //        GridViewRow objgridviewrow = new GridViewRow(1, 0, DataControlRowType.Header, DataControlRowState.Insert);

    //        //Creating a table cell object
    //        TableCell objtablecell = new TableCell();

    //        #region Merge cells

    //        AddMergedCells(objgridviewrow, objtablecell, 0, "S.No", "#0097AC", true);
    //        AddMergedCells(objgridviewrow, objtablecell, 0, "Emp.Code", "#0097AC", true);
    //        AddMergedCells(objgridviewrow, objtablecell, 0, "DOJ", "#0097AC", true);
    //        AddMergedCells(objgridviewrow, objtablecell, 0, "FieldForce Name", "#0097AC", true);
    //        AddMergedCells(objgridviewrow, objtablecell, 0, "Designation Name", "#0097AC", true);
    //        AddMergedCells(objgridviewrow, objtablecell, 0, "HQ", "#0097AC", true);
    //        AddMergedCells(objgridviewrow, objtablecell, 0, "First Level Manager", "#0097AC", true);
    //        AddMergedCells(objgridviewrow, objtablecell, 0, "Second Level Manager", "#0097AC", true);
    //        AddMergedCells(objgridviewrow, objtablecell, 5, "Call Details", "#0097AC", true);
    //        AddMergedCells(objgridviewrow, objtablecell, 4, "Attendance", "#0097AC", true);
    //        AddMergedCells(objgridviewrow, objtablecell, 4, "Summary", "#0097AC", true);
    //        AddMergedCells(objgridviewrow, objtablecell, 4, "Joint Work", "#0097AC", true);
    //        AddMergedCells(objgridviewrow, objtablecell, 2, "Repeated Calls", "#0097AC", true);
    //        //Lastly add the gridrow object to the gridview object at the 0th position
    //        //Because, the header row position is 0.
    //        objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);

    //        GridViewRow objgridviewrow2 = new GridViewRow(2, 0, DataControlRowType.Header, DataControlRowState.Insert);
    //        TableCell objtablecell2 = new TableCell();
    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Master List Doctors", "#0097AC", false);
    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Doctors Met", "#0097AC", false);
    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Coverage (%)", "#0097AC", false);
    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Listed Drs Missed", "#0097AC", false);
    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "UnListed Drs Met", "#0097AC", false);

    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Days Worked", "#0097AC", false);
    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Days Field", "#0097AC", false);
    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Days Non Field", "#0097AC", false);
    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Days On Leave", "#0097AC", false);


    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Doctors Calls Seen", "#0097AC", false);
    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Call Average", "#0097AC", false);

    //            if (chemist == "Y")
    //            {
    //                AddMergedCells(objgridviewrow2, objtablecell2, 0, dschemstk.Tables[0].Rows[0]["C_Name"].ToString()+" "+"Calls Seen", "#0097AC", false);
    //            }
    //            else if(chemist=="" || chemist==null)
    //            {
    //                AddMergedCells(objgridviewrow2, objtablecell2, 0, "Chemist Calls Seen", "#0097AC", false);
    //            }
    //            else if(chemist=="N")
    //            {

    //            }




    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Call Average", "#0097AC", false);

    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Days", "#0097AC", false);
    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Calls Met", "#0097AC", false);
    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Calls Seen", "#0097AC", false);
    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Call Average", "#0097AC", false);
    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Met", "#0097AC", false);
    //        AddMergedCells(objgridviewrow2, objtablecell2, 0, "Coverage (%)", "#0097AC", false);
    //        objGridView.Controls[0].Controls.AddAt(1, objgridviewrow2);
    //        #endregion
    //    }
    //}


    protected void GrdFixation_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.Header)
        {

            GridView objGridView = (GridView)sender;


            GridViewRow objgridviewrow = new GridViewRow(1, 0, DataControlRowType.Header, DataControlRowState.Insert);


            TableCell objtablecell = new TableCell();

            #region Merge cells

            AddMergedCells(objgridviewrow, objtablecell, 0, "S.No", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Emp.Code", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "DOJ", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "FieldForce Name", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Designation Name", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "HQ", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "First Level Manager", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Second Level Manager", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 5, "Call Details", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 4, "Attendance", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 4, "Summary", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 4, "Joint Work", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 2, "Repeated Calls", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 5, "Hospital Details", "#0097AC", true);

            objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);

            GridViewRow objgridviewrow2 = new GridViewRow(2, 0, DataControlRowType.Header, DataControlRowState.Insert);
            TableCell objtablecell2 = new TableCell();

            // Call Details (5 columns)
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Master List Doctors", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Doctors Met", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Coverage (%)", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Listed Drs Missed", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "UnListed Drs Met", "#0097AC", false);

            // Attendance (4 columns)
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Days Worked", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Days Field", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Days Non Field", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Days On Leave", "#0097AC", false);

            // Summary (4 columns)
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Doctors Calls Seen", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Call Average", "#0097AC", false);

            if (chemist == "Y")
            {
                AddMergedCells(objgridviewrow2, objtablecell2, 0, dschemstk.Tables[0].Rows[0]["C_Name"].ToString() + " " + "Calls Seen", "#0097AC", false);
            }
            else if (chemist == "" || chemist == null)
            {
                AddMergedCells(objgridviewrow2, objtablecell2, 0, "Chemist Calls Seen", "#0097AC", false);
            }
            else if (chemist == "N")
            {
                // No column for chemist when chemist = "N"
            }

            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Call Average", "#0097AC", false);


            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Days", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Calls Met", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Calls Seen", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Call Average", "#0097AC", false);

            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Met", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Coverage (%)", "#0097AC", false);

            AddMergedCells(objgridviewrow2, objtablecell2, 0, "List", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Met", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Coverage (%)", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Call Average", "#0097AC", false);
            AddMergedCells(objgridviewrow2, objtablecell2, 0, "Seen", "#0097AC", false);



            objGridView.Controls[0].Controls.AddAt(1, objgridviewrow2);
            #endregion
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
        objtablecell.Style.Add("color", "white");
            objtablecell.Style.Add("border-color", "black");
        objtablecell.HorizontalAlign = HorizontalAlign.Center;
        objgridviewrow.Cells.Add(objtablecell);
    }


    protected void Submit(object sender, EventArgs e)
    {
        string message = "";
        foreach (System.Web.UI.WebControls.ListItem item in lstFruits.Items)
        {
            if (item.Selected)
            {
                message += item.Text + " " + item.Value + "\\n";
            }
        }
        ClientScript.RegisterClientScriptBlock(this.GetType(), "alert", "alert('" + message + "');", true);
    }
    protected void btnSend_Onclick(object sender, EventArgs e)
    {
        int iReturn = -1;
        string Mr_Name = "";
        string Mr_code = "";
        foreach (System.Web.UI.WebControls.ListItem item in lstFruits.Items)
        {
            if (item.Selected)
            {
                Mr_Name += item.Text + ",";
                Mr_code += item.Value + ",";

            }
        }
        AdminSetup adm = new AdminSetup();

        dsMailCompose = adm.ComposeMail(Request.QueryString["sf_code"].ToString(), Mr_code, txtsub.Text.Trim(), txtMessage.Text.Trim(), "", "", "", Session["div_code"].ToString(), Request.ServerVariables["REMOTE_ADDR"].ToString(), "", "", Request.QueryString["sf_name"].ToString(), Mr_Name);
        if (iReturn > 0)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Mail has been sent successfully');</script>");
        }
    }
    

}