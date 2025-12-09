using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;

public partial class MasterFiles_MR_ListedDoctor_DrWise_SpltyCordEdit : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsHos_Seg = null;
    string divcode = string.Empty;
    string Splty_Cord_Code = string.Empty;
    string Hos_Seg_Name = string.Empty;
    string Splty_Cord_Name = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;

    string Splty_Cord_EmailID1 = string.Empty;
    string Splty_Cord_EmailID2 = string.Empty;
    string Splty_Cord_EmailID3 = string.Empty;
    string Splty_Cord_EmailID4 = string.Empty;
    string Splty_Cord_EmailID5 = string.Empty;
    string Splty_Cord_EmailID6 = string.Empty;
    string NamePerson = string.Empty;

    int time;
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        Session["backurl"] = "DrWise_CoordinatorList.aspx";
        divcode = Convert.ToString(Session["div_code"]);
        Splty_Cord_Code = Request.QueryString["Splty_Cord_Code"];
        Splty_Cord_Name = Request.QueryString["Splty_Cord_Name"];
        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title + " - " + Splty_Cord_Name;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            menu1.FindControl("btnBack").Visible = true;

            if (Splty_Cord_Code != "" && Splty_Cord_Code != null)
            {
                ListedDR dv = new ListedDR();
                dsHos_Seg = dv.getSplty_Cord_code(divcode, Convert.ToInt32(Splty_Cord_Code));
                if (dsHos_Seg.Tables[0].Rows.Count > 0)
                {
                    menu1.Title = this.Page.Title + " - " + dsHos_Seg.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                    txtNamePerson.Text = dsHos_Seg.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                    txtSplty_Cord_EmailID1.Text = dsHos_Seg.Tables[0].Rows[0].ItemArray.GetValue(2).ToString();
                    txtSplty_Cord_EmailID2.Text = dsHos_Seg.Tables[0].Rows[0].ItemArray.GetValue(3).ToString();
                    txtSplty_Cord_EmailID3.Text = dsHos_Seg.Tables[0].Rows[0].ItemArray.GetValue(4).ToString();
                    txtSplty_Cord_EmailID4.Text = dsHos_Seg.Tables[0].Rows[0].ItemArray.GetValue(5).ToString();
                    txtSplty_Cord_EmailID5.Text = dsHos_Seg.Tables[0].Rows[0].ItemArray.GetValue(6).ToString();
                    txtSplty_Cord_EmailID6.Text = dsHos_Seg.Tables[0].Rows[0].ItemArray.GetValue(7).ToString();
                    btnSubmit.Visible = true;
                    btnSave.Visible = false;
                }
             
            }
            else
            {
                btnSubmit.Visible = false;
                btnSave.Visible = true;
                menu1.Title = this.Page.Title;
            }
        }
        txtSplty_Cord_EmailID1.Focus();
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
    protected void btnSave_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        ListedDR dh = new ListedDR();
        Splty_Cord_EmailID1 = txtSplty_Cord_EmailID1.Text;
        Splty_Cord_EmailID2 = txtSplty_Cord_EmailID2.Text;
        Splty_Cord_EmailID3 = txtSplty_Cord_EmailID3.Text;
        Splty_Cord_EmailID4 = txtSplty_Cord_EmailID4.Text;
        Splty_Cord_EmailID5 = txtSplty_Cord_EmailID5.Text;
        Splty_Cord_EmailID6 = txtSplty_Cord_EmailID6.Text;
        NamePerson = txtNamePerson.Text;


        int iReturn = dh.Splty_Cord_Code_RecordSave(divcode, Splty_Cord_Code, NamePerson, Splty_Cord_EmailID1, Splty_Cord_EmailID2, Splty_Cord_EmailID3, Splty_Cord_EmailID4, Splty_Cord_EmailID5, Splty_Cord_EmailID6);

        if (iReturn > 0)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');</script>");
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        ListedDR dh = new ListedDR();
        Splty_Cord_EmailID1 = txtSplty_Cord_EmailID1.Text;
        Splty_Cord_EmailID2 = txtSplty_Cord_EmailID2.Text;
        Splty_Cord_EmailID3 = txtSplty_Cord_EmailID3.Text;
        Splty_Cord_EmailID4 = txtSplty_Cord_EmailID4.Text;
        Splty_Cord_EmailID5 = txtSplty_Cord_EmailID5.Text;
        Splty_Cord_EmailID6 = txtSplty_Cord_EmailID6.Text;
        NamePerson = txtNamePerson.Text;


        int iReturn = dh.Splty_Cord_Code_RecordUpdate(divcode, Splty_Cord_Code, NamePerson, Splty_Cord_EmailID1, Splty_Cord_EmailID2, Splty_Cord_EmailID3, Splty_Cord_EmailID4, Splty_Cord_EmailID5, Splty_Cord_EmailID6);

        if (iReturn > 0)
        {
            //menu1.Status = "Doctor Category Created Successfully ";
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');</script>");
            dsHos_Seg = dh.getSplty_Cord_code(divcode, Convert.ToInt32(Splty_Cord_Code));
            menu1.Title = this.Page.Title + " - " + dsHos_Seg.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
        }
      

    }

}