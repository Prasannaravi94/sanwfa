using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;

public partial class MasterFiles_AnalysisReports_MissedCipList : System.Web.UI.Page
{

    DataSet dsCip = null;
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
    DataSet dsDoctor = null;
    DataSet dsListedDR = null;
    DataSet dsOneVisit = null;
    DataSet dsTwoVisit = null;
    DataSet dsThreeVisit = null;
    DataSet dsmore = null;
    DataSet dsDoc = null;
   
    string TMonth = string.Empty;
    string TYear = string.Empty;
   
    string sCmd = string.Empty;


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
            
            FillCIP();
            FillOneVisit();
            FillTwoVisit();
            FillThreeVisit();
            FillMoreVisit();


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
    protected void ddlSrch_SelectedIndexChanged(object sender, EventArgs e)
    {
        search = Convert.ToInt32(ddlSrch.SelectedValue);
        txtsearch.Text = string.Empty;
        grdCip.PageIndex = 0;

       
        if (search == 1)
        {
            txtsearch.Visible = false;
            ddlSrc2.Visible = false;
            Btnsrc.Visible = false;
            FillCIP();

        }
        if (search == 2)
        {
            FillDesignation();
        }
        else
        {
            txtsearch.Visible = false;
            ddlSrc2.Visible = true;
            Btnsrc.Visible = true;
        }
        if (search == 3)
        {
            FillQualification();
        }
        else
        {
            txtsearch.Visible = false;
            ddlSrc2.Visible = true;
            Btnsrc.Visible = true;
        }
        if (search == 4)
        {
            FillClass();
        }
        else
        {
            txtsearch.Visible = false;
            ddlSrc2.Visible = true;
            Btnsrc.Visible = true;
        }
        if (search == 5)
        {
            FillDepartment();
        }
        else
        {
            txtsearch.Visible = false;
            ddlSrc2.Visible = true;
            Btnsrc.Visible = true;
        }
       
    }
    private void FillDesignation()
    {
        CIP lslcip = new CIP();
        dsCip = lslcip.FetchDesignation(sf_code);
        if (dsCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "name";
            ddlSrc2.DataValueField = "id";
            ddlSrc2.DataSource = dsCip;
            ddlSrc2.DataBind();
        }

    }
    private void FillDepartment()
    {
        CIP lslcip = new CIP();
        dsCip = lslcip.FetchDepartment(sf_code);
        if (dsCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "Cip_Department_Name";
            ddlSrc2.DataValueField = "Cip_Department_Code";
            ddlSrc2.DataSource = dsCip;
            ddlSrc2.DataBind();
        }

    }
    private void FillQualification()
    {
        CIP lslcip = new CIP();
        dsCip = lslcip.FetchQualification(sf_code);
        if (dsCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "name";
            ddlSrc2.DataValueField = "id";
            ddlSrc2.DataSource = dsCip;
            ddlSrc2.DataBind();
        }

    }
    private void FillClass()
    {
        CIP lslcip = new CIP();
        dsCip = lslcip.FetchClass(sf_code);
        if (dsCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "Doc_ClsName";
            ddlSrc2.DataValueField = "Doc_ClsCode";
            ddlSrc2.DataSource = dsCip;
            ddlSrc2.DataBind();
        }

    }
    private void FillCIP()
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
        CIP dc = new CIP();
        if (vMode != "")
        {
            // dsDoctor = dc.Missed_Doc(div_code, sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear), dtCurrent, sMode, vMode);
        }
        else
        {
            dsCip = dc.Missed_List_MRcip(div_code, sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear), dtCurrent);
           
        }

        lblmisCnt.Text = "(" + cnt + ")";
        if (dsCip.Tables[0].Rows.Count > 0)
        {
            grdCip.Visible = true;
            grdCip.DataSource = dsCip;
            grdCip.DataBind();
        }
        else
        {
            grdCip.DataSource = dsCip;
            grdCip.DataBind();

        }

    }
    protected void Btnsrc_Click(object sender, EventArgs e)
    {
        Session["GetcmdArgChar"] = string.Empty;
        grdCip.PageIndex = 0;
        Search();
        FillOneVisit();
        FillTwoVisit();
        FillThreeVisit();
        FillMoreVisit();
    }
    protected void grdCip_RowDataBound(object sender, GridViewRowEventArgs e)
    {
       
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lbldrcode = (Label)e.Row.FindControl("lblDRCode");
            Label lblvisit = (Label)e.Row.FindControl("lblVisit");
            string sActive_date = string.Empty;
            DCR dcrdr = new DCR();
            dsdate = dcrdr.getPrevious_VisitCip(sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear), lbldrcode.Text);
            if (dsdate.Tables[0].Rows.Count > 0)
                
                lblvisit.Text = "" + dsdate.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();


            if (lblvisit.Text == "")
            {
                lblvisit.Text = " - ";
            }
        }
    }

    private void FillOneVisit()
    {
        DCR dc = new DCR();
        dsOneVisit = dc.visit_cip_cnt_1(sf_code, div_code, Convert.ToInt32(FMonth), Convert.ToInt32(FYear));
        if (dsOneVisit.Tables[0].Rows.Count > 0)
            lbloneCnt.Text = " (" + dsOneVisit.Tables[0].Rows[0].ItemArray.GetValue(0).ToString() + ")";
        dsOneVisit = dc.One_Visit_CIP(sf_code, div_code, Convert.ToInt32(FMonth), Convert.ToInt32(FYear));
        if (dsOneVisit.Tables[0].Rows.Count > 0)
        {
            grdOneVisit.Visible = true;
            grdOneVisit.DataSource = dsOneVisit;
            grdOneVisit.DataBind();
        }
        else
        {
            grdOneVisit.DataSource = dsOneVisit;
            grdOneVisit.DataBind();

        }
    }
    private void FillTwoVisit()
    {
        DCR dc = new DCR();
        dsTwoVisit = dc.visit_cip_cnt_2(sf_code, div_code, Convert.ToInt32(FMonth), Convert.ToInt32(FYear));
        if (dsTwoVisit.Tables[0].Rows.Count > 0)
            lbltwoCnt.Text = " (" + dsTwoVisit.Tables[0].Rows[0].ItemArray.GetValue(0).ToString() + ")";
        dsTwoVisit = dc.Two_Visit_CIP(sf_code, div_code, Convert.ToInt32(FMonth), Convert.ToInt32(FYear));
        if (dsTwoVisit.Tables[0].Rows.Count > 0)
        {
            grdTwoVisit.Visible = true;
            grdTwoVisit.DataSource = dsTwoVisit;
            grdTwoVisit.DataBind();
        }
        else
        {
            grdTwoVisit.DataSource = dsTwoVisit;
            grdTwoVisit.DataBind();
        }
    }
    private void FillThreeVisit()
    {
        DCR dc = new DCR();
        dsThreeVisit = dc.visit_cip_cnt_3(sf_code, div_code, Convert.ToInt32(FMonth), Convert.ToInt32(FYear));
        if (dsThreeVisit.Tables[0].Rows.Count > 0)
            lblthreecnt.Text = " (" + dsThreeVisit.Tables[0].Rows[0].ItemArray.GetValue(0).ToString() + ")";

        dsThreeVisit = dc.Three_Visit_CIP(sf_code, div_code, Convert.ToInt32(FMonth), Convert.ToInt32(FYear));
        if (dsThreeVisit.Tables[0].Rows.Count > 0)
        {
            grdThreeVisit.Visible = true;
            grdThreeVisit.DataSource = dsThreeVisit;
            grdThreeVisit.DataBind();
        }
        else
        {
            grdThreeVisit.DataSource = dsThreeVisit;
            grdThreeVisit.DataBind();
        }
    }
    private void FillMoreVisit()
    {
        DCR dc = new DCR();
        dsmore = dc.visit_cip_cnt_more(sf_code, div_code, Convert.ToInt32(FMonth), Convert.ToInt32(FYear));
        if (dsmore.Tables[0].Rows.Count > 0)
            lblmoreCnt.Text = " (" + dsmore.Tables[0].Rows[0].ItemArray.GetValue(0).ToString() + ")";

        dsmore = dc.More_Visit_CIP(sf_code, div_code, Convert.ToInt32(FMonth), Convert.ToInt32(FYear));
        if (dsmore.Tables[0].Rows.Count > 0)
        {
            grdMoreVisit.Visible = true;
            grdMoreVisit.DataSource = dsmore;
            grdMoreVisit.DataBind();
        }
        else
        {
            grdMoreVisit.DataSource = dsmore;
            grdMoreVisit.DataBind();
        }
    }
    private void Search()
    {
        CIP lstcip = new CIP();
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
            FillCIP();
        }
        if (search == 2)
        {
            dsCip = lstcip.Missed_List_MR_Desig(div_code, sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear), dtCurrent, ddlSrc2.SelectedValue);
            if (dsCip.Tables[0].Rows.Count > 0)
            {
                grdCip.Visible = true;

                grdCip.DataSource = dsCip;
                grdCip.DataBind();
            }
            else
            {

                grdCip.DataSource = dsCip;
                grdCip.DataBind();
            }

        }
        if (search == 3)
        {

            dsCip = lstcip.Missed_List_MR_Qual(div_code, sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear), dtCurrent, ddlSrc2.SelectedValue);
            if (dsCip.Tables[0].Rows.Count > 0)
            {
                grdCip.Visible = true;
                grdCip.DataSource = dsCip;
                grdCip.DataBind();
            }
            else
            {
                grdCip.DataSource = dsCip;
                grdCip.DataBind();
            }

           
        }
        if (search == 4)
        {
            dsCip = lstcip.Missed_List_MR_class(div_code,sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear), dtCurrent,ddlSrc2.SelectedValue);
            if (dsCip.Tables[0].Rows.Count > 0)
            {
                grdCip.Visible = true;
                grdCip.DataSource = dsCip;
                grdCip.DataBind();
            }
            else
            {
                grdCip.DataSource = dsCip;
                grdCip.DataBind();
            }
           
        }
        if (search == 5)
        {
            dsCip = lstcip.Missed_List_MR_Depart(div_code, sf_code, Convert.ToInt16(FMonth), Convert.ToInt16(FYear), dtCurrent, ddlSrc2.SelectedValue);
            if (dsCip.Tables[0].Rows.Count > 0)
            {
                grdCip.Visible = true;
                grdCip.DataSource = dsCip;
                grdCip.DataBind();
            }
            else
            {
                grdCip.DataSource = dsCip;
                grdCip.DataBind();
            }
            
        }
       
    }
}