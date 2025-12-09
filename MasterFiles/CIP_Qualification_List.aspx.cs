using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;


public partial class MasterFiles_CIP_Qualification_List : System.Web.UI.Page
{

    DateTime ServerStartTime;
    DateTime ServerEndTime;
    string divcode = string.Empty;
    int time;
    int id = 0;
    DataSet dscipqual = null;
    string Qual_CIP_SName = string.Empty;
    string QualCIPName = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Convert.ToString(Session["div_code"]);
        // sf_code = Convert.ToString(Session["sf_code"]);
        if (!Page.IsPostBack)
        {
            FillQualCiP();
            btnNew.Focus();
            menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            menu1.FindControl("btnBack").Visible = false;
        }
    }
    private void FillQualCiP()
    {
        CIP lstcip = new CIP();
        dscipqual = lstcip.getCipQual(divcode);
        if (dscipqual.Tables[0].Rows.Count > 0)
        {
            GrdCIPQual.Visible = true;
            GrdCIPQual.DataSource = dscipqual;
            GrdCIPQual.DataBind();

            foreach (GridViewRow row in GrdCIPQual.Rows)
            {
                LinkButton lnkdeact = (LinkButton)row.FindControl("lnkbutDeactivate");
                Label lblimg = (Label)row.FindControl("lblimg");
                Label lblCount = (Label)row.FindControl("lblCount");

                if (lblCount.Text != "0")
                {
                    lnkdeact.Visible = false;
                    lblimg.Visible = true;
                }
            }
        }
        else
        {
            GrdCIPQual.DataSource = dscipqual;
            GrdCIPQual.DataBind();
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
    protected void GrdCIPQual_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        //This will get invoke when the user clicks Cancel link from "Inline Edit" link
        GrdCIPQual.EditIndex = -1;
        //Fill the State Grid
        FillQualCiP();
    }
    protected void GrdCIPQual_RowEditing(object sender, GridViewEditEventArgs e)
    {
        //This will get invoke when the user clicks "Inline Edit" link
        GrdCIPQual.EditIndex = e.NewEditIndex;
        //Fill the State Grid
        FillQualCiP();
        //Setting the focus to the textbox "Short Name"        
        TextBox ctrl = (TextBox)GrdCIPQual.Rows[e.NewEditIndex].Cells[2].FindControl("txtQual_CIP_SName");
        ctrl.Focus();
    }
    protected void GrdCIPQual_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        Label lblid = (Label)GrdCIPQual.Rows[e.RowIndex].Cells[1].FindControl("lblid");
        id = Convert.ToInt16(lblid.Text);

        // Delete Doctor Category
        CIP LstCip = new CIP();
        int iReturn = LstCip.RecordDeleteQual(id);
        if (iReturn > 0)
        {
            // menu1.Status = "Doctor Category Deleted Successfully ";
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Deleted Successfully');</script>");
        }
        else if (iReturn == -2)
        {
            //menu1.Status = "Doctor Category cant be deleted";
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Unable to Delete');</script>");
        }
        FillQualCiP();
    }
    protected void GrdCIPQual_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Deactivate")
        {
            id = Convert.ToInt16(e.CommandArgument);

            //Deactivate
            CIP LstCip = new CIP();
            int iReturn = LstCip.DeActivateQual(id);
            if (iReturn > 0)
            {
                //menu1.Status = "Doctor Category has been Deactivated Successfully";
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Deactivated Successfully');</script>");
            }
            else
            {
                // menu1.Status = "Unable to Deactivate";
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Unable to Deactivate');</script>");
            }
            FillQualCiP();
        }
    }
    protected void GrdCIPQual_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        GrdCIPQual.EditIndex = -1;
        int iIndex = e.RowIndex;
        Update(iIndex);
        FillQualCiP();
    }
    protected void GrdCIPQual_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            e.Row.Attributes.Add("onmouseover", "this.className='highlight'");
            e.Row.Attributes.Add("onmouseout", "this.className='normal'");
        }
    }
    private void Update(int eIndex)
    {
        Label lblid = (Label)GrdCIPQual.Rows[eIndex].Cells[1].FindControl("lblid");
        id = Convert.ToInt16(lblid.Text);
        TextBox txtQual_CIP_SName = (TextBox)GrdCIPQual.Rows[eIndex].Cells[2].FindControl("txtQual_CIP_SName");
        Qual_CIP_SName = txtQual_CIP_SName.Text;
        TextBox txtQualCIPName = (TextBox)GrdCIPQual.Rows[eIndex].Cells[3].FindControl("txtQualCIPName");
        QualCIPName = txtQualCIPName.Text;

        // Update Doctor Category
        CIP LstCip = new CIP();
        int iReturn = LstCip.RecordUpdateQual1(id, Qual_CIP_SName, QualCIPName, divcode);
        if (iReturn > 0)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');</script>");
        }
        else if (iReturn == -2)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Name Already Exist');</script>");
            txtQualCIPName.Focus();
        }
        else if (iReturn == -3)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
            txtQual_CIP_SName.Focus();
        }
    }

    protected void GrdCIPQual_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GrdCIPQual.PageIndex = e.NewPageIndex;
        FillQualCiP();
    }
    protected void btnNew_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Session["backurl"] = "CIP_Qualification_List.aspx";
        Response.Redirect("CIP_Add_Qualification.aspx");
    }
    protected void btnBulk__edit_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Session["backurl"] = "CIP_Qualification_List.aspx";
        Response.Redirect("BulkEdit_CIP_Qualification.aspx");
    }
    protected void btnSnogen_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Session["backurl"] = "CIP_Qualification_List.aspx";
        Response.Redirect("CIP_Qual_SlNo_Gen.aspx");
    }
    protected void btnReactivate_Onclick(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Session["backurl"] = "CIP_Qualification_List.aspx";
        Response.Redirect("CIP_Qualification_React.aspx");
    }
}