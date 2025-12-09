using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using AjaxControlToolkit;

//select * from Trans_Coaching_Head_New
//select * from Trans_Coaching_Detail_New

public partial class MasterFiles_Options_Coaching_format_New : System.Web.UI.Page
{
    DataSet dsSalesForce = new DataSet();
    DataSet dsListedDR = null;
    string sf_code = string.Empty;
    string sf_name = string.Empty;
    string div_code = string.Empty;
    string sf_type = string.Empty;
    string var = string.Empty;
    string name1 = "";
    string id1 = "";
    int request_type = -1;
    string request_doctor = string.Empty;
    DataSet dsAdminSetup = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        sf_code = Session["sf_code"].ToString();
        div_code = Session["div_code"].ToString();
        sf_name = Session["SF_Name"].ToString();
        sf_type = Session["sf_type"].ToString();

        tablenorec.Visible = false;
        if (!Page.IsPostBack)
        {
            if (Session["sf_type"].ToString() == "1")
            {
                UserControl_MR_Menu c1 =
                (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.FindControl("btnBack").Visible = false;
                c1.Title = Page.Title;
            }
            else if (Session["sf_type"].ToString() == "2")
            {
                UserControl_MGR_TP_Menu c1 =
               (UserControl_MGR_TP_Menu)LoadControl("~/UserControl/MGR_TP_Menu.ascx");

                Divid.Controls.Add(c1);
                c1.FindControl("btnBack").Visible = false;
                c1.Title = Page.Title;
            }
            table2.Visible = false;
            FillAudit_MR();
          //  FillMRManagers();
            SalesForce sf = new SalesForce();
            DataTable aa = sf.sales_coaching(ddlFieldForce.SelectedValue.ToString());
            ShowHideTerritory();
            FillTerritory();

            getmonth_year();
            if (Request.QueryString["type"] != null)
            {
                if ((Request.QueryString["type"].ToString() == "1") || (Request.QueryString["type"].ToString() == "2"))
                {
                    LoadDoctor(request_type, request_doctor);
                }
            }
        }

        else
        {
            if (Session["sf_type"].ToString() == "1")
            {
                UserControl_MR_Menu c1 =
                (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.FindControl("btnBack").Visible = false;
                c1.Title = Page.Title;
            }
            else if (Session["sf_type"].ToString() == "2")
            {
                UserControl_MGR_TP_Menu c1 =
               (UserControl_MGR_TP_Menu)LoadControl("~/UserControl/MGR_TP_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.FindControl("btnBack").Visible = false;
                c1.Title = Page.Title;
            }
        }
    }


    private void clear()
    {
        ddlFieldForce.SelectedIndex = -1;
        lblhhq.Text = "";
        ddlMonth.SelectedIndex = -1;
        ddlyear.SelectedIndex = -1;
        txtTerritory.Text = "";
        txt_date.Text = "";


        txtRCPA1.InnerText = "";
        txtRCPA2.InnerText = "";
        txtPreCD_1.InnerText = "";
        txtPreCD_2.InnerText = "";
        txtPreCD_3.InnerText = "";
        txtDC_1.InnerText = "";
        txtDC_2.InnerText = "";
        txtDC_3.InnerText = "";
        txtDC_4.InnerText = "";
        txtPost_Call.InnerText = "";
        txtHdhealth_1.InnerText = "";
        txtHdhealth_2.InnerText = "";
        txtHdhealth_3.InnerText = "";
        txtBdhealth_1.InnerText = "";
        txtBdhealth_2.InnerText = "";
        txtBdhealth_3.InnerText = "";
        txtCus_con_1.InnerText = "";
        txtCus_con_2.InnerText = "";
        txtCus_con_3.InnerText = "";
        txtDays_wrk.InnerText = "";
        txtDev_Plan_1.InnerText = "";
        txtDev_Plan_2.InnerText = "";
        txtDev_Plan_3.InnerText = "";


        ddlRCPA1.SelectedValue = "1";
        ddlRCPA2.SelectedValue = "1";
        ddlPreCD1.SelectedValue = "1";
        ddlPreCD2.SelectedValue = "1";
        ddlPreCD3.SelectedValue = "1";
        ddlDC_1.SelectedValue = "1";
        ddlDC_2.SelectedValue = "1";
        ddlDC_3.SelectedValue = "1";
        ddlDC_4.SelectedValue = "1";
        ddlPost_Call.SelectedValue = "1";
        ddlHdhealth_1.SelectedValue = "1";
        ddlHdhealth_2.SelectedValue = "1";
        ddlHdhealth_3.SelectedValue = "1";
        ddlBdhealth_1.SelectedValue = "1";
        ddlBdhealth_2.SelectedValue = "1";
        ddlBdhealth_3.SelectedValue = "1";
        ddlCus_con_1.SelectedValue = "1";
        ddlCus_con_2.SelectedValue = "1";
        ddlCus_con_3.SelectedValue = "1";
        ddlDays_wrk.SelectedValue = "1";
        ddlDev_Plan_Num.SelectedValue = "1";
    }

    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        string DR_Terr = ddlTerritory.SelectedValue;

        for (int i = 0; i < ChkTerritory.Items.Count; i++)
        {
            if (ChkTerritory.Items[i].Selected)
            {
                name1 += ChkTerritory.Items[i].Text + "~";
                id1 += ChkTerritory.Items[i].Value + "~";
            }
        }

        DR_Terr = id1;

        int iReturn = -1;

        AdminSetup adm = new AdminSetup();
        iReturn = adm.Coaching_Entry_New(sf_code, ddlFieldForce.SelectedValue, sf_name, ddlFieldForce.SelectedItem.Text, Convert.ToDateTime(txt_date.Text),
                 id1, txtTerritory.Text, div_code, ddlMonth.SelectedValue, ddlyear.SelectedValue,
                 txtRCPA1.InnerText.Replace("'", ""), txtRCPA2.InnerText.Replace("'", ""), txtPreCD_1.InnerText.Replace("'", ""), txtPreCD_2.InnerText.Replace("'", ""), txtPreCD_3.InnerText.Replace("'", ""), txtDC_1.InnerText.Replace("'", ""),
                  txtDC_2.InnerText.Replace("'", ""), txtDC_3.InnerText.Replace("'", ""), txtDC_4.InnerText.Replace("'", ""), txtPost_Call.InnerText.Replace("'", ""), txtHdhealth_1.InnerText.Replace("'", ""), txtHdhealth_2.InnerText.Replace("'", ""), txtHdhealth_3.InnerText.Replace("'", ""), txtBdhealth_1.InnerText.Replace("'", ""),
                  txtBdhealth_2.InnerText.Replace("'", ""), txtBdhealth_3.InnerText.Replace("'", ""), txtCus_con_1.InnerText.Replace("'", ""), txtCus_con_2.InnerText.Replace("'", ""), txtCus_con_3.InnerText.Replace("'", ""), txtDays_wrk.InnerText.Replace("'", ""), txtDev_Plan_1.InnerText.Replace("'", ""), txtDev_Plan_2.InnerText.Replace("'", ""), txtDev_Plan_3.InnerText.Replace("'", "")
                  , Convert.ToInt32(ddlRCPA1.SelectedValue.ToString()), Convert.ToInt32(ddlRCPA2.SelectedValue.ToString()), Convert.ToInt32(ddlPreCD1.SelectedValue.ToString()), Convert.ToInt32(ddlPreCD2.SelectedValue.ToString()), Convert.ToInt32(ddlPreCD3.SelectedValue.ToString()), Convert.ToInt32(ddlDC_1.SelectedValue.ToString()), Convert.ToInt32(ddlDC_2.SelectedValue.ToString())
                  , Convert.ToInt32(ddlDC_3.SelectedValue.ToString()), Convert.ToInt32(ddlDC_4.SelectedValue.ToString()), Convert.ToInt32(ddlPost_Call.SelectedValue.ToString()), Convert.ToInt32(ddlHdhealth_1.SelectedValue.ToString()), Convert.ToInt32(ddlHdhealth_2.SelectedValue.ToString()), Convert.ToInt32(ddlHdhealth_3.SelectedValue.ToString()), Convert.ToInt32(ddlBdhealth_1.SelectedValue.ToString())
                  , Convert.ToInt32(ddlBdhealth_2.SelectedValue.ToString()), Convert.ToInt32(ddlBdhealth_3.SelectedValue.ToString()), Convert.ToInt32(ddlCus_con_1.SelectedValue.ToString()), Convert.ToInt32(ddlCus_con_2.SelectedValue.ToString()), Convert.ToInt32(ddlCus_con_3.SelectedValue.ToString()), Convert.ToInt32(ddlDays_wrk.SelectedValue.ToString()), Convert.ToInt32(ddlDev_Plan_Num.SelectedValue.ToString()));


        if (iReturn > 0)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');</script>");
        }

        clear();
    }

