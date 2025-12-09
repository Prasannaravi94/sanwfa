using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;

public partial class MasterFiles_CIP_Department_List : System.Web.UI.Page
{

    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    string divcode = string.Empty;
    DataSet dscipdepart = null;
    string Depart_CIP_SName = string.Empty;
    string DepartCIPName = string.Empty;
    int id = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Convert.ToString(Session["div_code"]);
        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            menu1.FindControl("btnBack").Visible = false;
            FillDepartCiP();
        }
        
    }
    private void FillDepartCiP()
    {
        CIP lstcip = new CIP();
        dscipdepart = lstcip.getCipDepart(divcode);
        if (dscipdepart.Tables[0].Rows.Count > 0)
        {
            GrdCIPDepart.Visible = true;
            GrdCIPDepart.DataSource = dscipdepart;
            GrdCIPDepart.DataBind();
            foreach (GridViewRow row in GrdCIPDepart.Rows)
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
            GrdCIPDepart.DataSource = dscipdepart;
            GrdCIPDepart.DataBind();
        }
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
        dtGrid = Lstcip.getCIPDepartmentlist_DataTable(divcode);
        return dtGrid;
    }
    protected void GrdCIPDepart_sorting(object sender, GridViewSortEventArgs e)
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
        GrdCIPDepart.DataSource = dtGrid;
        GrdCIPDepart.DataBind();
       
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
    protected void GrdCIPDepart_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        //This will get invoke when the user clicks Cancel link from "Inline Edit" link
        GrdCIPDepart.EditIndex = -1;
        //Fill the State Grid
        FillDepartCiP();
    }
    protected void GrdCIPDepart_RowEditing(object sender, GridViewEditEventArgs e)
    {
        //This will get invoke when the user clicks "Inline Edit" link
        GrdCIPDepart.EditIndex = e.NewEditIndex;
        //Fill the State Grid
        FillDepartCiP();
        //Setting the focus to the textbox "Short Name"        
        TextBox ctrl = (TextBox)GrdCIPDepart.Rows[e.NewEditIndex].Cells[2].FindControl("txtDepart_CIP_SName");
        ctrl.Focus();
    }
    protected void GrdCIPDepart_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        Label lblid = (Label)GrdCIPDepart.Rows[e.RowIndex].Cells[1].FindControl("Cip_Department_Code");
        id = Convert.ToInt16(lblid.Text);

        // Delete Doctor Category
        CIP LstCip = new CIP();
        int iReturn = LstCip.RecordDelete_depart(id);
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
        FillDepartCiP();
    }
    protected void GrdCIPDepart_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Deactivate")
        {
            id = Convert.ToInt16(e.CommandArgument);

            //Deactivate
            CIP LstCip = new CIP();
            int iReturn = LstCip.DeActivate_Depart(id);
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
            FillDepartCiP();
        }

    }
    protected void GrdCIPDepart_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        GrdCIPDepart.EditIndex = -1;
        int iIndex = e.RowIndex;
        Update(iIndex);
        FillDepartCiP();
    }
    protected void GrdCIPDepart_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            e.Row.Attributes.Add("onmouseover", "this.className='highlight'");
            e.Row.Attributes.Add("onmouseout", "this.className='normal'");
        }
    }
    private void Update(int eIndex)
    {
        Label lblDepartcode = (Label)GrdCIPDepart.Rows[eIndex].Cells[1].FindControl("lblDepartcode");
        id = Convert.ToInt16(lblDepartcode.Text);
        TextBox txtDepart_CIP_SName = (TextBox)GrdCIPDepart.Rows[eIndex].Cells[2].FindControl("txtDepart_CIP_SName");
        Depart_CIP_SName = txtDepart_CIP_SName.Text;
        TextBox txtDepartCIPName = (TextBox)GrdCIPDepart.Rows[eIndex].Cells[3].FindControl("txtDepartCIPName");
        DepartCIPName = txtDepartCIPName.Text;

        // Update Doctor Category
        CIP LstCip = new CIP();
        int iReturn = LstCip.RecordUpdateDepart(id, Depart_CIP_SName, DepartCIPName, divcode);
        if (iReturn > 0)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');</script>");
        }
        else if (iReturn == -2)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Name Already Exist');</script>");
            txtDepartCIPName.Focus();
        }
        else if (iReturn == -3)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
            txtDepart_CIP_SName.Focus();
        }
    }

    protected void GrdCIPDepart_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GrdCIPDepart.PageIndex = e.NewPageIndex;
        FillDepartCiP();
    }
    protected void btnNew_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Session["backurl"] = "CIP_Department_List.aspx";
        Response.Redirect("CIP_Add_Department.aspx");
    }
    protected void btnBulk__edit_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Session["backurl"] = "CIP_Department_List.aspx";
        Response.Redirect("BulkEdit_CIP_Department.aspx");
    }
    protected void btnSnogen_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Session["backurl"] = "CIP_Department_List.aspx";
        Response.Redirect("CIP_Depart_SlNo_Gen.aspx");
    }
    protected void btnReactivate_Onclick(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Session["backurl"] = "CIP_Department_List.aspx";
        Response.Redirect("CIP_Depart_Reactivation.aspx");
    }
}