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

public partial class MIS_Reports_rptLeave_Card : System.Web.UI.Page
{
    DataSet dsProduct = null;
    DataSet dsDr = null;
    DataSet dsVisit = null;
    string sCmd = string.Empty;
    string div_code = string.Empty;
    string ProdBrdCode = string.Empty;
    string ProdCode = string.Empty;
    string ProdSaleUnit = string.Empty;
    string ProdName = string.Empty;
    string val = string.Empty;
    string search = string.Empty;
    string sf_code = string.Empty;
    string Year = string.Empty;
    string Month = string.Empty;
    string Prod_Name = string.Empty;
    string sf_name = string.Empty;
    string Prod = string.Empty;
    string sCurrentDate = string.Empty;
    string Sf_Code_multiple = string.Empty;
    string sReturn = string.Empty;
    int iCount = -1;
    string vac = string.Empty;
    string emp_code = string.Empty;
    string div_name = string.Empty;


    protected void Page_Load(object sender, EventArgs e)
    {


        div_code = Session["div_code"].ToString();
        sf_code = Request.QueryString["sfcode"];
        Year = Request.QueryString["FYear"];
        sf_name = Request.QueryString["sf_name"];
        vac = Request.QueryString["vac"];
        div_name = Session["div_name"].ToString();

        System.Globalization.DateTimeFormatInfo mfi = new System.Globalization.DateTimeFormatInfo();
        //string strMonthName = mfi.GetMonthName(Convert.ToInt16(Month)).ToString().Substring(0, 3);
        sf_name = sf_name.TrimStart(',');




        emp_code = sf_name.Split('-').Last();
        lbl_div.Text = div_name;

        if (vac == "1")
        {

            lblccp.Text = "LEAVE CARD - E FORM - " + "<span style='color:red'>" + Year + " ( Vacant )"+"</span>";
        }
        else
        {
            lblccp.Text = "LEAVE CARD - E FORM - " + "<span style='color:red'>" + Year + "</span>";
        }

        if (!Page.IsPostBack)
        {
          
            FillDr();

            if (plbal.Text == "")
            {

                plbal.Text = pl.Text;
            }

            if (slbal.Text == "")
            {
                slbal.Text = sl.Text;

            }

            if (clbal.Text == "")
            {
                clbal.Text = cl.Text;
            }
      
        }
    }

