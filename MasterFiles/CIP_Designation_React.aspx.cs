using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;

public partial class MasterFiles_CIP_Designation_React : System.Web.UI.Page
{

    string divcode = string.Empty;
    DataSet dsCipdesig = null;
    int id = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Convert.ToString(Session["div_code"]);
        Session["backurl"] = "CIP_Designation_List.aspx";
        if (!Page.IsPostBack)
        {
            FillCipDesig();
            menu1.Title = this.Page.Title;

        }
    }
    private void FillCipDesig()
    {
        CIP Lstcip = new CIP();
        dsCipdesig = Lstcip.getDesigCip_Re(divcode);
        if (dsCipdesig.Tables[0].Rows.Count > 0)
        {
            GrdCIP_Desig.Visible = true;
            GrdCIP_Desig.DataSource = dsCipdesig;
            GrdCIP_Desig.DataBind();
        }
        else
        {

            GrdCIP_Desig.DataSource = dsCipdesig;
            GrdCIP_Desig.DataBind();
        }
    }
    protected void GrdCIPDesig_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Reactivate")
        {
            id = Convert.ToInt16(e.CommandArgument);

            //Deactivate
            CIP Lstcip = new CIP();
            int iReturn = Lstcip.ReActivateDesig(id);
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
            FillCipDesig();
        }
    }
    protected void grdDocCat_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GrdCIP_Desig.PageIndex = e.NewPageIndex;
        FillCipDesig();
    }
}