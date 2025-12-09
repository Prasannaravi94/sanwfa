using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;

public partial class MasterFiles_MR_CIP_CIP_Edit : System.Web.UI.Page
{
    string div_code = string.Empty;
    string sf_code = string.Empty;
    string id = string.Empty;
    DataSet dsListedCip = null;
    DataSet dsSub = null;
    DataSet dsSubDivision = null;
    DataSet dsSalesForce = null;
    string strName = string.Empty;
    int time;
    int iIndex;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    bool bsrch = false;
    int i;
    int iCnt;
    int iReturn = -1;
    int search = 0;
    DataSet dsDoc = null;
    string CIP_id = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sf_code = Session["sf_code"].ToString();
        if (Session["sf_type"].ToString() == "1")
        {
            sf_code = Session["sf_code"].ToString();
            UserControl_MR_Menu Usc_MR =
          (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
            Divid.Controls.Add(Usc_MR);
            Usc_MR.Title = this.Page.Title;
            //menu1.Visible = true;
            //menu1.FindControl("btnBack").Visible = true;

            lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                                 "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                                  "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
            btnBack.Visible = false;

        }
        else
        {
            sf_code = Session["sf_code"].ToString();
            if (Session["sf_code_Temp"].ToString() != "")
            {
                sf_code = Session["sf_code_Temp"].ToString();
            }
            UserControl_MenuUserControl Admin =
            (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
            Divid.Controls.Add(Admin);
            Divid.FindControl("btnBack").Visible = false;
            Admin.Title = this.Page.Title;
            Session["backurl"] = "CIP_details.aspx";
            lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                                  "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                                   "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
        }

        if (div_code.Trim() != "46")
        {
            foreach (ListItem item in CblCipCode.Items)
            {
                if ((item.Value) == "LeadStage_code" || (item.Value) == "Branch_code" || (item.Value) == "Tariff_code" || (item.Value) == "LeadType_code" || (item.Value) == "LeadSource_code" || (item.Value) == "Category_Id" || (item.Value) == "Gender" ||  (item.Value) == "Pincode" || (item.Value) == "Address1")
                {
                    item.Attributes.Add("style", "display:none;");

                }
            }
        }


        if (!Page.IsPostBack)
        {
            Session["backurl"] = "CIP_details.aspx";
            //menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);

          


        }
    }
   
    protected DataSet FillTerritory()
    {
        ListedDR lstDR = new ListedDR();
        dsListedCip = lstDR.FetchTerritory(sf_code);
        if (dsListedCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "Territory_Name";
            ddlSrc2.DataValueField = "Territory_Code";
            ddlSrc2.DataSource = dsListedCip;
            ddlSrc2.DataBind();
        }
      
        return dsListedCip;
    }
    protected DataSet FillQualification()
    {
        CIP lstCIP = new CIP();
        dsListedCip = lstCIP.FetchQualification(sf_code);
        if (dsListedCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "name";
            ddlSrc2.DataValueField = "id";
            ddlSrc2.DataSource = dsListedCip;
            ddlSrc2.DataBind();
        }
        return dsListedCip;
    }
    protected DataSet FillDepartment()
    {
        ListedDR lstDR = new ListedDR();
        dsListedCip = lstDR.FetchDepartment(sf_code);
        if (dsListedCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "Cip_Department_Name";
            ddlSrc2.DataValueField = "Cip_Department_Code";
            ddlSrc2.DataSource = dsListedCip;
            ddlSrc2.DataBind();
        }
        return dsListedCip;
    }
    protected DataSet FillDesignation()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchDesignation(sf_code);
        if (dsListedCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "name";
            ddlSrc2.DataValueField = "id";
            ddlSrc2.DataSource = dsListedCip;
            ddlSrc2.DataBind();
        }
        return dsListedCip;
    }
    
