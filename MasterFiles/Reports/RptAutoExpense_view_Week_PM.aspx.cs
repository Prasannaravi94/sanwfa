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
    bool isSavedPage = false;
    string sfcode = "";
    string monthId = "";
    string yearID = "";
    string divcode = "";
    string wkId1 = "";
    string gt = "";
    string rmks;
    string rmks1;
    Hashtable months = new Hashtable();
    Distance_calculation Exp = new Distance_calculation();
    protected void Page_Load(object sender, EventArgs e)
    {
        rmks = approveTextId.InnerText;
        rmks1 = lblrmks1.InnerText;
        months.Add("1", "January");
        months.Add("2", "Feb");
        months.Add("3", "March");
        months.Add("4", "April");
        months.Add("5", "May");
        months.Add("6", "June");
        months.Add("7", "July");
        months.Add("8", "August");
        months.Add("9", "Sept");
        months.Add("10", "October");
        months.Add("11", "November");
        months.Add("12", "Decemeber");

        gt = grandTotalName.InnerHtml;
        sfcode = Request.QueryString["sf_code"].ToString();
        divcode = Request.QueryString["divCode"].ToString();
        sfCode.Value = sfcode;
        divCode.Value = divcode;
        monthId = Request.QueryString["monthId"].ToString();
        yearID = Request.QueryString["yearID"].ToString();
        wkId1 = Request.QueryString["wkId"].ToString();

        DataTable rt = Exp.getMgrAppr(divcode);
        if (rt.Rows.Count > 0)
        {
            if ("Y".Equals(rt.Rows[0]["Row_wise_textbox"].ToString()))
            {
                grdExpMain.Columns[10].Visible = true;
                grdExpMain.Columns[11].Visible = true;

            }
        }



        mnthtxtId.InnerHtml = months[Request.QueryString["monthId"].ToString()].ToString();
        yrtxtId.InnerHtml = Request.QueryString["yearID"].ToString();
        wkId.InnerHtml = Request.QueryString["wkId"].ToString();
        DataTable ds = Exp.getFieldForce(divcode, sfcode);
       

      
      
            fieldforceId.InnerHtml = "Fieldforce Name :" + ds.Rows[0]["sf_name"].ToString();
            empid1.InnerHtml = "Employee Code :" + ds.Rows[0]["Employee_Id"].ToString();
       
        hqId.InnerHtml = "HQ :" + ds.Rows[0]["sf_hq"].ToString();
        empId.InnerHtml = "Designation :" + ds.Rows[0]["sf_designation_short_name"].ToString();
        DivId.InnerHtml = "Division Name :" + ds.Rows[0]["Division_name"].ToString();
        StsId.InnerHtml = "Status :" + ds.Rows[0]["Fieldforce_Type1"].ToString();
        Confirmdt.InnerHtml = "Confirmed date :" + ds.Rows[0]["sf_date_confirm"].ToString();
        DataTable plusMinus = Exp.getPlusMinusDesig(sfcode, divcode);
        DataTable adminExp = Exp.getSavedAdminExpRecord_Weekly(monthId, yearID, sfcode, wkId1);

        adminExpGrid.DataSource = adminExp;
        adminExpGrid.DataBind();
        DataTable headerDataSet = Exp.getSavedHeadRecord_weekly(monthId, yearID, sfcode,wkId1);
        if (headerDataSet.Rows.Count > 0)
        {
            string rms = headerDataSet.Rows[0]["Admin_Remarks"].ToString();
            approveTextId.InnerText = rms;
            lblrmks1.InnerText = rms;
        }
        string dt3 = ds.Rows[0]["sf_joining_date"].ToString();
        DataTable t1 = Exp.getSavedRecord_Weekly(monthId, yearID, sfcode,dt3,wkId1);
        double totalAllowance = 0;
        double totalDistance = 0;
        double totalFare = 0;
        double totalAdd = 0;
        double grandTotal = 0;
       
        foreach (DataRow row in t1.Rows)
        {


            totalAllowance = totalAllowance + Convert.ToDouble(row["Allowance"].ToString());
            totalDistance = totalDistance + Convert.ToDouble(row["Distance"].ToString());
            totalFare = totalFare + Convert.ToDouble(row["Fare"].ToString());
            totalAdd = totalAdd + Convert.ToDouble(row["rw_amount"].ToString());
            grandTotal = grandTotal + Convert.ToDouble(row["Total"].ToString());
            if (frmTovalues.Value == "")
                frmTovalues.Value = row["frmTovalues"].ToString();

            else
                frmTovalues.Value = frmTovalues.Value + "#" + row["frmTovalues"].ToString();


        }
        t1.Rows.Add();
        t1.Rows[t1.Rows.Count - 1]["Allowance"] = totalAllowance;
        t1.Rows[t1.Rows.Count - 1]["Distance"] = totalDistance;
        t1.Rows[t1.Rows.Count - 1]["Fare"] = totalFare;
        t1.Rows[t1.Rows.Count - 1]["rw_amount"] = totalAdd;
        t1.Rows[t1.Rows.Count - 1]["Total"] = grandTotal;


        misExp.Visible = true;
        grdExpMain.Visible = true;
        grdExpMain.DataSource = t1;
        grdExpMain.DataBind();
        foreach (GridViewRow gridRow in grdExpMain.Rows)
        {
            Label lblCat = (Label)gridRow.FindControl("lblCat");
            Label lblWorkType = (Label)gridRow.FindControl("lblWorkType");
            //Label lblDistance = (Label)gridRow.FindControl("lblDistance");
            HiddenField hdndt = (HiddenField)gridRow.FindControl("adateHidden");
            HiddenField placehdn = (HiddenField)gridRow.FindControl("placehdn");
            HiddenField blhdn = (HiddenField)gridRow.FindControl("blhdn");
            HiddenField mshdn = (HiddenField)gridRow.FindControl("mshdn");

           


            //if (hdndt.Value != "" && placehdn.Value != "mtVal")
                if (hdndt.Value != "")
                {
                    HtmlTable mtTable = ((HtmlTable)gridRow.FindControl("MT_table"));
                    HtmlTable lbTable = ((HtmlTable)gridRow.FindControl("tableId2"));
                    HtmlTable meTable = ((HtmlTable)gridRow.FindControl("tableId3"));

                    String mt = placehdn.Value;
                    String[] vals = mt.Split('$');
                    String lb = blhdn.Value;
                    String[] lbVals = lb.Split('$');
                    String me = mshdn.Value;
                    String[] meVals = me.Split('$');
                    //String[] vals={"f1~t1~bus~10","f2~t2~bus~12","f3~t3~bus~11"};
                    //String[] lbVals = { "Lunch~100~test", "Lunch~100~test"};
                    //String[] meVals = { "test~10", "test~110", "test~12" };

                    if (placehdn.Value != "mtVal")
                    {
                        getMTTable(mtTable, vals);
                    }
                    if (blhdn.Value != "lbVal")
                    {
                        getLBTable(lbTable, lbVals);
                    }
                    if (mshdn.Value != "meVal")
                    {
                        getMETable(meTable, meVals);
                    }
                }
            
        }
        DataTable tt = Exp.getAdmnAdjustExp_Weekly(sfcode, monthId, yearID,wkId1);
     
        double otherExAmnt = 0;
       
        double tot = otherExAmnt + grandTotal;
        grandTotalName.InnerHtml = tot.ToString();
        DataTable t2 = Exp.getAdmnAdjustExp_Weekly(sfcode, monthId, yearID,wkId1);
        double adminExpSum = 0;
        foreach (DataRow r in t2.Rows)
        {
            if (r["typ"].ToString() == "1")
            {
                adminExpSum = adminExpSum + Convert.ToDouble(r["amt"].ToString());
            }
            else if (r["typ"].ToString() == "0")
            {
                adminExpSum = adminExpSum - Convert.ToDouble(r["amt"].ToString());
            }

        }

        if (t2.Rows.Count > 0)
        {
            isSavedPage = true;
            grandTotalName.InnerHtml = (tot + adminExpSum).ToString();
        }
        else
        {
            grandTotalName.InnerHtml = tot.ToString();
        }
        //if (t2.Rows.Count > 0)
        //{
        //    isSavedPage = true;
        //    grandTotalName.InnerHtml = t2.Rows[0]["grand_total"].ToString();
        //}

        Distance_calculation dsCa = new Distance_calculation();
        DataSet dsFileName = new DataSet();
        dsFileName = dsCa.getFileNamePath_Weekly(sfcode, monthId, yearID,wkId1);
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
    private void addColStyle(HtmlTableCell cell)
    {
        cell.Style.Add(HtmlTextWriterStyle.BorderColor, "#9AA3A9");

        cell.Style.Add(HtmlTextWriterStyle.BorderWidth, "1px");
        cell.Style.Add(HtmlTextWriterStyle.BorderStyle, "Solid");
        cell.Style.Add(HtmlTextWriterStyle.Padding, "10");

    }
    private void addHeaderColStyle(HtmlTableCell cell)
    {
        cell.Style.Add(HtmlTextWriterStyle.BorderColor, "#9AA3A9");
        cell.Style.Add(HtmlTextWriterStyle.BackgroundColor, "white");
        cell.Style.Add(HtmlTextWriterStyle.BorderWidth, "1px");
        cell.Style.Add(HtmlTextWriterStyle.FontWeight, "bold");
        cell.Style.Add(HtmlTextWriterStyle.BorderStyle, "Solid");
        cell.Style.Add(HtmlTextWriterStyle.Padding, "10");

    }
    private HtmlTable getMTTable(HtmlTable htmlTable, String[] vals)
    {

        for (int p = htmlTable.Rows.Count - 1; p >= 0; p--)
        {
            if (htmlTable.Rows.Count > 0)
                htmlTable.Rows.RemoveAt(p);
            else
            {
                //generateOtherExpListData(otherExp1);
            }

        }
        
        HtmlTableRow r = new HtmlTableRow();
        HtmlTableCell cell1 = new HtmlTableCell();
        Label label = new Label();
        label.Text = "From";
        addHeaderColStyle(cell1);
        cell1.Controls.Add(label);
        addColStyle(cell1);

        HtmlTableCell cell2 = new HtmlTableCell();
        label = new Label();
        label.Text = "To";
        addHeaderColStyle(cell2);
        cell2.Controls.Add(label);
        addColStyle(cell2);


        HtmlTableCell cell3 = new HtmlTableCell();
        label = new Label();
        label.Text = "Mode of Travel";
        addHeaderColStyle(cell3);
        cell3.Controls.Add(label);
        addColStyle(cell3);
        cell3.NoWrap = true;

        HtmlTableCell cell4 = new HtmlTableCell();
        label = new Label();
        label.Text = "Fare";
        addHeaderColStyle(cell4);
        cell4.Controls.Add(label);
        addColStyle(cell4);

        r.Cells.Add(cell1);
        r.Cells.Add(cell2);
        r.Cells.Add(cell3);
        r.Cells.Add(cell4);
        htmlTable.Rows.Add(r);

        foreach (String val in vals)
        {
            String[] rowVal = val.Split('~');


            //HtmlTable htmlTable = new HtmlTable();
            r = new HtmlTableRow();
            cell1 = new HtmlTableCell();
            label = new Label();
            label.Text = rowVal[0] != null ? rowVal[0] : "";
            cell1.Controls.Add(label);
            addColStyle(cell1);

            cell2 = new HtmlTableCell();
            label = new Label();
            label.Text = rowVal[1] != null ? rowVal[1] : "";
            cell2.Controls.Add(label);
            addColStyle(cell2);


            cell3 = new HtmlTableCell();
            label = new Label();
            label.Text = rowVal[2] != null ? rowVal[2] : "";
            cell3.Controls.Add(label);
            addColStyle(cell3);

            cell4 = new HtmlTableCell();
            label = new Label();
            label.Text = rowVal[3] != null ? rowVal[3] : "";
            cell4.Controls.Add(label);
            addColStyle(cell4);

            r.Cells.Add(cell1);
            r.Cells.Add(cell2);
            r.Cells.Add(cell3);
            r.Cells.Add(cell4);
            htmlTable.Rows.Add(r);
        }
        return htmlTable;

    }
    private HtmlTable getLBTable(HtmlTable htmlTable, String[] vals)
    {

        for (int p = htmlTable.Rows.Count - 1; p >= 0; p--)
        {
            if (htmlTable.Rows.Count > 0)
                htmlTable.Rows.RemoveAt(p);
            else
            {
                //generateOtherExpListData(otherExp1);
            }

        }
        //HtmlTable htmlTable = new HtmlTable();
        HtmlTableRow r = new HtmlTableRow();
        HtmlTableCell cell1 = new HtmlTableCell();
        Label label = new Label();
        label.Text = "Menu";
        addHeaderColStyle(cell1);
        cell1.Controls.Add(label);
        addColStyle(cell1);

        HtmlTableCell cell2 = new HtmlTableCell();
        label = new Label();
        label.Text = "Amount";
        addHeaderColStyle(cell2);
        cell2.Controls.Add(label);
        addColStyle(cell2);


        HtmlTableCell cell3 = new HtmlTableCell();
        label = new Label();
        label.Text = "Comments";
        addHeaderColStyle(cell3);
        cell3.Controls.Add(label);
        addColStyle(cell3);

        r.Cells.Add(cell1);
        r.Cells.Add(cell2);
        r.Cells.Add(cell3);
        htmlTable.Rows.Add(r);

        foreach (String val in vals)
        {
            String[] rowVal = val.Split('~');


            //HtmlTable htmlTable = new HtmlTable();
            r = new HtmlTableRow();
            cell1 = new HtmlTableCell();
            label = new Label();
            label.Text = rowVal[0] != null ? rowVal[0] : "";
            cell1.Controls.Add(label);
            addColStyle(cell1);

            cell2 = new HtmlTableCell();
            label = new Label();
            label.Text = rowVal[1] != null ? rowVal[1] : "";
            cell2.Controls.Add(label);
            addColStyle(cell2);


            cell3 = new HtmlTableCell();
            label = new Label();
            label.Text = rowVal[2] != null ? rowVal[2] : "";
            cell3.Controls.Add(label);
            addColStyle(cell3);

            r.Cells.Add(cell1);
            r.Cells.Add(cell2);
            r.Cells.Add(cell3);
            htmlTable.Rows.Add(r);
        }
        return htmlTable;

    }

    private HtmlTable getMETable(HtmlTable htmlTable, String[] vals)
    {

        for (int p = htmlTable.Rows.Count - 1; p >= 0; p--)
        {
            if (htmlTable.Rows.Count > 0)
                htmlTable.Rows.RemoveAt(p);
            else
            {
                //generateOtherExpListData(otherExp1);
            }

        }
        //HtmlTable htmlTable = new HtmlTable();
        HtmlTableRow r = new HtmlTableRow();
        HtmlTableCell cell1 = new HtmlTableCell();
        Label label = new Label();
        label.Text = "Description";
        addHeaderColStyle(cell1);
        cell1.Controls.Add(label);
        addColStyle(cell1);

        HtmlTableCell cell2 = new HtmlTableCell();
        label = new Label();
        label.Text = "Amount";
        addHeaderColStyle(cell2);
        cell2.Controls.Add(label);
        addColStyle(cell2);


        r.Cells.Add(cell1);
        r.Cells.Add(cell2);
        htmlTable.Rows.Add(r);

        foreach (String val in vals)
        {
            String[] rowVal = val.Split('~');


            //HtmlTable htmlTable = new HtmlTable();
            r = new HtmlTableRow();
            cell1 = new HtmlTableCell();
            label = new Label();
            label.Text = rowVal[0] != null ? rowVal[0] : "";
            cell1.Controls.Add(label);
            addColStyle(cell1);

            cell2 = new HtmlTableCell();
            label = new Label();
            label.Text = rowVal[1] != null ? rowVal[1] : "";
            cell2.Controls.Add(label);
            addColStyle(cell2);

            r.Cells.Add(cell1);
            r.Cells.Add(cell2);
            htmlTable.Rows.Add(r);
        }
        return htmlTable;

    }

    

   
    
}