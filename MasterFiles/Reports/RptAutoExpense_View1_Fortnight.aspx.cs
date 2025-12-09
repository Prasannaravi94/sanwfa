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
    string divCode = "";
    string prdID = "";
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
        divCode = Request.QueryString["divCode"].ToString();
        monthId = Request.QueryString["monthId"].ToString();
        yearID = Request.QueryString["yearID"].ToString();
        prdID = Request.QueryString["prdId"].ToString();
        mnthtxtId.InnerHtml = months[Request.QueryString["monthId"].ToString()].ToString();
        yrtxtId.InnerHtml = Request.QueryString["yearID"].ToString();
        if (prdID == "1")
        {
            prdtxtId.InnerHtml = "1 To 15";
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
        DataTable ds = Exp.getFieldForce(divCode, sfcode);

		 if ("2".Equals(ds.Rows[0]["sf_type"].ToString()))
            {
                grdExpMain.Columns[7].Visible = false;
				grdExpMain.Columns[10].Visible = true;
                grdExpMain.Columns[11].Visible = true;
                

            }
         DataSet dsSf = new DataSet();
         SalesForce sf1 = new SalesForce();
         dsSf = sf1.CheckSFNameVacant_Temp(sfcode, Convert.ToInt16(monthId), Convert.ToInt16(yearID));

         if (dsSf.Tables[0].Rows.Count > 0)
         {
             string[] strVacant = dsSf.Tables[0].Rows[0].ItemArray.GetValue(0).ToString().Split(',');

             if (strVacant.Count() >= 2)
             {
                 if ("( " + strVacant[0].Trim() + " )" != strVacant[1].Trim())
                 {
                     fieldforceId.InnerHtml = "Fieldforce Name :" + strVacant[0] + "<span style='color: red;'>" + strVacant[1] + "</span>" + "<span style='color: red;'>" + dsSf.Tables[0].Rows[0].ItemArray.GetValue(1).ToString() + "</span>";
                 }
                 else
                 {
                     fieldforceId.InnerHtml = "Fieldforce Name :" + strVacant[0];
                 }
             }
             else
             {
                 fieldforceId.InnerHtml = "Fieldforce Name :" + dsSf.Tables[0].Rows[0].ItemArray.GetValue(0) + "<span style='color: red;'>" + dsSf.Tables[0].Rows[0].ItemArray.GetValue(1).ToString() + "</span>";
             }

             if (dsSf.Tables[0].Rows[0][2].ToString() != "")
             {
                 fieldforceId.InnerHtml = "Fieldforce Name :" + "<span style='color: red;'> " + dsSf.Tables[0].Rows[0].ItemArray.GetValue(2) + " </span>";

             }
             empid1.InnerHtml = "Employee Code :" + ds.Rows[0]["Employee_Id"].ToString();
         }
         else
         {
             
             fieldforceId.InnerHtml = "Fieldforce Name :" + ds.Rows[0]["sf_name"].ToString();
             empid1.InnerHtml = "Employee Code :" + ds.Rows[0]["Employee_Id"].ToString();
         }
       
        hqId.InnerHtml = "HQ :" + ds.Rows[0]["sf_hq"].ToString();
        empId.InnerHtml = "Designation :" + ds.Rows[0]["sf_designation_short_name"].ToString();
        DataTable adminExp = Exp.getSavedAdminExpRecord1_fortnight(monthId, yearID, sfcode, prdID);
        adminExpGrid.DataSource = adminExp;
        adminExpGrid.DataBind();
        DataTable headerDataSet = Exp.getSavedHeadRecord_fortnight(monthId, yearID, sfcode,prdID);
        if (headerDataSet.Rows.Count > 0)
        {
            string rms = headerDataSet.Rows[0]["Admin_Remarks"].ToString();
            approveTextId.InnerText = rms;
            lblrmks1.InnerText = rms;
        }
        DataTable t1 = Exp.getSavedRecord_fortnight(monthId, yearID, sfcode, prdID);
        double totalAllowance = 0;
        double totalDistance = 0;
        double totalFare = 0;
        double grandTotal = 0;
        twdid.Visible = true;
        DataTable TD = Exp.TWD_fortNight(sfcode, monthId, yearID,prdID);
        twd.InnerHtml = TD.Rows[0]["cnt"].ToString();
        DataTable FW = Exp.FW_fortNight(sfcode, monthId, yearID,prdID);
        fw.InnerHtml = FW.Rows[0]["cnt"].ToString();
        DataTable HQ = Exp.THQ_fortNight(sfcode, monthId, yearID,prdID);
        hhq.InnerHtml = HQ.Rows[0]["cnt"].ToString();
        DataTable EX = Exp.TEX_fortNight(sfcode, monthId, yearID,prdID);
        eex.InnerHtml = EX.Rows[0]["cnt"].ToString();
        DataTable OS = Exp.TOS_fortNight(sfcode, monthId, yearID,prdID);
        oos.InnerHtml = OS.Rows[0]["cnt"].ToString();
        DataTable drsmet = Exp.Drsmet_fortNight(sfcode, monthId, yearID,prdID);
        met.InnerHtml = drsmet.Rows[0]["metcnt"].ToString();
        made.InnerHtml = drsmet.Rows[0]["madecnt"].ToString();
        cavg.InnerHtml = drsmet.Rows[0]["calavg"].ToString();
        foreach (DataRow row in t1.Rows)
        {
            totalAllowance = totalAllowance + Convert.ToDouble(row["Allowance"].ToString());
            totalDistance = totalDistance + Convert.ToDouble(row["Distance"].ToString());
            totalFare = totalFare + Convert.ToDouble(row["Fare"].ToString());
            grandTotal = grandTotal + Convert.ToDouble(row["Total"].ToString());
        }
        t1.Rows.Add();
        t1.Rows[t1.Rows.Count - 1]["Allowance"] = totalAllowance;
        t1.Rows[t1.Rows.Count - 1]["Distance"] = totalDistance;
        t1.Rows[t1.Rows.Count - 1]["Fare"] = totalFare;
        t1.Rows[t1.Rows.Count - 1]["Total"] = grandTotal;


        misExp.Visible = true;
        grdExpMain.Visible = true;
        grdExpMain.DataSource = t1;
        grdExpMain.DataBind();
        DataTable tt = Exp.getAdmnAdjustExp_fortnight(sfcode, monthId, yearID,prdID);
        if(tt.Rows.Count<=0)
            generateEmptyOtherExpControls(Exp);
        double otherExAmnt = 0;
        DataTable customExpTable = Exp.getSavedFixedExp_fortnight(monthId, yearID, sfcode,prdID); 
            otherExpGrid.DataSource = customExpTable;
            otherExpGrid.DataBind();
            foreach (DataRow r in customExpTable.Rows)
            {
                otherExAmnt = otherExAmnt + Convert.ToDouble(r["amount"].ToString());

            }

            DataTable dtExp = Exp.getSavedOtheExpRecord_fortnight(monthId, yearID, sfcode, prdID);
            expGrid.DataSource = dtExp;
            expGrid.DataBind();
            foreach(DataRow r in dtExp.Rows)
            {
                otherExAmnt = otherExAmnt + Convert.ToDouble(r["amt"].ToString());

            }
            double tot = otherExAmnt + grandTotal;

            DataTable t2 = Exp.getAdmnAdjustExp_fortnight(sfcode, monthId, yearID, prdID);
        double adminExpSum=0;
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

            Distance_calculation dsCa = new Distance_calculation();
            DataSet dsFileName = new DataSet();
            dsFileName = dsCa.getFileNamePath_fortnight(sfcode, monthId, yearID, prdID);
            if (dsFileName.Tables[0].Rows.Count > 0)
            {
                if (dsFileName.Tables[0].Rows[0][0].ToString() != "")
                {
                    aTagAttach.HRef = "~/" + dsFileName.Tables[0].Rows[0]["File_Path"].ToString();
                    string[] str = dsFileName.Tables[0].Rows[0]["File_Path"].ToString().Split('/');
                    lblViewAttach.Text = "Bills Download Here";
                    
                }
                else
                {
                    divAttach.Visible = false;
                }

            }
      
    }


 private void generateOtherExpControls(Distance_calculation dist)
 {



    
     HtmlTable htmlTable = (HtmlTable)FindControl("tableId");
     DataTable t2 = dist.getAdmnAdjustExp_fortnight(sfcode, monthId, yearID,prdID);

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
         int currentMonth=Convert.ToInt32(monthId);
         int year = Convert.ToInt32(yearID);
         if (currentMonth == 8)
         {
             dateRange = 31;
         }
         else if ((currentMonth%2)==0)
         {
             dateRange = 30;
             if(currentMonth==2)
             {
                 dateRange = 28;
                 
                if((year % 400 == 0) || ((year % 4 == 0) && (year % 100 != 0)))
                {
                    dateRange=29;
                }
             }

         }


         for (int j = 1; j <= dateRange; j++)
         {
         d1.Items.Insert(j, new ListItem(j+"", j+""));
         }
         d1.SelectedValue = t2.Rows[i]["adminAdjDate"].ToString(); 
         HtmlTableCell cell11 = new HtmlTableCell();
         cell11.Controls.Add(d1);
         DataTable otherExp1 = dist.getOthrExp(divCode);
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
         d.Attributes.Add("onchange","adminAdjustCalc(this,0)");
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


         if("1".Equals(type))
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
         lit.Text = @"<input type='text' value='"+rm+"' name='tP' size='50' maxlength='50' class='textbox'  onkeydown='if(event.shiftKey==true && event.keyCode==9){this.parentNode.previousSibling.focus();return false}' style='width:90%;height:19px'/>";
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
         lit.Text = @"<input type='text' value='"+amnt+"' name='tAmt' maxlength='50' onkeypress='_fNvALIDeNTRY(D,7)' onkeyup='adminAdjustCalc(this,0);' class='textbox' style='width:90%;height:19px;text-align:right' />";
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
     hidtamtval.Value = totAmnt+"";

 }

 private void generateEmptyOtherExpControls(Distance_calculation dist)
 {
     // DataTable t2 = dist.getSavedOtheExpRecord(monthId, yearID, sfcode);
     HtmlTable htmlTable = (HtmlTable)FindControl("tableId");
     DataTable t2 = dist.getAdmnAdjustExp_fortnight(sfcode, monthId, yearID,prdID);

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
         DataTable otherExp1 = dist.getOthrExp(divCode);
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
           Exp.deleteAllExpenseSavedRecord_fortnight(monthId,yearID,sfcode,prdID);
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
        iReturn = Exp.deleteAdminAdjustExp_Fortnight(sfcode, monthId, yearID, prdID);
        string[] splitVal = otherExpValues.Value.Split('~');

        string[] pert = splitVal[0].Split(',');
        string[] amount = splitVal[1].Split(',');
        string[] op = splitVal[2].Split(',');
        string[] date = splitVal[4].Split(',');
        string[] misExpVal = splitVal[5].Split(',');

        iReturn = Exp.updateHeadFlg1_fortnight(flag ? "2" : "3", sfcode, monthId, yearID, rmks,prdID);
        for (int p = 0; p < op.Length; p++)
        {
            string[] e = op[p].Split('=');
            string[] dateVal = date[p].Split('=');
            string[] misExp = misExpVal[p].Split('=');
            iReturn = Exp.addAdminAdjustmentExpRecord1_fortnight(dateVal[0], misExp[0], misExp[1],e[0], pert[p] == "" ? "0" : pert[p], amount[p] == "" ? "0" : amount[p], splitVal[3], sfcode, monthId, yearID,prdID);
        }
        if (iReturn > 0)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');</script>");
        }
    }
}