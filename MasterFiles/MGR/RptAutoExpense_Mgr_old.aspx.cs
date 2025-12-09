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

public partial class MasterFiles_MGR_RptAutoExpense_Mgr : System.Web.UI.Page
{

    bool isSavedPage = false;
    bool isEmpty = true;
    string sfcode = string.Empty;
    string divcode = string.Empty;
    string sessf_name = string.Empty;
    string strFileDateTime = string.Empty;
    DataSet expenseDataset = null;
    DataSet placeDataset = null;
    double otherExpAmnttot = 0;
    ArrayList pList = new ArrayList();
    int sNo = 0;
    string home = string.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
        sfcode = Convert.ToString(Session["Sf_Code"]);
        sessf_name = Session["sf_name"].ToString();
        divcode = Convert.ToString(Session["div_code"]);
        if (Request.QueryString["home"] != null)
        {
            home = Request.QueryString["home"].ToString();
        }

        sfCode.Value = sfcode;
        divCode.Value = divcode;

        if (!IsPostBack)
        {
            GetMyMonthList();
            bind_year_ddl();
            if ("1".Equals(home))
            {
                menuId.Visible = false;
                btnBack.Visible = false;
            }

        }
        if (Request.QueryString["type"] != null)
        {

            string mon = Request.QueryString["mon"].ToString();
            string yr = Request.QueryString["year"].ToString();
            sfcode = Request.QueryString["sf_code"].ToString();
            monthId.SelectedValue = mon;
            yearID.SelectedValue = yr;



            btnBack.Visible = false;


            btnSubmit_Click(btnSubmit, null);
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
    private string getDisplayToPlaces(string places)
    {
        string distinctValues = "";
        if (null != places && places != "")
        {
            String[] iteams = places.Split(',');
            var distSet = new HashSet<String>(iteams);
            int counter = 0;
            foreach (string p in distSet)
            {
                string p1 = p.Substring(0, p.IndexOf('('));

                if (distinctValues != "")
                {
                    if ((counter % 2) == 0)
                        distinctValues = distinctValues + "," + p1;
                    else
                        distinctValues = distinctValues + "," + p1;
                }
                else
                    distinctValues = p1;


                counter++;

            }
        }
        return distinctValues;
    }
    private string getDisplayPlaceOfWork(string places)
    {
        string distinctValues = "";
        if (null != places && places != "")
        {
            String[] iteams = places.Split(',');
            var distSet = new HashSet<String>(iteams);
            int counter = 0;
            foreach (string p in distSet)
            {
                int startInx = p.IndexOf('(');
                int endInx = p.LastIndexOf(')') + 1;
                string type = p.Substring(startInx, endInx - startInx);
                string p1 = p.Substring(0, p.IndexOf('(')) + type;

                if (distinctValues != "")
                {
                    if ((counter % 2) == 0)
                        distinctValues = distinctValues + "," + p1;
                    else
                        distinctValues = distinctValues + "," + p1;

                }
                else
                    distinctValues = p1;

                counter++;
            }
        }
        return distinctValues;
    }

    private string getDistinctPlaces(string places)
    {
        string distinctValues = "";
        if (null != places && places != "")
        {
            String[] iteams = places.Split(',');
            var distSet = new HashSet<String>(iteams);
            foreach (string p in distSet)
            {
                if (distinctValues != "")
                    distinctValues = distinctValues + "," + p;
                else
                    distinctValues = p;
            }
        }
        return distinctValues;
    }
    private string getOSPlace(string places)
    {
        if (null != places && places != "")
        {

            String[] iteams = places.Split(',');
            foreach (string i in iteams)
            {
                if (i.Contains("(OS") && !i.Contains("(OS-EX"))
                {
                    return "'" + i.Substring(0, i.IndexOf('(')) + "'";
                }
            }
        }
        return "''";
    }
    private string getDistinctPlacesQry(string places)
    {

        HashSet<string> temp = new HashSet<string>();
        String[] iteams = places.Split(',');
        ArrayList list = new ArrayList();

        foreach (string i in iteams)
        {
            if (i.Contains("(OS") && !i.Contains("(OS-EX"))
            {

            }
            else
            {
                list.Add(i);
            }

        }
        //var distSet = new HashSet<String>(iteams);
        string distinctValues = "";
        foreach (string p in list)
        {
            string p1 = p.Substring(0, p.IndexOf('('));
            if (distinctValues != "")
                distinctValues = distinctValues + ",'" + p1 + "'";
            else
                distinctValues = "'" + distinctValues + p1 + "'";
        }

        return distinctValues;
    }
    private string getSingleOsDistinctPlacesQry(string places)
    {

        HashSet<string> temp = new HashSet<string>();
        String[] iteams = places.Split(',');

        var distSet = new HashSet<String>(iteams);
        string distinctValues = "'";
        foreach (string p in distSet)
        {
            string p1 = p.Substring(0, p.IndexOf('('));
            if (distinctValues != "'")
                distinctValues = distinctValues + ",'" + p1 + "'";
            else
                distinctValues = distinctValues + p1 + "'";
        }

        return distinctValues;
    }
    protected void btnBack_Click(object sender, EventArgs e)
    {
        //mainDiv.Visible = false;
        //System.Threading.Thread.Sleep(time);
        //_css = "removeMainDiv";
        Response.Redirect("../../MGR_Home.aspx");
        mainDiv.Style.Remove("background-color");
        //mainDiv.Attributes.Add("class", mainDiv.Attributes["class"].Replace("mainDiv", "removeMainDiv"));
    }
   
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            //ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Check all the DCR dates are approved by manager and Submit Your Expense...');</script>");
            mainDiv.Style.Value = "background-color:white;padding:0 100px 100px";
            //_css = "mainDiv";
            Distance_calculation_001 Exp = new Distance_calculation_001();
            Distance_calculation Exp1 = new Distance_calculation();
            DataTable ds = Exp.getFieldForce(divcode, sfcode);
            DataTable owt = Exp.getotherWorkType(divcode);
            // mainDiv.Visible = true; 
            // mainDiv.Attributes.Add("class", mainDiv.Attributes["class"].Replace("removeMainDiv", "mainDiv"));
            menuId.Visible = false;
            monthyearDiv.Visible = false;
            heading.Visible = true;
            mnthtxtId.InnerHtml = monthId.SelectedItem.ToString();
            yrtxtId.InnerHtml = yearID.SelectedValue.ToString();
            fieldforceId.InnerHtml = "Fieldforce Name :" + ds.Rows[0]["sf_name"].ToString();
            hqId.InnerHtml = "Employee Code :" + ds.Rows[0]["Employee_Id"].ToString();
            empId.InnerHtml = "Division Name :" + ds.Rows[0]["Division_Name"].ToString();


            double totalAllowance = 0;
            double totalDistance = 0;
            double totalFare = 0;
            double grandTotal = 0;
            otherExpAmnttot = 0;
            string uploadbill = "";
            DataTable frmPlaceDT = Exp.getFrmandTo(divcode, sfcode);
            //DataTable dist = Exp.getDist(divcode, sfcode);

            ListItem[] frmLists = new ListItem[frmPlaceDT.Rows.Count + ds.Rows.Count];
            ListItem[] toLists = new ListItem[frmPlaceDT.Rows.Count];

            if (frmPlaceDT.Rows.Count > 0)
            {
                for (int i = 0; i < frmPlaceDT.Rows.Count; i++)
                {
                    DataRow row = frmPlaceDT.Rows[i];
                    ListItem list = new ListItem();
                    list.Text = row["Territory_Name"].ToString();
                    list.Value = row["territory_code"].ToString() + "~~" + row["Town_Cat"];
                    frmLists[i] = list;
                    toLists[i] = list;
                }
            }
            if (ds.Rows.Count > 0)
            {
                for (int i = frmPlaceDT.Rows.Count; i < (ds.Rows.Count + frmPlaceDT.Rows.Count); i++)
                {
                    int j = i - (frmPlaceDT.Rows.Count);
                    DataRow row = ds.Rows[j];
                    ListItem list = new ListItem();
                    list.Text = row["sf_hq"].ToString();
                    list.Value = row["sf_code"].ToString();
                    frmLists[i] = list;
                }
            }

            String disValue = "";
           // foreach (DataRow r in dist.Rows)
            //{
              //  disValue = disValue + r["FrmTown"].ToString().Trim() + "#" + r["ToTown"].ToString().Trim() + "#" + r["Distance"] + "::" + r["amount"] + "$";

            //}
            distString.Value = disValue;


            Distance_calculation dsCa = new Distance_calculation();
            DataSet dsFileName = new DataSet();
            dsFileName = dsCa.getFileNamePath(sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());

            if (dsFileName.Tables[0].Rows.Count > 0)
            {
                if (dsFileName.Tables[0].Rows[0][0].ToString() != "")
                {
                    divLinkattach.Visible = true;

                    aTagAttach.HRef = "~/" + dsFileName.Tables[0].Rows[0]["File_Path"].ToString();
                    string[] str = dsFileName.Tables[0].Rows[0]["File_Path"].ToString().Split('/');
                    lblViewAttach.Text = "Bills Download Here";
                }
                else
                {
                    lnkAttachment.Visible = false;
                    lbFileDel.Visible = false;
                    divAttach.Visible = false;
                    dvPage.Visible = false;
                }
            }
            else
            {
                dvPage.Visible = true;
                divAttach.Visible = true;
            }

            DataSet dsAllowance = Exp.getAllow(sfcode);
            DataTable allowanceTab = dsAllowance.Tables[0];
            DataTable otherExpTable = Exp.getOthrExpMGR(divcode,"");

            String ex = "0";
            String os = "0";
            String hq = "0";
            String ht = "0";
            double fare = 0;
            string allowStr = "";
            if (allowanceTab != null)
            {
                foreach (DataRow row in allowanceTab.Rows)
                {
                    ex = row["ex_allowance"].ToString();
                    os = row["os_allowance"].ToString();
                    hq = row["hq_allowance"].ToString();
                    ht = row["Hill_Allowance"].ToString();
                    fare = Convert.ToDouble(row["fare"].ToString());

                }
            }
            allowStr = ex + "@" + os + "@" + hq + "@" + ht + "@" + fare;
            allowString.Value = allowStr;
            string dt3 = ds.Rows[0]["sf_joining_date"].ToString();
            DataTable headDetailsDt = Exp.getValidheadRecordStaus(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), sfcode);
            int status = 0;
            if (headDetailsDt.Rows.Count > 0)
            {
                status = Convert.ToInt32(headDetailsDt.Rows[0]["status"].ToString());
                rejectedBy.InnerHtml = "Rejected By :" + headDetailsDt.Rows[0]["rejectedBy"].ToString();
                rejectedReason.InnerHtml = "Rejected Reason :" + headDetailsDt.Rows[0]["rejectedReason"].ToString();
            }
            if (status == 10)
                rejectedDiv.Visible = true;

