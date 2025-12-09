using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.IO;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;

public partial class MasterFiles_Common_Chemists_Common_Chemist_Add_Ex : System.Web.UI.Page
{
    DataSet dsListedDR = null;
    DataSet dsDoctor = new DataSet();
    DataSet dsdiv = null;
    string sf_code = string.Empty;
    string div_code = string.Empty;
    string strdiv_code = string.Empty;
    string sf_type = string.Empty;
    string Common_DR_Code = string.Empty;
    string strsf_code = string.Empty;
    string strFieledForceName = string.Empty;
    string str_terrcode = string.Empty;
    string AllocateIds = string.Empty;
    string Allocate = string.Empty;
    DataSet dsSpec = new DataSet();
    string Spec_SName = string.Empty;
    ListItem liTerr = new ListItem();
    DataTable dtDoctor;
    DataTable dtCatg = new DataTable();
    DataTable dtDoctor1;
    DataTable dtDoctor2;
    DataTable dtDoctor3;
    DataTable dtDoctor4;
    DataTable dtDoctor5;
    DataTable dtDoctor6;
    DataSet dsTP = null;
    string[] sfCode;
    string[] terrCode;
    int maxrows = 0;
    int currow = 0;
    int i = 0;
    int request_type = -1;
    int iIndex;
    int iIndexterr;
    int request_chem = -1;
    DataSet dsTerr = new DataSet();
    DataSet dsTerritory = new DataSet();
    DataSet dslstSpec = new DataSet();
    DataSet dslstCat = new DataSet();
    DataSet dslstCls = new DataSet();
    DataSet dsProd = new DataSet();
    string MrCode = string.Empty;
    string mode = string.Empty;
    DataSet dsChemist = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        sf_type = Session["sf_type"].ToString();
        sf_code = Session["sf_code"].ToString();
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
        hdndivCode.Value = div_code;
        MrCode = Request.QueryString["mrcode"].ToString();
        mode = Request.QueryString["mode"].ToString();

        //    div_code = Session["div_code"].ToString();
        Division dv = new Division();
        // menu1.FindControl("btnBack").Visible = false;
        // menu1.Title = Page.Title;
        Session["backurl"] = "Common_Chemists_List.aspx";


