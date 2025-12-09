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
using System.Globalization;

public partial class Productwisecreditview_Detail : System.Web.UI.Page
{
    string sfCode = string.Empty;
    string sf_code = string.Empty;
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



    DataTable dtCredits = null;
    DataSet dsDes = null;
    string test = string.Empty;
    string spec_name = string.Empty;
    string strQry = string.Empty;
    DB_EReporting db_ER = new DB_EReporting();
 
    double[] arrtot = new double[50];
    double rowtot = 0;
    string firstdate = string.Empty;
    string lastdate = string.Empty;
    int Chkcmonth;
    int Chkcyear;
    int months;
    string monyrdet = string.Empty;


    string sf_name = string.Empty;
    string proddesc = string.Empty;
    string Frm_Month = string.Empty;
    string Frm_year = string.Empty;
    double adv_credit = 0;
    double tot_adv_credit = 0;
    double credit_to_be_provided = 0;
    double tot_credit_to_be_provided = 0;
    double credit_balance = 0;
    double tot_credit_balance = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        DateTimeFormatInfo mfi = new DateTimeFormatInfo();
        divcode = Session["div_code"].ToString();
        //sf_code = Request.QueryString["sf_code"].ToString();
        sf_code = Request.QueryString["sf_code"];
        sf_name = Request.QueryString["sf_name"];
        Frm_Month = Request.QueryString["Frm_Month"];
        Frm_year = Request.QueryString["Frm_year"];
        string strMonthName = mfi.GetMonthName(Convert.ToInt32(Frm_Month)).ToString();
        string shortMonthName = strMonthName.Substring(0, 3);
         
        

        //lblHead.Text = "Manager Work on LPT Area - View For " + "<span style='color:Red'>" + sfname + "</span>" + "  - For The Month Of  : " + "<span style='color:Blue'>" + strFMonthName + " " + FYear + "</span>" + " To " + "<span style='color:Blue'>" + strTMonthName + " " + " " + TYear + "</span>";
        lblHead.Text = "Product Wise Credit View";
        lblfldfrcenm.Text = "Fieldforce Name : " + sf_name.ToString();
        lblmon.Text = "Month : " + shortMonthName.ToString();
        lblyr.Text = "Year : " + Frm_year.ToString();

        strQry = "Select Product_Detail_Code,Product_Detail_Name from Mas_Product_Detail where Product_Active_Flag=0 and Division_Code='" + divcode + "' order by Product_Detail_Name";
        dsDes = db_ER.Exec_DataSet(strQry);

        strQry = "Select cast(ListedDrCode as varchar)ListedDrCode, Advance_Credits from Trans_DCR_BusinessEntry_Head where Trans_Month = '" + Frm_Month + "' and Trans_Year = '"+ Frm_year+"' and Sf_Code = '"+ sf_code + "'";
        dtCredits = db_ER.Exec_DataTable(strQry);



        FMonth = DateTime.Now.Month.ToString();
        FYear = DateTime.Now.Year.ToString();
        if(Convert.ToInt32(FMonth)<=3)
        {
            FMonth = "4";
            FYear = (Convert.ToInt32(FYear) - 1).ToString();
            TMonth = "3";
            TYear = (Convert.ToInt32(FYear)).ToString();
        }
        else
        {
            FMonth = "4";
            FYear = (Convert.ToInt32(FYear)).ToString();
            TMonth = "3";
            TYear = (Convert.ToInt32(FYear)+1).ToString();
        }

        firstdate = FMonth + "/01/" + FYear;
        DateTime d = new DateTime(Convert.ToInt32(TYear.ToString()), Convert.ToInt32(TMonth), 1);
        lastdate = LastDayOfMonth(d).ToString("MM/dd/yyyy");

        months = ((Convert.ToInt32(TYear) - Convert.ToInt32(FYear)) * 12 + Convert.ToInt32(TMonth) - Convert.ToInt32(FMonth)) + 1;

        SalesForce sf = new SalesForce();
        Chkcmonth = Convert.ToInt32(FMonth);
        Chkcyear = Convert.ToInt32(FYear);
        //for (int j = 1; j <= months + 1; j++)
        for (int j = 1; j <= months; j++)
        {
            if (monyrdet.ToString() != "") { monyrdet += ",[" + sf.getMonthName(Chkcmonth.ToString()).Substring(0, 3) + "-" + Chkcyear.ToString() + "]"; }
            else { monyrdet = "[" + sf.getMonthName(Chkcmonth.ToString()).Substring(0, 3) + "-" + Chkcyear.ToString() + "]"; }

            monyrdet = monyrdet;

            Chkcmonth = Chkcmonth + 1;
            if (Chkcmonth == 13)
            {
                Chkcmonth = 1;
                Chkcyear = Chkcyear + 1;
            }
        }

