using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.Data;
using System.Collections;
using System.Configuration;
using Bus_EReport;
public partial class MasterFiles_MR_RptAutoExpense : System.Web.UI.Page
{
    bool isSavedPage  = false;
    string sfcode = "";
    string monthId = "";
    string yearID = "";
    string prdID = "";
    string divCode = "";
    string gt = "";
    Distance_calculation Exp = new Distance_calculation();
    protected void Page_Load(object sender, EventArgs e)
    {
        gt = grandTotalName.InnerHtml;
        sfcode = Request.QueryString["sf_code"].ToString();
        divCode = Session["div_code"].ToString();
        monthId = Request.QueryString["month"].ToString();
        yearID = Request.QueryString["year"].ToString();
        prdID = Request.QueryString["prdID"].ToString();
        mnthtxtId.InnerHtml = monthId;
        yrtxtId.InnerHtml = yearID;
        if (prdID == "1")
        {
            prdtxtId.InnerHtml = "1 to 15";
        }
        else
        {
            prdtxtId.InnerHtml = "16 to Remaining Days";
        }
        DataTable rt = Exp.getMgrAppr(divCode);
        if (rt.Rows.Count > 0)
        {
            if ("Y".Equals(rt.Rows[0]["Row_wise_textbox"].ToString()))
            {
                grdExpMain.Columns[10].Visible = true;
                grdExpMain.Columns[11].Visible = true;

            }
        }
        DataTable t1 = Exp.getSavedRecord_fortnight(monthId, yearID, sfcode,prdID);
        double totalAllowance = 0;
        double totalDistance = 0;
        double totalFare = 0;
        double totaddExp = 0;
        double grandTotal = 0;
        foreach (DataRow row in t1.Rows)
        {
            totalAllowance = totalAllowance + Convert.ToDouble(row["Allowance"].ToString());
            totalDistance = totalDistance + Convert.ToDouble(row["Distance"].ToString());
            totalFare = totalFare + Convert.ToDouble(row["Fare"].ToString());
            totaddExp = totaddExp + Convert.ToDouble(row["rw_amount"].ToString());
            grandTotal = grandTotal + Convert.ToDouble(row["Total"].ToString());
        }
        t1.Rows.Add();
        t1.Rows[t1.Rows.Count - 1]["Allowance"] = totalAllowance;
        t1.Rows[t1.Rows.Count - 1]["Distance"] = totalDistance;
        t1.Rows[t1.Rows.Count - 1]["Fare"] = totalFare;
        t1.Rows[t1.Rows.Count - 1]["rw_amount"] = totaddExp;
        t1.Rows[t1.Rows.Count - 1]["Total"] = grandTotal;


        misExp.Visible = true;
        grdExpMain.Visible = true;
        grdExpMain.DataSource = t1;
        grdExpMain.DataBind();
        //generateOtherExpControls(Exp);
        double otherExAmnt = 0;
            DataTable customExpTable = Exp.getSavedFixedExp_fortnight(monthId, yearID, sfcode,prdID); 
            otherExpGrid.DataSource = customExpTable;
            otherExpGrid.DataBind();
            foreach (DataRow r in customExpTable.Rows)
            {
                otherExAmnt = otherExAmnt + Convert.ToDouble(r["amount"].ToString());

            }
    
            DataTable dtExp = Exp.getSavedOtheExpRecord_fortnight(monthId, yearID, sfcode,prdID);
            expGrid.DataSource = dtExp;
            expGrid.DataBind();
            foreach(DataRow r in dtExp.Rows)
            {
                otherExAmnt = otherExAmnt + Convert.ToDouble(r["amt"].ToString());

            }
            DataTable adminExp = Exp.getSavedAdminExpRecord_fortnight(monthId, yearID, sfcode,prdID);
            adminExpGrid.DataSource = adminExp;
            adminExpGrid.DataBind();
            foreach (DataRow r in adminExp.Rows)
            {
                if (r["typ"].ToString() == "1")
                {
                    otherExAmnt = otherExAmnt + Convert.ToDouble(r["amt"].ToString());
                }
                else if(r["typ"].ToString() == "0")
                {
                    otherExAmnt = otherExAmnt - Convert.ToDouble(r["amt"].ToString());
                }

            }
            double tot = otherExAmnt + grandTotal;
            grandTotalName.InnerHtml = tot.ToString();
            DataTable t2 = Exp.getAdmnAdjustExp_fortnight(sfcode, monthId, yearID,prdID);

            if (t2.Rows.Count > 0)
            {
                isSavedPage = true;
                grandTotalName.InnerHtml = t2.Rows[0]["grand_total"].ToString();
            }
            Distance_calculation dsCa = new Distance_calculation();
            DataSet dsFileName = new DataSet();
            dsFileName = dsCa.getFileNamePath_fortnight(sfcode, monthId, yearID,prdID);
            if (dsFileName.Tables[0].Rows.Count > 0)
            {
                if (dsFileName.Tables[0].Rows[0][0].ToString() != "")
                {
                    aTagAttach.HRef = "~/" + dsFileName.Tables[0].Rows[0]["File_Path"].ToString();
                    string[] str = dsFileName.Tables[0].Rows[0]["File_Path"].ToString().Split('/');
                    lblViewAttach.Text = "Bills Download Here";
                    //imgViewAttach.Visible = true;
                }
                else
                {
                    divAttach.Visible = false;
                }

            }
      
    }
 
}