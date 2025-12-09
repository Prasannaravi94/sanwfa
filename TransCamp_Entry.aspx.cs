using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;

public partial class TransCamp_Entry : System.Web.UI.Page
{

    #region declaration

    DataSet dsListedDR = null;
    DataSet dsDivision = null;
    DataSet dsdiv = new DataSet();
    DataSet dsSalesForce = null;
    DataSet dsTerritory = null;
    string div_code = string.Empty;
    string strMultiDiv = string.Empty;
    string request_doctor = string.Empty;
    string sf_code = string.Empty;
    string sf_type = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    DataSet dsTP = null;

    string sf_Name = string.Empty;
    string Sf_HQ = string.Empty;
    string sf_Dsg_Sh = string.Empty;
    string Empcode = string.Empty;
    string date = string.Empty;
    string sl_no = string.Empty;
    string mode = string.Empty;
    DataSet dsDoc = new DataSet();
    private DataSet dsSf;
    private DateTime date1;
    private DataSet dscamp;
  #endregion
 
    private short Campcode;
    private int eIndex;
    private string CampName;
    private string venue;
    private DateTime date2;
  
    string sfCode = string.Empty;
    private string sf_name;
    private string lblsf;
    private string SlID;
   
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();

        if (Session["sf_code"] != null && Session["sf_code"].ToString() != "")
        {
            sfCode = Session["sf_code"].ToString();
        }

        if (Session["sf_code_Temp"] != null)
        {
            sfCode = Session["sf_code_Temp"].ToString();
        }
      

