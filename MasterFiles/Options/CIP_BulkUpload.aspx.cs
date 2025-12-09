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
public partial class MasterFiles_Options_CIP_BulkUpload : System.Web.UI.Page
{
    string div_code = string.Empty;
    DataSet dsSalesForce = new DataSet();
    string strSf_Code = string.Empty;
    DataTable dtListed = null;
    DataSet dsListedDR = null;
    string sfCode = string.Empty;

    SqlConnection conn = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
    DataSet ds = new DataSet();
    DataTable Dt = new DataTable();
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sfCode = Session["sf_code"].ToString();
        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;
            //FillReporting();
            FillDept();
            FillDesig();
            FillQual();
            FillCls();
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
    private void InsertData()
    {
        try
        {
            if (FlUploadcsv.HasFile)
            {
                string StrDept_Code = string.Empty;
                string StrTerritory_Code = string.Empty;
                string StrDesig_Code = string.Empty;
                string StrCls_Code = string.Empty;
                string strUsername = string.Empty;
                string Doc_Type = string.Empty;
                string StrQua_Code = string.Empty;
                string StrDept_SName = string.Empty;
                string StrDesig_SName = string.Empty;
                string StrCls_SName = string.Empty;
                string StrQua_SName = string.Empty;
                string strUploadMessage = string.Empty;
                int Cip_Id;
                string Terr_Cat = string.Empty;
                DataSet dsHos = new DataSet();
                for (int i = 0; i < Dt.Rows.Count; i++)
                {
                    DataRow row = Dt.Rows[i];
                    int columnCount = Dt.Columns.Count;
                    string[] columns = new string[columnCount];
                    //   strSf_Code=columns[2].Trim();
                    for (int j = 0; j < columnCount; j++)
                    {
                        columns[j] = row[j].ToString().Trim();
                    }


                    SalesForce sf = new SalesForce();

                    DataSet dsGetLstDocName = new DataSet();
                    Doctor doc = new Doctor();
                    ListedDR lstDR = new ListedDR();

                    dsSalesForce = sf.getSfCode_Upload(columns[1].Trim(), div_code);
                    if (dsSalesForce.Tables[0].Rows.Count > 0)
                    {
                        strUsername = dsSalesForce.Tables[0].Rows[0][0].ToString();
                    }

                    DataSet dslstDR = new DataSet();
                    dslstDR = lstDR.GetTerritory_Upload(columns[9].Trim(), strUsername, div_code);

                    if (dslstDR.Tables[0].Rows.Count > 0)
                    {
                        StrTerritory_Code = dslstDR.Tables[0].Rows[0][0].ToString();
                    }
                    DataSet dslstDept = new DataSet();
                    dslstDept = doc.getDepartCIP_Upl_SN(div_code ,columns[12].Trim());
                    if (dslstDept.Tables[0].Rows.Count > 0)
                    {
                        StrDept_Code = dslstDept.Tables[0].Rows[0][0].ToString();
                        StrDept_SName = dslstDept.Tables[0].Rows[0][1].ToString();
                    }

                    DataSet dsdesig = new DataSet();
                    dsdesig = doc.getDesigCIP_Upl_SN(div_code, columns[11].Trim());
                    if (dsdesig.Tables[0].Rows.Count > 0)
                    {
                        StrDesig_Code = dsdesig.Tables[0].Rows[0][0].ToString();
                        StrDesig_SName = dsdesig.Tables[0].Rows[0][1].ToString();
                    }
                    DataSet dslstQua = new DataSet();
                    dslstQua = doc.getCipQual_Upl_SN(div_code,columns[13].Trim());
                    if (dslstQua.Tables[0].Rows.Count > 0)
                    {
                        StrQua_Code = dslstQua.Tables[0].Rows[0][0].ToString();
                        StrQua_SName = dslstQua.Tables[0].Rows[0][1].ToString();
                    }

                    DataSet dslstCls = new DataSet();
                    dslstCls = lstDR.GetClass_Code(columns[10].Trim(),div_code);
                    if (dslstCls.Tables[0].Rows.Count > 0)
                    {
                        StrCls_Code = dslstCls.Tables[0].Rows[0][0].ToString();
                        StrCls_SName = dslstCls.Tables[0].Rows[0][1].ToString();
                    }
                    conn.Open();
                    Territory terr = new Territory();
                    int terrcode = terr.GetterrCode();
                    if (dslstDR.Tables[0].Rows.Count == 0)
                    {
                      
                        string strQry = "insert into Mas_Territory_Creation (Territory_Code,Territory_Name,Territory_Cat,Territory_Sname,division_code, " +
                            " SF_Code,Territory_Active_Flag,Created_date) " +
                            " VALUES('" + terrcode + "', '" + columns[9].Trim() + "' , '1' , null, " +
                            " '" + div_code + "', '" + strUsername + "', 0, getdate())";
                        SqlCommand cmd1 = new SqlCommand(strQry, conn);
                        cmd1.CommandTimeout = 600;
                        cmd1.ExecuteNonQuery();
                    }

                    DataSet dsTerritory = new DataSet();
                    string strTerritoryName = "";
                    dsTerritory = lstDR.getListedDr_TerritoryName(columns[9].Trim(), strUsername);
                    if (dsTerritory.Tables[0].Rows.Count > 0)
                    {
                        strTerritoryName = dsTerritory.Tables[0].Rows[0][0].ToString();
                    }

                    //if (chkDeact.Checked == true)
                    //{
                    //    conn.Open();
                    //    string sql = "update Mas_ListedDr set ListedDr_Active_Flag = 1,listeddr_deactivate_date = getdate() where ListedDr_Active_Flag =0 and Division_Code = '" + div_code + "' and SF_Code = '" + strUsername + "' ";
                    //    SqlCommand cmd = new SqlCommand(sql, conn);
                    //    cmd.ExecuteNonQuery();
                    //    conn.Close();
                    //}






                    if ((dsSalesForce.Tables[0].Rows.Count > 0) && (dslstDept.Tables[0].Rows.Count > 0) && (dsdesig.Tables[0].Rows.Count > 0) && (dslstCls.Tables[0].Rows.Count > 0) && (dslstQua.Tables[0].Rows.Count > 0))
                        {
                           


                            dslstDR = lstDR.GetTerritory_Upload(columns[9].Trim(), strUsername, div_code);
                            if (dslstDR.Tables[0].Rows.Count > 0)
                            {
                                StrTerritory_Code = dslstDR.Tables[0].Rows[0][0].ToString();
                            }
                            // columns[2] = columns[2].Replace("  ", " ");
                           
                            ListedDR objListedDR = new ListedDR();
                            Cip_Id = objListedDR.GetCIPCode();
                            string sql = "insert into Mas_CIP (id,sf_code,division_code,name,Cls_code,Type,Desig_code,Designation_Name,Depart_code,Department_Name,Mobile,Doc_QuaCode,Qua_Name,Email_Work,Address1,Address2, " +
                             "Address3,Territory_Code,Territory_Name,Hospital_Code,Hospital_Name,ActiveFlg,Created_Date)values" +
                             "('" + Cip_Id + "','" + strUsername + "','" + div_code + "','" + columns[2].Trim() + "','" + StrCls_Code.Trim() + "','" + StrCls_SName.Trim() + "','" + StrDesig_Code.Trim() + "','" + StrDesig_SName.Trim() + "','" + StrDept_Code + "','" + StrDept_SName + "','" + columns[8].Trim() + "','" + StrQua_Code + "','" + StrQua_SName + "'," +
                             "'" + columns[7].Trim() + "','" + columns[3].Trim() + "','" + columns[4].Trim() + "','" + columns[5].Trim() + '/' + columns[6].Trim() + "','" + StrTerritory_Code + "','" + columns[9].Trim() + "','" + columns[14].Trim() + "','','0',getdate())";
                            SqlCommand cmd = new SqlCommand(sql, conn);
                            cmd.CommandTimeout = 600;
                            cmd.ExecuteNonQuery();

                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('CIP Uploaded Sucessfully');</script>");
                            conn.Close();
                            
                        
                        }
                        else
                        {


                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('CIP List Invalid');</script>");

                            strUploadMessage = "CIP List Invalid";
                            conn.Close();
                            break;
                        }


                    }
                    conn.Close();

              
                //  ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Doctor Uploaded Sucessfully');</script>");
            }

        }
        catch (Exception ex)
        {
            Response.Write(ex.Message);
        }
    }
    protected void chkDeact_CheckedChanged(object sender, EventArgs e)
    {

    }
    protected void btnUpload_Click(object sender, EventArgs e)
    {

        ImporttoDatatable();
        InsertData();
        //if (chkDeact.Checked == true)
        //{
        //    Deactivate();
        //}

    }
    //private void Deactivate()
    //{
    //    if (chkDeact.Checked == true)
    //    {
    //        conn.Open();
    //        string sql = "update Mas_ListedDr set ListedDr_Active_Flag = 1,listeddr_deactivate_date = getdate() where ListedDr_Active_Flag =0 and Division_Code = '" + div_code + "' and SF_Code = '" + strSf_Code + "' ";
    //        SqlCommand cmd = new SqlCommand(sql, conn);
    //        cmd.ExecuteNonQuery();
    //        conn.Close();
    //    }
    //}
    protected void lnkDownload_Click(object sender, EventArgs e)
    {
        try
        {

            Response.ContentType = "application/vnd.ms-excel";
            string fileName = Server.MapPath("~\\Document\\UPL_CIP_Bulk.xls");
            Response.AppendHeader("Content-Disposition", "attachment; filename=UPL_CIP_Bulk.xls");
            Response.TransmitFile(fileName);
            Response.End();

        }

        catch (Exception ex)
        {

            // lblMessage.Text = ex.Message;

        }
    }


