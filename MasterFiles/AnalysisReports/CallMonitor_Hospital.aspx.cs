using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;

public partial class MasterFiles_AnalysisReports_CallMonitor_Hospital : System.Web.UI.Page
{
    string sMode = string.Empty;
    string sf_code = string.Empty;
    string FMonth = string.Empty;
    string FYear = string.Empty;
    string TMonth = string.Empty;
    string TYear = string.Empty;
    string div_code = string.Empty;
    string strFieledForceName = string.Empty;
    DataSet dsHospital = new DataSet();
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

        //      string sMonth = getMonthName(Convert.ToInt16(FMonth)) + " " + FYear.ToString();
        string strFrmMonth = sf.getMonthName(FMonth.Trim());
        string strToMonth = sf.getMonthName(TMonth.Trim());
        lblHead.Text = lblHead.Text + strFrmMonth + "<span style='font-weight: bold;color:Black;'> " + " ( " + sf_name + " - " + sf_desig + " - " + sf_hq + " )" + "</span>";
        //  LblForceName.Text = "Field Force Name : " + strFieledForceName;

        if (Convert.ToInt16(FMonth) == 12)
        {
            sCurrentDate = "01-01-" + (Convert.ToInt16(FYear) + 1);
        }
        else
        {
            sCurrentDate = (Convert.ToInt16(FMonth) + 1) + "-01-" + Convert.ToInt16(FYear);
        }
        dtCurrent = Convert.ToDateTime(sCurrentDate);
        FillHospital();
        fillsummary();
        fillvisit();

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

        dsHospital = hos.Missed_Cal_Monitor_Hospital(div_code, sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear));
       

        if (dsHospital.Tables[1].Rows.Count > 0)
        {
          
            dtHos.DataSource = dsHospital.Tables[1];
            dtHos.DataBind();
        }
      
    }
    private void fillsummary()
    {

        Hospital lsthos = new Hospital();
        dsHospital = lsthos.getsummaryHos(div_code, sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear), dtCurrent);
        if (dsHospital.Tables[0].Rows.Count > 0)
        {
            grdcallhos.DataSource = dsHospital;
            grdcallhos.DataBind();
        }


    }
    private void fillvisit()
    {
        Hospital lsthos = new Hospital();
        dsHospital = lsthos.getvisitHos(div_code, sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear));
        if (dsHospital.Tables[0].Rows.Count > 0)
        {
            grdvist.DataSource = dsHospital;
            grdvist.DataBind();
        }

    }
}