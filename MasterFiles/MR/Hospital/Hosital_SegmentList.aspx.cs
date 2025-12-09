using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;
using System.Globalization;

public partial class MasterFiles_MR_Hospital_Hospital_SegmentList : System.Web.UI.Page
{

    #region "Declaration"
    DataSet dsHos_Seg = null;
    DataSet dsTerritory = null;
    DataSet dsDoc = null;
    int Hos_Seg_Code = 0;
    string divcode = string.Empty;
    string Hos_Seg_SName = string.Empty;
    string Hos_Seg_Name = string.Empty;
    string sf_Code = string.Empty;
    string sf_type = string.Empty;
    string mode = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Convert.ToString(Session["div_code"]);
        sf_type = Session["sf_type"].ToString();

        if (Session["sf_Code"] != null && Session["sf_Code"].ToString() != "")
        {
            sf_Code = Session["sf_Code"].ToString();
        }
        if (Session["sf_type"].ToString() == "1")
        {
            sf_Code = Session["sf_code"].ToString();
        }
        if (!Page.IsPostBack)
        {
            FillHos_Seg();
            btnNew.Focus();
            menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            menu1.FindControl("btnBack").Visible = false;

          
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


    private void FillHos_Seg()
    {
        Master_Hospital dh = new Master_Hospital();
        dsHos_Seg = dh.getHos_SegList(divcode);
        if (dsHos_Seg.Tables[0].Rows.Count > 0)
        {
            grdHos_Seg.Visible = true;
            grdHos_Seg.DataSource = dsHos_Seg;
            grdHos_Seg.DataBind();
            foreach (GridViewRow row in grdHos_Seg.Rows)
            {
                LinkButton lnkdeact = (LinkButton)row.FindControl("lnkbutDeactivate");
                Label lblimg = (Label)row.FindControl("lblimg");

                if (dsHos_Seg.Tables[0].Rows[row.DataItemIndex].ItemArray[3].ToString() == "0")
                {
                    grdHos_Seg.Rows[row.RowIndex].Cells[6].Enabled = true;
                    lnkdeact.Visible = true;
                    lblimg.Visible = false;
                }
                else
                {
                    grdHos_Seg.Rows[row.RowIndex].Cells[6].Enabled = false;
                    lnkdeact.Visible = false;
                    lblimg.Visible = true;
                }
            }
        }
        else
        {
            grdHos_Seg.DataSource = dsHos_Seg;
            grdHos_Seg.DataBind();
        }
    }
    // Sorting 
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

    protected void btnClear_Click(object sender, EventArgs e)
    {
        Response.Redirect(Request.Url.AbsoluteUri);
    }
   
    private DataTable BindGridView()
    {
        DataTable dtGrid = new DataTable();
        Doctor dv = new Doctor();
        dtGrid = dv.getDoctorCategorylist_DataTable(divcode);
        return dtGrid;
    }
    protected void grdHos_Seg_Sorting(object sender, GridViewSortEventArgs e)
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
        grdHos_Seg.DataSource = dtGrid;
        grdHos_Seg.DataBind();

        foreach (GridViewRow row in grdHos_Seg.Rows)
        {
            LinkButton lnkdeact = (LinkButton)row.FindControl("lnkbutDeactivate");
            Label lblimg = (Label)row.FindControl("lblimg");
            if (Convert.ToInt32(dtGrid.Rows[row.RowIndex][4].ToString()) > 0)
            {
                lnkdeact.Visible = false;
                lblimg.Visible = true;
            }
        }
    }
    protected void btnNew_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Session["backurl"] = "Hospital_SegmentList.aspx";
        Response.Redirect("Hospital_SegmentCreation.aspx");
    }

    protected void grdHos_Seg_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        //This will get invoke when the user clicks Cancel link from "Inline Edit" link
        grdHos_Seg.EditIndex = -1;
        //Fill the State Grid
        FillHos_Seg();
    }

    protected void grdHos_Seg_RowEditing(object sender, GridViewEditEventArgs e)
    {
        //This will get invoke when the user clicks "Inline Edit" link
        grdHos_Seg.EditIndex = e.NewEditIndex;
        //Fill the State Grid
        FillHos_Seg();
        //Setting the focus to the textbox "Short Name"        
        TextBox ctrl = (TextBox)grdHos_Seg.Rows[e.NewEditIndex].Cells[2].FindControl("txtHos_Seg_SName");
        ctrl.Focus();
    }
    protected void grdHos_Seg_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        Label lblDocCatCode = (Label)grdHos_Seg.Rows[e.RowIndex].Cells[1].FindControl("lblDocCatCode");
        Hos_Seg_Code = Convert.ToInt16(lblDocCatCode.Text);

        // Delete Doctor Category
        Doctor dv = new Doctor();
        int iReturn = dv.RecordDelete(Hos_Seg_Code);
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
        FillHos_Seg();
    }
    protected void grdHos_Seg_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Deactivate")
        {
            Hos_Seg_Code = Convert.ToInt32(e.CommandArgument);

            //Deactivate
            Master_Hospital dv = new Master_Hospital();
            int iReturn = dv.Segment_DeActivate(Hos_Seg_Code);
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
            FillHos_Seg();
        }
    }

    protected void grdHos_Seg_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        grdHos_Seg.EditIndex = -1;
        int iIndex = e.RowIndex;
        Update(iIndex);
        FillHos_Seg();
    }
    protected void grdHos_Seg_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            e.Row.Attributes.Add("onmouseover", "this.className='highlight'");
            e.Row.Attributes.Add("onmouseout", "this.className='normal'");
        }
    }

    protected void grdHos_Seg_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        grdHos_Seg.PageIndex = e.NewPageIndex;
        FillHos_Seg();
    }
    private void Update(int eIndex)
    {
        Label lblHos_Seg_Code = (Label)grdHos_Seg.Rows[eIndex].Cells[1].FindControl("lblHos_Seg_Code");
        Hos_Seg_Code = Convert.ToInt16(lblHos_Seg_Code.Text);
        TextBox txtHos_Seg_SName = (TextBox)grdHos_Seg.Rows[eIndex].Cells[2].FindControl("txtHos_Seg_SName");
        Hos_Seg_SName = txtHos_Seg_SName.Text;
        TextBox txtHos_Seg_Name = (TextBox)grdHos_Seg.Rows[eIndex].Cells[3].FindControl("txtHos_Seg_Name");
        Hos_Seg_Name = txtHos_Seg_Name.Text;

        // Update Doctor Category
        Master_Hospital dh = new Master_Hospital();
        int iReturn = dh.Hos_Seg_RecordUpdate(Hos_Seg_Code, Hos_Seg_SName, Hos_Seg_Name, divcode);
        if (iReturn > 0)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');</script>");
        }
        else if (iReturn == -2)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Name Already Exist');</script>");
            txtHos_Seg_Name.Focus();
        }
        else if (iReturn == -3)
        {
            
            txtHos_Seg_SName.Focus();
        }
    }
    protected void btnBulkEdit_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Response.Redirect("BulkEditHos_Seg.aspx");
    }
    protected void btnSlNo_Gen_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Response.Redirect("DocCat_SlNo_Gen.aspx");
    }
    protected void btnTransfer_Cat_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Response.Redirect("Doc_Cat_Trans.aspx");
    }
    protected void btnReactivate_Onclick(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Response.Redirect("Hospital_Seg_React.aspx");
    }
    protected void lnkbtnLstdrWrngCreation_Click(object sender, EventArgs e)
    {
        if (lnkbtnLstdrWrngCreation.CommandArgument == "Show")
        {
            dvLstdrWrngCreation.Visible = true;
            lnkbtnLstdrWrngCreation.CommandArgument = "Hide";
            dvLstdrWrngCreation.Focus();
        }
        else
        {
            dvLstdrWrngCreation.Visible = false;
            lnkbtnLstdrWrngCreation.CommandArgument = "Show";
        }
    }
    protected void gvDoctor_RowDataBound(object sender, GridViewRowEventArgs e)
    {

    }
}