        if (!Page.IsPostBack)
        {
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            btnNew.Focus();
            if (Session["sf_type"].ToString() == "1")
            {
                sfCode = Session["sf_code"].ToString();
                //menu1.Visible = true;
                //menu1.Title = this.Page.Title;
                pnlAdmin.Visible = false;
                //menu1.FindControl("btnBack").Visible = false;
                UserControl_MR_Menu Usc_MR =
                (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                Divid.Controls.Add(Usc_MR);
                Usc_MR.Title = this.Page.Title;
                Usc_MR.FindControl("btnBack").Visible = false;
                btnBack.Visible = false;
                //FillDoc();
                ddlSFCode.SelectedIndex = 1;
               
            }
            else
            {
                //Session["sf_code"] = ddlSFCode.SelectedValue;
                pnlAdmin.Visible = true;
                UserControl_MenuUserControl_TP Usc_Menu =
                (UserControl_MenuUserControl_TP)LoadControl("~/UserControl/MenuUserControl_TP.ascx");
                Divid.Controls.Add(Usc_Menu);
                Divid.FindControl("btnBack").Visible = false;
                Usc_Menu.Title = this.Page.Title;
                Session["backurl"] = "TransCamp_Entry.aspx";
                Usc_Menu.FindControl("btnBack").Visible = false;
                getddlSF_Code();
            }
            Session["GetCmdArgChar"] = "All";
            GetHQ();
        }
        else
        {
            if (Session["sf_type"].ToString() == "1")
            {
                UserControl_MR_Menu Usc_MR1 =
                        (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                Divid.Controls.Add(Usc_MR1);
                Usc_MR1.Title = this.Page.Title;
                Usc_MR1.FindControl("btnBack").Visible = false;
                btnBack.Visible = false;
            }
            else
            {
                UserControl_MenuUserControl_TP Usc_Menu =
               (UserControl_MenuUserControl_TP)LoadControl("~/UserControl/MenuUserControl_TP.ascx");
                Divid.Controls.Add(Usc_Menu);
                Session["backurl"] = "TransCamp_Entry.aspx";
                Usc_Menu.FindControl("btnBack").Visible = false;
            }
        }
    }
   
   
    private void GetHQ()
    {
        Territory terr = new Territory();
        dsTerritory = terr.getTerrritoryView(sfCode);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            //lblTerrritory.Text = "<span style='font-weight: bold;color:Blue;font-names:verdana'>HQ :</span>" +
            //    "<span style='font-weight: bold;color:Red'>  " + dsTerritory.Tables[0].Rows[0]["Sf_HQ"].ToString() + "</span>";
            Session["sf_HQ"] = dsTerritory.Tables[0].Rows[0]["Sf_HQ"].ToString();
            Session["sfName"] = dsTerritory.Tables[0].Rows[0]["sfName"].ToString();
            Session["sf_Designation_Short_Name"] = dsTerritory.Tables[0].Rows[0]["sf_Designation_Short_Name"].ToString();
        }
    }
    private void GetCampDoctor()
    {
        div_code = div_code.TrimEnd(',');
        Hospital hstl = new Hospital();
        DataSet dslst = new DataSet();
        dslst = hstl.getName(div_code);
       
    }
    private void getddlSF_Code()
    {
        Territory terr = new Territory();
        dsTerritory = terr.getSFCode(div_code);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            ddlSFCode.DataTextField = "Sf_Name";
            ddlSFCode.DataValueField = "Sf_Code";
            ddlSFCode.DataSource = dsTerritory;
            ddlSFCode.DataBind();
            if (Session["sf_code"] == null || Session["sf_code"].ToString() == "admin")
            {
                ddlSFCode.SelectedIndex = 1;
                sfCode = ddlSFCode.SelectedValue.ToString();
                Session["sf_code_Temp"] = sfCode;
                
            }
        }
    }

   
    
    //private void FillManagers()
    //{
    //    SalesForce sf = new SalesForce();

    //    dsSalesForce = sf.UserList_Hierarchy(div_code, sf_code);
    //    if (dsSalesForce.Tables[0].Rows.Count > 0)
    //    {
    //        ddlFieldForce.DataTextField = "sf_name";
    //        ddlFieldForce.DataValueField = "sf_code";
    //        ddlFieldForce.DataSource = dsSalesForce;
    //        ddlFieldForce.DataBind();

    //        ddlSF.DataTextField = "des_color";
    //        ddlSF.DataValueField = "sf_code";
    //        ddlSF.DataSource = dsSalesForce;
    //        ddlSF.DataBind();
    //    }
    //    FillColor();

    //}

    //private void FillColor()
    //{
    //    int j = 0;
    //    foreach (ListItem ColorItems in ddlSF.Items)
    //    {
    //        string bcolor = "#" + ColorItems.Text;
    //        ddlFieldForce.Items[j].Attributes.Add("style", "background-color:" + bcolor);
    //        j = j + 1;

    //    }
    //}
  
    private void BindGrd()
    {
        div_code = div_code.TrimEnd(',');
        Hospital dv = new Hospital();
        dscamp = dv.getCampDetails(ddlSFCode.SelectedValue, div_code);
        if (dscamp.Tables[0].Rows.Count > 0)
        {
            GrdHospital.Visible = true;
            GrdHospital.DataSource = dscamp;
            GrdHospital.DataBind();
        }
        else
        {
            GrdHospital.DataSource = dscamp;
            GrdHospital.DataBind();
        }
    }
    protected void GrdHospital_RowEditing(object sender, GridViewEditEventArgs e)
    {
        GrdHospital.EditIndex = e.NewEditIndex;
        BindGrd();
        TextBox ctrl = (TextBox)GrdHospital.Rows[e.NewEditIndex].Cells[5].FindControl("txtvenue");
    }
    protected void GrdHospital_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        GrdHospital.EditIndex = -1;
        int iIndex = e.RowIndex;
        Update(iIndex);
        BindGrd();



    }


    private void Update(int eIndex)
    {
        div_code = div_code.TrimEnd(',');

        Label lblSlID = (Label)GrdHospital.Rows[eIndex].Cells[1].FindControl("lblSlID");
        SlID = lblSlID.Text;
        Label lblSFCODE = (Label)GrdHospital.Rows[eIndex].Cells[2].FindControl("lblSFCODE");
        lblsf = lblSFCODE.Text;
        Label lblcode = (Label)GrdHospital.Rows[eIndex].Cells[3].FindControl("lblcode");
        Campcode = Convert.ToInt16(lblcode.Text);
        Label lblCampName = (Label)GrdHospital.Rows[eIndex].Cells[4].FindControl("lblCampName");
        CampName = lblCampName.Text;
        TextBox txtvenue = (TextBox)GrdHospital.Rows[eIndex].Cells[5].FindControl("txtvenue");
        TextBox txtDate = (TextBox)GrdHospital.Rows[eIndex].Cells[6].FindControl("txtDate");
        date = txtDate.Text.ToString();
        date2 = Convert.ToDateTime(date);
        string DDate2 = date2.Day.ToString() + "/" + date2.Month.ToString() + "/" + date2.Year.ToString();
        Hospital dv = new Hospital();
        int iReturn = dv.RecordUpdate(Campcode, CampName, txtvenue.Text, DDate2, div_code, lblsf, SlID);
       
        if (iReturn > 0)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');</script>");
        }
        BindGrd();
    }
    protected void GrdHospital_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GrdHospital.EditIndex = -1;
        BindGrd(); 
    }
   
   
   
    protected void btnNew_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Response.Redirect("CampEntryAdd.aspx");
    }

    protected void btnGo_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        try
        {
            sfCode = ddlSFCode.SelectedValue;
            Session["sf_code_Temp"] = sfCode;
            BindGrd();
            GetHQ();
        }
        catch (Exception ex)
        {

        }
    }
}