    protected void btn_go_click(object sender, EventArgs e)
    {
        table2.Visible = true;
        btnsubmit.Visible = true;
        AdminSetup aa = new AdminSetup();
        dsAdminSetup = aa.fillcoach_New(ddlFieldForce.SelectedValue, ddlMonth.SelectedValue, ddlyear.SelectedValue, txt_date.Text);

        if (dsAdminSetup.Tables[0].Rows.Count > 0)
        {
            tablenorec.Visible = false;

            ddlRCPA1.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["RCPA_1_Num"].ToString();
            ddlRCPA2.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["RCPA_2_Num"].ToString();
            ddlPreCD1.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["PreCD_1_Num"].ToString();
            ddlPreCD2.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["PreCD_2_Num"].ToString();
            ddlPreCD3.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["PreCD_3_Num"].ToString();
            ddlDC_1.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["DC_1_Num"].ToString();
            ddlDC_2.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["DC_2_Num"].ToString();
            ddlDC_3.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["DC_3_Num"].ToString();
            ddlDC_4.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["DC_4_Num"].ToString();
            ddlPost_Call.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Post_Call_Num"].ToString();
            ddlHdhealth_1.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Hdhealth_1_Num"].ToString();
            ddlHdhealth_2.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Hdhealth_2_Num"].ToString();
            ddlHdhealth_3.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Hdhealth_3_Num"].ToString();
            ddlBdhealth_1.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Bdhealth_1_Num"].ToString();
            ddlBdhealth_2.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Bdhealth_2_Num"].ToString();
            ddlBdhealth_3.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Bdhealth_3_Num"].ToString();
            ddlCus_con_1.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Cus_con_1_Num"].ToString();
            ddlCus_con_2.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Cus_con_2_Num"].ToString();
            ddlCus_con_3.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Cus_con_3_Num"].ToString();
            ddlDays_wrk.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Days_wrk_Num"].ToString();
            ddlDev_Plan_Num.SelectedValue = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_Num"].ToString();



            txtRCPA1.InnerText = dsAdminSetup.Tables[0].Rows[0]["RCPA_1"].ToString();
            txtRCPA2.InnerText = dsAdminSetup.Tables[0].Rows[0]["RCPA_2"].ToString();
            txtPreCD_1.InnerText = dsAdminSetup.Tables[0].Rows[0]["PreCD_1"].ToString();
            txtPreCD_2.InnerText = dsAdminSetup.Tables[0].Rows[0]["PreCD_2"].ToString();
            txtPreCD_3.InnerText = dsAdminSetup.Tables[0].Rows[0]["PreCD_3"].ToString();
            txtDC_1.InnerText = dsAdminSetup.Tables[0].Rows[0]["DC_1"].ToString();
            txtDC_2.InnerText = dsAdminSetup.Tables[0].Rows[0]["DC_2"].ToString();
            txtDC_3.InnerText = dsAdminSetup.Tables[0].Rows[0]["DC_3"].ToString();
            txtDC_4.InnerText = dsAdminSetup.Tables[0].Rows[0]["DC_4"].ToString();
            txtPost_Call.InnerText = dsAdminSetup.Tables[0].Rows[0]["Post_Call"].ToString();
            txtHdhealth_1.InnerText = dsAdminSetup.Tables[0].Rows[0]["Hdhealth_1"].ToString();
            txtHdhealth_2.InnerText = dsAdminSetup.Tables[0].Rows[0]["Hdhealth_2"].ToString();
            txtHdhealth_3.InnerText = dsAdminSetup.Tables[0].Rows[0]["Hdhealth_3"].ToString();
            txtBdhealth_1.InnerText = dsAdminSetup.Tables[0].Rows[0]["Bdhealth_1"].ToString();
            txtBdhealth_2.InnerText = dsAdminSetup.Tables[0].Rows[0]["Bdhealth_2"].ToString();
            txtBdhealth_3.InnerText = dsAdminSetup.Tables[0].Rows[0]["Bdhealth_3"].ToString();
            txtCus_con_1.InnerText = dsAdminSetup.Tables[0].Rows[0]["Cus_con_1"].ToString();
            txtCus_con_2.InnerText = dsAdminSetup.Tables[0].Rows[0]["Cus_con_2"].ToString();
            txtCus_con_3.InnerText = dsAdminSetup.Tables[0].Rows[0]["Cus_con_3"].ToString();
            txtDays_wrk.InnerText = dsAdminSetup.Tables[0].Rows[0]["Days_wrk"].ToString();
            txtDev_Plan_1.InnerText = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_1"].ToString();
            txtDev_Plan_2.InnerText = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_2"].ToString();
            txtDev_Plan_3.InnerText = dsAdminSetup.Tables[0].Rows[0]["Dev_Plan_3"].ToString();
        }
        else
        {
            txtRCPA1.InnerText = "";
            txtRCPA2.InnerText = "";
            txtPreCD_1.InnerText = "";
            txtPreCD_2.InnerText = "";
            txtPreCD_3.InnerText = "";
            txtDC_1.InnerText = "";
            txtDC_2.InnerText = "";
            txtDC_3.InnerText = "";
            txtDC_4.InnerText = "";
            txtPost_Call.InnerText = "";
            txtHdhealth_1.InnerText = "";
            txtHdhealth_2.InnerText = "";
            txtHdhealth_3.InnerText = "";
            txtBdhealth_1.InnerText = "";
            txtBdhealth_2.InnerText = "";
            txtBdhealth_3.InnerText = "";
            txtCus_con_1.InnerText = "";
            txtCus_con_2.InnerText = "";
            txtCus_con_3.InnerText = "";
            txtDays_wrk.InnerText = "";
            txtDev_Plan_1.InnerText = "";
            txtDev_Plan_2.InnerText = "";
            txtDev_Plan_3.InnerText = "";


            ddlRCPA1.SelectedValue = "1";
            ddlRCPA2.SelectedValue = "1";
            ddlPreCD1.SelectedValue = "1";
            ddlPreCD2.SelectedValue = "1";
            ddlPreCD3.SelectedValue = "1";
            ddlDC_1.SelectedValue = "1";
            ddlDC_2.SelectedValue = "1";
            ddlDC_3.SelectedValue = "1";
            ddlDC_4.SelectedValue = "1";
            ddlPost_Call.SelectedValue = "1";
            ddlHdhealth_1.SelectedValue = "1";
            ddlHdhealth_2.SelectedValue = "1";
            ddlHdhealth_3.SelectedValue = "1";
            ddlBdhealth_1.SelectedValue = "1";
            ddlBdhealth_2.SelectedValue = "1";
            ddlBdhealth_3.SelectedValue = "1";
            ddlCus_con_1.SelectedValue = "1";
            ddlCus_con_2.SelectedValue = "1";
            ddlCus_con_3.SelectedValue = "1";
            ddlDays_wrk.SelectedValue = "1";
            ddlDev_Plan_Num.SelectedValue = "1";

        }
    }

