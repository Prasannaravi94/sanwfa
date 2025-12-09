using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;
using System.Data.SqlClient;

public partial class CampEntryAdd : System.Web.UI.Page
{
    #region declaration

    DataSet dsListedDR = null;
    DataSet dsDivision = null;
    DataSet dsdiv = new DataSet();
    DataSet dsSalesForce = null;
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
   
    string mode = string.Empty;
    DataSet dsDoc = new DataSet();
    private DataSet dsSf;
    private DateTime date1;
    private DataSet dscamp;
    private string Sf_name;
    private string sf_name;
    private string sf_code_temp;
    private string sf_name_Temp;

    string sfName = string.Empty;
    string sf_Designation_Short_Name = string.Empty;
    string sf_HQ = string.Empty;
    private string campaign_code;
    private DataSet dshstl;
    private string Campaign_Code;
    int sl_no;
    string sfCode = string.Empty;
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sf_code = Session["sf_code"].ToString();
        if (Session["sf_code_Temp"].ToString() != "")
        {
            sfCode = Session["sf_code_Temp"].ToString();
        }
        sfName = Session["sfName"].ToString();
        sf_Designation_Short_Name = Session["sf_Designation_Short_Name"].ToString();
        sf_HQ = Session["sf_HQ"].ToString();
        UserControl_MenuUserControl_TP Usc_Menu =
         (UserControl_MenuUserControl_TP)LoadControl("~/UserControl/MenuUserControl_TP.ascx");
        Divid.Controls.Add(Usc_Menu);
        Divid.FindControl("btnBack").Visible = false;
        Usc_Menu.Title = this.Page.Title;
        Session["backurl"] = "TransCamp_Entry.aspx";
        lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                             "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                             "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
        if (!Page.IsPostBack)
        {
            GetCampDoctor();
            txtdate.Text = DateTime.Now.ToShortDateString();
            if (Request.QueryString["type"] != null)
            {
                if ((Request.QueryString["type"].ToString() == "2"))
                {
                    campaign_code = Convert.ToString(Request.QueryString["Campaign_Code"]);
                   // Loadcamp(campaign_code);
                    sl_no = Convert.ToInt32(Request.QueryString["Sl_No"]);
                     Loadcamp(sl_no);
                }

            }
        }




       // div_code = Session["div_code"].ToString();
       // sf_code = Session["sf_code"].ToString();
       // Campaign_Code = Request.QueryString["Campaign_Code"];
       // sfName = Session["sfName"].ToString();
       // sf_Designation_Short_Name = Session["sf_Designation_Short_Name"].ToString();
       // sf_HQ = Session["sf_HQ"].ToString();
       // //if (Session["sf_type"].ToString() == "1")
       // //{
       // //    sf_code = Session["sf_code"].ToString();
       // //    UserControl_MR_TP_Menu Usc_MR =
       // //   (UserControl_MR_TP_Menu)LoadControl("~/UserControl/MR_TP_Menu.ascx");
       // //    Divid.Controls.Add(Usc_MR);
       // //    Usc_MR.Title = this.Page.Title;
       // //    lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
       // //                      "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
       // //                       "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
       // //    btnBack.Visible = false;

       // //}
       // //else
       // //{
       //     sf_code = Session["sf_code"].ToString();
       //     if (Session["sf_code_Temp"].ToString() != "")
       //     {
       //         sf_code = Session["sf_code_Temp"].ToString();
       //     }
       //     UserControl_MenuUserControl_TP Usc_Menu =
       //      (UserControl_MenuUserControl_TP)LoadControl("~/UserControl/MenuUserControl_TP.ascx");
       //     Divid.Controls.Add(Usc_Menu);
       //     Divid.FindControl("btnBack").Visible = false;
       //     Usc_Menu.Title = this.Page.Title;
       //     //menu1.Visible = false;
       //     Session["backurl"] = "LstDoctorList.aspx";
       //     lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
       //                      "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
       //                       "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
       //// }
       // if (!Page.IsPostBack)
       // {
       //     Session["backurl"] = "NewCamp.aspx";
       //     ServerStartTime = DateTime.Now;
       //     base.OnPreInit(e);
       //     GetCampDoctor();
       //      txtdate.Text = DateTime.Now.ToShortDateString();