    private void FillQual()
    {
        Doctor lstDR = new Doctor();
        dsListedDR = lstDR.getCipQual_Upl(div_code);
        if (dsListedDR.Tables[0].Rows.Count > 0)
        {
            rptQual.DataSource = dsListedDR;
            rptQual.DataBind();
        }
        else
        {
            rptQual.DataSource = dsListedDR;
            rptQual.DataBind();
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

    private void FillDesig()
    {
        Doctor lstDR = new Doctor();
        dsListedDR = lstDR.getDesigCIP_Upl(div_code);
        if (dsListedDR.Tables[0].Rows.Count > 0)
        {
            rptDesig.DataSource = dsListedDR;
            rptDesig.DataBind();
        }
        else
        {
            rptDesig.DataSource = dsListedDR;
            rptDesig.DataBind();
        }

    }
    private void FillDept()
    {
        Doctor lstDR = new Doctor();
        dsListedDR = lstDR.getDepartCIP_Upl(div_code);
        if (dsListedDR.Tables[0].Rows.Count > 0)
        {
            rptDept.DataSource = dsListedDR;
            rptDept.DataBind();
        }
        else
        {
            rptDept.DataSource = dsListedDR;
            rptDept.DataBind();
        }
    }
    protected void btnlnk_Click(object sender, EventArgs e)
    {
        SalesForce sf = new SalesForce();
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        con.Open();
        SqlCommand cmd = new SqlCommand();
        // SqlCommand cmd = new SqlCommand("EXEC Doctor_Cov_Summary " + div_code + ",'" + ddlFieldForce.SelectedValue.ToString() + "','"+ddlFrmMonth.SelectedValue+"','"+ddlFrmYear.SelectedValue+"','"+ddlDesig.SelectedValue+"'", con);


        cmd = new SqlCommand("EXEC Get_Hospital_List '" + div_code + "'", con);



        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        con.Close();
        ClosedXML.Excel.XLWorkbook wbook = new ClosedXML.Excel.XLWorkbook();
        wbook.Worksheets.Add(dt, "tab1");
        // Prepare the response
        HttpResponse httpResponse = Response;
        httpResponse.Clear();
        httpResponse.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
        //Provide you file name here
        httpResponse.AddHeader("content-disposition", "attachment;filename=\"Hospital_List.xlsx\"");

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