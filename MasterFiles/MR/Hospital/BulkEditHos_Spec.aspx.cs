using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
public partial class MasterFiles_MR_Hospital_BulkEditHos_Spec : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsDocCat = null;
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
            Session["backurl"] = "Hospital_SpecialityList.aspx";
            menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            FillDocCat();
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
    private void FillDocCat()
    {
        Master_Hospital dv = new Master_Hospital();
        dsDocCat = dv.getHos_SpecList(div_code);
        if (dsDocCat.Tables[0].Rows.Count > 0)
        {
            grdHos_Spec.Visible = true;
            grdHos_Spec.DataSource = dsDocCat;
            grdHos_Spec.DataBind();
        }
        else
        {
            btnSubmit.Visible = false;
            grdHos_Spec.DataSource = dsDocCat;
            grdHos_Spec.DataBind();
        }
    }


    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        string Hos_Spec_code = string.Empty;
        string Hos_Spec_sname = string.Empty;
        string Hos_Spec_name = string.Empty;
        Master_Hospital dh = new Master_Hospital();
        int iReturn = -1;
        bool err = false;
        foreach (GridViewRow gridRow in grdHos_Spec.Rows)
        {
            Label lblHos_Spec_Code = (Label)gridRow.Cells[1].FindControl("lblHos_Spec_Code");
            Hos_Spec_code = lblHos_Spec_Code.Text.ToString();
            TextBox txtHos_Spec_SName = (TextBox)gridRow.Cells[1].FindControl("txtHos_Spec_SName");
            Hos_Spec_sname = txtHos_Spec_SName.Text.ToString();
            TextBox txtHos_Spec_Name = (TextBox)gridRow.Cells[1].FindControl("txtHos_Spec_Name");
            Hos_Spec_name = txtHos_Spec_Name.Text.ToString();

            iReturn = dh.Hos_Spec_RecordUpdate(Convert.ToInt16(Hos_Spec_code), Hos_Spec_sname, Hos_Spec_name, div_code);

            if (iReturn > 0)
                err = false;

            if ((iReturn == -2))
            {
                txtHos_Spec_Name.Focus();
                err = true;
                break;
            }
            if ((iReturn == -3))
            {
                txtHos_Spec_SName.Focus();
                err = true;
                break;
            }
        }

        if (err == false)
        {
            // menu1.Status = "Doctor Category(s) have been updated Successfully";
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');window.location='Hospital_SpecialityList.aspx';</script>");
        }
        else if (err == true)
        {
            if (iReturn == -2)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Category Name Already Exist');</script>");

            }
            else if (iReturn == -3)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
            }
        }
    }
}