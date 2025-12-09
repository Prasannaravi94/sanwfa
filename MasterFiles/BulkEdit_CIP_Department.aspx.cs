using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;


public partial class MasterFiles_BulkEdit_CIP_Department : System.Web.UI.Page
{
    string div_code = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;

    DataSet dsDepartCIP = null;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        if (!Page.IsPostBack)
        {
            Session["backurl"] = "CIP_Department_List.aspx";
            menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            FillDepartCIP();
        }
    }
    private void FillDepartCIP()
    {
        CIP LstCIP = new CIP();
        dsDepartCIP = LstCIP.getCipDepart(div_code);
        if (dsDepartCIP.Tables[0].Rows.Count > 0)
        {
            GrdCIPDepart.Visible = true;
            GrdCIPDepart.DataSource = dsDepartCIP;
            GrdCIPDepart.DataBind();
        }
        else
        {
            btnSubmit.Visible = false;
            GrdCIPDepart.DataSource = dsDepartCIP;
            GrdCIPDepart.DataBind();
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        string depart_cip_code = string.Empty;
        string depart_Cip_sname = string.Empty;
        string depart_cip_name = string.Empty;

        CIP Lstcip = new CIP();
        int iReturn = -1;
        bool err = false;
        foreach (GridViewRow gridRow in GrdCIPDepart.Rows)
        {
            Label lblDepartcode = (Label)gridRow.Cells[1].FindControl("lblDepartcode");
            depart_cip_code = lblDepartcode.Text.ToString();
            TextBox txtDepart_CIP_SName = (TextBox)gridRow.Cells[1].FindControl("txtDepart_CIP_SName");
            depart_Cip_sname = txtDepart_CIP_SName.Text.ToString();
            TextBox txtDepartCIPName = (TextBox)gridRow.Cells[1].FindControl("txtDepartCIPName");
            depart_cip_name = txtDepartCIPName.Text.ToString();


            iReturn = Lstcip.RecordUpdateDepart(Convert.ToInt16(depart_cip_code), depart_Cip_sname, depart_cip_name, div_code);

            if (iReturn > 0)

                err = false;



            if ((iReturn == -2))
            {
                txtDepartCIPName.Focus();
                err = true;

                break;
            }
            if ((iReturn == -3))
            {
                txtDepart_CIP_SName.Focus();
                err = true;

                break;
            }
        }
        if (err == false)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');window.location='CIP_Department_List.aspx';</script>");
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