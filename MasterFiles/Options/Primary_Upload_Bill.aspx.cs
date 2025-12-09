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


public partial class MasterFiles_Options_Primary_Upload_Bill : System.Web.UI.Page
{
    string div_code = string.Empty;
    DataSet dsSalesForce = new DataSet();

    string sfCode = string.Empty;
    string Username = string.Empty;
    string Password = string.Empty;
    string Designation = string.Empty;
    string sf_type = string.Empty;
    string str_StockCode = string.Empty;
    string str_ProdCode = string.Empty;
    SqlConnection conn = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
    DataSet ds =new DataSet();
    DataTable Dt =new DataTable();
    DataSet dsSec = new DataSet();
    DataSet dsbill = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;

            TourPlan tp = new TourPlan();
            DataSet dsTP = new DataSet();

            dsTP = tp.Get_TP_Edit_Year(div_code);
            if (dsTP.Tables[0].Rows.Count > 0)
            {
                for (int k = Convert.ToInt16(dsTP.Tables[0].Rows[0]["Year"]); k <= DateTime.Now.Year + 1; k++)
                {
                    ddlYear.Items.Add(k.ToString());
                }

                ddlYear.Text = DateTime.Now.Year.ToString();
                ddlMonth.SelectedValue = DateTime.Now.Month.ToString();

            }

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
        Stockist st = new Stockist();
        //dsbill = st.Primary_Bill_Exist(div_code, ddlMonth.SelectedValue, ddlYear.SelectedValue);
        //if (dsbill.Tables[0].Rows.Count > 0)
        //{
        //    dsSec = st.getPrimary_Exist(div_code, ddlMonth.SelectedValue, ddlYear.SelectedValue);
        //    if (dsSec.Tables[0].Rows.Count > 0)
        //    {
        //        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Already Secondary Sale has been Entered.');</script>");
        //    }
        //    else
        //    {
        //        conn.Open();
        //        string sql2 = "delete from  Primary_Bill where  Division_Code = '" + div_code + "' and Invoice_Month = '" + ddlMonth.SelectedValue + "' and Invoice_Year = '" + ddlYear.SelectedValue + "' and Division_code='"+div_code+"'";
        //        SqlCommand cmd2 = new SqlCommand(sql2, conn);
        //        cmd2.ExecuteNonQuery();
             
        //        for (int i = 0; i < Dt.Rows.Count; i++)
        //        {
        //            DataRow row = Dt.Rows[i];
        //            int columnCount = Dt.Columns.Count;
        //            string[] columns = new string[columnCount];
        //            for (int j = 0; j < columnCount; j++)
        //            {
        //                columns[j] = row[j].ToString().Trim();

        //            }


        //            Stockist sf2 = new Stockist();
                 



        //            DateTime dtInv_dt = new DateTime();

        //            string dtIn = "";

        //            if (columns[2] != "")
        //            {
        //                dtInv_dt = Convert.ToDateTime(columns[2].Trim());
        //                dtIn = dtInv_dt.Month + "-" + dtInv_dt.Day + "-" + dtInv_dt.Year;
        //            }

        //            dsSalesForce = sf2.Get_Stockist_Code_ERP(div_code, columns[3].Trim());
        //            if (dsSalesForce.Tables[0].Rows.Count > 0)
        //            {
        //                str_StockCode = dsSalesForce.Tables[0].Rows[0][0].ToString();
        //            }

        //            ds = sf2.Get_Product_Code_ERP(div_code, columns[5].Trim());
        //            if (ds.Tables[0].Rows.Count > 0)
        //            {
        //                str_ProdCode = ds.Tables[0].Rows[0][0].ToString();
        //            }
        //            div_code = Session["div_code"].ToString();

        //              Stockist objStock = new Stockist();
        //              int SlNo = objStock.GetPrimary_Bill();      
        