    private void LoadDoctor(int request_type, string request_doctor)
    {
        ListedDR lst = new ListedDR();
        dsListedDR = lst.ViewListedDr(request_doctor);
        if (dsListedDR.Tables[0].Rows.Count > 0)
        {

            if (ViewState["ShowHideTerritory"].ToString() != "1")
            {
                ddlTerritory.SelectedValue = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(12).ToString();
                ddlTerritory.SelectedItem.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(11).ToString();
            }
            else
            {
                string value = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(12).ToString();
                txtTerritory.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(11).ToString();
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

            ddlTerritory.Enabled = false;

            txtTerritory.Enabled = false;
        }
    }

    private void getmonth_year()
    {
        DateTime theDate = DateTime.Now;
        DateTime yearInTheFuture = theDate.AddYears(1);
        var next_year = yearInTheFuture.Year;

        for (int i = 3; i >= 0; i--)
        {
            ddlyear.Items.Add((next_year - i).ToString());
        }

        ddlyear.Items.Insert(0, "--Select--");
    }

    private void FillTerritory()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.FetchTerritory(ddlFieldForce.SelectedValue);
        ddlTerritory.DataTextField = "Territory_Name";
        ddlTerritory.DataValueField = "Territory_Code";
        ddlTerritory.DataSource = dsListedDR;
        ddlTerritory.DataBind();
        if (dsListedDR.Tables[0].Rows.Count <= 1)
        {
            //Response.Redirect("../Territory/TerritoryCreation.aspx");
            // menu1.Status = "Territory must be created prior to Doctor creation";
            // ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Territory must be created prior to Doctor creation');</script>");
        }
    }

