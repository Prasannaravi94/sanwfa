using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;

public partial class MasterFiles_CIP_Depart_Reactivation : System.Web.UI.Page
{
    string divcode = string.Empty;
    DataSet dsCipdepart = null;
    int id = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Convert.ToString(Session["div_code"]);
        Session["backurl"] = "CIP_Department_List.aspx";
        if (!Page.IsPostBack)
        {
            FillCipDepart();
            menu1.Title = this.Page.Title;

        }
    }
    private void FillCipDepart()
    {
        CIP Lstcip = new CIP();
        dsCipdepart = Lstcip.getDepartCip_Re(divcode);
        if (dsCipdepart.Tables[0].Rows.Count > 0)
        {
            GrdCIP_Depart.Visible = true;
            GrdCIP_Depart.DataSource = dsCipdepart;
            GrdCIP_Depart.DataBind();
        }
        else
        {

            GrdCIP_Depart.DataSource = dsCipdepart;
            GrdCIP_Depart.DataBind();
        }
    }
    protected void GrdCIP_Depart_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Reactivate")
        {
            id = Convert.ToInt16(e.CommandArgument);

            //Deactivate
            CIP Lstcip = new CIP();
            int iReturn = Lstcip.ReActivateDepart(id);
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
            FillCipDepart();
        }
    }
    protected void GrdCIP_Depart_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GrdCIP_Depart.PageIndex = e.NewPageIndex;
        FillCipDepart();
    }
}