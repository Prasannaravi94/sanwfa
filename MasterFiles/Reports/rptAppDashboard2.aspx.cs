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

public partial class MasterFiles_Reports_rptAppDashboard2 : System.Web.UI.Page
{

    DataSet dsProduct = null;
    DataSet dsDr = null;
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
    string MultiProd_Code = string.Empty;
    string tot_dr = string.Empty;
    int iCount = -1;
    DataSet dsDoc = null;
    string mode = string.Empty;
    string date = string.Empty;

    DateTime date2 = new DateTime();

    string date3 = string.Empty;
    DataSet dsCheck = null;
    string strQry = string.Empty;
    string previousCat = "";
    int firstRow = 0;
    DB_EReporting db_ER = new DB_EReporting();
    DataTable dtrowClr = null;

    protected void Page_Load(object sender, EventArgs e)
    {

        div_code = Session["div_code"].ToString();
        sf_code = Request.QueryString["sf_code"];
        date = Request.QueryString["strDate"];

        date2 =Convert.ToDateTime(date);
        date3 = date2.ToString("MM-dd-yyyy");
     


        if (!Page.IsPostBack)
        {
          
            FillApp();
            FillDr();
        }


    }

    private void FillDr()
    {
        int tot = 0;
        Doctor dr = new Doctor();

        //dsDr = dr.AppDashboard(div_code, sf_code, date3);
        strQry = "EXEC AppDashboard_Detail '" + div_code + "','" + sf_code + "','" + date3 + "'";
        dsDr = db_ER.Exec_DataSet(strQry);
        if (dsDr.Tables[0].Rows.Count > 0)
        {
           
            grdDr.Visible = true;
            grdDr.DataSource = dsDr;
            grdDr.DataBind();
        }
        else
        {
            grdDr.DataSource = dsDr;
            grdDr.DataBind();
        }
        //}
    }

    private void FillApp()
    {
      //  string date = datee.ToString("MM-dd-yyyy");
        strQry = "EXEC APPSDashboard_new_Detail '" + div_code + "','" + sf_code + "','" + date3 + "'";
        dsCheck = db_ER.Exec_DataSet(strQry);

        if (dsCheck.Tables[0].Rows.Count > 0)
        {
            dtrowClr = dsCheck.Tables[0].Copy();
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
    protected void btnClose_Click(object sender, EventArgs e)
    {

    }

    protected void grdDr_OnRowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.Footer)
        {
            //for (int i = 0; i < grdDr.Columns.Count - 1; i++)
            //{
            //    e.Row.Cells.RemoveAt(1);
            //}
            //e.Row.Cells[0].ColumnSpan = grdDr.Columns.Count;
            e.Row.Cells[7].Text = "Stop Area Location";
            e.Row.Cells[7].ForeColor = System.Drawing.Color.Red;
            e.Row.Cells[7].Attributes.Add("align", "center");

            //e.Row.Cells[9].Text = ViewState["closinglocation"].ToString() ;


            if (date3 == DateTime.Now.ToString("MM-dd-yyyy"))
            {
                    e.Row.Cells[9].Text = dtrowClr.Rows[0][10].ToString();
                
            }

            else
            {
                if (dtrowClr.Rows[0][10].ToString() != "" && dtrowClr.Rows[0][10].ToString() != null)
                {
                    e.Row.Cells[9].Text = dtrowClr.Rows[0][10].ToString();
                }
                else
                {
                    e.Row.Cells[9].Text = dtrowClr.Rows[0][9].ToString();
                }
            }

            e.Row.Cells[1].Text = dtrowClr.Rows[0][13].ToString();



            e.Row.Cells[9].Text = e.Row.Cells[9].Text.Replace("/", ",");

            e.Row.Cells[9].Text = "<span class='LatLng'> " + e.Row.Cells[9].Text + "</span>";

            e.Row.Cells[10].Text = "<span class='Dista'></span>";

            e.Row.Cells[11].Text = "<span class='CumKm'></span>";

            //lblfinalvalue.Text = "<span class='CumKm'></span>";

           // e.Row.Cells[10].Text = "<span class='LatLng'> " + e.Row.Cells[10].Text + "</span>";

           // <span class='stat"+DtDet.Type+"'>" + DtDet.DTRem+"</span>" : 

            //e.Row.Cells[9].Attributes["class"] = "LatLng";

          
           
                //.Row.Cells[i].Attributes.Add("align", "center");
        }
    }

    

}