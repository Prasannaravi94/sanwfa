using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;


public partial class MasterFiles_CIP_Add_Department : System.Web.UI.Page
{
    string divcode = string.Empty;
    string Cip_Department_Code = string.Empty;
    string Depart_CIP_SName = string.Empty;
    string DepartCipName = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataSet dsDepartCip = null;
    int time;
    protected void Page_Load(object sender, EventArgs e)
    {
        Session["backurl"] = "CIP_Department_List.aspx";
        divcode = Convert.ToString(Session["div_code"]);

        Cip_Department_Code = Request.QueryString["Cip_Department_Code"];
        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            menu1.FindControl("btnBack").Visible = true;

            if (Cip_Department_Code != "" && Cip_Department_Code != null)
            {
                CIP Cipdesig = new CIP();
                dsDepartCip = Cipdesig.getDepartCIP(divcode, Cip_Department_Code);
                if (dsDepartCip.Tables[0].Rows.Count > 0)
                {
                    txtDepart_CIP_SName.Text = dsDepartCip.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                    txtDepartCIPName.Text = dsDepartCip.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                    RdoType.SelectedValue= dsDepartCip.Tables[0].Rows[0].ItemArray.GetValue(2).ToString();
                }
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
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        CIP Cipdesig = new CIP();
        Depart_CIP_SName = txtDepart_CIP_SName.Text;
        DepartCipName = txtDepartCIPName.Text;
        string type= RdoType.SelectedValue;
        if (Cip_Department_Code == null)
        {
            // Add New Doctor Category

            int iReturn = Cipdesig.RecordAddDepart(divcode, Depart_CIP_SName, DepartCipName, type);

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
                txtDepartCIPName.Focus();
            }
            else if (iReturn == -3)
            {
                //menu1.Status = "Doctor Category already Exist!!";
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
                txtDepart_CIP_SName.Focus();
            }
        }
        else
        {
            int DesigCIPCode = Convert.ToInt16(Cip_Department_Code);
            int iReturn = Cipdesig.RecordUpdateDepartnew(DesigCIPCode, Depart_CIP_SName, DepartCipName, divcode,type);
            if (iReturn > 0)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');window.location='CIP_Department_List.aspx';</script>");
            }
            else if (iReturn == -2)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Name Already Exist');</script>");
                txtDepartCIPName.Focus();
            }
            else if (iReturn == -3)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
            }
        }
    }
    private void Resetall()
    {
        txtDepart_CIP_SName.Text = "";
        txtDepartCIPName.Text = "";
    }
}