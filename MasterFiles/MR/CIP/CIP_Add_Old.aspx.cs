using System;
using System.Data;
using Bus_EReport;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

public partial class MasterFiles_MR_CIP_CIP_Add_OLD : System.Web.UI.Page
{
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataSet dsListedDR = null;
    DataSet dsterr = null;
    DataSet dsListedCip = null;
    DataSet dshospitalnme = null;
    DataSet dsadm = null;
    int time;
    string div_code = string.Empty;
    string sf_code = string.Empty;
    string name = string.Empty;
    string id = string.Empty;
    string sf_name = string.Empty;
    string request_CIP_id = string.Empty;
    int request_type = -1;
    int iReturn = -1;
    int iIndex = -1;
    string Hospital_Code = string.Empty;
    string CIPname = string.Empty;
    int iflag = -1;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sf_code = Session["sf_code"].ToString();
        CIPname = Request.QueryString["name"];
        id = Request.QueryString["id"];
        // sf_name = Request.QueryString["sf_name"];

        if (Session["sf_type"].ToString() == "1")
        {
            sf_code = Session["sf_code"].ToString();
            UserControl_MR_Menu Usc_MR =
           (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
            Divid.Controls.Add(Usc_MR);
            Usc_MR.Title = this.Page.Title;
            btnBack.Visible = false;
            lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                                  "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                                   "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";

        }
        else
        {
            sf_code = Session["sf_code"].ToString();
            if (Session["sf_code_Temp"] != null)
            {
                sf_code = Session["sf_code_Temp"].ToString();
            }

            UserControl_MenuUserControl Usc_Menu =
             (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
            Divid.Controls.Add(Usc_Menu);
            Divid.FindControl("btnBack").Visible = false;
            Usc_Menu.Title = this.Page.Title;

            // lblTerrritory.Text = Session["sfName"].ToString();
            //menu1.Visible = false;
            Session["backurl"] = "CIP_details.aspx";
            lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                              "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                               "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";

        }
        if (!Page.IsPostBack)
        {
            Session["backurl"] = "CIP_details.aspx";
            //menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            if (Session["div_code"].ToString() == "46")
            {
                FillQualification();
                FillDepartment();
                FillTerritory();
                FillClass();
                FillHospital();
                FillBranch();
                FillTarriff();
                FillLeadType();
                FillLeadStage();
                FillLeadSource();
                FillCPcategory();
                Call_Date();
                //FillHospitalCheckBox();
                FillDesignation();
                string[] filePaths = Directory.GetFiles(Server.MapPath("~/Document/"));
                List<ListItem> files = new List<ListItem>();
                foreach (string filePath in filePaths)
                {
                    files.Add(new ListItem(Path.GetFileName(filePath), filePath));
                }
                 //gvDetails.DataSource = files;
                //gvDetails.DataBind();

            }
            else
            {
                FillQualificationdiv();
                FillDepartmentdiv();
                FillTerritorydiv();
                FillClassdiv();
                FillHospitalCheckBox();
                FillDesignationdiv();
            }
            if (Request.QueryString["type"] != null)
            {
                if ((Request.QueryString["type"].ToString() == "1"))
                {
                    if (Session["div_code"].ToString() == "46")
                    {
                        LoadCIP();
                    }
                    else
                    {
                        LoadCIPdiv();
                    }
                    lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                               "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                                "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
                }
                else
                {

                }
            }


        }
        if (Session["div_code"].ToString() == "46")
        {
            pnlApex.Visible = true;
        }
        else
        {
            pnldiv.Visible = true;
        }
    }
    protected void Call_Date()
    {
        //for (int i = 1; i <= 31; i++)
        //{
        //    ddlDobDate.Items.Add(i.ToString());
        //}

        //for (int i = 1; i <= 31; i++)
        //{
        //    ddlDowDate.Items.Add(i.ToString());
        //}

        for (int k = DateTime.Now.Year - 90; k <= DateTime.Now.Year; k++)
        {
            ddlDobYear.Items.Add(k.ToString());
        }
        for (int k = DateTime.Now.Year - 90; k <= DateTime.Now.Year; k++)
        {
            ddlAnnYear.Items.Add(k.ToString());
        }
        for (int k = DateTime.Now.Year - 90; k <= DateTime.Now.Year; k++)
        {
            ddlLeadYear.Items.Add(k.ToString());
        }
    }

    protected void ddlhos_SelectedIndexChanged(object sender, EventArgs e)
    {
        CIP lstCIP = new CIP();
        dsterr = lstCIP.FetchCIPTerr(ddlhos.SelectedItem.Value);
        if (dsterr.Tables[0].Rows.Count > 0)
        {
            lblterritoryName.Text = dsterr.Tables[0].Rows[0][1].ToString();
            lblterritoryCode.Text = dsterr.Tables[0].Rows[0][0].ToString();
        }
        else
        {
            lblterritoryName.Text = "";
            lblterritoryCode.Text = "";
        }
    }
    private void GetDOB()
    {
        CIP lst = new CIP();
        dsListedDR = lst.ViewCIP(id, CIPname);
        string strDate = dsListedDR.Tables[0].Rows[0]["CIP_DOB"].ToString();
        if (strDate != "")
        {
            for (int i = 0; i < ddlDobDate.Items.Count; i++)
            {
                if (ddlDobDate.Items[i].Text == strDate.ToString().Substring(0, 2))
                {
                    ddlDobDate.SelectedValue = i.ToString();
                }
            }


            for (int i = 0; i < ddlDobMonth.Items.Count; i++)
            {
                if (ddlDobMonth.Items[i].Text == strDate.ToString().Substring(3, 3))
                {
                    ddlDobMonth.SelectedValue = i.ToString();
                }
            }


            for (int i = 0; i < ddlDobYear.Items.Count; i++)
            {
                if (ddlDobYear.Items[i].Value == strDate.ToString().Substring(6, 5).Trim())
                {
                    ddlDobYear.SelectedValue = strDate.ToString().Substring(6, 5).Trim();
                }
            }
        }
        if (strDate == "01 Jan 1900")
        {
            ddlDobDate.SelectedValue = "01";
            ddlDobMonth.SelectedValue = "01";
        }

    }
    private void GetAnn()
    {
        CIP lst = new CIP();
        dsListedDR = lst.ViewCIP(id, CIPname);
        string strDate = dsListedDR.Tables[0].Rows[0]["CIP_Ann"].ToString();
        if (strDate != "")
        {
            for (int i = 0; i < ddlAnnDay.Items.Count; i++)
            {
                if (ddlAnnDay.Items[i].Text == strDate.ToString().Substring(0, 2))
                {
                    ddlAnnDay.SelectedValue = i.ToString(); ;
                }

            }

            for (int i = 0; i < ddlAnnMonth.Items.Count; i++)
            {
                if (ddlAnnMonth.Items[i].Text == strDate.ToString().Substring(3, 3))
                {
                    ddlAnnMonth.SelectedValue = i.ToString();
                }
            }

            for (int i = 0; i < ddlAnnYear.Items.Count; i++)
            {
                if (ddlAnnYear.Items[i].Value == strDate.ToString().Substring(6, 5).Trim())
                {
                    ddlAnnYear.SelectedValue = strDate.ToString().Substring(6, 5).Trim();
                }
            }
        }

        if (strDate == "01 Jan 1900")
        {
            ddlAnnDay.SelectedValue = "01";
            ddlAnnMonth.SelectedValue = "01";
        }

    }
    private void GetLead()
    {
        CIP lst = new CIP();
        dsListedDR = lst.ViewCIP(id, CIPname);
        string strDate = dsListedDR.Tables[0].Rows[0]["CIP_Lead"].ToString();
        if (strDate != "")
        {
            for (int i = 0; i < ddlLeadDay.Items.Count; i++)
            {
                if (ddlLeadDay.Items[i].Text == strDate.ToString().Substring(0, 2))
                {
                    ddlLeadDay.SelectedValue = i.ToString(); ;
                }

            }

            for (int i = 0; i < ddlLeadMonth.Items.Count; i++)
            {
                if (ddlLeadMonth.Items[i].Text == strDate.ToString().Substring(3, 3))
                {
                    ddlLeadMonth.SelectedValue = i.ToString();
                }
            }

            for (int i = 0; i < ddlLeadYear.Items.Count; i++)
            {
                if (ddlLeadYear.Items[i].Value == strDate.ToString().Substring(6, 5).Trim())
                {
                    ddlLeadYear.SelectedValue = strDate.ToString().Substring(6, 5).Trim();
                }
            }
        }

        if (strDate == "01 Jan 1900")
        {
            ddlLeadDay.SelectedValue = "01";
            ddlLeadMonth.SelectedValue = "01";
        }

    }
    private void LoadCIP()
    {
        string sChkhospital = string.Empty;
        string hsptlnme = string.Empty;
        CIP lst = new CIP();
        dsListedDR = lst.ViewCIP(id, CIPname);
        if (dsListedDR.Tables[0].Rows.Count > 0)
        {
            txtName.Text = dsListedDR.Tables[0].Rows[0]["name"].ToString();
            ddlclass.SelectedValue = dsListedDR.Tables[0].Rows[0]["cls_code"].ToString();
            ddlclass.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Type"].ToString();
            ddldesig.SelectedValue = dsListedDR.Tables[0].Rows[0]["Desig_code"].ToString();
            ddldesig.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Designation_Name"].ToString();
            ddldepart.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Department_Name"].ToString();
            ddldepart.SelectedValue = dsListedDR.Tables[0].Rows[0]["Depart_code"].ToString();
            txtcontact.Text = dsListedDR.Tables[0].Rows[0]["Mobile"].ToString();
            ddlQual.SelectedValue = dsListedDR.Tables[0].Rows[0]["Doc_QuaCode"].ToString();
            ddlQual.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Qua_Name"].ToString();
            txtmail.Text = dsListedDR.Tables[0].Rows[0]["Email_Work"].ToString();
            txtadd1.Text = dsListedDR.Tables[0].Rows[0]["Address1"].ToString();
            txtadd2.Text = dsListedDR.Tables[0].Rows[0]["Address2"].ToString();
            txtadd3.Text = dsListedDR.Tables[0].Rows[0]["Address3"].ToString();
            lblterritoryName.Text = dsListedDR.Tables[0].Rows[0]["Territory_Name"].ToString();
            //ddlTerritory.SelectedValue = dsListedDR.Tables[0].Rows[0]["Territory_Code"].ToString();
            //ddlTerritory.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Territory_Name"].ToString();
            string str = dsListedDR.Tables[0].Rows[0]["Hospital_Code"].ToString();

            string[] strweek;
            iIndex = -1;
            strweek = str.Split(',');

            //ddlhos.SelectedItem.Value = strweek[0];
            ddlhos.SelectedValue = dsListedDR.Tables[0].Rows[0]["Hospital_Code"].ToString();
            ddlhos.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Hospital_Name"].ToString();
            ddltype.SelectedItem.Value = dsListedDR.Tables[0].Rows[0]["LeadType_code"].ToString();
            ddltype.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["LeadType_name"].ToString();
            ddlstage.SelectedItem.Value = dsListedDR.Tables[0].Rows[0]["LeadStage_code"].ToString();
            ddlstage.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["LeadStage_name"].ToString();
            ddlsource.SelectedItem.Value = dsListedDR.Tables[0].Rows[0]["LeadSource_code"].ToString();
            ddlsource.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["LeadSource_name"].ToString();
            ddltarriff.SelectedItem.Value = dsListedDR.Tables[0].Rows[0]["Tariff_code"].ToString();
            ddltarriff.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Tariff_name"].ToString();
            ddlbranch.SelectedItem.Value = dsListedDR.Tables[0].Rows[0]["Branch_code"].ToString();
            ddlbranch.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Branch_name"].ToString();
            ddlcategory.SelectedItem.Value = dsListedDR.Tables[0].Rows[0]["Category_Id"].ToString();
            ddlcategory.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Category_Name"].ToString();
            lblterritoryCode.Text = dsListedDR.Tables[0].Rows[0]["Territory_Code"].ToString();
            txtPin.Text = dsListedDR.Tables[0].Rows[0]["pincode"].ToString();
            txtaltno.Text = dsListedDR.Tables[0].Rows[0]["alternateno"].ToString();
            txtcomm.Text = dsListedDR.Tables[0].Rows[0]["comments"].ToString();

            rdoGender.SelectedValue = dsListedDR.Tables[0].Rows[0]["Gender"].ToString();

            //DataList1.DataSource = dsListedDR.Tables[0].Rows[0]["Document"].ToString();
            //DataList1.DataBind();

            GetDOB();
            GetAnn();
            GetLead();

            //  Session["Value"] = str.Remove(str.Length - 1);
            // Session["Text"] = str;

            //foreach (string hsptl in strweek)
            //{
            //    for (iIndex = 0; iIndex < chkboxLocation.Items.Count; iIndex++)
            //    {
            //        if (hsptl == chkboxLocation.Items[iIndex].Value)
            //        {
            //            chkboxLocation.Text = "";
            //            chkboxLocation.Items[iIndex].Selected = true;

            //            if (chkboxLocation.Items[iIndex].Selected == true)
            //            {
            //                sChkhospital += chkboxLocation.Items[iIndex].Text + ",";
            //            }
            //        }
            //    }
            //}
            BindGridviewData();
            //FillHospital();
        }
        else
        {

            gvDetails.Visible = false;
            //gvDetails.Visible = false;
        }
    }
    private void FillQualification()
    {
        CIP lstCIP = new CIP();
        dsListedDR = lstCIP.FetchQualification(sf_code);
        ddlQual.DataTextField = "name";
        ddlQual.DataValueField = "id";
        ddlQual.DataSource = dsListedDR;
        ddlQual.DataBind();
    }
    private void FillTerritory()
    {

    }
    private void FillDesignation()
    {
        CIP lstCIP = new CIP();
        dsListedCip = lstCIP.FetchDesignation(sf_code);
        ddldesig.DataTextField = "name";
        ddldesig.DataValueField = "id";
        ddldesig.DataSource = dsListedCip;
        ddldesig.DataBind();

    }
    private void FillDepartment()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.FetchDepartment(sf_code);
        ddldepart.DataTextField = "Cip_Department_Name";
        ddldepart.DataValueField = "Cip_Department_Code";
        ddldepart.DataSource = dsListedDR;
        ddldepart.DataBind();
    }
    private void FillClass()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchClass(sf_code);
        ddlclass.DataTextField = "Doc_ClsName";
        ddlclass.DataValueField = "Doc_ClsCode";
        ddlclass.DataSource = dsListedCip;
        ddlclass.DataBind();

    }
    private void FillLeadType()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchLeadType(Session["div_code"].ToString());
        ddltype.DataTextField = "LeadType_Name";
        ddltype.DataValueField = "LeadType_Id";
        ddltype.DataSource = dsListedCip;
        ddltype.DataBind();

    }
    private void FillLeadSource()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchLeadSource(Session["div_code"].ToString());
        ddlsource.DataTextField = "LeadSource_Name";
        ddlsource.DataValueField = "LeadSource_Id";
        ddlsource.DataSource = dsListedCip;
        ddlsource.DataBind();

    }
    private void FillLeadStage()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchLeadStage(Session["div_code"].ToString());
        ddlstage.DataTextField = "LeadStage_Name";
        ddlstage.DataValueField = "LeadStage_Id";
        ddlstage.DataSource = dsListedCip;
        ddlstage.DataBind();

    }
    private void FillBranch()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchBranch(Session["div_code"].ToString());
        ddlbranch.DataTextField = "LeadBranch_Name";
        ddlbranch.DataValueField = "LeadBranch_Id";
        ddlbranch.DataSource = dsListedCip;
        ddlbranch.DataBind();

    }
    private void FillTarriff()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchApplicableTariff(Session["div_code"].ToString());
        ddltarriff.DataTextField = "ApplicableTariff_Name";
        ddltarriff.DataValueField = "ApplicableTariff_Id";
        ddltarriff.DataSource = dsListedCip;
        ddltarriff.DataBind();

    }
    private void FillHospital()
    {
        ListedDR dr = new ListedDR();
        dsListedDR = dr.FetchHospitalName(sf_code, div_code);
        ddlhos.DataTextField = "HsptlName";
        ddlhos.DataValueField = "Hospital_Code";
        ddlhos.DataSource = dsListedDR;
        ddlhos.DataBind();

    }
    private void FillCPcategory()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchCIPCategory(Session["div_code"].ToString());
        ddlcategory.DataTextField = "Category_Name";
        ddlcategory.DataValueField = "Category_Id";
        ddlcategory.DataSource = dsListedCip;
        ddlcategory.DataBind();

    }
    protected void bt_upload_OnClick(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
        if (FilUpImage.HasFile)
        {
            string strname = FilUpImage.FileName.ToString();
            FilUpImage.PostedFile.SaveAs(Server.MapPath("~/Document/") + strname);
            con.Open();
            if (id != "" && id != null)
            {
                SqlCommand cmd = new SqlCommand("update mas_cip set Document='" + strname + "' where Division_Code='" + div_code + "'  and id='" + id + "'", con);
                cmd.ExecuteNonQuery();
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Document Updated Successfully');</script>");
            }
            BindGridviewData();
        }
        else
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Please Upload Visiting Card');</script>");
        }
    }
    //private void BindGridviewData()
    //{

    //    SqlConnection con = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
    //    con.Open();
    //    SqlCommand cmd = new SqlCommand("select '~/Document/'+ ISNULL(Document,'0') Document from mas_cip where Division_Code = '" + div_code + "' and id='" + id + "'", con);
    //    SqlDataAdapter da = new SqlDataAdapter(cmd);
    //    DataSet ds = new DataSet();
    //    da.Fill(ds);
    //    con.Close();
    //    if (ds.Tables[0].Rows[0][0].ToString() != "0")
    //    {
    //        DataList1.DataSource = ds;
    //        DataList1.DataBind();
    //    }
    //    else
    //    {
    //        DataList1.Visible = false;

    //    }

    //}
    private void BindGridviewData()
    {

        string constr = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = "select '~/Document/'+ ISNULL(Document,'0') Document from mas_cip where Division_Code = '" + div_code + "' and id = '" + id + "'";

                cmd.Connection = con;
                con.Open();
                gvDetails.DataSource = cmd.ExecuteReader();
                gvDetails.DataBind();
                con.Close();
            }
        }
    }

    protected void DownloadFile(object sender, EventArgs e)
    {
        int ID = int.Parse((sender as LinkButton).CommandArgument);
        //   byte[] bytes;
        string fileName, contentType;
        // string fileName;
        string constr = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = "select  Document ,ContentType " +
                        "  from mas_cip " +
                        "  where Division_Code = '" + div_code + "' and id = '" + ID + "'";
                // cmd.Parameters.AddWithValue("@ID", ID);
                cmd.Connection = con;
                con.Open();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    sdr.Read();
                    //   bytes = (byte[])sdr["Data"];
                    contentType = sdr["ContentType"].ToString();
                    fileName = sdr["Document"].ToString();
                }
                con.Close();
            }
        }
        string File_Ex = fileName;
        string[] File_New = File_Ex.Split('.');
        File_Ex = File_New[File_New.Length - 1];
        if (File_Ex.ToLower().Contains("ppt"))
        {
            //contentType = "application/vnd.ms-powerpoint";
        }
        Response.Clear();
        Response.Buffer = true;
        Response.Charset = "";
        Response.Cache.SetCacheability(HttpCacheability.NoCache);
        Response.ContentType = contentType;
        Response.AddHeader("Content-Disposition", "attachment;filename=\"" + fileName + "\"");
        // Response.BinaryWrite(bytes);
        Response.Flush();
        Response.End();
    }

    //protected void bt_upload_OnClick(object sender, EventArgs e)
    //{

    //    if (FilUpImage.HasFile)
    //    {
    //        string filename = Path.GetFileName(FilUpImage.PostedFile.FileName);

    //        string contentType = FilUpImage.PostedFile.ContentType;
    //        // string Data = string.Empty;
    //        //  FilUpImage.PostedFile.SaveAs(Server.MapPath("~/Document/") + strname);
    //        FilUpImage.SaveAs(Server.MapPath("~/Document/" + filename));
    //        using (Stream fs = FilUpImage.PostedFile.InputStream)
    //        {
    //            using (BinaryReader br = new BinaryReader(fs))
    //            {
    //                byte[] bytes = br.ReadBytes((Int32)fs.Length);
    //                string constr = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
    //                using (SqlConnection con = new SqlConnection(constr))
    //                {
    //                    con.Open();
    //                    //string query = "INSERT INTO file_info(FileName,FileSubject,Div_Code,Update_dtm,Data, ContentType) " +
    //                    //     " VALUES ( '" + filename + "' , '" + txtFileSubject.Text.Trim() + "', '" + div_code + "',  getdate(),'"+Data+"','" + ContentType + "') ";
    //                    //SqlCommand cmd1 = new SqlCommand("SELECT isnull(max(ID)+1,'1') id from file_info", con);

    //                    //SqlDataAdapter daimage = new SqlDataAdapter(cmd1);
    //                    //DataSet dsimage = new DataSet();
    //                    //daimage.Fill(dsimage);

    //                    //  string query = "insert into mas_cip values ('" + dsimage.Tables[0].Rows[0][0].ToString() + "',@FileName, @FileSubject,@div_code, getdate(),@ContentType,@Data,@Designation_Code,@Designation_Short_Name)";

    //                    if (id != "" && id != null)
    //                    {
    //                        string query = "update mas_cip set Document='" + filename + "', ContentType='" + contentType + "' where Division_Code='" + div_code + "'  and id='" + id + "'";
    //                        //cmd.ExecuteNonQuery();
    //                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Document Updated Successfully');</script>");

    //                        BindGridviewData();

    //                        using (SqlCommand cmd = new SqlCommand(query))
    //                        {
    //                            cmd.Connection = con;
    //                            cmd.Parameters.AddWithValue("@FileName", filename);



    //                            cmd.Parameters.AddWithValue("@ContentType", contentType);


    //                            con.Open();
    //                            cmd.ExecuteNonQuery();
    //                            //ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Uploaded Successfully');</script>");
    //                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Uploaded Successfully');</script>");
    //                            con.Close();
    //                        }
    //                    }
    //                }
    //            }
    //        }
    //        Response.Redirect(Request.Url.AbsoluteUri);
    //    }
    //    else
    //    {
    //        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Please Upload Visiting Card');</script>");
    //    }
    //}



    private void LoadCIPdiv()
    {
        string sChkhospital = string.Empty;
        string hsptlnme = string.Empty;
        ListedDR lst = new ListedDR();
        dsListedDR = lst.ViewCIP(id, CIPname);
        if (dsListedDR.Tables[0].Rows.Count > 0)
        {
            txtNamediv.Text = dsListedDR.Tables[0].Rows[0]["name"].ToString();
            ddlclassdiv.SelectedValue = dsListedDR.Tables[0].Rows[0]["cls_code"].ToString();
            ddlclassdiv.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Type"].ToString();
            ddldesigdiv.SelectedValue = dsListedDR.Tables[0].Rows[0]["Desig_code"].ToString();
            ddldesigdiv.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Designation_Name"].ToString();
            ddldepartdiv.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Department_Name"].ToString();
            ddldepartdiv.SelectedValue = dsListedDR.Tables[0].Rows[0]["Depart_code"].ToString();
            txtcontactdiv.Text = dsListedDR.Tables[0].Rows[0]["Mobile"].ToString();
            ddlQualdiv.SelectedValue = dsListedDR.Tables[0].Rows[0]["Doc_QuaCode"].ToString();
            ddlQualdiv.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Qua_Name"].ToString();
            txtmaildiv.Text = dsListedDR.Tables[0].Rows[0]["Email_Work"].ToString();
            txtadd1div.Text = dsListedDR.Tables[0].Rows[0]["Address1"].ToString();
            txtadd2div.Text = dsListedDR.Tables[0].Rows[0]["Address2"].ToString();
            txtadd3div.Text = dsListedDR.Tables[0].Rows[0]["Address3"].ToString();
            lblterritoryName.Text= dsListedDR.Tables[0].Rows[0]["Territory_Name"].ToString();
            //ddlTerritory.SelectedValue = dsListedDR.Tables[0].Rows[0]["Territory_Code"].ToString();
            //ddlTerritory.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Territory_Name"].ToString();
            string str = dsListedDR.Tables[0].Rows[0]["Hospital_Code"].ToString();

            string[] strweek;
            iIndex = -1;
            strweek = str.Split(',');
            //  Session["Value"] = str.Remove(str.Length - 1);
            Session["Text"] = str;
            foreach (string hsptl in strweek)
            {
                for (iIndex = 0; iIndex < chkboxLocation.Items.Count; iIndex++)
                {
                    if (hsptl == chkboxLocation.Items[iIndex].Value)
                    {
                        chkboxLocation.Text = "";
                        chkboxLocation.Items[iIndex].Selected = true;

                        if (chkboxLocation.Items[iIndex].Selected == true)
                        {
                            sChkhospital += chkboxLocation.Items[iIndex].Text + ",";
                        }
                    }
                }
            }

        }
    }
    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (Session["div_code"].ToString() == "46")
        {
            System.Threading.Thread.Sleep(time);
            string DR_Name = txtName.Text;
            string Clss_code = ddlclass.SelectedValue;
            string Clsnme = ddlclass.SelectedItem.Text;
            string DR_Desigcode = ddldesig.SelectedValue;
            string DR_Designation = ddldesig.SelectedItem.Text;
            string Depart_code = ddldepart.SelectedValue;
            string Department = ddldepart.SelectedItem.Text;
            string ContactNo = txtcontact.Text;
            string Doc_Qual_Code = ddlQual.SelectedValue;
            string Qualification = ddlQual.SelectedItem.Text;
            string Email = txtmail.Text;
            string Add1 = txtadd1.Text;
            string Add2 = txtadd2.Text;
            string Add3 = txtadd3.Text;
            string Hos_code = string.Empty;
            string cip_DOB = ddlDobMonth.SelectedValue + "-" + ddlDobDate.SelectedValue + "-" + ddlDobYear.SelectedValue;
            string cip_Anniversry = ddlAnnMonth.SelectedValue + "-" + ddlAnnDay.SelectedValue + "-" + ddlAnnYear.SelectedValue;
            string cip_leaddate = ddlLeadMonth.SelectedValue + "-" + ddlLeadDay.SelectedValue + "-" + ddlLeadYear.SelectedValue;
            string cip_Sex = rdoGender.SelectedValue;
            string Branch_code = ddlbranch.SelectedValue;
            string Branch_name = ddlbranch.SelectedItem.Text;
            string Tariff_code = ddltarriff.SelectedValue;
            string Tariff_name = ddltarriff.SelectedItem.Text;
            string LeadType_code = ddltype.SelectedValue;
            string LeadType_name = ddltype.SelectedItem.Text;
            string LeadStage_code = ddlstage.SelectedValue;
            string LeadStage_name = ddlstage.SelectedItem.Text;
            string LeadSource_code = ddlsource.SelectedValue;
            string LeadSource_name = ddlsource.SelectedItem.Text;
            string Category_Id = ddlcategory.SelectedValue;
            string Category_Name = ddlcategory.SelectedItem.Text;
            string alternateno = txtaltno.Text;
            string pincode = txtPin.Text;
            string comments = txtcomm.Text;

            SqlConnection con = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);


            //string Terr_Code = ddlTerritory.SelectedValue;
            //string Terr_name = ddlTerritory.SelectedItem.Text;
            string sChkhospital = string.Empty;


            string strname = string.Empty;
            if (FilUpImage.HasFile)
            {
                strname = FilUpImage.FileName.ToString();
                FilUpImage.PostedFile.SaveAs(Server.MapPath("~/Document/") + strname);
            }

            //for (int i = 0; i < chkboxLocation.Items.Count; i++)
            //{
            //    if (chkboxLocation.Items[i].Selected)
            //    {
            //        Hos_code = Hos_code + chkboxLocation.Items[i].Value + ",";
            //        sChkhospital = sChkhospital + chkboxLocation.Items[i].Text + ",";
            //    }
            //}

            CIP cipobj = new CIP();
            if (id != "" && id != null)
            {
                if (strname == "")
                {
                    con.Open();
                    SqlCommand cmd_ = new SqlCommand("select   Document from mas_cip where Division_Code = '" + div_code + "' and id='" + id + "'", con);
                    SqlDataAdapter da_ = new SqlDataAdapter(cmd_);
                    DataSet ds_ = new DataSet();
                    da_.Fill(ds_);
                    con.Close();
                    if (ds_.Tables[0].Rows[0][0].ToString() != "")
                    {
                        strname = ds_.Tables[0].Rows[0][0].ToString();
                    }
                    else
                    {
                        strname = "";
                    }
                }
                //iReturn = lstDR.RecordupdateCip(id, sf_code, div_code, DR_Name, Clss_code, Clsnme, DR_Desigcode, DR_Designation, Depart_code, Department, ContactNo, Doc_Qual_Code, Qualification, Email, Add1, Add2, Add3, "", "", Hos_code, sChkhospital);
                iReturn = cipobj.RecordupdateCip(id, sf_code, div_code, DR_Name, Clss_code, Clsnme, DR_Desigcode, DR_Designation, Depart_code, Department, ContactNo, Doc_Qual_Code, Qualification, Email, Add1, Add2, Add3, lblterritoryCode.Text, lblterritoryName.Text, ddlhos.SelectedItem.Value, ddlhos.SelectedItem.Text, cip_DOB, cip_Anniversry, cip_leaddate, cip_Sex, Branch_code, Branch_name, Tariff_code, Tariff_name, LeadType_code, LeadType_name, LeadStage_code, LeadStage_name, LeadSource_code, LeadSource_name, alternateno, pincode, comments, strname, Category_Id, Category_Name);

                if (iReturn > 0)
                {
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');window.location='CIP_details.aspx'</script>");
                    clear();
                }
                else
                {
                    //ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert(' Error found');window.location='CIP_details.aspx'</script>");

                }
            }
            else
            {

                if (Session["sf_type"].ToString() == "1")
                {

                    CIP liscip = new CIP();
                    dsadm = liscip.getCip_Allow_Needed(div_code);
                    if (dsadm.Tables[0].Rows.Count > 0)
                    {
                        if (dsadm.Tables[0].Rows[0].ItemArray.GetValue(0).ToString() == "0")
                        {
                            iflag = 0;
                        }
                        else
                        {
                            iflag = 2;
                        }
                    }
                }
                else
                {
                    iflag = 0;
                }
                //con.Open();
                //if (id != "" && id != null)
                //{
                //    SqlCommand cmd = new SqlCommand("update mas_cip set Document='" + strname + "' where Division_Code='" + div_code + "'  and id in (select max(id) from mas_cip)", con);
                //    cmd.ExecuteNonQuery();
                //    //ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Document Updated Successfully');</script>");
                //    BindGridviewData();
                //}
                //iReturn = lstDR.RecordAddCip(sf_code, div_code, DR_Name, Clss_code, Clsnme, DR_Desigcode, DR_Designation, Depart_code, Department, ContactNo, Doc_Qual_Code, Qualification, Email, Add1, Add2, Add3, "", "", Hos_code, sChkhospital, iflag);
                iReturn = cipobj.RecordAddCip(sf_code, div_code, DR_Name, Clss_code, Clsnme, DR_Desigcode, DR_Designation, Depart_code, Department, ContactNo, Doc_Qual_Code, Qualification, Email, Add1, Add2, Add3, lblterritoryCode.Text, lblterritoryName.Text, ddlhos.SelectedItem.Value, ddlhos.SelectedItem.Text, iflag, cip_DOB, cip_Anniversry, cip_leaddate, cip_Sex, Branch_code, Branch_name, Tariff_code, Tariff_name, LeadType_code, LeadType_name, LeadStage_code, LeadStage_name, LeadSource_code, LeadSource_name, alternateno, pincode, comments, strname, Category_Id, Category_Name);

                if (iReturn > 0)
                {

                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Inserted Successfully');window.location='CIP_Add.aspx'</script>");
                    clear();
                }

            }

        }
        else
        {
            System.Threading.Thread.Sleep(time);
            string DR_Name = txtNamediv.Text;
            string Clss_code = ddlclassdiv.SelectedValue;
            string Clsnme = ddlclassdiv.SelectedItem.Text;
            string DR_Desigcode = ddldesigdiv.SelectedValue;
            string DR_Designation = ddldesigdiv.SelectedItem.Text;
            string Depart_code = ddldepartdiv.SelectedValue;
            string Department = ddldepartdiv.SelectedItem.Text;
            string ContactNo = txtcontactdiv.Text;
            string Doc_Qual_Code = ddlQualdiv.SelectedValue;
            string Qualification = ddlQualdiv.SelectedItem.Text;
            string Email = txtmaildiv.Text;
            string Add1 = txtadd1div.Text;
            string Add2 = txtadd2div.Text;
            string Add3 = txtadd3div.Text;
            string Hos_code = string.Empty;
            //string Terr_Code = ddlTerritory.SelectedValue;
            //string Terr_name = ddlTerritory.SelectedItem.Text;
            string sChkhospital = string.Empty;

            for (int i = 0; i < chkboxLocation.Items.Count; i++)
            {
                if (chkboxLocation.Items[i].Selected)
                {
                    Hos_code = Hos_code + chkboxLocation.Items[i].Value + ",";
                    sChkhospital = sChkhospital + chkboxLocation.Items[i].Text + ",";
                }
            }

            ListedDR lstDR = new ListedDR();
            if (id != "" && id != null)
            {
                iReturn = lstDR.RecordupdateCip(id, sf_code, div_code, DR_Name, Clss_code, Clsnme, DR_Desigcode, DR_Designation, Depart_code, Department, ContactNo, Doc_Qual_Code, Qualification, Email, Add1, Add2, Add3, "", "", Hos_code, sChkhospital);
                if (iReturn > 0)
                {
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');window.location='CIP_details.aspx'</script>");
                    cleardiv();
                }
            }
            else
            {

                if (Session["sf_type"].ToString() == "1")
                {

                    CIP liscip = new CIP();
                    dsadm = liscip.getCip_Allow_Needed(div_code);
                    if (dsadm.Tables[0].Rows.Count > 0)
                    {
                        if (dsadm.Tables[0].Rows[0].ItemArray.GetValue(0).ToString() == "0")
                        {
                            iflag = 0;
                        }
                        else
                        {
                            iflag = 2;
                        }
                    }
                }
                else
                {
                    iflag = 0;
                }

                iReturn = lstDR.RecordAddCip(sf_code, div_code, DR_Name, Clss_code, Clsnme, DR_Desigcode, DR_Designation, Depart_code, Department, ContactNo, Doc_Qual_Code, Qualification, Email, Add1, Add2, Add3, "", "", Hos_code, sChkhospital, iflag);
                if (iReturn > 0)
                {
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Inserted Successfully');window.location='CIP_Add.aspx'</script>");
                    cleardiv();
                }

            }
        }


    }
    private void FillQualificationdiv()
    {
        CIP lstCIP = new CIP();
        dsListedDR = lstCIP.FetchQualification(sf_code);
        ddlQualdiv.DataTextField = "name";
        ddlQualdiv.DataValueField = "id";
        ddlQualdiv.DataSource = dsListedDR;
        ddlQualdiv.DataBind();
    }
    private void FillTerritorydiv()
    {

    }
    private void FillDesignationdiv()
    {
        CIP lstCIP = new CIP();
        dsListedCip = lstCIP.FetchDesignation(sf_code);
        ddldesigdiv.DataTextField = "name";
        ddldesigdiv.DataValueField = "id";
        ddldesigdiv.DataSource = dsListedCip;
        ddldesigdiv.DataBind();

    }
    private void FillDepartmentdiv()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.FetchDepartment_new(Session["div_code"].ToString());
        ddldepartdiv.DataTextField = "Cip_Department_Name";
        ddldepartdiv.DataValueField = "Cip_Department_Code";
        ddldepartdiv.DataSource = dsListedDR;
        ddldepartdiv.DataBind();
    }
    private void FillClassdiv()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchClass(sf_code);
        ddlclassdiv.DataTextField = "Doc_ClsName";
        ddlclassdiv.DataValueField = "Doc_ClsCode";
        ddlclassdiv.DataSource = dsListedCip;
        ddlclassdiv.DataBind();

    }
    private void FillHospitalCheckBox()
    {

        ListedDR dr = new ListedDR();
        dsListedDR = dr.FetchHospitalNme(sf_code, div_code);
        chkboxLocation.DataTextField = "HsptlName";
        chkboxLocation.DataSource = dsListedDR;
        chkboxLocation.DataBind();
        string[] hsptlnme;
        if (Hospital_Code != "")
        {
            iIndex = -1;
            hsptlnme = Hospital_Code.Split(',');
            foreach (string st in hsptlnme)
            {
                for (iIndex = 0; iIndex < chkboxLocation.Items.Count; iIndex++)
                {
                    if (st == chkboxLocation.Items[iIndex].Value)
                    {
                        chkboxLocation.Items[iIndex].Selected = true;
                        chkboxLocation.Items[iIndex].Attributes.Add("style", "Color: #8A2BE2;font-weight:Bold");
                    }
                }
            }
        }
    }
    private void cleardiv()
    {
        txtNamediv.Text = "";
        ddldesigdiv.SelectedItem.Text = "";
        ddldepartdiv.SelectedItem.Text = "";
        txtcontactdiv.Text = "";
        ddlQualdiv.SelectedIndex = -1;
        ddlQualdiv.SelectedItem.Text = "";
        txtmaildiv.Text = "";
        txtadd1div.Text = "";
        txtadd2div.Text = "";
        txtadd3div.Text = "";
        //ddlTerritory.SelectedIndex = -1;
        ddlclassdiv.SelectedItem.Text = "";
        //ddlTerritory.SelectedItem.Text = "";

        for (iIndex = 0; iIndex < chkboxLocation.Items.Count; iIndex++)
        {
            chkboxLocation.Items[iIndex].Selected = false;
        }
    }

    private void clear()
    {

        txtName.Text = "";
        ddldesig.SelectedItem.Text = "";
        ddldepart.SelectedItem.Text = "";
        txtcontact.Text = "";
        ddlQual.SelectedIndex = -1;
        ddlQual.SelectedItem.Text = "";
        txtmail.Text = "";
        txtadd1.Text = "";
        txtadd2.Text = "";
        txtadd3.Text = "";
        //ddlTerritory.SelectedIndex = -1;
        ddlclass.SelectedItem.Text = "";
        //ddlTerritory.SelectedItem.Text = "";

        //for (iIndex = 0; iIndex < chkboxLocation.Items.Count; iIndex++)
        //{
        //    chkboxLocation.Items[iIndex].Selected = false;
        //}
    }

    protected void DownloadFile_New(object sender, EventArgs e)
    {
        string filePath = (sender as LinkButton).CommandArgument;
        Response.ContentType = ContentType;
        Response.AppendHeader("Content-Disposition", "attachment; filename=" + Path.GetFileName(filePath));
        Response.WriteFile(filePath);
        Response.End();
    }
    protected void btnBack_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Session["sf_code"] = null;
        Response.Redirect("~/BasicMaster.aspx");
    }
    //protected void btnSubmit_Click(object sender, EventArgs e)
    //{
    //    System.Threading.Thread.Sleep(time);
    //    string DR_Name = txtName.Text;
    //    string Clss_code = ddlclass.SelectedValue;
    //    string Clsnme = ddlclass.SelectedItem.Text;
    //    string DR_Desigcode = ddldesig.SelectedValue;
    //    string DR_Designation = ddldesig.SelectedItem.Text;
    //    string Depart_code = ddldepart.SelectedValue;
    //    string Department = ddldepart.SelectedItem.Text;
    //    string ContactNo = txtcontact.Text;
    //    string Doc_Qual_Code = ddlQual.SelectedValue;
    //    string Qualification = ddlQual.SelectedItem.Text;
    //    string Email = txtmail.Text;
    //    string Add1 = txtadd1.Text;
    //    string Add2 = txtadd2.Text;
    //    string Add3 = txtadd3.Text;
    //    string Hos_code = string.Empty;
    //    string cip_DOB = ddlDobMonth.SelectedValue + "-" + ddlDobDate.SelectedValue + "-" + ddlDobYear.SelectedValue;
    //    string cip_Anniversry = ddlAnnMonth.SelectedValue + "-" + ddlAnnDay.SelectedValue + "-" + ddlAnnYear.SelectedValue;
    //    string cip_leaddate = ddlLeadMonth.SelectedValue + "-" + ddlLeadDay.SelectedValue + "-" + ddlLeadYear.SelectedValue;
    //    string cip_Sex = rdoGender.SelectedValue;
    //    string Branch_code = ddlbranch.SelectedValue;
    //    string Branch_name = ddlbranch.SelectedItem.Text;
    //    string Tariff_code = ddltarriff.SelectedValue;
    //    string Tariff_name = ddltarriff.SelectedItem.Text;
    //    string LeadType_code = ddltype.SelectedValue;
    //    string LeadType_name = ddltype.SelectedItem.Text;
    //    string LeadStage_code = ddlstage.SelectedValue;
    //    string LeadStage_name = ddlstage.SelectedItem.Text;
    //    string LeadSource_code = ddlsource.SelectedValue;
    //    string LeadSource_name = ddlsource.SelectedItem.Text;
    //    string alternateno = txtaltno.Text;
    //    string pincode = txtPin.Text;
    //    string comments = txtcomm.Text;

    //    SqlConnection con = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);


    //    //string Terr_Code = ddlTerritory.SelectedValue;
    //    //string Terr_name = ddlTerritory.SelectedItem.Text;
    //    string sChkhospital = string.Empty;


    //    string strname = string.Empty;
    //    if (FilUpImage.HasFile)
    //    {
    //        strname = FilUpImage.FileName.ToString();
    //        FilUpImage.PostedFile.SaveAs(Server.MapPath("~/Document/") + strname);
    //    }

    //    //for (int i = 0; i < chkboxLocation.Items.Count; i++)
    //    //{
    //    //    if (chkboxLocation.Items[i].Selected)
    //    //    {
    //    //        Hos_code = Hos_code + chkboxLocation.Items[i].Value + ",";
    //    //        sChkhospital = sChkhospital + chkboxLocation.Items[i].Text + ",";
    //    //    }
    //    //}

    //    CIP cipobj = new CIP();
    //    if (id != "" && id != null)
    //    {
    //        if (strname == "")
    //        {
    //            con.Open();
    //            SqlCommand cmd_ = new SqlCommand("select   Document from mas_cip where Division_Code = '" + div_code + "' and id='" + id + "'", con);
    //            SqlDataAdapter da_ = new SqlDataAdapter(cmd_);
    //            DataSet ds_ = new DataSet();
    //            da_.Fill(ds_);
    //            con.Close();
    //            if (ds_.Tables[0].Rows[0][0].ToString() != "")
    //            {
    //                strname = ds_.Tables[0].Rows[0][0].ToString();
    //            }
    //            else
    //            {
    //                strname = "";
    //            }
    //        }
    //        //iReturn = lstDR.RecordupdateCip(id, sf_code, div_code, DR_Name, Clss_code, Clsnme, DR_Desigcode, DR_Designation, Depart_code, Department, ContactNo, Doc_Qual_Code, Qualification, Email, Add1, Add2, Add3, "", "", Hos_code, sChkhospital);
    //        iReturn = cipobj.RecordupdateCip(id, sf_code, div_code, DR_Name, Clss_code, Clsnme, DR_Desigcode, DR_Designation, Depart_code, Department, ContactNo, Doc_Qual_Code, Qualification, Email, Add1, Add2, Add3, "", "", ddlhos.SelectedItem.Value, ddlhos.SelectedItem.Text, cip_DOB, cip_Anniversry, cip_leaddate, cip_Sex, Branch_code, Branch_name, Tariff_code, Tariff_name, LeadType_code, LeadType_name, LeadStage_code, LeadStage_name, LeadSource_code, LeadSource_name, alternateno, pincode, comments, strname);

    //        if (iReturn > 0)
    //        {
    //            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');window.location='CIP_details.aspx'</script>");
    //            clear();
    //        }
    //    }
    //    else
    //    {

    //        if (Session["sf_type"].ToString() == "1")
    //        {

    //            CIP liscip = new CIP();
    //            dsadm = liscip.getCip_Allow_Needed(div_code);
    //            if (dsadm.Tables[0].Rows.Count > 0)
    //            {
    //                if (dsadm.Tables[0].Rows[0].ItemArray.GetValue(0).ToString() == "0")
    //                {
    //                    iflag = 0;
    //                }
    //                else
    //                {
    //                    iflag = 2;
    //                }
    //            }
    //        }
    //        else
    //        {
    //            iflag = 0;
    //        }
    //        //con.Open();
    //        //if (id != "" && id != null)
    //        //{
    //        //    SqlCommand cmd = new SqlCommand("update mas_cip set Document='" + strname + "' where Division_Code='" + div_code + "'  and id in (select max(id) from mas_cip)", con);
    //        //    cmd.ExecuteNonQuery();
    //        //    //ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Document Updated Successfully');</script>");
    //        //    BindGridviewData();
    //        //}
    //        //iReturn = lstDR.RecordAddCip(sf_code, div_code, DR_Name, Clss_code, Clsnme, DR_Desigcode, DR_Designation, Depart_code, Department, ContactNo, Doc_Qual_Code, Qualification, Email, Add1, Add2, Add3, "", "", Hos_code, sChkhospital, iflag);
    //        iReturn = cipobj.RecordAddCip(sf_code, div_code, DR_Name, Clss_code, Clsnme, DR_Desigcode, DR_Designation, Depart_code, Department, ContactNo, Doc_Qual_Code, Qualification, Email, Add1, Add2, Add3, "", "", ddlhos.SelectedItem.Value, ddlhos.SelectedItem.Text, iflag, cip_DOB, cip_Anniversry, cip_leaddate, cip_Sex, Branch_code, Branch_name, Tariff_code, Tariff_name, LeadType_code, LeadType_name, LeadStage_code, LeadStage_name, LeadSource_code, LeadSource_name, alternateno, pincode, comments, strname);

    //        if (iReturn > 0)
    //        {

    //            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Inserted Successfully');window.location='CIP_Add.aspx'</script>");
    //            clear();
    //        }

    //    }

    //}

   
}