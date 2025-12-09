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

public partial class MasterFiles_MR_CIP_CIP_Add : System.Web.UI.Page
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
           
                FillQualificationdiv();
                FillDepartmentdiv();
                FillTerritorydiv();
                FillClassdiv();
                FillHospitalCheckBox();
                FillDesignationdiv();
            
            if (Request.QueryString["type"] != null)
            {
                if ((Request.QueryString["type"].ToString() == "1"))
                {
                   
                        LoadCIPdiv();
                    
                    lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                               "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                                "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
                }
                else
                {

                }
            }


        }
        
        
            pnldiv.Visible = true;
        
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
            lblTerritorydiv.Text= dsListedDR.Tables[0].Rows[0]["Territory_Name"].ToString();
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
   

  
}