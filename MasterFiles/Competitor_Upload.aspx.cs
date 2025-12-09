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

public partial class MasterFiles_Options_Competitor_Upload : System.Web.UI.Page
{
    string div_code = string.Empty;
    DataSet dsSalesForce = new DataSet();
    DataSet dsListedDR = null;
    string sfCode = string.Empty;

    SqlConnection conn = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
    DataSet ds;
    DataTable Dt;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sfCode = Session["sf_code"].ToString();
        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title;
            // menu1.FindControl("btnBack").Visible = false;
        }
       //hHeading.InnerText = Page.Title;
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
            if (FlUploadcsv.HasFile)
            {
                string excelPath = Server.MapPath("~/Upload_Document/") + Path.GetFileName(FlUploadcsv.PostedFile.FileName);
                FlUploadcsv.SaveAs(excelPath);

                string conString = string.Empty;
                string extension = Path.GetExtension(FlUploadcsv.PostedFile.FileName);
                switch (extension)
                {
                    case ".xls": //Excel 97-03
                        conString = ConfigurationManager.ConnectionStrings["Excel03ConString"].ConnectionString;
                        break;
                    case ".xlsx": //Excel 07 or higher
                        conString = ConfigurationManager.ConnectionStrings["Excel07+ConString"].ConnectionString;
                        break;

                }

                conString = string.Format(conString, excelPath);
                using (OleDbConnection excel_con = new OleDbConnection(conString))
                {
                    excel_con.Open();
                    string sheet1 = excel_con.GetOleDbSchemaTable(OleDbSchemaGuid.Tables, null).Rows[0]["TABLE_NAME"].ToString();
                    DataTable dtExcelData = new DataTable();

                    using (OleDbDataAdapter oda = new OleDbDataAdapter("SELECT * from [" + sheet1 + "]", excel_con))
                    {
                        ds = new DataSet();
                        oda.Fill(ds);
                        Dt = ds.Tables[0];
                        //objAdapter1.Fill(ds);
                        //Dt = ds.Tables[0];
                    }
                    excel_con.Close();
                }
            }
        }
        catch (Exception ex)
        {

        }
    }

    //private void InsertData()
    //{
    //    string StrCompProSlno_Set = string.Empty;
    //    string StrCompPro_code = string.Empty;
    //    string StrComp_Code = string.Empty;
    //    string StrComp_Exist = string.Empty;

    //    try
    //    {
    //        for (int i = 0; i < Dt.Rows.Count; i++)
    //        {
    //            DataRow row = Dt.Rows[i];
    //            int columnCount = Dt.Columns.Count;
    //            string[] columns = new string[columnCount];
    //            for (int j = 0; j < columnCount; j++)
    //            {
    //                columns[j] = row[j].ToString();
    //            }


    //            //Product pro = new Product();
    //            //int compslno = pro.GetCompCode();


    //            conn.Open();

    //            SqlCommand commandComp = conn.CreateCommand();
    //            commandComp.CommandText = "select count(Comp_Name) from Mas_Competitor where Comp_Name='" + columns[1].Trim() + "' and division_code='" + div_code + "'";
    //            SqlDataAdapter da_comm = new SqlDataAdapter(commandComp);
    //            DataTable dt_comm = new DataTable();
    //            da_comm.Fill(dt_comm);
    //            StrComp_Exist = dt_comm.Rows[0][0].ToString();
    //            if (StrComp_Exist == "0")
    //            {

    //                string sql = "insert into Mas_Competitor (Comp_Name,Division_Code,Active_Flag,Created_Date ) " +
    //                     " VALUES( '" + columns[1].Trim() + "', '" + div_code + "', '0', getdate())";
    //                SqlCommand cmd = new SqlCommand(sql, conn);
    //                cmd.ExecuteNonQuery();

    //                string[] product_set = columns[2].Split('/');
    //                foreach (string prdlst in product_set)
    //                {
    //                    string strQry = "insert into Mas_Competitor_Product (Comp_Prd_Name,Division_Code,Active_Flag,Created_Date ) " +
    //                    " VALUES(  '" + prdlst.Trim() + "', '" + div_code + "', '0', getdate())";
    //                    SqlCommand cmd1 = new SqlCommand(strQry, conn);
    //                    cmd1.ExecuteNonQuery();

    //                    SqlCommand command = conn.CreateCommand();
    //                    command.CommandText = "select Comp_Prd_Sl_No from Mas_Competitor_Product where Comp_Prd_Name='" + prdlst.Trim() + "' and division_code='" + div_code + "'";
    //                    SqlDataAdapter da = new SqlDataAdapter(command);
    //                    DataTable dt = new DataTable();
    //                    da.Fill(dt);
    //                    StrCompPro_code = dt.Rows[0][0].ToString();
    //                    StrCompProSlno_Set += StrCompPro_code + "/";
    //                }


    //                SqlCommand command2 = conn.CreateCommand();
    //                command2.CommandText = "select Comp_Sl_No from Mas_Competitor where Comp_Name='" + columns[1].Trim() + "' and division_code='" + div_code + "'";
    //                SqlDataAdapter da2 = new SqlDataAdapter(command2);
    //                DataTable dt2 = new DataTable();
    //                da2.Fill(dt2);
    //                StrComp_Code = dt2.Rows[0][0].ToString();



    //                string strQry2 = " insert into Map_Competitor_Product (Comp_Sl_No,Comp_Name,Comp_Prd_Sl_No,Comp_Prd_name,Created_Date,Division_Code,Active_Flag ) " +
    //                                 " VALUES(  '" + StrComp_Code.Trim() + "', '" + columns[1].Trim() + "','" + StrCompProSlno_Set.Trim() + "','" + columns[2].Trim() + "' ," +
    //                                 " getdate(),'" + div_code + "',0)";
    //                SqlCommand cmd2 = new SqlCommand(strQry2, conn);
    //                cmd2.ExecuteNonQuery();
    //                StrCompProSlno_Set = string.Empty;

    //                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Competitor info Uploaded Successfully...!');window.location='Competitor_Upload.aspx'</script>");

    //            }
    //            else
    //            {
    //                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Competitor name Exists...!');window.location='Competitor_Upload.aspx'</script>");

    //            }
    //            conn.Close();
    //        }

    //    }
    //    catch (Exception ex)
    //    {
    //        Console.WriteLine("Commit Exception Type: {0}", ex.GetType());
    //        Console.WriteLine("Message: {0}", ex.Message);
    //        try
    //        {

    //        }
    //        catch (Exception ex2)
    //        {
    //            Console.WriteLine("Rollback Exception Type: {0}", ex2.GetType());
    //            Console.WriteLine("  Message: {0}", ex2.Message);
    //        }
    //        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Eror Exist .Kindly resubmit again');window.location='Competitor_Upload.aspx'</script>");
    //    }
    //}
    private void InsertData()
    {
        string StrCompProSlno_Set = string.Empty;
        string StrCompPro_code = string.Empty;
        string StrComp_Code = string.Empty;
        string StrComp_Exist = string.Empty;
        string StrComp_Exist1 = string.Empty;

        string StrComp_Exist2 = string.Empty;
        string StrComp_Exist3 = string.Empty;
        string StrComp_Exist4 = string.Empty;
        string StrComp_Exist5 = string.Empty;

        try
        {
            for (int i = 0; i < Dt.Rows.Count; i++)
            {
                DataRow row = Dt.Rows[i];
                int columnCount = Dt.Columns.Count;
                string[] columns = new string[columnCount];
                for (int j = 0; j < columnCount; j++)
                {
                    columns[j] = row[j].ToString();
                }


                //Product pro = new Product();
                //int compslno = pro.GetCompCode();


                conn.Open();

                SqlCommand commandComp = conn.CreateCommand();
                commandComp.CommandText = "select count(Comp_Name) from Mas_Competitor where Comp_Name='" + columns[1].Trim() + "' and division_code='" + div_code + "' and Active_Flag=0";
                SqlDataAdapter da_comm = new SqlDataAdapter(commandComp);
                DataTable dt_comm = new DataTable();
                da_comm.Fill(dt_comm);
                StrComp_Exist = dt_comm.Rows[0][0].ToString();
                if (StrComp_Exist == "0")
                {

                    string sql = "insert into Mas_Competitor (Comp_Name,Division_Code,Active_Flag,Created_Date ) " +
                         " VALUES( '" + columns[1].Trim() + "', '" + div_code + "', '0', getdate())";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.ExecuteNonQuery();

                }

                SqlCommand commandComp1 = conn.CreateCommand();
                commandComp1.CommandText = "select count(Comp_Prd_Name) from Mas_Competitor_Product where Comp_Prd_name='" + columns[2].Trim() + "' and division_code='" + div_code + "' and Active_Flag=0";
                SqlDataAdapter da_comm1 = new SqlDataAdapter(commandComp1);
                DataTable dt_comm1 = new DataTable();
                da_comm1.Fill(dt_comm1);
                StrComp_Exist1 = dt_comm1.Rows[0][0].ToString();

                if(StrComp_Exist1 == "0")
                {
                    string sql = "insert into Mas_Competitor_Product (Comp_Prd_Name,Division_Code,Active_Flag,Created_Date) " +
                         " VALUES( '" + columns[2].Trim() + "', '" + div_code + "', '0', getdate())";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.ExecuteNonQuery();
                }

                SqlCommand commandComp2 = conn.CreateCommand();
                commandComp2.CommandText = "select count(Comp_Name) from Map_Competitor_Product where Comp_Name='" + columns[1].Trim() + "' and division_code='" + div_code + "' and Active_Flag=0";
                SqlDataAdapter da_comm2 = new SqlDataAdapter(commandComp2);
                DataTable dt_comm2 = new DataTable();
                da_comm2.Fill(dt_comm2);
                StrComp_Exist2 = dt_comm2.Rows[0][0].ToString();

                if (StrComp_Exist2 == "0")
                {
                    SqlCommand commandComp3 = conn.CreateCommand();
                    commandComp3.CommandText = "select Comp_Sl_No from Mas_Competitor where Comp_Name='" + columns[1].Trim() + "' and division_code='" + div_code + "' and Active_Flag=0";
                    SqlDataAdapter da_comm3 = new SqlDataAdapter(commandComp3);
                    DataTable dt_comm3 = new DataTable();
                    da_comm3.Fill(dt_comm3);
                    StrComp_Exist3 = dt_comm3.Rows[0][0].ToString();


                    string sql = "insert into Map_Competitor_Product (Comp_Sl_No,Comp_Name,Division_Code,Active_Flag,Created_Date) " +
                         " VALUES('" + StrComp_Exist3 + "','" + columns[1].Trim() + "', '" + div_code + "', '0', getdate())";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.ExecuteNonQuery();

                    SqlCommand commandComp4 = conn.CreateCommand();
                    commandComp4.CommandText = "select Comp_Prd_Sl_No,Comp_Prd_name from Mas_Competitor_Product where Comp_Prd_name='" + columns[2].Trim() + "' and division_code='" + div_code + "' and Active_Flag=0";
                    SqlDataAdapter da_comm4 = new SqlDataAdapter(commandComp4);
                    DataTable dt_comm4 = new DataTable();
                    da_comm4.Fill(dt_comm4);
                    StrComp_Exist4 = dt_comm4.Rows[0][0].ToString();
                    StrComp_Exist5 = dt_comm4.Rows[0][1].ToString();


                    string sql11 = "UPDATE Map_Competitor_Product SET Comp_Prd_Sl_No='" + StrComp_Exist4 + "',Comp_Prd_name='" + StrComp_Exist5 + "' WHERE Comp_Name='" + columns[1].Trim() + "'";

                    SqlCommand cmd11 = new SqlCommand(sql11, conn);
                    cmd11.ExecuteNonQuery();

                }
                else
                {
                    SqlCommand commandComp4 = conn.CreateCommand();
                    commandComp4.CommandText = "select Comp_Prd_Sl_No,Comp_Prd_name from Mas_Competitor_Product where Comp_Prd_name='" + columns[2].Trim() + "' and division_code='" + div_code + "' and Active_Flag=0";
                    SqlDataAdapter da_comm4 = new SqlDataAdapter(commandComp4);
                    DataTable dt_comm4 = new DataTable();
                    da_comm4.Fill(dt_comm4);
                    StrComp_Exist4 = dt_comm4.Rows[0][0].ToString();
                    StrComp_Exist5 = dt_comm4.Rows[0][1].ToString();

                    string sql1 = "UPDATE Map_Competitor_Product SET Comp_Prd_Sl_No=Comp_Prd_Sl_No+'/'+'" + StrComp_Exist4 + "',Comp_Prd_name=Comp_Prd_name+'/'+'" + StrComp_Exist5 + "' WHERE Comp_Name='" + columns[1].Trim() + "'";

                    SqlCommand cmd1 = new SqlCommand(sql1, conn);
                    cmd1.ExecuteNonQuery();

                }
                if (columns[3] != "")
                {

                
                    string[] ourproduct_set = columns[3].Split('/');
                    foreach (string prdlst in ourproduct_set)
                    {
                        if (prdlst != "")
                        {
                            SqlCommand command = conn.CreateCommand();
                            command.CommandText = "select Product_Code_SlNo,Product_Detail_Name from mas_product_detail where  Map_Product_Code='" + prdlst.Trim() + "' and division_code='" + div_code + "' and product_active_flag=0";
                            SqlDataAdapter da = new SqlDataAdapter(command);
                            DataTable dt = new DataTable();
                            da.Fill(dt);
                            StrCompPro_code = dt.Rows[0][0].ToString();
                            string StrCompPro_name = dt.Rows[0][1].ToString();
                            //StrCompProSlno_Set += StrCompPro_code + "/";

                            SqlCommand command1 = conn.CreateCommand();
                            command1.CommandText = "select  count(Our_prd_code) from Map_OurPrd_CompetitorPrd where  Our_prd_code='" + StrCompPro_code + "' and division_code='" + div_code + "' and Active_flag=0";
                            SqlDataAdapter da1 = new SqlDataAdapter(command1);
                            DataTable dt1 = new DataTable();
                            da1.Fill(dt1);
                            string StrCompPro_code1 = dt1.Rows[0][0].ToString();

                            if (StrCompPro_code1 == "0")
                            {

                                //SqlCommand command11 = conn.CreateCommand();
                                //command11.CommandText = "select  count(Our_prd_code) from Map_OurPrd_CompetitorPrd where  Our_prd_code='" + StrCompPro_code + "' and division_code='" + div_code + "' and Active_flag=1";
                                //SqlDataAdapter da11 = new SqlDataAdapter(command11);
                                //DataTable dt11 = new DataTable();
                                //da11.Fill(dt11);
                                //string StrCompPro_code11 = dt11.Rows[0][0].ToString();
                                //if(StrCompPro_code11 == "1")
                                //{
                                //    string sql21 = "delete from Map_OurPrd_CompetitorPrd where Our_prd_code='" + StrCompPro_code + "' and Active_flag=1 and division_code='" + div_code + "' ";
                                //    SqlCommand cmd21 = new SqlCommand(sql21, conn);
                                //    cmd21.ExecuteNonQuery();
                                //}

                                SqlCommand command6 = conn.CreateCommand();
                                command6.CommandText = "SELECT isnull(max(Sl_No)+1,'1') Sl_No from Map_OurPrd_CompetitorPrd";
                                SqlDataAdapter da6 = new SqlDataAdapter(command6);
                                DataTable dt6 = new DataTable();
                                da6.Fill(dt6);
                                string Sl_No = dt6.Rows[0][0].ToString();


                                string sql = "insert into Map_OurPrd_CompetitorPrd (Sl_No,Our_prd_code,Our_prd_name,Division_Code,Active_Flag,Created_Date) " +
                                 " VALUES('" + Sl_No + "','" + StrCompPro_code + "','" + StrCompPro_name + "', '" + div_code + "', '0', getdate())";
                                SqlCommand cmd = new SqlCommand(sql, conn);
                                cmd.ExecuteNonQuery();


                                SqlCommand commandComp5 = conn.CreateCommand();
                                commandComp5.CommandText = "select Comp_Sl_No,Comp_Name from Mas_Competitor where Comp_Name='" + columns[1].Trim() + "' and division_code='" + div_code + "' and Active_Flag=0";
                                SqlDataAdapter da_comm5 = new SqlDataAdapter(commandComp5);
                                DataTable dt_comm5 = new DataTable();
                                da_comm5.Fill(dt_comm5);
                                string StrComp_Exist6 = dt_comm5.Rows[0][0].ToString();
                                string StrComp_Exist7 = dt_comm5.Rows[0][1].ToString();


                                SqlCommand commandComp6 = conn.CreateCommand();
                                commandComp6.CommandText = "select Comp_Prd_Sl_No,Comp_Prd_Name from Mas_Competitor_Product  where Comp_Prd_name='" + columns[2].Trim() + "' and division_code='" + div_code + "' and Active_Flag=0";
                                SqlDataAdapter da_comm6 = new SqlDataAdapter(commandComp6);
                                DataTable dt_comm6 = new DataTable();
                                da_comm6.Fill(dt_comm6);
                                string StrComp_Exist8 = dt_comm6.Rows[0][0].ToString();
                                string StrComp_Exist9 = dt_comm6.Rows[0][1].ToString();

                                string ourprdmap = StrComp_Exist8 + '#' + StrComp_Exist9 + '~' + StrComp_Exist6 + '$' + StrComp_Exist7;

                                string sql2 = "UPDATE Map_OurPrd_CompetitorPrd SET Competitor_Prd_bulk='" + ourprdmap + "'+'/', Competitor_prd_code='" + StrComp_Exist8 + "'+'/',Competitor_prd_name='" + StrComp_Exist9 + "'+'/',Competitor_code='" + StrComp_Exist6 + "'+'/',Competitor_name='" + StrComp_Exist7 + "'+'/' WHERE Our_prd_code='" + StrCompPro_code + "' and division_code='" + div_code + "' and Active_Flag=0";
                                SqlCommand cmd2 = new SqlCommand(sql2, conn);
                                cmd2.ExecuteNonQuery();


                            }
                            else
                            {

                                SqlCommand commandComp7 = conn.CreateCommand();
                                commandComp7.CommandText = "select Comp_Sl_No,Comp_Name from Mas_Competitor where Comp_Name='" + columns[1].Trim() + "' and division_code='" + div_code + "' and Active_Flag=0";
                                SqlDataAdapter da_comm7 = new SqlDataAdapter(commandComp7);
                                DataTable dt_comm7 = new DataTable();
                                da_comm7.Fill(dt_comm7);
                                string StrComp_Exist10 = dt_comm7.Rows[0][0].ToString();
                                string StrComp_Exist11 = dt_comm7.Rows[0][1].ToString();


                                SqlCommand commandComp8 = conn.CreateCommand();
                                commandComp8.CommandText = "select Comp_Prd_Sl_No,Comp_Prd_Name from Mas_Competitor_Product  where Comp_Prd_name='" + columns[2].Trim() + "' and division_code='" + div_code + "' and Active_Flag=0";
                                SqlDataAdapter da_comm8 = new SqlDataAdapter(commandComp8);
                                DataTable dt_comm8 = new DataTable();
                                da_comm8.Fill(dt_comm8);
                                string StrComp_Exist12 = dt_comm8.Rows[0][0].ToString();
                                string StrComp_Exist13 = dt_comm8.Rows[0][1].ToString();

                                string ourprdmap1 = StrComp_Exist12 + '#' + StrComp_Exist13 + '~' + StrComp_Exist10 + '$' + StrComp_Exist11;

                                string sql3 = "UPDATE Map_OurPrd_CompetitorPrd SET Competitor_Prd_bulk=Competitor_Prd_bulk+'" + ourprdmap1 + "'+'/',Competitor_prd_code=Competitor_prd_code+'" + StrComp_Exist12 + "'+'/',Competitor_prd_name=Competitor_prd_name+'" + StrComp_Exist13 + "'+'/',Competitor_code=Competitor_code+'" + StrComp_Exist10 + "'+'/',Competitor_name=Competitor_name+'" + StrComp_Exist11 + "'+'/' WHERE Our_prd_code='" + StrCompPro_code + "' and division_code='" + div_code + "' and Active_Flag=0";
                                SqlCommand cmd3 = new SqlCommand(sql3, conn);
                                cmd3.ExecuteNonQuery();

                            }
                        }
                    }
                    

                }
                conn.Close();
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Competitor info Uploaded Successfully...!');window.location='Competitor_Upload.aspx'</script>");
            }
            
        }
        catch (Exception ex)
        {
            Console.WriteLine("Commit Exception Type: {0}", ex.GetType());
            Console.WriteLine("Message: {0}", ex.Message);
            try
            {

            }
            catch (Exception ex2)
            {
                Console.WriteLine("Rollback Exception Type: {0}", ex2.GetType());
                Console.WriteLine("  Message: {0}", ex2.Message);
            }
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Eror Exist .Kindly resubmit again');window.location='Competitor_Upload.aspx'</script>");
        }
    }
    protected void lnkDownload_Click(object sender, EventArgs e)
    {
        try
        {

            Response.ContentType = "application/vnd.ms-excel";
            string fileName = Server.MapPath("~\\Document\\UPL_Competitor_Bulk.xlsx");
            Response.AppendHeader("Content-Disposition", "attachment; filename=UPL_Competitor_Bulk.xlsx");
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