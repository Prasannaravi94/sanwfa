using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.Data;
using Bus_EReport;
using System.Configuration;
using System.Data.SqlClient;
using System.Text;
using System.Xml;
using System.IO;
using System.Web.Services;
using System.Web.Script.Services;
using System.Xml.Linq;
using System.Collections;
using System.Security.Cryptography;
using System.Drawing.Imaging;
using ClosedXML.Excel;
using System.Globalization;
using DBase_EReport;

public partial class MasterFiles_AnalysisReports_RptTpDoctorDump : System.Web.UI.Page
{
    DataSet dsSalesForce = null;
    DataSet dsDivision = null;
    DataSet dsdiv = null;
    string div_code = string.Empty;
    string sf_code = string.Empty;
    string sf_type = string.Empty;
    DataTable dt = new DataTable();
    string strQry = string.Empty;
    DataSet dsCom = null;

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
        Division sfd = new Division();
        SalesForce sf = new SalesForce();
        dsCom = sfd.getSf_Detail_New(sf_code, div_code, "");
        //dsSalesForce = sf.SalesForceListMgrGet(div_code, sfall);
        if (dsCom.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "sf_desig_hq";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsCom;
            ddlFieldForce.DataBind();
        }
        ddlFieldForce.Items.Insert(0, new ListItem("---Select---", ""));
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
        try
        {
            string sfcode = ddlFieldForce.SelectedValue; // Make sure you have this
            string sf_name = ddlFieldForce.SelectedItem.Text; // Make sure you have this
            string div = div_code; // Make sure you have this
            string mon = ddlFrmMonth.SelectedValue; // Make sure you have this
            string yr = ddlFrmYear.SelectedValue; // Make sure you have this

            string strQry = string.Empty;
            DB_EReporting db_ER = new DB_EReporting();
            DataSet dsDes = new DataSet();

            string FMonth = string.Empty;
            string FYear = string.Empty;
            DateTimeFormatInfo mfi = new DateTimeFormatInfo();
            string strMonthName = mfi.GetMonthName(Convert.ToInt32(mon)).ToString();
            string shortMonthName = strMonthName.Substring(0, 3);

            FMonth = mon;
            FYear = yr;

            string firstdate = FMonth + "/01/" + FYear;
            DateTime d = new DateTime(Convert.ToInt32(FYear), Convert.ToInt32(FMonth), 1);
            string lastdate = LastDayOfMonth(d).ToString("MM/dd/yyyy");

            DataSet dsdes = new DataSet();
            strQry = "select Designation_Code,Designation_Short_Name from mas_sf_designation where division_code='" + div + "' and Designation_Active_Flag=0 and type=2 " +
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

            string connectionString = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
            string query = "TP_Doctor_Dump";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.CommandType = CommandType.StoredProcedure;
                    command.Parameters.AddWithValue("@Div_Code", div);
                    command.Parameters.AddWithValue("@Msf_code", sfcode.Trim());
                    command.Parameters.AddWithValue("@cMnth", Convert.ToInt32(mon.Trim()));
                    command.Parameters.AddWithValue("@cYr", Convert.ToInt32(yr.Trim()));
                    command.Parameters.AddWithValue("@dtdes", dtSpec);

                    command.CommandTimeout = 8000;

                    using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                    {
                        DataSet ds = new DataSet();
                        adapter.Fill(ds);

                        if (ds.Tables.Count > 0)
                        {
                            ds.Tables[0].Columns.Remove("listeddrcode");
                            ds.Tables[0].Columns.Remove("sf_code");
                            ds.Tables[0].Columns.Remove("listeddrcode1");

                            DataTable dataTable = ds.Tables[0];
                            int countCol = dataTable.Columns.Count;

                            for (int iCol = 0; iCol < countCol; iCol++)
                            {
                                DataColumn col = dataTable.Columns[iCol];
                                if (col.ColumnName != "sno" && col.ColumnName != "sf_name" && col.ColumnName != "Uni code" &&
                                    col.ColumnName != "ListedDr_Name" && col.ColumnName != "Cat" && col.ColumnName != "Spec" &&
                                    col.ColumnName != "Employee_Id" && col.ColumnName != "HQ" && col.ColumnName != "Region" &&
                                    col.ColumnName != "Area" && col.ColumnName != "zone")
                                {
                                    if (col.ColumnName == "0_0_AAT")
                                    {
                                        dataTable.Columns[iCol].ColumnName = "MR Planned Count";
                                    }
                                    else if (col.ColumnName == "0_0_ABT")
                                    {
                                        dataTable.Columns[iCol].ColumnName = "MR Planned Date";
                                    }
                                    else
                                    {
                                        string[] dess = col.ColumnName.Split('_');
                                        if (dess.Length > 1)
                                        {
                                            des_code = dess[1].Trim();
                                            Designation des = new Designation();
                                            dsdes = des.getDesignationEd(des_code, div);
                                            if (dsdes.Tables.Count > 0 && dsdes.Tables[0].Rows.Count > 0)
                                            {
                                                string newColumnName = dsdes.Tables[0].Rows[0]["Designation_Short_Name"].ToString();
                                                if (dataTable.Columns.Contains(newColumnName + " Planned Count"))
                                                {
                                                    dataTable.Columns[iCol].ColumnName = newColumnName + " Planned Date";
                                                }
                                                else
                                                {
                                                    dataTable.Columns[iCol].ColumnName = newColumnName + " Planned Count";
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            dataTable.AcceptChanges();

                            // Create Excel file and offer for download
                            using (XLWorkbook wb = new XLWorkbook())
                            {
                                var ws = wb.Worksheets.Add("Tp_Doctor_Dump");

                                ws.Cell(1, 1).Value = "TP Doctor Dump View";
                                ws.Cell(1, 1).Style.Font.Bold = true;
                                ws.Cell(1, 1).Style.Font.FontSize = 12;

                                ws.Cell(2, 1).Value = "Fieldforce Name : " + sf_name;
                                ws.Cell(2, 1).Style.Font.Bold = true;
                                ws.Cell(2, 1).Style.Font.FontSize = 12;

                                ws.Cell(2, 7).Value = "Month / Year : " + shortMonthName + " - " + yr;
                                ws.Cell(2, 7).Style.Font.Bold = true;
                                ws.Cell(2, 7).Style.Font.FontSize = 12;

                                ws.Cell(3, 1).InsertTable(dataTable);

                                // Send Excel file as response to browser
                                Response.Clear();
                                Response.Buffer = true;
                                Response.Charset = "";
                                Response.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
                                Response.AddHeader("content-disposition", "attachment;filename=TP_Doctor_Dump_" + DateTime.Now.ToString("yyyyMMddHHmmss") + ".xlsx");

                                using (MemoryStream stream = new MemoryStream())
                                {
                                    wb.SaveAs(stream);
                                    stream.WriteTo(Response.OutputStream);
                                }
                                Response.Flush();
                                Response.End();
                            }
                        }
                    }
                }
            }
        }
        catch (Exception ex)
        {
            // Handle error - show message to user
            ClientScript.RegisterStartupScript(this.GetType(), "Error", "alert('Error generating report: " + ex.Message.Replace("'", "") + "');", true);
        }
    }

    // Helper method for LastDayOfMonth (make sure you have this)
    private DateTime LastDayOfMonth(DateTime date)
    {
        return new DateTime(date.Year, date.Month, DateTime.DaysInMonth(date.Year, date.Month));
    }
}