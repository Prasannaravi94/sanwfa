using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;

public partial class MasterFiles_MR_CIP_CIP_Add_Designation : System.Web.UI.Page
{
    string divcode = string.Empty;
    string sf_code = string.Empty;
    string id = string.Empty;
    string Desig_CIP_SName = string.Empty;
    string DesigCipName = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataSet dsDesigCip = null;
    int time;
    protected void Page_Load(object sender, EventArgs e)
    {
        Session["backurl"] = "CIP_Designation_List.aspx";
        divcode = Convert.ToString(Session["div_code"]);
       
        id = Request.QueryString["id"];
        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            menu1.FindControl("btnBack").Visible = true;

            if (id != "" && id != null)
            {
                CIP Cipdesig = new CIP();
                dsDesigCip = Cipdesig.getDesigCIP(divcode, id);
                if (dsDesigCip.Tables[0].Rows.Count > 0)
                {
                    txtDesig_CIP_SName.Text = dsDesigCip.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                    txtDesigCIPName.Text = dsDesigCip.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                    RdoType.SelectedValue= dsDesigCip.Tables[0].Rows[0].ItemArray.GetValue(2).ToString();
                }
            }
        }
        txtDesig_CIP_SName.Focus();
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
        CIP Cipdesig = new CIP();
        Desig_CIP_SName = txtDesig_CIP_SName.Text;
        DesigCipName = txtDesigCIPName.Text;
        string type = RdoType.SelectedValue;
        if (id == null)
        {
            // Add New Doctor Category

            int iReturn = Cipdesig.RecordAdd(divcode, Desig_CIP_SName, DesigCipName,type);

            if (iReturn > 0)
            {
                //menu1.Status = "Doctor Category Created Successfully ";
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Created Successfully');</script>");
                Resetall();
            }
            else if (iReturn == -2)
            {
                //menu1.Status = "Doctor Category already Exist!!";
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Name Already Exist');</script>");
                txtDesigCIPName.Focus();
            }
            else if (iReturn == -3)
            {
                //menu1.Status = "Doctor Category already Exist!!";
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
                txtDesig_CIP_SName.Focus();
            }
        }
        else
        {
            int DesigCIPCode = Convert.ToInt16(id);
            int iReturn = Cipdesig.RecordUpdatenew(DesigCIPCode, Desig_CIP_SName, DesigCipName, divcode,type);
            if (iReturn > 0)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');window.location='CIP_Designation_List.aspx';</script>");
            }
            else if (iReturn == -2)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Name Already Exist');</script>");
                txtDesigCIPName.Focus();
            }
            else if (iReturn == -3)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
            }
        }
    }
    private void Resetall()
    {
        txtDesig_CIP_SName.Text = "";
        txtDesigCIPName.Text = "";
    }
}