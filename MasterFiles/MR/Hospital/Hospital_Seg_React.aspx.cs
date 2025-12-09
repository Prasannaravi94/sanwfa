using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;

public partial class MasterFiles_MR_Hospital_Hospital_Seg_React : System.Web.UI.Page
{
#region "Declaration"
    DataSet dsHos_Seg = null;
    int Hos_Seg_Code = 0;
    string divcode = string.Empty;
    string Hos_Seg_SName = string.Empty;
    string Hos_Seg_Name = string.Empty;
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Convert.ToString(Session["div_code"]);
        Session["backurl"] = "Hosital_SegmentList.aspx";
        if (!Page.IsPostBack)
        {
            FillHos_Seg();
            menu1.Title = this.Page.Title;
           
        }
    }
    private void FillHos_Seg()
    {
        Master_Hospital dv = new Master_Hospital();
        dsHos_Seg = dv.getSeg_Re(divcode);
        if (dsHos_Seg.Tables[0].Rows.Count > 0)
        {
            grdHos_Seg.Visible = true;
            grdHos_Seg.DataSource = dsHos_Seg;
            grdHos_Seg.DataBind();
        }
        else
        {

            grdHos_Seg.DataSource = dsHos_Seg;
            grdHos_Seg.DataBind();
        }
    }
    protected void grdHos_Seg_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Reactivate")
        {
            Hos_Seg_Code = Convert.ToInt16(e.CommandArgument);

            //Deactivate
            Master_Hospital dv = new Master_Hospital();
            int iReturn = dv.SegReActivate(Hos_Seg_Code);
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
            FillHos_Seg();
        }
    }
    protected void grdHos_Seg_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        grdHos_Seg.PageIndex = e.NewPageIndex;
        FillHos_Seg();
    }
}