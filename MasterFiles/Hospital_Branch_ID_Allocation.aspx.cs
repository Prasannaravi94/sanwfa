using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Bus_EReport;
using System.Configuration;

public partial class MasterFiles_Hospital_Branch_ID_Allocation : System.Web.UI.Page
{
    string Hos_Brch_Id = string.Empty;
    string div_code = string.Empty;
    string sf_code = string.Empty;
    string sf_type = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        sf_code = Session["Sf_Code"].ToString();
        sf_type = Session["sf_type"].ToString();

        if (sf_type == "3")
        {
            div_code = Session["division_code"].ToString();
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
            if (Session["sf_type"].ToString() == "3")
            {
                UserControl_MenuUserControl c1 =
                (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
                Divid.Controls.Add(c1);
                c1.FindControl("btnBack").Visible = false;
                c1.Title = this.Page.Title;
                BindGridview();

            }
            BindBaseLevelByManager();
           
        }
        else
        {
            if (Session["sf_type"].ToString() == "3")
            {
                UserControl_MenuUserControl c1 =
                (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
                Divid.Controls.Add(c1);
                c1.FindControl("btnBack").Visible = false;
                c1.Title = this.Page.Title;
            }
        }
    }

    private void BindBaseLevelByManager()
    {
        DataSet dsBaseLevel = new DataSet();
        SalesForce sf = new SalesForce();
        dsBaseLevel = sf.UserList_Items(div_code);
        if (dsBaseLevel.Tables[0].Rows.Count > 0)
        {
            ddlmgr.DataTextField = "sf_name";
            ddlmgr.DataValueField = "sf_code";
            ddlmgr.DataSource = dsBaseLevel;
            ddlmgr.DataBind();
        }

    }
    private void BindBaseLevel()
    {
        DataTable dsBaseLevel = new DataTable();
        SalesForce sf = new SalesForce();
        dsBaseLevel = sf.getAuditManagerTeam_GetMR(div_code, ddlmgr.SelectedValue, 0);
        if (dsBaseLevel.Rows.Count > 0)
        {
            lstFieldForce.DataTextField = "sf_name";
            lstFieldForce.DataValueField = "sf_code";
            lstFieldForce.DataSource = dsBaseLevel;
            lstFieldForce.DataBind();
            //foreach (string Bfieldforce in dsBaseLevel)
            //{
            //    if (Bfieldforce != "")
            //    {
            //        lstFieldForce.Items.FindByValue(Bfieldforce).Selected = true;
            //    }
            //}
        }
        else
        {
            lstFieldForce.Items.Clear();
        }
    }

    protected void BindGridview()
    {
        DataSet dsBaseLevel = new DataSet();
        SalesForce sf = new SalesForce();
        dsBaseLevel = sf.Hospital_Details(div_code);
        if (dsBaseLevel.Tables[0].Rows.Count > 0)
        {
            grv_View1.Visible = true;
            grv_View1.DataSource = dsBaseLevel;
            grv_View1.DataBind();
        }
    }

    protected void ddlmgr_SelectedIndexChanged(object sender, EventArgs e)
    {
        this.BindBaseLevel();

        foreach (ListItem Bfieldforce in lstFieldForce.Items)
        {
            Bfieldforce.Selected = true;
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {

        int iRet = -1;
        string HosName = string.Empty;
        string HosTown = string.Empty;
        string HosShrtName = string.Empty;
        string Mgr = string.Empty;
        string Blff = string.Empty;
        bool bIsValid = false;

        HosName = txtName.Text.Trim();
        HosTown = txtTown.Text.Trim();
        HosShrtName = txtShrtName.Text.Trim();
        Mgr = ddlmgr.SelectedValue.Trim();
        Blff = lstFieldForce.SelectedValue.Trim();

        bIsValid = true;
        SalesForce sf = new SalesForce();
   

            string BaseLevel = "";

            foreach (ListItem itm in lstFieldForce.Items)
            {
                if (itm.Selected)
                {
                    BaseLevel += itm.Value + ",";
                }
            }

            //bool bRecordExist = sf.HosExist(hidTaskID.Value, div_code);
            //if (bRecordExist == false)
            if (hidTaskID.Value=="")
                {
                    iRet = sf.Hos_RecordAdd(txtName.Text, txtTown.Text, txtShrtName.Text, ddlmgr.SelectedValue.ToString(), BaseLevel, div_code);
                }
                else
                {
                    iRet = sf.Hos_RecordUpdate(txtName.Text, txtTown.Text, txtShrtName.Text, ddlmgr.SelectedValue.ToString(), BaseLevel, div_code, hidTaskID.Value);
                }
            if (iRet > 0)
            { 
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Record Updated Successfully');</script>");

                Clearall();
                BindGridview();
             }

    }
    protected void Clearall()
    {
        btnSave.Text = "save";
        txtName.Text = "";
        txtTown.Text = "";
        txtShrtName.Text = "";
        ddlmgr.SelectedValue = "";
        ddlmgr.Enabled = true;
        lstFieldForce.Items.Clear();
        hidTaskID.Value = "";
    }

    protected void grv_View1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Edit")
        {
            btnSave.Text = "Update";
            int col_sno = Convert.ToInt16(e.CommandArgument);

            Hos_Brch_Id = (e.CommandArgument).ToString();
            hidTaskID.Value = Hos_Brch_Id.ToString();
            SalesForce sf = new SalesForce();
            DataSet dshos = new DataSet();

            dshos = sf.Fetch_Hospital_Data(Hos_Brch_Id.ToString());
            if (dshos != null)
            {
                if (dshos.Tables[0].Rows.Count > 0)
                {
                    txtName.Text = dshos.Tables[0].Rows[0]["Hospital_Name"].ToString().Trim();
                    txtTown.Text = dshos.Tables[0].Rows[0]["Hospital_Town"].ToString().Trim();
                    txtShrtName.Text = dshos.Tables[0].Rows[0]["Hospital_Short_Name"].ToString().Trim();

                    ddlmgr.SelectedValue = dshos.Tables[0].Rows[0]["MGR_Code"].ToString().Trim();
                    ddlmgr.Enabled = false;
                    //ddlmgr.Visible = false;
                    //SELECT  Sf_Name FROM MAS_SALESFORCE WHERE sF_CODE='MR2195'
                    this.BindBaseLevel();

                    string[] wf;

                    string lblWk = dshos.Tables[0].Rows[0]["SF_Code"].ToString().Trim();
                    wf = (lblWk).Split(',');
                    foreach (string Bfieldforce in wf)
                    {
                        if (Bfieldforce != "")
                        {
                            //if (lstFieldForce.DataValueField.Contains(Bfieldforce).ToString() != "")

                            ListItem item = lstFieldForce.Items.FindByValue(Bfieldforce);
                            if (item == null)
                            {
                                dshos = sf.Mr_checking(Bfieldforce);
                                string MR_Name = dshos.Tables[0].Rows[0]["SF_Name"].ToString().Trim();

                                lstFieldForce.Items.Insert(0, new ListItem(MR_Name, Bfieldforce));
                                lstFieldForce.Items.FindByValue(Bfieldforce).Selected = true;
                            }
                            else
                            {
                                lstFieldForce.Items.FindByValue(Bfieldforce).Selected = true;
                            }
                        }
                    }
                }
            }
        }
    }

    protected void grv_View1_RowEditing(object sender, GridViewEditEventArgs e)
    {
    }


    protected void btnReset_Click(object sender, EventArgs e)
    {
        Clearall();
    }
}