    private void FillDr()
    {
        TP_New dr = new TP_New();

        if (vac == "1")
        {
            dsDr = dr.Leave_Card_detail(sf_code, Year, vac, emp_code.Replace(" ",""));

            Label9.Visible = false;
            status.Visible = false;
            Label13.Visible = false;
            doc.Visible = false;

            if (dsDr.Tables[0].Rows.Count > 0)
            {
                empcode.Text = dsDr.Tables[0].Rows[0]["sf_emp_id"].ToString();
                name.Text = dsDr.Tables[0].Rows[0]["sf_name"].ToString();
                hq.Text = dsDr.Tables[0].Rows[0]["sf_hq"].ToString();
                desg.Text = dsDr.Tables[0].Rows[0]["sf_designation_short_name"].ToString();
              //  status.Text = dsDr.Tables[0].Rows[0]["user_status"].ToString();
                doj.Text = dsDr.Tables[0].Rows[0]["joining_date"].ToString();
                //doc.Text = dsDr.Tables[0].Rows[0]["confirm_date"].ToString();

                pl.Text = dsDr.Tables[0].Rows[0]["PL"].ToString();
                sl.Text = dsDr.Tables[0].Rows[0]["SL"].ToString();
                cl.Text = dsDr.Tables[0].Rows[0]["CL"].ToString();
            }

            dsDr = dr.Leave_card_Type(div_code, sf_code, Year, "PL", vac, emp_code.Replace(" ", ""));

            if (dsDr.Tables[0].Rows.Count > 0)
            {
                grdpl.Visible = true;
                grdpl.DataSource = dsDr;
                grdpl.DataBind();
            }
            else
            {
                grdpl.DataSource = dsDr;
                grdpl.DataBind();
            }

            dsDr = dr.Leave_card_Type(div_code, sf_code, Year, "SL", vac, emp_code.Replace(" ", ""));

            if (dsDr.Tables[0].Rows.Count > 0)
            {
                grdsl.Visible = true;
                grdsl.DataSource = dsDr;
                grdsl.DataBind();
            }
            else
            {
                grdsl.DataSource = dsDr;
                grdsl.DataBind();
            }


            dsDr = dr.Leave_card_Type(div_code, sf_code, Year, "CL", vac, emp_code.Replace(" ", ""));

            if (dsDr.Tables[0].Rows.Count > 0)
            {
                grdcl.Visible = true;
                grdcl.DataSource = dsDr;
                grdcl.DataBind();
            }
            else
            {
                grdcl.DataSource = dsDr;
                grdcl.DataBind();
            }

        }
        else
        {


            dsDr = dr.Leave_Card_detail(sf_code, Year,vac,"");

            if (dsDr.Tables[0].Rows.Count > 0)
            {
                empcode.Text = dsDr.Tables[0].Rows[0]["sf_emp_id"].ToString();
                name.Text = dsDr.Tables[0].Rows[0]["sf_name"].ToString();
                hq.Text = dsDr.Tables[0].Rows[0]["sf_hq"].ToString();
                desg.Text = dsDr.Tables[0].Rows[0]["sf_designation_short_name"].ToString();
                status.Text = dsDr.Tables[0].Rows[0]["user_status"].ToString();
                doj.Text = dsDr.Tables[0].Rows[0]["Sf_Joining_Date"].ToString();
                doc.Text = dsDr.Tables[0].Rows[0]["confirm_date"].ToString();

                pl.Text = dsDr.Tables[0].Rows[0]["PL"].ToString();
                sl.Text = dsDr.Tables[0].Rows[0]["SL"].ToString();
                cl.Text = dsDr.Tables[0].Rows[0]["CL"].ToString();
            }



            dsDr = dr.Leave_card_Type(div_code, sf_code, Year, "PL",vac,"");

            if (dsDr.Tables[0].Rows.Count > 0)
            {
                grdpl.Visible = true;
                grdpl.DataSource = dsDr;
                grdpl.DataBind();
            }
            else
            {
                grdpl.DataSource = dsDr;
                grdpl.DataBind();
            }

            dsDr = dr.Leave_card_Type(div_code, sf_code, Year, "SL",vac,"");

            if (dsDr.Tables[0].Rows.Count > 0)
            {
                grdsl.Visible = true;
                grdsl.DataSource = dsDr;
                grdsl.DataBind();
            }
            else
            {
                grdsl.DataSource = dsDr;
                grdsl.DataBind();
            }


            dsDr = dr.Leave_card_Type(div_code, sf_code, Year, "CL",vac,"");

            if (dsDr.Tables[0].Rows.Count > 0)
            {
                grdcl.Visible = true;
                grdcl.DataSource = dsDr;
                grdcl.DataBind();
            }
            else
            {
                grdcl.DataSource = dsDr;
                grdcl.DataBind();
            }
        }
        


       

    }

    protected void btnClose_Click(object sender, EventArgs e)
    {

    }
    int tot_pl = 0;
    int tot_sl = 0;
    int tot_cl = 0;
    protected void grdpl_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        

        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblNo_of_Days = (Label)e.Row.FindControl("lblNo_of_Days");