       //     if (Request.QueryString["type"] != null)
       //     {
       //         if ((Request.QueryString["type"].ToString() == "1") || (Request.QueryString["type"].ToString() == "2"))
       //         {
       //             campaign_code = Convert.ToString(Request.QueryString["Campaign_Code"]);
       //             sl_no = Convert.ToInt32(Request.QueryString["Sl_No"]);
       //             Loadcamp(sl_no);
       //         }

       //     }

       // }

    }

    private void Loadcamp(int sl_no)
    {
        Hospital lst = new Hospital();
        dsListedDR = lst.ViewListedcamp(sl_no);
        if (dsListedDR.Tables[0].Rows.Count > 0)
        {
            drpCampName.SelectedItem.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
            txtvenue.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
            txtnum.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(2).ToString();
            txtdate.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(3).ToString();
            txtNobPatientReg.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(4).ToString();
            txtNobAtte.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(5).ToString();
            txtnobHos.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(6).ToString();
            txtConversion.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(7).ToString();
            txttreatment.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(8).ToString();
           // txtRemarks.Text = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(9).ToString();
            txtCommentBox.InnerText = dsListedDR.Tables[0].Rows[0].ItemArray.GetValue(9).ToString();
        
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        Hospital sf = new Hospital();
        DataSet dsSal = new DataSet();
        div_code = div_code.TrimEnd(',');
        date1 = Convert.ToDateTime(txtdate.Text);
        string DDate = date1.Day.ToString() + "/" +  date1.Month.ToString() + "/" +date1.Year.ToString();
        
        Hospital lst1 = new Hospital();
        dshstl = lst1.ViewListedcamp(Convert.ToInt32(Request.QueryString["Sl_No"]));
        if (dshstl.Tables[0].Rows.Count > 0)
        {
            int iReturn = lst1.TranscampRecordupdate(Request.QueryString["Sl_No"], drpCampName.SelectedItem.ToString(), txtvenue.Text, txtnum.Text, DDate,
                                                  txtNobPatientReg.Text, txtNobAtte.Text, txtnobHos.Text, txtConversion.Text, txttreatment.Text, txtCommentBox.InnerText);
            if (iReturn > 0)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');</script>");
                //Response.Redirect("TransCamp_Entry.aspx");
                Response.Redirect("TransCamp_Entry.aspx");
            }
        }
        else
        {
            Hospital Hstl = new Hospital();
            int iReturn1 = Hstl.RecordAddCampSheet(div_code, sfCode, sfName, sf_HQ, sf_Designation_Short_Name,
                                                  drpCampName.SelectedValue.ToString(), drpCampName.SelectedItem.ToString(), txtvenue.Text, txtnum.Text, DDate,
                                                  txtNobPatientReg.Text, txtNobAtte.Text, txtnobHos.Text, txtConversion.Text, txttreatment.Text, txtCommentBox.InnerText);
            if (iReturn1 > 0)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');</script>");
                //Response.Redirect("TransCamp_Entry.aspx");
                Response.Redirect("TransCamp_Entry.aspx");
            }
        }

    }
    private void GetCampDoctor()
    {
        div_code = div_code.TrimEnd(',');
        Hospital hstl = new Hospital();
        DataSet dslst = new DataSet();
        dslst = hstl.getName(div_code);
        if (dslst.Tables[0].Rows.Count > 0)
        {
            drpCampName.DataTextField = "Doc_SubCatName";
            drpCampName.DataValueField = "Doc_SubCatCode";
            drpCampName.DataSource = dslst;
            drpCampName.DataBind();
        }
    }
    protected void btnclear_Click(object sender, EventArgs e)
    {
        txtvenue.Text = "";
        txtnum.Text = "";
        txtdate.Text = "";
        txtNobPatientReg.Text = "";
        txtNobAtte.Text = "";
        txtnobHos.Text = "";
        txtConversion.Text = "";
        txttreatment.Text = "";
        txtCommentBox.InnerText = "";
    }
    protected void btnBack_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        try
        {
            Server.Transfer("TransCamp_Entry.aspx");
        }
        catch (Exception ex)
        {

        }
    }
}