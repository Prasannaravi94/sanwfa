using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;


public partial class MasterFiles_Options_Leaventry_Prev : System.Web.UI.Page
{
    string div_code = string.Empty;
    DataSet dsSalesForce = null;
    DataSet dsUserList = null;
    DataSet dsDoc = null;
    DataSet dsDCR = null;
    int product_total = 0;
    int FWD_total = 0;
    DateTime dtCurrent;
    DataSet dsProduct = null;
    DataSet dsCatg = null;
    int MonColspan = 0;
    DataSet dsTP = null;
    string tot_dr = string.Empty;
    string tot_FWD = string.Empty;
    string tot_dcr_dr = string.Empty;
    int imissed_dr = -1;
    string sCurrentDate = string.Empty;
    string sf_code = string.Empty;
    DataSet dsSf = null;
    string sf_type = string.Empty;
    string MultiSf_Code = string.Empty;
    int mode = -1;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    string strSf_Code = string.Empty;
    string Monthsub = string.Empty;
    DataSet dsSalesforce = null;
    DataSet dsDoctor = null;
    int tot_days = -1;
    int cday = 1;
    string sDCR = string.Empty;
    int ddate = 0;
        DataSet dsAdminSetup = null;
        DataSet dsSal = new DataSet();
        DataSet dsDr = null;


    protected void Page_Load(object sender, EventArgs e)
    {

        sf_code = Session["sf_code"].ToString();
        sf_type = Session["sf_type"].ToString();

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
            //ServerStartTime = DateTime.Now;
            //base.OnPreInit(e);
            //menu1.Title = this.Page.Title;
            //menu1.FindControl("btnBack").Visible = false;
            //FillMR();
            //FillYear();
            fillyear();
            filltype();

            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            if (Session["sf_type"].ToString() == "2")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MGR_Menu c1 =
               (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

                //FillMRfor_mr();
               // FillYear();

            }

            else if (Session["sf_type"].ToString() == "1")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MR_Menu c1 =
               (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
                txtNew.Visible = false;

                //FillYear();
                //FillMRfor_mr();

            }

            else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                div_code = Session["div_code"].ToString();
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                UserControl_MenuUserControl c1 =
               (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

                // FillMRfor_mr();
               // FillYear();

            }

        }