    protected DataSet FillLeadStage_New()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchLeadStage_New(sf_code);
        if (dsListedCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "LeadStage_Name";
            ddlSrc2.DataValueField = "LeadStage_Id";
            ddlSrc2.DataSource = dsListedCip;
            ddlSrc2.DataBind();
    }

        return dsListedCip;
    }

    protected DataSet FillLeadType_New()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchLeadType_New(sf_code);

        if (dsListedCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "LeadType_Name";
            ddlSrc2.DataValueField = "LeadType_Id";
            ddlSrc2.DataSource = dsListedCip;
            ddlSrc2.DataBind();
        }

        return dsListedCip;

    }
    protected DataSet FillLeadSource_New()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchLeadSource_New(sf_code);
        if (dsListedCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "LeadSource_Name";
            ddlSrc2.DataValueField = "LeadSource_Id";
            ddlSrc2.DataSource = dsListedCip;
       
            ddlSrc2.DataBind();
        }

        return dsListedCip;


    }

    protected DataSet FillTarriff_New()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchApplicableTariff_New(sf_code);
        if (dsListedCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "ApplicableTariff_Name";
            ddlSrc2.DataValueField = "ApplicableTariff_Id";
            ddlSrc2.DataSource = dsListedCip;

            ddlSrc2.DataBind();
        }

        return dsListedCip;


    }
    protected DataSet FillCPcategory_New()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchCIPCategory_New(sf_code);
        if (dsListedCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "Category_Name";
        ddlSrc2.DataValueField = "Category_Id";
        ddlSrc2.DataSource = dsListedCip;

          ddlSrc2.DataBind();
      }

        return dsListedCip;
    }
    protected DataSet FillBranch_New()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchBranch_New(sf_code);
        if (dsListedCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "LeadBranch_Name";
            ddlSrc2.DataValueField = "LeadBranch_Id";
            ddlSrc2.DataSource = dsListedCip;
            ddlSrc2.DataBind();
        }

        return dsListedCip;
    }
    protected DataSet FillClass()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchClass(sf_code);
        if (dsListedCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "Doc_ClsName";
            ddlSrc2.DataValueField = "Doc_ClsCode";
            ddlSrc2.DataSource = dsListedCip;
            ddlSrc2.DataBind();
        }

        return dsListedCip;
    }
    protected void Hospitalcode_SelectedIndexChanged(object sender, EventArgs e)
    {

        string name1 = "";
        string id1 = "";
        GridViewRow gv = (GridViewRow)((Control)sender).NamingContainer;
        CheckBoxList check = (CheckBoxList)gv.FindControl("Hospital_Code");
        TextBox txthospital = (TextBox)gv.FindControl("TextBox1");
        HiddenField hdnhospitalId = (HiddenField)gv.FindControl("hdnhospitalId");
        txthospital.Text = "";
        hdnhospitalId.Value = "";
        for (int i = 0; i < check.Items.Count; i++)
        {
            if (check.Items[i].Selected)
            {
                name1 += check.Items[i].Text + ",";
                id1 += check.Items[i].Value + ",";
            }
        }
        //if (name1 == "")
        //{
        // //   name1 = "NIL";
        //} 


        txthospital.Text = name1.TrimEnd(',');
        hdnhospitalId.Value = id1.TrimEnd(',');
    }

    protected DataSet FillHospital()
    {
        CIP lstCip = new CIP();
        dsListedCip = lstCip.FetchHospital(sf_code);
        if (dsListedCip.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "Hospital_Name";
            ddlSrc2.DataValueField = "Hospital_Code";
            ddlSrc2.DataSource = dsListedCip;
            ddlSrc2.DataBind();
        }
        return dsListedCip;
    }
    protected void btnBack_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        try
        {
            Server.Transfer("CIP_details.aspx");
        }
        catch (Exception ex)
        {

        }
    }

    protected void btn_Update_click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        string cntrl = string.Empty;
        string prod_code = string.Empty;
        string strTextBox = string.Empty;
        string strTextBoxnme = string.Empty;
        string stxt = string.Empty;
        bool bSDP = false;
        string sSDP = string.Empty;

        foreach (GridViewRow gridRow in GrdCip.Rows)
        {
            // string Listed_DR_Terr = string.Empty;
            for (i = 0; i < CblCipCode.Items.Count; i++)
            {
                if (CblCipCode.Items[i].Selected == true)
                {
                    cntrl = CblCipCode.Items[i].Value.ToString();

                    if ((i != 1) && (i != 2) && (i != 3) && (i != 4) && (i != 9) && (i != 10) && (i != 11) && (i != 12) && (i != 13) && (i != 14) && (i != 15) && (i != 16))
                    {
                       
                        TextBox sTextBox = (TextBox)gridRow.Cells[1].FindControl(cntrl);
                        Label lblid = (Label)gridRow.Cells[1].FindControl("lblid");
                        stxt = lblid.Text.ToString();
                        strTextBox = strTextBox + CblCipCode.Items[i].Value + "= '" + sTextBox.Text + "',";



                    }
                    else if ((i != 5) && (i != 6) && (i != 7) && (i != 8) && (i != 16))
                    {

                        DropDownList sDDL = (DropDownList)gridRow.Cells[1].FindControl(cntrl);
                        stxt = sDDL.SelectedValue.ToString();

                        Label lblid = (Label)gridRow.Cells[1].FindControl("lblid");
                        CIP_id = lblid.Text.ToString();
                        strTextBox = strTextBox + CblCipCode.Items[i].Value + "= '" + stxt + "',";


                        if (CblCipCode.Items[i].Value.Trim() == "Doc_QuaCode")
                        {

                            strTextBox = strTextBox + "Qua_Name = '" + sDDL.SelectedItem.Text.ToString() + "',";


                        }
                        if (CblCipCode.Items[i].Value.Trim() == "Territory_Code")
                        {

                            strTextBox = strTextBox + "Territory_Name = '" + sDDL.SelectedItem.Text.ToString() + "',";

                        }
                        //if (CblCipCode.Items[i].Value.Trim() == "Cls_code")
                        //{

                        //    strTextBox = strTextBox + "Type = '" + sDDL.SelectedItem.Text.ToString() + "',";

                        //}
                        if (CblCipCode.Items[i].Value.Trim() == "Depart_code")
                        {

                            strTextBox = strTextBox + "Department_Name = '" + sDDL.SelectedItem.Text.ToString() + "',";

                        }
                        if (CblCipCode.Items[i].Value.Trim() == "Desig_code")
                        {

                            strTextBox = strTextBox + "Designation_Name = '" + sDDL.SelectedItem.Text.ToString() + "',";
                        }
                        if (CblCipCode.Items[i].Value.Trim() == "LeadStage_code")
                        {

                            strTextBox = strTextBox + "LeadStage_Name = '" + sDDL.SelectedItem.Text.ToString() + "',";
                        }

                        if (CblCipCode.Items[i].Value.Trim() == "Branch_code")
                        {

                            strTextBox = strTextBox + "Branch_Name = '" + sDDL.SelectedItem.Text.ToString() + "',";
                        }
                        if (CblCipCode.Items[i].Value.Trim() == "Tariff_code")
                        {

                            strTextBox = strTextBox + "Tariff_Name = '" + sDDL.SelectedItem.Text.ToString() + "',";
                        }
                        if (CblCipCode.Items[i].Value.Trim() == "LeadType_code")
                        {

                            strTextBox = strTextBox + "LeadType_name = '" + sDDL.SelectedItem.Text.ToString() + "',";
                        }

                        if (CblCipCode.Items[i].Value.Trim() == "LeadSource_code")
                        {

                            strTextBox = strTextBox + "LeadSource_name = '" + sDDL.SelectedItem.Text.ToString() + "',";
                        }

                        if (CblCipCode.Items[i].Value.Trim() == "Category_Id")
                        {

                            strTextBox = strTextBox + "Category_Name = '" + sDDL.SelectedItem.Text.ToString() + "',";
                        }




                    }
                    else if (i == 16)
                    {
                        string SubId = "";
                        string Subname = "";
                        Label lblid = (Label)gridRow.Cells[1].FindControl("lblid");
                        CIP_id = lblid.Text.ToString();

                        HiddenField hdnhospitalId = (HiddenField)gridRow.Cells[1].FindControl("hdnhospitalId");
                        CheckBoxList check = (CheckBoxList)gridRow.Cells[1].FindControl(cntrl);
                        for (int j = 0; j < check.Items.Count; j++)
                        {
                            if (check.Items[j].Selected)
                            {
                                if (check.Items[j].Text != "ALL")
                                {

                                    SubId += check.Items[j].Value + ",";
                                    Subname += check.Items[j].Text + ",";
                                }

                            }
                        }

                        stxt = SubId;
                        string stxtnme = Subname;
                        strTextBox = strTextBox + CblCipCode.Items[i].Value + "= '" + stxt + "',Hospital_Name ='" + stxtnme + "', ";

                    }
                }
            }

            if (strTextBox.Trim().Length > 0)
            {
                Label lblid = (Label)gridRow.Cells[1].FindControl("lblid");
                CIP_id = lblid.Text.ToString();

                strTextBox = strTextBox + " lastupdt_date = getdate() ";
                CIP lstCip = new CIP();
                iReturn = lstCip.BulkEdit(strTextBox, CIP_id);
                strTextBox = "";
            }
        }

        if (iReturn > 0)
        {
            // menu1.Status = "Listed Doctor detail(s) have been updated Successfully";
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>createCustomAlert('Updated Successfully');window.location='CIP_Edit.aspx'</script>");
        }
    }
    protected void btnSave_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        btn_Update_click(sender, e);
    }
    protected DataSet FillCheckBoxList()
    {

        SubDivision dv = new SubDivision();
        dsSubDivision = dv.gethoscode(sf_code);
        return dsSubDivision;
    }
    protected void GrdCip_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {

            Label lblid = (Label)e.Row.FindControl("lblid");
            id = lblid.Text.ToString();
            CheckBoxList check = (CheckBoxList)e.Row.FindControl("Hospital_Code");
            TextBox txthosName = (TextBox)e.Row.FindControl("TextBox1");
            HiddenField hdnSubDivisionId = (HiddenField)e.Row.FindControl("hdnhospitalId");
            //txthosName.Text = "";
            //hdnSubDivisionId.Value = "";
            SalesForce dv = new SalesForce();
            SubDivision su = new SubDivision();
            dsSub = su.gethoscode1(div_code, sf_code, id);

            // DataTable dtDiv = new DataTable();
            string strDiv = dsSub.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
            string[] strDivSplit = strDiv.Split(',');
            //if (strDiv == "")
            //{
            //    TextBox1.Text = "NIL";
            //}
            foreach (string strsubdv in strDivSplit)
            {
                if (strsubdv.ToString() != "")
                {

                    dsSubDivision.Tables[0].DefaultView.RowFilter = "Hospital_Code in ('" + strsubdv + "')";
                    DataTable dtDiv = dsSubDivision.Tables[0].DefaultView.ToTable();
                    if(dtDiv.Rows.Count>0)
                    {
                        txthosName.Text += dtDiv.Rows[0].ItemArray.GetValue(1).ToString() + ",";
                    }
                    
                }

                //string[] strchkdiv;
                //strchkdiv = txthosName.Text.Split(',');
                foreach (string chkdiv in strDivSplit)
                {
                    for (iIndex = 0; iIndex < check.Items.Count; iIndex++)
                    {
                        if (chkdiv.Trim() == check.Items[iIndex].Value.Trim())
                        {
                            check.Items[iIndex].Selected = true;

                        }

                    }
                }
            }
        }
      
    }
    protected void ddlSrch_SelectedIndexChanged(object sender, EventArgs e)
    {
        search = Convert.ToInt32(ddlSrch.SelectedValue);
        if (search == 2)
        {
            txtsearch.Visible = true;

            ddlSrc2.Visible = false;
        }
        else
        {
            txtsearch.Visible = false;
            ddlSrc2.Visible = true;

        }
        if(search==1)
        {
            ddlSrc2.Visible = false;
        }
        if(search==3)
        {
            FillQualification();
            ddlSrc2.Visible = true;
        }
        //if (search == 4)
        //{
        //    FillTerritory();
        //    ddlSrc2.Visible = true;
        //}
        if(search==5)
        {
            FillDesignation();
            ddlSrc2.Visible = true;
        }
        if (search == 6)
        {
            FillClass();
            ddlSrc2.Visible = true;
        }
    
        if (search == 7)
        {
            FillDepartment();
            ddlSrc2.Visible = true;
        }
        //if (search == 8)
        //{
        //    FillLeadStage_New();
        //    ddlSrc2.Visible = true;
        //}
        //if (search == 9)
        //{
        //    FillBranch_New();
        //    ddlSrc2.Visible = true;
        //}
      

    }
    protected void btnClr_Click(object sender, EventArgs e)
    {
        for (i = 0; i < CblCipCode.Items.Count; i++)
        {
            CblCipCode.Items[i].Enabled = true;
            CblCipCode.Items[i].Selected = false;
            AdminSetup adm = new AdminSetup();

            dsSalesForce = adm.Get_Admin_FieldForce_SetupCip(sf_code, div_code);

            if (dsSalesForce.Tables[0].Rows.Count > 0)
            {

                strName = dsSalesForce.Tables[0].Rows[0]["Doc_Name_Chg"].ToString();
                if (strName == "1")
                {
                    ListItem approveItem = CblCipCode.Items.FindByValue("name");
                    approveItem.Enabled = false;

                    approveItem.Attributes.Add("class", "border");


                }
            }
        }

        GrdCip.DataSource = null;
        GrdCip.DataBind();
        tblDoctor.Visible = false;
        CblCipCode.Enabled = true;
        btnSave.Visible = false;
        btnUpdate.Visible = false;
    }
    protected void btnOk_Click(object sender, EventArgs e)
    {
        int count = 0;
        System.Threading.Thread.Sleep(time);
        btnSave.Visible = true;
        btnUpdate.Visible = true;
        CblCipCode.Enabled = false;
        for (i = 0; i < CblCipCode.Items.Count; i++)
        {
            if (CblCipCode.Items[i].Selected == true)
            {
                count += 1;
                bsrch = true;
            }

        }
        if (count > 5)
        {

            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>createCustomAlert('Cannot enter more than 5 field ');</script>");
            GrdCip.Visible = false;
            btnUpdate.Visible = false;
            btnSave.Visible = false;
        }
        else
        {
            if (bsrch == true)
            {
                tblDoctor.Visible = true;

                search = Convert.ToInt32(ddlSrch.SelectedValue);
                CIP LstCip = new CIP();

                if (search == 1)
                {
                    dsDoc = LstCip.getListedCIP_New(sf_code, div_code);
                    if (dsDoc.Tables[0].Rows.Count > 0)
                    {
                        GrdCip.Visible = true;
                        GrdCip.DataSource = dsDoc;
                        GrdCip.DataBind();
                    }
                    else
                    {
                        btnSave.Visible = false;
                        btnUpdate.Visible = false;
                        GrdCip.DataSource = dsDoc;
                        GrdCip.DataBind();
                    }

                }
                else if (search == 2)
                {
                    dsDoc = LstCip.getListedCIP_Name_New(sf_code, div_code, txtsearch.Text);
                    if (dsDoc.Tables[0].Rows.Count > 0)
                    {
                        GrdCip.Visible = true;
                        GrdCip.DataSource = dsDoc;
                        GrdCip.DataBind();
                    }
                    else
                    {
                        btnSave.Visible = false;
                        btnUpdate.Visible = false;
                        GrdCip.DataSource = dsDoc;
                        GrdCip.DataBind();
                    }

                }
                else if (search == 3)
                {
                    dsDoc = LstCip.getListedCIP_Qual_New(sf_code, div_code, ddlSrc2.SelectedValue);
                    if (dsDoc.Tables[0].Rows.Count > 0)
                    {
                        GrdCip.Visible = true;
                        GrdCip.DataSource = dsDoc;
                        GrdCip.DataBind();
                    }
                    else
                    {
                        btnSave.Visible = false;
                        btnUpdate.Visible = false;
                        GrdCip.DataSource = dsDoc;
                        GrdCip.DataBind();
                    }

                }
                //else if (search == 4)
                //{
                //    dsDoc = LstCip.getListedCIP_Terr(sf_code, div_code, ddlSrc2.SelectedValue);
                //    if (dsDoc.Tables[0].Rows.Count > 0)
                //    {
                //        GrdCip.Visible = true;
                //        GrdCip.DataSource = dsDoc;
                //        GrdCip.DataBind();
                //    }
                //    else
                //    {
                //        btnSave.Visible = false;
                //        btnUpdate.Visible = false;
                //        GrdCip.DataSource = dsDoc;
                //        GrdCip.DataBind();
                //    }

                //}
                else if (search == 5)
                {
                    dsDoc = LstCip.getListedCIP_Desig_New(sf_code, div_code, ddlSrc2.SelectedItem.Text);
                    if (dsDoc.Tables[0].Rows.Count > 0)
                    {
                        GrdCip.Visible = true;
                        GrdCip.DataSource = dsDoc;
                        GrdCip.DataBind();
                    }
                    else
                    {
                        btnSave.Visible = false;
                        btnUpdate.Visible = false;
                        GrdCip.DataSource = dsDoc;
                        GrdCip.DataBind();
                    }

                }
                else if (search == 6)
                {
                    dsDoc = LstCip.getListedCIP_Class_New(sf_code, div_code, ddlSrc2.SelectedItem.Text);
                    if (dsDoc.Tables[0].Rows.Count > 0)
                    {
                        GrdCip.Visible = true;
                        GrdCip.DataSource = dsDoc;
                        GrdCip.DataBind();
                    }
                    else
                    {
                        btnSave.Visible = false;
                        btnUpdate.Visible = false;
                        GrdCip.DataSource = dsDoc;
                        GrdCip.DataBind();
                    }

                }
                else if (search == 7)
                {
                    dsDoc = LstCip.getListedCIP_Department_New(sf_code, div_code, ddlSrc2.SelectedItem.Text);
                    if (dsDoc.Tables[0].Rows.Count > 0)
                    {
                        GrdCip.Visible = true;
                        GrdCip.DataSource = dsDoc;
                        GrdCip.DataBind();
                    }
                    else
                    {
                        btnSave.Visible = false;
                        btnUpdate.Visible = false;
                        GrdCip.DataSource = dsDoc;
                        GrdCip.DataBind();
                    }

                }

                //else if (search == 8)
                //{
                //    dsDoc = LstCip.getListedCIP_Laed(sf_code, div_code, ddlSrc2.SelectedItem.Text);
                //    if (dsDoc.Tables[0].Rows.Count > 0)
                //    {
                //        GrdCip.Visible = true;
                //        GrdCip.DataSource = dsDoc;
                //        GrdCip.DataBind();
                //    }
                //    else
                //    {
                //        btnSave.Visible = false;
                //        btnUpdate.Visible = false;
                //        GrdCip.DataSource = dsDoc;
                //        GrdCip.DataBind();
                //    }

                //}
                //else if (search == 9)
                //{
                //    dsDoc = LstCip.getListedCIP_Branch(sf_code, div_code, ddlSrc2.SelectedItem.Text);
                //    if (dsDoc.Tables[0].Rows.Count > 0)
                //    {
                //        GrdCip.Visible = true;
                //        GrdCip.DataSource = dsDoc;
                //        GrdCip.DataBind();
                //    }
                //    else
                //    {
                //        btnSave.Visible = false;
                //        btnUpdate.Visible = false;
                //        GrdCip.DataSource = dsDoc;
                //        GrdCip.DataBind();
                //    }

                //}

                if (CblCipCode.Items[1].Selected == true || CblCipCode.Items[2].Selected == true || CblCipCode.Items[3].Selected == true || CblCipCode.Items[4].Selected == true || CblCipCode.Items[5].Selected == true || CblCipCode.Items[7].Selected == true || CblCipCode.Items[8].Selected == true || CblCipCode.Items[9].Selected == true || CblCipCode.Items[10].Selected == true || CblCipCode.Items[11].Selected == true || CblCipCode.Items[12].Selected == true || CblCipCode.Items[13].Selected == true || CblCipCode.Items[14].Selected == true  || CblCipCode.Items[15].Selected == true)
                {
                    foreach (GridViewRow gridRow in GrdCip.Rows)
                    {
                        Label lblid = (Label)gridRow.Cells[1].FindControl("lblid");
                        CIP_id = lblid.Text.ToString();
                      //  DropDownList Territory = (DropDownList)gridRow.Cells[3].FindControl("Territory_Code");
                        DropDownList Designation = (DropDownList)gridRow.Cells[4].FindControl("Desig_code");
                        DropDownList Qualification = (DropDownList)gridRow.Cells[5].FindControl("Doc_QuaCode");
                        DropDownList Class = (DropDownList)gridRow.Cells[6].FindControl("Cls_code");
                    
                        DropDownList Department = (DropDownList)gridRow.Cells[7].FindControl("Depart_code");
                        DropDownList Lead = (DropDownList)gridRow.Cells[9].FindControl("LeadStage_code");
                        DropDownList Branch = (DropDownList)gridRow.Cells[10].FindControl("Branch_code");
                        DropDownList Tariff = (DropDownList)gridRow.Cells[11].FindControl("Tariff_code");
                        DropDownList LeadType = (DropDownList)gridRow.Cells[12].FindControl("LeadType_code");
                        DropDownList LeadSource = (DropDownList)gridRow.Cells[13].FindControl("LeadSource_code");
                        DropDownList Category = (DropDownList)gridRow.Cells[14].FindControl("Category_Id");
                        DropDownList Gender = (DropDownList)gridRow.Cells[15].FindControl("Gender");

                        if (CblCipCode.Items[0].Selected == true || CblCipCode.Items[1].Selected == true || CblCipCode.Items[2].Selected == true || CblCipCode.Items[3].Selected == true || CblCipCode.Items[4].Selected == true||CblCipCode.Items[5].Selected==true || CblCipCode.Items[7].Selected == true || CblCipCode.Items[8].Selected == true || CblCipCode.Items[9].Selected == true || CblCipCode.Items[10].Selected == true || CblCipCode.Items[11].Selected == true || CblCipCode.Items[12].Selected == true || CblCipCode.Items[13].Selected == true || CblCipCode.Items[14].Selected == true || CblCipCode.Items[15].Selected == true)
                        {
                            DataSet dsCatgType = LstCip.getCip_Terr_Catg_Spec_Class_Qual_New(CIP_id, sf_code, div_code);
                            if (dsCatgType.Tables[0].Rows.Count > 0)
                            {
                               // Territory.SelectedValue = dsCatgType.Tables[0].Rows[0]["Territory_Code"].ToString();
                                Qualification.SelectedValue = dsCatgType.Tables[0].Rows[0]["Doc_QuaCode"].ToString();
                                Designation.SelectedValue = dsCatgType.Tables[0].Rows[0]["Desig_code"].ToString();
                                Class.SelectedValue = dsCatgType.Tables[0].Rows[0]["Cls_code"].ToString();
                               
                                Department.SelectedValue= dsCatgType.Tables[0].Rows[0]["Depart_code"].ToString();
                                Lead.SelectedValue = dsCatgType.Tables[0].Rows[0]["LeadStage_code"].ToString();
                                Branch.SelectedValue = dsCatgType.Tables[0].Rows[0]["Branch_code"].ToString();
                                Tariff.SelectedValue = dsCatgType.Tables[0].Rows[0]["Tariff_code"].ToString();
                                LeadType.SelectedValue = dsCatgType.Tables[0].Rows[0]["LeadType_code"].ToString();
                                LeadSource.SelectedValue = dsCatgType.Tables[0].Rows[0]["LeadSource_code"].ToString();
                                Category.SelectedValue = dsCatgType.Tables[0].Rows[0]["Category_Id"].ToString();
                              

                                Gender.SelectedValue = dsCatgType.Tables[0].Rows[0]["Gender"].ToString();


                            }
                            if (CblCipCode.Items[16].Selected == true)
                            {

                                //if (ViewState["ShowHideTerritory"].ToString() != "1")
                                //{

                                //    DropDownList ddlhosp = (DropDownList)gridRow.Cells[11].FindControl("Hospital_Code");

                                //    if (dsCatgType.Tables[0].Rows.Count > 0)
                                //        ddlhosp.SelectedValue = dsCatgType.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                                //}
                                //else
                                //{
                                    TextBox TextBox1 = (TextBox)gridRow.Cells[18].FindControl("TextBox1");
                                    CheckBoxList Hospital_Code = (CheckBoxList)gridRow.Cells[18].FindControl("Hospital_Code");

                                    if (dsCatgType.Tables[0].Rows.Count > 0)
                                    {
                                        string value = dsCatgType.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                                        string[] strStateSplit = value.Split(',');
                                        foreach (string strsubdv in strStateSplit)
                                        {
                                            if (strsubdv != "")
                                            {
                                                dsSubDivision.Tables[0].DefaultView.RowFilter = "Hospital_Code in ('" + strsubdv + "')";
                                                DataTable dt = dsSubDivision.Tables[0].DefaultView.ToTable();
                                                if (dt.Rows.Count > 0)
                                                {
                                                    TextBox1.Text += dt.Rows[0].ItemArray.GetValue(1).ToString() + ", ";
                                                }
                                            }


                                            string[] strchkstate;
                                            strchkstate = TextBox1.Text.Split(',');
                                            foreach (string chkst in strchkstate)
                                            {
                                                for (int iIndex = 0; iIndex < Hospital_Code.Items.Count; iIndex++)
                                                {
                                                    if (chkst.Trim() == Hospital_Code.Items[iIndex].Text.Trim())
                                                    {
                                                        Hospital_Code.Items[iIndex].Selected = true;

                                                    }
                                                }
                                            }
                                        }
                                    }
                               // }
                            }
                     
                    }

                        }
                    }
                }

            else
            {
               
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>createCustomAlert('Please select atleast one field to edit');</script>");
                btnSave.Visible = false;
                btnUpdate.Visible = false;
            
            }
                for (i = 3; i < ((GrdCip.Columns.Count)); i++)
                {
                    GrdCip.Columns[i].Visible = false;
                }
                for (int j = 0; j < CblCipCode.Items.Count; j++)
                {
                    for (i = 3; i < GrdCip.Columns.Count; i++)
                    {
                        if (CblCipCode.Items[j].Selected == true)
                        {
                            if (GrdCip.Columns[i].HeaderText.Trim() == CblCipCode.Items[j].Text.Trim())
                            {
                                GrdCip.Columns[i].Visible = true;

                            }
                        }

                    }
                }
            }

        }
    }

