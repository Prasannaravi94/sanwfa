using AjaxControlToolkit;
using Bus_EReport;
using System;
using System.Data;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Productwisecreditentry : System.Web.UI.Page
{
    #region Declaration
    string sfCode = string.Empty;
    string state_code = string.Empty;
    string trCode = string.Empty;
    String subDiv = string.Empty;
    string MRP_Price = string.Empty;
    string R_Price = string.Empty;
    string Distributor_Price = string.Empty;
    string Target_Price = string.Empty;
    string NSR_Price = string.Empty;
    string div_code = string.Empty;
    string sf_type = string.Empty;
    DCRBusinessEntry objDCRBusiness = new DCRBusinessEntry();
    DataSet dsSalesForce = null;
    DataSet dsAdminSetup = null;
    DataSet st = null;
    ListedDR dr = new ListedDR();
    Territory objTerritory = new Territory();
    DataSet dsListedDr = null;
    DataSet dsListedDrAll = new DataSet();
    DataSet dsTrans_Bus = null;
    ListedDR lstDR = new ListedDR();
    DataSet dsTP = null;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    ListedDR lst = new ListedDR();
    Product objProduct = new Product();
    DataSet dsProducts = null;
    DataSet dsSub = null;
    SubDivision objSub = new SubDivision();
    int time;
    #endregion

    #region Page_Events
    protected void Page_Init(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        Page.Header.DataBind();

        sfCode = Session["sf_code"].ToString();
        sf_type = Session["sf_type"].ToString();
        if (Session["sf_code"] != null && Session["sf_code"].ToString() != "")
        {
            sfCode = Session["sf_code"].ToString();
        }
        if (!IsPostBack)
        {
            if (Session["sf_type"].ToString() == "1")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MR_Menu c1 =
               (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                ModalPopupExtender mpe = (ModalPopupExtender)c1.FindControl("mpeTimeout");
                c1.Controls.Remove(mpe);
                ToolkitScriptManager tsm = (ToolkitScriptManager)c1.FindControl("ToolkitScriptManager1");
                c1.Controls.Remove(tsm);
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
                lblFieldForceName.Visible = false;
                ddlFieldForce.Visible = false;
            }
            else if (Session["sf_type"].ToString() == "2")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MGR_Menu c1 =
               (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                ModalPopupExtender mpe = (ModalPopupExtender)c1.FindControl("mpeTimeout");
                c1.Controls.Remove(mpe);
                ToolkitScriptManager tsm = (ToolkitScriptManager)c1.FindControl("ToolkitScriptManager1");
                c1.Controls.Remove(tsm);
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
                FillMRManagers();

            }

            else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                sfCode = ddlFieldForce.SelectedValue;
                div_code = Session["div_code"].ToString();
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                UserControl_MenuUserControl_TP c1 =
               (UserControl_MenuUserControl_TP)LoadControl("~/UserControl/MenuUserControl_TP.ascx");
                ModalPopupExtender mpe = (ModalPopupExtender)c1.FindControl("mpeTimeout");
                c1.Controls.Remove(mpe);
                ToolkitScriptManager tsm = (ToolkitScriptManager)c1.FindControl("ToolkitScriptManager1");
                c1.Controls.Remove(tsm);
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                this.FillMasterList_adm();
            }

            TourPlan tp = new TourPlan();
            dsTP = tp.Get_TP_Edit_Year(div_code);
            if (dsTP.Tables[0].Rows.Count > 0)
            {
                for (int k = Convert.ToInt16(dsTP.Tables[0].Rows[0]["Year"]); k <= DateTime.Now.Year + 1; k++)
                {
                    ddlYear.Items.Add(k.ToString());
                    ddlYear.SelectedValue = DateTime.Now.Year.ToString();
                }
            }
            //ddlMonth.SelectedValue = (DateTime.Now.Month - 1).ToString();
            ddlMonth.SelectedValue = DateTime.Now.Month.ToString();
        }
        else
        {
            if (Session["sf_type"].ToString() == "1")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MR_Menu c1 =
               (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                ModalPopupExtender mpe = (ModalPopupExtender)c1.FindControl("mpeTimeout");
                c1.Controls.Remove(mpe);
                ToolkitScriptManager tsm = (ToolkitScriptManager)c1.FindControl("ToolkitScriptManager1");
                c1.Controls.Remove(tsm);
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
            }
            else if (Session["sf_type"].ToString() == "2")
            {
                sfCode = ddlFieldForce.SelectedValue;
                div_code = Session["div_code"].ToString();
                UserControl_MGR_Menu c1 =
               (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                ModalPopupExtender mpe = (ModalPopupExtender)c1.FindControl("mpeTimeout");
                c1.Controls.Remove(mpe);
                ToolkitScriptManager tsm = (ToolkitScriptManager)c1.FindControl("ToolkitScriptManager1");
                c1.Controls.Remove(tsm);
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
            }
            else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                sfCode = ddlFieldForce.SelectedValue;
                div_code = Session["div_code"].ToString();
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                UserControl_MenuUserControl_TP c1 =
               (UserControl_MenuUserControl_TP)LoadControl("~/UserControl/MenuUserControl_TP.ascx");
                ModalPopupExtender mpe = (ModalPopupExtender)c1.FindControl("mpeTimeout");
                c1.Controls.Remove(mpe);
                ToolkitScriptManager tsm = (ToolkitScriptManager)c1.FindControl("ToolkitScriptManager1");
                c1.Controls.Remove(tsm);
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
            }
        }

        //AdminSetup ad = new AdminSetup();
        //dsAdminSetup = ad.getOtherSetupfor_Drbus_Enable(div_code);

        //if (dsAdminSetup.Tables[0].Rows.Count > 0)
        //{
        //hdnBasedOn.Value = dsAdminSetup.Tables[0].Rows[0]["Drbus_Cal_Based"].ToString();
        //hdnDrBussProd.Value = dsAdminSetup.Tables[0].Rows[0]["DrBussProd"].ToString();
        //}
        hdnBasedOn.Value = "R";
        hdnDrBussProd.Value = "Y";

        SalesForce sff = new SalesForce();
        st = sff.CheckStatecode(sfCode);
        if (st.Tables[0].Rows.Count > 0)
        {
            state_code = st.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
        }
    }

    #endregion

    private void FillMRManagers()
    {
        SalesForce sf = new SalesForce();
        // Added by Sridevi - to Check for Audit Manager

        DataSet dsmgrsf = new DataSet();
        SalesForce ds = new SalesForce();
        DataSet dsSalesforce = new DataSet();
        // Check if the manager has a team
        DataSet DsAudit = ds.SF_Hierarchy(div_code, sfCode);
        if (DsAudit.Tables[0].Rows.Count > 0)
        {
            dsSalesforce = sf.SalesForceList_New_GetMr(div_code, sfCode);
        }
        else
        {
            // Fetch Managers Audit Team
            DataTable dt = ds.getAuditManagerTeam_GetMR(div_code, sfCode, 0);
            dsmgrsf.Tables.Add(dt);
            dsSalesforce = dsmgrsf;
        }
        if (dsSalesforce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataValueField = "SF_Code";
            ddlFieldForce.DataTextField = "Sf_Name";
            ddlFieldForce.DataSource = dsSalesforce;
            ddlFieldForce.DataBind();
        }
    }

    #region FillMasterList_adm
    private void FillMasterList_adm()
    {
        SalesForce sf = new SalesForce();
        Doctor objDoctor = new Doctor();

        dsSalesForce = sf.SalesForceList_New_GetMr(div_code, "admin");

        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();
            ddlFieldForce.Items.Insert(0, new ListItem("--Select--", ""));
        }
    }
    #endregion

    #region FIllTerr
    private void FIllTerr()
    {
        ListedDR dr = new ListedDR();
        dsListedDr = dr.getListedDrTerrList(div_code, sfCode);

        if (dsListedDr.Tables[0].Rows.Count > 0)
        {
            ddlTerr.DataSource = dsListedDr;
            ddlTerr.DataTextField = "territory_Name";
            ddlTerr.DataValueField = "Territory_Code";
            ddlTerr.DataBind();
            ddlTerr.SelectedIndex = 0;
        }
    }
    #endregion

    #region FillGrd
    private void FillGrd()
    {
        string SfcodeCurrent = Session["sf_type"].ToString() == "1" ? sfCode : ddlFieldForce.SelectedValue.ToString();

        DataSet dsListedDrChk = dr.Trans_Doctor_Business_ProductwiseChk_Three(div_code, SfcodeCurrent, ddlMonth.SelectedValue, ddlYear.SelectedValue, ddlTerr.SelectedValue.ToString(), hdnBasedOn.Value);
        if (dsListedDrChk.Tables[0].Rows.Count > 0)
        {
            if (dsListedDrChk.Tables[1].Rows[0]["flag"].ToString() == "0" || hdnDrBussProd.Value == "N")
            {
                dsListedDr = dr.Trans_Doctor_Business_Productwise_Three(div_code, SfcodeCurrent, ddlMonth.SelectedValue, ddlYear.SelectedValue, ddlTerr.SelectedValue.ToString(), hdnBasedOn.Value);
            }
            else if (dsListedDrChk.Tables[1].Rows[0]["flag"].ToString() == "1")
            {
                //Info: Manager approval pending
                pnlMsgInfo.Visible = true;
                lblMsgInfo.Text = "Manager approval pending";
            }
            else if (dsListedDrChk.Tables[1].Rows[0]["flag"].ToString() == "2")
            {
                //Info: Your manager approved. kindly contact admin to reset
                pnlMsgInfo.Visible = true;
                lblMsgInfo.Text = "Your manager approved. kindly contact admin to reset";

            }
        }
        else
        {
            //previous month
            //string MonthVal = ddlMonth.SelectedValue == "1" ? "12" : (Convert.ToInt32(ddlMonth.SelectedValue) - 1).ToString();
            //string YearVal = ddlMonth.SelectedValue == "1" ? ((Convert.ToInt32(ddlYear.SelectedValue)) - 1).ToString() : ddlYear.SelectedValue;
            //dsListedDr = dr.Trans_Doctor_Business_Productwise_Three(div_code, SfcodeCurrent, MonthVal, YearVal, ddlTerr.SelectedValue.ToString(), hdnBasedOn.Value);
            dsListedDr = dr.Trans_Doctor_Business_Productwise_Three(div_code, SfcodeCurrent, ddlMonth.SelectedValue, ddlYear.SelectedValue, ddlTerr.SelectedValue.ToString(), hdnBasedOn.Value);
        }

        if (dsListedDrChk.Tables[1].Rows.Count > 0)
        {
            if (dsListedDrChk.Tables[1].Rows[0]["flag"].ToString() == "0")
            {
                if (dsListedDr.Tables[0].Rows.Count > 0)
                {
                    gvProductVal.DataSource = dsListedDr;
                    gvProductVal.DataBind();
                }
                else
                {
                    gvProductVal.DataSource = null;
                    gvProductVal.DataBind();
                }
            }
            else
            {
                if (hdnDrBussProd.Value == "N")
                {
                    if (dsListedDr.Tables[0].Rows.Count > 0)
                    {
                        gvProductVal.DataSource = dsListedDr;
                        gvProductVal.DataBind();
                    }
                    else
                    {
                        gvProductVal.DataSource = null;
                        gvProductVal.DataBind();
                    }
                }
                else
                {
                    //btnSave.Visible = false;
                    btnFinalSubmit.Visible = false;
                    btnCancel.Visible = false;
                }
            }
        }
        else
        {
            if (dsListedDr.Tables[0].Rows.Count > 0)
            {
                gvProductVal.DataSource = dsListedDr;
                gvProductVal.DataBind();
            }
            else
            {
                gvProductVal.DataSource = null;
                gvProductVal.DataBind();
            }
        }
    }
    #endregion

    #region gvProductVal_RowDataBound
    protected void gvProductVal_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblListedDrCode = (Label)e.Row.FindControl("lblListedDrCode");
            Label ddlListedDr = (Label)e.Row.FindControl("ddlListedDr");
            Label lblDrValue = (Label)e.Row.FindControl("lblDrValue");
            int rowID = e.Row.RowIndex;
            #region Variable
            HiddenField hdnProductCode;
            Label lblPrice;
            TextBox txt_edit_credit;
            TextBox txtQty;
            TextBox txtValue;
            //TextBox txtPotentialQty;
            #endregion

            string MonthVal = ddlMonth.SelectedValue == "1" ? "12" : (Convert.ToInt32(ddlMonth.SelectedValue) - 1).ToString();
            string YearVal = ddlMonth.SelectedValue == "1" ? ((Convert.ToInt32(ddlYear.SelectedValue)) - 1).ToString() : ddlYear.SelectedValue;

            if (lblDrValue.Text != "0" && lblDrValue.Text != string.Empty)
            {
                GridView gvProduct = e.Row.Cells[6].FindControl("gvProduct") as GridView;
                dsProducts = objProduct.getProdstaBusdoctorBasedOn_Two(div_code, sfCode, lblListedDrCode.Text.ToString(), state_code, hdnBasedOn.Value);
                if (dsProducts.Tables[0].Rows.Count > 0)
                {
                    gvProduct.DataSource = dsProducts;
                    gvProduct.DataBind();
                    //gvProduct.Visible = true;

                    foreach (GridViewRow gridrow in gvProduct.Rows)
                    {
                        hdnProductCode = (HiddenField)gridrow.FindControl("hdnProductCode");
                        txt_edit_credit = (TextBox)gridrow.FindControl("txt_edit_credit");
                        txtQty = (TextBox)gridrow.FindControl("txtQty");
                        //txtPotentialQty = (TextBox)gridrow.FindControl("txtPotentialQty");
                        lblPrice = (Label)gridrow.FindControl("lblPrice");
                        txtValue = (TextBox)gridrow.FindControl("txtValue");

                        dsTrans_Bus = lst.Trans_ListedDr_Bus_DetailExist_Two(sfCode, lblListedDrCode.Text.ToString().Trim(), hdnProductCode.Value, div_code, Convert.ToInt32(ddlMonth.SelectedValue), Convert.ToInt32(ddlYear.SelectedValue), hdnBasedOn.Value);
                        //if (dsTrans_Bus.Tables[0].Rows.Count == 0)
                        //{
                        //    dsTrans_Bus = lst.Trans_ListedDr_Bus_DetailExist_Two(sfCode, lblListedDrCode.Text.ToString().Trim(), hdnProductCode.Value, div_code, Convert.ToInt32(MonthVal), Convert.ToInt32(YearVal), hdnBasedOn.Value);
                        //}
                        if (dsTrans_Bus.Tables[0].Rows.Count > 0)
                        {
                            txtQty.Text = dsTrans_Bus.Tables[0].Rows[0]["Product_Quantity"].ToString();
                            txt_edit_credit.Text = dsTrans_Bus.Tables[0].Rows[0]["Target_Price"].ToString();
                            txtValue.Text = dsTrans_Bus.Tables[0].Rows[0]["value"].ToString();
                        }
                    }
                }
            }
        }

    }
    #endregion

    #region btnGo_Click
    protected void btnGo_Click(object sender, EventArgs e)
    {
        if (ddlFieldForce.SelectedIndex > -1)
        {
            ddlFieldForce.Enabled = false;
            ddlMonth.Enabled = false;
            ddlYear.Enabled = false;
        }

        FIllTerr();
        tblTerr.Visible = true;
    }
    #endregion

    #region btnGoTerr_Click
    protected void btnGoTerr_Click(object sender, EventArgs e)
    {
        FillGrd();
        dvProduct.Visible = true;
    }
    #endregion

    #region btnClear_Click
    protected void btnClear_Click(object sender, EventArgs e)
    {
        Response.Redirect(Request.Url.AbsoluteUri);
    }
    #endregion


    #region btnFinalSubmit_Click
    protected void btnFinalSubmit_Click(object sender, EventArgs e)
    {
        int SetupApproval = 2;
        if (sf_type == "1")
        {
            SetupApproval = hdnDrBussProd.Value == "Y" ? 1 : 2;
        }
        SaveRecord(SetupApproval);

    }
    #endregion
    #region btnSave_Click
    protected void btnSave_Click(object sender, EventArgs e)
    {
        SaveRecord(0);
    }
    int i = 0;
    void SaveRecord(int flag)
    {
        System.Threading.Thread.Sleep(time);

        try
        {
            //
            double totval = 0;
            #region Variable
            GridView gvProduct;
            Label lblListedDrCode;
            Label lblListedDr;
            HiddenField hdnTrCode;
            Label lblProductName;
            HiddenField hdnProductCode;
            Label lblTrName;
            Label lblprd_sale;
            Label lblPrice;
            TextBox txt_edit_credit;
            TextBox txtQty;
            //TextBox txtPotentialQty;
            TextBox txtValue;
            TextBox tQty_adv_cred;
            int iReturn = 0;
            #endregion
            //
            decimal Trans_sl_No = 0;
            decimal adv_cre = 0;
            foreach (GridViewRow gridrow in gvProductVal.Rows)
            {
                gvProduct = (GridView)gridrow.FindControl("gvProduct");
                lblListedDrCode = (Label)gridrow.FindControl("lblListedDrCode");
                lblListedDr = (Label)gridrow.FindControl("ddlListedDr");
                hdnTrCode = (HiddenField)gridrow.FindControl("hdnTrCode");
                lblTrName = (Label)gridrow.FindControl("lblTrName");
                tQty_adv_cred = (TextBox)gridrow.FindControl("tQty_adv_cred");
                totval = 0;
                if (tQty_adv_cred.Text=="")
                {
                    adv_cre = 0;
                }
                else
                {
                    adv_cre = Convert.ToDecimal(tQty_adv_cred.Text.ToString());
                }

                dsListedDr = lst.Trans_ListedDr_Bus_HeadSlNo(sfCode, lblListedDrCode.Text.ToString().Trim(), div_code, Convert.ToInt32(ddlMonth.SelectedValue), Convert.ToInt32(ddlYear.SelectedValue));
                if (dsListedDr.Tables[0].Rows.Count > 0)
                {
                    iReturn = lst.RecordUpdTrans_ListedDrBus_Head_Two(sfCode, Convert.ToInt32(ddlMonth.SelectedValue),
                        Convert.ToInt32(ddlYear.SelectedValue), Convert.ToInt32(div_code), null, Convert.ToInt32(lblListedDrCode.Text.ToString().Trim()), flag, adv_cre);
                    Trans_sl_No = Convert.ToDecimal(dsListedDr.Tables[0].Rows[0]["Trans_sl_No"]);

                    
                }
                else
                {
                    iReturn = lst.RecordAddTrans_ListedDrBus_Head_Two(sfCode, Convert.ToInt32(ddlMonth.SelectedValue),
                        Convert.ToInt32(ddlYear.SelectedValue), Convert.ToInt32(div_code), null, Convert.ToInt32(lblListedDrCode.Text.ToString().Trim()),
                        lblListedDr.Text.ToString().Trim(), flag, adv_cre);

                    dsListedDr = lst.Trans_ListedDr_Bus_HeadSlNo(sfCode, lblListedDrCode.Text.ToString().Trim(), div_code, Convert.ToInt32(ddlMonth.SelectedValue), Convert.ToInt32(ddlYear.SelectedValue));
                    if (dsListedDr.Tables[0].Rows.Count > 0)
                    {
                        Trans_sl_No = Convert.ToDecimal(dsListedDr.Tables[0].Rows[0]["Trans_sl_No"]);
                    }

                }

                int rowCount = gvProduct.Rows.Count;
                if (rowCount > 0)
                {
                    iReturn = lst.Delete_ListedDrProductDetails_Two(Trans_sl_No);

                    foreach (GridViewRow gvhildrow in gvProduct.Rows)
                    {
                        hdnProductCode = (HiddenField)gvhildrow.FindControl("hdnProductCode");
                        lblProductName = (Label)gvhildrow.FindControl("lblProductName");
                        lblprd_sale = (Label)gvhildrow.FindControl("lblprd_sale");
                        txt_edit_credit = (TextBox)gvhildrow.FindControl("txt_edit_credit");
                        txtQty = (TextBox)gvhildrow.FindControl("txtQty");
                        //txtPotentialQty = (TextBox)gvhildrow.FindControl("txtPotentialQty");
                        lblPrice = (Label)gvhildrow.FindControl("lblPrice");
                        txtValue = (TextBox)gvhildrow.FindControl("txtValue");

 

                        //iReturn = InsertListedDrBusEntry(sfCode, lblListedDrCode, lblListedDr, hdnTrCode, lblTrName, ddlMonth, ddlYear, hdnProductCode, lblProductName, lblprd_sale, txtQty, lblPrice, txtValue, flag);
                        iReturn = InsertListedDrBusEntry_New(sfCode, lblListedDrCode, lblListedDr, hdnTrCode, lblTrName, ddlMonth, ddlYear, hdnProductCode, lblProductName, lblprd_sale, txtQty, lblPrice, txtValue, flag, Trans_sl_No, txt_edit_credit);
                        totval = totval + Convert.ToDouble(txtValue.Text);
                    }
                    iReturn = lst.AddValue(Trans_sl_No, totval);
                    i = 0;
                }
            }

            Clear();

            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('ListedDr Product Credits Entry Updated Successfully'); window.location='Productwisecreditentry.aspx'; </script>");

            //dvProduct.Visible = false;
        }
        catch (Exception ex)
        {
            //Response.Write(ex.Message);
        }
    }
    #endregion
    //
    #region InsertListedDrBusEntry
    private int InsertListedDrBusEntry(string sf_Code, Label lblListedDrCode, Label lblListedDr, HiddenField hdnTrCode, Label lblTrName, DropDownList ddlMonth,
        DropDownList ddlYear, HiddenField hdnProductCode, Label lblProductName, Label lblprd_sale, TextBox txtQty, Label lblPrice,
        TextBox txtValue, int flag)
    {
        int iReturn = -1;

        ListedDR lst = new ListedDR();

        dsProducts = objProduct.getProdstaBusdoctorBasedOn_Two(div_code, sfCode, lblListedDrCode.Text.ToString(), state_code, hdnBasedOn.Value);

        if (((txtQty.Text != string.Empty && txtQty.Text != "0")) && txtValue.Text != "0" && lblPrice.Text != "0")
        {
            txtQty.Text = txtQty.Text == string.Empty ? "0" : txtQty.Text;
            //txtPotentialQty.Text = txtPotentialQty.Text == string.Empty ? "0" : txtPotentialQty.Text;

            dsListedDr = lst.Trans_ListedDr_Bus_HeadExist_Two(sfCode, lblListedDrCode.Text.ToString().Trim(), div_code, Convert.ToInt32(ddlMonth.SelectedValue), Convert.ToInt32(ddlYear.SelectedValue), hdnBasedOn.Value);
            dsTrans_Bus = lst.Trans_ListedDr_Bus_DetailExist_Two(sfCode, lblListedDrCode.Text.ToString().Trim(), hdnProductCode.Value, div_code, Convert.ToInt32(ddlMonth.SelectedValue), Convert.ToInt32(ddlYear.SelectedValue), hdnBasedOn.Value);

            if (dsTrans_Bus.Tables[0].Rows.Count == 0)
            {
                i++;
                if (i == 1)
                {
                    if (dsListedDr.Tables[0].Rows.Count == 0)
                    {
                        iReturn = lst.RecordAddTrans_ListedDrBus_Head_Two(sfCode, Convert.ToInt32(ddlMonth.SelectedValue),
                            Convert.ToInt32(ddlYear.SelectedValue), Convert.ToInt32(div_code), null, Convert.ToInt32(lblListedDrCode.Text.ToString().Trim()),
                            lblListedDr.Text.ToString().Trim(), flag,0);
                    }
                    else
                    {
                        iReturn = lst.RecordUpdTrans_ListedDrBus_Head_Two(sfCode, Convert.ToInt32(ddlMonth.SelectedValue),
                            Convert.ToInt32(ddlYear.SelectedValue), Convert.ToInt32(div_code), null, Convert.ToInt32(lblListedDrCode.Text.ToString().Trim()), flag,0);
                    }
                }

                dsListedDr = lst.Trans_ListedDr_Bus_HeadSlNo(sfCode, lblListedDrCode.Text.ToString().Trim(), div_code, Convert.ToInt32(ddlMonth.SelectedValue), Convert.ToInt32(ddlYear.SelectedValue));
                decimal Trans_sl_No = Convert.ToDecimal(dsListedDr.Tables[0].Rows[0]["Trans_sl_No"]);

                if (dsProducts.Tables[0].Rows.Count > 0)
                {
                    var rsTr_Name = from row in dsProducts.Tables[0].AsEnumerable()
                                    where row.Field<string>("Product_Detail_Code") == hdnProductCode.Value
                                    select new
                                    {
                                        MRP_Price = row.Field<string>("MRP_Price"),
                                        R_Price = row.Field<string>("R_Price"),
                                        Distributor_Price = row.Field<string>("Distributor_Price"),
                                        Target_Price = row.Field<string>("Target_Price"),
                                        NSR_Price = row.Field<string>("NSR_Price")
                                    };

                    MRP_Price = rsTr_Name.FirstOrDefault().MRP_Price.ToString();
                    R_Price = rsTr_Name.FirstOrDefault().R_Price.ToString();
                    Distributor_Price = rsTr_Name.FirstOrDefault().Distributor_Price.ToString();
                    Target_Price = rsTr_Name.FirstOrDefault().Target_Price.ToString();
                    NSR_Price = rsTr_Name.FirstOrDefault().NSR_Price.ToString();
                }

                iReturn = lst.RecordAddTrans_ListedDrBus_Details_Two(Trans_sl_No, sfCode, Convert.ToInt32(div_code), Convert.ToInt32(lblListedDrCode.Text.ToString().Trim()),
                        hdnProductCode.Value, lblProductName.Text, lblprd_sale.Text, hdnTrCode.Value.ToString().Trim(), lblTrName.Text.ToString().Trim(), Convert.ToInt32(txtQty.Text), Convert.ToDouble(MRP_Price), Convert.ToDouble(R_Price), Convert.ToDouble(Distributor_Price), Convert.ToDouble(NSR_Price), Convert.ToDouble(Target_Price), Convert.ToDouble(txtValue.Text),0,0,0);
            }
            else
            {
                i++;
                if (i == 1)
                {
                    if (dsListedDr.Tables[0].Rows.Count > 0)
                    {
                        iReturn = lst.RecordUpdTrans_ListedDrBus_Head_Two(sfCode, Convert.ToInt32(ddlMonth.SelectedValue),
                            Convert.ToInt32(ddlYear.SelectedValue), Convert.ToInt32(div_code), null, Convert.ToInt32(lblListedDrCode.Text.ToString().Trim()), flag,0);
                    }
                }

                if (dsProducts.Tables[0].Rows.Count > 0)
                {
                    var rsTr_Name = from row in dsProducts.Tables[0].AsEnumerable()
                                    where row.Field<string>("Product_Detail_Code") == hdnProductCode.Value
                                    select new
                                    {
                                        MRP_Price = row.Field<string>("MRP_Price"),
                                        R_Price = row.Field<string>("R_Price"),
                                        Distributor_Price = row.Field<string>("Distributor_Price"),
                                        Target_Price = row.Field<string>("Target_Price"),
                                        NSR_Price = row.Field<string>("NSR_Price")
                                    };

                    MRP_Price = rsTr_Name.FirstOrDefault().MRP_Price.ToString();
                    R_Price = rsTr_Name.FirstOrDefault().R_Price.ToString();
                    Distributor_Price = rsTr_Name.FirstOrDefault().Distributor_Price.ToString();
                    Target_Price = rsTr_Name.FirstOrDefault().Target_Price.ToString();
                    NSR_Price = rsTr_Name.FirstOrDefault().NSR_Price.ToString();
                }

                iReturn = lst.RecordUpdTrans_ListedDrBus_Details_Two(sfCode, Convert.ToInt32(ddlMonth.SelectedValue), Convert.ToInt32(ddlYear.SelectedValue),
                        Convert.ToInt32(div_code), Convert.ToInt32(lblListedDrCode.Text.ToString().Trim()), hdnProductCode.Value, Convert.ToInt32(txtQty.Text),
                        Convert.ToDouble(MRP_Price), Convert.ToDouble(R_Price), Convert.ToDouble(Distributor_Price), Convert.ToDouble(NSR_Price), Convert.ToDouble(Target_Price), Convert.ToDouble(txtValue.Text));

            }
        }
        else if (txtQty.Text == string.Empty || txtQty.Text == "0")
        {

            dsTrans_Bus = lst.Trans_ListedDr_Bus_DetailExist_Two(sfCode, lblListedDrCode.Text.ToString().Trim(), hdnProductCode.Value, div_code, Convert.ToInt32(ddlMonth.SelectedValue), Convert.ToInt32(ddlYear.SelectedValue), hdnBasedOn.Value);

            if (dsTrans_Bus.Tables[0].Rows.Count > 0)
            {
                iReturn = lst.Delete_ListedDrProductDetailsBusiness_Two(sfCode, lblListedDrCode.Text.ToString().Trim(), hdnProductCode.Value, div_code, Convert.ToInt32(ddlMonth.SelectedValue), Convert.ToInt32(ddlYear.SelectedValue));
            }
        }

        return iReturn;
    }
    private int InsertListedDrBusEntry_New(string sf_Code, Label lblListedDrCode, Label lblListedDr, HiddenField hdnTrCode, Label lblTrName, DropDownList ddlMonth,
        DropDownList ddlYear, HiddenField hdnProductCode, Label lblProductName, Label lblprd_sale, TextBox txtQty, Label lblPrice,
        TextBox txtValue, int flag, decimal Trans_sl_No, TextBox txt_edit_credit)
    {
        int iReturn = -1;

        
        dsProducts = objProduct.getProdstaBusdoctorBasedOn_Two(div_code, sfCode, lblListedDrCode.Text.ToString(), state_code, hdnBasedOn.Value);

        ListedDR lst = new ListedDR();
        //txtTargetQty.Text = txtTargetQty.Text == "" ? "0" : txtTargetQty.Text;
        //txtPotentialQty.Text = txtPotentialQty.Text == "" ? "0" : txtPotentialQty.Text;
        txt_edit_credit.Text = txt_edit_credit.Text == "" ? "0" : txt_edit_credit.Text;
        txtQty.Text = txtQty.Text == "" ? "0" : txtQty.Text;
        txtValue.Text = txtValue.Text == "" ? "0" : txtValue.Text;
        if (dsProducts.Tables[0].Rows.Count > 0)
        {
            var rsTr_Name = from row in dsProducts.Tables[0].AsEnumerable()
                            where row.Field<string>("Product_Detail_Code") == hdnProductCode.Value
                            select new
                            {
                                MRP_Price = row.Field<string>("MRP_Price"),
                                R_Price = row.Field<string>("R_Price"),
                                Distributor_Price = row.Field<string>("Distributor_Price"),
                                Target_Price = row.Field<string>("Target_Price"),
                                NSR_Price = row.Field<string>("NSR_Price")
                            };

            MRP_Price = rsTr_Name.FirstOrDefault().MRP_Price.ToString();
            R_Price = rsTr_Name.FirstOrDefault().R_Price.ToString();
            Distributor_Price = rsTr_Name.FirstOrDefault().Distributor_Price.ToString();
            Target_Price = rsTr_Name.FirstOrDefault().Target_Price.ToString();
            NSR_Price = rsTr_Name.FirstOrDefault().NSR_Price.ToString();
        }

        //if (Convert.ToDecimal(txtTargetQty.Text) > 0 || Convert.ToDecimal(txtPotentialQty.Text) > 0 || Convert.ToDecimal(txtQty.Text) > 0)
        if (Convert.ToDecimal(txtQty.Text) > 0)
        {
            //iReturn = lst.RecordAddTrans_ListedDrBus_DetailsNew(Trans_sl_No, sfCode, Convert.ToInt32(div_code), Convert.ToDecimal(lblListedDrCode.Text.ToString().Trim()),
            //hdnProductCode.Value, lblProductName.Text, lblprd_sale.Text, hdnTrCode.Value.ToString().Trim(), lblTrName.Text.ToString().Trim(), Convert.ToDouble(txtQty.Text),
            //Convert.ToDouble(MRP_Price), Convert.ToDouble(R_Price), Convert.ToDouble(Distributor_Price), Convert.ToDouble(NSR_Price), Convert.ToDouble(Target_Price),
            //Convert.ToDouble(txtValue.Text), Convert.ToDouble(txtPotentialQty.Text), Convert.ToDouble(txtTargetQty.Text));

            iReturn = lst.RecordAddTrans_ListedDrBus_Details_Two(Trans_sl_No, sfCode, Convert.ToInt32(div_code), Convert.ToDecimal(lblListedDrCode.Text.ToString().Trim()),
                        hdnProductCode.Value, lblProductName.Text, lblprd_sale.Text, hdnTrCode.Value.ToString().Trim(), lblTrName.Text.ToString().Trim(), Convert.ToDouble(txtQty.Text),
                        Convert.ToDouble(MRP_Price), Convert.ToDouble(R_Price), Convert.ToDouble(Distributor_Price), Convert.ToDouble(NSR_Price), Convert.ToDouble(Target_Price),
                        Convert.ToDouble(txtValue.Text), 0, 0, Convert.ToDouble(txt_edit_credit.Text));
        }
        else
        {
            iReturn = 0;
        }
        return iReturn;
    }
    #endregion

    #region btnCancel_Click
    protected void btnCancel_Click(object sender, EventArgs e)
    {
        Clear();
        dvProduct.Visible = false;
        pnlMsgInfo.Visible = false;
        lblMsgInfo.Text = "";
    }
    #endregion

    #region Clear
    private void Clear()
    {
        #region Variable
        GridView gvProduct;
        TextBox txtQty;
        TextBox txtValue;
        TextBox txt_edit_credit;
        //TextBox txtPotentialQty;
        #endregion

        foreach (GridViewRow gridrow in gvProductVal.Rows)
        {
            gvProduct = (GridView)gridrow.FindControl("gvProduct");

            foreach (GridViewRow gvhildrow in gvProduct.Rows)
            {
                #region Variables
                txtQty = (TextBox)gvhildrow.FindControl("txtQty");
                //txtPotentialQty = (TextBox)gvhildrow.FindControl("txtPotentialQty");
                txtValue = (TextBox)gvhildrow.FindControl("txtValue");
                txt_edit_credit = (TextBox)gvhildrow.FindControl("txt_edit_credit");
                #endregion

                txtQty.Text = string.Empty;
                //txtPotentialQty.Text = string.Empty;
                txtValue.Text = string.Empty;
                txt_edit_credit.Text = string.Empty;
            }
        }
    }
    #endregion

    protected void imgdiv_Click(object sender, ImageClickEventArgs e)
    {
        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('ListedDr Product Business Entry Updated Successfully');</script>");
    }

    protected void lblbtnEdit_Click(object sender, EventArgs e)
    {
        LinkButton lb = (LinkButton)sender;
        GridViewRow gvRow = (GridViewRow)lb.NamingContainer;
        int rowID = gvRow.RowIndex;
        //Label lblOPRate = (Label)gvProductVal.Rows[rowID].Cells[3].FindControl("lblOPRate");
        if (lb.CommandName == "Show")
        {
            lb.Text = "<i class=\"fa fa-minus\"></i>";
            //
            #region Variable
            HiddenField hdnProductCode;
            Label lblPrice;
            TextBox txt_edit_credit;
            TextBox txtQty;
            TextBox txtValue;
            //TextBox txtPotentialQty;
            #endregion
            //
            string MonthVal = ddlMonth.SelectedValue == "1" ? "12" : (Convert.ToInt32(ddlMonth.SelectedValue) - 1).ToString();
            string YearVal = ddlMonth.SelectedValue == "1" ? ((Convert.ToInt32(ddlYear.SelectedValue)) - 1).ToString() : ddlYear.SelectedValue;

            GridView gvProduct = gvProductVal.Rows[rowID].Cells[6].FindControl("gvProduct") as GridView;
            Label lblListedDrCode = gvProductVal.Rows[rowID].Cells[2].FindControl("lblListedDrCode") as Label;
            //dsProducts = objProduct.getProdstadoctorBasedOn(div_code, state_code, hdnBasedOn.Value);

            dsProducts = objProduct.getProdstaBusdoctorBasedOn_Two(div_code, sfCode, lblListedDrCode.Text.ToString(), state_code, hdnBasedOn.Value);

            if (dsProducts.Tables[0].Rows.Count > 0)
            {
                gvProduct.DataSource = dsProducts;
                gvProduct.DataBind();
                gvProduct.Visible = true;

                dsListedDr = lst.ListedDrBus_value(sfCode, lblListedDrCode.Text.ToString().Trim(), div_code, Convert.ToInt32(ddlMonth.SelectedValue), Convert.ToInt32(ddlYear.SelectedValue), hdnBasedOn.Value);
                //if (dsListedDr.Tables[0].Rows.Count < 0)
                //{
                //    dsListedDr = lst.ListedDrBus_value(sfCode, lblListedDrCode.Text.ToString().Trim(), div_code, Convert.ToInt32(MonthVal), Convert.ToInt32(YearVal), hdnBasedOn.Value);
                //}

                DataSet dsTrans_BusChk = lst.Trans_ListedDr_Bus_DetailExistProd_Two(sfCode, lblListedDrCode.Text.ToString().Trim(), div_code, Convert.ToInt32(ddlMonth.SelectedValue), Convert.ToInt32(ddlYear.SelectedValue), hdnBasedOn.Value);
                foreach (GridViewRow gridrow in gvProduct.Rows)
                {
                    hdnProductCode = (HiddenField)gridrow.FindControl("hdnProductCode");
                    txt_edit_credit = (TextBox)gridrow.FindControl("txt_edit_credit");
                    txtQty = (TextBox)gridrow.FindControl("txtQty");
                    //txtPotentialQty = (TextBox)gridrow.FindControl("txtPotentialQty");
                    lblPrice = (Label)gridrow.FindControl("lblPrice");
                    txtValue = (TextBox)gridrow.FindControl("txtValue");



                    //if (dsTrans_BusChk.Tables[0].Rows.Count == 0)
                    //{
                    //    dsTrans_Bus = lst.Trans_ListedDr_Bus_DetailExist_Two(sfCode, lblListedDrCode.Text.ToString().Trim(), hdnProductCode.Value, div_code, Convert.ToInt32(MonthVal), Convert.ToInt32(YearVal), hdnBasedOn.Value);
                    //}
                    //else
                    //{
                        dsTrans_Bus = lst.Trans_ListedDr_Bus_DetailExist_Two(sfCode, lblListedDrCode.Text.ToString().Trim(), hdnProductCode.Value, div_code, Convert.ToInt32(ddlMonth.SelectedValue), Convert.ToInt32(ddlYear.SelectedValue), hdnBasedOn.Value);
                    //}
                    if (dsTrans_Bus.Tables[0].Rows.Count > 0)
                    {
                        txt_edit_credit.Text = dsTrans_Bus.Tables[0].Rows[0]["Target_Price"].ToString();
                        txtQty.Text = dsTrans_Bus.Tables[0].Rows[0]["Product_Quantity"].ToString();
                        //txtPotentialQty.Text = dsTrans_Bus.Tables[0].Rows[0]["potential_quantity"].ToString();
                        txtValue.Text = dsTrans_Bus.Tables[0].Rows[0]["value"].ToString();
                    }
                }
            }
            else
            {
                gvProduct.DataSource = dsProducts;
                gvProduct.DataBind();
            }
            lb.CommandName = "hide";
        }
        else
        {
            GridView gvProduct = gvProductVal.Rows[rowID].Cells[6].FindControl("gvProduct") as GridView;
            gvProduct.Visible = false;
            lb.CommandName = "Show"; lb.Text = "<i class=\"fa fa-plus\"></i>";
        }
    }
}