        FillSample_Prd();
         

    }

    public static DateTime LastDayOfMonth(DateTime dt)
    {
        DateTime ss = new DateTime(dt.Year, dt.Month, 1);
        return ss.AddMonths(1).AddDays(-1);
    }

    private void FillSample_Prd()
    {

        proddesc = "";
        if (dsDes.Tables[0].Rows.Count > 0)
        {
            for (int i = 0; i < dsDes.Tables[0].Rows.Count; i++)
            {
                if(proddesc!="")
                {
                    proddesc = proddesc+",";
                }

                proddesc = proddesc + "[" + dsDes.Tables[0].Rows[i]["Product_Detail_Code"] + "]";
            }
        }



        SalesForce sf = new SalesForce();
        DCR dcc = new DCR();
        DB_EReporting db = new DB_EReporting();
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        con.Open();
        SqlCommand cmd = new SqlCommand("Product_Credit_Report", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Div_Code", Convert.ToInt32(divcode));
        cmd.Parameters.AddWithValue("@sf", sf_code);
        cmd.Parameters.AddWithValue("@proddesc", proddesc);
        cmd.Parameters.AddWithValue("@mon", Frm_Month);
        cmd.Parameters.AddWithValue("@yr", Frm_year);
        cmd.CommandTimeout = 600;
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dsts = new DataTable();
        da.Fill(dsts);
        con.Close();
        lbldsp.Visible = false;
        lbldsp.Text = "";
        if (dsts.Rows.Count<=0)
        {
            lbldsp.Visible = true;
            lbldsp.Text = "No Record's Found";
        }
        //dtrowClr = dsts.Tables[0].Copy();

        //dtrowdt = dsts.Tables[1].Copy();

        // dtwork = dsts.Tables[2].Copy();
        //dsts.Tables[0].Columns.RemoveAt(5);
        //dsts.Tables[0].Columns.RemoveAt(3);
        //dsts.Tables[0].Columns.RemoveAt(1);
        //   dsts.Tables[0].Columns.Remove("ListedDrCode");


        //dsts.Tables[0].Columns.Remove("sf_code");
        //dsts.Tables[0].Columns.Remove("ListedDrCode1");
        // dsts.Tables[0].Columns.Remove("sub_cat_Name");
        dsts.Columns.Add("Credits SUM", typeof(string));
        dsts.Columns.Add("Advance Credits", typeof(string));
        dsts.Columns.Add("Credits to be Provided", typeof(string));
        dsts.Columns.Add("Credits Balance", typeof(string));
        dsts.Rows.Add();
        GrdFixation.DataSource = dsts;
        GrdFixation.DataBind();
        gettotal();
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

    protected void btnExcel_Click(object sender, EventArgs e)
    {
        string attachment = "attachment; filename=Managercallavgdetails.xls";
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
    protected void gettotal()
    {
        int rowscnt = GrdFixation.Rows.Count;
        if (rowscnt > 0)
        {
            rowscnt = rowscnt - 1;
            GrdFixation.Rows[rowscnt].Cells[0].Text = "Total";
            GrdFixation.Rows[rowscnt].Cells[0].ColumnSpan =2;
            GrdFixation.Rows[rowscnt].Cells[0].VerticalAlign = VerticalAlign.Middle;
            GrdFixation.Rows[rowscnt].Cells[0].HorizontalAlign = HorizontalAlign.Center;
            GrdFixation.Rows[rowscnt].Cells[1].Visible = false;
            GrdFixation.Rows[rowscnt].Cells[2].Visible = false;
      
            int ccnt = 2;
            int jk = 0;
            rowtot = 0;
            for (int i = 0; i < dsDes.Tables[0].Rows.Count; i++)
            {
                jk = jk + 1;
                ccnt = ccnt + 1;
                if (arrtot[jk].ToString() != "" && arrtot[jk].ToString() != "-" && arrtot[jk].ToString() != "&nbsp;")
                {
                    GrdFixation.Rows[rowscnt].Cells[ccnt].Text = Math.Round(Convert.ToDouble(arrtot[jk]), 2).ToString();
                    rowtot = rowtot+ Convert.ToDouble(arrtot[jk]);
                }
            }
            ccnt = ccnt + 1;
            GrdFixation.Rows[rowscnt].Cells[ccnt].Text = rowtot.ToString();
            ccnt = ccnt + 1;
            GrdFixation.Rows[rowscnt].Cells[ccnt].Text = tot_adv_credit.ToString();
            ccnt = ccnt + 1;
            GrdFixation.Rows[rowscnt].Cells[ccnt].Text = tot_credit_to_be_provided.ToString();
            ccnt = ccnt + 1;
            GrdFixation.Rows[rowscnt].Cells[ccnt].Text = tot_credit_balance.ToString();

        }
    }
    protected void GrdFixation_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.Header)
        {
            //
            #region Object
            //Creating a gridview object            
            GridView objGridView = (GridView)sender;


            //Creating a gridview row object
            GridViewRow objgridviewrow = new GridViewRow(1, 0, DataControlRowType.Header, DataControlRowState.Insert);
            TableCell objtablecell = new TableCell();
            TableCell objtablecell2 = new TableCell();
            #endregion
            //
            #region Merge cells


            AddMergedCells(objgridviewrow, objtablecell, 0, "S.No", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Doctor Name", "#0097AC", true);
            
            if (dsDes.Tables[0].Rows.Count > 0)
            {
                for (int i = 0; i < dsDes.Tables[0].Rows.Count; i++)
                {
                    AddMergedCells(objgridviewrow, objtablecell, 1, dsDes.Tables[0].Rows[i]["Product_Detail_Name"].ToString(), "#0097AC", true);
                }
            }
            AddMergedCells(objgridviewrow, objtablecell, 0, "Credits SUM", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Advance Credits", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Credits to be Provided", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Credits Balance", "#0097AC", true);
            objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);
            

            #endregion
            //
        }
    }
    protected void AddMergedCells(GridViewRow objgridviewrow, TableCell objtablecell, int colspan, string celltext, string backcolor, bool bRowspan)
    {
        objtablecell = new TableCell();
        objtablecell.Text = celltext;
        objtablecell.ColumnSpan = colspan;
        if ((colspan == 0) && bRowspan)
        {
            //objtablecell.RowSpan = 2;
        }
        objtablecell.Style.Add("background-color", backcolor);
        objtablecell.Style.Add("border-color", "black");
        objtablecell.Style.Add("color", "white");
        objtablecell.HorizontalAlign = HorizontalAlign.Center;
        objgridviewrow.Cells.Add(objtablecell);
    }

    protected void GrdFixation_RowDataBound(object sender, GridViewRowEventArgs e)
    {

        int indx = e.Row.RowIndex;
        e.Row.Cells[1].Visible = false;
        //e.Row.Cells[3].Visible = false;

        if (e.Row.RowType == DataControlRowType.Header)
        {

        }

        //if (indx>=0)
        if (e.Row.RowType == DataControlRowType.DataRow)
        { 
            int k = 3;
            rowtot = 0;
            if (dsDes.Tables[0].Rows.Count > 0)
            {
                int jk = 0;
                for (int i = 0; i < dsDes.Tables[0].Rows.Count; i++)
                {
                    HyperLink myLink = new HyperLink();
                    jk = jk + 1;
    if (e.Row.Cells[k].Text != "" && e.Row.Cells[k].Text != "&nbsp;" && e.Row.Cells[k].Text != "-")
    {
        arrtot[jk] = Convert.ToDouble(arrtot[jk]) + Convert.ToDouble(e.Row.Cells[k].Text.ToString());
        rowtot= rowtot+ Convert.ToDouble(e.Row.Cells[k].Text.ToString());
    }

                 
                    k = k + 1;
                }
            }
            e.Row.Cells[k].Text = rowtot.ToString();
            k = k + 1;
            adv_credit = 0;
            string filter = "ListedDrCode = '" + e.Row.Cells[1].Text.ToString() + "'";
            DataRow[] rw_stat = dtCredits.Select(filter);
            if (rw_stat.Count() > 0)
            {
                if (rw_stat[0][1] != null && rw_stat[0][1].ToString() != "" && rw_stat[0][1].ToString() != "&nbsp;")
                {
                    adv_credit = Convert.ToDouble(rw_stat[0][1].ToString());
                    tot_adv_credit = tot_adv_credit + Convert.ToDouble(adv_credit);
                }
            }
            e.Row.Cells[k].Text = adv_credit.ToString();
            k = k + 1;
            credit_to_be_provided = 0;
            if (Convert.ToDouble(rowtot)>=Convert.ToDouble(adv_credit))
            {
                credit_to_be_provided = Convert.ToDouble(rowtot)-Convert.ToDouble(adv_credit);
                tot_credit_to_be_provided = tot_credit_to_be_provided + Convert.ToDouble(credit_to_be_provided);
            }
            e.Row.Cells[k].Text = credit_to_be_provided.ToString();

            k = k + 1;
            credit_balance = 0;
            if (Convert.ToDouble(rowtot) < Convert.ToDouble(adv_credit))
            {
                credit_balance = Convert.ToDouble(adv_credit) - Convert.ToDouble(rowtot);
                tot_credit_balance = tot_credit_balance + Convert.ToDouble(credit_balance);
            }
            e.Row.Cells[k].Text = credit_balance.ToString();
        }
        e.Row.Cells[0].Wrap = false;
        e.Row.Cells[1].Wrap = false;
        e.Row.Cells[2].Wrap = false;
    }

}