using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;

public partial class MasterFiles_BulkEdit_CIP_Qualification : System.Web.UI.Page
{
    string div_code = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataSet dsQualCIP = null;
    int time;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        //sf_code = Session["sf_code"].ToString();
        if (!Page.IsPostBack)
        {
            Session["backurl"] = "CIP_Qualification_List.aspx";
            menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            FillDesigCIP();
        }
    }
    private void FillDesigCIP()
    {
        CIP LstCIP = new CIP();
        dsQualCIP = LstCIP.getCipQual(div_code);
        if (dsQualCIP.Tables[0].Rows.Count > 0)
        {
            GrdCIPQual.Visible = true;
            GrdCIPQual.DataSource = dsQualCIP;
            GrdCIPQual.DataBind();
        }
        else
        {
            btnSubmit.Visible = false;
            GrdCIPQual.DataSource = dsQualCIP;
            GrdCIPQual.DataBind();
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        string Qual_cip_code = string.Empty;
        string Qual_Cip_sname = string.Empty;
        string Qual_cip_name = string.Empty;

        CIP Lstcip = new CIP();
        int iReturn = -1;
        bool err = false;
        foreach (GridViewRow gridRow in GrdCIPQual.Rows)
        {
            Label lblqualCIPCode = (Label)gridRow.Cells[1].FindControl("lblid");
            Qual_cip_code = lblqualCIPCode.Text.ToString();
            TextBox txtQual_CIP_SName = (TextBox)gridRow.Cells[1].FindControl("txtQual_CIP_SName");
            Qual_Cip_sname = txtQual_CIP_SName.Text.ToString();
            TextBox txtQualCIPName = (TextBox)gridRow.Cells[1].FindControl("txtQualCIPName");
            Qual_cip_name = txtQualCIPName.Text.ToString();


            iReturn = Lstcip.RecordUpdateQual(Convert.ToInt16(Qual_cip_code), Qual_Cip_sname, Qual_cip_name, div_code);

            if (iReturn > 0)

                err = false;



            if ((iReturn == -2))
            {
                txtQualCIPName.Focus();
                err = true;

                break;
            }
            if ((iReturn == -3))
            {
                txtQual_CIP_SName.Focus();
                err = true;

                break;
            }
        }
        if (err == false)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');window.location='CIP_Qualification_List.aspx';</script>");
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