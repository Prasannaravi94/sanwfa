using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Data.OleDb;
using System.Data.Sql;
using System.Data.SqlClient;
using System.IO;
using System.Configuration;
using System.Data.Common;

public partial class MasterFiles_Options_CommonChemists_Upload : System.Web.UI.Page
{
    string div_code = string.Empty;
    DataSet dsSalesForce = new DataSet();
    DataSet dsListedDR = null;
    string sfCode = string.Empty;

    SqlConnection conn = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
    DataSet ds;
    DataTable Dt;
    DataSet dsCat = new DataSet();
    string Cat_code = string.Empty;
    string chemist = string.Empty;
    DataSet dschemstk = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sfCode = Session["sf_code"].ToString();
        if (!Page.IsPostBack)
        {
            SalesForce sales = new SalesForce();

            menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;
        }

    }

    private void ImportData()
    {
        try
        {
            if (FlUploadcsv.HasFile)
            {
                string FileName = FlUploadcsv.FileName;
                string path = string.Concat(Server.MapPath("~/Upload_Document/" + FlUploadcsv.FileName));
                OleDbConnection OleDbcon = new OleDbConnection("Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + path + ";Extended Properties=Excel 12.0;");

                OleDbCommand cmd = new OleDbCommand("SELECT * FROM [Sheet1$]", OleDbcon);
                OleDbDataAdapter objAdapter1 = new OleDbDataAdapter(cmd);
                ds = new DataSet();
                objAdapter1.Fill(ds);
                Dt = ds.Tables[0];
            }
        }
        catch (Exception ex)
        {

        }
    }
    //private void Deactivate()
    //{
    //    if (chkDeact.Checked == true)
    //    {
    //        conn.Open();
    //        string sql = "update Mas_Chemists set Chemists_Active_Flag = 1 where Chemists_Active_Flag =0 and Division_Code = '" + div_code + "' and SF_Code = '" + ddlFilter.SelectedValue + "'";
    //        SqlCommand cmd = new SqlCommand(sql, conn);
    //        cmd.ExecuteNonQuery();
    //        conn.Close();
    //    }

    //}
    protected void btnUpload_Click(object sender, EventArgs e)
    {
        ImporttoDatatable();
        InsertData();
    }

    private void ImporttoDatatable()
    {
        try
        {


            string connectionString = "";
            if (FlUploadcsv.HasFile)
            {
                string fileName = Path.GetFileName(FlUploadcsv.PostedFile.FileName);
                string fileExtension = Path.GetExtension(FlUploadcsv.PostedFile.FileName);
                string fileLocation = Server.MapPath("~/Upload_Document/" + fileName);
                FlUploadcsv.SaveAs(fileLocation);

                //Check whether file extension is xls or xslx 

                if (fileExtension == ".xls")
                {
                    connectionString = "Provider=Microsoft.Jet.OLEDB.4.0;Data Source=" + fileLocation + ";Extended Properties=\"Excel 8.0;HDR=Yes;IMEX=2\"";
                }
                else if (fileExtension == ".xlsx")
                {
                    connectionString = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + fileLocation + ";Extended Properties=\"Excel 12.0;HDR=Yes;IMEX=2\"";
                }

                //Create OleDB Connection and OleDb Command 

                OleDbConnection con = new OleDbConnection(connectionString);
                OleDbCommand cmd = new OleDbCommand();
                cmd.CommandType = System.Data.CommandType.Text;
                cmd.Connection = con;
                OleDbDataAdapter dAdapter = new OleDbDataAdapter(cmd);
                DataSet dtExcelRecords = new DataSet();
                con.Open();
                DataTable dtExcelSheetName = con.GetOleDbSchemaTable(OleDbSchemaGuid.Tables, null);
                string getExcelSheetName = dtExcelSheetName.Rows[0]["Table_Name"].ToString();
                cmd.CommandText = "SELECT * FROM [" + getExcelSheetName + "]";
                dAdapter.SelectCommand = cmd;
                dAdapter.Fill(dtExcelRecords);
                Dt = dtExcelRecords.Tables[0];
                con.Close();
                //GridView1.DataSource = dtExcelRecords;
                //GridView1.DataBind();



            }
        }
        catch (Exception ex)
        {

        }
    }

    private void InsertData()
    {
        string StrSpec_Code = string.Empty;
        string StrTerritory_Code = string.Empty;
        string StrCat_Code = string.Empty;
        string StrCls_Code = string.Empty;
        string strUsername = string.Empty;
        for (int i = 0; i < Dt.Rows.Count; i++)
        {
            DataRow row = Dt.Rows[i];
            int columnCount = Dt.Columns.Count;
            string[] columns = new string[columnCount];
            for (int j = 0; j < columnCount; j++)
            {
                columns[j] = row[j].ToString();
            }


            ListedDR lstDR = new ListedDR();


            conn.Open();

            Chemist ch = new Chemist();

            Chemist chem = new Chemist();


            int Chemists_Code = chem.GetCommonChemCode();
            string sql = "insert into Mas_Common_Chms(C_Chemist_Code,C_Chemist_Name,C_Chemist_Address_One,C_Chemist_City,C_Chemist_Contact_Person,C_Chemist_Mobile,C_Email_ID,C_Area_Name,C_Chemist_Address_Two,MR_HQ_Name,C_Created_Date,C_Approved_Date,C_Active_Flag,Division_Code,Allocated_IDs) ";
            sql += "VALUES('" + Chemists_Code + "','" + columns[1].Trim() + "','" + columns[2].Trim() + "', '" + columns[3].Trim() + "', '" + columns[4].Trim() + "','" + columns[5].Trim() + "','" + columns[6].Trim() + "','" + columns[7].Trim() + "', '" + columns[8].Trim() + "','" + columns[9].Trim() + "',getdate(),getdate(),0,'" + div_code + "','')";
            SqlCommand cmd = new SqlCommand(sql, conn);
            cmd.ExecuteNonQuery();
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Common Chemists Uploaded Sucessfully');</script>");


            conn.Close();
        }
    }
    protected void lnkDownload_Click(object sender, EventArgs e)
    {
        try
        {

            Response.ContentType = "application/vnd.ms-excel";
            string fileName = Server.MapPath("~\\Document\\UPL_Common_Chemist.xls");
            Response.AppendHeader("Content-Disposition", "attachment; filename=UPL_Common_Chemist.xls");
            Response.TransmitFile(fileName);
            Response.End();

        }

        catch (Exception ex)
        {

            // lblMessage.Text = ex.Message;

        }

    }
    //private void FillTerr()
    //{
    //    ListedDR lstDR = new ListedDR();
    //    dsListedDR = lstDR.Terr_doc(ddlFilter.SelectedValue.ToString(), div_code);
    //    if (dsListedDR.Tables[0].Rows.Count > 0)
    //    {
    //        rptTerr.DataSource = dsListedDR;
    //        rptTerr.DataBind();

    //    }

    //    else
    //    {
    //        rptTerr.DataSource = dsListedDR;
    //        rptTerr.DataBind();

    //    }
    //}
    protected void btnSubmit_Click(object sender, EventArgs e)
    {

    }

}
