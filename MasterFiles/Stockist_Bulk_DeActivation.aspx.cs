using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Web.Services;
using System.Web.Script.Services;
using Bus_EReport;

public partial class MasterFiles_Stockist_Bulk_DeActivation : System.Web.UI.Page
{

    #region "Declaration"

    DataSet dsStockist = null;
    DataSet dsSalesForce = null;
    DataSet dsadm = null;
    string div_code = string.Empty;
    string sfCode = string.Empty;
    int search = 0;
    string Stockist_Code = string.Empty;
    string Stockist_Name = string.Empty;
    string Stockist_Address = string.Empty;
    string State = string.Empty;
    string HQ_Name = string.Empty;
    string MobilNo = string.Empty;
    string Field_ForceName = string.Empty;
    int iCnt = -1;
    string sf_code = string.Empty;
    DataSet dsTerritory = null;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    int i = 0;
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sfCode = Session["sf_code"].ToString();

        if (!Page.IsPostBack)
        {
            // FillStockist();

            menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;

            btnSubmit.Visible = false;
            btnSave.Visible = false;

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

    private void FillStockist()
    {
        Stockist sk = new Stockist();
        dsStockist = sk.getStockist_View(div_code);

        if (dsStockist.Tables[0].Rows.Count > 0)
        {
            grdStockist.Visible = true;
            grdStockist.DataSource = dsStockist;
            grdStockist.DataBind();
        }
        else
        {
            grdStockist.DataSource = dsStockist;
            grdStockist.DataBind();
        }

    }

    //sorting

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
        Stockist sk = new Stockist();

        string sFind = string.Empty;

        if (ddlFields.SelectedValue != "Stockist_Name")
        {
            txtsearch.Text = hdnProduct.Value;
        }
        sFind = " AND " + ddlFields.SelectedValue + " like '" + txtsearch.Text + "%' AND Division_Code = '" + div_code + "' ";


        dsStockist = sk.Search_Stock_Name(sFind);
        dtGrid = dsStockist.Tables[0];
        return dtGrid;

    }

