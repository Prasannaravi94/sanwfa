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
using DBase_EReport;

public partial class MasterFiles_MR_ListedDoctor_DrWise_CoordinatorList : System.Web.UI.Page
{

    #region "Declaration"
    DataSet dsInhouse_Dr_Code = null;
    DataSet dsSplty = null;
    DataSet dsSpltyCord = null;
    DataSet dsEditSplitCord = null;
    int Inhouse_Dr_Code = 0;
    string divcode = string.Empty;
    string Inhouse_Dr_SName = string.Empty;
    //string Inhouse_Dr_Name = string.Empty;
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
            FillInhouse_Dr();
            //btnNew.Focus();
            ///menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            menu1.FindControl("btnBack").Visible = false;
            lblMsg.Visible = false;
            getddlSpltyCode();
            getddlSpltyCordCode();
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>AddPanel();</script>");
            //Edit to set values
            ListedDR dv = new ListedDR();
            dsEditSplitCord = dv.getEdit_Splty(divcode, Convert.ToInt32(Request.QueryString["Inhouse_Dr_Code"]));
            if (dsEditSplitCord.Tables[0].Rows.Count > 0)
            {
                txtInhouse_Dr_Name.Text = dsEditSplitCord.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                txtMobile.Text = dsEditSplitCord.Tables[0].Rows[0].ItemArray.GetValue(2).ToString();
                txtEmailID.Text = dsEditSplitCord.Tables[0].Rows[0].ItemArray.GetValue(3).ToString();
                txtRemark.Text = dsEditSplitCord.Tables[0].Rows[0].ItemArray.GetValue(4).ToString();
                ddlSpec.SelectedValue = dsEditSplitCord.Tables[0].Rows[0].ItemArray.GetValue(5).ToString();
                ddlSpltyCord.SelectedValue = dsEditSplitCord.Tables[0].Rows[0].ItemArray.GetValue(6).ToString();
                pnlAddOrEdit.Visible = true;
                btnSubmit.Visible = false;
                btnEdit.Visible = true;

            }
            else
            {
                btnSubmit.Visible = true;
                btnEdit.Visible = false;
                pnlAddOrEdit.Visible = false;
            }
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

    public void getddlSpltyCode()
    {
        ListedDR dr = new ListedDR();
        dsSplty = dr.getSpltyCode(divcode);
        if (dsSplty.Tables[0].Rows.Count > 0)
        {
            ddlSpec.DataTextField = "Splty_Name";
            ddlSpec.DataValueField = "Splty_Code";
            ddlSpec.DataSource = dsSplty;
            ddlSpec.DataBind();

            ddlSpec.Items.Insert(0, new ListItem("-- Select --", "0"));
        }
    }
    public void getddlSpltyCordCode()
    {
        ListedDR dr = new ListedDR();
        dsSpltyCord = dr.getSpltyCordCode(divcode);
        if (dsSpltyCord.Tables[0].Rows.Count > 0)
        {
            ddlSpltyCord.DataTextField = "Splty_Cord_Name";
            ddlSpltyCord.DataValueField = "Splty_Cord_Code";
            ddlSpltyCord.DataSource = dsSpltyCord;
            ddlSpltyCord.DataBind();
            ddlSpltyCord.Items.Insert(0, new ListItem("-- Select --", "0"));

        }
    }

