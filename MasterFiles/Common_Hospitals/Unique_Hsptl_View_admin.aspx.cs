using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.IO;
using System.Data.SqlClient;
public partial class MasterFiles_Common_Chemists_Unique_Chem_View_admin : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsDoc = null;
    DataSet dsChem = new DataSet();
    DataSet dsSalesForce = null;
    DataSet dsadm = null;

    string div_code = string.Empty;
    string sfCode = string.Empty;
    int search = 0;
    string Chem_Code = string.Empty;
    string hsptl_Name = string.Empty;
    string Chem_Address = string.Empty;
    string Chem_cont = string.Empty;

    string Chem_Mob = string.Empty;
    string Territory = string.Empty;


    string sf_type = string.Empty;
    int iCnt = -1;
    string sf_code = string.Empty;
    string Find = string.Empty;
    DataSet dsTerritory = null;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    int i = 0;

    DataSet dsDivision = new DataSet();

    string sf_name = string.Empty;
    string MrCode = string.Empty;
    int request_Hsptl;
    string Hsptlcode = string.Empty;
    string Common_Chem_Code = string.Empty;
    string typedr = string.Empty;

    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {

        sf_type = Session["sf_type"].ToString();
        sf_code = Session["sf_code"].ToString();
        sf_name = Session["sf_name"].ToString();
        MrCode = Request.QueryString["mrcode"].ToString();
        request_Hsptl = Convert.ToInt32(Request.QueryString["C_Hospital_Code"]);
        Hsptlcode = Request.QueryString["Hospitals_Code"];
        typedr = Request.QueryString["type"].ToString();
        if (sf_type == "3")
        {
            div_code = Session["div_code"].ToString();
        }
        else
        {
            div_code = Session["div_code"].ToString();
        }

        if (div_code.Contains(','))
        {
            div_code = div_code.Remove(div_code.Length - 1);
        }

        if (!Page.IsPostBack)
        {

            FillTerritory();

            FillArea();


            FillHsptl();
            FindSalesForce(txtName.Text.Trim(), ddlarea.Text.Trim(), txtMobile.Text);

        }
    }
    private void FillArea()
    {
        DataSet dsArea2 = new DataSet();
        Chemist chem = new Chemist();
        dsArea2 = chem.GetArea_Hsptl(div_code);
        ddlarea.DataTextField = "C_Area_Name";
        ddlarea.DataValueField = "C_Area_Name";
        ddlarea.DataSource = dsArea2;
        ddlarea.DataBind();
        ddlarea.Items.Insert(0, "---Select---");

    }
    private void FindSalesForce(string hsptl_Name, string areaName, string mob)
    {


        string sFind = string.Empty;
        string sFind1 = string.Empty;

        //  sFind = "  (C_Doctor_Name like '%" + Doc_Name + "%' and C_Doctor_Cat_Name like '% " + Cat + "%' and C_Doctor_HQ like '% " + Hq + "%' and C_Doctor_Qual_Name like '% " + Qual + "%' ) AND Division_Code in ('" + div_code + "') ";


        if (!string.IsNullOrWhiteSpace(hsptl_Name))
        {
            sFind += " and ([C_Hospital_Name] like '%" + hsptl_Name.Trim() + "%')";
        }
        if (!string.IsNullOrWhiteSpace(areaName))
        {
            sFind += " and ([C_Area_Name] like '%" + areaName.Trim() + "%')";
        }

        if (sFind != "")
        {
            Chemist sf = new Chemist();
            dsSalesForce = sf.FindHsptl_ALL(sFind, sf_code);
            if (dsSalesForce.Tables[0].Rows.Count > 0)
            {
                grdChem.Visible = true;
                grdChem.DataSource = dsSalesForce;
                grdChem.DataBind();
            }
            else
            {
                grdChem.DataSource = dsSalesForce;
                grdChem.DataBind();
            }
        }





    }


    private void FillTerritory()
    {
        Territory terr = new Territory();
        dsTerritory = terr.getTerritory_Transfer(MrCode);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            ddlterr.DataTextField = "Territory_Name";
            ddlterr.DataValueField = "Territory_Code";
            ddlterr.DataSource = dsTerritory;
            ddlterr.DataBind();
        }
    }

    private void FillHsptl()
    {

        Chemist ch = new Chemist();
        if (sf_code.Contains("admin"))
        {
            dsChem = ch.getNew_Hsptl_admin_Edit(MrCode, div_code, Hsptlcode);
        }
        else if (sf_code.Contains("MGR"))
        {
            dsChem = ch.getNew_Hsptl_mgr_Edit(MrCode, div_code, Hsptlcode);
        }
        if (dsChem.Tables[0].Rows.Count > 0)
        {
            //  Common_DR_Code = dsListedDR.Tables[0].Rows[0]["C_Doctor_Code"].ToString();
            txtName.Text = dsChem.Tables[0].Rows[0]["Hospitals_Name"].ToString();
            txtAddress1.Text = dsChem.Tables[0].Rows[0]["Hospitals_Address"].ToString();
            //txtcontact.Text = dsChem.Tables[0].Rows[0]["Chemists_Contact"].ToString();

            txtMobile.Text = dsChem.Tables[0].Rows[0]["Hospitals_Mobile"].ToString();



            ddlterr.SelectedValue = dsChem.Tables[0].Rows[0]["Territory_Code"].ToString();
            ddlterr.SelectedItem.Text = dsChem.Tables[0].Rows[0]["territory_Name"].ToString();


            ddlarea.SelectedItem.Text = dsChem.Tables[0].Rows[0]["Hospitals_address"].ToString();

            txtMail.Text = dsChem.Tables[0].Rows[0]["Hospitals_EMail"].ToString();



        }
    }


    protected void btnApprove_Click(object sender, EventArgs e)
    {


        string DR_Mobile = txtMobile.Text.Trim();
        if (DR_Mobile.Trim() == "")
        {
            DR_Mobile = "0";
        }
        string DR_Addr = txtAddress1.Text.Replace("'", "");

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
                int iReturn = -1;
                int HsptlcodeNew;
                ListedDR LstDoc = new ListedDR();
                Chemist chem = new Chemist();
                Product pro = new Product();
                //  int iRet = LstDoc.Final_App_FDC_New(MrCode, Listeddrcode, 0, 5, "", "", Request.QueryString["C_Doctor_Code"]);
                if (sf_code.Contains("MGR"))
                {
                    command.CommandText = " UPDATE Mas_Hospitals_One" +
                   " SET Hospitals_Name='" + txtName.Text.Trim() + "',Hospitals_Address='" + txtAddress1.Text.Trim() + "',Hospitals_Email='" + txtMail.Text.Trim() + "', " +
                   " Hospitals_Mobile='" + txtMobile.Text.Trim() + "',Territory_Code='" + ddlterr.SelectedValue.Trim() + "', LastUpdt_Date = getdate(),Hospitals_Active_Flag = 5 " +
                   " where sf_code='" + MrCode + "' and Hospitals_Code = '" + Hsptlcode + "' and Hospitals_Active_Flag = 2 and C_Hospital_Code ='" + request_Hsptl + "' ";
                    command.ExecuteNonQuery();
                    

                    command.CommandText = " update Mas_Common_Hsptl set C_Hospital_Name='" + txtName.Text.Trim() + "',C_Hospital_Address='" + txtAddress1.Text.Trim() + "', " +
                                          " C_Hospital_Mobile='" + txtMobile.Text.Trim() + "',AdminHO_Approved_Date=getdate(), " +
                                          " C_Email_ID='" + txtMail.Text.Trim() + "', C_Area_Name='" + ddlarea.SelectedItem.Text.Trim() + "',C_Territory_Name='" + ddlterr.SelectedItem.Text.Trim() + "',C_Active_Flag=0 " +
                                          " where C_Hospital_Code='" + request_Hsptl + "'  ";
                    command.ExecuteNonQuery();

                }
                else if (sf_code.Contains("admin"))
                {
                      command.CommandText = " UPDATE Mas_Hospitals_One" +
                   " SET Hospitals_Name='" + txtName.Text.Trim() + "',Hospitals_Address='" + txtAddress1.Text.Trim() + "',Hospitals_Email='" + txtMail.Text.Trim() + "', " +
                   " Hospitals_Mobile='" + txtMobile.Text.Trim() + "',Territory_Code='" + ddlterr.SelectedValue.Trim() + "', LastUpdt_Date = getdate() " +
                   " where sf_code='" + MrCode + "' and Hospitals_Code = '" + Hsptlcode + "' and Hospitals_Active_Flag = 5 and C_Hospital_Code ='" + request_Hsptl + "' ";
                    command.ExecuteNonQuery();



                    HsptlcodeNew = chem.GetHospitalCode();

                    command.CommandText = " insert into Mas_Hospital(Hospital_Code, Hospital_Name, Hospital_Address1,  Territory_Code,  Hospital_Fax, Hospital_EMail, Hospital_Mobile,Hospital_Active_Flag,Division_Code,Sf_Code,Created_Date,C_Hospital_Code) " +
                                          " (SELECT '" + HsptlcodeNew + "', Hospitals_Name, Hospitals_Address,  Territory_Code,  Hospital_Fax, Hospitals_EMail, Hospitals_Mobile,0,Division_Code,Sf_Code,getdate(),C_Hospital_Code " +
                                          " from Mas_Hospitals_One where sf_code='" + MrCode + "' and Hospitals_Code = '" + Hsptlcode + "' and Hospitals_Active_Flag = 5 and C_Hospital_Code ='" + request_Hsptl + "')";

                    command.ExecuteNonQuery();

                    command.CommandText = "DELETE from mas_Hospitals_One where sf_code='" + MrCode + "' and Hospitals_Code = '" + Hsptlcode + "' and Hospitals_Active_Flag = 5 and C_Hospital_Code ='" + request_Hsptl + "' ";
                    command.ExecuteNonQuery();

                    command.CommandText = " update Mas_Common_Hsptl set C_Hospital_Name='" + txtName.Text.Trim() + "',C_Hospital_Address='" + txtAddress1.Text.Trim() + "', " +
                                          " C_Hospital_Mobile='" + txtMobile.Text.Trim() + "',AdminHO_Approved_Date=getdate(), " +
                                          " C_Email_ID='" + txtMail.Text.Trim() + "', C_Area_Name='" + ddlarea.SelectedItem.Text.Trim() + "',C_Territory_Name='" + ddlterr.SelectedItem.Text.Trim() + "',C_Active_Flag=0 " +
                                          " where C_Hospital_Code='" + request_Hsptl + "'  ";
                    command.ExecuteNonQuery();
                }

                    transaction.Commit();
                connection.Close();

                ClientScript.RegisterStartupScript(GetType(), "Message", "<script>alert('Unique Hospital has been Approved Successfully');window.close();</script>");


            }

            catch (Exception ex)
            {

                Console.WriteLine("Commit Exception Type: {0}", ex.GetType());

                Console.WriteLine("Message: {0}", ex.Message);


                // Attempt to roll back the transaction.
                try
                {

                    transaction.Rollback();

                }

                catch (Exception ex2)
                {

                    // This catch block will handle any errors that may have occurred
                    // on the server that would cause the rollback to fail, such as
                    // a closed connection.
                    Console.WriteLine("Rollback Exception Type: {0}", ex2.GetType());

                    Console.WriteLine("  Message: {0}", ex2.Message);

                }
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Error Exists!');</script>");

            }
        }





    }
    protected void btnReject_Click(object sender, EventArgs e)
    {
        try
        {
            btnApprove.Visible = false;
            txtreject.Visible = true;
            btnSubmit.Visible = true;
            btnReject.Visible = false;
            lblRejectReason.Visible = true;
            txtreject.Focus();
        }
        catch (Exception ex)
        {

        }
    }
    protected void btnBack_Click(object sender, EventArgs e)
    {
        //System.Threading.Thread.Sleep(time);
        //Response.Redirect("../MGR/MGR_Index.aspx");
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        int iReturn = -1;

        Chemist chem = new Chemist();
        if (sf_code.Contains("MGR"))
        {
            iReturn = chem.Reject_New_Hsptl_Reason(MrCode, Hsptlcode, 1, 2, Session["sf_name"].ToString(), Request.QueryString["C_Hospital_Code"], txtreject.Text.Trim());
        }
        else if (sf_code.Contains("admin"))
        {
            iReturn = chem.Reject_New_Hsptl_Reason(MrCode, Hsptlcode, 1, 5, "admin", Request.QueryString["C_Hospital_Code"], txtreject.Text.Trim());
        }
        if (iReturn > 0)
        {
            // menu1.Status = "Listed Doctor has been Approved Successfully";
            //ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Rejected Successfully');</script>");
            ClientScript.RegisterStartupScript(GetType(), "Message", "<script>alert('Rejected Successfully');window.close();</script>");
        }
        if (iReturn != -1)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<script>alert('Rejected Successfully');window.close();</script>");
            FillHsptl();
            txtreject.Visible = false;
            lblRejectReason.Visible = false;
            btnSubmit.Visible = false;
            btnApprove.Visible = true;
        }
    }

}