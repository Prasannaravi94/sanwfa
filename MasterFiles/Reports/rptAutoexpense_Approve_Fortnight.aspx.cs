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

    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataTable table = null;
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
            menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;
            FillFieldForcediv(divcode);
            ddlSubdiv.Focus();
            GetMyMonthList();
            bind_year_ddl();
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
        for (int intCount = 2015; intCount <= year + 1; intCount++)
        {
            yearID.Items.Add(intCount.ToString());
        }
        yearID.Items.Insert(0, new ListItem("  Select Year  ", "0"));
    }
    private void FillFieldForcediv(string divcode)
    {
        //Distance_calculation dv = new Distance_calculation();
        SalesForce dv = new SalesForce();
        //dsSubDivision = dv.getRegion(divcode);
        dsSubDivision = dv.SalesForceListMgrGet(divcode, sfcode);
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
    protected void btnSF_Click(object sender, EventArgs e)
    {
        Distance_calculation dv = new Distance_calculation();
        if (chkVacant.Checked == true)
        {
            dsSubDivision = dv.DCR_get_Expense_Approval_fortnight(divcode, ddlSubdiv.SelectedValue.ToString(), monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), prdId.SelectedValue.ToString());
        }
        else
        {
            dsSubDivision = dv.DCR_get_Expense_Approval_WOVacant_fortnight(divcode, ddlSubdiv.SelectedValue.ToString(), monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), prdId.SelectedValue.ToString());
        }
        DataTable dtAllFare = dv.getAllowFare_fortnight(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), prdId.SelectedValue.ToString());
        DataTable dtAllHQ = dv.getAllowHQ_View_fortnight(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), prdId.SelectedValue.ToString());
        DataTable dtAllEXOS = dv.getAllowEXOS_View_fortnight(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), prdId.SelectedValue.ToString());
        DataTable dt = dv.getOtherExpDetails_fortnight(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), prdId.SelectedValue.ToString());
        DataTable dt1 = dv.getFixedClmnName(divcode);
        DataTable dt2 = dv.getmis_fortnight(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), prdId.SelectedValue.ToString());
        DataTable dt3 = dv.getApproveamnt_fortnight(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), prdId.SelectedValue.ToString());
        DataTable dt11 = dv.getAdmnAdjust123_fortnight(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), prdId.SelectedValue.ToString());
        DataTable dt4 = dv.getApproveamntMinus_fortnight(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), prdId.SelectedValue.ToString());
        DataTable mainTable =dsSubDivision.Tables[0];
        table = dv.getMgrAppr(divcode);
        
        mainTable.Columns.Add("allowance");
        mainTable.Columns.Add("allowance1");
        mainTable.Columns.Add("fare");
        mainTable.Columns.Add("Fixed_Column1");
        mainTable.Columns.Add("Fixed_Column2");
        mainTable.Columns.Add("Fixed_Column3");
        mainTable.Columns.Add("Fixed_Column4");
        mainTable.Columns.Add("Fixed_Column5");
        mainTable.Columns.Add("mis_Amt");
        mainTable.Columns.Add("rw_amount");
        mainTable.Columns.Add("tot");
        mainTable.Columns.Add("Status");
        mainTable.Columns.Add("appAmnt");
        mainTable.Columns.Add("Decrement");
        mainTable.Columns.Add("Increment");
        mainTable.Columns.Add("mgr_flag");
        if (mainTable.Rows.Count > 0)
        {
//            double totClaimedAmnt = 0;
            foreach(DataRow row in mainTable.Rows)
            {
                double totClaimedAmnt = 0;
                String filter = "SF_Code='" + row["SF_Code"].ToString() + "'";
                DataRow[] rows = dtAllFare.Select(filter);
                DataRow[] HQ = dtAllHQ.Select(filter);
                DataRow[] EXOS = dtAllEXOS.Select(filter);
                DataRow[] othRows = dt.Select(filter);
                DataRow[] misRows = dt2.Select(filter);
                DataRow[] appRows = dt3.Select(filter);
                DataRow[] appRows1 = dt4.Select(filter);
                DataRow[] admRows = dt11.Select(filter);
                
               
                if (HQ.Count() > 0)
                {
                    row["allowance"] = HQ[0]["allw"];
                }
                if (EXOS.Count() > 0)
                {
                    row["allowance1"] = EXOS[0]["allw"];
                }
                string st = "<span style='color:red;font-weight:bold'>Not Prepared</span>";
                if (rows.Count() > 0)
                {
                   
                    row["mgr_flag"] = rows[0]["mgr_flag"];
                    
                    row["fare"] = rows[0]["fare"];
                    row["rw_amount"] = rows[0]["rw_amount"];
                     st=rows[0]["Status"].ToString();
                     st1 = rows[0]["Status"].ToString();
                     if (st == "1"  || st == "4")
                    {
                        if ((divcode == "47" || divcode == "63" || divcode == "64" || divcode == "65" || divcode == "66") && st == "1")
                        {
                            st = "<span style='background-color:yellow;color:blue;font-weight:bold'>Mgr Approval Pending</span>";
                        }
                        else
                        {
                            st = "<span style='background-color:yellow;color:blue;font-weight:bold'>Approval Pending</span>";
                        }
                    }
                     else if (st == "2" || st == "6")
                    {
                        st = "<span style='color:green;font-weight:bold'>Approved</span>";
                    }
                    else if (st == "3")
                    {
                        st = "<span style='background-color:brown;font-weight:bold'>Approval Pending</span>";
                    }
                     else if (st == "8")
                     {

                         if (table.Rows.Count > 0)
                         {
                             if ("1".Equals(table.Rows[0]["MgrAppr_Sameadmin"].ToString()))
                             {
                                 st = "<span style='background-color:yellow;color:blue;font-weight:bold'>Approved</span>";
                             }
                             else
                             {
                                 st = "<span style='background-color:yellow;color:blue;font-weight:bold'>Approval Pending</span>";

                             }
                         }
                         else
                         {
                             st = "<span style='background-color:yellow;color:blue;font-weight:bold'>Approval Pending</span>";
                         }


                         //st = "<span style='background-color:yellow;color:blue;font-weight:bold'>Mgr Approval Pending</span>";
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

                     totClaimedAmnt = totClaimedAmnt + Convert.ToDouble(row["allowance"].ToString() == "" ? "0" : row["allowance"].ToString()) + Convert.ToDouble(row["allowance1"].ToString() == "" ? "0" : row["allowance1"].ToString()) + Convert.ToDouble(row["fare"].ToString()) + Convert.ToDouble(row["rw_amount"].ToString());
                }
                row["Status"] = st;
                if (misRows.Count() > 0)
                {
                    row["mis_Amt"] = misRows[0]["mis_Amt"];
                    
                    totClaimedAmnt=totClaimedAmnt+Convert.ToDouble(row["mis_Amt"].ToString());
                }
                for (int i = 0; i < othRows.Count(); i++)
                {
                    row["Fixed_Column" + (i + 1)] = othRows[i]["Amt"];

                    totClaimedAmnt=totClaimedAmnt+Convert.ToDouble(othRows[i]["Amt"].ToString());
                }
            row["tot"]=totClaimedAmnt;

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
            for(int i=0;i<dt1.Rows.Count;i++)
            {
                grdSalesForce.Columns[9+i].Visible = true;
                grdSalesForce.Columns[9+i].HeaderText = dt1.Rows[i]["Expense_Parameter_Name"].ToString();

            }

            pnlprint.Visible = true;
            grdSalesForce.Visible = true;
            grdSalesForce.DataSource = mainTable;
            grdSalesForce.DataBind();
            foreach (GridViewRow gridRow in grdSalesForce.Rows)
             {
            
            //TableCell cell = new TableCell();
            HyperLink link = new HyperLink();

            Label lbl = new Label();
            HiddenField name = (HiddenField)gridRow.FindControl("sfNameHidden");
            HiddenField code = (HiddenField)gridRow.FindControl("sfCodeHidden");
            HiddenField mgrCode = (HiddenField)gridRow.FindControl("mgrFlagHidden");

            DataSet dsSf = new DataSet();
            SalesForce sf1 = new SalesForce();
            dsSf = sf1.CheckSFNameVacant_Temp(code.Value, Convert.ToInt16(monthId.SelectedValue), Convert.ToInt16(yearID.SelectedValue));

            if (dsSf.Tables[0].Rows.Count > 0)
            {
                string[] strVacant = dsSf.Tables[0].Rows[0].ItemArray.GetValue(0).ToString().Split(',');

                if (strVacant.Count() >= 2)
                {
                    if (strVacant[0] != strVacant[1])
                    {
                        lbl.Text = strVacant[0] + "<span style='color: red;'>" + strVacant[1] + "</span>" + "<span style='color: red;'>" + dsSf.Tables[0].Rows[0].ItemArray.GetValue(1).ToString() + "</span>";
                    }
                    else
                    {
                        lbl.Text = strVacant[0];
                    }
                }
                else
                {
                    
                    lbl.Text = dsSf.Tables[0].Rows[0].ItemArray.GetValue(0) + "<span style='color: red;'>" + dsSf.Tables[0].Rows[0].ItemArray.GetValue(1).ToString() + "</span>";
                }

                if (dsSf.Tables[0].Rows[0][2].ToString() != "")
                {
                    lbl.Text = "<span style='color: red;'> " + dsSf.Tables[0].Rows[0].ItemArray.GetValue(2) + " </span>";
                }

            }
            else
            {
                //dsSf = sf1.CheckSFName_DCREntry_Check(strSF_Code, Convert.ToInt16(ddlMonth.SelectedValue), Convert.ToInt16(ddlYear.SelectedValue));
                lbl.Text = name.Value;
            }

            link.Text = "<span>" + lbl.Text + "</span>";
            
            //string sURL = "RptAutoExpense_view.aspx?sf_code=" + code.Value+ "&monthId="+monthId.SelectedValue.ToString()+"&yearId="+yearID.SelectedValue.ToString()+"&divCode="+divcode+"";
            string sURL;
            if (divcode == "47" || divcode == "63" || divcode == "64" || divcode == "65" || divcode == "66")
            {
                //sURL = "RptAutoExpenseApprove_View_Mgr.aspx?sf_code=" + code.Value + "&monthId=" + monthId.SelectedValue.ToString() + "&yearId=" + yearID.SelectedValue.ToString() + "&divCode=" + divcode + "";
                sURL = "RptAutoExpense_View_Manual.aspx?sf_code=" + code.Value + "&monthId=" + monthId.SelectedValue.ToString() + "&yearId=" + yearID.SelectedValue.ToString() + "&divCode=" + divcode + "";
            }
            else
            {
                sURL = "RptAutoExpense_view1_Fortnight.aspx?sf_code=" + code.Value + "&monthId=" + monthId.SelectedValue.ToString() + "&yearId=" + yearID.SelectedValue.ToString() + "&prdId=" + prdId.SelectedValue.ToString() + "&divCode=" + divcode + "";
            }
                link.Attributes["onclick"] = "javascript:window.open('" + sURL + "',null,'resizable=yes,scrollbars=1,toolbar=no,menubar=no,status=no,width=500,height=600,left=0,top=0');";
                link.NavigateUrl = "#";
                //cell.Controls.Add(link);
              Label label=  (Label)gridRow.FindControl("lblstatus");
              if (label.Text.Contains("Not Prepared") || label.Text.Contains("Mgr Approval Pending"))
                {
                    gridRow.Cells[2].Controls.Add(lbl);
                }
                else
                {
                    gridRow.Cells[2].Controls.Add(link);

                }

             }

        }
        else
        {
            grdSalesForce.DataSource = dsSubDivision;
            grdSalesForce.DataBind();
        }
    }

}