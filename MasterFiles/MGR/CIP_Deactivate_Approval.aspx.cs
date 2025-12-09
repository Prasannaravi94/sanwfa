using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;

public partial class MasterFiles_MGR_CIP_Deactivate_Approval : System.Web.UI.Page
{

    string div_code = string.Empty;
    string sfCode = string.Empty;
    string sQryStr = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    DataSet dsCip = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sfCode = Session["sf_code"].ToString();
        sQryStr = Request.QueryString["sfcode"].ToString();
        // MR_Code = sQryStr.Substring(0, sQryStr.IndexOf('-'));
        if (!Page.IsPostBack)
        {
            Session["backurl"] = "CIP_Deactivate_Approval.aspx";
            //  menu1.Title = this.Page.Title;          
            FillCIP();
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
    private void FillCIP()
    {
        
        CIP LstCip = new CIP();
        dsCip = LstCip.getCip_React_approve(sQryStr);

        if (dsCip.Tables[0].Rows.Count > 0)
        {
            btnApprove.Visible = true;
            btnReject.Visible = true;
            grdCip.Visible = true;
            grdCip.DataSource = dsCip;
            grdCip.DataBind();
        }
        else
        {
            btnApprove.Visible = false;
            btnReject.Visible = false;
            grdCip.DataSource = dsCip;
            grdCip.DataBind();
        }
    }
    protected void grdCip_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.Header)
        {
            Territory terr = new Territory();
            DataSet dsTerritory = new DataSet();
            dsTerritory = terr.getWorkAreaName(div_code);
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                e.Row.Cells[9].Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
            }
        }
    }
    protected void grdCip_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            e.Row.Attributes.Add("onmouseover", "this.ClassName='highlight'");
            e.Row.Attributes.Add("onmouseout", "this.ClassName='Normal'");
        }
    }

    protected void btnApprove_Click(object sender, EventArgs e)
    {
        int iReturn = -1;
        foreach (GridViewRow gridRow in grdCip.Rows)
        {
            CheckBox chkDR = (CheckBox)gridRow.Cells[0].FindControl("chkCipDR");
            bool bCheck = chkDR.Checked;
            Label lblCip = (Label)gridRow.Cells[2].FindControl("lblid");
            string id = lblCip.Text.ToString();

            if ((bCheck == true))
            {
                // De-Activate CIP
                CIP Lstcip = new CIP();
                iReturn = Lstcip.ApproveCIP(sQryStr, id, 1, 3, Session["sf_name"].ToString());
            }
            else
            {
                //menu1.Status = "Enter all the values!!";
            }
        }

        if (iReturn != -1)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Approved Successfully');</script>");
            FillCIP();
        }



    }
    protected void btnReject_Click(object sender, EventArgs e)
    {
        int iReturn = -1;
        foreach (GridViewRow gridRow in grdCip.Rows)
        {
            CheckBox chkDR = (CheckBox)gridRow.Cells[0].FindControl("chkCipDR");
            bool bCheck = chkDR.Checked;
            Label lblCip = (Label)gridRow.Cells[2].FindControl("lblid");
            string id = lblCip.Text.ToString();

            if ((bCheck == true))
            {
                // De-Activate CIP 
                CIP LstCip = new CIP();
                iReturn = LstCip.RejectCIP(sQryStr, id, 0, 3, Session["sf_name"].ToString());
            }
            else
            {
                //menu1.Status = "Enter all the values!!";
            }
        }

        if (iReturn != -1)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Rejected Successfully');</script>");
            FillCIP();
        }

    }
    protected void btnBack_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Response.Redirect("MGR_Index.aspx");
    }
}