        //            if (columns[1] != "")
        //            {
        //                if (dsSalesForce.Tables[0].Rows.Count > 0 && ds.Tables[0].Rows.Count > 0)
        //                //     if (dsSalesForce.Tables[0].Rows.Count > 0 )
        //                {
        //                    //string sql = "INSERT INTO [dbo].[Primary_Bill](SL_No,Inv_No,Inv_Date,Stockist_Code,Stockist_ERP_Code,Product_ERP_Code,Product_Name,Batch_No " +
        //                    //             ",Expiry_Month_Year,Sale_Qty,Free_Qty,Sale_Rate,Sale_Value,Discount,Net_Amount,Completed_Flag " +
        //                    //             ",Pack,Invoice_Month,Invoice_Year,Division_Code,Created_Date,Stockist_Name,Product_Code,Return_Qty,Value) VALUES('" + SlNo + "','" + columns[1].Trim() + "','" + dtIn + "','" + str_StockCode + "','" + columns[3].Trim() + "', " +
        //                    //             " '" + columns[5] + "','" + columns[6] + "','" + columns[8] + "','" + columns[9] + "','" + columns[10] + "' " +
        //                    //             ",'" + columns[11] + "','" + columns[12] + "'  ,'" + columns[13] + "' ,'" + columns[14] + "','" + columns[15] + "' ,0,'" + columns[7] + "','" + ddlMonth.SelectedValue + "','" + ddlYear.SelectedValue + "','" + div_code + "',getdate(),'" + columns[4] + "','" + str_ProdCode + "','" + columns[16] + "' ,'" + columns[17] + "'   )";
        //                    string sql = " INSERT INTO [dbo].[Primary_Bill](SL_No,Inv_No,Inv_Date,Stockist_Code,Stockist_ERP_Code,Stockist_Name,HQ_Code,HQ_Name,Product_ERP_Code " +
        //                           ",Product_Name,Batch_No,Expiry_Month_Year ,Sale_Qty,Sale_Value ,Discount_Qty,Discount_Value," +
        //                           "Return_Qty,Return_Value,Free_Qty,Free_Value,Sale_Rate,Net_Qty,Net_Amount," +
        //                           "Completed_Flag,Pack,Invoice_Month,Invoice_Year,Division_Code,Created_Date,Product_Code " +
        //                           ") VALUES " +
        //                           " ('" + SlNo + "','" + columns[1].Trim() + "','" + dtIn + "','" + str_StockCode + "','" + columns[3].Trim() + "', '" + columns[4].Trim() + "' " +
        //                           " ,'" + columns[5].Trim() + "', '" + columns[6].Trim() + "'," +
        //                           " '" + columns[7].Trim() + "','" + columns[8].Trim() + "','" + columns[10].Trim() + "','" + columns[11].Trim() + "', " +
        //                           " '" + columns[12].Trim() + "', '" + columns[13].Trim() + "','" + columns[14].Trim() + "','" + columns[15].Trim() + "'," +
        //                           "'" + columns[16].Trim() + "', '" + columns[17].Trim() + "','" + columns[18].Trim() + "','" + columns[19].Trim() + "'," +
        //                           "'" + columns[20].Trim() + "', '" + columns[21].Trim() + "','" + columns[22].Trim() + "',0," +
        //                           "'" + columns[9].Trim() + "','" + ddlMonth.SelectedValue + "','" + ddlYear.SelectedValue + "','" + div_code + "',getdate(),'" + str_ProdCode + "')";
        //                    SqlCommand cmd = new SqlCommand(sql, conn);
        //                    cmd.ExecuteNonQuery();
        //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Primary Bill Uploaded Sucessfully');</script>");
        //                }
        //                else
        //                {
        //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Invalid Details');</script>");
        //                }
                      
        //            }


        //        }
        //          //ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Primary Bill Uploaded Sucessfully');</script>");
        //        conn.Close();

        //    }
            
