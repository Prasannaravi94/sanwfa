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
        if ("2".Equals(ds.Rows[0]["sf_type"].ToString()))
        {
            distview.Visible = false;
            distviewMGR.Visible = true;
          

        }
        else
        {
          
            distviewMGR.Visible = false;
        }

      
      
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
        if (tt.Rows.Count <= 0)
            generateEmptyOtherExpControls(Exp);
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

    private void generateOtherExpControls(Distance_calculation dist)
    {



        // DataTable t2 = dist.getSavedOtheExpRecord(monthId, yearID, sfcode);
        HtmlTable htmlTable = (HtmlTable)FindControl("tableId");
        DataTable t2 = dist.getAdmnAdjustExp_Weekly(sfcode, monthId, yearID,wkId1);

        for (int p = htmlTable.Rows.Count - 1; p > 0; p--)
        {
            htmlTable.Rows.RemoveAt(p);
        }
        double totAmnt = 0;
        for (int i = 0; i < t2.Rows.Count; i++)
        {

            HtmlTableRow r = new HtmlTableRow();


            DropDownList d1 = new DropDownList();
            d1.ID = "date_" + i;
            d1.CssClass = "date";
            //d1.Attributes.Add("onchange", "adminAdjustCalc(this,0)");

            d1.Items.Insert(0, new ListItem(" --Select-- ", "0"));

            int dateRange = 31;
            int currentMonth = Convert.ToInt32(monthId);
            int year = Convert.ToInt32(yearID);
            if (currentMonth == 8)
            {
                dateRange = 31;
            }
            else if ((currentMonth % 2) == 0)
            {
                dateRange = 30;
                if (currentMonth == 2)
                {
                    dateRange = 28;

                    if ((year % 400 == 0) || ((year % 4 == 0) && (year % 100 != 0)))
                    {
                        dateRange = 29;
                    }
                }

            }


            for (int j = 1; j <= dateRange; j++)
            {
                d1.Items.Insert(j, new ListItem(j + "", j + ""));
            }
            d1.SelectedValue = t2.Rows[i]["adminAdjDate"].ToString();
            HtmlTableCell cell11 = new HtmlTableCell();
            cell11.Controls.Add(d1);
            DataTable ds = Exp.getFieldForce(divcode, sfcode);
            DataTable otherExp1 = dist.getOthrExp(divcode, ds.Rows[0]["Designation_Code"].ToString());
            DropDownList d2 = new DropDownList();
            d2.ID = "misExpList_" + i;
            d2.CssClass = "misExpList";

            //d2.Attributes.Add("onchange", "adminAdjustCalc(this,0)");

            d2.Items.Insert(0, new ListItem(" --Select-- ", "0"));
            //d2.Items.Insert(1, new ListItem("exp1", "1"));
            //d2.Items.Insert(2, new ListItem("exp2", "2"));
            if (otherExp1.Rows.Count > 0)
            {
                foreach (DataRow row in otherExp1.Rows)
                {
                    ListItem list = new ListItem();
                    list.Text = row["Expense_Parameter_Name"].ToString();
                    list.Value = row["Expense_Parameter_Code"].ToString();
                    d2.Items.Add(list);
                }
                //otherExp.Items.Insert(0, new ListItem("  --Select--  ", "0"));
                //otherExp.DataTextField = "Expense_Parameter_Name";
            }
            d2.SelectedValue = t2.Rows[i]["Expense_Parameter_Code"].ToString();

            HtmlTableCell cell22 = new HtmlTableCell();
            cell22.Controls.Add(d2);

            r.Cells.Add(cell11);
            r.Cells.Add(cell22);

            DropDownList d = new DropDownList();
            d.ID = "Combovalue_" + i;
            d.CssClass = "Combovalue";
            d.Attributes.Add("onchange", "adminAdjustCalc(this,0)");
            //d.Attributes.AddAttributes("onchange", "adminAdjustCalc(this,0)");

            d.Items.Insert(0, new ListItem(" --Select-- ", "2"));
            d.Items.Insert(1, new ListItem("+", "1"));
            d.Items.Insert(2, new ListItem("-", "0"));
            string amnt = t2.Rows[i]["amt"].ToString();
            string rm = t2.Rows[i]["Paritulars"].ToString();
            if (rm == "0")
            {
                rm = "";
            }
            if (amnt == "0")
            {
                amnt = "";
            }
            string type = t2.Rows[i]["typ"].ToString();
            d.SelectedValue = type;


            if ("1".Equals(type))
            {
                if (amnt != "")
                {
                    totAmnt = totAmnt + Convert.ToDouble(amnt);
                }
            }
            else if ("0".Equals(type))
            {
                if (amnt != "")
                {
                    totAmnt = totAmnt - Convert.ToDouble(amnt);
                }
            }
            HtmlTableCell cell1 = new HtmlTableCell();
            cell1.Controls.Add(d);

            HtmlTableCell cell2 = new HtmlTableCell();
            TextBox box = new TextBox();
            Literal lit = new Literal();
            lit.Text = @"<input type='text' value='" + rm + "' name='tP' size='50' maxlength='50' class='textbox'  onkeydown='if(event.shiftKey==true && event.keyCode==9){this.parentNode.previousSibling.focus();return false}' style='width:90%;height:19px'/>";
            HtmlTable table = new HtmlTable();
            System.Text.StringBuilder sb = new System.Text.StringBuilder("");
            System.IO.StringWriter tw = new System.IO.StringWriter(sb);
            HtmlTextWriter hw = new HtmlTextWriter(tw);
            box.RenderControl(hw);
            cell2.Controls.Add(lit);
            r.Cells.Add(cell1);

            HtmlTableCell cell3 = new HtmlTableCell();
            TextBox box1 = new TextBox();
            lit = new Literal();
            lit.Text = @"<input type='text' value='" + amnt + "' name='tAmt' maxlength='50' onkeypress='_fNvALIDeNTRY(D,7)' onkeyup='adminAdjustCalc(this,0);' class='textbox' style='width:90%;height:19px;text-align:right' />";
            sb = new System.Text.StringBuilder("");
            tw = new System.IO.StringWriter(sb);
            hw = new HtmlTextWriter(tw);
            box1.RenderControl(hw);

            cell3.Controls.Add(lit);
            r.Cells.Add(cell3);
            r.Cells.Add(cell2);
            HtmlTableCell cell4 = new HtmlTableCell();
            Button b1 = new Button();
            lit = new Literal();
            lit.Text = @"<input type='button' id='btnadd' value=' + ' class='btnSave' onclick='_AdRowByCurrElem(this)' />";
            sb = new System.Text.StringBuilder("");
            tw = new System.IO.StringWriter(sb);
            hw = new HtmlTextWriter(tw);
            b1.RenderControl(hw);
            cell4.Controls.Add(lit);
            r.Cells.Add(cell4);
            HtmlTableCell cell5 = new HtmlTableCell();
            Button b2 = new Button();
            lit = new Literal();
            lit.Text = @"<input type='button' id='btndel' value=' - ' class='btnSave' onclick='DRForAdmin(this,this.parentNode.parentNode,1)' />";
            sb = new System.Text.StringBuilder("");
            tw = new System.IO.StringWriter(sb);
            hw = new HtmlTextWriter(tw);
            b2.RenderControl(hw);

            cell5.Controls.Add(lit);

            r.Cells.Add(cell5);

            htmlTable.Rows.Add(r);
        }
        hidtamtval.Value = totAmnt + "";

    }

    private void generateEmptyOtherExpControls(Distance_calculation dist)
    {
        // DataTable t2 = dist.getSavedOtheExpRecord(monthId, yearID, sfcode);
        HtmlTable htmlTable = (HtmlTable)FindControl("tableId");
        DataTable t2 = dist.getAdmnAdjustExp_Weekly(sfcode, monthId, yearID,wkId1);

        for (int p = htmlTable.Rows.Count - 1; p > 0; p--)
        {
            htmlTable.Rows.RemoveAt(p);
        }
        //int totAmnt = 0;
        //for (int i = 0; i < t2.Rows.Count; i++)
        //{

        HtmlTableRow r = new HtmlTableRow();


        DropDownList d1 = new DropDownList();
        d1.ID = "date_" + 0;
        d1.CssClass = "date";
        //d1.Attributes.Add("onchange", "adminAdjustCalc(this,0)");

        d1.Items.Insert(0, new ListItem(" --Select-- ", "0"));

        int dateRange = 31;
        int currentMonth = Convert.ToInt32(monthId);
        int year = Convert.ToInt32(yearID);
        if (currentMonth == 8)
        {
            dateRange = 31;
        }
        else if ((currentMonth % 2) == 0)
        {
            dateRange = 30;
            if (currentMonth == 2)
            {
                dateRange = 28;

                if ((year % 400 == 0) || ((year % 4 == 0) && (year % 100 != 0)))
                {
                    dateRange = 29;
                }
            }

        }


        for (int j = 1; j <= dateRange; j++)
        {
            d1.Items.Insert(j, new ListItem(j + "", j + ""));
        }
        //d1.SelectedValue = t2.Rows[i]["adminAdjDate"].ToString();
        HtmlTableCell cell11 = new HtmlTableCell();
        cell11.Controls.Add(d1);
        DataTable ds = Exp.getFieldForce(divcode, sfcode);
        DataTable otherExp1 = dist.getOthrExp(divcode, ds.Rows[0]["Designation_Code"].ToString());
        DropDownList d2 = new DropDownList();
        d2.ID = "misExpList_" + 0;
        d2.CssClass = "misExpList";

        //d2.Attributes.Add("onchange", "adminAdjustCalc(this,0)");

        d2.Items.Insert(0, new ListItem(" --Select-- ", "0"));
        //d2.Items.Insert(1, new ListItem("exp1", "1"));
        //d2.Items.Insert(2, new ListItem("exp2", "2"));
        if (otherExp1.Rows.Count > 0)
        {
            foreach (DataRow row in otherExp1.Rows)
            {
                ListItem list = new ListItem();
                list.Text = row["Expense_Parameter_Name"].ToString();
                list.Value = row["Expense_Parameter_Code"].ToString();
                d2.Items.Add(list);
            }
            //otherExp.Items.Insert(0, new ListItem("  --Select--  ", "0"));
            //otherExp.DataTextField = "Expense_Parameter_Name";
        }
        //d2.SelectedValue = t2.Rows[i]["Expense_Parameter_Code"].ToString();

        HtmlTableCell cell22 = new HtmlTableCell();
        cell22.Controls.Add(d2);

        r.Cells.Add(cell11);
        r.Cells.Add(cell22);

        DropDownList d = new DropDownList();
        d.ID = "Combovalue_" + 0;
        d.CssClass = "Combovalue";
        d.Attributes.Add("onchange", "adminAdjustCalc(this,0)");
        //d.Attributes.AddAttributes("onchange", "adminAdjustCalc(this,0)");

        d.Items.Insert(0, new ListItem(" --Select-- ", "2"));
        d.Items.Insert(1, new ListItem("+", "1"));
        d.Items.Insert(2, new ListItem("-", "0"));
        /*string amnt = t2.Rows[i]["amt"].ToString();
        string rm = t2.Rows[i]["Paritulars"].ToString();
        if (rm == "0")
        {
            rm = "";
        }
        if (amnt == "0")
        {
            amnt = "";
        }
        string type = t2.Rows[i]["typ"].ToString();
        d.SelectedValue = type;


        if ("1".Equals(type))
        {
            totAmnt = totAmnt + Convert.ToInt32(amnt);
        }
        else if ("0".Equals(type))
        {
            totAmnt = totAmnt - Convert.ToInt32(amnt);
        }*/
        HtmlTableCell cell1 = new HtmlTableCell();
        cell1.Controls.Add(d);

        HtmlTableCell cell2 = new HtmlTableCell();
        TextBox box = new TextBox();
        Literal lit = new Literal();
        lit.Text = @"<input type='text' value='" + "" + "' name='tP' size='50' maxlength='50' class='textbox'  onkeydown='if(event.shiftKey==true && event.keyCode==9){this.parentNode.previousSibling.focus();return false}' style='width:90%;height:19px'/>";
        HtmlTable table = new HtmlTable();
        System.Text.StringBuilder sb = new System.Text.StringBuilder("");
        System.IO.StringWriter tw = new System.IO.StringWriter(sb);
        HtmlTextWriter hw = new HtmlTextWriter(tw);
        box.RenderControl(hw);


        cell2.Controls.Add(lit);
        r.Cells.Add(cell1);

        HtmlTableCell cell3 = new HtmlTableCell();
        TextBox box1 = new TextBox();
        lit = new Literal();
        lit.Text = @"<input type='text' value='" + "" + "' name='tAmt' maxlength='50' onkeypress='_fNvALIDeNTRY(D,7)' onkeyup='adminAdjustCalc(this,0);' class='textbox' style='width:90%;height:19px;text-align:right' />";
        sb = new System.Text.StringBuilder("");
        tw = new System.IO.StringWriter(sb);
        hw = new HtmlTextWriter(tw);
        box1.RenderControl(hw);

        cell3.Controls.Add(lit);
        r.Cells.Add(cell3);
        r.Cells.Add(cell2);
        HtmlTableCell cell4 = new HtmlTableCell();
        Button b1 = new Button();
        lit = new Literal();
        lit.Text = @"<input type='button' id='btnadd' value=' + ' class='btnSave' onclick='_AdRowByCurrElem(this)' />";
        sb = new System.Text.StringBuilder("");
        tw = new System.IO.StringWriter(sb);
        hw = new HtmlTextWriter(tw);
        b1.RenderControl(hw);
        cell4.Controls.Add(lit);
        r.Cells.Add(cell4);
        HtmlTableCell cell5 = new HtmlTableCell();
        Button b2 = new Button();
        lit = new Literal();
        lit.Text = @"<input type='button' id='btndel' value=' - ' class='btnSave' onclick='DRForAdmin(this,this.parentNode.parentNode,1)' />";
        sb = new System.Text.StringBuilder("");
        tw = new System.IO.StringWriter(sb);
        hw = new HtmlTextWriter(tw);
        b2.RenderControl(hw);

        cell5.Controls.Add(lit);

        r.Cells.Add(cell5);

        htmlTable.Rows.Add(r);
        //}
        hidtamtval.Value = "0";

    }
    protected override void OnLoadComplete(EventArgs e)
    {
        if (isSavedPage)
        {
            Distance_calculation dist = new Distance_calculation();
            generateOtherExpControls(dist);
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {

        saveData(true);
        string close = @"<script type='text/javascript'>
                                window.returnValue = true;
                                window.close();
                                </script>";
        base.Response.Write(close);

        //Response.Redirect("RptAutoExpense_Approve.aspx");

    }
    protected void btnField_Click(object sender, EventArgs e)
    {
        DataTable ds = Exp.getFieldForce(divcode, sfcode);
        string dt3 = ds.Rows[0]["sf_joining_date"].ToString();
        Exp.deleteAllExpenseSavedRecord_Weekly(monthId, yearID, sfcode, dt3, wkId1);
        string close = @"<script type='text/javascript'>
                                window.returnValue = true;
                                window.close();
                                </script>";
        base.Response.Write(close);

        // Response.Redirect("RptAutoExpense_Approve.aspx");
    }
    protected void btnSaveDraft_Click(object sender, EventArgs e)
    {

        saveData(false);
        string close = @"<script type='text/javascript'>
                                window.returnValue = true;
                                window.close();
                                </script>";
        base.Response.Write(close);

        //Response.Redirect("RptAutoExpense_Approve.aspx");

    }

    private void saveData(bool flag)
    {


        isSavedPage = true;
        int iReturn = -1;
        HiddenField otherExpValues = (HiddenField)FindControl("otherExpValues");
        //rmks = approveTextId.InnerText;
        // String gt = grandTotalName.InnerHtml;
        DataTable ds = Exp.getFieldForce(divcode, sfcode);
        string dt3 = ds.Rows[0]["sf_joining_date"].ToString();
        iReturn = Exp.deleteAdminAdjustExp_Weekly(sfcode, monthId, yearID,dt3,wkId1);
        string[] splitVal = otherExpValues.Value.Split('~');

        string[] pert = splitVal[0].Split(',');
        string[] amount = splitVal[1].Split(',');
        string[] op = splitVal[2].Split(',');
        string[] date = splitVal[4].Split(',');
        string[] misExpVal = splitVal[5].Split(',');

        iReturn = Exp.updateHeadFlg_Weekly(flag ? "2" : "3", sfcode, monthId, yearID, rmks,dt3,wkId1);
        for (int p = 0; p < op.Length; p++)
        {
            string[] e = op[p].Split('=');
            string[] dateVal = date[p].Split('=');
            string[] misExp = misExpVal[p].Split('=');
            iReturn = Exp.addAdminAdjustmentExpRecord_Weekly(dateVal[0], misExp[0], misExp[1], e[0], pert[p] == "" ? "0" : pert[p], amount[p] == "" ? "0" : amount[p], splitVal[3], sfcode, monthId, yearID,dt3,wkId1);
        }
        if (iReturn > 0)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');</script>");
        }
    }
}