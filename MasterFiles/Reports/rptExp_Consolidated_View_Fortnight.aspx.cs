using System;
using System.Web.UI.HtmlControls;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Windows;
using System.IO;
using System.Data;
using iTextSharp.text;
using iTextSharp.text.pdf;
using iTextSharp.text.html;
using iTextSharp.text.html.simpleparser;
using System.Text;
using Bus_EReport;
using System.Net;

public partial class MasterFiles_Reports_rptExp_Consolidated_View : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsSubDivision = new DataSet();
    string divcode = string.Empty;
    string sfcode = string.Empty;

    double DA = 0;
    double DAEX = 0;
    double DAOS = 0;

    double Fare = 0;
    double Miscellaneous = 0;
    double Applied = 0;
    double AddDet = 0;
    double Det = 0;
    double Confirm = 0;

    string strMonth = string.Empty;
    string strYear = string.Empty;
    string strFieldForce = string.Empty;
    string prdID = string.Empty;
    string period = string.Empty;

    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {

        strFieldForce = Request.QueryString["sf_name"].ToString();
        strMonth = Request.QueryString["cur_month"].ToString();
        strYear = Request.QueryString["cur_year"].ToString();
        sfcode = Request.QueryString["sf_code"].ToString();
        divcode = Convert.ToString(Session["div_code"]);
        prdID = Request.QueryString["prdID"].ToString();
        if (prdID == "1")
        {
            period = "( 1 to 15 )";
        }
        else
        {
            period = "( 16 to Remaining Days )";
        }
        Distance_calculation dv = new Distance_calculation();
        DataTable ds = dv.getFieldForce_New(divcode, sfcode);

        lblHead.Text = "Expense Consolidated View for the Month of " + getMonthName(Convert.ToInt16(strMonth)) + " - " + strYear.ToString() + period;
        if (!sfcode.Contains("admin"))
        {
            lblFieldForceName.Text = "Field Force Name : " + strFieldForce;
            lblHQ.Text = "HQ : " + ds.Rows[0]["sf_hq"].ToString();
            lblDesig.Text = "Designation : " + ds.Rows[0]["sf_designation_short_name"].ToString();
        }

        dsSubDivision = dv.DCR_get_Expense_Approval_fortnight(divcode, sfcode, strMonth, strYear,prdID);
        DataTable dtAllFare = dv.getAllowFare_View_fortnight(strMonth, strYear,prdID);
        DataTable dtAllHQ = dv.getAllowHQ_View_fortnight(strMonth, strYear,prdID);
        DataTable dtAllEXOS = dv.getAllowEXOS_View_fortnight(strMonth, strYear,prdID);
        DataTable dtAllEX = dv.getAllowEX_View_fortnight(strMonth, strYear,prdID);
        DataTable dtAllOS = dv.getAllowOS_View_fortnight(strMonth, strYear,prdID);
        DataTable dt = dv.getOtherExpDetails_fortnight(strMonth, strYear,prdID);
        DataTable dt1 = dv.getFixedClmnName(divcode);
        DataTable dt2 = dv.getmis_fortnight(strMonth, strYear,prdID);
        DataTable dt3 = dv.getApproveamnt_fortnight(strMonth, strYear,prdID);
        DataTable dt4 = dv.getAdmnAdjust_fortnight(strMonth, strYear,prdID);
        DataTable mainTable = dsSubDivision.Tables[0];


        string strRbnValue = string.Empty;
        string strRbnText = string.Empty;

        

        if (strRbnValue.Contains(","))
        {
            strRbnValue = strRbnValue.Remove(strRbnValue.Length - 1);
            strRbnText = strRbnText.Remove(strRbnText.Length - 1);
        }


        mainTable.Columns.Add("allowance");
        mainTable.Columns.Add("allowance1");
        mainTable.Columns.Add("allowance_EX");
        mainTable.Columns.Add("allowance_OS");
        mainTable.Columns.Add("fare");
        mainTable.Columns.Add("Fixed_Column1");
        mainTable.Columns.Add("Fixed_Column2");
        mainTable.Columns.Add("Fixed_Column3");
        mainTable.Columns.Add("Fixed_Column4");
        mainTable.Columns.Add("Fixed_Column5");
        mainTable.Columns.Add("mis_Amt");
        mainTable.Columns.Add("tot");
        mainTable.Columns.Add("Status");
        mainTable.Columns.Add("appAmnt");
        mainTable.Columns.Add("deductAmnt");
        mainTable.Columns.Add("mgr_flag");
        mainTable.Columns.Add("confirmAmnt");
        if (mainTable.Rows.Count > 0)
        {

            
            foreach (DataRow row in mainTable.Rows)
            {

                double totClaimedAmnt = 0;
                double totApprovedAmnt = 0;
                double totConfirmedAmnt = 0;
                String filter = "SF_Code='" + row["SF_Code"].ToString() + "'";
                DataRow[] rows = dtAllFare.Select(filter);
                DataRow[] HQ = dtAllHQ.Select(filter);
                DataRow[] EX = dtAllEX.Select(filter);
                DataRow[] OS = dtAllOS.Select(filter);
                DataRow[] EXOS = dtAllEXOS.Select(filter);
                DataRow[] othRows = dt.Select(filter);
                DataRow[] misRows = dt2.Select(filter);
                DataRow[] appRows = dt3.Select(filter);
                DataRow[] admRows = dt4.Select(filter);
                string st = "<span style='color:red;font-weight:bold'>Not Prepared</span>";
                int status = 0;
                if (HQ.Count() > 0)
                {
                    row["allowance"] = HQ[0]["allw"];
                }
                if (EXOS.Count() > 0)
                {
                    row["allowance1"] = EXOS[0]["allw"];
                }
                if (EX.Count() > 0)
                {
                    row["allowance_EX"] = EX[0]["allw"];
                }
                if (OS.Count() > 0)
                {
                    row["allowance_OS"] = OS[0]["allw"];
                }
                if (rows.Count() > 0)
                {
                    

                    row["fare"] = rows[0]["fare"];
                    st = rows[0]["Status"].ToString();
                    status = Convert.ToInt32(st);
                   
                    totClaimedAmnt = totClaimedAmnt + Convert.ToDouble(row["allowance"].ToString() == "" ? "0" : row["allowance"].ToString()) + Convert.ToDouble(row["allowance1"].ToString() == "" ? "0" : row["allowance1"].ToString()) + Convert.ToDouble(row["fare"].ToString() == "" ? "0" : row["fare"].ToString());
                    
                    totConfirmedAmnt = totConfirmedAmnt + Convert.ToDouble(row["allowance"].ToString() == "" ? "0" : row["allowance"].ToString()) + Convert.ToDouble(row["allowance1"].ToString() == "" ? "0" : row["allowance1"].ToString()) + Convert.ToDouble(row["fare"].ToString() == "" ? "0" : row["fare"].ToString());

                    if (rows[0]["level2_code"].ToString() == "")
                    {
                        totApprovedAmnt = Convert.ToDouble(rows[0]["level1"].ToString() == "" ? "0" : rows[0]["level1"].ToString());
                    }
                    else
                    {
                        totApprovedAmnt = Convert.ToDouble(rows[0]["level2"].ToString() == "" ? "0" : rows[0]["level2"].ToString());

                    }
                    
                }
                row["Status"] = st;
                if (misRows.Count() > 0)
                {
                    row["mis_Amt"] = misRows[0]["mis_Amt"];

                    totClaimedAmnt = totClaimedAmnt + Convert.ToDouble(row["mis_Amt"].ToString());
                    totApprovedAmnt = totApprovedAmnt + Convert.ToDouble(row["mis_Amt"].ToString());
                    totConfirmedAmnt = totConfirmedAmnt + Convert.ToDouble(row["mis_Amt"].ToString());
                }
                for (int i = 0; i < othRows.Count(); i++)
                {
                    row["Fixed_Column" + (i + 1)] = othRows[i]["Amt"];

                    totClaimedAmnt = totClaimedAmnt + Convert.ToDouble(othRows[i]["Amt"].ToString());
                    totApprovedAmnt = totApprovedAmnt + Convert.ToDouble(othRows[i]["Amt"].ToString());
                    totConfirmedAmnt = totConfirmedAmnt + Convert.ToDouble(othRows[i]["Amt"].ToString());
                }

                double iAdd = 0;
                double iDet = 0;
                for (int i = 0; i < admRows.Count(); i++)
                {
                    if (admRows[i]["typ"].ToString() == "0")
                    {
                        totConfirmedAmnt = totConfirmedAmnt - Convert.ToDouble(admRows[i]["amt"].ToString());
                        iDet = iDet + Convert.ToDouble(admRows[i]["amt"].ToString());
                    }
                    else if (admRows[i]["typ"].ToString() == "1")
                    {
                        totConfirmedAmnt = totConfirmedAmnt + Convert.ToDouble(admRows[i]["amt"].ToString());
                        iAdd = iAdd + Convert.ToDouble(admRows[i]["amt"].ToString());
                    }
                }

                double Final = iAdd - iDet;
               
                row["appAmnt"] = iAdd;
                row["deductAmnt"] = iDet;
               
                if (status == 2 || status == 8)
                {
                   
                    row["confirmAmnt"] = totConfirmedAmnt;
                }
               
                if (status > 0)
                    row["tot"] = totClaimedAmnt;
              


            }
            for (int i = 0; i < dt1.Rows.Count; i++)
            {
                grdExpense.Columns[13 + i].Visible = true;
                grdExpense.Columns[13 + i].HeaderText = dt1.Rows[i]["Expense_Parameter_Name"].ToString();

            }

            if (strRbnText != "")
            {
                DataSet ds1 = new DataSet();

                mainTable.DefaultView.RowFilter = " status in ('" + strRbnText + "') ";

                
            }


            grdExpense.Visible = true;
            grdExpense.DataSource = mainTable;
            grdExpense.DataBind();
           
            int K = 0;
            foreach (GridViewRow gridRow in grdExpense.Rows)
            {
                K += 1;
                
                HyperLink link = new HyperLink();
                Label lbl = new Label();
                Label lblSNo = (Label)gridRow.FindControl("lblSNo");
                Label name = (Label)gridRow.FindControl("lblSF_Name");
                Label code = (Label)gridRow.FindControl("lblSF_Code");
              

                DataSet dsSf = new DataSet();
                SalesForce sf1 = new SalesForce();
                dsSf = sf1.CheckSFNameVacant_Temp(code.Text, Convert.ToInt16(strMonth), Convert.ToInt16(strYear));

                if (dsSf.Tables[0].Rows.Count > 0)
                {
                    string[] strVacant = dsSf.Tables[0].Rows[0].ItemArray.GetValue(0).ToString().Split(',');

                    if (strVacant.Count() >= 2)
                    {
                        if ("( " + strVacant[0].Trim() + " )" != strVacant[1].Trim())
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
                   
                    lbl.Text = name.Text;
                }

                link.Text = "<span>" + lbl.Text + "</span>";

                
            }




        }
        else
        {
            grdExpense.DataSource = dsSubDivision;
            grdExpense.DataBind();
            
        }
    }

    protected void grdExpense_RowDataBound(object sender, GridViewRowEventArgs e)
    {


        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            string str = string.Empty;
            string con_Fare = string.Empty;
            string con_Mis = string.Empty;

            Label lblsfAll = (Label)e.Row.FindControl("lblsfAll");
            if (lblsfAll.Text != "")
            {
                DA += Convert.ToDouble(lblsfAll.Text);
            }
            Label lblsfAllEX = (Label)e.Row.FindControl("lblsfAllEX");
            if (lblsfAllEX.Text != "")
            {
                DAEX += Convert.ToDouble(lblsfAllEX.Text);
            }
            Label lblsfAllOS = (Label)e.Row.FindControl("lblsfAllOS");
            if (lblsfAllOS.Text != "")
            {
                DAOS += Convert.ToDouble(lblsfAllOS.Text);
            }
            Label lblFare = (Label)e.Row.FindControl("lblsfFare");
            if (lblFare.Text != "")
            {
                Fare += Convert.ToDouble(lblFare.Text);
            }

            Label lblmisamt = (Label)e.Row.FindControl("lblmisamt");
            if (lblmisamt.Text != "")
            {
                Miscellaneous += Convert.ToDouble(lblmisamt.Text);
            }

            Label lblAppliedAmnt = (Label)e.Row.FindControl("lblAppliedAmnt");
            if (lblAppliedAmnt.Text != "")
            {
                Applied += Convert.ToDouble(lblAppliedAmnt.Text);
            }

            Label lblAddDetAmnt = (Label)e.Row.FindControl("lblAddDetAmnt");
            if (lblAddDetAmnt.Text != "")
            {
                AddDet += Convert.ToDouble(lblAddDetAmnt.Text);
            }

            Label lblDetAmnt = (Label)e.Row.FindControl("lblDetAmnt");
            if (lblDetAmnt.Text != "")
            {
                Det += Convert.ToDouble(lblDetAmnt.Text);
            }
            Label lblConfirmAmnt = (Label)e.Row.FindControl("lblConfirmAmnt");
            if (lblConfirmAmnt.Text != "")
            {
                Confirm += Convert.ToDouble(lblConfirmAmnt.Text);
            }
        }

        if (e.Row.RowType == DataControlRowType.Footer)
        {
            Label ftlblAll = (Label)e.Row.FindControl("ftlblAll");
            if (DA != 0)
            {
                ftlblAll.Text = DA.ToString();
            }
            Label ftlblAllEX = (Label)e.Row.FindControl("ftlblAllEX");
            if (DAEX != 0)
            {
                ftlblAllEX.Text = DAEX.ToString();
            }
            Label ftlblAllOS = (Label)e.Row.FindControl("ftlblAllOS");
            if (DAOS != 0)
            {
                ftlblAllOS.Text = DAOS.ToString();
            }
            Label ftlblFare = (Label)e.Row.FindControl("ftlblFare");
            if (Fare != 0)
            {
                ftlblFare.Text = Fare.ToString();
            }

            Label ftlblmisamt = (Label)e.Row.FindControl("ftlblmisamt");
            if (Miscellaneous != 0)
            {
                ftlblmisamt.Text = Miscellaneous.ToString();
            }

            Label ftlblAppliedAmt = (Label)e.Row.FindControl("ftlblAppliedAmt");
            if (Applied != 0)
            {
                ftlblAppliedAmt.Text = Applied.ToString();
            }

            Label ftlblAddDetAmnt = (Label)e.Row.FindControl("ftlblAddDetAmnt");
            if (AddDet != 0)
            {
                ftlblAddDetAmnt.Text = AddDet.ToString();
            }

            Label ftlblConfirmAmnt = (Label)e.Row.FindControl("ftlblConfirmAmnt");
            if (Confirm != 0)
            {
                ftlblConfirmAmnt.Text = Confirm.ToString();
            }
        }



    }

    private string getMonthName(int iMonth)
    {
        string sReturn = string.Empty;

        if (iMonth == 1)
        {
            sReturn = "January";
        }
        else if (iMonth == 2)
        {
            sReturn = "February";
        }
        else if (iMonth == 3)
        {
            sReturn = "March";
        }
        else if (iMonth == 4)
        {
            sReturn = "April";
        }
        else if (iMonth == 5)
        {
            sReturn = "May";
        }
        else if (iMonth == 6)
        {
            sReturn = "June";
        }
        else if (iMonth == 7)
        {
            sReturn = "July";
        }
        else if (iMonth == 8)
        {
            sReturn = "August";
        }
        else if (iMonth == 9)
        {
            sReturn = "September";
        }
        else if (iMonth == 10)
        {
            sReturn = "October";
        }
        else if (iMonth == 11)
        {
            sReturn = "November";
        }
        else if (iMonth == 12)
        {
            sReturn = "December";
        }
        return sReturn;
    }
}