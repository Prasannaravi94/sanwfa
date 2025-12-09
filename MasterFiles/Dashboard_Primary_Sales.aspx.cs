using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using Bus_EReport;
using DBase_EReport;

public partial class MasterFiles_Dashboard_Primary_Sales : System.Web.UI.Page
{
    #region Declaration
    DataTable dtrowClr = new System.Data.DataTable();
    DataSet dsTP = null;
    DataSet dsSalesForce = null;
    string div_code = string.Empty;
    string sf_code = string.Empty;
    string sf_type = string.Empty;
    string cFMnth = string.Empty;
    string cFYear = string.Empty;
    string cTMnth = string.Empty;
    string cTYear = string.Empty;
    string sCurrentDate = string.Empty;
    string sf_name = string.Empty;
    int cfmonth;
    int cfyear;
    int ctmonth;
    int ctyear;
    List<int> iLstVstCnt = new List<int>();
    List<int> iLstVstmnt = new List<int>();
    List<int> iLstVstyr = new List<int>();

    #endregion

    #region Page_Events
    protected void Page_Load(object sender, EventArgs e)
    {
        Page.Header.DataBind();
        try
        {
            sf_code = Request.QueryString["SF"].ToString();
            div_code = Request.QueryString["Div_Code"].ToString();
            sf_type = Request.QueryString["SFTyp"].ToString();
        }
        catch
        {
            div_code = Request.QueryString["div_Code"].ToString();
            sf_code = Request.QueryString["sfcode"].ToString();
            cFMnth = Request.QueryString["cMnth"].ToString();
            cFYear = Request.QueryString["cYr"].ToString();
            cTMnth = Request.QueryString["cMnth"].ToString();
            cTYear = Request.QueryString["cYr"].ToString();
        }
        div_code = div_code.Replace(",", "");
        if (sf_code.Contains("MR"))
        {
            sf_type = "1";
        }
        else if (sf_code.Contains("MGR"))
        {
            sf_type = "2";
        }
        else
        {
            sf_type = "3";
        }

        if (!Page.IsPostBack)
        {
            if (sf_type == "1" || sf_type == "MR")
            {
                FillManagers();
                ddlFieldForce.SelectedValue = sf_code;
                ddlFieldForce.Enabled = false;
            }
            else if (sf_type == "2" || sf_type == "MGR")
            {
                FillManagers();
                ddlFieldForce.SelectedIndex = 2;
            }
            else
            {
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                FillManagers();
                ddlFieldForce.SelectedIndex = 2;
            }

            TourPlan tp = new TourPlan();
            dsTP = tp.Get_TP_Edit_Year(div_code);
            if (dsTP.Tables[0].Rows.Count > 0)
            {
                for (int k = Convert.ToInt16(dsTP.Tables[0].Rows[0]["Year"]); k <= DateTime.Now.Year + 1; k++)
                {
                    ddlFYear.Items.Add(k.ToString());
                    ddlFYear.SelectedValue = cFYear;

                    ddlTYear.Items.Add(k.ToString());
                    ddlTYear.SelectedValue = cTYear;
                }
            }
            ddlFMonth.SelectedValue = cFMnth;
            ddlTMonth.SelectedValue = cTMnth;

            FillReport();
        }
        else
        {
            if (sf_type == "1" || sf_type == "MR")
            {

            }
            else if (sf_type == "2" || sf_type == "MGR")
            {

            }
            else
            {
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
            }
        }
    }
    #endregion