        if (!Page.IsPostBack)
        {
            SalesForce sf = new SalesForce();
            dsdiv = sf.getSfName_Mr(MrCode);
            if (dsdiv.Tables[0].Rows.Count > 0)
            {
                strFieledForceName = dsdiv.Tables[0].Rows[0]["Sf_Name"].ToString();
                LblForceName.Text = "Field Force Name : " + strFieledForceName;
            }
            //if (Request.QueryString["type"] != null)
            //{
            //    if ((Request.QueryString["type"].ToString() == "1"))
            //    {
   

            FillTerritory();
            FillCategory();

            request_chem = Convert.ToInt32(Request.QueryString["C_Chemist_Code"]);
            request_type = Convert.ToInt16(Request.QueryString["type"]);


            LoadDoctor(request_type, request_chem);


            //}

            //}
        }
    }
    private void FillTerritory()
    {
        Territory terr = new Territory();
        dsTerritory = terr.getTerritory_Transfer(sf_code);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            ddlterr.DataTextField = "Territory_Name";
            ddlterr.DataValueField = "Territory_Code";
            ddlterr.DataSource = dsTerritory;
            ddlterr.DataBind();
        }
    }




    private void LoadDoctor(int request_type, int request_chem)
    {
        if (request_type == 1)
        {
            btnsubmit.Visible = true;
            btnApprove.Visible = false;
            btnReject.Visible = false;
            Chemist chem = new Chemist();
            dsListedDR = chem.Get_Uni_Chem(Convert.ToString(request_chem));
            if (dsListedDR.Tables[0].Rows.Count > 0)
            {
                Common_DR_Code = dsListedDR.Tables[0].Rows[0]["C_Chemist_Code"].ToString();
                lblChem.Text = dsListedDR.Tables[0].Rows[0]["C_Chemist_Name"].ToString();
                lblRAddr.Text = dsListedDR.Tables[0].Rows[0]["C_Chemist_Address_One"].ToString();

                lblMob.Text = dsListedDR.Tables[0].Rows[0]["C_Chemist_Mobile"].ToString();
                lblCont.Text = dsListedDR.Tables[0].Rows[0]["C_Chemist_Contact_Person"].ToString();

                lblareaName.Text = dsListedDR.Tables[0].Rows[0]["C_Area_Name"].ToString();

                

            }
        }
        else if (mode == "Existing")
        {
            btnsubmit.Visible = false;
            Chemist chem = new Chemist();
            if (sf_code.Contains("MGR"))
            {
                dsListedDR = chem.getChem_Ex(MrCode, div_code, Request.QueryString["Chemists_Code"], Request.QueryString["C_Chemist_Code"]);
            }
            else if (sf_code.Contains("admin"))
            {
                dsListedDR = chem.getChem_Ex_admin(MrCode, div_code, Request.QueryString["Chemists_Code"], Request.QueryString["C_Chemist_Code"]);
            }
            if (dsListedDR.Tables[0].Rows.Count > 0)
            {
                Common_DR_Code = dsListedDR.Tables[0].Rows[0]["Chemists_Code"].ToString();
                lblCont.Text = dsListedDR.Tables[0].Rows[0]["Chemists_Contact"].ToString();

                lblChem.Text = dsListedDR.Tables[0].Rows[0]["Chemists_Name"].ToString();

                lblRAddr.Text = dsListedDR.Tables[0].Rows[0]["Chemists_Address1"].ToString();

                lblMob.Text = dsListedDR.Tables[0].Rows[0]["Chemists_Mobile"].ToString();

                lblareaName.Text = dsListedDR.Tables[0].Rows[0]["Chemists_Address3"].ToString();

                ddlterr.SelectedValue = dsListedDR.Tables[0].Rows[0]["Territory_Code"].ToString();
                ddlterr.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["territory_Name"].ToString();

                //   ddlQual.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Qual_Short_Name"].ToString();

                // lblReg.Text = dsListedDR.Tables[0].Rows[0]["ListedDr_RegNo"].ToString();

                //  strsf_code = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(15).ToString();
                //  str_terrcode = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(17).ToString();
                //  lblHQ.Text = dsListedDR.Tables[0].Rows[0]["MR_HQ_Name"].ToString();
              
                ddlterr.Enabled = false;






            }


        }
        else if (mode == "New")
        {
            btnsubmit.Visible = false;
            ListedDR lst2 = new ListedDR();
            dsListedDR = lst2.getNew_dr(MrCode, Convert.ToString(request_chem));
            if (dsListedDR.Tables[0].Rows.Count > 0)
            {
                Common_DR_Code = dsListedDR.Tables[0].Rows[0]["C_Doctor_Code"].ToString();
              
                lblRAddr.Text = dsListedDR.Tables[0].Rows[0]["ListedDr_Address1"].ToString();
            
                lblMob.Text = dsListedDR.Tables[0].Rows[0]["ListedDr_Mobile"].ToString();


             

                ddlterr.SelectedValue = dsListedDR.Tables[0].Rows[0]["territory_code"].ToString();
                ddlterr.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["territory_Name"].ToString();

                //   ddlQual.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Qual_Short_Name"].ToString();


                //  strsf_code = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(15).ToString();
                //  str_terrcode = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(17).ToString();
                //  lblHQ.Text = dsListedDR.Tables[0].Rows[0]["MR_HQ_Name"].ToString();
                
                ddlterr.Enabled = false;



            }
        }
    }

    private void FillDiv()
    {

        for (int j = 0; j < dsdiv.Tables[0].Rows.Count; j++)
        {
            GridView gv = new GridView();
            gv.CssClass = "aclass";
            gv.Attributes.Add("class", "aclass");

            Label lbl = new Label();
            lbl.CssClass = "lbl";
            lbl.Attributes.Add("class", "lbl");

            if (dsdiv.Tables[0].Rows.Count > 0)
            {
                lbl.Text = dsdiv.Tables[0].Rows[j]["Division_Name"].ToString();
                // state_code = dsdiv.Tables[0].Rows[j]["State_Code"].ToString();
            }

            gv.DataSource = dsdiv;
            gv.DataBind();
            if (dsdiv.Tables[0].Rows.Count > 0)
            {
                lbl.Attributes.Add("align", "center");
                pnl.Controls.Add(lbl);
                pnl.Controls.Add(gv);

            }
        }
    }




    protected void btnsubmit_Click(object sender, EventArgs e)
    {
      
        string StrTerritory_Code = string.Empty;
   
        string strUsername = string.Empty;
  
        int ChemCode;

        string Chem_Name = lblChem.Text.Trim();


        string Chem_Mobile = lblMob.Text.ToString();
        string Chem_Address = lblRAddr.Text.ToString();
   
        
        //   string DR_Reg = lblReg.Text.Trim();
        //  string DR_Area = lblArea.Text.Trim();
        SqlConnection conn = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
        conn.Open();
       

        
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

                SqlConnection con1 = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);

                string ChkHead = "select C_Chemist_Code from Mas_Common_Chms where C_Chemist_Code ='" + Request.QueryString["C_Chemist_Code"] + "' and  Allocated_IDs like '%" + sf_code + "%' ";
                SqlCommand cmd1;
                cmd1 = new SqlCommand(ChkHead, con1);
                con1.Open();
                SqlDataAdapter da1 = new SqlDataAdapter(cmd1);

                da1.Fill(dsDoctor);
                con1.Close();
                //    dsSecHead = ss.Get_Head_Slno_Tran(ddlDivision.SelectedValue, strSf_Code);
                if (dsDoctor.Tables[0].Rows.Count > 0)
                {
                    //  command.CommandText = "select count(C_Doctor_Code) from Mas_ListedDr where C_Doctor_Code =" + Request.QueryString["C_Doctor_Code"] + " and sf_code = '" + sf_code + "' and ListedDr_Active_Flag=0 ";
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<script>alert('Already Exist');window.close();window.opener.location.reload();</script>");
                }
                else
                {
                    Chemist objChem = new Chemist();
                    ChemCode = objChem.GetChemistCode();
                    command.CommandText = " insert into Mas_Chemists (Chemists_Code,Chemists_Name,Chemists_Address1,Chemists_Phone,Chemists_Contact, Territory_Code, " +
                             " Division_Code, Sf_Code, Chemists_Active_Flag, Created_Date,C_Chemist_Code,Chemists_Address3,Cat_Code) " +
                             " VALUES('" + ChemCode + "', '" + Chem_Name + "', '" + Chem_Address + "', '', " +
                             " '" + lblCont.Text.Trim() + "',  '" + ddlterr.SelectedValue.Trim() + "', '" + div_code + "','" + sf_code + "', 2, getdate(),'" + Request.QueryString["C_Chemist_Code"] + "','" + lblareaName .Text.Trim()+ "','" + ddlCat.SelectedValue.ToString() + "')";


                    command.ExecuteNonQuery();


                    command.CommandText = "update Mas_Common_Chms set Allocated_IDs =Allocated_IDs+'" + sf_code + "'+','  where C_Chemist_Code= '" + Request.QueryString["C_Chemist_Code"] + "' ";

                    command.ExecuteNonQuery();


                    transaction.Commit();
                    connection.Close();
                    //  ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Created Successfully'); { self.close() };</script>");
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<script>alert('Submitted Successfully');window.close();window.opener.location.reload();</script>");
                }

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
    protected void btnApprove_Click(object sender, EventArgs e)
    {
        int iReturn = -1;


        if (mode == "Existing")
        {

            Chemist chem = new Chemist();
            if (sf_code.Contains("MGR"))
            {
                iReturn = chem.ApproveAdd_Chemist(MrCode, Request.QueryString["Chemists_Code"], 5, 2, Session["sf_name"].ToString(), Request.QueryString["C_Chemist_Code"]);
            }
            else if (sf_code.Contains("admin"))
            {
                iReturn = chem.ApproveAdd_Chemist(MrCode, Request.QueryString["Chemists_Code"], 0, 5, "admin", Request.QueryString["C_Chemist_Code"]);
            }
                if (iReturn > 0)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<script>alert('Approved Successfully');window.close();window.opener.location.reload();</script>");
            }



        }

        



    }
    protected void btnReject_Click(object sender, EventArgs e)
    {
        try
        {
            btnApprove.Visible = false;
            txtreject.Visible = true;
            btnConfirmRej.Visible = true;
            btnReject.Visible = false;
            lblRejectReason.Visible = true;
            txtreject.Focus();
        }
        catch (Exception ex)
        {

        }
    }

    protected void btnConfirmRej_Click(object sender, EventArgs e)
    {
        int iReturn = -1;
        if (sf_code.Contains("MGR"))
        {
            Chemist chem = new Chemist();
            iReturn = chem.Reject_Chemists_Unique(MrCode, Request.QueryString["Chemists_Code"], 4, 2, txtreject.Text.Trim(), Request.QueryString["C_Chemist_Code"]);
        }
        else if (sf_code.Contains("admin"))
        {
            Chemist chem = new Chemist();
            iReturn = chem.Reject_Chemists_Unique(MrCode, Request.QueryString["Chemists_Code"], 4,5, txtreject.Text.Trim(), Request.QueryString["C_Chemist_Code"]);
        }
        if (iReturn != -1)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<script>alert('Rejected Successfully');window.close();window.opener.location.reload();</script>");
           
        }
    }
    private void FillCategory()
    {
        Chemist chem = new Chemist();
      
        dsChemist = chem.FetchCategory_Div(div_code);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            ddlCat.DataTextField = "Chem_Cat_SName";
            ddlCat.DataValueField = "Cat_Code";
            ddlCat.DataSource = dsChemist;
            ddlCat.DataBind();
        }
    }
}
