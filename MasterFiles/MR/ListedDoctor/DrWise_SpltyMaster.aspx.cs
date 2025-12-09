using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;

public partial class MasterFiles_MR_ListedDoctor_DrWise_SpltyMaster : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsHos_Spec = null;
    string divcode = string.Empty;
    string Spec_SName = string.Empty;
    string Spec_Name = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        Session["backurl"] = "DrWise_CoordinatorList.aspx";
        divcode = Convert.ToString(Session["div_code"]);

        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            menu1.FindControl("btnBack").Visible = true;
        }
        txtSpec_SName.Focus();
    }
  

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        ListedDR dh = new ListedDR();
        Spec_SName = txtSpec_SName.Text;
        Spec_Name = txtSpec_Name.Text;

        int iReturn = dh.DrSepc_RecordAdd(divcode, Spec_SName, Spec_Name);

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
            txtSpec_Name.Focus();
        }
        else if (iReturn == -3)
        {
            //menu1.Status = "Doctor Category already Exist!!";
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Name Already Exist');</script>");
            txtSpec_Name.Focus();
        }

    }
    private void Resetall()
    {
        txtSpec_SName.Text = "";
        txtSpec_Name.Text = "";
    }
}