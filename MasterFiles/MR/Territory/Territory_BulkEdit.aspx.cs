using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;

public partial class MasterFiles_MR_Territory_BulkEdit : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsTerritory = null;
    string sf_code = string.Empty;
    string Territory_Code = string.Empty;
    string Territory_Type = string.Empty;
    string Territory_Name = string.Empty;
    string Territory_SName = string.Empty;
    string Territory_Ali_Name = string.Empty;
    string div_code = string.Empty;
    int i;
    int iReturn = -1;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        if (!Page.IsPostBack)
        {
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            //GetWorkName();
            sf_code = Session["sf_code"].ToString();
            if (Session["sf_code_Temp"] != null)
            {
                sf_code = Session["sf_code_Temp"].ToString();
            }
            ViewTerritory();           
            Session["backurl"] = "Territory.aspx";
            //ViewTerritory();
        }
        if (Session["sf_type"].ToString() == "1")
        {
            sf_code = Session["sf_code"].ToString();
            UserControl_MR_Menu Usc_MR =
       (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
            Divid.Controls.Add(Usc_MR);
            Usc_MR.Title = this.Page.Title;
            btnBack.Visible = false;
            //menu1.Visible = true;
            //menu1.FindControl("btnBack").Visible = false; 
            lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                                "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                                 "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
            Territory terr = new Territory();
            dsTerritory = terr.getWorkAreaName(div_code);
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                Usc_MR.Title = "Edit all" + " - " + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"];
            }

        }

        else if (Session["sf_type"].ToString() == "2")
        {
            sf_code = Session["sf_code"].ToString();
            UserControl_MGR_Menu Usc_MR =
       (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
            Divid.Controls.Add(Usc_MR);
            Usc_MR.Title = this.Page.Title;
            btnBack.Visible = false;
            //menu1.Visible = true;
            //menu1.FindControl("btnBack").Visible = false; 
            lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                                "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                                 "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
            Territory terr = new Territory();
            dsTerritory = terr.getWorkAreaName(div_code);
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                Usc_MR.Title = "Edit all" + " - " + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"];
            }

        }
        else
        {
            //menu1.Visible = false;
            UserControl_MenuUserControl c1 =
        (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
            Divid.Controls.Add(c1);
            c1.Title = this.Page.Title;
            Session["backurl"] = "Territory.aspx";           
            lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                              "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                               "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
            btnBack.Visible = false;
            Territory terr = new Territory();
            dsTerritory = terr.getWorkAreaName(div_code);
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                c1.Title = "Edit all" + " - " + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"];
            }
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
  

    private void ViewTerritory()
    {
        Territory terr = new Territory();
        dsTerritory = terr.getTerritory(sf_code);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            grdTerritory.Visible = true;
            grdTerritory.DataSource = dsTerritory;
            grdTerritory.DataBind();
        }
        else
        {
            grdTerritory.DataSource = dsTerritory;
            grdTerritory.DataBind();
            btnSubmit.Visible = false;           
        }
    }

    protected void grdTerritory_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            DropDownList Territory_Type = (DropDownList)e.Row.FindControl("Territory_Type");
            if (Territory_Type != null)
            {
                DataRowView row = (DataRowView)e.Row.DataItem;
                Territory_Type.SelectedIndex = Territory_Type.Items.IndexOf(Territory_Type.Items.FindByText(row["Territory_Cat"].ToString()));
            }
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        //Doctor dv = new Doctor();
        System.Threading.Thread.Sleep(time);
        foreach (GridViewRow gridRow in grdTerritory.Rows)
        {
            Label lbl_Territory_Code = (Label)gridRow.Cells[1].FindControl("lblTerritory_Code");
            Territory_Code = lbl_Territory_Code.Text.ToString();
            TextBox txt_Territory_Name = (TextBox)gridRow.Cells[1].FindControl("txtTerritory_Name");
            Territory_Name = txt_Territory_Name.Text.ToString();
            TextBox txt_Territory_Sname = (TextBox)gridRow.Cells[1].FindControl("txtTerritory_Sname");
            Territory_SName = txt_Territory_Sname.Text.ToString();

            TextBox txtAlias_Name = (TextBox)gridRow.Cells[1].FindControl("txtAlias_Name");
            Territory_Ali_Name = txtAlias_Name.Text.ToString();
            DropDownList ddl_Territory_Type = (DropDownList)gridRow.Cells[1].FindControl("Territory_Type");
            Territory_Type = ddl_Territory_Type.SelectedValue.ToString();
            if (Session["sf_code_Temp"] != null)
            {
                sf_code = Session["sf_code_Temp"].ToString();
            }
            else
            {
                sf_code = Session["sf_code"].ToString();
            }
            // Update Territory
            Territory Terr = new Territory();
            iReturn = Terr.RecordUpdate_aliasName(Territory_Code, Territory_Name, Territory_SName, Territory_Type, Territory_Ali_Name,sf_code);
        }

        if (iReturn > 0)
        {
           // menu1.Status = "Doctor Category(s) have been updated Successfully";
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');</script>");
        }
    }

    protected void btnBack_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Server.Transfer("Territory.aspx");
    }
}