using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;


public partial class MasterFiles_BulkEdit_CIP_Designation : System.Web.UI.Page
{
    string div_code = string.Empty;
    string sf_code = string.Empty;
    DataSet dsDesigCIP = null;
    int i;
    int iReturn = -1;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sf_code = Session["sf_code"].ToString();
        if (!Page.IsPostBack)
        {
            Session["backurl"] = "CIP_Designation_List.aspx";
            menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            FillDesigCIP();
        }

    }
    private void FillDesigCIP()
    {
        CIP LstCIP = new CIP();
        dsDesigCIP = LstCIP.getCipDesig(div_code);
        if (dsDesigCIP.Tables[0].Rows.Count > 0)
        {
            GrdCIPDesig.Visible = true;
            GrdCIPDesig.DataSource = dsDesigCIP;
            GrdCIPDesig.DataBind();
        }
        else
        {
            btnSubmit.Visible = false;
            GrdCIPDesig.DataSource = dsDesigCIP;
            GrdCIPDesig.DataBind();
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        string desig_cip_code = string.Empty;
        string desig_Cip_sname = string.Empty;
        string desig_cip_name = string.Empty;
        
        CIP Lstcip = new CIP();
        int iReturn = -1;
        bool err = false;
        foreach (GridViewRow gridRow in GrdCIPDesig.Rows)
        {
            Label lblDesigCIPCode = (Label)gridRow.Cells[1].FindControl("lblid");
            desig_cip_code = lblDesigCIPCode.Text.ToString();
            TextBox txtDesig_CIP_SName = (TextBox)gridRow.Cells[1].FindControl("txtDesig_CIP_SName");
            desig_Cip_sname = txtDesig_CIP_SName.Text.ToString();
            TextBox txtDesigCIPName = (TextBox)gridRow.Cells[1].FindControl("txtDesigCIPName");
            desig_cip_name = txtDesigCIPName.Text.ToString();


            iReturn = Lstcip.RecordUpdate(Convert.ToInt16(desig_cip_code), desig_Cip_sname, desig_cip_name, div_code);

            if (iReturn > 0)
           
                err = false;
               
           

             if ((iReturn == -2))
            {
                txtDesigCIPName.Focus();
                err = true;
               
                break;
            }
             if ((iReturn == -3))
            {
                txtDesig_CIP_SName.Focus();
                err = true;
              
                break;
            }
        }
        if(err==false)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');window.location='CIP_Designation_List.aspx';</script>");
        }
        else if (err == true)
        {
            if (iReturn == -2)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Class Name Already Exist');</script>");
            }
            else if (iReturn == -3)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
            }
        }
    }
       
}
