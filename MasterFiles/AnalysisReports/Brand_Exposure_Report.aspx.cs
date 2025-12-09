using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using Bus_EReport;
using System.Drawing.Imaging;
using iTextSharp.text.pdf;
using iTextSharp.text.html;
using iTextSharp.text.html.simpleparser;
using iTextSharp.text.xml.simpleparser;
using iTextSharp.text.xml;
using iTextSharp.text.io;
using System.IO;
using System.Data.Sql;
using DBase_EReport;
using ClosedXML;

public partial class MasterFiles_AnalysisReports_Brand_Exposure_Report : System.Web.UI.Page
{


    DataSet dsSalesForce = null;
    DataSet dsDivision = null;
    DataSet dsdiv = null;
    DataTable dt = new DataTable();
    string div_code = string.Empty;
    string sf_code = string.Empty;
    string sf_type = string.Empty;
    DataSet dsSf = null;

    protected void Page_Load(object sender, EventArgs e)
    {

        sf_code = Session["sf_code"].ToString();
        if (!Page.IsPostBack)
        {
            if (Session["sf_type"].ToString() == "1")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MR_Menu c1 =
               (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

                FillMasterList();
                ddlFieldForce.SelectedValue = Session["sf_code"].ToString();
                ddlFieldForce.Enabled = false;
            }

            else if (Session["sf_type"].ToString() == "2")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MGR_Menu c1 =
               (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
                FillManagers();
                //FillColor();
                // FillMRManagers1();
                //  BindDate();
                FillMRManagers1();
            }
            else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                div_code = Session["div_code"].ToString();
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                UserControl_MenuUserControl c1 =
               (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

                FillColor();
                FillMRManagers();
            }
            BindDate();
        }
        else
        {
            if (Session["sf_type"].ToString() == "1")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MR_Menu c1 =
               (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

            }

            else if (Session["sf_type"].ToString() == "2")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MGR_Menu c1 =
               (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

            }
            else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                div_code = Session["div_code"].ToString();
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                UserControl_MenuUserControl c1 =
               (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

            }
        }
        FillColor();
    }
    private void FillMRManagers1()
    {
        SalesForce sf = new SalesForce();

        dsSalesForce = sf.SalesForceListMgrGet_MgrOnly(div_code, sf_code);
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();

            ddlSF.DataTextField = "des_color";
            ddlSF.DataValueField = "sf_code";
            ddlSF.DataSource = dsSalesForce;
            ddlSF.DataBind();
        }
        FillColor();


    }
    private void FillManagers()
    {
        SalesForce sf = new SalesForce();


        dsSalesForce = sf.Hierarchy_Team(div_code, "admin");


        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();

            ddlSF.DataTextField = "des_color";
            ddlSF.DataValueField = "sf_code";
            ddlSF.DataSource = dsSalesForce;
            ddlSF.DataBind();

        }
        FillColor();
    }

    private void FillColor()
    {
        int j = 0;


        foreach (ListItem ColorItems in ddlSF.Items)
        {
            //ddlFieldForce.Items[j].Selected = true;
            string bcolor = "#" + ColorItems.Text;
            ddlFieldForce.Items[j].Attributes.Add("style", "background-color:" + bcolor);

            j = j + 1;

        }
    }
    private void BindDate()
    {
        TourPlan tp = new TourPlan();
        DataSet dsTP = new DataSet();

        dsTP = tp.Get_TP_Edit_Year(div_code);
        if (dsTP.Tables[0].Rows.Count > 0)
        {
            for (int k = Convert.ToInt16(dsTP.Tables[0].Rows[0]["Year"]); k <= DateTime.Now.Year + 1; k++)
            {
               // ddlFrmYear.Items.Add(k.ToString());
                ddlToYear.Items.Add(k.ToString());
            }
            //ddlFrmYear.Text = DateTime.Now.Year.ToString();
            ddlToYear.Text = DateTime.Now.Year.ToString();

           // ddlFrmMonth.SelectedValue = DateTime.Now.Month.ToString();
            ddlToMonth.SelectedValue = DateTime.Now.Month.ToString();
        }
    }
    private void FillSalesForce()
    {

        SalesForce sf = new SalesForce();
        dsSalesForce = sf.SalesForceList_New_GetMr(div_code, sf_code);
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {

            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();
            ddlFieldForce.Items.Insert(0, new ListItem("--Select--", ""));
        }
    }
    //protected void ddlmode_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    if (ddlmode.SelectedValue == "0" || ddlmode.SelectedValue == "2")
    //    {
    //        //ddlToMonth.Visible = true;
    //        //ddlToYear.Visible = true;
    //        //lblToYear.Visible = true;
    //        lbltomon.Visible = true;
    //        txtToMonthYear.Visible = true;
    //        if (Session["sf_type"].ToString() == "2")
    //        {
    //            FillMRManagers1();
    //        }
    //        else if (Session["sf_type"].ToString() == "1")
    //        {
    //            FillMRManagers();
    //        }
    //        else
    //        {
    //            FillManagers();
    //        }
    //    }
    //    else
    //    {
    //        //ddlToMonth.Visible = false;
    //        // ddlToYear.Visible = false;
    //        //lblToYear.Visible = false;
    //        lbltomon.Visible = false;
    //        txtToMonthYear.Visible = false;
    //        FillSalesForce();

    //    }

    //}

    private void FillMasterList()
    {
        SalesForce sf = new SalesForce();
        //dsSalesForce = sf.SalesForceListMgrGet(div_code, sf_code);
        dsSalesForce = sf.AllFieldforce_MR_Novacant(div_code, sf_code);

        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();
            ddlFieldForce.Items.Insert(0, new ListItem("--Select--", ""));
            FillColor();
        }
    }



    private void FillMRManagers()
    {
        SalesForce sf = new SalesForce();

        DataSet DsAudit = sf.SF_Hierarchy(div_code, sf_code);
        if (DsAudit.Tables[0].Rows.Count > 0 || Session["sf_type"].ToString() == "1")
        {
            dsSalesForce = sf.SalesForceListMgrGet(div_code, sf_code);
            if (dsSalesForce.Tables[0].Rows.Count > 0)
            {
                ddlFieldForce.DataTextField = "sf_name";
                ddlFieldForce.DataValueField = "sf_code";
                ddlFieldForce.DataSource = dsSalesForce;
                ddlFieldForce.DataBind();

                ddlSF.DataTextField = "Desig_Color";
                ddlSF.DataValueField = "sf_code";
                ddlSF.DataSource = dsSalesForce;
                ddlSF.DataBind();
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

            ddlSF.DataTextField = "Des_Color";
            ddlSF.DataValueField = "sf_code";
            ddlSF.DataSource = dsTP;
            ddlSF.DataBind();
        }
        FillColor();
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {


        //    int days = DateTime.DaysInMonth(Convert.ToInt32(ddlToYear.SelectedItem.ToString()), Convert.ToInt32(ddlToMonth.SelectedValue.ToString()));

        //    //string FrmDate = ddlToMonth.SelectedValue.ToString() + "/" + "01/" + ddlToMonth.SelectedValue.ToString();
        //    //string ToDate = ddlToMonth.SelectedValue.ToString() + "/" + days + "/" + ddlToYear.SelectedValue.ToString();

        //    string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        //    SqlConnection con = new SqlConnection(strConn);
        //    con.Open();
        //    //SqlCommand cmd = new SqlCommand("BRAND_EXPOSURE_REPORT_New", con);
        //    //SqlCommand cmd = new SqlCommand("[BRAND_EXPOSURE_REPORT_New_dev]", con);
        //    //SqlCommand cmd = new SqlCommand("BRAND_EXPOSURE_REPORT_New_dev_SumTime", con);
        //    //SqlCommand cmd = new SqlCommand("BRAND_EXPOSURE_REPORT_New_dev_SumTime_test", con);//origin
        //    SqlCommand cmd = new SqlCommand("BRAND_EXPOSURE_REPORT_New_dev_SumTime_test_test", con);

        //    cmd.CommandType = CommandType.StoredProcedure;
        //    cmd.Parameters.AddWithValue("@Div_Code", div_code);
        //    cmd.Parameters.AddWithValue("@sf_code", ddlFieldForce.SelectedValue.Trim());
        //    cmd.Parameters.AddWithValue("@FrmDate", ddlToMonth.SelectedValue.ToString());
        //    cmd.Parameters.AddWithValue("@ToDate", ddlToYear.SelectedValue.ToString());


        //    cmd.CommandTimeout = 8000;
        //    SqlDataAdapter da = new SqlDataAdapter(cmd);

        //    DataSet ds = new DataSet();
        //    SalesForce sf = new SalesForce();
        //    da.Fill(ds);
        //    //    ds.Tables[0].Columns.Remove("Sampledate");
        //    //ds.Tables[0].Columns.Remove("sf_code");

        //    //dt = ds.Tables[0];
        //    con.Close();





        ////ClosedXML.Excel.XLWorkbook wbook = new ClosedXML.Excel.XLWorkbook();
        ////wbook.Worksheets.Add(dt, "tab1");
        ////// Prepare the response
        ////HttpResponse httpResponse = Response;
        ////httpResponse.Clear();
        ////httpResponse.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
        //////Provide you file name here
        ////httpResponse.AddHeader("content-disposition", "attachment;filename=\"BrandExposure.xlsx\"");

        ////// Flush the workbook to the Response.OutputStream
        ////using (MemoryStream memoryStream = new MemoryStream())
        ////{
        ////    wbook.SaveAs(memoryStream);
        ////    memoryStream.WriteTo(httpResponse.OutputStream);
        ////    memoryStream.Close();
        ////}

        ////httpResponse.End();
        //ClosedXML.Excel.XLWorkbook wbook = new ClosedXML.Excel.XLWorkbook();
        ////  wbook.Worksheets.Add(dt, "Chemist");

        //var ws = wbook.Worksheets.Add(ds.Tables[0], "Brand Exposure");

        //HttpResponse httpResponse = Response;
        //httpResponse.Clear();
        //httpResponse.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
        ////Provide you file name here
        //httpResponse.AddHeader("content-disposition", "attachment;filename=\"Brand-Exposure.xlsx\"");

        //// Flush the workbook to the Response.OutputStream
        //using (MemoryStream memoryStream = new MemoryStream())
        //{
        //    wbook.SaveAs(memoryStream);
        //    memoryStream.WriteTo(httpResponse.OutputStream);
        //    memoryStream.Close();
        //}
        //httpResponse.Flush();
        //HttpContext.Current.ApplicationInstance.CompleteRequest();
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        con.Open();
        //SqlCommand cmd = new SqlCommand("BRAND_EXPOSURE_REPORT_New_dev_SumTime_test_test", con);
       // SqlCommand cmd = new SqlCommand("BRAND_EXPOSURE_REPORT_New_dev_SumTime_test_test_level", con);
        SqlCommand cmd = new SqlCommand("BRAND_EXPOSURE_REPORT_New_dev_SumTime_test_test_level_", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Div_Code", div_code);cmd.CommandTimeout = 8000;
        cmd.Parameters.AddWithValue("@sf_code", ddlFieldForce.SelectedValue.Trim());SqlDataAdapter da = new SqlDataAdapter(cmd);
        cmd.Parameters.AddWithValue("@FrmDate", ddlToMonth.SelectedValue.ToString());
        cmd.Parameters.AddWithValue("@ToDate", ddlToYear.SelectedValue.ToString());DataSet ds = new DataSet();
        SalesForce sf = new SalesForce();
        da.Fill(ds);
        //ds.Tables[0].Columns.Remove("DOJ");
        dt = ds.Tables[0];
        con.Close();
        int countRow = dt.Rows.Count;
        int countCol = dt.Columns.Count;

        string attachment = "attachment; filename=Brand-Exposure.xls";
        Response.Charset = "";
        Response.Clear();
        Response.ClearContent();
        Response.AddHeader("content-disposition", attachment);
        Response.ContentType = "application/text";
        string tab = "";
        Response.Write("<table width = '100%' border='1'>");
        Response.Write("<tr>");
        foreach (DataColumn dc in dt.Columns)
        {
            Response.Write("<th style='background-color:lightblue'>");
            Response.Write(tab + dc.ColumnName);
            Response.Write("</th>");
        }
        Response.Write("</tr>");
        int i;
        foreach (DataRow dr in dt.Rows)
        {
            tab = "";
            Response.Write("<tr>");
            for (i = 0; i < dt.Columns.Count; i++)
            {
                Response.Write("<td>");
                Response.Write(tab + dr[i].ToString());
                Response.Write("</td>");
                //tab = "\t";
            }
            Response.Write("</tr>");
        }

        Response.Buffer = true;
        Response.End();
    }


    





}
