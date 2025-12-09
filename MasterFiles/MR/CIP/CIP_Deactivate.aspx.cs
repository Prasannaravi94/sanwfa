using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;

public partial class MasterFiles_MR_CIP_CIP_Deactivate : System.Web.UI.Page
{
    string div_code = string.Empty;
    string sfCode = string.Empty;
    string sf_code = string.Empty;
    DataSet dsCip = null;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataSet dsSalesForce = new DataSet();
    DataSet dssaleshospital = new DataSet();
    int time;
    DataSet dsadm = null;
    int i = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sfCode = Session["sf_code"].ToString();
       
        if (Session["sf_type"].ToString() == "1")
        {
            sf_code = Session["sf_code"].ToString();
            UserControl_MR_Menu Usc_MR =
         (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
            Divid.Controls.Add(Usc_MR);
            Usc_MR.Title = this.Page.Title;

            lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                              "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                               "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
            btnBack.Visible = false;
            Usc_MR.FindControl("btnBack").Visible = false;
        }
        else
        {
            sf_code = Session["sf_code"].ToString();
            if (Session["sf_code_Temp"].ToString() != "")
            {
                sfCode = Session["sf_code_Temp"].ToString();
            }

            UserControl_MenuUserControl c1 =
           (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
            Divid.Controls.Add(c1);
            Divid.FindControl("btnBack").Visible = false;
            c1.Title = this.Page.Title;

            Session["backurl"] = "CIP_details.aspx";
            lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                            "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                             "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
        }
        if (!Page.IsPostBack)
        {
            FillCIP();
            getVisit();
            //menu1.Title = this.Page.Title;
            Session["backurl"] = "CIP_details.aspx";
           
        }
    }
    private void FillCIP()
    {
        CIP LstCip = new CIP();
        dsCip = LstCip.getListedCipdeativate_MR1(sfCode);

        if (dsCip.Tables[0].Rows.Count > 0)
        {
            grdCIP.Visible = true;
            btnSave.Visible = true;
            grdCIP.DataSource = dsCip;
            grdCIP.DataBind();
        }
        else
        {
            grdCIP.DataSource = dsCip;
            grdCIP.DataBind();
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
    protected void grdDoctor_RowDataBound(object sender, GridViewRowEventArgs e)
    {
       
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            i = 0;

            CheckBox chkSelect = (CheckBox)e.Row.FindControl("chkListedCIP");
            CheckBox chkAll = (CheckBox)e.Row.FindControl("chkAll");
            Image imgCross = (Image)e.Row.FindControl("imgCross");
            Image imgCross2 = (Image)e.Row.FindControl("imgCross2");
            Label lblid = (Label)e.Row.FindControl("lblid");
            
            Label lblVisitdate = (Label)e.Row.FindControl("lblVisit");
            
            //ListedDR LstHosp = new ListedDR();
            //dssaleshospital = LstHosp.Deact_CIP(sfCode, lblid.Text, div_code);

            
            chkSelect.Visible = true;
            /*  if (lblVisitdate.Text != "")
              {
              //    imgCross.Visible = true;
              //    chkSelect.Visible = false;
               chkSelect.Visible = true;
              }

              if (dssaleshospital.Tables[0].Rows.Count>0)
              {
              //imgCross2.Visible = true;
                 //chkSelect.Visible = true;
                chkSelect.Visible = true;

              }
              ListedDR LstDoc = new ListedDR();
              dsSalesForce = LstDoc.Deact_VisitCIP(sfCode, lblid.Text);

              if (dsSalesForce.Tables[0].Rows.Count > 0)
              {
                  //imgCross.Visible = true;
                  //imgCross2.Visible = false;

                  chkSelect.Visible = true;
              }
              */
             
        }
       
    }
    private void getVisit()
    {
        string Hosp = "Hospital";
        foreach (GridViewRow gridRow in grdCIP.Rows)
        {

            CheckBox chkSelect = (CheckBox)gridRow.FindControl("chkListedCIP");
            CheckBox chkAll = (CheckBox)gridRow.FindControl("chkAll");
            CheckBox checklist = (CheckBox)gridRow.FindControl("chkListedCIP");
            Image imgCross = (Image)gridRow.FindControl("imgCross");
            //Image imgCross2 = (Image)gridRow.FindControl("imgCross2");
            Label lblVisitdate = (Label)gridRow.FindControl("lblVisit");
            Label lblid = (Label)gridRow.FindControl("lblid");
            Label lblSNo = (Label)gridRow.FindControl("lblSNo");

            //ListedDR LstDoc = new ListedDR();
            //dsSalesForce = LstDoc.Deact_VisitCIP(sfCode, lblid.Text);

            //ListedDR LstHosp = new ListedDR();
            //dssaleshospital = LstHosp.Deact_CIP(sfCode,lblid.Text, div_code);
            checklist.Visible = true;
            chkSelect.Visible = true;

           /* if (dssaleshospital != null)
            {
                foreach (DataRow drDoc in dssaleshospital.Tables[0].Rows)
                {
                    gridRow.Enabled = false;
                    gridRow.BackColor = System.Drawing.Color.White;
                    //imgCross2.Visible = true;
                    //checklist.Visible = true;
                    chkSelect.Visible = true;
                    lblVisitdate.Text = Hosp;
                    lblVisitdate.ForeColor = System.Drawing.Color.DarkGreen;
                    lblVisitdate.Font.Bold = true;

                }
            }
       

            if (dsSalesForce != null)
            {
                foreach (DataRow drDoc in dsSalesForce.Tables[0].Rows)
                {
                    gridRow.Enabled = false;
                    gridRow.BackColor = System.Drawing.Color.White;
                    //imgCross.Visible = true;
                    //imgCross2.Visible = false;
                    //checklist.Visible = true;
                    //checklist.Visible = true;
                    chkSelect.Visible = true;
                    lblVisitdate.Text = dsSalesForce.Tables[0].Rows[0]["Activity_Date"].ToString();

                }

            }*/
        }
    }
    protected void btnSave_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        int iReturn = -1;
        foreach (GridViewRow gridRow in grdCIP.Rows)
        {
            CheckBox chkDR = (CheckBox)gridRow.Cells[0].FindControl("chkListedCIP");
            bool bCheck = chkDR.Checked;
            Label lblCIP = (Label)gridRow.Cells[2].FindControl("lblid");
            string ListedCIP = lblCIP.Text.ToString();
            int iflag = -1;

            if (Session["sf_type"].ToString() == "1")
            {
                CIP ListCipDeact = new CIP();
                dsadm = ListCipDeact.getCip_Deact_Needed(div_code);
                if (dsadm.Tables[0].Rows.Count > 0)
                {
                    if (dsadm.Tables[0].Rows[0].ItemArray.GetValue(0).ToString() == "0")
                    {
                        iflag = 1;
                    }
                    else
                    {
                        iflag = 3;
                    }
                }
            }
            else
            {
                iflag = 1;
            }
            if ((ListedCIP.Trim().Length > 0) && (bCheck == true))
            {
                // De-Activate Listed Doctor
                CIP lstcip = new CIP();
                iReturn = lstcip.DeActivate_CIP_Div(ListedCIP, iflag, div_code);
            }
            else
            {
                //menu1.Status = "Enter all the values!!";
            }
            //if (iflag == 1)
            //{
            //    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('De-Activated Successfully');</script>");
            //    FillDoc();
            //}
            //else
            //{
            //    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Deactivation Approval sent for the Manager');</script>");
            //    FillDoc();
            //}
        }

        if (iReturn != -1)
        {
            //menu1.Status = "Listed Doctor De-Activated Successfully!!";
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('De-Activated Successfully');</script>");
            FillCIP();
        }

    }
    
}