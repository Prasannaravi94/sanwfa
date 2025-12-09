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

public partial class MasterFiles_AnalysisReports_MissedVisitHospitalCIP_List : System.Web.UI.Page
{

    DataSet dsHos = null;
    DataSet dsTerritory = null;
    DataSet dsdate = null;
    int search = 0;
    string FMonth = string.Empty;
    string FYear = string.Empty;
    string sf_code = string.Empty;
    string div_code = string.Empty;
    string vMode = string.Empty;
    string cnt = string.Empty;
    string sMode = string.Empty;
    string sf_name = string.Empty;
    string sf_desig = string.Empty;
    string sf_hq = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sf_code = Request.QueryString["sfcode"].ToString();
        vMode = Request.QueryString["vMode"].ToString();
        cnt = Request.QueryString["cnt"].ToString();
        sMode = Request.QueryString["cMode"].ToString();
        FMonth = Request.QueryString["FMonth"].ToString();
        FYear = Request.QueryString["FYear"].ToString();
        if (!Page.IsPostBack)
        {
            SalesForce sf = new SalesForce();
            DataSet dssf = sf.getSfName(sf_code);
            if (dssf.Tables[0].Rows.Count > 0)
                sf_name = Convert.ToString(dssf.Tables[0].Rows[0].ItemArray.GetValue(0).ToString());
            sf_desig = Convert.ToString(dssf.Tables[0].Rows[0].ItemArray.GetValue(2).ToString());
            sf_hq = Convert.ToString(dssf.Tables[0].Rows[0].ItemArray.GetValue(3).ToString());

            string sMonth = getMonthName(Convert.ToInt16(FMonth)) + " " + FYear.ToString();

            if (!Page.IsPostBack)
            {

                lblHead.Text = lblHead.Text + sMonth + "<span style='font-weight: bold;color:Black;'> " + " ( " + sf_name + " - " + sf_desig + " - " + sf_hq + " )" + "</span>";
            }

            FillHospital();
            FillHospitalVisit();


        }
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
    private void FillHospital()
    {
        DateTime dtCurrent;
        string sCurrentDate = string.Empty;

        if (Convert.ToInt16(FMonth) == 12)
        {
            sCurrentDate = "01-01-" + (Convert.ToInt16(FYear) + 1);
        }
        else
        {
            sCurrentDate = (Convert.ToInt16(FMonth) + 1) + "-01-" + Convert.ToInt16(FYear);
        }

        dtCurrent = Convert.ToDateTime(sCurrentDate);
        Hospital hos = new Hospital();
        if (vMode != "")
        {
            
        }
        else
        {
            dsHos = hos.Missed_HospitalCIP_List(div_code, sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear) );
           
        }

        lblmisCnt.Text = "(" + cnt + ")";
        if (dsHos.Tables[0].Rows.Count > 0)
        {
            grdHos.Visible = true;
            grdHos.DataSource = dsHos;
            grdHos.DataBind();
        }
        else
        {
            grdHos.DataSource = dsHos;
            grdHos.DataBind();

        }

    }
    private void FillHospitalVisit()
    {
        DateTime dtCurrent;
        string sCurrentDate = string.Empty;

        if (Convert.ToInt16(FMonth) == 12)
        {
            sCurrentDate = "01-01-" + (Convert.ToInt16(FYear) + 1);
        }
        else
        {
            sCurrentDate = (Convert.ToInt16(FMonth) + 1) + "-01-" + Convert.ToInt16(FYear);
        }

        dtCurrent = Convert.ToDateTime(sCurrentDate);
        Hospital hos = new Hospital();
        if (vMode != "")
        {

        }
        else
        {
            dsHos = hos.Missed_HospitalCIP_Visitlist(div_code, sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear));

        }

        lblmisCnt.Text = "(" + cnt + ")";
        if (dsHos.Tables[0].Rows.Count > 0)
        {
            grdOneVisit.Visible = true;
            grdOneVisit.DataSource = dsHos;
            grdOneVisit.DataBind();
        }
        else
        {
            grdOneVisit.DataSource = dsHos;
            grdOneVisit.DataBind();

        }
    }
    protected void Btnsrc_Click(object sender, EventArgs e)
    {
        Session["GetcmdArgChar"] = string.Empty;
        //grdCip.PageIndex = 0;
        //Search();
    }
    private void Search()
    {
        Hospital lsthos = new Hospital();
        search = Convert.ToInt32(ddlSrch.SelectedValue);
        DateTime dtCurrent;
        string sCurrentDate = string.Empty;

        if (Convert.ToInt16(FMonth) == 12)
        {
            sCurrentDate = "01-01-" + (Convert.ToInt16(FYear) + 1);
        }
        else
        {
            sCurrentDate = (Convert.ToInt16(FMonth) + 1) + "-01-" + Convert.ToInt16(FYear);
        }

        dtCurrent = Convert.ToDateTime(sCurrentDate);
        if (search == 1)
        {
            FillHospital();
        }
        if (search == 2)
        {
            dsHos = lsthos.Missed_List_MR_Hospitalname(div_code, sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear), dtCurrent, txtsearch.Text);
            if (dsHos.Tables[0].Rows.Count > 0)
            {
                grdHos.Visible = true;

                grdHos.DataSource = dsHos;
                grdHos.DataBind();
            }
            else
            {
                grdHos.DataSource = dsHos;
                grdHos.DataBind();
            }

        }
        if (search == 3)
        {

            dsHos = lsthos.Missed_HospitalCIP_List(div_code, sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear));
            if (dsHos.Tables[0].Rows.Count > 0)
            {
                grdHos.Visible = true;
                grdHos.DataSource = dsHos;
                grdHos.DataBind();
            }
            else
            {
                grdHos.DataSource = dsHos;
                grdHos.DataBind();
            }
        }
    }
    protected void ddlSrch_SelectedIndexChanged(object sender, EventArgs e)
    {
        search = Convert.ToInt32(ddlSrch.SelectedValue);
        txtsearch.Text = string.Empty;
        
        if (search == 2)
        {
            txtsearch.Visible = true;
            Btnsrc.Visible = true;
            ddlSrc2.Visible = false;

        }
        else
        {
            txtsearch.Visible = false;
            Btnsrc.Visible = true;
            ddlSrc2.Visible = true;

        }

        if (search == 1)
        {
            txtsearch.Visible = false;
            Btnsrc.Visible = false;
            ddlSrc2.Visible = false;
            FillHospital();
        }

        if (search == 3)
        {
            FillTerr();

        }

    }
    private void FillTerr()
    {
        Hospital hsp = new Hospital();
        dsHos = hsp.getTerritory(sf_code);
        if (dsHos.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "Territory_Name";
            ddlSrc2.DataValueField = "Territory_Code";
            ddlSrc2.DataSource = dsHos;
            ddlSrc2.DataBind();
        }

    }
    protected void grdHos_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            //Label lblhoscode = (Label)e.Row.FindControl("lblhosCode");
            //Label lblvisit = (Label)e.Row.FindControl("lblVisit");
            //string sActive_date = string.Empty;
            //Hospital dcrdr = new Hospital();
            //dsdate = dcrdr.getPrevious_VisitHos(sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear), lblhoscode.Text);
            //if (dsdate.Tables[0].Rows.Count > 0)

            //    lblvisit.Text = "" + dsdate.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();

            //if (lblvisit.Text == "")
            //{
            //    lblvisit.Text = " - ";
            //}
        }
    }
}