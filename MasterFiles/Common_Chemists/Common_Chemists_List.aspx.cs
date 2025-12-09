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

public partial class MasterFiles_Common_Chemists_Common_Chemists_List : System.Web.UI.Page
{
    DataSet dsArea = new DataSet();
    DataSet dsChem = new DataSet();
    string sf_code = string.Empty;
    string div_code = string.Empty;
    string sf_name = string.Empty;
    DataSet dsChemist = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        Menu1.FindControl("btnBack").Visible = false;
        Menu1.Title = Page.Title;
        div_code = Session["div_code"].ToString();
        sf_code = Session["sf_code"].ToString();
        sf_name = Session["sf_name"].ToString();
        if (!Page.IsPostBack)
        {
            pnlNew.Visible = false;
            FillCity();


        }
        FindSalesForce(txtChemist.Text, cboCountry.SelectedItem.Text.Trim(), txtMob.Text);
        Ref_No();
    }
    protected void rdoNew_CheckedChanged(object sender, EventArgs e)
    {
        grdChem.Visible = false;
        pnlNew.Visible = true;
        pnlexist.Visible = false;
        FillArea();
        FillTerritory();
        FillCategory();
    }
    protected void rdoEx_CheckedChanged(object sender, EventArgs e)
    {
        grdChem.Visible = true;
        pnlexist.Visible = true;
        pnlNew.Visible = false;
    }
    protected void btnAdd_Click(object sender, EventArgs e)
    {
        int Common_code = -1;
        int Chem_code = -1;
        int unique = -1;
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
                Chemist chem = new Chemist();
                Common_code = chem.GetCommonChemCode();

                unique = chem.GetCommonChemCode_Unique(div_code);

                string city = string.Empty;
                if (txtMob.Text.Trim() == "")
                {
                    txtMob.Text = "0";
                }
                if (ddlarea.SelectedItem.Text.Trim() == "---Select---")
                {
                    city = ddlterr.SelectedItem.Text.Trim();
                }
                else
                {
                    city = ddlarea.SelectedItem.Text.Trim();
                }
                command.CommandText = " INSERT INTO Mas_Common_Chms(C_Chemist_Code,C_Chemist_Name,C_Chemist_Hospital,C_Chemist_Address_One " +
                                      " ,C_Chemist_Address_Two,C_Chemist_Contact_Person,C_Chemist_Mobile " +
                                      " ,C_Email_ID,C_Area_Name,C_Created_Date,C_Active_Flag,Division_Code,MR_Raised_Date,MR_Raised_Name,C_Territory_Name,Allocated_IDs,New_unique,Cat_Code,Unique_No) " +
                                      " VALUES('" + Common_code + "','" + txtName.Text.Trim() + "','','" + txtAddress1.Text.Trim() + "','', " +
                                      " '" + txtcontact.Text.Trim() + "','" + txtMobile.Text.Trim() + "','" + txtMail.Text.Trim() + "','" + city + "',getdate(),2, " +
                                      " '" + div_code + "',getdate(),'" + sf_name + "','" + ddlterr.SelectedItem.Text.Trim() + "','" + sf_code + ',' + "','N','" + ddlCat.SelectedValue.ToString() + "','" + unique + "')";
                command.ExecuteNonQuery();


                Chem_code = chem.GetChemistCode_one();
                command.CommandText = "insert into Mas_Chemists_One (Chemists_Code,Chemists_Name,Chemists_Address1,Chemists_Contact, Territory_Code, " +
                         " Division_Code, Sf_Code, Chemists_Active_Flag, Created_Date,C_Chemist_Code,Chemists_Email,Chemists_Mobile,Chemists_address3,Cat_Code) " +
                         " VALUES('" + Chem_code + "', '" + txtName.Text.Trim() + "', '" + txtAddress1.Text.Trim() + "', " +
                         " '" + txtcontact.Text.Trim() + "',  '" + ddlterr.SelectedValue.Trim() + "', '" + div_code + "','" + sf_code + "', 2, getdate(),'" + Common_code + "','" + txtMail.Text.Trim() + "','" + txtMobile.Text.Trim() + "','" + city + "','" + ddlCat.SelectedValue.ToString() + "')";



                command.ExecuteNonQuery();
                transaction.Commit();
                connection.Close();
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Submitted Successfully');window.location='Common_Chemists_List.aspx';</script>");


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
    protected void btnSearch_Click(object sender, EventArgs e)
    {
        txtRef.Text = "";
        FindSalesForce(txtChemist.Text, cboCountry.SelectedItem.Text.Trim(), txtMob.Text);

    }
    private void FillTerritory()
    {
        DataSet dsTerritory = new DataSet();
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
    private void FillArea()
    {
        DataSet dsArea2 = new DataSet();
        Chemist chem = new Chemist();
        dsArea2 = chem.GetArea_Chem(div_code);
        ddlarea.DataTextField = "C_Area_Name";
        ddlarea.DataValueField = "C_Area_Name";
        ddlarea.DataSource = dsArea2;
        ddlarea.DataBind();
        ddlarea.Items.Insert(0, "---Select---");

    }
    private void FindSalesForce(string chem_Name, string areaName, string mob)
    {
        if (chem_Name == "ChemistName")
        {
            chem_Name = "";
            txtChemist.BackColor = System.Drawing.ColorTranslator.FromHtml("#F0F8FF");
            txtChemist.ForeColor = System.Drawing.ColorTranslator.FromHtml("gray");
            txtChemist.Font.Bold = false;
        }
        else
        {
            txtChemist.BackColor = System.Drawing.ColorTranslator.FromHtml("#F2F0E1");
            txtChemist.ForeColor = System.Drawing.ColorTranslator.FromHtml("#8B0000");
            txtChemist.Font.Bold = true;
        }


        if (areaName == "AreaName")
        {
            areaName = "";
            cboCountry.BackColor = System.Drawing.ColorTranslator.FromHtml("#F0F8FF");
            cboCountry.ForeColor = System.Drawing.ColorTranslator.FromHtml("gray");
            cboCountry.Font.Bold = false;
        }
        else
        {
            cboCountry.BackColor = System.Drawing.ColorTranslator.FromHtml("#F2F0E1");
            cboCountry.ForeColor = System.Drawing.ColorTranslator.FromHtml("#8B0000");
            cboCountry.Font.Bold = true;
        }
        if (mob == "Mobile")
        {
            mob = "";
            txtMob.BackColor = System.Drawing.ColorTranslator.FromHtml("#F0F8FF");
            txtMob.ForeColor = System.Drawing.ColorTranslator.FromHtml("gray");
            txtMob.Font.Bold = false;
        }
        else
        {
            txtMob.BackColor = System.Drawing.ColorTranslator.FromHtml("#F2F0E1");
            txtMob.ForeColor = System.Drawing.ColorTranslator.FromHtml("#8B0000");
            txtMob.Font.Bold = true;
        }

        string sFind = string.Empty;
        string sFind1 = string.Empty;

        //  sFind = "  (C_Doctor_Name like '%" + Doc_Name + "%' and C_Doctor_Cat_Name like '% " + Cat + "%' and C_Doctor_HQ like '% " + Hq + "%' and C_Doctor_Qual_Name like '% " + Qual + "%' ) AND Division_Code in ('" + div_code + "') ";


        if (!string.IsNullOrWhiteSpace(chem_Name))
        {
            sFind += " and ([C_Chemist_Name] like '%" + chem_Name.Trim() + "%')";
        }
        if (!string.IsNullOrWhiteSpace(areaName))
        {
            sFind += " and ([C_Area_Name] like '%" + areaName.Trim() + "%')";
        }
        if (!string.IsNullOrWhiteSpace(mob))
        {
            sFind += " and ([C_Chemist_Mobile] like '%" + mob.Trim() + "%')";
        }
        if (sFind != "")
        {

            Chemist sf = new Chemist();
            dsChem = sf.FindChem_ALL(sFind, sf_code);
            if (dsChem.Tables[0].Rows.Count > 0)
            {
                grdChem.Visible = true;
                grdChem.DataSource = dsChem;
                grdChem.DataBind();
            }
            else
            {
                grdChem.DataSource = dsChem;
                grdChem.DataBind();
            }
        }


    }
    protected void grdChem_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        grdChem.PageIndex = e.NewPageIndex;
        FindSalesForce(txtChemist.Text, cboCountry.SelectedItem.Text.Trim(), txtMob.Text);

    }
    protected void btnClear_Click(object sender, EventArgs e)
    {
        txtChemist.Text = "ChemistName";


        cboCountry.Text = "AreaName";
        txtMob.Text = "Mobile";


        txtRef.Text = "";
        grdChem.Visible = false;

    }
    private void FillCity()
    {
        Chemist chem = new Chemist();
        dsArea = chem.GetArea_Chem(div_code);
        cboCountry.DataTextField = "C_Area_Name";
        cboCountry.DataValueField = "C_Area_Name";
        cboCountry.DataSource = dsArea;
        cboCountry.DataBind();
        cboCountry.Items.Insert(0, "AreaName");

    }
    private void Ref_No()
    {

        if (txtRef.Text.Trim() != "")
        {

            txtChemist.Text = "ChemistName";


            cboCountry.Text = "AreaName";
            txtMob.Text = "Mobile";
            grdChem.Visible = false;
            Chemist chem = new Chemist();
            DataSet dsChem = new DataSet();
            dsChem = chem.Get_Uni_Chem_Unique(Convert.ToString(txtRef.Text.Trim()), div_code);
            if (dsChem.Tables[0].Rows.Count > 0)
            {
                grdChem.Visible = true;
                grdChem.DataSource = dsChem;
                grdChem.DataBind();
            }
            else
            {
                grdChem.DataSource = dsChem;
                grdChem.DataBind();
            }
        }

    }
    protected void btnRef_Click(object sender, EventArgs e)
    {
        Ref_No();
    }
    private void FillCategory()
    {
        Chemist chem = new Chemist();

        dsChemist = chem.FetchCategory_Div(div_code);
        if (dsChemist.Tables[0].Rows.Count > 0)
        {
            ddlCat.DataTextField = "Chem_Cat_SName";
            ddlCat.DataValueField = "Cat_Code";
            ddlCat.DataSource = dsChemist;
            ddlCat.DataBind();
        }
    }
}