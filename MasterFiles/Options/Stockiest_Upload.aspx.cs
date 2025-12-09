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

public partial class MasterFiles_Options_Stockiest_Upload : System.Web.UI.Page
{
    string div_code = string.Empty;
    DataSet dsSalesForce = new DataSet();

    string sfCode = string.Empty;
    string Username = string.Empty;
    string Password = string.Empty;
    string Designation = string.Empty;
    string sf_type = string.Empty;
    string stokiest = string.Empty;
    DataSet dschemstk = new DataSet();


    SqlConnection conn = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
    DataSet ds;
    DataTable Dt;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        //  sfCode = Session["sf_code"].ToString();
        if (!Page.IsPostBack)
        {
            SalesForce sales = new SalesForce();
            dschemstk = sales.getchmstk(div_code);
            if (dschemstk.Tables[0].Rows.Count > 0)
            {
                stokiest = dschemstk.Tables[0].Rows[0]["C_N"].ToString();
                if (stokiest == "Y")
                {
                    menu1.Title = dschemstk.Tables[0].Rows[0]["S_Name"].ToString() + " " + "Upload";
                    lblstk.Text = "'UPL_" + dschemstk.Tables[0].Rows[0]["S_Name"].ToString() + "_Master'";
                }
                else if (stokiest == "" || stokiest == null)
                {
                    menu1.Title = "Stokiest Upload";
                    lblstk.Text = "'UPL_Stokiest_Master'";
                }
            }
                    menu1.FindControl("btnBack").Visible = false;
            //FillReporting();           
        }
    }
    private void InsertData()
    {
        // string sf_code = string.Empty;
        string sf_Username = string.Empty;    
        string strsfcode = string.Empty;
        string Strtype = string.Empty;
        string Pool_Name = string.Empty;
        string Pool_NameNew = string.Empty;
        for (int i = 0; i < Dt.Rows.Count; i++)
        {
            DataRow row = Dt.Rows[i];
            int columnCount = Dt.Columns.Count;
            string[] columns = new string[columnCount];
            for (int j = 0; j < columnCount; j++)
            {
                columns[j] = row[j].ToString().Trim();

            }
            Stockist objStock = new Stockist();
            int Stockist_Code = objStock.GetStockistCode();
            SalesForce sf = new SalesForce();
            dsSalesForce = sf.GetSFCode_Upload(columns[4].Trim());
            if (dsSalesForce.Tables[0].Rows.Count > 0)
            {
                strsfcode = dsSalesForce.Tables[0].Rows[0][0].ToString();
            }
            Username = "";
            string[] strDivSplit = columns[1].Trim().Split('/');
               foreach (string strdiv in strDivSplit)
               {
                   if (strdiv.Trim() != "")
                   {
                       dsSalesForce = sf.getSfCode_Upload(strdiv,div_code);
                       if (dsSalesForce.Tables[0].Rows.Count > 0)
                       {
                           sf_Username = dsSalesForce.Tables[0].Rows[0][0].ToString();
                       }
                       Username += sf_Username + ',';
                   }
               }

               DataSet dspool = new DataSet();
               Stockist stk = new Stockist();

               string Sf_Code = "admin";
               dspool = stk.GetPool(columns[8].Trim(), div_code, Sf_Code);
              

               if (dspool.Tables[0].Rows.Count > 0)
               {
                   Pool_NameNew = dspool.Tables[0].Rows[0][0].ToString();
               }
            conn.Open();
            Stockist stok = new Stockist();
            int Pool_Id = stok.GetPoolid();
            div_code = Session["div_code"].ToString();
            if (dspool.Tables[0].Rows.Count == 0 && columns[8].Trim() !="")
            {
                string strQry = "INSERT INTO Mas_Pool_Area_Name(Pool_Id,Division_Code,Pool_SName,Pool_Name,created_Date,LastUpdt_Date,active,sf_code,state)" +
                                "values('" + Pool_Id + "','" + div_code + "','" + columns[8].Trim() + "', '" + columns[8].Trim() + "',getdate(),getdate(),0,'admin','" + columns[10].Trim() + "') ";
                SqlCommand cmd1 = new SqlCommand(strQry, conn);
                cmd1.ExecuteNonQuery();
            }

            if (dspool.Tables[0].Rows.Count > 0)
            {
                Pool_Name = dspool.Tables[0].Rows[0][0].ToString();
            }
            if (Username != "")
            {
                string sql = "INSERT INTO mas_stockist(Division_Code,Stockist_Code, SF_Code, Stockist_Name, Stockist_Address, Stockist_ContactPerson, Stockist_Designation, Stockist_Active_Flag, Stockist_Mobile, Territory,PoolStatus, Created_Date, Stockist_Address1,State) " +
                    " values('" + div_code + "', '" + Stockist_Code + "', '" + Username + "','" + columns[2].Trim() + "', '" + columns[3] + "', '" + columns[5] + "', '" + columns[9] + "', 0 ,'" + columns[6] + "','" + columns[8].Trim() + "','" + columns[7].Trim() + "',getdate(), '" + columns[4] + "', '" + columns[10].Trim() + "' )";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.CommandTimeout = 600;
                cmd.ExecuteNonQuery();

                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Stockist Uploaded Sucessfully');</script>");
            }         
         
            conn.Close();
        }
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
    protected void btnUpload_Click(object sender, EventArgs e)
    {

        ImporttoDatatable();
        InsertData();
    }
    protected void chkDeact_CheckedChanged(object sender, EventArgs e)
    {

    }
    protected void lnkDownload_Click(object sender, EventArgs e)
    {
        try
        {
            Response.ContentType = "application/vnd.ms-excel";
            string fileName = Server.MapPath("~\\Document\\UPL_Stockist_Master.xlsx");
            Response.AppendHeader("Content-Disposition", "attachment; filename=UPL_Stockist_Master.xlsx");
            Response.TransmitFile(fileName);
            Response.End();

        }


        catch (Exception ex)
        {

            // lblMessage.Text = ex.Message;

        }
    }
}