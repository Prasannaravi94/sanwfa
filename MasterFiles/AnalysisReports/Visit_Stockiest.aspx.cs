using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Web.Services;
using System.Text;
using iTextSharp.text;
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
using System.Data;
using Bus_EReport;
using System.Drawing.Imaging;
using DBase_EReport;
using System.Net;
public partial class MasterFiles_AnalysisReports_Visit_Stockiest : System.Web.UI.Page
{
    DataSet dsSalesForce = null;
    DataSet dsDivision = null;
    DataSet dsdiv = null;
    string div_code = string.Empty;
    string sf_code = string.Empty;
    string sf_type = string.Empty;
    DataTable dt = new DataTable();
    string strQry = string.Empty;
    DB_EReporting db_ER = new DB_EReporting();
    DataSet dsDes = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        sf_code = Session["sf_code"].ToString();
        if (!Page.IsPostBack)
        {

            if (Session["sf_type"].ToString() == "2")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MGR_Menu c1 =
               (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

                //FillColor();
                // FillMRManagers1();
                BindDate();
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
                BindDate();
            }
        }
        else
        {
            if (Session["sf_type"].ToString() == "2")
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
    private void FillMRManagers()
    {
        SalesForce sf = new SalesForce();
        dsSalesForce = sf.UserList_Hierarchy(div_code, "admin");
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            //dsSalesForce.Tables[0].Rows[1].Delete();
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


        foreach (System.Web.UI.WebControls.ListItem ColorItems in ddlSF.Items)
        {
            string bcolor = "#" + ColorItems.Text;
            ddlFieldForce.Items[j].Attributes.Add("style", "background-color:" + bcolor);
            j = j + 1;

        }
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
    private void BindDate()
    {
        TourPlan tp = new TourPlan();
        DataSet dsTP = new DataSet();

        dsTP = tp.Get_TP_Edit_Year(div_code);
        if (dsTP.Tables[0].Rows.Count > 0)
        {
            for (int k = Convert.ToInt16(dsTP.Tables[0].Rows[0]["Year"]); k <= DateTime.Now.Year + 1; k++)
            {
                ddlFrmYear.Items.Add(k.ToString());

            }

            ddlFrmYear.Text = DateTime.Now.Year.ToString();

            ddlFrmMonth.SelectedValue = DateTime.Now.Month.ToString();

        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        DataSet dsdes = new DataSet();
        strQry = "select Designation_Code,Designation_Short_Name from mas_sf_designation where division_code='" + div_code + "' and Designation_Active_Flag=0 and type=2 " +
           " order by Manager_SNo ";
        dsDes = db_ER.Exec_DataSet(strQry);
        string des_code = string.Empty;
        DataTable dtSpec = new DataTable();
        dtSpec.Columns.Add("INX", typeof(int)).AutoIncrement = true;
        dtSpec.Columns["INX"].AutoIncrementStep = 1;
        dtSpec.Columns["INX"].AutoIncrementSeed = 1;
        dtSpec.Columns.Add("SPECCIA", typeof(int));

        if (dsDes.Tables[0].Rows.Count > 0)
        {
            for (int i = 0; i < dsDes.Tables[0].Rows.Count; i++)
            {
                dtSpec.Rows.Add(null, dsDes.Tables[0].Rows[i]["Designation_Code"].ToString());
            }
        }

        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        con.Open();
        // SqlCommand cmd = new SqlCommand("Listeddr_Period_MGR_II_Level_new_test", con);
        SqlCommand cmd = new SqlCommand("Stockist_HQwise_Dump_Visit", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Div_Code", div_code);
        cmd.Parameters.AddWithValue("@Msf_code", ddlFieldForce.SelectedValue.Trim());
        cmd.Parameters.AddWithValue("@cMnth", Convert.ToInt32(ddlFrmMonth.SelectedValue.Trim()));
        cmd.Parameters.AddWithValue("@cYr", Convert.ToInt32(ddlFrmYear.SelectedValue.Trim()));
        cmd.Parameters.AddWithValue("@dtdes", dtSpec);

        cmd.CommandTimeout = 8000;
        SqlDataAdapter da = new SqlDataAdapter(cmd);

        DataSet ds = new DataSet();
        SalesForce sf = new SalesForce();
        da.Fill(ds);
        ds.Tables[0].Columns.Remove("Stockist_Code");
        ds.Tables[0].Columns.Remove("sf_code");
        ds.Tables[0].Columns.Remove("Stockist_Code1");
        ds.Tables[0].Columns.Remove("Activity Name");
        dt = ds.Tables[0];
        con.Close();
        int countRow = dt.Rows.Count;
        int countCol = dt.Columns.Count;

        for (int iCol = 0; iCol < countCol; iCol++)
        {
            DataColumn col = dt.Columns[iCol];
            if (col.ColumnName != "sno" && col.ColumnName != "Sf_Code" && col.ColumnName != "Fieldforce Name" && col.ColumnName != "HQ Name" && col.ColumnName != "Designation Name" && col.ColumnName != "Emp Code" && col.ColumnName != "Stockist_Code" && col.ColumnName != "Stockist Name" && col.ColumnName != "Activity Name")
            {
                if (col.ColumnName == "0_0_AAT")
                {
                    dt.Columns[iCol].ColumnName = "MR Visit Count";
                    dt.AcceptChanges();
                }
                else if (col.ColumnName == "0_0_ABT")
                {
                    foreach (DataRow row in dt.Rows)
                    {
                        string randomVal = row["0_0_ABT"].ToString().TrimEnd(',');
                        if (randomVal != string.Empty && randomVal != "-")
                        {

                            string randomOrder = string.Join(",", randomVal.Split(',').Select(x => int.Parse(x)).OrderBy(x => x));
                            row.SetField("0_0_ABT", randomOrder);
                        }
                    }
                    dt.Columns[iCol].ColumnName = "MR Visit Date";
                    dt.AcceptChanges();
                }
                else
                {
                    string[] dess = col.ColumnName.Split('_');
                    des_code = dess[1].Trim().ToString();
                    //des_code = col.ColumnName.ToString();
                    Designation des = new Designation();
                    dsdes = des.getDesignationEd(des_code, div_code);
                    Boolean columnExists = dt.Columns.Contains(dsdes.Tables[0].Rows[0]["Designation_Short_Name"].ToString() + " Visit Count");
                    if (columnExists == true)
                    {
                        dt.Columns[iCol].ColumnName = dsdes.Tables[0].Rows[0]["Designation_Short_Name"].ToString() + " Visit Date";
                    }
                    else
                    {
                        dt.Columns[iCol].ColumnName = dsdes.Tables[0].Rows[0]["Designation_Short_Name"].ToString() + " Visit Count";
                    }
                    dt.AcceptChanges();
                }
            }
        }

        ClosedXML.Excel.XLWorkbook wbook = new ClosedXML.Excel.XLWorkbook();
        wbook.Worksheets.Add(dt, "tab1");
        // Prepare the response
        HttpResponse httpResponse = Response;
        httpResponse.Clear();
        httpResponse.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
        //Provide you file name here
        httpResponse.AddHeader("content-disposition", "attachment;filename=\"Dump.xlsx\"");

        // Flush the workbook to the Response.OutputStream
        using (MemoryStream memoryStream = new MemoryStream())
        {
            wbook.SaveAs(memoryStream);
            memoryStream.WriteTo(httpResponse.OutputStream);
            memoryStream.Close();
        }

        httpResponse.End();
    }

}