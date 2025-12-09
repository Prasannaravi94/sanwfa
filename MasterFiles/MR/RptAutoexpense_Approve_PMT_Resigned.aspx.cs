using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;
public partial class MasterFiles_Subdiv_Salesforcewise : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsSubDivision = null;
    int subdivcode = 0;
    int subdivision_code = 0;
    string divcode = string.Empty;
    string sfcode = string.Empty;
    string subdiv_sname = string.Empty;
    string subdiv_name = string.Empty;
    string st1 = string.Empty;
    string test = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataTable table = null;
    int slno = 0;
    int count = 0;
    int time;
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {

        divcode = Convert.ToString(Session["div_code"]);
        sfcode = Convert.ToString(Session["Sf_Code"]);
        if (!Page.IsPostBack)
        {
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);

            // FillFieldForcediv(divcode);
            ddlSubdiv.Focus();
            GetMyMonthList();
            bind_year_ddl();
            
        }
        if (Session["sf_type"].ToString() == "3")
        {
            UserControl_MenuUserControl c1 =
           (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
            Divid.Controls.Add(c1);
            c1.Title = this.Page.Title;
            c1.FindControl("btnBack").Visible = false;
        }
        if (Session["sf_type"].ToString() == "2")
        {
            UserControl_MGR_Menu c1 =
           (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
            Divid.Controls.Add(c1);
            c1.Title = this.Page.Title;
            c1.FindControl("btnBack").Visible = false;
        }
        FillColor();

    }

    private void FillColor()
    {
        int j = 0;


        foreach (System.Web.UI.WebControls.ListItem ColorItems in ddlSF.Items)
        {
            string bcolor = "#" + ColorItems.Text;
            ddlSubdiv.Items[j].Attributes.Add("style", "background-color:" + bcolor);

            j = j + 1;

        }
    }
    public void GetMyMonthList()
    {
        DateTime month = Convert.ToDateTime("1/1/2012");
        for (int i = 0; i < 12; i++)
        {
            DateTime nextMonth = month.AddMonths(i);
            ListItem list = new ListItem();
            list.Text = nextMonth.ToString("MMMM");
            list.Value = nextMonth.Month.ToString();
            monthId.Items.Add(list);
        }
        monthId.Items.Insert(0, new ListItem("  Select Month  ", "0"));
    }

    private void bind_year_ddl()
    {
        int year = (System.DateTime.Now.Year);
        for (int intCount = 2017; intCount <= year + 1; intCount++)
        {
            yearID.Items.Add(intCount.ToString());
        }
        yearID.Items.Insert(0, new ListItem("  Select Year  ", "0"));
    }
    private void FillFieldForcediv(string divcode)
    {
        SalesForce dv = new SalesForce();
        //if (Session["sf_type"].ToString() == "2")
        //{
        //    sfcode=
        //}
        if (Session["sf_type"].ToString() == "2")
        {
            dsSubDivision = dv.SalesForce_Reporting(sfcode);
        }
        else
        {
            dsSubDivision = dv.SalesForceListMgrGet(divcode, sfcode);
        }
        if (dsSubDivision.Tables[0].Rows.Count > 0)
        {
            ddlSubdiv.DataTextField = "sf_name";
            ddlSubdiv.DataValueField = "sf_code";
            ddlSubdiv.DataSource = dsSubDivision;
            ddlSubdiv.DataBind();

            ddlSF.DataTextField = "desig_color";
            ddlSF.DataValueField = "sf_code";
            ddlSF.DataSource = dsSubDivision;
            ddlSF.DataBind();

        }
    }
    private void FillFieldForcedivPMT(string divcode)
    {
        SalesForce dv = new SalesForce();
        //if (Session["sf_type"].ToString() == "2")
        //{
        //    sfcode=
        //}

        dsSubDivision = dv.PMT_Managers_Vacant(divcode);
       

        if (dsSubDivision.Tables[0].Rows.Count > 0)
        {
            ddlSubdiv.DataTextField = "sf_name";
            ddlSubdiv.DataValueField = "sf_code";
            ddlSubdiv.DataSource = dsSubDivision;
            ddlSubdiv.DataBind();

            ddlSF.DataTextField = "desig_color";
            ddlSF.DataValueField = "sf_code";
            ddlSF.DataSource = dsSubDivision;
            ddlSF.DataBind();

        }
    }
    protected void onchangeselected(object sender, EventArgs e)
    {
        
            FillFieldForcedivPMT(divcode);
            ModeId.Visible = true;
            //grdSalesForce.Visible = false;
            grdPmtSalesforce.Visible = false;
            monthId.SelectedIndex = -1;
            yearID.SelectedIndex = -1;
            modedrpdwn.SelectedIndex = -1;
            ddlSubdiv.SelectedIndex = -1;
            //ddlSubdiv.Items.Clear();
       
      
    }
    protected void linkcheck_Click(object sender, EventArgs e)
    {
        
            FillFieldForcedivPMT(divcode);
       
       
        ddlSubdiv.Visible = true;
        linkcheck.Visible = false;
        txtNew.Visible = true;
        btnSF.Visible = true;
        FillColor();
    }
    protected void btnSF_Click(object sender, EventArgs e)
    {
    
       
            grdPmtSalesforce.Visible = true;
        
        Distance_calculation dv = new Distance_calculation();
        SalesForce sf = new SalesForce();
        DataTable dtAllFare = null;
        DataTable dt = null;
        DataTable dt1 = null;
        
        DataTable dt3 = null;
        DataTable dt11 = null;
        DataTable dt4 = null;
        dsSubDivision = sf.PMT_Expense_Users_vacant(divcode, ddlSubdiv.SelectedValue.ToString(), modedrpdwn.SelectedValue.ToString());
            dtAllFare = dv.getAllowFare_Weekly(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());
            dt = dv.getOtherExpDetails_Weekly(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());
            dt1 = dv.getFixedClmnName(divcode);
            dt3 = dv.getApproveamnt_Weekly(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());
            dt11 = dv.getAdmnAdjust123_Weekly(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());
            dt4 = dv.getApproveamntMinus_Weekly(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());
       


        DataTable mainTable = dsSubDivision.Tables[0];

        table = dv.getMgrAppr(divcode);
        mainTable.Columns.Add("allowance");
        mainTable.Columns.Add("fare");
        mainTable.Columns.Add("BLfare");
        mainTable.Columns.Add("MEfare");
        mainTable.Columns.Add("Fixed_Column1");
        mainTable.Columns.Add("Fixed_Column2");
        mainTable.Columns.Add("Fixed_Column3");
        mainTable.Columns.Add("Fixed_Column4");
        mainTable.Columns.Add("Fixed_Column5");
        mainTable.Columns.Add("Fixed_Column6");
        mainTable.Columns.Add("mis_Amt");
        mainTable.Columns.Add("rw_amount");
        mainTable.Columns.Add("tot");
        mainTable.Columns.Add("Status");
        mainTable.Columns.Add("appAmnt");
        mainTable.Columns.Add("Decrement");
        mainTable.Columns.Add("Increment");
        mainTable.Columns.Add("Date");
       
            if (mainTable.Rows.Count > 0)
            {
                //            double totClaimedAmnt = 0;
                foreach (DataRow row in mainTable.Rows)
                {
                    double totClaimedAmnt = 0;
                    String filter = "SF_Code='" + row["SF_Code"].ToString() + "' and expense_Period='" + row["wk_Mode_val"].ToString() + "'";
                    DataRow[] rows = dtAllFare.Select(filter);
                    DataRow[] othRows = dt.Select(filter);
                    
                    DataRow[] appRows = dt3.Select(filter);
                    DataRow[] appRows1 = dt4.Select(filter);
                    DataRow[] admRows = dt11.Select(filter);
                    st1 = "";
                    
                    string st = "<span style='color:red;font-weight:bold'>Not Prepared</span>";
                    if (rows.Count() > 0)
                    {
                        row["allowance"] = rows[0]["allw"];
                        row["fare"] = rows[0]["fare"];
                        row["BLfare"] = rows[0]["BLfare"];
                        row["MEfare"] = rows[0]["MEfare"];
                        row["Date"] = rows[0]["submission_date"];
                        st = rows[0]["Status"].ToString();
                        st1 = rows[0]["Status"].ToString();
                        if (st == "1" || st == "8")
                        {
                            st = "<span style='background-color:yellow;color:blue;font-weight:bold'>Approval Pending</span>";
                        }
                        else if (st == "2" || st == "6")
                        {
                            st = "<span style='color:green;font-weight:bold'>Approved</span>";
                        }
                        else if (st == "3")
                        {
                            st = "<span style='background-color:brown;font-weight:bold'>Approval Pending</span>";
                        }
                        else if (st == "7")
                        {

                            if (table.Rows.Count > 0)
                            {
                                if ("1".Equals(table.Rows[0]["MgrAppr_Sameadmin"].ToString()))
                                {
                                    st = "<span style='background-color:yellow;color:blue;font-weight:bold'>Approval Pending</span>";
                                }
                                else
                                {
                                    st = "<span style='background-color:yellow;color:blue;font-weight:bold'>Mgr Approval Pending</span>";

                                }
                            }
                            else
                            {
                                st = "<span style='background-color:yellow;color:blue;font-weight:bold'>Mgr Approval Pending</span>";
                            }


                            //st = "<span style='background-color:yellow;color:blue;font-weight:bold'>Mgr Approval Pending</span>";
                        }
                        else
                        {
                            st = "<span style='color:red;font-weight:bold'>Not Prepared</span>";
                        }

                        totClaimedAmnt = totClaimedAmnt + Convert.ToDouble(row["allowance"].ToString()) + Convert.ToDouble(row["fare"].ToString()) + Convert.ToDouble(row["BLfare"].ToString()) + Convert.ToDouble(row["MEfare"].ToString());
                    }
                    row["Status"] = st;
                   
                    for (int i = 0; i < othRows.Count(); i++)
                    {
                        row["Fixed_Column" + (i + 1)] = othRows[i]["Amt"];

                        totClaimedAmnt = totClaimedAmnt + Convert.ToDouble(othRows[i]["Amt"].ToString());
                    }
                    row["tot"] = totClaimedAmnt;
                    row["appAmnt"] = 0;
                    for (int i = 0; i < admRows.Count(); i++)
                    {
                        if (admRows[i]["typ"].ToString() == "0")
                        {
                            totClaimedAmnt = totClaimedAmnt - Convert.ToDouble(admRows[i]["amt"].ToString());
                        }
                        else if (admRows[i]["typ"].ToString() == "1")
                        {
                            totClaimedAmnt = totClaimedAmnt + Convert.ToDouble(admRows[i]["amt"].ToString());
                        }
                    }

                    if ((st1 == "2" || st1 == "8" || st1 == "6") && (appRows.Count() > 0 || appRows1.Count() > 0))
                    {

                        if (appRows.Count() > 0)
                        {
                            // row["appAmnt"] = appRows[0]["grand_total"];
                            row["appAmnt"] = totClaimedAmnt;
                            if (appRows[0]["typ"].ToString() == "1")
                            {
                                row["Increment"] = appRows[0]["amt"];
                            }

                        }
                        if (appRows1.Count() > 0)
                        {

                            //  row["appAmnt"] = appRows1[0]["grand_total"];
                            row["appAmnt"] = totClaimedAmnt;
                            if (appRows1[0]["typ"].ToString() == "0")
                            {
                                row["Decrement"] = appRows1[0]["amt"];
                            }
                        }
                    }
                    else if (st1 == "2" || st1 == "8" || st1 == "6")
                    {
                        row["appAmnt"] = totClaimedAmnt;
                    }
                    else
                    {
                        row["appAmnt"] = "";
                    }
                    if (row["appAmnt"].ToString() == "0")
                    {
                        row["appAmnt"] = "";
                    }
                }
                for (int i = 0; i < dt1.Rows.Count; i++)
                {
                    grdPmtSalesforce.Columns[13 + i].Visible = true;
                    grdPmtSalesforce.Columns[13 + i].HeaderText = dt1.Rows[i]["Expense_Parameter_Name"].ToString();

                }

                pnlprint.Visible = true;
                grdPmtSalesforce.Visible = true;
                grdPmtSalesforce.DataSource = mainTable;
                grdPmtSalesforce.DataBind();
                foreach (GridViewRow gridRow in grdPmtSalesforce.Rows)
                {

                    //TableCell cell = new TableCell();
                    HyperLink link = new HyperLink();
                    Label lbl = new Label();
                    HiddenField name = (HiddenField)gridRow.FindControl("sfNameHidden1");
                    HiddenField code = (HiddenField)gridRow.FindControl("sfCodeHidden1");

                    HiddenField code_Val = (HiddenField)gridRow.FindControl("wkmodeval");




                    lbl.Text = name.Value;



                    link.Text = "<span>" + lbl.Text + "</span>";
                    //lbl.Text = name.Value;
                    string sURL = "RptAutoExpense_view_Week_Resigned.aspx?sf_code=" + code.Value + "&monthId=" + monthId.SelectedValue.ToString() + "&yearId=" + yearID.SelectedValue.ToString() + "&wkId=" + code_Val.Value + "&divCode=" + divcode + "";
                    link.Attributes["onclick"] = "javascript:window.open('" + sURL + "',null,'resizable=yes,scrollbars=1,toolbar=no,menubar=no,status=no,width=500,height=600,left=0,top=0');";
                    link.NavigateUrl = "#";
                    //cell.Controls.Add(link);
                    Label label = (Label)gridRow.FindControl("lblstatus1");
                    if (label.Text.Contains("Not Prepared") || label.Text.Contains("Mgr Approval Pending"))
                    {
                        gridRow.Cells[6].Controls.Add(lbl);
                    }
                    else
                    {
                        gridRow.Cells[6].Controls.Add(link);

                    }

                }

            }
            else
            {
                grdPmtSalesforce.DataSource = dsSubDivision;
                grdPmtSalesforce.DataBind();
            }
        
      
       
    }
    protected void grdrwdate_RowDataBound(object sender, GridViewRowEventArgs e)
    {




        if (e.Row.RowType == DataControlRowType.DataRow)
        {


            Label lblsfempid1 = (Label)e.Row.FindControl("lblsfempid1");
            Label lblSNo = (Label)e.Row.FindControl("lblSNo");
            Label lblMode = (Label)e.Row.FindControl("lblMode");
            Label lblsfhq1 = (Label)e.Row.FindControl("lblsfhq1");
            Label lbldesign1 = (Label)e.Row.FindControl("lbldesign1");
            Label lblDoJ1 = (Label)e.Row.FindControl("lblDoJ1");



            if (test == lblsfempid1.Text)
            {
                lblsfempid1.Text = "";
                lblSNo.Text = "";
                lblMode.Text = "";
                lblsfhq1.Text = "";
                lbldesign1.Text = "";
                lblDoJ1.Text = "";
                e.Row.BorderColor = System.Drawing.Color.White;
            }
            else
            {
                count += 1;
                lblSNo.Text = Convert.ToString(count);
                test = lblsfempid1.Text;
                
            }
        }
    }
}