    private void FillInhouse_Dr()
    {
        ListedDR dh = new ListedDR();
        dsInhouse_Dr_Code = dh.getDrWise_CoordinatorList(divcode);
        if (dsInhouse_Dr_Code.Tables[0].Rows.Count > 0)
        {
            grdInhouse_Dr_Code.Visible = true;
            grdInhouse_Dr_Code.DataSource = dsInhouse_Dr_Code;
            grdInhouse_Dr_Code.DataBind();
            foreach (GridViewRow row in grdInhouse_Dr_Code.Rows)
            {
                LinkButton lnkdeact = (LinkButton)row.FindControl("lnkbutDeactivate");
                Label lblimg = (Label)row.FindControl("lblimg");


            }
        }
        else
        {
            grdInhouse_Dr_Code.DataSource = dsInhouse_Dr_Code;
            grdInhouse_Dr_Code.DataBind();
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

    protected void btnNew_Click(object sender, EventArgs e)
    {
        pnlAddOrEdit.Visible = true;
        FillInhouse_Dr();
        Clear();
        btnSubmit.Visible = true;
        btnEdit.Visible = false;
    }

    protected void grdInhouse_Dr_Code_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        //This will get invoke when the user clicks Cancel link from "Inline Edit" link
        grdInhouse_Dr_Code.EditIndex = -1;
        //Fill the State Grid
        FillInhouse_Dr();

    }
    protected void btnEdit_Click(object sender, EventArgs e)
    {
        ListedDR dv = new ListedDR();
        int Inhouse_Dr_Code = Convert.ToInt32(Request.QueryString["Inhouse_Dr_Code"]);
        int iReturn = dv.EditInHouseCord(divcode, txtInhouse_Dr_Name.Text, txtMobile.Text, txtEmailID.Text, txtRemark.Text, Convert.ToInt32(ddlSpec.SelectedValue), Convert.ToInt32(ddlSpltyCord.SelectedValue), Inhouse_Dr_Code);
        //int iReturn = 1;
        if (iReturn > 0)
        {
            lblMsg.Text = "Edited Successfully";
            lblMsg.Visible = true;
            lblMsg.ForeColor = System.Drawing.Color.Green;
        }
        FillInhouse_Dr();
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (txtInhouse_Dr_Name.Text != string.Empty && ddlSpec.SelectedValue != "0" && ddlSpltyCord.SelectedValue != "0")
        {
            ListedDR dh = new ListedDR();
            //int iReturn = 1;
            int iReturn = dh.SpltyCordCode_RecordAdd(divcode, txtInhouse_Dr_Name.Text, txtMobile.Text, txtEmailID.Text, txtRemark.Text, Convert.ToInt32(ddlSpec.SelectedValue), Convert.ToInt32(ddlSpltyCord.SelectedValue));

            if (iReturn > 0)
            {
                if (txtInhouse_Dr_Name.Text != String.Empty)
                {
                    lblMsg.Text = "Created Successfully";
                    lblMsg.Visible = true;
                    lblMsg.ForeColor = System.Drawing.Color.Green;
                }
                Clear();
            }
            else if (iReturn == -2)
            {
                if (txtInhouse_Dr_Name.Text != String.Empty)
                {
                    lblMsg.Text = "Inhouse Dr Name Already Exist";
                    lblMsg.Visible = true;
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
                txtInhouse_Dr_Name.Focus();
            }
        }
        //ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>AddPanel();</script>");
    }
    private void Clear()
    {
        txtInhouse_Dr_Name.Text = string.Empty;
        txtMobile.Text = string.Empty;
        txtEmailID.Text = string.Empty;
        txtRemark.Text = string.Empty;
        ddlSpec.SelectedValue = "0";
        ddlSpltyCord.SelectedValue = "0";
    }
    protected void grdInhouse_Dr_Code_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        Label lblDocCatCode = (Label)grdInhouse_Dr_Code.Rows[e.RowIndex].Cells[1].FindControl("lblDocCatCode");
        Inhouse_Dr_Code = Convert.ToInt16(lblDocCatCode.Text);

        // Delete Doctor Category
        Doctor dv = new Doctor();
        int iReturn = dv.RecordDelete(Inhouse_Dr_Code);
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
        FillInhouse_Dr();
    }
    protected void grdInhouse_Dr_Code_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Deactivate")
        {
            Inhouse_Dr_Code = Convert.ToInt32(e.CommandArgument);

            //Deactivate
            ListedDR dv = new ListedDR();
            int iReturn = dv.SpltyCordCode_DeActivate(Inhouse_Dr_Code);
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
            FillInhouse_Dr();
        }
    }

    protected void grdInhouse_Dr_Code_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            e.Row.Attributes.Add("onmouseover", "this.className='highlight'");
            e.Row.Attributes.Add("onmouseout", "this.className='normal'");
        }
    }

    protected void grdInhouse_Dr_Code_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        grdInhouse_Dr_Code.PageIndex = e.NewPageIndex;
        FillInhouse_Dr();
    }

    protected void grdDrWiseCo_Sorting(object sender, GridViewSortEventArgs e)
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
        grdInhouse_Dr_Code.DataSource = dtGrid;
        grdInhouse_Dr_Code.DataBind();

    }
    private DataTable BindGridView()
    {
        DataTable dtGrid = new DataTable();
        //Doctor dv = new Doctor();
        ListedDR dh = new ListedDR();
        DB_EReporting db_ER = new DB_EReporting();
        DataTable dtDocCat = null;

        string strQry = " SELECT SW.Inhouse_Dr_Code, Sw.InHouse_Dr_Name, SM.Splty_Name,SC.Splty_Cord_Code,SC.Splty_Cord_Name from [dbo].[Inhouse_Drs_Splty_WithCoord] SW "
                    + " INNER JOIN [dbo].[InHouse_Splty_Master] SM on SW.Splty_Code=SM.Splty_Code "
                    + " INNER JOIN [dbo].[InHouse_Splty_Coordinator] SC on SW.Splty_Cord_Code=SC.Splty_Cord_Code "
                    + " where SW.Divsion_Code= " + divcode + " and SW.active_flag=0 "
                    + " ORDER BY SW.Inhouse_Dr_Code "; 

        dtDocCat = db_ER.Exec_DataTable(strQry);

        //dtGrid = dh.getDrWise_CoordinatorList(divcode);
        return dtDocCat;
    }
}