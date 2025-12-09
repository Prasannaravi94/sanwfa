using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;

public partial class MasterFiles_MR_Hospital_Hospital_Transfer : System.Web.UI.Page
{
    string div_code = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataSet dshosfrom = new DataSet();
    DataSet dshosto = new DataSet();
    DataSet dsLstdrHos = new DataSet();
    DataSet dsCipHos = new DataSet();
    int time = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();

        if (!Page.IsPostBack)
        {
            ddlTrans_From.Focus();
           
            menu1.Title = this.Page.Title;
            FillTransfer_From();
            FillTransfer_To();
            Session["backurl"] = "HospitalList.aspx";
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
        }
    }
    private void FillTransfer_From()
    {
        Hospital hos = new Hospital();
        dshosfrom = hos.getHos_transfrom(div_code);
        if (dshosfrom.Tables[0].Rows.Count > 0)
        {
            ddlTrans_From.DataTextField = "Hospital_Name";
            ddlTrans_From.DataValueField = "Hospital_code";
            ddlTrans_From.DataSource = dshosfrom;
            ddlTrans_From.DataBind();
        }
    }
    private void FillTransfer_To()
    {
        Hospital hos = new Hospital();
        dshosto = hos.getHos_transto(div_code, ddlTrans_From.SelectedValue);
        if (dshosto.Tables[0].Rows.Count > 0)
        {
            ddlTrans_To.DataTextField = "Hospital_Name";
            ddlTrans_To.DataValueField = "Hospital_code";
            ddlTrans_To.DataSource = dshosto;
            ddlTrans_To.DataBind();
        }
    }
    protected void ddlTrans_From_SelectedIndexChanged(object sender, EventArgs e)
    {
        FillTransfer_To();
    }

    protected void btnTransfer_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        
        Hospital hos = new Hospital();
        dsLstdrHos = hos.getDocHos_count(ddlTrans_From.SelectedValue);
        dsCipHos = hos.getCipHos_Count(ddlTrans_From.SelectedValue);

        if (dsLstdrHos.Tables[0].Rows.Count > 0 || dsCipHos.Tables[0].Rows.Count > 0)
        {
            pnlCount.Visible = true;
           
            lblDrcount.Text = dsLstdrHos.Tables[0].Rows[0][0].ToString();
            lblcipcnt.Text = dsCipHos.Tables[0].Rows[0][0].ToString();

        }
    }
    protected void btnConfirm_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        int iReturn = -1;
        if (txtconformmessageValue.Value == "Yes")
        {

            Hospital hos = new Hospital();
            iReturn = hos.Update_Dr_Cip(ddlTrans_From.SelectedValue, ddlTrans_To.SelectedValue, ddlTrans_From.SelectedItem.Text, ddlTrans_To.SelectedItem.Text, "1");
            if (iReturn > 0)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Transfered Successfully');</script>");
                pnlCount.Visible = false;
                ddlTrans_From.SelectedIndex = -1;
                ddlTrans_To.SelectedIndex = -1;
            }
            FillTransfer_From();
            FillTransfer_To();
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
}