    private void ShowHideTerritory()
    {
        ListedDR lstDR = new ListedDR();

        ddlTerritory.Visible = false;
        txtTerritory.Visible = true;
        txtTerritory.Text = "----Select----";
        ListedDR lst = new ListedDR();
        dsListedDR = lst.FetchTerritory(ddlFieldForce.SelectedValue);

        if (dsListedDR.Tables[0].Rows.Count > 0)
        {
            ChkTerritory.DataTextField = "Territory_Name";
            ChkTerritory.DataValueField = "Territory_Code";
            ChkTerritory.DataSource = dsListedDR;
            ChkTerritory.DataBind();
        }
    }

    private void FillMRManagers()
    {
        SalesForce sf = new SalesForce();

        if (var == "1")
        {
            // dsSalesForce = sf.get_Coaching_declineCnt(sf_code);
        }
        else
        {
            dsSalesForce = sf.SalesForceList_New(div_code, sf_code);
        }

        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();
        }
    }


    private void FillAudit_MR()
    {
        SalesForce sf = new SalesForce();

        if (var == "1")
        {
            // dsSalesForce = sf.get_Coaching_declineCnt(sf_code);
        }
        else
        {

            // chkDeactive.Visible = false;
            DataSet dsmgrsf = new DataSet();
            SalesForce ds = new SalesForce();

            // Check if the manager has a team
            DataSet DsAudit = ds.SF_Hierarchy(div_code, sf_code);
            if (DsAudit.Tables[0].Rows.Count > 0)
            {
                // dsSalesForce = sf.UserList_Hierarchy(div_code, sfCode);
                dsSalesForce = sf.UserList_getMR(div_code, sf_code);
            }
            else
            {
                // Fetch Managers Audit Team
                DataTable dt = ds.getAuditManagerTeam_GetMR_Sfname(div_code, sf_code, 0);
                dsmgrsf.Tables.Add(dt);
                dsSalesForce = dsmgrsf;
            }
            if (dsSalesForce.Tables[0].Rows.Count > 1)
            {
                ddlFieldForce.DataTextField = "sf_name";
                ddlFieldForce.DataValueField = "sf_code";
                ddlFieldForce.DataSource = dsSalesForce;
                ddlFieldForce.DataBind();

                //ddlSF.DataTextField = "desig_color";
                //ddlSF.DataValueField = "sf_code";
                //ddlSF.DataSource = dsSalesForce;
                //ddlSF.DataBind();

            }
        }
    }

    protected void ChkTerritory_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtTerritory.Text = "";
        hdnTerritoryId.Value = "";

        for (int i = 0; i < ChkTerritory.Items.Count; i++)
        {
            if (ChkTerritory.Items[i].Selected)
            {
                ChkTerritory.Items[i].Selected = true;
            }
        }

        for (int i = 0; i < ChkTerritory.Items.Count; i++)
        {
            if (ChkTerritory.Items[i].Selected)
            {
                name1 += ChkTerritory.Items[i].Text + ",";
                id1 += ChkTerritory.Items[i].Value + ",";
            }
        }
        if (name1 == "")
        {
            name1 = "----Select----";
        }
        txtTerritory.Text = name1.TrimEnd(',');
        hdnTerritoryId.Value = id1.TrimEnd(',');
    }


    protected void ddl_selected_index_changed(object sender, EventArgs e)
    {
        SalesForce sf = new SalesForce();
        DataTable aa = sf.sales_coaching(ddlFieldForce.SelectedValue.ToString());
        lblhhq.Text = aa.Rows[0]["sf_HQ"].ToString();
        ShowHideTerritory();
        FillTerritory();
        if (Request.QueryString["type"] != null)
        {
            if ((Request.QueryString["type"].ToString() == "1") || (Request.QueryString["type"].ToString() == "2"))
            {
                LoadDoctor(request_type, request_doctor);
            }
        }
    }
}