using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;

public partial class MasterFiles_MR_Hospital_Hospital_Spec_React : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsHos_Spec = null;
    int Hos_Spec_Code = 0;
    string divcode = string.Empty;
    string Hos_Spec_SName = string.Empty;
    string Hos_Spec_Name = string.Empty;
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Convert.ToString(Session["div_code"]);
        Session["backurl"] = "Hospital_SpecialityList.aspx";
        if (!Page.IsPostBack)
        {
            FillHos_Spec();
            menu1.Title = this.Page.Title;

        }
    }
    private void FillHos_Spec()
    {
        Master_Hospital dv = new Master_Hospital();
        dsHos_Spec = dv.getSpec_Re(divcode);
        if (dsHos_Spec.Tables[0].Rows.Count > 0)
        {
            grdHos_Spec.Visible = true;
            grdHos_Spec.DataSource = dsHos_Spec;
            grdHos_Spec.DataBind();
        }
        else
        {

            grdHos_Spec.DataSource = dsHos_Spec;
            grdHos_Spec.DataBind();
        }
    }
    protected void grdHos_Spec_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Reactivate")
        {
            Hos_Spec_Code = Convert.ToInt16(e.CommandArgument);

            //Deactivate
            Master_Hospital dv = new Master_Hospital();
            int iReturn = dv.SpecReActivate(Hos_Spec_Code);
            if (iReturn > 0)
            {
                //menu1.Status = "Doctor Category has been Reactivated Successfully";
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Reactivated Successfully');</script>");
            }
            else
            {
                // menu1.Status = "Unable to Reactivate";
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Unable to Reactivate');</script>");
            }
            FillHos_Spec();
        }
    }
    protected void grdHos_Spec_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        grdHos_Spec.PageIndex = e.NewPageIndex;
        FillHos_Spec();
    }
}