        else
        {
            if (Session["sf_type"].ToString() == "2")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MGR_Menu c1 =
               (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

            }

            else if (Session["sf_type"].ToString() == "1")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MR_Menu c1 =
               (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

            }
            else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                div_code = Session["div_code"].ToString();
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                UserControl_MenuUserControl c1 =
               (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

            }


        }

    }

    //private void FillYear()
    //{
    //    TourPlan tp = new TourPlan();
    //    dsTP = tp.Get_TP_Edit_Year(div_code);
    //    if (dsTP.Tables[0].Rows.Count > 0)
    //    {
    //        for (int k = Convert.ToInt16(dsTP.Tables[0].Rows[0]["Year"]); k <= DateTime.Now.Year + 1; k++)
    //        {
    //            ddlYear.Items.Add(k.ToString());
    //            ddlYear.SelectedValue = DateTime.Now.Year.ToString();
    //        }
    //    }

    //}



    private void FillMRfor_mr()
    {
        SalesForce sf = new SalesForce();
        dsSalesforce = sf.Allfieldget(div_code, sf_code);
        if (dsSalesforce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataValueField = "SF_Code";
            ddlFieldForce.DataTextField = "Sf_Name";
            ddlFieldForce.DataSource = dsSalesforce;
            ddlFieldForce.DataBind();

            ddlSF.DataTextField = "Desig_Color";
            ddlSF.DataValueField = "sf_code";
            ddlSF.DataSource = dsSalesforce;
            ddlSF.DataBind();

        }
        FillColor();

    }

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

    protected void linkcheck_Click(object sender, EventArgs e)
    {

        if (Session["sf_type"].ToString() == "2")
        {
            FillMRfor_mr();

        }

        if (Session["sf_type"].ToString() == "1")
        {
            FillMRfor_mr();
        }
        else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
        {
            FillMRfor_mr();
        }
        ddlFieldForce.Visible = true;
        linkcheck.Visible = false;
        txtNew.Visible = true;
        btnGo.Enabled = true;
        fillbal();
       
    }

    private void filltype()
    {
        AdminSetup adm = new AdminSetup();
        dsAdminSetup = adm.FillLeave_Type(div_code);
        ddltype.DataTextField = "Leave_SName";
        ddltype.DataValueField = "Leave_code";
        ddltype.DataSource = dsAdminSetup;
        ddltype.DataBind();
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
      string  EntryMode = "PY";
        bool avail =false;

      DateTime frmdate = Convert.ToDateTime(fromdate.Text);
      DateTime todatee = Convert.ToDateTime(todate.Text);

      int lblDaysCount = Convert.ToInt32((todatee - frmdate).TotalDays) + 1;


   
      int typedays = 0;


      if (ddltype.SelectedItem.Text == "PL")
      {
          typedays =Convert.ToInt32(plbal.Text);
      }
      else if (ddltype.SelectedItem.Text == "SL")
      {
          typedays = Convert.ToInt32(slbal.Text);
      }
      else if (ddltype.SelectedItem.Text == "CL")
      {
          typedays = Convert.ToInt32(clbal.Text);
      }
      else if (ddltype.SelectedItem.Text == "LOP")
      {
          typedays = Convert.ToInt32(lopbal.Text);
      }
      else if (ddltype.SelectedItem.Text == "TL")
      {
          typedays = Convert.ToInt32(tlbal.Text);
      }

      if (lblDaysCount <= typedays)
      {
          AdminSetup adm = new AdminSetup();


          avail = adm.leave_enteralready(ddlFieldForce.SelectedValue, Convert.ToDateTime(fromdate.Text), Convert.ToDateTime(todate.Text));

          if (avail == true)
          {
              ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Leave Already applied for selected date');</script>");
          }
          else
          {

              SalesForce sf = new SalesForce();
              dsSal = sf.Leave_Sf_Emp_id(ddlFieldForce.SelectedValue);

              int iReturn = -1;

              iReturn = adm.Insert_Leave_previousyear(ddltype.SelectedValue, Convert.ToDateTime(fromdate.Text), Convert.ToDateTime(todate.Text), txtreason.Text, "", lblDaysCount.ToString(), "", "", ddlFieldForce.SelectedValue, div_code, "", ddltype.SelectedItem.Text.Trim(), dsSal.Tables[0].Rows[0]["sf_emp_id"].ToString(), dsSal.Tables[0].Rows[0]["mgr_code"].ToString(), dsSal.Tables[0].Rows[0]["mgr_emp_id"].ToString(), EntryMode);
              if (iReturn > 0)
              {

                  ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Leave Applied Successfully');</script>");
                  fromdate.Text = "";
                  todate.Text = "";
                  txtreason.Text = "";
                  ddltype.SelectedIndex = -1;
              }
          }
      }
      else
      {
          ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Balance is not Available');</script>");
      
          
      }
    }






    protected void ddlFieldForce_SelectedIndexChanged(object sender, EventArgs e)
    {
        fillbal();
    }

    private void fillbal()
    {
        fromdate.Text = "";
        todate.Text = "";
        txtreason.Text = "";
        ddltype.SelectedIndex = -1;
        TP_New dr = new TP_New();
        dsDr = dr.Leave_bal_last(ddlFieldForce.SelectedValue, ddlYear.SelectedValue);

        if (dsDr.Tables[0].Rows.Count > 0)
        {
            plbal.Text = dsDr.Tables[0].Rows[0]["PL"].ToString();
            slbal.Text = dsDr.Tables[0].Rows[0]["SL"].ToString();
            clbal.Text = dsDr.Tables[0].Rows[0]["CL"].ToString();
            lopbal.Text = dsDr.Tables[0].Rows[0]["LOP"].ToString();
            tlbal.Text = dsDr.Tables[0].Rows[0]["TL"].ToString();

        }
        else
        {
            plbal.Text = "0";
            slbal.Text = "0";
            clbal.Text = "0";
            lopbal.Text = "0";
            tlbal.Text = "0";
        }
    }

    private void fillyear()
    {
        var currentYear = DateTime.Today.Year;

        // Now just add an entry that's the current year minus the counter
        ddlYear.Items.Add((currentYear - 1).ToString());

      

    }
}