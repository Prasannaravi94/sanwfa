using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Drawing.Imaging;

public partial class MasterFiles_AnalysisReports_CallMonitor_CIP : System.Web.UI.Page
{
    string sMode = string.Empty;
    string sf_code = string.Empty;
    string FMonth = string.Empty;
    string FYear = string.Empty;
    string TMonth = string.Empty;
    string TYear = string.Empty;
    string div_code = string.Empty;
    string strFieledForceName = string.Empty;
    DataSet dsCIP = new DataSet();
    string sf_name = string.Empty;
    string sf_hq = string.Empty;
    string sf_desig = string.Empty;
    string sCurrentDate = string.Empty;
    string tot_met = string.Empty;
    string doc_calls = string.Empty;
    int Missed_dr = 0;
    string tot_dcr_dr = string.Empty;
    string tot_flddoc_miss = string.Empty;
    DateTime dtCurrent;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            div_code = Session["div_code"].ToString();
            //sMode = Request.QueryString["cMode"].ToString();
            sf_code = Request.QueryString["sf_code"].ToString();
            FMonth = Request.QueryString["Frm_Month"].ToString();
            FYear = Request.QueryString["Frm_year"].ToString();

            strFieledForceName = Request.QueryString["sf_name"].ToString();

            SalesForce sf = new SalesForce();
            DataSet dssf = sf.getSfName(sf_code);
            if (dssf.Tables[0].Rows.Count > 0)
            sf_name = Convert.ToString(dssf.Tables[0].Rows[0].ItemArray.GetValue(0).ToString());
            sf_desig = Convert.ToString(dssf.Tables[0].Rows[0].ItemArray.GetValue(2).ToString());
            sf_hq = Convert.ToString(dssf.Tables[0].Rows[0].ItemArray.GetValue(3).ToString());

            string strFrmMonth = sf.getMonthName(FMonth.Trim());
            string strToMonth = sf.getMonthName(TMonth.Trim());
            lblHead.Text = lblHead.Text + strFrmMonth + "<span style='font-weight: bold;color:Black;'> " + " ( " + sf_name + " - " + sf_desig + " - " + sf_hq + " )" + "</span>";
           
            if (Convert.ToInt16(FMonth) == 12)
            {
                sCurrentDate = "01-01-" + (Convert.ToInt16(FYear) + 1);
            }
            else
            {
                sCurrentDate = (Convert.ToInt16(FMonth) + 1) + "-01-" + Convert.ToInt16(FYear);
            }
            dtCurrent = Convert.ToDateTime(sCurrentDate);
           FillDoctor();
           fillsummary();
           fillvisit();
        }
    }
    private void FillDoctor()
    {
      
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
        CIP cip = new CIP();

        dsCIP = cip.Missed_Cal_Monitor_CIP(div_code, sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear));


        if (dsCIP.Tables[1].Rows.Count > 0)
        {
            dtcip.DataSource = dsCIP.Tables[1];
            dtcip.DataBind();
        }
       
    }

    private void fillsummary()
    {

        CIP lstcip = new CIP();
        dsCIP = lstcip.getsummary(div_code,sf_code,Convert.ToInt16(FMonth) , Convert.ToInt16(FYear) ,dtCurrent);
        if(dsCIP.Tables[0].Rows.Count>0)
        {
            grdcallcip.DataSource = dsCIP;
            grdcallcip.DataBind();
        }
       
       
    }
    private void fillvisit()
    {
        CIP lstcip = new CIP();
        dsCIP = lstcip.getvisit(div_code, sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear));
        if (dsCIP.Tables[0].Rows.Count > 0)
        {
            grdvist.DataSource = dsCIP;
            grdvist.DataBind();
        }
       
    }
}