using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;

public partial class MasterFiles_MR_Hospital_Hospital_SegmentCreation : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsHos_Seg = null;
    string divcode = string.Empty;
    string Hos_Seg_SName = string.Empty;
    string Hos_Seg_Name = string.Empty;
    string Hos_Seg_Code = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        Session["backurl"] = "Hosital_SegmentList.aspx";
        divcode = Convert.ToString(Session["div_code"]);
        Hos_Seg_Code = Request.QueryString["Hos_Seg_Code"];
        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            menu1.FindControl("btnBack").Visible = true;

            if (Hos_Seg_Code != "" && Hos_Seg_Code != null)
            {
                Master_Hospital dv = new Master_Hospital();
                dsHos_Seg = dv.getHos_Seg(divcode, Hos_Seg_Code);
                if (dsHos_Seg.Tables[0].Rows.Count > 0)
                {
                    txtHos_Seg_SName.Text = dsHos_Seg.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                    txtHos_Seg_Name.Text = dsHos_Seg.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                }
            }
        }
        txtHos_Seg_SName.Focus();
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
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Master_Hospital dh = new Master_Hospital();
        Hos_Seg_SName = txtHos_Seg_SName.Text;
        Hos_Seg_Name = txtHos_Seg_Name.Text;
        //if (Hos_Seg_Code == null)
        //{
            // Add New Doctor Category

            int iReturn = dh.Hosp_Segment_RecordAdd(divcode, Hos_Seg_SName, Hos_Seg_Name);

            if (iReturn > 0)
            {
                //menu1.Status = "Doctor Category Created Successfully ";
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Created Successfully');</script>");
                Resetall();
            }
            else if (iReturn == -2)
            {
                //menu1.Status = "Doctor Category already Exist!!";
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
                txtHos_Seg_Name.Focus();
            }
            else if (iReturn == -3)
            {
                //menu1.Status = "Doctor Category already Exist!!";
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Name Already Exist');</script>");
                txtHos_Seg_Name.Focus();
            }
        //}
        //else
        //{
        //    int HosSegCode = Convert.ToInt16(Hos_Seg_Code);
        //    int iReturn = dh.RecordUpdateCat(HosSegCode, Hos_Seg_SName, Hos_Seg_Name, divcode);
        //    if (iReturn > 0)
        //    {
        //        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated successfully');window.location='DoctorCategoryList.aspx';</script>");
        //    }
        //    else if (iReturn == -2)
        //    {
        //        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Name Already Exist');</script>");
        //        txtHos_Seg_Name.Focus();
        //    }
        //    else if (iReturn == -3)
        //    {
        //        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
        //    }
        //}
    }
    private void Resetall()
    {
        txtHos_Seg_SName.Text = "";
        txtHos_Seg_Name.Text = "";
    }
}