            tot_pl += Convert.ToInt32(lblNo_of_Days.Text);
        }

        if (e.Row.RowType == DataControlRowType.Footer)
        {
            e.Row.Cells[3].Text = "Total";
            e.Row.Cells[3].Font.Bold = true;
            e.Row.Cells[3].ForeColor = System.Drawing.Color.Red;
            e.Row.Cells[4].Text = tot_pl.ToString();
            e.Row.Cells[4].Font.Bold = true;
            e.Row.Cells[4].ForeColor = System.Drawing.Color.Red;

            int pl_bal =(Convert.ToInt32(pl.Text) - tot_pl);
            plbal.Text = pl_bal.ToString();

          
            

        }

    }
    protected void grdsl_RowDataBound(object sender, GridViewRowEventArgs e)
    {


        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblNo_of_Days = (Label)e.Row.FindControl("lblNo_of_Days");

            tot_sl += Convert.ToInt32(lblNo_of_Days.Text);
        }

        if (e.Row.RowType == DataControlRowType.Footer)
        {
            e.Row.Cells[3].Text = "Total";
            e.Row.Cells[3].Font.Bold = true;
            e.Row.Cells[3].ForeColor = System.Drawing.Color.Red;
            e.Row.Cells[4].Text = tot_sl.ToString();
            e.Row.Cells[4].Font.Bold = true;
            e.Row.Cells[4].ForeColor = System.Drawing.Color.Red;

            if (sl.Text == "")
            {
                sl.Text = "0";
            }

            int sl_bal = (Convert.ToInt32(sl.Text) - tot_sl);
            slbal.Text = sl_bal.ToString();

        }

    }

    protected void grdcl_RowDataBound(object sender, GridViewRowEventArgs e)
    {


        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblNo_of_Days = (Label)e.Row.FindControl("lblNo_of_Days");

            tot_cl += Convert.ToInt32(lblNo_of_Days.Text);
        }

        if (e.Row.RowType == DataControlRowType.Footer)
        {
            e.Row.Cells[3].Text = "Total";
            e.Row.Cells[3].Font.Bold = true;
            e.Row.Cells[3].ForeColor = System.Drawing.Color.Red;
            e.Row.Cells[4].Text = tot_cl.ToString();
            e.Row.Cells[4].Font.Bold = true;
            e.Row.Cells[4].ForeColor = System.Drawing.Color.Red;


            if (cl.Text != "")
            {
                int cl_bal = (Convert.ToInt32(cl.Text) - tot_cl);

                clbal.Text = cl_bal.ToString();
            }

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

    //public static void PrintWebControl(Control ControlToPrint)
    //{
    //    StringWriter stringWrite = new StringWriter();
    //    System.Web.UI.HtmlTextWriter htmlWrite = new System.Web.UI.HtmlTextWriter(stringWrite);
    //    if (ControlToPrint is WebControl)
    //    {
    //        Unit w = new Unit(100, UnitType.Percentage);
    //        ((WebControl)ControlToPrint).Width = w;
    //    }
    //    Page pg = new Page();
    //    pg.EnableEventValidation = false;
    //    HtmlForm frm = new HtmlForm();
    //    pg.Controls.Add(frm);
    //    frm.Attributes.Add("runat", "server");
    //    frm.Controls.Add(ControlToPrint);
    //    pg.DesignerInitialize();
    //    pg.RenderControl(htmlWrite);
    //    string strHTML = stringWrite.ToString();
    //    HttpContext.Current.Response.Clear();
    //    HttpContext.Current.Response.Write(strHTML);
    //    HttpContext.Current.Response.Write("<script>window.print();</script>");
    //    HttpContext.Current.Response.End();

    //}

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
        HttpContext.Current.Response.Write("<link rel=stylesheet type=text/css href=../css/Report.css />");
        HttpContext.Current.Response.Write("<link rel=stylesheet type=text/css href=../css/Report.css />");
        HttpContext.Current.Response.Write("<link rel=stylesheet type=text/css href=../css/Report.css />");
        HttpContext.Current.Response.Write("<link rel=stylesheet type=text/css href=../css/Report.css />");
        HttpContext.Current.Response.Write(strHTML);
        HttpContext.Current.Response.Write("<script>window.print();</script>");
        HttpContext.Current.Response.End();
    }

}