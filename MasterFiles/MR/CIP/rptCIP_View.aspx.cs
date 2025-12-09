using System;
using System.Collections.Generic;
using System.Web.UI.HtmlControls;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Windows;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.WebControls;
using Bus_EReport;
using System.Data;
using System.IO;//stringWriter
using iTextSharp.text.pdf;
using iTextSharp.text.html;
using iTextSharp.text;//document
using System.Web.UI.DataVisualization.Charting;
using System.Net;
using System.Text;
using iTextSharp.text.html.simpleparser;

public partial class MasterFiles_MR_CIP_rptCIP_View : System.Web.UI.Page
{

    DataSet dsCIP = null;
    string sf_code = string.Empty;
    string terr_code=string.Empty;
    string terr_Name = string.Empty;
    string cls_code=string.Empty;
    string cls_name = string.Empty;
    string type=string.Empty;
    string sf_type = string.Empty;
    string div_code = string.Empty;
    DataSet dsTerritory = null;
    
    protected void Page_Load(object sender, EventArgs e)
    {

        sf_code = Session["sf_code"].ToString();
        //div_code = Session["div_code"].ToString();
        sf_type = Session["sf_type"].ToString();
        if (sf_type == "3")
        {
            div_code = Session["div_code"].ToString();
        }
        else
        {
            div_code = Session["div_code"].ToString();

        }
        if (div_code.Contains(','))
        {
            div_code = div_code.Remove(div_code.Length - 1);
        }

        if (Request.QueryString["sf_code"] != null)
        {
            sf_code = Request.QueryString["sf_code"].ToString();
        }
        else
        {
            sf_code = "-1";
        }

        if (Request.QueryString["terr_code"] != null)
        {
            terr_code = Request.QueryString["terr_code"].ToString();
        }
        else
        {
            terr_code = "-1";
        }


        if (Request.QueryString["terr_Name"] != null)
            terr_Name = Request.QueryString["terr_Name"].ToString();

        if (Request.QueryString["cls_code"] != null)
        {
            cls_code = Request.QueryString["cls_code"].ToString();
        }
        else
        {
            cls_code = "-1";
        }

        if (Request.QueryString["cls_name"] != null)
            cls_name = Request.QueryString["cls_name"].ToString();

        type = Request.QueryString["type"].ToString();
        Session["div_code"] = Request.QueryString["div"].ToString();
        Territory terr = new Territory();
        dsTerritory = terr.getWorkAreaName(div_code);

        if ((type == "0") && (terr_code != "-1"))
        {
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                lblHead.Text = lblHead.Text + "(" + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString() + ":" + terr_Name + " / Class: " + cls_name + ")";
            }
        }
        else if ((type == "0") && (terr_code == "-1"))
        {
            lblHead.Text = lblHead.Text + "(Class: " + cls_name + ")";
        }
        else if ((type == "0") && (terr_code != "-1"))
        {
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                lblHead.Text = lblHead.Text + "(" + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString() + ":" + terr_Name + ")";
            }
        }
        else if ((type == "1") && (terr_code != "-1") )
        {
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                lblHead.Text = lblHead.Text + "(" + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString() + ":" + terr_Name + " / Qualification: " + cls_name + ")";
            }
        }
        else if ((type == "1") && (terr_code == "-1"))
        {
            lblHead.Text = lblHead.Text + "(Qualification: " + cls_name + ")";
        }
        else if ((type == "1") && (terr_code != "-1"))
        {
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                lblHead.Text = lblHead.Text + "(" + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString() + ":" + terr_Name + ")";
            }
        }
        else if ((type == "2") && (terr_code != "-1") )
        {
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                lblHead.Text = lblHead.Text + "(" + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString() + ":" + terr_Name + " / Department: " + cls_name + ")";
            }
        }
        else if ((type == "2") && (terr_code == "-1") )
        {
            lblHead.Text = lblHead.Text + "(Department: " + cls_name + ")";
        }
        else if ((type == "2") && (terr_code != "-1"))
        {
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                lblHead.Text = lblHead.Text + "(" + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString() + ":" + terr_Name + ")";
            }
        }
        else if ((type == "3") && (terr_code != "-1") )
        {
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                lblHead.Text = lblHead.Text + "(" + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString() + ":" + terr_Name + " / Designation: " + cls_name + ")";
            }
        }
        else if ((type == "3") && (terr_code == "-1") )
        {
            lblHead.Text = lblHead.Text + "(Designation: " + cls_name + ")";
        }
        else if ((type == "3") && (terr_code != "-1") )
        {
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                lblHead.Text = lblHead.Text + "(" + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString() + ":" + terr_Name + ")";
            }
        }
        else if ((type == "4") && (terr_code != "-1"))
        {
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                lblHead.Text = lblHead.Text + "(" + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString() + ":" + terr_Name + " / Category: " + cls_name + ")";
            }
        }
        else if ((type == "4") && (terr_code == "-1"))
        {
            lblHead.Text = lblHead.Text + "(Category: " + cls_name + ")";
        }
        else if ((type == "4") && (terr_code != "-1"))
        {
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                lblHead.Text = lblHead.Text + "(" + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString() + ":" + terr_Name + ")";
            }
        }

        else if ((type == "0"))
        {
            lblHead.Text = "View All Listed CIP Details";
        }

        Label1.Text = Session["sf_name"] + " - " + Session["Designation_Short_Name"] + " - " + Session["Sf_HQ"];
        if (Request.QueryString["mgr_code"] != null)
        {
            CIP LstCip = new CIP();
            if(div_code == "46")
            {
                dsCIP = LstCip.getCIPMgr_list_Apex(Request.QueryString["mgr_code"].ToString());
            }
            else
            {
                dsCIP = LstCip.getCIPMgr_list(Request.QueryString["mgr_code"].ToString());

            }
           

            if (dsCIP.Tables[0].Rows.Count > 0)
            {
                grdCip.Visible = true;
                grdCip.DataSource = dsCIP;
                grdCip.DataBind();
            }

        }
        else
        {

            CIP LstCip = new CIP();

            if (cls_name == "")
            {
                if(div_code == "46")
                {
                    dsCIP = LstCip.getcipZoomTotal_Apex(sf_code, terr_code, type);
                }
                else
                {
                    dsCIP = LstCip.getcipZoomTotal(sf_code, terr_code, type);
                }
                
                if (dsCIP.Tables[0].Rows.Count > 0)
                {
                    grdCip.Visible = true;
                    grdCip.DataSource = dsCIP;
                    grdCip.DataBind();
                }
                else
                {
                    grdCip.DataSource = dsCIP;
                    grdCip.DataBind();
                }
            }
            else
            {
                if(div_code == "46")
                {
                    dsCIP = LstCip.getcipZoom_Apex(sf_code, cls_code, terr_code, type);

                }
                else
                {
                    dsCIP = LstCip.getcipZoom(sf_code, cls_code, terr_code, type);
                }
                

                if (dsCIP.Tables[0].Rows.Count > 0)
                {
                    grdCip.Visible = true;
                    grdCip.DataSource = dsCIP;
                    grdCip.DataBind();
                }
                else
                {
                    grdCip.DataSource = dsCIP;
                    grdCip.DataBind();
                }
            }

        }
    }

  
   private void fillcip()
    {
        CIP LstCip = new CIP();


       
    }
   protected void grdCIP_RowDataBound(object sender, GridViewRowEventArgs e)
   {
       if (e.Row.RowType == DataControlRowType.Header)
       {
           Territory terr = new Territory();
           DataSet dsTerritory = new DataSet();
           dsTerritory = terr.getWorkAreaName(div_code);
           if (dsTerritory.Tables[0].Rows.Count > 0)
           {
               e.Row.Cells[7].Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();

           }
       }
   }
   private void FillSalesForce()
   {
       int tot_rows = 0;
       int tot_cols = 0;

       // Fetch the total columns for the table
       CIP Lstcip = new CIP();

       dsCIP = Lstcip.getCIP_Cls_terr(Session["div_code"].ToString());
       if (dsCIP.Tables[0].Rows.Count > 0)
       {
           tot_cols = dsCIP.Tables[0].Rows.Count;
           ViewState["dsClass"] = dsCIP;
       }


       CreateDynamicTable();
   }

   private void CreateDynamicTable()
   {
       dsCIP = (DataSet)ViewState["dsClass"];
       TableRow tr_catg = new TableRow();
       foreach (DataRow dataRow in dsCIP.Tables[0].Rows)
       {
           TableCell tc_catg_name = new TableCell();
           tc_catg_name.BorderStyle = BorderStyle.Solid;
           tc_catg_name.BorderWidth = 1;
           Literal lit_catg_name = new Literal();
           lit_catg_name.Text = "<center><b>" + dataRow["Doc_ClsName"].ToString() + "</b></center>";
           tc_catg_name.Controls.Add(lit_catg_name);
           tr_catg.Cells.Add(tc_catg_name);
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
        string attachment = "attachment; filename=Export.xls";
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
    protected void btnPDF_Click(object sender, EventArgs e)
    {
        string strFileName = "rptTPView";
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
        Document pdfDoc = new Document(PageSize.A4, 10f, 10f, 10f, 0f);
        iTextSharp.text.html.simpleparser.HTMLWorker htmlparser = new iTextSharp.text.html.simpleparser.HTMLWorker(pdfDoc);

        PdfWriter.GetInstance(pdfDoc, Response.OutputStream);
        pdfDoc.Open();
        htmlparser.Parse(sr);
        pdfDoc.Close();
        Response.Write(pdfDoc);
        Response.End();
    }
}