    #region FillManagers
    private void FillManagers()
    {
        SalesForce sf = new SalesForce();

        dsSalesForce = sf.SalesForceListMgrGet(div_code, sf_code);

        //if (dsSalesForce.Tables[0].Rows.Count > 0)
        //{
        //    ddlFieldForce.DataTextField = "sf_name";
        //    ddlFieldForce.DataValueField = "sf_code";
        //    ddlFieldForce.DataSource = dsSalesForce;
        //    ddlFieldForce.DataBind();
        //    ddlFieldForce.Items.Insert(0, new ListItem("--Select--", ""));
        //}
        DataSet DsAudit = sf.SF_Hierarchy(div_code, sf_code);

        if (DsAudit.Tables[0].Rows.Count > 0 || sf_type == "1")
        {

            if (dsSalesForce.Tables[0].Rows.Count > 0)
            {
                for (int i = dsSalesForce.Tables[0].Rows.Count - 1; i >= 0; i--)
                {
                    DataRow dr = dsSalesForce.Tables[0].Rows[i];
                    if (dr["sf_code"].ToString() == "admin")
                        dr.Delete();
                }

                dsSalesForce.AcceptChanges();
                ddlFieldForce.DataTextField = "sf_name";
                ddlFieldForce.DataValueField = "sf_code";
                ddlFieldForce.DataSource = dsSalesForce;
                ddlFieldForce.DataBind();
                ddlFieldForce.Items.Insert(0, new ListItem("--Select--", ""));

            }
        }
        else
        {
            // Fetch Managers Audit Team
            DataSet dsmgrsf = new DataSet();
            DataSet dsTP = new DataSet();
            DataTable dt = sf.getAuditManagerTeam(div_code, sf_code, 0);
            dsmgrsf.Tables.Add(dt);
            dsTP = dsmgrsf;

            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsTP;
            ddlFieldForce.DataBind();
            ddlFieldForce.Items.Insert(0, new ListItem("--Select--", ""));
        }
    }
    #endregion

    #region FillReport
    private void FillReport()
    {
        cfmonth = Convert.ToInt32(ddlFMonth.SelectedValue);
        cfyear = Convert.ToInt32(ddlFYear.SelectedValue);
        ctmonth = Convert.ToInt32(ddlTMonth.SelectedValue);
        ctyear = Convert.ToInt32(ddlTYear.SelectedValue);

        int months = (ctyear - cfyear) * 12 + ctmonth - cfmonth; //(Date2.Year - Date1.Year) * 12 + Date2.Month - Date1.Month;
        int cmonth = cfmonth;
        int cyear = cfyear;

        int iMn = 0, iYr = 0;
        DataTable dtMnYr = new DataTable();
        dtMnYr.Columns.Add("INX", typeof(int)).AutoIncrement = true;
        dtMnYr.Columns["INX"].AutoIncrementSeed = 1;
        dtMnYr.Columns["INX"].AutoIncrementStep = 1;
        dtMnYr.Columns.Add("MNTH", typeof(int));
        dtMnYr.Columns.Add("YR", typeof(int));
        //
        while (months >= 0)
        {
            if (cmonth == 13)
            {
                cmonth = 01; iMn = cmonth; cyear = cyear + 1; iYr = cyear;
            }
            else
            {
                iMn = cmonth; iYr = cyear;
            }
            dtMnYr.Rows.Add(null, iMn, iYr);
            months--; cmonth++;
        }
        //
        SalesForce sf = new SalesForce();
        DCR dcc = new DCR();
        DB_EReporting db = new DB_EReporting();
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        string sProc_Name = "";

        sProc_Name = "TargetVsPrimary_HQwise_New_t";

        SqlCommand cmd = new SqlCommand(sProc_Name, con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Div_Code", Convert.ToInt32(div_code));
        cmd.Parameters.AddWithValue("@Msf_code", ddlFieldForce.SelectedValue);
        cmd.Parameters.AddWithValue("@MnthTbl", dtMnYr);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet dsts = new DataSet();
        da.Fill(dsts);
        dtrowClr = dsts.Tables[0].Copy();
        dsts.Tables[0].Columns.Remove("cntRept");
        dsts.Tables[0].Columns.Remove("minMR");
        dsts.Tables[0].Columns.Remove("maxMR");
        dsts.Tables[0].Columns.Remove("HQ_code");
        GrdFixation.DataSource = dsts;
        GrdFixation.DataBind();
    }
    #endregion

    #region GrdFixation
    protected void GrdFixation_DataBound(object sender, EventArgs e)
    {
        
    }

    protected void GrdFixation_RowCreated(object sender, GridViewRowEventArgs e)
    {
       // SalesForce sf = new SalesForce();
        if (e.Row.RowType == DataControlRowType.Header)
        {
            //Creating a gridview object            
            GridView objGridView = (GridView)sender;

            //Creating a gridview row object
            GridViewRow objgridviewrow = new GridViewRow(1, 0, DataControlRowType.Header, DataControlRowState.Insert);
            
            //Creating a table cell object
            TableCell objtablecell = new TableCell();
            GridViewRow objgridviewrow2 = new GridViewRow(2, 0, DataControlRowType.Header, DataControlRowState.Insert);
            TableCell objtablecell2 = new TableCell();
            GridViewRow objgridviewrow3 = new GridViewRow(3, 0, DataControlRowType.Header, DataControlRowState.Insert);
            TableCell objtablecell3 = new TableCell();
            #region Merge cells

            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "#", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "HQ Code", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "HQ Name", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "Stk Count", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 3, 0, "FF Count", "#0097AC", true);


            int months1 = (ctyear - cfyear) * 12 + ctmonth - cfmonth;
            int cmonth1 = cfmonth;
            int cyear1 = cfyear;
            
            SalesForce sf = new SalesForce();

            for (int i = 0; i <= months1; i++)
            {

                int cyear1_last = cyear1 - 1;
                string sTxt = "&nbsp;" + sf.getMonthName(cmonth1.ToString()) + "-" + cyear1;
                string sTxt_last = "&nbsp;" + sf.getMonthName(cmonth1.ToString()) + "-" + cyear1_last;
                AddMergedCells(objgridviewrow, objtablecell, 0, 3, sTxt, "#0097AC", true);


                AddMergedCells(objgridviewrow2, objtablecell2, 0, 1, "Target", "#0097AC", false);
                AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, "Value (Lacs)", "#0097AC", false);
                AddMergedCells(objgridviewrow2, objtablecell2, 0, 1, "Sale", "#0097AC", false);
                AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, "Value", "#0097AC", false);
                AddMergedCells(objgridviewrow2, objtablecell, 0, 1, "Achieve (%)", "#0097AC", false);
                AddMergedCells(objgridviewrow3, objtablecell3, 0, 0, "Value", "#0097AC", false);
                cmonth1 = cmonth1 + 1;
                if (cmonth1 == 13)
                {
                    cmonth1 = 1;
                    cyear1 = cyear1 + 1;
                }

            }
             
            objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);
            objGridView.Controls[0].Controls.AddAt(1, objgridviewrow2);
            objGridView.Controls[0].Controls.AddAt(2, objgridviewrow3);
            //
            #endregion
        }
    }

    protected void GrdFixation_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        sf_name = ddlFieldForce.SelectedItem.Text;
        sf_code = ddlFieldForce.SelectedValue;
        cfmonth = Convert.ToInt32(ddlFMonth.SelectedValue);
        cfyear = Convert.ToInt32(ddlFYear.SelectedValue);
        ctmonth = Convert.ToInt32(ddlTMonth.SelectedValue);
        ctyear = Convert.ToInt32(ddlTYear.SelectedValue);
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            int indx = e.Row.RowIndex;
            int k = e.Row.Cells.Count - 5;

            if (e.Row.Cells[3].Text != "0" && e.Row.Cells[3].Text != "" && e.Row.Cells[3].Text != "&nbsp;" && e.Row.Cells[1].Text != "ZZZZZ")
            {
                HyperLink hLink = new HyperLink();
                hLink.Text = e.Row.Cells[3].Text;
                if (Convert.ToInt32(dtrowClr.Rows[indx][4].ToString()) > 1)
                {
                    hLink.Attributes.Add("class", "btnDrMt");
                }
                else if (Convert.ToInt32(dtrowClr.Rows[indx][5].ToString()) != Convert.ToInt32(dtrowClr.Rows[indx][6].ToString()))
                {
                    hLink.Attributes.Add("class", "btnDrMt");
                }
                else
                {
                    hLink.Attributes.Add("class", "btnDrSn");
                }
                hLink.Attributes.Add("onclick", "javascript:showModalPopUp('" + div_code + "', '" + sf_code + "',  '" + cfmonth + "', '" + cfyear + "', '" + ctmonth + "', '" + ctyear + "','" + sf_name + "','" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][2].ToString()) + "','" + "2" + "')");
                hLink.ToolTip = "Click here";
                hLink.Attributes.Add("style", "cursor:pointer");
                hLink.Font.Underline = true;
                if (Convert.ToInt32(dtrowClr.Rows[indx][4].ToString()) > 1)
                {
                    hLink.ForeColor = System.Drawing.Color.Red;
                }
                else if (Convert.ToInt32(dtrowClr.Rows[indx][5].ToString()) != Convert.ToInt32(dtrowClr.Rows[indx][6].ToString()))
                {
                    hLink.ForeColor = System.Drawing.Color.Red;
                }
                else
                {
                    hLink.ForeColor = System.Drawing.Color.Blue;
                }
                e.Row.Cells[3].Controls.Add(hLink);

            }



            if (e.Row.Cells[4].Text != "0" && e.Row.Cells[4].Text != "" && e.Row.Cells[4].Text != "&nbsp;" && e.Row.Cells[1].Text != "ZZZZZ")
            {
                HyperLink hLink = new HyperLink();
                hLink.Text = e.Row.Cells[4].Text;

                hLink.Attributes.Add("class", "btnDrSn");
                hLink.Attributes.Add("onclick", "javascript:showModalPopUp('" + div_code + "','" + sf_code + "',  '" + cfmonth + "', '" + cfyear + "', '" + ctmonth + "', '" + ctyear + "','" + sf_name + "','" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][2].ToString()) + "','" + "4" + "')");
                hLink.ToolTip = "Click here";
                hLink.Attributes.Add("style", "cursor:pointer");
                hLink.Font.Underline = true;
                hLink.ForeColor = System.Drawing.Color.Blue;
                e.Row.Cells[4].Controls.Add(hLink);
            }

            //
            if (e.Row.Cells[1].Text == "ZZZZZ")
            {
                e.Row.Cells[0].Text = "";
                e.Row.Cells[1].Text = "";
                e.Row.Cells[2].Text = "Grand Total";
                e.Row.Cells[3].Text = "";
                e.Row.Cells[4].Text = "";
                e.Row.Attributes.Add("style", "background-color:LightBlue;font-bold:true; font-size:14px; Color:Red; border-color:Black");
            }
            

            int cnt = 0;

            string saleval = "0";
            string TargetVal = "0";
            int cmonth1 = cfmonth;
            int cyear1 = ctyear;

            for (int l = 5; l < e.Row.Cells.Count; l++)
            {
                string value = string.Empty;

                cnt += 1;
                if (cnt != 3)
                {
                    if (e.Row.Cells[l].Text != "0" && e.Row.Cells[l].Text != "" && e.Row.Cells[l].Text != "&nbsp;")
                    {
                        if (e.Row.Cells[2].Text == "Grand Total")
                        {
                            if (cnt == 2)
                            {
                                if (e.Row.Cells[l].Text != "0" && e.Row.Cells[l].Text != "" && e.Row.Cells[l].Text != "&nbsp;")
                                {
                                    saleval = (Convert.ToDecimal(e.Row.Cells[l].Text) / 100000).ToString("0.000");
                                    HyperLink hLink_sale = new HyperLink();
                                    hLink_sale.Text = (Convert.ToDecimal(e.Row.Cells[l].Text) / 100000).ToString("0.000");
                                    hLink_sale.Attributes.Add("class", "btnDrMsd");
                                    hLink_sale.Attributes.Add("onclick", "javascript:showModalPopUp('" + div_code + "','" + sf_code + "',  '" + cfmonth + "', '" + cfyear + "', '" + cfmonth + "', '" + cfyear + "','" + sf_name + "','" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][2].ToString()) + "','" + "3" + "')");
                                    hLink_sale.ToolTip = "Click here";
                                    hLink_sale.Attributes.Add("style", "cursor:pointer");
                                    hLink_sale.Font.Underline = true;
                                    hLink_sale.Font.Bold = true;
                                    hLink_sale.ForeColor = System.Drawing.Color.Red;
                                    e.Row.Cells[l].Controls.Add(hLink_sale);
                                }
                                else
                                {
                                    saleval = "0";
                                }
                            }
                            else
                            {
                                if (e.Row.Cells[l].Text != "0" && e.Row.Cells[l].Text != "" && e.Row.Cells[l].Text != "&nbsp;")
                                {
                                    TargetVal = (Convert.ToDecimal(e.Row.Cells[l].Text) / 100000).ToString("0.000");
                                    e.Row.Cells[l].Text = (Convert.ToDecimal(e.Row.Cells[l].Text) / 100000).ToString("0.000");
                                }
                            }
                        }
                        else
                        {

                            if (cnt == 2)
                            {
                                if (e.Row.Cells[l].Text != "0" && e.Row.Cells[l].Text != "" && e.Row.Cells[l].Text != "&nbsp;")
                                {
                                    saleval = (Convert.ToDecimal(e.Row.Cells[l].Text) / 100000).ToString("0.000");
                                }
                            }
                            else
                            {
                                if (e.Row.Cells[l].Text != "0" && e.Row.Cells[l].Text != "" && e.Row.Cells[l].Text != "&nbsp;")
                                {
                                    TargetVal = (Convert.ToDecimal(e.Row.Cells[l].Text) / 100000).ToString("0.000");
                                }
                            }
                            if (e.Row.Cells[l].Text != "0" && e.Row.Cells[l].Text != "" && e.Row.Cells[l].Text != "&nbsp;")
                            {
                                e.Row.Cells[l].Text = (Convert.ToDecimal(e.Row.Cells[l].Text) / 100000).ToString("0.000");
                            }
                        }
                        //
                    }
                }

                if (cnt == 3)
                {
                    if (e.Row.Cells[l - 2].Text != "0" && e.Row.Cells[l - 2].Text != "&nbsp;")
                    {
                        if (e.Row.Cells[2].Text == "Grand Total")
                        {
                            e.Row.Cells[l].Text = ((((Convert.ToDecimal(saleval)) / (Convert.ToDecimal(TargetVal))) * 100)).ToString("0");
                        }
                        else
                        {

                            if (Convert.ToDecimal(e.Row.Cells[l - 2].Text) != 0)
                            {
                                e.Row.Cells[l].Text = (((Convert.ToDecimal(e.Row.Cells[l - 1].Text)) / (Convert.ToDecimal(e.Row.Cells[l - 2].Text))) * 100).ToString("0");
                            }
                        }
                    }

                    saleval = "0";
                    TargetVal = "0";
                    //l += 3;
                    cnt = 0;

                    cmonth1 = cmonth1 + 1;
                    if (cmonth1 == 13)
                    {
                        cmonth1 = 1;
                        cyear1 = cyear1 + 1;
                    }
                }
                else
                {

                }


            }
            for (int i = 5, j = 0; i < e.Row.Cells.Count; i++)
            {
                if (e.Row.Cells[i].Text == "0" || e.Row.Cells[i].Text == "" || e.Row.Cells[i].Text == "&nbsp;")
                {
                    e.Row.Cells[i].Text = "";
                }
                e.Row.Cells[i].Attributes.Add("align", "Right");
            }
            try
            {
                int f = Convert.ToInt32(e.Row.Cells[0].Text) - 1;
            }
            catch
            {

            }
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
    protected void AddMergedCells(GridViewRow objgridviewrow, TableCell objtablecell, int rowSpan, int colspan, string celltext, string backcolor, bool bRowspan)
    {
        objtablecell = new TableCell();
        objtablecell.Text = celltext;
        objtablecell.ColumnSpan = colspan;
        objtablecell.RowSpan = rowSpan;
        objtablecell.HorizontalAlign = HorizontalAlign.Center;
        objtablecell.VerticalAlign = VerticalAlign.Middle;
        objtablecell.Wrap = false;
        objgridviewrow.Cells.Add(objtablecell);
    }
    #endregion

    #region btnback_Click
    protected void btnback_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/MasterFiles/Dashboard_Menu.aspx?sfcode=" + sf_code + "&cMnth=" + DateTime.Now.Month.ToString().Trim() + "&cYr=" + DateTime.Now.Year.ToString().Trim() + "&div_code=" + div_code + "&sf_type=" + sf_type + "");
    }
    #endregion

    #region btnGo_Click
    protected void btnGo_Click(object sender, EventArgs e)
    {
        if (ddlFieldForce.SelectedValue != "0"
            && ddlFieldForce.SelectedValue != ""
            && ddlFMonth.SelectedValue != "0"
            && ddlTMonth.SelectedValue != "0")
        {
            FillReport();
        }
    }
    #endregion
}