            if (Exp.headRecordExist(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), sfcode, dt3))
            {
                DataTable t1 = Exp.getSaveDraft(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), sfcode);

                expenseDataset = Exp.getExpense_MGR(sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());
                foreach (DataRow row in t1.Rows)
                {
                    totalAllowance = totalAllowance + Convert.ToDouble(row["Allowance"].ToString());
                    totalDistance = totalDistance + Convert.ToDouble(row["Distance"].ToString());
                    totalFare = totalFare + Convert.ToDouble(row["Fare"].ToString());
                    grandTotal = grandTotal + Convert.ToDouble(row["Total"].ToString());
                    String filter = "Work_Type_Name='" + row["Worktype_Name_M"].ToString() + "'";

                    uploadbill = uploadbill + Convert.ToString(row["BillDownload"].ToString() == "" ? "0" : row["BillDownload"].ToString() == null ? "0" : row["BillDownload"].ToString());

                    if (!"Field Work".Equals(row["Worktype_Name_M"].ToString()))
                    {
                        /*DataRow[] dr =owt.Select(filter);
                        if (dr.Count() > 0)
                        {
                            row["Territory_Cat"] = dr[0]["Allow_type"];
                        }*/
                    }
                  
                }

              
                /*                for (int i = 0; i < expenseDataset.Tables[0].Rows.Count; i++)
                                {
                                    try
                                    {
                                        DataRow row = expenseDataset.Tables[0].Rows[i];
                                       // t1.Rows.Add();
                                        t1.Rows[t1.Rows.Count - 1]["adate"] = row["adate"].ToString();
                                        t1.Rows[t1.Rows.Count - 1]["theday_name"] = row["theday_name"].ToString();
                                        t1.Rows[t1.Rows.Count - 1]["worktype_name_m"] = row["worktype_name_m"].ToString();
                                        t1.Rows[t1.Rows.Count - 1]["worktype_name_b"] = row["worktype_name_M"].ToString();
                                       // t1.Rows[t1.Rows.Count - 1]["Expense_date"] = row["activity_date"].ToString();
                                        t1.Rows[t1.Rows.Count - 1]["place_of_work"] = parePalces(row["territory_name"].ToString());
                                        t1.Rows[t1.Rows.Count - 1]["adate1"] = row["adate1"].ToString();

                                    }
                                    catch (Exception ex1)
                                    {
                                        Console.WriteLine("Exception Type: {0}", ex1.GetType());
                                        Console.WriteLine("  Message: {0}", ex1.Message);
                                    }
                                }*/
                t1.Rows.Add();
                t1.Rows[t1.Rows.Count - 1]["Allowance"] = totalAllowance;
                t1.Rows[t1.Rows.Count - 1]["Distance"] = totalDistance;
                t1.Rows[t1.Rows.Count - 1]["Fare"] = totalFare;
                t1.Rows[t1.Rows.Count - 1]["Total"] = grandTotal;
                t1.Rows[t1.Rows.Count - 1]["BillDownload"] = uploadbill;

                misExp.Visible = true;
                grdExpMain.Visible = true;
                grdExpMain.DataSource = t1;
                grdExpMain.DataBind();
                //if (!isEmpty)
                //{
                //generateEmptyOtherExpControls(Exp);
                // generateEmptyOtherExpControls(Exp);
               
                generateOtherExpControls(Exp);

                //}
                //else
                //{
                //generateOtherExpListData(otherExpTable);
                //}



                DataTable headR = Exp.getHeadRecord(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), sfcode,dt3);
                if (headR.Rows[0]["Status"].ToString() == "6")
                {
                    btnSave.Visible = false;
                    btnDrftSave.Visible = false;
                    messageId.Visible = true;
                    messageId.Text = "Expense proccessed";
                    if (dsFileName.Tables[0].Rows.Count > 0)
                    {
                        if (dsFileName.Tables[0].Rows[0][0].ToString() != "")
                        {
                            string[] str = dsFileName.Tables[0].Rows[0]["File_Path"].ToString().Split('/');
                            lblAttachment.Text = str[3].Remove(0, 19);
                            lnkAttachment.Visible = false;
                            lbFileDel.Visible = false;
                        }
                        else
                        {
                            lnkAttachment.Visible = false;
                            lbFileDel.Visible = false;
                            divAttach.Visible = false;
                        }
                    }
                }
                else if (headR.Rows[0]["Status"].ToString() == "10")
                {
                    btnSave.Visible = true;
                    btnDrftSave.Visible = true;
                    messageId.Visible = false;
                    if (dsFileName.Tables[0].Rows.Count > 0)
                    {
                        if (dsFileName.Tables[0].Rows[0][0].ToString() != "")
                        {
                            string[] str = dsFileName.Tables[0].Rows[0]["File_Path"].ToString().Split('/');
                            lblAttachment.Text = str[3].Remove(0, 19);
                            lnkAttachment.Visible = false;
                            lbFileDel.Visible = false;
                        }
                        else
                        {
                            lnkAttachment.Visible = false;
                            lbFileDel.Visible = false;
                            divAttach.Visible = false;
                        }
                    }

                }
                else if (headR.Rows[0]["Status"].ToString() != "0")
                {
                    btnSave.Visible = false;
                    btnDrftSave.Visible = false;
                    messageId.Visible = true;
                    messageId.Text = "Expense yet to proccess";

                    if (dsFileName.Tables[0].Rows.Count > 0)
                    {
                        if (dsFileName.Tables[0].Rows[0][0].ToString() != "")
                        {
                            string[] str = dsFileName.Tables[0].Rows[0]["File_Path"].ToString().Split('/');
                            lblAttachment.Text = str[3].Remove(0, 19);
                            lnkAttachment.Visible = false;
                            lbFileDel.Visible = false;
                        }
                        else
                        {
                            lnkAttachment.Visible = false;
                            lbFileDel.Visible = false;
                            divAttach.Visible = false;
                        }
                    }
                }
                else if (headR.Rows[0]["Status"].ToString() == "0")
                {
                    dvPage.Visible = true;
                    divAttach.Visible = true;
                }
                else
                {
                    messageId.Visible = false;
                    btnSave.Visible = true;
                    btnDrftSave.Visible = true;


                }

            }
            else
            {
                //DataSet dsExDist = null;
                DataSet dsleavetyp = null;
                expenseDataset = Exp.getExpense_MGR(sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());
                dsleavetyp = Exp1.getleaveTyp(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), sfcode);
                DataTable leavtyp = dsleavetyp.Tables[0];

                if (expenseDataset.Tables[0].Rows.Count <= 0)
                {
                    btnDrftSave.Visible = false;
                    btnSave.Visible = false;
                }

                expenseDataset.Tables[0].Columns.Add("Allowance");
                expenseDataset.Tables[0].Columns.Add("Distance");
                expenseDataset.Tables[0].Columns.Add("Fare");
                expenseDataset.Tables[0].Columns.Add("Total");
                expenseDataset.Tables[0].Columns.Add("Mgr_remarks");
                expenseDataset.Tables[0].Columns.Add("BillDownload");

                for (int i = 0; i < expenseDataset.Tables[0].Rows.Count; i++)
                {
                    try
                    {
                        DataRow row = expenseDataset.Tables[0].Rows[i];
                        row["territory_name"]=parePalces(row["territory_name"].ToString());
                        if (row["Activity_Date"].ToString() != "")
                        {
                            String filterp = "Activity_Date='" + row["Activity_Date"].ToString() + "'";
                            DataRow[] lp = leavtyp.Select(filterp);

                            foreach (DataRow r in lp)
                            {

                                row["Worktype_Name_M"] = r["WType_SName"].ToString();
                            }
                        }

                    }
                catch (Exception ex1)
                {
                    Console.WriteLine("Exception Type: {0}", ex1.GetType());
                    Console.WriteLine("  Message: {0}", ex1.Message);
                }

                }


                expenseDataset.Tables[0].Rows.Add();
                expenseDataset.Tables[0].Rows[expenseDataset.Tables[0].Rows.Count - 1]["Allowance"] = totalAllowance;
                expenseDataset.Tables[0].Rows[expenseDataset.Tables[0].Rows.Count - 1]["Distance"] = totalDistance;
                expenseDataset.Tables[0].Rows[expenseDataset.Tables[0].Rows.Count - 1]["Fare"] = totalFare;
                expenseDataset.Tables[0].Rows[expenseDataset.Tables[0].Rows.Count - 1]["Total"] = grandTotal;



                misExp.Visible = true;
                grdExpMain.Visible = true;
                grdExpMain.DataSource = expenseDataset;
                grdExpMain.DataBind();

                generateEmptyOtherExpControls(Exp);
                //generateOtherExpControls(Exp);
                generateOtherExpListData(otherExpTable);

            }

            DataTable customExpTable = new DataTable();
            customExpTable.Columns.Add("Expense_Parameter_Name");
            customExpTable.Columns.Add("amount");
            customExpTable.Columns.Add("Expense_Parameter_Code");

            DataTable expParamsAmnt = Exp.getExpParamAmt(sfcode, divcode);
            double otherExAmnt = 0;
            if (expParamsAmnt.Rows.Count > 0)
            {
                for (int i = 0; i < expParamsAmnt.Rows.Count; i++)
                {
                    string colName = "Fixed_Column" + (i + 1);
                    if (expParamsAmnt.Rows[i][colName].ToString() != "")
                    {
                        otherExAmnt = otherExAmnt + Convert.ToDouble(expParamsAmnt.Rows[i][colName].ToString());
                    }
                    customExpTable.Rows.Add();

                    customExpTable.Rows[customExpTable.Rows.Count - 1]["Expense_Parameter_Name"] = expParamsAmnt.Rows[i]["Expense_Parameter_Name"];
                    customExpTable.Rows[customExpTable.Rows.Count - 1]["Expense_Parameter_Code"] = expParamsAmnt.Rows[i]["Expense_Parameter_Code"];
                    customExpTable.Rows[customExpTable.Rows.Count - 1]["amount"] = expParamsAmnt.Rows[i][colName].ToString() == "" ? "0" : expParamsAmnt.Rows[i][colName];

                }
                otherExpGrid.DataSource = customExpTable;
                otherExpGrid.DataBind();
            }

            // fixedExpense.InnerHtml = "180";
            Othtotal.Value = otherExpAmnttot + "";
            double tot = otherExAmnt + grandTotal + otherExpAmnttot;
            grandTotalName.InnerHtml = tot.ToString();
            //}
            // else
            // {
            //    grdSalesForce.DataSource = dsExpense;
            //     grdSalesForce.DataBind();
            // }

            foreach (GridViewRow gridRow in grdExpMain.Rows)
            {
                Label date = (Label)gridRow.FindControl("lbl_ADate");
                TextBox lblDistance = (TextBox)gridRow.FindControl("lblDistance");
               
                Label lblWorkType = (Label)gridRow.FindControl("lblWorkType");
                HiddenField allowTypeVal = (HiddenField)gridRow.FindControl("allowTypeHidden");
                HiddenField allowTypeHidden = (HiddenField)gridRow.FindControl("allowTypeHidden1");
                // String filter = "Allow_type='" + lblTerrName.Text + "'";
                // string type = "";

                /*   if (!"Field Work".Equals(lblWorkType.Text))
                   {
                       DataRow[] dr = owt.Select(filter);
                       if (dr.Count() > 0)
                       {
                           type = dr[0]["Allow_type"].ToString();
                       }
                   }*/
                Label frmLbl = ((Label)gridRow.FindControl("lblFrom"));
                Label toLbl = ((Label)gridRow.FindControl("lblTo"));
                HiddenField fromHidden = (HiddenField)gridRow.FindControl("fromHidden");
                HiddenField toHidden = (HiddenField)gridRow.FindControl("toHidden");
                //Label toHidden = (Label)gridRow.FindControl("toHidden");
                DropDownList frmBox = ((DropDownList)gridRow.FindControl("fromPlace"));
                DropDownList toBox = ((DropDownList)gridRow.FindControl("toPlace"));
                DropDownList allowType = ((DropDownList)gridRow.FindControl("AllowType"));
                
                Label allTypLbl = ((Label)gridRow.FindControl("lblCat"));
                TextBox txtAllow = ((TextBox)gridRow.FindControl("txtAllow"));
                Label allowLbl = ((Label)gridRow.FindControl("lblAllw"));
                TextBox txtFare = ((TextBox)gridRow.FindControl("txtFare"));
                Label fareLbl = ((Label)gridRow.FindControl("lblFare"));

                Label sNoLbl = ((Label)gridRow.FindControl("lblSNo"));
                FileUpload Fu1 = ((FileUpload)gridRow.FindControl("fu1"));

              


                allowType.SelectedValue = allowTypeVal.Value;
                if (date.Text.Equals("") || lblWorkType.Text == "Weekly Off" || lblWorkType.Text == "Leave(CL)" || lblWorkType.Text == "Leave(PL)" || lblWorkType.Text == "Leave(SL)" || lblWorkType.Text == "Leave(TL)" || lblWorkType.Text == "Leave(ML)" || lblWorkType.Text == "Holiday")
                {
                    txtFare.Visible = false;
                    lblDistance.Visible = false;
                    allowType.Visible = false;
                    Fu1.Visible = false;
                    sNoLbl.Text = "";
                }
                if (date.Text.Equals("") || lblWorkType.Text == "Weekly Off" || lblWorkType.Text == "Leave(CL)" || lblWorkType.Text == "Leave(PL)" || lblWorkType.Text == "Leave(SL)" || lblWorkType.Text == "Leave(TL)" || lblWorkType.Text == "Leave(ML)" || lblWorkType.Text == "Holiday")
                {
                    lblDistance.Visible = false;
                    allowType.Visible = false;

                    TextBox allowtxt = (TextBox)gridRow.FindControl("txtFare");
                    allowtxt.Visible = false;
                    Label allow = (Label)gridRow.FindControl("lblFare");
                    allow.Visible = true;

                    TextBox txt1 = (TextBox)gridRow.FindControl("txtRemarks");
                    txt1.Visible = false;

                    Label allow1 = (Label)gridRow.FindControl("lbladdexp");
                    allow1.Visible = true;

                    TextBox txt2 = (TextBox)gridRow.FindControl("txtaddexp");
                    txt2.Visible = false;

                }


            }
        }
        catch (Exception ex)
        {
            Console.WriteLine("Exception Type: {0}", ex.GetType());
            Console.WriteLine("  Message: {0}", ex.Message);
        }
    }

    protected void lbFileDel_Onclick(object sender, EventArgs e)
    {
        lblAttachment.Text = "";
        lbFileDel.Visible = false;
        //pnlViewInbox.Style.Add("visibility", "hidden");
        //pnlViewMailInbox.Style.Add("visibility", "hidden");

    }
    private string parePalces(string places)
    {
        if (places == null || places == "")
            return "";
        return places.Replace(",","<br/>");

    }
    private void generateOtherExpListData(DataTable otherExpTable)
    {
        if (otherExpTable.Rows.Count > 0)
        {
            foreach (DataRow row in otherExpTable.Rows)
            {
                ListItem list = new ListItem();
                list.Text = row["Expense_Parameter_Name"].ToString();
                list.Value = row["Expense_Parameter_Code"].ToString() + "##" + row["Fixed_Amount1"].ToString();
                otherExp.Items.Add(list);
            }
            //otherExp.Items.Insert(0, new ListItem("  --Select--  ", "0"));
            //otherExp.DataTextField = "Expense_Parameter_Name";
        }
    }

    private static void changeFromToCtrl(ListItem[] frmLists, ListItem[] toLists, Label frmLbl, Label toLbl, DropDownList frmBox, DropDownList toBox, string from, string to)
    {
        ListItem[] newfrmLists = new ListItem[frmLists.Count()];
        ListItem[] newtoLists = new ListItem[toLists.Count()];
        for (int i = 0; i < frmLists.Count(); i++)
        {
            ListItem l = new ListItem();
            l.Text = frmLists[i].Text;
            l.Value = frmLists[i].Value;
            newfrmLists[i] = l;
        }
        for (int i = 0; i < toLists.Count(); i++)
        {
            ListItem l = new ListItem();
            l.Text = toLists[i].Text;
            l.Value = toLists[i].Value;
            newtoLists[i] = l;
        }
        frmBox.Visible = true;
        frmLbl.Visible = false;
        frmBox.Items.AddRange(newfrmLists);
        if (from != null && from != "")
        {
            frmBox.ClearSelection();
            frmBox.Items.FindByText(from).Selected = true;
        }
        toBox.Visible = true;
        toLbl.Visible = false;
        toBox.Items.AddRange(newtoLists);
        if (to != null && to != "")
        {
            toBox.ClearSelection();
            toBox.Items.FindByText(to).Selected = true;
        }
    }

    private int getOsExDistance(Distance_calculation_001 Exp, string places, out double osAmount, int osDistance, double amount, string osFrmCode)
    {
        string osPlace = getOSPlace(places);
        osAmount = amount;
        foreach (string p in pList)
        {
            string qryPlaces = getDistinctPlacesQry(p);

            if (qryPlaces == "")
            {
                qryPlaces = "''";
            }
            DataSet dsOsExDis = Exp.getOsExDistance(sfcode, qryPlaces, osFrmCode);
            if (dsOsExDis.Tables[0].Rows.Count > 0)
            {
                foreach (DataRow row in dsOsExDis.Tables[0].Rows)
                {
                    osDistance = osDistance + Convert.ToInt32(row["distance_in_kms"].ToString());
                    osAmount = osAmount + Convert.ToDouble(row["amount"].ToString());
                }
            }
        }
        return osDistance;
    }

    private void getOsDistAndFrmCode(Distance_calculation_001 Exp, string places, out double osAmount, out int osDistance, out string osFrmCode)
    {

        string osPlace = getOSPlace(places);

        DataSet dsDis = null;
        string qryPlaces = getDistinctPlacesQry(places);
        dsDis = Exp.getOsDistance(sfcode, osPlace, qryPlaces);
        osDistance = 0;
        osAmount = 0;
        osFrmCode = "";

        if (dsDis.Tables[0].Rows.Count > 0)
        {
            osFrmCode = dsDis.Tables[0].Rows[0]["Territory_Code"].ToString();
            osDistance = Convert.ToInt32(dsDis.Tables[0].Rows[0]["distance_in_kms"].ToString());
            osAmount = Convert.ToDouble(dsDis.Tables[0].Rows[0]["amount"].ToString());
        }

    }
    private void getSingleOsDistAndFrmCode(Distance_calculation_001 Exp, string places, out double osAmount, out int osDistance, out string osFrmCode)
    {
        DataSet dsDis = null;
        string qryPlaces = getSingleOsDistinctPlacesQry(places);
        dsDis = Exp.getSingleOsDistance(sfcode, qryPlaces);
        osDistance = 0;
        osAmount = 0;
        osFrmCode = "";

        if (dsDis.Tables[0].Rows.Count > 0)
        {
            osFrmCode = dsDis.Tables[0].Rows[0]["Territory_Code"].ToString();
            osDistance = Convert.ToInt32(dsDis.Tables[0].Rows[0]["distance_in_kms"].ToString());
            osAmount = Convert.ToDouble(dsDis.Tables[0].Rows[0]["amount"].ToString());
        }
    }
    protected void btnSave_Click(object sender, EventArgs e)
    {

        saveData(true);
    }
    protected void btnSaveDraft_Click(object sender, EventArgs e)
    {

        saveData(false);
    }
    private void saveData(bool flag)
    {
        Expense ex = new Expense();
        isSavedPage = true;
        string Attachpath = string.Empty;

        string strFileName = "";
        lblAttachment.Text = FileUpload2.FileName;
        if (lblAttachment.Text != "")
        {
            strFileDateTime = DateTime.Now.ToString("dd_MM_yyyy_HH_mm_ss");
            Session["strFileDateTime"] = strFileDateTime;
            FileUpload2.PostedFile.SaveAs(Server.MapPath("~/MasterFiles/Expense/Attachment/" + strFileDateTime + FileUpload2.FileName));
        }
        lblAttachment.Focus();

        if (lblAttachment.Text == "")
        {
            lbFileDel.Visible = false;
        }
        else
        {
            lbFileDel.Visible = true;
        }

        if (Session["strFileDateTime"] != null)
        {
            strFileName = Session["strFileDateTime"].ToString();
        }

        if (Session["strFileDateTime"] != null)
        {
            strFileName = Session["strFileDateTime"].ToString();
        }

        string filename = lblAttachment.Text;
        //FileUpload2.FileName=FileUpload1.FileName;
        if (filename != "")
        {
            //FileUpload1.PostedFile.SaveAs(Server.MapPath("~/MasterFiles/Mails/Attachment/" + filename));            
            Attachpath = "MasterFiles/Expense/Attachment/" + strFileName + filename;   // Modified by Sridevi - To add ToString()         
        }
        Dictionary<String, String> values = new Dictionary<String, String>();
        values["sf_code"] = sfcode;
        values["div_code"] = divcode;
        values["month"] = monthId.SelectedValue.ToString();
        values["year"] = yearID.SelectedValue.ToString();
        values["period"] = "";
        values["frmTovalues"] = "";

        Distance_calculation dist2 = new Distance_calculation();
        DataTable table = dist2.getMgrAppr(divcode);
        if (table.Rows.Count > 0)
        {
            if ("1".Equals(table.Rows[0]["MgrAppr_Remark"].ToString()))
            {
                values["flag"] = "7";

            }
        }
        if (flag)
        {
            if (table.Rows.Count > 0)
            {
                if ("1".Equals(table.Rows[0]["MgrAppr_Remark"].ToString()))
                {
                    values["flag"] = "7";

                }
            }
            else { values["flag"] = "1"; }
           
        }
        else
        {
            values["flag"] = "0";
        }
        
        values["s_date"] = "2016-01-03 20:43:47.643";
        int iReturn = -1;
        Distance_calculation_001 dist = new Distance_calculation_001();
        DataTable ds1 = dist.getFieldForce(divcode, sfcode);
        string soj = ds1.Rows[0]["sf_joining_date"].ToString();
        values["soj"] = soj;
        sNo = dist.getValidheadRecordNo(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), sfcode,soj);
        values["sNo"] = sNo.ToString();

      

        DataTable ds = dist.getFieldForce(divcode, sfcode);
        if (ds.Rows.Count > 0)
        {
            values["EmpNo"] = ds.Rows[0]["SF_Emp_Id"].ToString();
            values["SfEmpNo"] = ds.Rows[0]["Employee_Id"].ToString();
        }
        else
        {
            values["EmpNo"] = "null";
            values["SfEmpNo"] = "null";
        }
        values["File_Path"] = Attachpath;
        dist.addHeadRecordMgr(values);
        if (Request.QueryString["type"] != null)
        {
            dist.updateHeadFlgResigned(sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), soj);

        }

      

        Dictionary<int, Dictionary<String, String>> valueList = new Dictionary<int, Dictionary<String, String>>();
        int count = 0;
        foreach (GridViewRow gridRow in grdExpMain.Rows)
        {

            values = new Dictionary<String, String>();
            values["sf_code"] = sfcode;
            values["div_code"] = divcode;
            values["month"] = monthId.SelectedValue.ToString();
            values["year"] = yearID.SelectedValue.ToString();
            Label lbl_aDate = (Label)gridRow.FindControl("lbl_ADate");
            string date = lbl_aDate.Text;
            Label lblDayName = (Label)gridRow.FindControl("lblDayName");
            Label lblWorkType = (Label)gridRow.FindControl("lblWorkType");
            Label lblTerritoryName = (Label)gridRow.FindControl("lblTerritoryName");
            Label lblCat = (Label)gridRow.FindControl("lblCat");

            HiddenField addExpHidden = (HiddenField)gridRow.FindControl("addExpHidden");
            //TextBox txtaddexp = (TextBox)gridRow.FindControl("txtaddexp");

            HiddenField adateHidden = (HiddenField)gridRow.FindControl("adateHidden");
            HiddenField allowTypeHidden = (HiddenField)gridRow.FindControl("allowTypeHidden");
            HiddenField allowTypeHidden1 = (HiddenField)gridRow.FindControl("allowTypeHidden1");
            Label lblAllw = (Label)gridRow.FindControl("lblAllw");
            HiddenField allowHidden = (HiddenField)gridRow.FindControl("allowHidden");
            Label lblFrom = (Label)gridRow.FindControl("lblFrom");
            HiddenField fromHidden = (HiddenField)gridRow.FindControl("fromHidden");
            Label lblTo = (Label)gridRow.FindControl("lblTo");
            HiddenField toHidden = (HiddenField)gridRow.FindControl("toHidden");
            TextBox lblDistance = (TextBox)gridRow.FindControl("lblDistance");
            TextBox txtRemarks = (TextBox)gridRow.FindControl("txtRemarks");
            Label lblFare = (Label)gridRow.FindControl("lblFare");
            HiddenField fareHidden = (HiddenField)gridRow.FindControl("fareHidden");
            Label lblTotal = (Label)gridRow.FindControl("lblTotal");
            HiddenField totHidden = (HiddenField)gridRow.FindControl("totHidden");
            HiddenField distHidden = (HiddenField)gridRow.FindControl("distHidden");
            //HiddenField remarksHidden = (HiddenField)gridRow.FindControl("remarksHidden");
            FileUpload Fu1 = ((FileUpload)gridRow.FindControl("fu1"));



            values["dayName"] = lblDayName.Text;
            values["adate"] = date;
            values["soj"] = soj;
            values["adate1"] = adateHidden.Value;
            values["dayName"] = lblDayName.Text;
            values["workType"] = lblWorkType.Text;
            values["terrName"] = lblTerritoryName.Text;
            values["cat"] = allowTypeHidden.Value;
            values["allowance"] = allowHidden.Value;
            values["distance"] = lblDistance.Text;
            values["remarks"] = txtRemarks.Text;
            values["fare"] = fareHidden.Value;
            values["total"] = totHidden.Value;
            values["from"] = "";
            values["to"] = "";
            values["catTemp"] = allowTypeHidden1.Value;
            values["BillDownload"] = "";
            values["addExp"] = addExpHidden.Value;
            Label LblBill = (Label)gridRow.FindControl("lblBill");
            var str = lbl_aDate.Text.Replace('/', '-');
            string hh = "";
            if (Fu1.HasFile)
            {
                
                hh = sfcode + "_" + divcode + "_" + str + "_" + Fu1.FileName;
                values["BillDownload"] = hh;
                string file = System.IO.Path.Combine(Server.MapPath("~/Images/"), hh);
                Fu1.SaveAs(file);


            }

            if ("".Equals(LblBill.Text)) { values["BillDownload"] = hh; } else { values["BillDownload"] = LblBill.Text; }
            if (hh != "") { values["BillDownload"] = hh; }

            if (date != "")
            {
                valueList[count] = values;
                count = count + 1;
                //iReturn = dist.addDetailRecord(values);
            }
          

        }
        iReturn = dist.addAllDetailRecordMgr(valueList);
        dist.deleteFixed(values);

        foreach (GridViewRow gridRow in otherExpGrid.Rows)
        {

            HiddenField Expense_Parameter_Code = (HiddenField)gridRow.FindControl("hdnSexpName");
            Label amnt = (Label)gridRow.FindControl("lblSexpAmnt");
            values["Amt"] = amnt.Text;
            values["Expense_Parameter_Code"] = Expense_Parameter_Code.Value;

            iReturn = dist.addFixedRecord(values);

        }
        HiddenField otherExpValues = (HiddenField)FindControl("otherExpValues");
        dist.deleteOtheExp(sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(),soj);
        string[] splitVal = otherExpValues.Value.Split('~');

        //string[] rms = splitVal[0].Split(',');
        //string[] amount = splitVal[1].Split(',');
        //string[] date1 = splitVal[2].Split(',');
        //string[] exp = splitVal[3].Split(',');

        //for (int p = 0; p < exp.Length; p++)
        //{
        //    isEmpty = false;

        //    string[] e = exp[p].Split('=');
        //    iReturn = dist.addOthExpRecord1(e[0], e[1], amount[p], rms[p], sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(),soj, date1[p]);
        //}


        string[] pert = splitVal[0].Split(',');
        string[] amount = splitVal[1].Split(',');
        string[] date1 = splitVal[2].Split(',');
        string[] misExpVal = splitVal[3].Split(',');
        for (int p = 0; p < misExpVal.Length; p++)
        {
            isEmpty = false;

            string[] dateVal = date1[p].Split('=');
            string[] misExp = misExpVal[p].Split('=');
            if (pert[p] == "")
            {
                pert[p] = "0";
            }
            if (amount[p] == "")
            {
                amount[p] = "0";
            }
            if (!misExp[1].Contains("Select"))
            {
                //command.CommandText = "INSERT INTO Exp_others " +
                //                   "(sl_No,expval,Paritulars,Amt,Remarks,mrAdjDate)" +
                //                   "VALUES ((SELECT sl_No FROM Trans_Expense_Head WHERE SF_Code='" + values["sf_code"] + "' and Expense_Month=" + values["month"] + " and Expense_Year=" + values["year"] + " and sf_joining_date='" + values["soj"] + "'),'" +
                //                   misExp[0] + "','" + misExp[1] + "'," + amount[p] + ",'" + pert[p] + "','" + dateVal[0] + "')";
                //command.ExecuteNonQuery();
                iReturn = dist.addOthExpRecord1(misExp[0], misExp[1], amount[p], pert[p], sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), soj, dateVal[0]);
            }

        }


        if (iReturn > 0)
        {
            if (Request.QueryString["type"] != null)
            {
                SalesForce sf = new SalesForce();
                iReturn = sf.check_vac_ex(sfcode);

                if (iReturn > 1)
                {

                    var today = DateTime.Today;
                    var month = new DateTime(today.Year, today.Month, 1);
                    var first = month.AddMonths(-1);
                    var last_month_date = month.AddDays(-1);

                    int last_month = last_month_date.Month;
                    int last_month_year = last_month_date.Year;

                    DateTime dt = DateTime.Now;
                    int curr_month = dt.Month;
                    int curr_year = dt.Year;
                    if (iReturn == 5)
                    {
                        Response.Redirect("RptAutoExpense_Mgr.aspx?type=Vacant" + "&mon=" + last_month + "&year=" + last_month_year + "&sf_code=" + sfcode);
                    }
                    else if (iReturn == 6)
                    {
                        Response.Redirect("RptAutoExpense_Mgr.aspx?type=Vacant" + "&mon=" + curr_month + "&year=" + curr_year + "&sf_code=" + sfcode);
                    }


                }
                else
                {
                    Response.Redirect("~/MasterFiles/Salesforce.aspx?sf_hq=Vacant" + "&sfcode=" + sfcode);
                }
            }
            else
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');</script>");
                if ("1".Equals(home))
                {
                    Response.Redirect("../../Default_MGR.aspx");
                }
                else
                {
                    Response.Redirect("RptAutoExpense_Mgr_old.aspx");
                }
            }

        }
    }

    //private void generateEmptyOtherExpControls(Distance_calculation_001 dist)
    //{
    //    // DataTable t2 = dist.getSavedOtheExpRecord(monthId, yearID, sfcode);
    //    DataTable ds = dist.getFieldForce(divcode, sfcode);
    //    string dt3 = ds.Rows[0]["sf_joining_date"].ToString();
    //    HtmlTable htmlTable = (HtmlTable)FindControl("tableId");
    //    DataTable t2 = dist.getSavedOtheExpRecord(monthId.SelectedValue, yearID.SelectedValue, sfcode, dt3);

    //    for (int p = htmlTable.Rows.Count - 1; p > 0; p--)
    //    {
    //        htmlTable.Rows.RemoveAt(p);
    //    }
    //    //int totAmnt = 0;
    //    //for (int i = 0; i < t2.Rows.Count; i++)
    //    //{

    //    HtmlTableRow r = new HtmlTableRow();


    //    DropDownList d1 = new DropDownList();
    //    d1.ID = "date_" + 0;
    //    d1.CssClass = "date";
    //    //d1.Attributes.Add("onchange", "adminAdjustCalc(this,0)");

    //    d1.Items.Insert(0, new ListItem(" --Select-- ", "0"));

    //    int dateRange = 31;
    //    int currentMonth = Convert.ToInt32(monthId.SelectedValue);
    //    int year = Convert.ToInt32(yearID.SelectedValue);
    //    if (currentMonth == 8)
    //    {
    //        dateRange = 31;
    //    }
    //    else if ((currentMonth % 2) == 0)
    //    {
    //        dateRange = 30;
    //        if (currentMonth == 2)
    //        {
    //            dateRange = 28;

    //            if ((year % 400 == 0) || ((year % 4 == 0) && (year % 100 != 0)))
    //            {
    //                dateRange = 29;
    //            }
    //        }

    //    }


    //    for (int j = 1; j <= dateRange; j++)
    //    {
    //        d1.Items.Insert(j, new ListItem(j + "", j + ""));
    //    }

    //    HtmlTableCell cell11 = new HtmlTableCell();
    //    cell11.Controls.Add(d1);
    //    DataTable otherExp1 = dist.getOthrExpMGR(divcode, ds.Rows[0]["Designation_Code"].ToString());
    //    DropDownList d2 = new DropDownList();
    //    d2.ID = "misExpList_" + 0;
    //    d2.CssClass = "misExpList";



    //    d2.Items.Insert(0, new ListItem(" --Select-- ", "0"));

    //    if (otherExp1.Rows.Count > 0)
    //    {
    //        foreach (DataRow row in otherExp1.Rows)
    //        {
    //            ListItem list = new ListItem();
    //            list.Text = row["Expense_Parameter_Name"].ToString();
    //            list.Value = row["Expense_Parameter_Code"].ToString() + "##" + row["Fixed_Amount1"].ToString();
    //            d2.Items.Add(list);
    //        }

    //    }


    //    HtmlTableCell cell22 = new HtmlTableCell();
    //    cell22.Controls.Add(d2);

    //    r.Cells.Add(cell11);
    //    r.Cells.Add(cell22);



    //    HtmlTableCell cell2 = new HtmlTableCell();
    //    TextBox box = new TextBox();
    //    Literal lit = new Literal();
    //    lit.Text = @"<input type='text' value='" + "" + "' name='tP' size='500' width='60px' maxlength='500' class='textbox' onkeyup='OthExpCalc(this)' onkeypress='AlphaNumeric_NoSpecialChars(event);' onkeydown='if(event.shiftKey==true && event.keyCode==9){this.parentNode.previousSibling.focus();return false}' style='width:90%;height:19px'/>";
    //    HtmlTable table = new HtmlTable();
    //    System.Text.StringBuilder sb = new System.Text.StringBuilder("");
    //    System.IO.StringWriter tw = new System.IO.StringWriter(sb);
    //    HtmlTextWriter hw = new HtmlTextWriter(tw);
    //    box.RenderControl(hw);


    //    cell2.Controls.Add(lit);
    //    //r.Cells.Add(cell1);

    //    HtmlTableCell cell3 = new HtmlTableCell();
    //    TextBox box1 = new TextBox();
    //    lit = new Literal();
    //    lit.Text = @"<input type='text' value='" + "" + "' name='tAmt' maxlength='50' size='100' onkeypress='_fNvALIDeNTRY(D,7)' onkeyup='OthExpCalc(this)' class='textbox' style='width:90%;height:19px;text-align:right' />";
    //    sb = new System.Text.StringBuilder("");
    //    tw = new System.IO.StringWriter(sb);
    //    hw = new HtmlTextWriter(tw);
    //    box1.RenderControl(hw);

    //    cell3.Controls.Add(lit);
    //    r.Cells.Add(cell3);
    //    r.Cells.Add(cell2);
    //    HtmlTableCell cell4 = new HtmlTableCell();
    //    Button b1 = new Button();
    //    lit = new Literal();
    //    lit.Text = @"<input type='button' id='btnadd' value=' + ' class='btnSave' onclick='_AdRowByCurrElem(this)' />";
    //    sb = new System.Text.StringBuilder("");
    //    tw = new System.IO.StringWriter(sb);
    //    hw = new HtmlTextWriter(tw);
    //    b1.RenderControl(hw);
    //    cell4.Controls.Add(lit);
    //    r.Cells.Add(cell4);
    //    HtmlTableCell cell5 = new HtmlTableCell();
    //    Button b2 = new Button();
    //    lit = new Literal();
    //    lit.Text = @"<input type='button' id='btndel' value=' - ' class='btnSave' onclick='DRForOthExp(this,this.parentNode.parentNode,1)' />";
    //    sb = new System.Text.StringBuilder("");
    //    tw = new System.IO.StringWriter(sb);
    //    hw = new HtmlTextWriter(tw);
    //    b2.RenderControl(hw);

    //    cell5.Controls.Add(lit);

    //    r.Cells.Add(cell5);

    //    htmlTable.Rows.Add(r);
    //    //}
    //    hidtamtval.Value = "0";

    //}

    private void generateOtherExpControls(Distance_calculation_001 dist)
    {



        DataTable ds = dist.getFieldForce(divcode, sfcode);
        string dt3 = ds.Rows[0]["sf_joining_date"].ToString();
        HtmlTable htmlTable = (HtmlTable)FindControl("tableId");
        DataTable t2 = dist.getSavedOtheExpRecord(monthId.SelectedValue, yearID.SelectedValue, sfcode, dt3);
        DataTable otherExp2 = dist.getOthrExpMGR(divcode, ds.Rows[0]["Designation_Code"].ToString());
        if (t2.Rows.Count > 0)
        {

            //for (int p = htmlTable.Rows.Count - 1; p > 0; p--)
            //{
            //    htmlTable.Rows.RemoveAt(p);
            //}

            for (int p = htmlTable.Rows.Count - 1; p > 0; p--)
            {
                if (t2.Rows.Count > 0)
                    htmlTable.Rows.RemoveAt(p);
                else
                {
                    generateOtherExpListData(otherExp2);
                }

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
                int currentMonth = Convert.ToInt32(monthId.SelectedValue);
                int year = Convert.ToInt32(yearID.SelectedValue);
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
                d1.SelectedValue = t2.Rows[i]["mrAdjDate"].ToString();
                HtmlTableCell cell11 = new HtmlTableCell();
                cell11.Controls.Add(d1);
                DataTable otherExp1 = dist.getOthrExpMGR(divcode, ds.Rows[0]["Designation_Code"].ToString());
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
                        list.Value = row["Expense_Parameter_Code"].ToString() + "##" + row["Fixed_Amount1"].ToString();
                        d2.Items.Add(list);
                    }
                    //otherExp.Items.Insert(0, new ListItem("  --Select--  ", "0"));
                    //otherExp.DataTextField = "Expense_Parameter_Name";
                }
                d2.SelectedValue = t2.Rows[i]["expval"].ToString();

                HtmlTableCell cell22 = new HtmlTableCell();
                cell22.Controls.Add(d2);

                r.Cells.Add(cell11);
                r.Cells.Add(cell22);

                //DropDownList d = new DropDownList();
                //d.ID = "Combovalue_" + i;
                //d.CssClass = "Combovalue";
                //d.Attributes.Add("onchange", "adminAdjustCalc(this,0)");
                ////d.Attributes.AddAttributes("onchange", "adminAdjustCalc(this,0)");

                //d.Items.Insert(0, new ListItem(" --Select-- ", "2"));
                //d.Items.Insert(1, new ListItem("+", "1"));
                //d.Items.Insert(2, new ListItem("-", "0"));
                string amnt = t2.Rows[i]["amt"].ToString();
                otherExpAmnttot = otherExpAmnttot + Convert.ToDouble(amnt);
                string rm = t2.Rows[i]["remarks"].ToString();
                if (rm == "0")
                {
                    rm = "";
                }
                if (amnt == "0")
                {
                    amnt = "";
                }
                //string type = t2.Rows[i]["typ"].ToString();
                //d.SelectedValue = type;


                //if ("1".Equals(type))
                //{
                //    if (amnt != "")
                //    {
                //        totAmnt = totAmnt + Convert.ToDouble(amnt);
                //    }
                //}
                //else if ("0".Equals(type))
                //{
                //    if (amnt != "")
                //    {
                //        totAmnt = totAmnt - Convert.ToDouble(amnt);
                //    }
                //}
                //HtmlTableCell cell1 = new HtmlTableCell();
                //cell1.Controls.Add(d);

                HtmlTableCell cell2 = new HtmlTableCell();
                TextBox box = new TextBox();
                Literal lit = new Literal();
                lit.Text = @"<input type='text' value='" + rm + "' name='tP' size='500' maxlength='500' class='textbox' onkeypress='AlphaNumeric_NoSpecialChars(event);' onkeydown='if(event.shiftKey==true && event.keyCode==9){this.parentNode.previousSibling.focus();return false}' style='width:90%;height:19px'/>";
                HtmlTable table = new HtmlTable();
                System.Text.StringBuilder sb = new System.Text.StringBuilder("");
                System.IO.StringWriter tw = new System.IO.StringWriter(sb);
                HtmlTextWriter hw = new HtmlTextWriter(tw);
                box.RenderControl(hw);
                cell2.Controls.Add(lit);
                // r.Cells.Add(cell1);

                HtmlTableCell cell3 = new HtmlTableCell();
                TextBox box1 = new TextBox();
                lit = new Literal();
                lit.Text = @"<input type='text' value='" + amnt + "' name='tAmt' maxlength='500' size='500' onkeypress='_fNvALIDeNTRY(D,7)' onkeyup='OthExpCalc(this)' class='textbox' style='width:90%;height:19px;text-align:right' />";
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
                lit.Text = @"<input type='button' id='btndel' value=' - ' class='btnSave' onclick='DRForOthExp(this,this.parentNode.parentNode,1)' />";
                sb = new System.Text.StringBuilder("");
                tw = new System.IO.StringWriter(sb);
                hw = new HtmlTextWriter(tw);
                b2.RenderControl(hw);

                cell5.Controls.Add(lit);

                r.Cells.Add(cell5);

                htmlTable.Rows.Add(r);

                // MiscTable.Visible = true;
            }
            hidtamtval.Value = totAmnt + "";
        }
       
        else { Distance_calculation_001 dist1 = new Distance_calculation_001();
            generateEmptyOtherExpControls(dist1); }
    }

    private void generateEmptyOtherExpControls(Distance_calculation_001 dist)
    {
       // MiscTable.Visible = true;
        // DataTable t2 = dist.getSavedOtheExpRecord(monthId, yearID, sfcode);
        DataTable ds = dist.getFieldForce(divcode, sfcode);
        string dt3 = ds.Rows[0]["sf_joining_date"].ToString();
        HtmlTable htmlTable = (HtmlTable)FindControl("tableId");
        DataTable t2 = dist.getSavedOtheExpRecord(monthId.SelectedValue, yearID.SelectedValue, sfcode, dt3);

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
        int currentMonth = Convert.ToInt32(monthId.SelectedValue);
        int year = Convert.ToInt32(yearID.SelectedValue);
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

        HtmlTableCell cell11 = new HtmlTableCell();
        cell11.Controls.Add(d1);
        DataTable otherExp1 = dist.getOthrExpMGR(divcode, ds.Rows[0]["Designation_Code"].ToString());
        DropDownList d2 = new DropDownList();
        d2.ID = "misExpList_" + 0;
        d2.CssClass = "misExpList";



        d2.Items.Insert(0, new ListItem(" --Select-- ", "0"));

        if (otherExp1.Rows.Count > 0)
        {
            foreach (DataRow row in otherExp1.Rows)
            {
                ListItem list = new ListItem();
                list.Text = row["Expense_Parameter_Name"].ToString();
                list.Value = row["Expense_Parameter_Code"].ToString() + "##" + row["Fixed_Amount1"].ToString();
                d2.Items.Add(list);
            }

        }


        HtmlTableCell cell22 = new HtmlTableCell();
        cell22.Controls.Add(d2);

        r.Cells.Add(cell11);
        r.Cells.Add(cell22);



        HtmlTableCell cell2 = new HtmlTableCell();
        TextBox box = new TextBox();
        Literal lit = new Literal();
        lit.Text = @"<input type='text' value='" + "" + "' name='tP' size='500' width='60px' maxlength='500' class='textbox' onkeyup='OthExpCalc(this)' onkeypress='AlphaNumeric_NoSpecialChars(event);' onkeydown='if(event.shiftKey==true && event.keyCode==9){this.parentNode.previousSibling.focus();return false}' style='width:90%;height:19px'/>";
        HtmlTable table = new HtmlTable();
        System.Text.StringBuilder sb = new System.Text.StringBuilder("");
        System.IO.StringWriter tw = new System.IO.StringWriter(sb);
        HtmlTextWriter hw = new HtmlTextWriter(tw);
        box.RenderControl(hw);


        cell2.Controls.Add(lit);
        //r.Cells.Add(cell1);

        HtmlTableCell cell3 = new HtmlTableCell();
        TextBox box1 = new TextBox();
        lit = new Literal();
        lit.Text = @"<input type='text' value='" + "" + "' name='tAmt' maxlength='50' size='100' onkeypress='_fNvALIDeNTRY(D,7)' onkeyup='OthExpCalc(this)' class='textbox' style='width:90%;height:19px;text-align:right' />";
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
        lit.Text = @"<input type='button' id='btndel' value=' - ' class='btnSave' onclick='DRForOthExp(this,this.parentNode.parentNode,1)' />";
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
            Distance_calculation_001 dist = new Distance_calculation_001();
            if (!isEmpty)
                generateOtherExpControls(dist);
        }
    }

   

  


}