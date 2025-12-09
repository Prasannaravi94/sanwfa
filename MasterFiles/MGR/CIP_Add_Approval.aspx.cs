using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;

public partial class MasterFiles_MGR_CIP_Add_Approval : System.Web.UI.Page
{

    string sfCode = string.Empty;
    string div_code = string.Empty;
    string sQryStr = string.Empty;
    string sf_type = string.Empty;
    DataSet dsCip = null;
    int time;

    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sfCode = Session["sf_code"].ToString();
        sf_type = Session["sf_type"].ToString();
        sQryStr = Request.QueryString["sfcode"].ToString();
        // MR_Code = sQryStr.Substring(0, sQryStr.IndexOf('-'));
        if (!Page.IsPostBack)
        {
            Session["backurl"] = "CIP_Add_Approve.aspx";
            // menu1.Title = this.Page.Title;          
            FillCIP();
        }
        //btnBack.Visible = false;
    }

    private void FillCIP()
    {
        CIP Lstcip = new CIP();
        dsCip = Lstcip.getCIP_Add_approve(sQryStr);
        if (dsCip.Tables[0].Rows.Count > 0)
        {
            grdCIPApp.Visible = true;
            grdCIPApp.DataSource = dsCip;
            grdCIPApp.DataBind();
        }
        else
        {
            btnApprove.Visible = false;
            btnReject.Visible = false;
            grdCIPApp.DataSource = dsCip;
            grdCIPApp.DataBind();
        }
    }
    //protected void grdDoctor_RowDataBound(object sender, GridViewRowEventArgs e)
    //{
    //    if (e.Row.RowType == DataControlRowType.Header)
    //    {

    //        Territory terr = new Territory();
    //        DataSet dsTerritory = new DataSet();
    //        dsTerritory = terr.getWorkAreaName(div_code);
    //        if (dsTerritory.Tables[0].Rows.Count > 0)
    //        {
    //            e.Row.Cells[9].Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();

    //        }
    //    }
    //}
    // Sorting 
    //public SortDirection dir
    //{
    //    get
    //    {
    //        if (ViewState["dirState"] == null)
    //        {
    //            ViewState["dirState"] = SortDirection.Ascending;
    //        }
    //        return (SortDirection)ViewState["dirState"];
    //    }
    //    set
    //    {
    //        ViewState["dirState"] = value;
    //    }
    //}
    //private DataTable BindGridView()
    //{
    //    DataTable dtGrid = new DataTable();
    //    ListedDR LstDoc = new ListedDR();
    //    dtGrid = LstDoc.getListedDoctorList_DataTable_React(sfCode);
    //    return dtGrid;
    //}
    //protected void grdDoctor_Sorting(object sender, GridViewSortEventArgs e)
    //{
    //    string sortingDirection = string.Empty;
    //    if (dir == SortDirection.Ascending)
    //    {
    //        dir = SortDirection.Descending;
    //        sortingDirection = "Desc";
    //    }
    //    else
    //    {
    //        dir = SortDirection.Ascending;
    //        sortingDirection = "Asc";
    //    }
    //    DataView sortedView = new DataView(BindGridView());
    //    sortedView.Sort = e.SortExpression + " " + sortingDirection;
    //    grdDoctor.DataSource = sortedView;
    //    grdDoctor.DataBind();
    //}
    protected void grdCIP_RowCreated(object sender, GridViewRowEventArgs e)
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
        foreach (GridViewRow gridRow in grdCIPApp.Rows)
        {
            CheckBox chkDR = (CheckBox)gridRow.Cells[0].FindControl("chkCIP");
            bool bCheck = chkDR.Checked;
            Label lblCIP = (Label)gridRow.Cells[2].FindControl("lblCipid");
            string ListedCIP = lblCIP.Text.ToString();

            if ((bCheck == true))
            {
                CIP LstCip = new CIP();
                //  iReturn = LstDoc.Approve(sQryStr, ListedDR, 1, 3);
                iReturn = LstCip.ApproveAddCIP(sQryStr, ListedCIP, 0, 2, Session["sf_name"].ToString());
                if (iReturn > 0)
                {
                    // menu1.Status = "Listed Doctor has been Approved Successfully";
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('CIP has been Approved Successfully');</script>");
                }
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
        foreach (GridViewRow gridRow in grdCIPApp.Rows)
        {
            CheckBox chkDR = (CheckBox)gridRow.Cells[0].FindControl("chkCIP");
            bool bCheck = chkDR.Checked;
            Label lblCIP = (Label)gridRow.Cells[2].FindControl("lblcipid");
            string id = lblCIP.Text.ToString();

            if ((bCheck == true))
            {
                // De-Activate Listed Doctor
                CIP LstCip = new CIP();
                //iReturn = LstDoc.Reject_Approve(sQryStr, ListedDR, 4, 2, Session["sf_name"].ToString());
                iReturn = LstCip.RejectCIP(sQryStr, id, 4, 2, Session["sf_name"].ToString());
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
        sf_type = Session["sf_type"].ToString();
        //if (sf_type != "1" || sf_type != "2")
        if (sfCode == "admin")
        {

            Response.Redirect("../../BasicMaster.aspx");

        }
        else
        {
            System.Threading.Thread.Sleep(time);
            Response.Redirect("MGR_Index.aspx");
        }
    }
}