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
public partial class MasterFiles_MR_Hospital_Hospital_DetailAdd : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsListedDR = null;
    DataSet dsDivision = null;
    DataSet dsTerritory = null;
    string state_cd = string.Empty;
    string sState = string.Empty;
    string[] statecd;
    string Listed_DR_Code = string.Empty;
    string Listed_DR_Name = string.Empty;
    string Listed_DR_Address = string.Empty;
    string Listed_DR_Catg = string.Empty;
    string Listed_DR_Spec = string.Empty;
    string Listed_DR_Class = string.Empty;
    string Listed_DR_Qual = string.Empty;
    string Listed_DR_Terr = string.Empty;
    string act_for_srgid = string.Empty;
    string act_for_splid = string.Empty;
    string act_for_srg = string.Empty;
    string act_for_spl = string.Empty;
    string Catg_Code = string.Empty;
    string Spec_Code = string.Empty;
    string Doc_ClsCode = string.Empty;
    string Qual_Code = string.Empty;
    string Terr_Code = string.Empty;
    string sf_code = string.Empty;
    string listeddrcode = string.Empty;
    string ListedDrCode = string.Empty;
    int request_type = -1;
    string request_HospitalCode = string.Empty;
    int i;
    int iReturn = -1;
    string Hospital_code = string.Empty;
    string div_code = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    int iCnt = -1;
    string name1 = "";
    string id1 = "";
    string Hosptl_Terr = string.Empty;
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        // sf_code = Session["sf_code"].ToString();
        Hospital_code = Request.QueryString["Hospital_Code"];

        if (Session["sf_type"].ToString() == "1")
        {
            sf_code = Session["sf_code"].ToString();
            UserControl_MR_TP_Menu Usc_MR =
           (UserControl_MR_TP_Menu)LoadControl("~/UserControl/MR_TP_Menu.ascx");
            Divid.Controls.Add(Usc_MR);
            Usc_MR.Title = this.Page.Title;
            lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                              "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                               "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
            btnBack.Visible = false;

        }
        else
        {
            //sf_code = Session["sf_code"].ToString();
            sf_code = Request.QueryString["sf_Code"];
            //if (Session["sf_code_Temp"].ToString() != "")
            //{
            //    sf_code = Session["sf_code_Temp"].ToString();
            //}
            UserControl_MenuUserControl_TP Usc_Menu =
             (UserControl_MenuUserControl_TP)LoadControl("~/UserControl/MenuUserControl_TP.ascx");
            Divid.Controls.Add(Usc_Menu);
            Divid.FindControl("btnBack").Visible = false;
            Usc_Menu.Title = this.Page.Title;
            //menu1.Visible = false;
            Session["backurl"] = "HospitalList.aspx";
            lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                             "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                              "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
        }
        if (!Page.IsPostBack)
        {
            Session["backurl"] = "HospitalList.aspx";
            //menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            FillSegment();
            FillTerritory();
            //FillSugery();
            FillClass();
            //FillHosSpec();
            FillStockiest();
            FillSugerylist();
            FillHosSpeclist();


            GetWorkName();
            ShowHideTerritory();

            if (Request.QueryString["type"] != null)
            {
                if ((Request.QueryString["type"].ToString() == "1") || (Request.QueryString["type"].ToString() == "2"))
                {
                    request_HospitalCode = Convert.ToString(Request.QueryString["Hospital_Code"]);
                    request_type = Convert.ToInt16(Request.QueryString["type"]);
                    LoadHospital(request_type, request_HospitalCode);
                }
            }
        }
    }

    private void ShowHideTerritory()
    {
        ListedDR lstDR = new ListedDR();
        iCnt = lstDR.Single_Multi_Select_Territory(div_code);
        ViewState["ShowHideTerritory"] = iCnt.ToString();
        if (iCnt == 1)
        {
            //   grdListedDR.Columns[8].Visible = false;
            //  grdListedDR.Columns[9].Visible = true;
            ddlTerritory.Visible = false;
            txtTerritory.Visible = true;
            txtTerritory.Text = "----Select----";
            ListedDR lst = new ListedDR();
            dsListedDR = lst.FetchTerritory(sf_code);

            if (dsListedDR.Tables[0].Rows.Count > 0)
            {
                ChkTerritory.DataTextField = "Territory_Name";
                ChkTerritory.DataValueField = "Territory_Code";
                ChkTerritory.DataSource = dsListedDR;
                ChkTerritory.DataBind();
            }
        }
        else
        {
            ddlTerritory.Visible = true;
            txtTerritory.Visible = false;



            //grdListedDR.Columns[8].Visible = true;
            //grdListedDR.Columns[9].Visible = false;
        }
    }


    protected override void OnLoadComplete(EventArgs e)
    {

        ServerEndTime = DateTime.Now;
        TrackPageTime();//It will give you page load time  
    }
    public void TrackPageTime()
    {
        TimeSpan serverTimeDiff = ServerEndTime.Subtract(ServerStartTime);
        time = serverTimeDiff.Minutes;
    }
    private void GetWorkName()
    {

        Territory terr = new Territory();
        dsTerritory = terr.getWorkAreaName(div_code);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {

            lblTerritory.Text = "<span style='Color:Red'>" + "*" + "</span>" + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
        }
    }


    private void LoadHospital(int request_type, string request_HospitalCode)
    {
        ListedDR lst = new ListedDR();
        dsListedDR = lst.ViewHospital_List(request_HospitalCode, div_code);
        if (dsListedDR.Tables[0].Rows.Count > 0)
        {
            Listed_DR_Code = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
            txtName.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(2).ToString();
            txtAddress.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(3).ToString();
            txtPin.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(4).ToString();
            txtMobile.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(7).ToString();
            txtPhoneNo.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(8).ToString();
            txtEMail.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(9).ToString();
            txtContactPers.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(10).ToString();

            txtCity.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(22).ToString();
            txtLeadId.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(23).ToString();
            txtGoglHos.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(24).ToString();
            txtGPSAddrs.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(34).ToString();

            txtLat.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(25).ToString();
            txtLong.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(26).ToString();
            txtTotbed.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(27).ToString();
            txtTotsergery.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(28).ToString();


            lbluniqueidvalue.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(35).ToString();
            ddlStockiest.SelectedValue = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(36).ToString();

            rdoSurpack.SelectedValue = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(29).ToString();
            rdoNABH.SelectedValue = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(30).ToString();
            rdoERP.SelectedValue = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(31).ToString();
            rdoInsurance.SelectedValue = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(32).ToString();
            rdoInvasive.SelectedValue = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(33).ToString();

            ddlSegment.SelectedValue = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(16).ToString();
            //ddlSegment.SelectedItem.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(17).ToString();
            //ddlHosSpec.SelectedValue = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(18).ToString();
            //ddlHosSpec.SelectedItem.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(19).ToString();
            //ddlSugery.SelectedValue = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(20).ToString();
            //ddlSugery.SelectedItem.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(21).ToString();
            lstSurgery.SelectedValue = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(20).ToString();
            lstSurgery.DataTextField = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(21).ToString();
            lstHosSpec.SelectedValue = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(18).ToString();
            lstHosSpec.DataTextField = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(19).ToString();
            ddlClass.SelectedValue = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(14).ToString();
            //ddlClass.SelectedItem.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(15).ToString();
            ddlHostyp.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Hospital_Type"].ToString();
            ddlhoscateg.SelectedItem.Text = dsListedDR.Tables[0].Rows[0]["Hospital_Category"].ToString();
            txtEMHDpotential.Text = dsListedDR.Tables[0].Rows[0]["EHMD_POTENTIAL"].ToString();
            txtNICUBeds.Text = dsListedDR.Tables[0].Rows[0]["No_of_NICU_BEDs"].ToString();


            var lstscount = lstSurgery.DataTextField.Split(',');
            foreach (string st in lstscount)
            {
                for (int iIndex = 0; iIndex < lstSurgery.Items.Count; iIndex++)
                {
                    if (st == lstSurgery.Items[iIndex].Text)
                    {
                        lstSurgery.Items[iIndex].Selected = true;
                    }
                }
            }

            var lsthcount = lstHosSpec.DataTextField.Split(',');
            foreach (string st in lsthcount)
            {
                for (int iIndex = 0; iIndex < lstHosSpec.Items.Count; iIndex++)
                {
                    if (st == lstHosSpec.Items[iIndex].Text)
                    {
                        lstHosSpec.Items[iIndex].Selected = true;
                    }
                }
            }

            if (ViewState["ShowHideTerritory"].ToString() != "1")
            {
                ddlTerritory.SelectedValue = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(6).ToString();
                ddlTerritory.SelectedItem.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(5).ToString();
            }
            else
            {
                string value = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(6).ToString();
                txtTerritory.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(5).ToString();
                string[] strStateSplit = value.Split('~');
                foreach (string strstate in strStateSplit)
                {
                    string[] strchkstate;
                    strchkstate = txtTerritory.Text.Split('~');
                    foreach (string chkst in strchkstate)
                    {
                        for (int iIndex = 0; iIndex < ChkTerritory.Items.Count; iIndex++)
                        {
                            if (chkst.Trim() == ChkTerritory.Items[iIndex].Text.Trim())
                            {
                                ChkTerritory.Items[iIndex].Selected = true;

                            }
                        }
                    }
                }
            }
        }

        if (request_type == 1)
        {
            txtName.Enabled = false;
            txtAddress.Enabled = false;
            txtPin.Enabled = false;
            txtMobile.Enabled = false;
            txtPhoneNo.Enabled = false;
            txtEMail.Enabled = false;
            txtContactPers.Enabled = false;
            txtEMHDpotential.Enabled = false;
            txtNICUBeds.Enabled = false;

            txtCity.Enabled = false;
            txtLeadId.Enabled = false;
            txtGoglHos.Enabled = false;
            txtGPSAddrs.Enabled = false;
            txtLat.Enabled = false;
            txtLong.Enabled = false;
            txtTotbed.Enabled = false;
            txtTotsergery.Enabled = false;
            txtTotsergery.Enabled = false;

            rdoSurpack.Enabled = false;
            rdoNABH.Enabled = false;
            rdoERP.Enabled = false;
            rdoInsurance.Enabled = false;
            rdoInvasive.Enabled = false;
            ddlClass.Enabled = false;
            ddlSegment.Enabled = false;
            //ddlHosSpec.Enabled = false;
            //ddlSugery.Enabled = false;
            lstSurgery.Enabled = false;
            lstHosSpec.Enabled = false;
            ddlStockiest.Enabled = false;
            ddlClass.Enabled = false;
            ddlHostyp.Enabled = false;
            ddlhoscateg.Enabled = false;

            btnClear.Visible = false;
            btnSave.Visible = false;
            txtTerritory.Enabled = false;
        }
    }


    private void FillTerritory()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.FetchTerritory(sf_code);
        ddlTerritory.DataTextField = "Territory_Name";
        ddlTerritory.DataValueField = "Territory_Code";
        ddlTerritory.DataSource = dsListedDR;
        ddlTerritory.DataBind();
        if (dsListedDR.Tables[0].Rows.Count <= 1)
        {
            Response.Redirect("../Territory/TerritoryCreation.aspx");
            // menu1.Status = "Territory must be created prior to Doctor creation";
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Territory must be created prior to Doctor creation');</script>");
        }
    }

    private void FillSegment()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.FetchSegment(sf_code);
        ddlSegment.DataTextField = "Hos_Seg_SName";
        ddlSegment.DataValueField = "Hos_Seg_Code";
        ddlSegment.DataSource = dsListedDR;
        ddlSegment.DataBind();
    }


    private void FillStockiest()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.FetchStockiest(sf_code);
        ddlStockiest.DataTextField = "Stockist_Name";
        ddlStockiest.DataValueField = "Stockist_Code";
        ddlStockiest.DataSource = dsListedDR;
        ddlStockiest.DataBind();
    }


    private void FillHosSpeclist()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.FetchHosSpec(sf_code);
        lstHosSpec.DataTextField = "Hos_Spec_SName";
        lstHosSpec.DataValueField = "Hos_Spec_Code";
        lstHosSpec.DataSource = dsListedDR;
        lstHosSpec.DataBind();
    }

    //private void FillSugery()
    //{
    //    ListedDR lstDR = new ListedDR();
    //    dsListedDR = lstDR.FetchSugery(sf_code);
    //    ddlSugery.DataTextField = "Hos_Surg_SName";
    //    ddlSugery.DataValueField = "Hos_Surg_Code";
    //    ddlSugery.DataSource = dsListedDR;
    //    ddlSugery.DataBind();
    //}

    private void FillSugerylist()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.FetchSugery(sf_code);
        lstSurgery.DataTextField = "Hos_Surg_SName";
        lstSurgery.DataValueField = "Hos_Surg_Code";
        lstSurgery.DataSource = dsListedDR;
        lstSurgery.DataBind();
    }

    //private void FillHosSpec()
    //{
    //    ListedDR lstDR = new ListedDR();
    //    dsListedDR = lstDR.FetchHosSpec(sf_code);
    //    ddlHosSpec.DataTextField = "Hos_Spec_SName";
    //    ddlHosSpec.DataValueField = "Hos_Spec_Code";
    //    ddlHosSpec.DataSource = dsListedDR;
    //    ddlHosSpec.DataBind();
    //}
    private void FillClass()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.FetchClass_Hos(sf_code);
        ddlClass.DataTextField = "Doc_ClsSName";
        ddlClass.DataValueField = "Doc_ClsCode";
        ddlClass.DataSource = dsListedDR;
        ddlClass.DataBind();
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        string DR_Name = txtName.Text.Trim();
        request_HospitalCode = Convert.ToString(Request.QueryString["Hospital_Code"]);
        sf_code = Convert.ToString(Request.QueryString["Sf_Code"]);
        string Address = txtAddress.Text.Trim();
        string Pin_Code = txtPin.Text.Trim();
        string Mobile = txtMobile.Text.Trim();
        string PhoneNo = txtPhoneNo.Text.Trim();
        string EMail = txtEMail.Text.Trim();
        string ContactPers = txtContactPers.Text.Trim();
        string City = txtCity.Text.Trim();
        string LeadId = txtLeadId.Text.Trim();
        string GoglHos = txtGoglHos.Text.Trim();
        string GPSAddrs = txtGPSAddrs.Text.Trim();
        string Lat = txtLat.Text.Trim();
        string Long = txtLong.Text.Trim();

        string Totbed = txtTotbed.Text.Trim();
        string Totsergery = txtTotsergery.Text.Trim();
        string Hos_Type = ddlHostyp.SelectedItem.Text;
        string Hos_Categ = ddlhoscateg.SelectedItem.Text;

        string EMHDpotential = txtEMHDpotential.Text.Trim();
        string NICUBeds = txtNICUBeds.Text.Trim();

        if (Totbed != "")
        {
            Totbed = Totbed;
        }
        else
        {
            Totbed = "0";
        }
        if (Totsergery != "")
        {
            Totsergery = Totsergery;
        }
        else
        {
            Totsergery = "0";
        }

        string Surpack = rdoSurpack.SelectedValue.ToString();
        string NABH = rdoNABH.SelectedValue.ToString();
        string ERP = rdoERP.SelectedValue.ToString();
        string Insurance = rdoInsurance.SelectedValue.ToString();
        string Invasive = rdoInvasive.SelectedValue.ToString();

        string Segment_Code = ddlSegment.SelectedValue.ToString();
        //string HosSpec_Code = ddlHosSpec.SelectedValue.ToString();
        //string Sugery_Code = ddlSugery.SelectedValue.ToString();
        string Stock_Code = ddlStockiest.SelectedValue.ToString();
        string Class_Code = ddlClass.SelectedValue.ToString();

        string Segment_Name = ddlSegment.SelectedItem.ToString();
        //string HosSpec_Name = ddlHosSpec.SelectedItem.ToString();
        //string Sugery_Name = ddlSugery.SelectedItem.ToString();
        string Stock_Name = ddlStockiest.SelectedItem.ToString();
        string Class_Name = ddlClass.SelectedItem.ToString();


        if(Segment_Code=="0")
        {
            Segment_Name = "";
        }
        //if (HosSpec_Code == "0")
        //{
        //    HosSpec_Name = "";
        //}
        //if (Sugery_Code == "0")
        //{
        //    Sugery_Name = "";
        //}
        if (Class_Code == "0")
        {
            Class_Name = "";
        }

        if (ViewState["ShowHideTerritory"].ToString() != "1")
        {
            Hosptl_Terr = ddlTerritory.SelectedValue;
        }
        else
        {

            for (int i = 0; i < ChkTerritory.Items.Count; i++)
            {
                if (ChkTerritory.Items[i].Selected)
                {
                    //if (chkst.Items[i].Text != "ALL")
                    //{
                    name1 += ChkTerritory.Items[i].Text + "~";
                    id1 += ChkTerritory.Items[i].Value + "~";
                    //}
                }
            }
            Hosptl_Terr = id1;
        }


        for (int i = 0; i < lstSurgery.Items.Count; i++)
        {
            if (lstSurgery.Items[i].Selected)
            {
                act_for_srg += lstSurgery.Items[i].Text + ",";
                act_for_srgid += lstSurgery.Items[i].Value + ",";

            }
        }

        for (int i = 0; i < lstHosSpec.Items.Count; i++)
        {
            if (lstHosSpec.Items[i].Selected)
            {
                act_for_spl += lstHosSpec.Items[i].Text + ",";
                act_for_splid += lstHosSpec.Items[i].Value + ",";

            }
        }

        ListedDR lstDR = new ListedDR();
        iReturn = lstDR.RecordUpdate_Hospital(request_HospitalCode, DR_Name, Address, Pin_Code, Mobile, PhoneNo, EMail, ContactPers, City, LeadId, GoglHos,
            GPSAddrs, Lat, Long, Totbed, Totsergery, Surpack, NABH, ERP, Insurance, Invasive, Segment_Code, act_for_splid, act_for_srgid, Class_Code, Segment_Name, act_for_spl, act_for_srg, Class_Name, Hosptl_Terr, sf_code, Stock_Code, Stock_Name, Hos_Type, Hos_Categ, EMHDpotential, NICUBeds);

        if (iReturn > 0)
        {
            //menu1.Status = "Listed Doctor Created Successfully!!";
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');window.location='HospitalList.aspx'</script>");

            //FillListedDR();
        }
        else if (iReturn == -2)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Hospital Name Already Exist');</script>");

        }
    }


    protected void btnClear_Click(object sender, EventArgs e)
    {
        //txtAddress1.Text = "";
        //txtCity.Text = "";
        //txtHospital.Text = "";
        //txtName.Text = "";
        //txtHosAddress.Text = "";
        //txtCity.Text = "";
        //txtMobile.Text = "";
        //txtPin.Text = "";
        //txtRegNo.Text = "";
        //txtStreet.Text = "";
        //txtTel.Text = "";
        FillSegment();
        FillTerritory();
        //FillSugery();
        FillClass();
        FillStockiest();
        FillSugerylist();
        FillHosSpeclist();
        //FillHosSpec();

    }

    protected void btnBack_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        try
        {
            Server.Transfer("HospitalList.aspx");
        }
        catch (Exception ex)
        {

        }
    }


    protected void ChkTerritory_SelectedIndexChanged(object sender, EventArgs e)
    {

        //    GridViewRow gv1 = (GridViewRow)((Control)sender).NamingContainer;
        //   CheckBoxList chkst = (CheckBoxList)gv1.FindControl("ChkTerritory");
        //  TextBox txtstate = (TextBox)gv1.FindControl("txtTerritory");
        // HiddenField hdnStateId = (HiddenField)gv1.FindControl("hdnTerritoryId");
        txtTerritory.Text = "";
        hdnTerritoryId.Value = "";

        //if (chkst.Items[0].Selected == true)
        //{
        //    for (int i = 0; i < chkst.Items.Count; i++)
        //    {
        //        chkst.Items[i].Selected = true;
        //    }
        //}
        for (int i = 0; i < ChkTerritory.Items.Count; i++)
        {
            if (ChkTerritory.Items[i].Selected)
            {
                ChkTerritory.Items[i].Selected = true;
            }

        }

        //int countSelected = chkst.Items.Cast<ListItem>().Where(i => i.Selected).Count();
        //if (countSelected == chkst.Items.Count - 1)
        //{
        //    for (int i = 0; i < chkst.Items.Count; i++)
        //    {

        //        chkst.Items[i].Selected = false;
        //    }

        //}

        for (int i = 0; i < ChkTerritory.Items.Count; i++)
        {
            if (ChkTerritory.Items[i].Selected)
            {
                //if (chkst.Items[i].Text != "ALL")
                //{
                name1 += ChkTerritory.Items[i].Text + ",";
                id1 += ChkTerritory.Items[i].Value + ",";
                //}
            }
        }

        if (name1 == "")
        {
            name1 = "----Select----";
        }

        txtTerritory.Text = name1.TrimEnd(',');
        hdnTerritoryId.Value = id1.TrimEnd(',');
        //chkst.Attributes.Add("onclick", "checkAll(this);");


    }

}