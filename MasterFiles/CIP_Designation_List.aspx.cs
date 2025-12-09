using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;


public partial class MasterFiles_CIP_Designation_List : System.Web.UI.Page
{

    string divcode = string.Empty;
   // string sf_code = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataSet dscipdesig=null;
    string Desig_CIP_SName = string.Empty;
    string DesigCIPName = string.Empty;
    int id = 0;
    int time;
    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Convert.ToString(Session["div_code"]);
       // sf_code = Convert.ToString(Session["sf_code"]);
        if (!Page.IsPostBack)
        {
            FillDesigCiP();
            btnNew.Focus();
            menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            menu1.FindControl("btnBack").Visible = false;
        }
        
    }
    private void FillDesigCiP()
    {
        CIP lstcip = new CIP();
        dscipdesig = lstcip.getCipDesig(divcode);
        if (dscipdesig.Tables[0].Rows.Count > 0)
        {
            GrdCIPDesig.Visible = true;
            GrdCIPDesig.DataSource = dscipdesig;
            GrdCIPDesig.DataBind();
            foreach (GridViewRow row in GrdCIPDesig.Rows)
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
            GrdCIPDesig.DataSource = dscipdesig;
            GrdCIPDesig.DataBind();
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
    public SortDirection dir
    {
        get
        {
            if (ViewState["dirState"] == null)
            {
                ViewState["dirState"] = SortDirection.Ascending;
            }
            return (SortDirection)ViewState["dirState"];
        }
        set
        {
            ViewState["dirState"] = value;
        }
    }
    private DataTable BindGridView()
    {
        DataTable dtGrid = new DataTable();
        CIP Lstcip = new CIP();
        dtGrid = Lstcip.getCIPDesignationlist_DataTable(divcode);
        return dtGrid;
    }
    protected void GrdCIPDesig_sorting(object sender, GridViewSortEventArgs e)
    {

        string sortingDirection = string.Empty;
        if (dir == SortDirection.Ascending)
        {
            dir = SortDirection.Descending;
            sortingDirection = "Desc";
        }
        else
        {
            dir = SortDirection.Ascending;
            sortingDirection = "Asc";
        }
        DataView sortedView = new DataView(BindGridView());
        sortedView.Sort = e.SortExpression + " " + sortingDirection;
        DataTable dtGrid = new DataTable();
        dtGrid = sortedView.ToTable();
        GrdCIPDesig.DataSource = dtGrid;
        GrdCIPDesig.DataBind();

        //foreach (GridViewRow row in GrdCIPDesig.Rows)
        //{
        //    LinkButton lnkdeact = (LinkButton)row.FindControl("lnkbutDeactivate");
        //    Label lblimg = (Label)row.FindControl("lblimg");
        //    if (Convert.ToInt32(dtGrid.Rows[row.RowIndex][4].ToString()) > 0)
        //    {
        //        lnkdeact.Visible = false;
        //        lblimg.Visible = true;
        //    }
        //}
    }
    protected void GrdCIPDesig_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        //This will get invoke when the user clicks Cancel link from "Inline Edit" link
        GrdCIPDesig.EditIndex = -1;
        //Fill the State Grid
        FillDesigCiP();
    }
    protected void GrdCIPDesig_RowEditing(object sender, GridViewEditEventArgs e)
    {
        //This will get invoke when the user clicks "Inline Edit" link
        GrdCIPDesig.EditIndex = e.NewEditIndex;
        //Fill the State Grid
        FillDesigCiP();
        //Setting the focus to the textbox "Short Name"        
        TextBox ctrl = (TextBox)GrdCIPDesig.Rows[e.NewEditIndex].Cells[2].FindControl("txtDesig_CIP_SName");
        ctrl.Focus();
    }
    protected void GrdCIPDesig_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        Label lblid = (Label)GrdCIPDesig.Rows[e.RowIndex].Cells[1].FindControl("lblid");
        id = Convert.ToInt16(lblid.Text);

        // Delete Doctor Category
        CIP LstCip = new CIP();
        int iReturn = LstCip.RecordDelete(id);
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
        FillDesigCiP();
    }
    protected void GrdCIPDesig_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Deactivate")
        {
            id = Convert.ToInt16(e.CommandArgument);

            //Deactivate
            CIP LstCip = new CIP();
            int iReturn = LstCip.DeActivate(id);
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
            FillDesigCiP();
        }
    }
    protected void GrdCIPDesig_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        GrdCIPDesig.EditIndex = -1;
        int iIndex = e.RowIndex;
        Update(iIndex);
        FillDesigCiP();
    }
    protected void GrdCIPDesig_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            e.Row.Attributes.Add("onmouseover", "this.className='highlight'");
            e.Row.Attributes.Add("onmouseout", "this.className='normal'");
        }
    }
    private void Update(int eIndex)
    {
        Label lblid = (Label)GrdCIPDesig.Rows[eIndex].Cells[1].FindControl("lblid");
        id = Convert.ToInt16(lblid.Text);
        TextBox txtDesig_CIP_SName = (TextBox)GrdCIPDesig.Rows[eIndex].Cells[2].FindControl("txtDesig_CIP_SName");
        Desig_CIP_SName = txtDesig_CIP_SName.Text;
        TextBox txtDesigCIPName = (TextBox)GrdCIPDesig.Rows[eIndex].Cells[3].FindControl("txtDesigCIPName");
        DesigCIPName = txtDesigCIPName.Text;
        
        // Update Doctor Category
        CIP LstCip = new CIP();
        int iReturn = LstCip.RecordUpdate(id, Desig_CIP_SName, DesigCIPName, divcode);
        if (iReturn > 0)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');</script>");
        }
        else if (iReturn == -2)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Name Already Exist');</script>");
            txtDesigCIPName.Focus();
        }
        else if (iReturn == -3)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
            txtDesig_CIP_SName.Focus();
        }
    }

    protected void GrdCIPDesig_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GrdCIPDesig.PageIndex = e.NewPageIndex;
        FillDesigCiP();
    }
    protected void btnNew_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Session["backurl"] = "CIP_Designation_List.aspx";
        Response.Redirect("CIP_Add_Designation.aspx");
    }
    protected void btnBulk__edit_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Session["backurl"] = "CIP_Designation_List.aspx";
        Response.Redirect("BulkEdit_CIP_Designation.aspx");
    }
    protected void btnSnogen_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Session["backurl"] = "CIP_Designation_List.aspx";
        Response.Redirect("CIP_Desig_SlNo_Gen.aspx");
    }
    protected void btnReactivate_Onclick(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Session["backurl"] = "CIP_Designation_List.aspx";
        Response.Redirect("CIP_Designation_React.aspx");
    }
}