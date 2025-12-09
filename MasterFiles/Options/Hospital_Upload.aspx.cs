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

public partial class MasterFiles_Options_Hospital_Upload : System.Web.UI.Page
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
            menu1.FindControl("btnBack").Visible = false;

            getHosSpec();
            FillCls();
            GetSugery();
            GetSegment();

            if (Session["div_code"].ToString() == "38")
            {
                rptSpec.Visible = true;
                rptcls.Visible = true;
                rptSegment.Visible = true;
                rptSurgery.Visible = true;

            }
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

        if (Session["div_code"].ToString() == "38")
        {
            InsertData_Qubix();
        }
        else
        {
            InsertData();
        }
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
            SalesForce sf = new SalesForce();
            dsSalesForce = sf.getSfCode_Upload(columns[1].Trim(), div_code);
            if (dsSalesForce.Tables[0].Rows.Count > 0)
            {
                strUsername = dsSalesForce.Tables[0].Rows[0][0].ToString();
            }
            Territory terr = new Territory();
            int terrcode = terr.GetterrCode();
            Hospital Hos = new Hospital();
            int Hospital_Code = Hos.GetHospitalCode();
            ListedDR lstDR = new ListedDR();
            //DataSet dslstDR = new DataSet();
            //dslstDR = lstDR.GetTerritory_Code(columns[8]);
            //if (dslstDR.Tables[0].Rows.Count > 0)
            //{
            //    StrTerritory_Code = dslstDR.Tables[0].Rows[0][0].ToString();
            //}
            DataSet dslstDR = new DataSet();
            if (columns[12].Trim() != "")
            {
                dslstDR = lstDR.GetTerritory_Upload(columns[12].Trim(), strUsername.Trim(), div_code);
                if (dslstDR.Tables[0].Rows.Count > 0)
                {
                    StrTerritory_Code = dslstDR.Tables[0].Rows[0][0].ToString();
                }
            }
            conn.Open();
            if ((dsSalesForce.Tables[0].Rows.Count > 0))
            {
                if (dslstDR.Tables[0].Rows.Count == 0)
                {
                    string strQry = "insert into Mas_Territory_Creation (Territory_Code,Territory_Name,Territory_Cat,Territory_Sname,division_code, " +
                  " SF_Code,Territory_Active_Flag,Created_date) " +
                  " VALUES('" + terrcode + "', '" + columns[12].Trim() + "' ,'1', null, " +
                  " '" + div_code + "', '" + strUsername + "', 0, getdate())";
                    SqlCommand cmd1 = new SqlCommand(strQry, conn);
                    cmd1.ExecuteNonQuery();

                    string strQry2 = "insert into Mas_Territory_Creation_One (Territory_Code,Territory_Name,Territory_Cat,Territory_Sname,division_code, " +
                  " SF_Code,Territory_Active_Flag,Created_date) " +
                  " VALUES('" + terrcode + "', '" + columns[12].Trim() + "' ,'1', null, " +
                  " '" + div_code + "', '" + strUsername + "', 0, getdate())";
                    SqlCommand cmd2 = new SqlCommand(strQry2, conn);
                    cmd2.ExecuteNonQuery();
                }

                dslstDR = lstDR.GetTerritory_Upload(columns[12].Trim(), strUsername, div_code);
                if (dslstDR.Tables[0].Rows.Count > 0)
                {
                    StrTerritory_Code = dslstDR.Tables[0].Rows[0][0].ToString();
                }
                string sql = "insert into Mas_Hospital (Hospital_Code,Hospital_Name,Hospital_Address1,Hospital_Address2,Hospital_Phone,Hospital_Mobile,Hospital_Contact,Hospital_PinCode,Hospital_EMail,Hospital_Address3,Hospital_Contact_Desgn, Territory_Code, " +
                     " Division_Code, Sf_Code, Hospital_Active_Flag, Created_Date) " +
                     " VALUES('" + Hospital_Code + "', '" + columns[2].Trim() + "', '" + columns[3].Trim() + "', '" + columns[4].Trim() + "', '" + columns[5].Trim() + "', " +
                     " '" + columns[6].Trim() + "', '" + columns[7].Trim() + "', '" + columns[8].Trim() + "', '" + columns[9].Trim() + "', '" + columns[10].Trim() + "', '" + columns[11].Trim() + "',  '" + StrTerritory_Code + "', '" + div_code + "','" + strUsername + "', 0, getdate())";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.ExecuteNonQuery();
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Hospital Uploaded Sucessfully');</script>");

            }
            conn.Close();
        }
    }


    private void InsertData_Qubix()
    {
        string strUploadMessage = string.Empty;
        string StrSpec_Code = string.Empty;
        string StrTerritory_Code = string.Empty;
        string StrCat_Code = string.Empty;
        string StrCls_Code = string.Empty;
        string strUsername = string.Empty;
        string StrSegment_Code = string.Empty;
        string StrSurgery_Code = string.Empty;
        string StrHosSpcl_Code = string.Empty;

        string StrCls_Name = string.Empty;
        string StrSegment_Name = string.Empty;
        string StrSurgery_Name = string.Empty;
        string StrHosSpcl_Name = string.Empty;

        for (int i = 0; i < Dt.Rows.Count; i++)
        {
            DataRow row = Dt.Rows[i];
            int columnCount = Dt.Columns.Count;
            string[] columns = new string[columnCount];
            for (int j = 0; j < columnCount; j++)
            {
                columns[j] = row[j].ToString();
            }
            SalesForce sf = new SalesForce();
            ListedDR lstDR = new ListedDR();

            dsSalesForce = sf.getSfCode_Upload(columns[1].Trim(), div_code);
            if (dsSalesForce.Tables[0].Rows.Count > 0)
            {
                strUsername = dsSalesForce.Tables[0].Rows[0][0].ToString();
            }

            DataSet dslstCls = new DataSet();
            dslstCls = lstDR.GetClass_Code(columns[25].Trim(), div_code);
            if (dslstCls.Tables[0].Rows.Count > 0)
            {
                StrCls_Code = dslstCls.Tables[0].Rows[0][0].ToString();
                StrCls_Name = dslstCls.Tables[0].Rows[0][1].ToString();
            }

            DataSet dslstSegmnt = new DataSet();
            dslstSegmnt = lstDR.GetSegmnt_Code(columns[26].Trim(), div_code);
            if (dslstSegmnt.Tables[0].Rows.Count > 0)
            {
                StrSegment_Code = dslstSegmnt.Tables[0].Rows[0][0].ToString();
                StrSegment_Name = dslstSegmnt.Tables[0].Rows[0][1].ToString();
            }

            DataSet dslstSurgry = new DataSet();
            dslstSurgry = lstDR.GetSurgery_Code(columns[27].Trim(), div_code);
            if (dslstSurgry.Tables[0].Rows.Count > 0)
            {
                StrSurgery_Code = dslstSurgry.Tables[0].Rows[0][0].ToString();
                StrSurgery_Name = dslstSurgry.Tables[0].Rows[0][1].ToString();
            }

            DataSet dslstHos_Spec = new DataSet();
            dslstHos_Spec = lstDR.GetHos_Spcl_Code(columns[28].Trim(), div_code);
            if (dslstHos_Spec.Tables[0].Rows.Count > 0)
            {
                StrHosSpcl_Code = dslstHos_Spec.Tables[0].Rows[0][0].ToString();
                StrHosSpcl_Name = dslstHos_Spec.Tables[0].Rows[0][1].ToString();
            }

            Territory terr = new Territory();
            int terrcode = terr.GetterrCode();
            Hospital Hos = new Hospital();
            int Hospital_Code = Hos.GetHospitalCode();

            //DataSet dslstDR = new DataSet();
            //dslstDR = lstDR.GetTerritory_Code(columns[8]);
            //if (dslstDR.Tables[0].Rows.Count > 0)
            //{
            //    StrTerritory_Code = dslstDR.Tables[0].Rows[0][0].ToString();
            //} 

            DataSet dslstDR = new DataSet();
            if (columns[12].Trim() != "")
            {
                dslstDR = lstDR.GetTerritory_Upload(columns[12].Trim(), strUsername.Trim(), div_code);
                if (dslstDR.Tables[0].Rows.Count > 0)
                {
                    StrTerritory_Code = dslstDR.Tables[0].Rows[0][0].ToString();
                }
            }
            conn.Open();
            //dslstCls,dslstSegmnt,dslstSurgry,dslstHos_Spec
            if ((dsSalesForce.Tables[0].Rows.Count > 0) && (dslstCls.Tables[0].Rows.Count > 0) && (dslstSegmnt.Tables[0].Rows.Count > 0) && (dslstSurgry.Tables[0].Rows.Count > 0) && (dslstHos_Spec.Tables[0].Rows.Count > 0))
            {

                using (SqlConnection connection = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString))
                {
                    connection.Open();
                    SqlCommand command = connection.CreateCommand();
                    SqlTransaction transaction;
                    transaction = connection.BeginTransaction();
                    command.Connection = connection;
                    command.Transaction = transaction;
                    try
                    {
                        DataSet dsleave = new DataSet();
                        SqlConnection con1 = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);

                        if (dslstDR.Tables[0].Rows.Count == 0)
                        {
                            command.CommandText = "insert into Mas_Territory_Creation (Territory_Code,Territory_Name,Territory_Cat,Territory_Sname,division_code, " +
                          " SF_Code,Territory_Active_Flag,Created_date) " +
                          " VALUES('" + terrcode + "', '" + columns[12].Trim() + "' ,'1', null, " +
                          " '" + div_code + "', '" + strUsername + "', 0, getdate())";
                            command.CommandTimeout = 600;
                            command.ExecuteNonQuery();
                        }

                        dslstDR = lstDR.GetTerritory_Upload(columns[12].Trim(), strUsername, div_code);
                        if (dslstDR.Tables[0].Rows.Count > 0)
                        {
                            StrTerritory_Code = dslstDR.Tables[0].Rows[0][0].ToString();
                        }
                        command.CommandText = "insert into Mas_Hospital (Hospital_Code,Hospital_Name,Hospital_Address1,Hospital_Address2,Hospital_Phone,Hospital_Mobile,Hospital_Contact,Hospital_PinCode,Hospital_EMail,Hospital_Address3,Hospital_Contact_Desgn, Territory_Code, " +
                             " Division_Code, Sf_Code, Hospital_Active_Flag, Created_Date " +
                             "  , class, Class_Short_Name,Hos_Seg_Code,Hos_Seg_SName,Hos_Spec_Code,Hos_Spec_SName,Hos_Surg_Code,Hos_Surg_SName,City,LeadId,Google_Hospital,Lat,Long, " +
                             " Total_Bed,Total_Surgery,Surgery_Package,NABH_Certified,Using_ERP,Insurance_Linked,Invasive,GPSAddress " +
                             "  ) " +
                             " VALUES('" + Hospital_Code + "', '" + columns[2].Trim() + "', '" + columns[3].Trim() + "', '" + columns[4].Trim() + "', '" + columns[5].Trim() + "', " +
                             " '" + columns[6].Trim() + "', '" + columns[7].Trim() + "', '" + columns[8].Trim() + "', '" + columns[9].Trim() + "', '" + columns[10].Trim() + "', '" + columns[11].Trim() + "',  '" + StrTerritory_Code + "', '" + div_code + "','" + strUsername + "', 0, getdate() " +
                             " ,  '" + StrCls_Code + "',  '" + StrCls_Name + "',  '" + StrSegment_Code + "',  '" + StrSegment_Name + "',  '" + StrHosSpcl_Code + "',  '" + StrHosSpcl_Name + "',  '" + StrSurgery_Code + "',  '" + StrSurgery_Name + "',  '" + columns[16].Trim() + "',  '" + columns[13].Trim() + "',  '" + columns[14].Trim() + "',  '" + columns[17].Trim() + "',  '" + columns[18].Trim() + "'  " +
                            "  ,  '" + columns[19].Trim() + "',  '" + columns[20].Trim() + "',  '" + columns[21].Trim() + "',  '" + columns[22].Trim() + "',  '" + columns[23].Trim() + "',  '" + columns[24].Trim() + "',  '" + columns[25].Trim() + "',  '" + columns[15].Trim() + "'" +
                             " )";
                        command.CommandTimeout = 600;
                        command.ExecuteNonQuery();

                        transaction.Commit();
                        connection.Close();

                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Hospital Uploaded Sucessfully');</script>");

                    }
                    catch (Exception ex)
                    {
                        Console.WriteLine("Commit Exception Type: {0}", ex.GetType());
                        Console.WriteLine("  Message: {0}", ex.Message);

                        // Attempt to roll back the transaction.
                        try
                        {
                            transaction.Rollback();
                        }
                        catch (Exception ex2)
                        {
                            Console.WriteLine("Rollback Exception Type: {0}", ex2.GetType());
                            Console.WriteLine("  Message: {0}", ex2.Message);
                        }
                    }
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Error Exists!');</script>");
                }


            }
            else
            {

                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Doctor List Invalid');</script>");

                strUploadMessage = "Hospital List Invalid";
                conn.Close();
                break;
            }
            conn.Close();
        }
    }


    protected void lnkDownload_Click(object sender, EventArgs e)
    {
        try
        {
            string fileName = string.Empty;
            Response.ContentType = "application/vnd.ms-excel";
            if (Session["div_code"].ToString() == "38")
            {
                fileName = Server.MapPath("~\\Document\\UPL_Hospital_Bulk_Qubix.xlsx");  //UPL_Hospital_Bulk_Qubix
                Response.AppendHeader("Content-Disposition", "attachment; filename=UPL_Hospital_Bulk_Qubix.xlsx");
            }
            else
            {
                fileName = Server.MapPath("~\\Document\\UPL_Hospital_Bulk.xlsx");
                Response.AppendHeader("Content-Disposition", "attachment; filename=UPL_Hospital_Bulk.xlsx");
            }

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


    private void getHosSpec()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.getHosSpec(div_code);
        if (dsListedDR.Tables[0].Rows.Count > 0)
        {
            rptSpec.DataSource = dsListedDR;
            rptSpec.DataBind();
        }
        else
        {
            rptSpec.DataSource = dsListedDR;
            rptSpec.DataBind();
        }

    }
    private void FillCls()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.Class_doc(div_code);
        if (dsListedDR.Tables[0].Rows.Count > 0)
        {
            rptcls.DataSource = dsListedDR;
            rptcls.DataBind();
        }
        else
        {
            rptcls.DataSource = dsListedDR;
            rptcls.DataBind();
        }
    }


    private void GetSugery()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.GetSugery(div_code);
        if (dsListedDR.Tables[0].Rows.Count > 0)
        {
            rptSurgery.DataSource = dsListedDR;
            rptSurgery.DataBind();
        }
        else
        {
            rptSurgery.DataSource = dsListedDR;
            rptSurgery.DataBind();
        }
    }


    private void GetSegment()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.GetSegment(div_code);
        if (dsListedDR.Tables[0].Rows.Count > 0)
        {
            rptSegment.DataSource = dsListedDR;
            rptSegment.DataBind();
        }

        else
        {
            rptSegment.DataSource = dsListedDR;
            rptSegment.DataBind();
        }
    }

}
