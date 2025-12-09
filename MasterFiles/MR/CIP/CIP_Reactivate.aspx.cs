using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;

public partial class MasterFiles_MR_CIP_CIP_Reactivate : System.Web.UI.Page
{
    string div_code = string.Empty;
    string sf_code = string.Empty;
    DataSet dsCip = null;
    int time;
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
        if (!Page.IsPostBack)
        {
            FillCIP();
            //menu1.Title = this.Page.Title;
            Session["backurl"] = "CIP_details.aspx";
           
        }
    }
    private void FillCIP()
    {
        CIP LstCip = new CIP();
        dsCip = LstCip.getListedCipReativate_MR(sf_code);
        if (dsCip.Tables[0].Rows.Count > 0)
        {
            GrdCip.Visible = true;
            btnSave.Visible = true;
            GrdCip.DataSource = dsCip;
            GrdCip.DataBind();
        }
        else
        {
            GrdCip.DataSource = dsCip;
            GrdCip.DataBind();
        }
    }
    protected void btnSave_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        int iReturn = -1;
        foreach (GridViewRow gridRow in GrdCip.Rows)
        {
            CheckBox chkDR = (CheckBox)gridRow.Cells[0].FindControl("chkListedCIP");
            bool bCheck = chkDR.Checked;
            Label lblid = (Label)gridRow.Cells[2].FindControl("lblid");
            string CIP_id = lblid.Text.ToString();

            if ((CIP_id.Trim().Length > 0) && (bCheck == true))
            {
                // De-Activate Listed Doctor
                CIP lstCIP = new CIP();
                iReturn = lstCIP.ReActivate(CIP_id, div_code);
            }
            else
            {
                //menu1.Status = "Enter all the values!!";
            }
        }

        if (iReturn != -1)
        {
            //menu1.Status = "Listed Doctor De-Activated Successfully!!";
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Re-Activated Successfully');</script>");
            FillCIP();
        }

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
}