    protected void grdStockist_Sorting(object sender, GridViewSortEventArgs e)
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
        grdStockist.DataSource = dtGrid;
        grdStockist.DataBind();

    }

    protected void grdStockist_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            e.Row.Attributes.Add("onmouseover", "this.ClassName='highlight'");
            e.Row.Attributes.Add("onmouseout", "this.ClassName='Normal'");
            // e.Row.Cells[1].Attributes.Add("colspan", "1");

        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        int iReturn = -1;
        foreach (GridViewRow gridRow in grdStockist.Rows)
        {
            CheckBox chkStockist = (CheckBox)gridRow.Cells[0].FindControl("chkStockist");
            bool bCheck = chkStockist.Checked;
            Label lblStockistCode = (Label)gridRow.Cells[2].FindControl("lblSF_Code");
            string StockCode = lblStockistCode.Text.ToString();
            int iflag = 1;

            if ((StockCode.Trim().Length > 0) && (bCheck == true))
            {
                // De-Activate Listed Doctor
                Stockist lstDR = new Stockist();
                iReturn = lstDR.DeActivate_Stockist(div_code, StockCode, iflag);
            }
            else
            {
                //menu1.Status = "Enter all the values!!";
            }
            if (iflag == 1)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('De-Activated Successfully');</script>");
                // FillStockist();

                FindStockist(ddlFields.SelectedValue, txtsearch.Text, Session["div_code"].ToString());

            }
            //else
            //{
            //    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Deactivation Approval sent for the Manager');</script>");
            //    FillStockist();
            //}
        }

        if (iReturn != -1)
        {
            //menu1.Status = "Listed Doctor De-Activated Successfully!!";
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('De-Activated Successfully');</script>");
            // FillStockist();

            FindStockist(ddlFields.SelectedValue, txtsearch.Text, Session["div_code"].ToString());
        }

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        btnSave_Click(sender, e);
    }

    protected void dlAlpha_ItemCommand(object source, DataListCommandEventArgs e)
    {
        LinkButton lnk = (LinkButton)e.CommandSource;
        string sCmd = e.CommandArgument.ToString();
        if (sCmd == "All")
        {
            // FillStockist();

            FindStockist_Alphabet(ddlFields.SelectedValue, txtsearch.Text, Session["div_code"].ToString(), sCmd);
        }
        else
        {
            // FillStockist(sCmd);
            FindStockist_Alphabet(ddlFields.SelectedValue, txtsearch.Text, Session["div_code"].ToString(), sCmd);
        }

        //grdSalesForce.EditIndex = -1;
        //Fill the SalesForce Grid
        //FillSalesForce();
    }


    private void FindStockist_Alphabet(string sSearchBy, string sSearchText, string div_code, string sCmd)
    {
        string sFind = string.Empty;

        if (sSearchBy != "Stockist_Name")
        {
            sSearchText = hdnProduct.Value;
        }
        if (sCmd == "All")
        {
            sFind = " AND " + sSearchBy + " like '" + sSearchText + "%' AND Division_Code = '" + div_code + "'";
        }
        else
        {

            sFind = " AND " + sSearchBy + " like '" + sSearchText + "%' AND Division_Code = '" + div_code + "' AND LEFT(stockist_name,1) like '" + sCmd + "' ";

        }
        Stockist sk = new Stockist();
        dsStockist = sk.Search_Alphabet_StockistName(sFind);
        if (dsStockist.Tables[0].Rows.Count > 0)
        {
            grdStockist.Visible = true;
            grdStockist.DataSource = dsStockist;
            grdStockist.DataBind();
        }
        else
        {
            grdStockist.DataSource = dsStockist;
            grdStockist.DataBind();
        }

    }


    // Search By Text
    protected void btnSearch_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Session["GetcmdArgChar"] = string.Empty;
        if (ddlFields.SelectedValue != "")
        {
            FindStockist(ddlFields.SelectedValue, txtsearch.Text, Session["div_code"].ToString());
        }

        btnSubmit.Visible = true;
        btnSave.Visible = true;

    }


    private void FillStockist(string sAlpha)
    {
        Stockist sk = new Stockist();
        dsStockist = sk.getStockistview_Alphabat(div_code, sAlpha);
        if (dsStockist.Tables[0].Rows.Count > 0)
        {
            grdStockist.Visible = true;
            grdStockist.DataSource = dsStockist;
            grdStockist.DataBind();
        }
    }


    private void FindStockist(string sSearchBy, string sSearchText, string div_code)
    {
        string sFind = string.Empty;

        if (sSearchBy != "Stockist_Name")
        {
            sSearchText = hdnProduct.Value;
        }
        sFind = " AND " + sSearchBy + " like '" + sSearchText + "%' AND Division_Code = '" + div_code + "' ";
        Stockist sk = new Stockist();
        dsStockist = sk.Search_Stock_Name(sFind);
        if (dsStockist.Tables[0].Rows.Count > 0)
        {
            grdStockist.Visible = true;
            grdStockist.DataSource = dsStockist;
            grdStockist.DataBind();
        }
        else
        {
            grdStockist.DataSource = dsStockist;
            grdStockist.DataBind();
        }
        dsStockist = sk.Search_Stock_Name_Alpha(sFind);
        if (dsStockist.Tables[0].Rows.Count > 0)
        {
            dlAlpha.Visible = true;

            dlAlpha.DataSource = dsStockist;
            dlAlpha.DataBind();
        }
        else
        {
            dlAlpha.DataSource = dsStockist;
            dlAlpha.DataBind();
        }

    }

    protected void btnClear_Click(object sender, EventArgs e)
    {
        txtsearch.Text = "";
        ddlFields.SelectedValue = "";
        //  FillStockist();
        //grdStockist.Visible = true;
        //grdStockist.DataSource = dsStockist;
        //grdStockist.DataBind();
    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public static List<StateDetail> GetDropDown(StateDetail objDDL)
    {
        string div_code = HttpContext.Current.Session["div_code"].ToString();
        List<StateDetail> objDel = new List<StateDetail>();

        if (objDDL.Type == "State")
        {
            Division dv = new Division();
            DataSet dsDivision = dv.getStatePerDivision(div_code);
            if (dsDivision.Tables[0].Rows.Count > 0)
            {
                int i = 0;
                string[] statecd;
                string state_cd = string.Empty;
                string sState = dsDivision.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                statecd = sState.Split(',');
                foreach (string st_cd in statecd)
                {
                    if (i == 0)
                    {
                        state_cd = state_cd + st_cd;
                    }
                    else
                    {
                        if (st_cd.Trim().Length > 0)
                        {
                            state_cd = state_cd + "," + st_cd;
                        }
                    }
                    i++;
                }


                State st = new State();
                // DataSet dsState = st.getState_Stock(state_cd, div_code);
                DataSet dsState = st.getStateChkBox(state_cd);
                foreach (DataRow dr in dsState.Tables[0].Rows)
                {
                    StateDetail objStateDet = new StateDetail();
                    objStateDet.StateName = dr["statename"].ToString();
                    objStateDet.State_Code = dr["state_code"].ToString();
                    objDel.Add(objStateDet);
                }


            }
        }
        if (objDDL.Type == "Territory")
        {
            Stockist sk = new Stockist();
            string Sf_code = "admin";
            DataSet dsStockist = sk.getPool_Name(div_code, Sf_code);
            if (dsStockist.Tables[0].Rows.Count > 0)
            {
                foreach (DataRow dr in dsStockist.Tables[0].Rows)
                {
                    StateDetail objStateDet = new StateDetail();
                    objStateDet.HQ_Name = dr["Pool_Name"].ToString();
                    objStateDet.Hq_ID = dr["Pool_Id"].ToString();
                    objDel.Add(objStateDet);
                }

            }
        }

        return objDel;
    }

    protected void btnBack_Click(object sender, EventArgs e)
    {
        Response.Redirect("StockistList.aspx");
    }
}

public class StateDetail
{
    public string StateName { get; set; }
    public string State_Code { get; set; }
    public string HQ_Name { get; set; }
    public string Hq_ID { get; set; }
    public string Type { get; set; }

}