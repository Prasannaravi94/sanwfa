using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;

public partial class MasterFiles_MR_Hospital_Hospital_Surg_React : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsHos_Surg = null;
    int Hos_Surg_Code = 0;
    string divcode = string.Empty;
    string Hos_Surg_SName = string.Empty;
    string Hos_Surg_Name = string.Empty;
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Convert.ToString(Session["div_code"]);
        Session["backurl"] = "Hospital_SurgeriesList.aspx";
        if (!Page.IsPostBack)
        {
            FillHos_Surg();
            menu1.Title = this.Page.Title;

        }
    }
    private void FillHos_Surg()
    {
        Master_Hospital dv = new Master_Hospital();
        dsHos_Surg = dv.getSurg_Re(divcode);
        if (dsHos_Surg.Tables[0].Rows.Count > 0)
        {
            grdHos_Surg.Visible = true;
            grdHos_Surg.DataSource = dsHos_Surg;
            grdHos_Surg.DataBind();
        }
        else
        {

            grdHos_Surg.DataSource = dsHos_Surg;
            grdHos_Surg.DataBind();
        }
    }
    protected void grdHos_Surg_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Reactivate")
        {
            Hos_Surg_Code = Convert.ToInt16(e.CommandArgument);

            //Deactivate
            Master_Hospital dv = new Master_Hospital();
            int iReturn = dv.SurgReActivate(Hos_Surg_Code);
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
            FillHos_Surg();
        }
    }
    protected void grdHos_Surg_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        grdHos_Surg.PageIndex = e.NewPageIndex;
        FillHos_Surg();
    }
}