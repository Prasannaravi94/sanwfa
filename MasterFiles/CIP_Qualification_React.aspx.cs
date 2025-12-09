using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;


public partial class MasterFiles_CIP_Qualification_React : System.Web.UI.Page
{
    string divcode = string.Empty;
    DataSet dsCipqual = null;
    int id = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Convert.ToString(Session["div_code"]);

        Session["backurl"] = "CIP_Qualification_List.aspx";
        if (!Page.IsPostBack)
        {
            FillCipQual();
            menu1.Title = this.Page.Title;

        }
    }
    private void FillCipQual()
    {
        CIP Lstcip = new CIP();
        dsCipqual= Lstcip.getQualCip_Re(divcode);
        if (dsCipqual.Tables[0].Rows.Count > 0)
        {
            GrdCIP_Qual.Visible = true;
            GrdCIP_Qual.DataSource = dsCipqual;
            GrdCIP_Qual.DataBind();
        }
        else
        {

            GrdCIP_Qual.DataSource = dsCipqual;
            GrdCIP_Qual.DataBind();
        }
    }
    protected void GrdCIP_Qual_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Reactivate")
        {
            id = Convert.ToInt16(e.CommandArgument);

            //Deactivate
            CIP Lstcip = new CIP();
            int iReturn = Lstcip.ReActivateQual(id);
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
            FillCipQual();
        }
    }
    protected void grdDocCat_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GrdCIP_Qual.PageIndex = e.NewPageIndex;
        FillCipQual();
    }
}