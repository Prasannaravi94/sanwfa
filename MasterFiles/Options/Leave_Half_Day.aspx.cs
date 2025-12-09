using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;


public partial class MasterFiles_Options_Leave_Half_Day : System.Web.UI.Page
{
    DataSet dsTP = null;
    DataSet dsDivision = null;
    DataSet dsDCR = null;
    DataSet dsDCR_New = null;
    DCR dc = new DCR();
    string sReturn = string.Empty;
    string div_code = string.Empty;
    string Sf_Code = string.Empty;
    DataSet dsLeave = null;
    DataSet dsLeave2 = null;
    string LockSystem = string.Empty;
    string LockSystem2 = string.Empty;
    DataSet dsLock = null;
    int time;
    DataSet dsSalesForce = null;
    string sf_type = string.Empty;
    DataSet dsSf = null;

    protected void Page_Load(object sender, EventArgs e)
    {

        div_code = Session["div_code"].ToString();
        Sf_Code = Session["sf_code"].ToString();
        sf_type = Session["sf_type"].ToString();
        if (!Page.IsPostBack)
        {

            TourPlan tp = new TourPlan();
            dsTP = tp.Get_TP_Edit_Year(div_code);
            if (dsTP.Tables[0].Rows.Count > 0)
            {
                for (int k = Convert.ToInt16(dsTP.Tables[0].Rows[0]["Year"]); k <= DateTime.Now.Year + 1; k++)
                {
                    ddlYear.Items.Add(k.ToString());
                    ddlYear.SelectedValue = DateTime.Now.Year.ToString();
                    ddlMonth.SelectedValue = DateTime.Now.Month.ToString();
                }
            }
            //FillMRManagers();



        }

        if (Session["sf_type"].ToString() == "2")
        {
            UserControl_MGR_Menu c1 =
           (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
            Divid.Controls.Add(c1);
            c1.Title = Page.Title;
            c1.FindControl("btnBack").Visible = false;

            if (!Page.IsPostBack)
            {
                FillMRManagers1();
            }
            FillColor();
            //BindDate();
        }
        else if (Session["sf_type"].ToString() == "1")
        {
            UserControl_MR_Menu c2 =
           (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
            Divid.Controls.Add(c2);
            c2.Title = this.Page.Title;
            c2.FindControl("btnBack").Visible = false;
            SalesForce sf = new SalesForce();
            dsSf = sf.getReportingTo(Sf_Code);
            if (dsSf.Tables[0].Rows.Count > 0)
            {
                Sf_Code = dsSf.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
            }

            if (!Page.IsPostBack)
            {
                FillMRManagers();
            }
            ddlFieldForce.SelectedValue = Session["sf_code"].ToString();
            ddlFieldForce.Enabled = false;
            // FillColor();
            //BindDate();
        }
        else
        {
            UserControl_MenuUserControl c1 =
           (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
            Divid.Controls.Add(c1);
            c1.Title = this.Page.Title;
            c1.FindControl("btnBack").Visible = false;
            if (!Page.IsPostBack)
            {
                FillManagers();
            }

            FillColor();

            //BindDate();
        }


        //FillColor();

    }


    private void FillMRManagers1()
    {
        SalesForce sf = new SalesForce();

        dsSalesForce = sf.SalesForceListMgrGet(div_code, Sf_Code);
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();

            //ddlSF.DataTextField = "Desig_Color";
            //ddlSF.DataValueField = "sf_code";
            //ddlSF.DataSource = dsSalesForce;
            //ddlSF.DataBind();

            //ddlSF.DataTextField = "des_color";
            //ddlSF.DataValueField = "sf_code";
            //ddlSF.DataSource = dsSalesForce;
            //ddlSF.DataBind();
        }
        FillColor();


    }

    private void FillMRManagers()
    {
        SalesForce sf = new SalesForce();

        DataSet DsAudit = sf.SF_Hierarchy(div_code, Sf_Code);
        if (DsAudit.Tables[0].Rows.Count > 0 || Session["sf_type"].ToString() == "1")
        {
            dsSalesForce = sf.SalesForceListMgrGet(div_code, Sf_Code);
            if (dsSalesForce.Tables[0].Rows.Count > 0)
            {
                ddlFieldForce.DataTextField = "sf_name";
                ddlFieldForce.DataValueField = "sf_code";
                ddlFieldForce.DataSource = dsSalesForce;
                ddlFieldForce.DataBind();

                ddlSF.DataTextField = "Desig_Color";
                ddlSF.DataValueField = "sf_code";
                ddlSF.DataSource = dsSalesForce;
                ddlSF.DataBind();
            }
        }
        else
        {
            // Fetch Managers Audit Team
            DataSet dsmgrsf = new DataSet();
            DataSet dsTP = new DataSet();
            DataTable dt = sf.getAuditManagerTeam(div_code, Sf_Code, 0);
            dsmgrsf.Tables.Add(dt);
            dsTP = dsmgrsf;

            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsTP;
            ddlFieldForce.DataBind();

            ddlSF.DataTextField = "Des_Color";
            ddlSF.DataValueField = "sf_code";
            ddlSF.DataSource = dsTP;
            ddlSF.DataBind();
        }
        FillColor();
    }

    private void FillManagers()
    {
        SalesForce sf = new SalesForce();


        dsSalesForce = sf.Hierarchy_Team(div_code, "admin");


        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();

            ddlSF.DataTextField = "des_color";
            ddlSF.DataValueField = "sf_code";
            ddlSF.DataSource = dsSalesForce;
            ddlSF.DataBind();

        }
        FillColor();
    }

    //private void FillMRManagers()
    //{
    //    SalesForce sf = new SalesForce();
    //    dsSalesForce = sf.SalesForceListMgrGet(div_code, "admin");
    //    if (sf_type == "3")
    //    {
    //        dsSalesForce.Tables[0].Rows[0].Delete();
    //    }
    //    if (dsSalesForce.Tables[0].Rows.Count > 0)
    //    {
    //        ddlFieldForce.DataTextField = "sf_name";
    //        ddlFieldForce.DataValueField = "sf_code";
    //        ddlFieldForce.DataSource = dsSalesForce;
    //        ddlFieldForce.DataBind();

    //        ddlSF.DataTextField = "Desig_Color";
    //        ddlSF.DataValueField = "sf_code";
    //        ddlSF.DataSource = dsSalesForce;
    //        ddlSF.DataBind();

    //    }
    //    FillColor();
    //}

    private void FillColor()
    {
        int j = 0;

        foreach (ListItem ColorItems in ddlSF.Items)
        {
            //ddlFieldForce.Items[j].Selected = true;
            string bcolor = "#" + ColorItems.Text;
            ddlFieldForce.Items[j].Attributes.Add("style", "background-color:" + bcolor);

            j = j + 1;

        }
    }



    private void fillgrid()
    {
        DCR dcr = new DCR();

        dsLeave2 = dcr.GetField_half_day(div_code, ddlMonth.SelectedValue, ddlYear.SelectedValue, ddlFieldForce.SelectedValue);
        if (dsLeave2.Tables[0].Rows.Count > 0)
        {
            grdRelease.Visible = true;
            grdRelease.DataSource = dsLeave2;
            grdRelease.DataBind();
        }
        else
        {
            grdRelease.DataSource = dsLeave2;
            grdRelease.DataBind();
        }

    }

    protected void btnGo_Click(object sender, EventArgs e)
    {
        fillgrid();
        btnSubmit.Visible = true;
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        int iReturn = -1;
        foreach (GridViewRow gridRow in grdRelease.Rows)
        {
            Label lblsf_code = (Label)gridRow.Cells[0].FindControl("lblsf_code");
            string lblsfcode = lblsf_code.Text.ToString();

            RadioButton rdoleave = (RadioButton)gridRow.Cells[1].FindControl("rdoleave");
            bool bCheck = rdoleave.Checked;


            Label lbldate = (Label)gridRow.Cells[2].FindControl("lbldate");
            Label lblemp_id = (Label)gridRow.Cells[2].FindControl("lblemp_id");



            DropDownList ddlgettype = (DropDownList)gridRow.FindControl("ddlgettype");
            HiddenField hdn_Trans_SlNoe = (HiddenField)gridRow.FindControl("hdn_Trans_SlNoe");




            if ((lblsfcode.Trim().Length > 0) && (bCheck == true))
            {
                DCR dcr = new DCR();
                iReturn = dcr.Half_Day_leave(lblsf_code.Text, div_code, Convert.ToDateTime(lbldate.Text), ddlgettype.SelectedValue, ddlgettype.SelectedItem.Text, lblemp_id.Text, hdn_Trans_SlNoe.Value);

                //if (iReturn > 0)
                if (iReturn == 1)
                {
                    //Response.Write("DCR Edit Dates have been created successfully");
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Half Day Leave Submitted successfully');</script>");
                    grdRelease.Visible = false;
                    btnSubmit.Visible = false;

                }
                else if (iReturn == 2)
                {
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Leave Balance Not Available');</script>");
                }
                else
                {
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Error Exists');</script>");
                }
            }

        }
    }

    protected DataSet Fillleavetype()
    {

        SubDivision dv = new SubDivision();
        DataSet dsleave = dv.Fillleavetype(div_code);
        return dsleave;
    }

}