        //}
        //else
        //{
            for (int i = 0; i < Dt.Rows.Count; i++)
            {
                DataRow row = Dt.Rows[i];
                int columnCount = Dt.Columns.Count;
                string[] columns = new string[columnCount];
                for (int j = 0; j < columnCount; j++)
                {
                    columns[j] = row[j].ToString().Trim();

                }


                Stockist sf2 = new Stockist();
                conn.Open();


                Stockist objStock = new Stockist();
                int SlNo = objStock.GetPrimary_Bill();  
                DateTime dtInv_dt = new DateTime();

                string dtIn = "";

                if (columns[0] != "")
                {
                    dtInv_dt = Convert.ToDateTime(columns[0].Trim());
                    dtIn = dtInv_dt.Month + "-" + dtInv_dt.Day + "-" + dtInv_dt.Year;
                }

                dsSalesForce = sf2.Get_Stockist_Code_ERP(div_code, columns[1].Trim());
                if (dsSalesForce.Tables[0].Rows.Count > 0)
                {
                    str_StockCode = dsSalesForce.Tables[0].Rows[0][0].ToString();
                }

                ds = sf2.Get_Product_Code_Primary(div_code, columns[3].Trim());
                if (ds.Tables[0].Rows.Count > 0)
                {
                    str_ProdCode = ds.Tables[0].Rows[0]["Product_Code_SlNo"].ToString();
                }
                div_code = Session["div_code"].ToString();


                if (columns[1].Trim() != "")
                {
                    if (dsSalesForce.Tables[0].Rows.Count > 0 && ds.Tables[0].Rows.Count > 0)
                    //     if (dsSalesForce.Tables[0].Rows.Count > 0 )
                    {
                        //string sql = "INSERT INTO [dbo].[Primary_Bill](SL_No,Inv_No,Inv_Date,Stockist_Code,Stockist_ERP_Code,Product_ERP_Code,Product_Name,Batch_No " +
                        //             ",Expiry_Month_Year,Sale_Qty,Free_Qty,Sale_Rate,Sale_Value,Discount,Net_Amount,Completed_Flag " +
                        //             ",Pack,Invoice_Month,Invoice_Year,Division_Code,Created_Date,Stockist_Name,Product_Code,Return_Qty,Value) VALUES('" + SlNo + "','" + columns[1].Trim() + "','" + dtIn + "','" + str_StockCode + "','" + columns[3].Trim() + "', " +
                        //             " '" + columns[7].Trim() + "','" + columns[6] + "','" + columns[8] + "','" + columns[9] + "','" + columns[10] + "' " +
                        //             ",'" + columns[11] + "','" + columns[12] + "'  ,'" + columns[13] + "' ,'" + columns[14] + "','" + columns[15] + "' ,0,'" + columns[7] + "','" + ddlMonth.SelectedValue + "','" + ddlYear.SelectedValue + "','" + div_code + "',getdate(),'" + columns[4] + "','" + str_ProdCode + "','" + columns[16] + "' ,'" + columns[17] + "'  )";

                        //string sql = " INSERT INTO [dbo].[Primary_Bill](SL_No,Inv_No,Inv_Date,Stockist_Code,Stockist_ERP_Code,Stockist_Name,HQ_Code,HQ_Name,Product_ERP_Code " +
                        //             ",Product_Name,Batch_No,Expiry_Month_Year ,Sale_Qty,Sale_Value ,Discount_Qty,Discount_Value," +
                        //             "Return_Qty,Return_Value,Free_Qty,Free_Value,Sale_Rate,Net_Qty,Net_Amount," +
                        //             "Completed_Flag,Pack,Invoice_Month,Invoice_Year,Division_Code,Created_Date,Product_Code,Mode " +
                        //             ") VALUES " +
                        //             " ('" + SlNo + "','" + columns[1].Trim() + "','" + dtIn + "','" + str_StockCode + "','" + columns[3].Trim() + "', '" + columns[4].Trim() + "' " +
                        //             " ,'" + columns[5].Trim() + "', '" + columns[6].Trim() + "'," +
                        //             " '" + columns[7].Trim() + "','" + columns[8].Trim() + "','" + columns[10].Trim() + "','" + columns[11].Trim() + "', " +
                        //             " '" + columns[12].Trim() + "', '" + columns[13].Trim() + "','" + columns[14].Trim() + "','" + columns[15].Trim() + "'," +
                        //             "'" + columns[16].Trim() + "', '" + columns[17].Trim() + "','" + columns[18].Trim() + "','" + columns[19].Trim() + "'," +
                        //             "'" + columns[20].Trim() + "', '" + columns[21].Trim() + "','" + columns[22].Trim() + "',0," +
                        //             "'" + columns[9].Trim() + "','" + ddlMonth.SelectedValue + "','" + ddlYear.SelectedValue + "','" + div_code + "',getdate(),'" + str_ProdCode + "','"+ddlmode.SelectedValue.Trim()+"')";
                        if (ddlmode.SelectedValue.Trim() == "1")
                        {

                            string sql = " INSERT INTO [dbo].[Primary_Bill](SL_No,Inv_Date,Stockist_Code,Stockist_ERP_Code,Product_ERP_Code " +
                                         ",Sale_Qty,Sale_Value, " +

                                         "Completed_Flag,Invoice_Month,Invoice_Year,Division_Code,Created_Date,Product_Code,Mode,Return_Qty,Return_Value " +
                                         ") VALUES " +
                                         " ('" + SlNo + "','" + dtIn + "','" + str_StockCode + "','" + columns[1].Trim() + "', '" + columns[3].Trim() + "' " +
                                         " ,'" + columns[4].Trim() + "', '" + columns[5].Trim() + "',0," +

                                         "'" + ddlMonth.SelectedValue + "','" + ddlYear.SelectedValue + "','" + div_code + "',getdate(),'" + str_ProdCode + "','" + ddlmode.SelectedValue.Trim() + "',0,0)";
                            SqlCommand cmd = new SqlCommand(sql, conn);
                            cmd.ExecuteNonQuery();
                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Primary Bill Uploaded Sucessfully');</script>");
                        }
                        else if (ddlmode.SelectedValue.Trim() == "2")
                        {
                            string sql = " INSERT INTO [dbo].[Primary_Bill](SL_No,Inv_Date,Stockist_Code,Stockist_ERP_Code,Product_ERP_Code " +
                                           ",Return_Qty,Return_Value, " +

                                           "Completed_Flag,Invoice_Month,Invoice_Year,Division_Code,Created_Date,Product_Code,Mode,Sale_Qty,Sale_Value " +
                                           ") VALUES " +
                                           " ('" + SlNo + "','" + dtIn + "','" + str_StockCode + "','" + columns[1].Trim() + "', '" + columns[3].Trim() + "' " +
                                           " ,'" + columns[4].Trim() + "', '" + columns[5].Trim() + "',0," +

                                           "'" + ddlMonth.SelectedValue + "','" + ddlYear.SelectedValue + "','" + div_code + "',getdate(),'" + str_ProdCode + "','" + ddlmode.SelectedValue.Trim() + "',0,0)";
                            SqlCommand cmd = new SqlCommand(sql, conn);
                            cmd.ExecuteNonQuery();
                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Primary Bill Uploaded Sucessfully');</script>");

                        }

                    }
                    else
                    {
                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Invalid Details');</script>");
                    }
                }
               
                conn.Close();

            }
           // ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Primary Bill Uploaded Sucessfully');</script>");
        //}
    }
    private void ImporttoDatatable()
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
                    connectionString = "Provider=Microsoft.Jet.OLEDB.4.0;Data Source=" + fileLocation + ";Extended Properties=\"Excel 8.0;HDR=Yes;IMEX=1\";";
                }
                else if (fileExtension == ".xlsx")
                {
                    connectionString = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + fileLocation + ";Extended Properties=\"Excel 12.0 Xml;HDR=YES;IMEX=1\";";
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
    protected void btnUpload_Click(object sender, EventArgs e)
    {

        ImporttoDatatable();
        InsertData();
    }
    //protected void chkDeact_CheckedChanged(object sender, EventArgs e)
    //{

    //}
    protected void lnkDownload_Click(object sender, EventArgs e)
    {
        try
        {
            Response.ContentType = "application/vnd.ms-excel";
            string fileName = Server.MapPath("~\\Document\\Upl_Primary_Bill.xls");
            Response.AppendHeader("Content-Disposition", "attachment; filename=Upl_Primary_Bill.xls");
            Response.TransmitFile(fileName);
            Response.End();

        }


        catch (Exception ex)
        {

            // lblMessage.Text = ex.Message;

        }
    }
}