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
using DBase_EReport;
public partial class MasterFiles_MR_RptAutoExpense : System.Web.UI.Page
{
    int osexcnt = 0;
    int excnt = 0;
    bool isSavedPage = false;
    bool isEmpty = true;
    string sfcode = string.Empty;
    string strFileDateTime = string.Empty;
    string divcode = string.Empty;
    string home = string.Empty;
    DataSet expenseDataset = null;
    DataSet placeDataset = null;
    DataSet MgrAllwTyp = null;
    double otherExpAmnttot = 0;
    string osFrmCode1 = string.Empty;
    int distrng;
    int contos = 0;
    int sNo = 0;
    int typ = 0;
    string frmToPls = string.Empty;

    ArrayList pList = new ArrayList();
    public Dictionary<String, String> colors = new Dictionary<string, string>();
    public ArrayList colList = new ArrayList();
    protected void Page_Load(object sender, EventArgs e)
    {
        sfcode = Convert.ToString(Session["Sf_Code"]);
        divcode = Convert.ToString(Session["div_code"]);
        if (Request.QueryString["home"] != null)
        {
            home = Request.QueryString["home"].ToString();
        }
        colList.Add("LightCoral");
        colList.Add("Green");
        colList.Add("Yellow");
        colList.Add("Orange");
        colList.Add("Aquamarine");
        colList.Add("DarkSalmon");
        colList.Add("MediumSlateBlue");
        colList.Add("OliveDrab");
        colList.Add("LightSeaGreen");
        colList.Add("MediumSeaGreen ");
        colList.Add("LightCoral");
        colList.Add("Green");
        colList.Add("Yellow");
        colList.Add("Orange");
        colList.Add("Aquamarine");
        colList.Add("DarkSalmon");
        colList.Add("MediumSlateBlue");
        colList.Add("OliveDrab");
        colList.Add("LightSeaGreen");
        colList.Add("MediumSeaGreen ");
        colList.Add("LightCoral");
        colList.Add("Green");
        colList.Add("Yellow");
        colList.Add("Orange");
        colList.Add("Aquamarine");
        colList.Add("DarkSalmon");
        colList.Add("MediumSlateBlue");
        colList.Add("OliveDrab");
        colList.Add("LightSeaGreen");
        colList.Add("MediumSeaGreen ");
        colList.Add("LightCoral");
        colList.Add("Green");
        colList.Add("Yellow");
        colList.Add("Orange");
        colList.Add("Aquamarine");
        colList.Add("DarkSalmon");
        colList.Add("MediumSlateBlue");
        colList.Add("OliveDrab");
        colList.Add("LightSeaGreen");
        colList.Add("MediumSeaGreen ");
        colList.Add("LightCoral");
        colList.Add("Green");
        colList.Add("Yellow");
        colList.Add("Orange");
        colList.Add("Aquamarine");
        colList.Add("DarkSalmon");
        colList.Add("MediumSlateBlue");
        colList.Add("OliveDrab");
        colList.Add("LightSeaGreen");
        colList.Add("MediumSeaGreen ");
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
        for (int intCount = 2017; intCount <= year + 1; intCount++)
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
                int startInx = p.LastIndexOf('(');
                int endInx = p.LastIndexOf(')') + 1;
                string type = p.Substring(startInx, endInx - startInx);
                string p1 = p.Substring(0, p.LastIndexOf('(')) + "<span style=\"background-color:yellow\">" + type + "</span>";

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








    protected void btnBack_Click(object sender, EventArgs e)
    {

        Response.Redirect("RptAutoExpense_Mgr_RM_script.aspx");
        mainDiv.Style.Remove("background-color");

    }
    double fare = 0;
    double rangeFare2 = 0;
    int range2 = 0;
    String rangeType2 = "Consolidated";
    double rangeFare = 0;
    int range = 0;
    String rangeType = "Consolidated";

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            mainDiv.Style.Value = "background-color:white;padding:0 100px 100px;margin-left:-95px;width:100%;";

            Distance_calculation_001 Exp = new Distance_calculation_001();

            Distance_calculation Exp1 = new Distance_calculation();
            DataTable ds = Exp.getFieldForce(divcode, sfcode);
            DataTable owt = Exp.getotherWorkTypeMGR(divcode, ds.Rows[0]["Designation_Code"].ToString());
            //DataTable oscondnMGR = Exp1.OSCondnMGR(divcode, sfcode);
            menuId.Visible = false;
            heading.Visible = true;

            mnthtxtId.InnerHtml = monthId.SelectedItem.ToString();
            yrtxtId.InnerHtml = yearID.SelectedValue.ToString();
            fieldforceId.InnerHtml = "Fieldforce Name :" + ds.Rows[0]["sf_name"].ToString();
            doj.InnerHtml = "DOJ :" + ds.Rows[0]["doj"].ToString();
            empId.InnerHtml = "Employee Code :" + ds.Rows[0]["Employee_Id"].ToString();
            DivId.InnerHtml = "Division Name :" + ds.Rows[0]["Division_name"].ToString();
            StsId.InnerHtml = "Status :" + ds.Rows[0]["Fieldforce_Type1"].ToString();
            Confirmdt.InnerHtml = "Confirmed date :" + ds.Rows[0]["sf_date_confirm"].ToString();
            double totalAllowance = 0;
            double totalDistance = 0;
            double totalFare = 0;
            double grandTotal = 0;
            otherExpAmnttot = 0;


            //DataTable frmPlaceDT = Exp.getFrmandToMGR(divcode, sfcode);
            DataTable dist = Exp.getDist(divcode, sfcode);


          //  ListItem[] toLists = new ListItem[frmPlaceDT.Rows.Count];

            //if (frmPlaceDT.Rows.Count > 0)
            //{
            //    int cnt = 0;
            //    for (int i = 0; i < frmPlaceDT.Rows.Count; i++)
            //    {
            //        DataRow row = frmPlaceDT.Rows[i];
            //        ListItem list = new ListItem();
            //        list.Text = row["Territory_Name"].ToString();
            //        list.Value = row["territory_code"].ToString() + "~" + row["Town_Cat"] + "~" + row["sf_code"] + "~" + row["Town_Cat1"];
            //        toLists[i] = list;
            //        if (!colors.ContainsKey(row["sf_code"].ToString()))
            //        {
            //            colors.Add(row["sf_code"].ToString(), colList[cnt].ToString());
            //            cnt++;
            //        }
            //    }
            //}
            DataSet dsAllowance = Exp1.getAllow(sfcode);
            DataTable allowanceTab = dsAllowance.Tables[0];
            DataTable otherExpTable = Exp.getOthrExpMGR(divcode, ds.Rows[0]["Designation_Code"].ToString());

            String ex = "0";
            String os = "0";
            String hq = "0";
            String hill = "0";
            String ex11 = "0";
            String os1 = "0";
            String hq1 = "0";
            string wtyp = "";
            DataTable rGdT = new DataTable();
            SalesForce sf = new SalesForce();
            rGdT = sf.GetRange(divcode);
            if (rGdT.Rows.Count > 0)
            {
                range = Convert.ToInt32(rGdT.Rows[0]["Range1_KMS"].ToString());
                range2 = Convert.ToInt32(rGdT.Rows[0]["Range2_KMS"].ToString());
                rangeType = rGdT.Rows[0]["Range1_status"].ToString();
                rangeType2 = rGdT.Rows[0]["Range2_status"].ToString();

            }

            string allowStr = "";
            if (allowanceTab != null)
            {
                foreach (DataRow row in allowanceTab.Rows)
                {
                    ex = row["ex_allowance"].ToString();
                    os = row["os_allowance"].ToString();
                    hq = row["hq_allowance"].ToString();
                    hill = row["os_allowance"].ToString();
                    fare = Convert.ToDouble(row["fare"].ToString());
                    rangeFare = Convert.ToDouble(row["Range_of_Fare1"].ToString());
                    rangeFare2 = Convert.ToDouble(row["Range_of_Fare2"].ToString());
                    allowStr = ex + "@" + os + "@" + hq + "@" + fare + "@" + hill;
                }
                allowString.Value = allowStr;
            }

            DataSet dsAllowance1 = null;

            if (ds.Rows[0]["sf_desgn"].ToString() == "N")
            {
                dsAllowance1 = Exp1.NonMetroMGR(divcode, ds.Rows[0]["Fieldforce_Type"].ToString(), ds.Rows[0]["Designation_Code"].ToString());
            }
            else
            {
                dsAllowance1 = Exp1.getAllowWorkTypeMetroMGR(divcode, ds.Rows[0]["Fieldforce_Type"].ToString(), ds.Rows[0]["Designation_Code"].ToString());

            }
            DataTable allowanceTab1 = dsAllowance1.Tables[0];
            string allowStr1 = "";
            if (allowanceTab1 != null)
            {
                foreach (DataRow row in allowanceTab1.Rows)
                {

                    ex11 = row["Fixed_amount1"].ToString();
                    os1 = row["Fixed_amount2"].ToString();
                    hq1 = row["Fixed_amount"].ToString();
                    wtyp = row["Work_Type_Name"].ToString();

                    allowStr1 = allowStr1 + (wtyp + "=" + ex11 + "@" + os1 + "@" + hq1 + "$");
                }

                allowString1.Value = allowStr1;

            }

            String disValue = "";
            foreach (DataRow r in dist.Rows)
            {
                // disValue = disValue + r["ToTown"].ToString().Trim() + "#" + r["Distance"] + "$";
                double fare11 = rangeDistanceCalcOtherType(Convert.ToInt32(r["Distance"]), fare, Convert.ToInt32(r["Distance"]));
                disValue = disValue + r["ToTown"].ToString().Trim() + "#" + r["Distance"] + "@" + fare11 + "$";

            }
            distString.Value = disValue;


            Distance_calculation dsCa = new Distance_calculation();
            DataSet dsFileName = new DataSet();
            dsFileName = dsCa.getFileNamePath_Weekly(sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), WeekId.SelectedValue.ToString());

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
                    divAttach.Visible = false;
                }
            }
            else
            {
                dvPage.Visible = true;
                divAttach.Visible = true;
            }


            string dt3 = ds.Rows[0]["sf_joining_date"].ToString();
            if (Exp.headRecordExist_Weekly(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), sfcode, dt3, WeekId.SelectedValue.ToString()))
            {
                DataTable t1 = Exp.getSavedRecord_Weekly(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), sfcode, dt3, WeekId.SelectedValue.ToString());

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

                foreach (GridViewRow gridRow in grdExpMain.Rows)
                {
                    Label lblWorkType = (Label)gridRow.FindControl("lblWorkType");
                    HtmlTable mtTable = ((HtmlTable)gridRow.FindControl("MT_table"));
                    HtmlTable lbTable = ((HtmlTable)gridRow.FindControl("tableId2"));
                    HtmlTable meTable = ((HtmlTable)gridRow.FindControl("tableId3"));
                    HiddenField hdndt = (HiddenField)gridRow.FindControl("adateHidden");
                    HiddenField placehdn = (HiddenField)gridRow.FindControl("placehdn");
                    HiddenField blhdn = (HiddenField)gridRow.FindControl("blhdn");
                    HiddenField mshdn = (HiddenField)gridRow.FindControl("mshdn");

                    //if (hdndt.Value != "" && lblWorkType.Text != "Weekly Off" && lblWorkType.Text != "Holiday" && placehdn.Value != "mtVal" || hdndt.Value != "" && lblWorkType.Text != "Weekly Off" && lblWorkType.Text != "Holiday" && placehdn.Value != "lbVal" || hdndt.Value != "" && lblWorkType.Text != "Weekly Off" && lblWorkType.Text != "Holiday" && placehdn.Value != "meVal")
                    if (hdndt.Value != "" && placehdn.Value != "mtVal" || hdndt.Value != "" && placehdn.Value != "lbVal" || hdndt.Value != "" && placehdn.Value != "meVal")
                    {

                        String mt = placehdn.Value;
                        String[] vals = mt.Split('$');
                        String lb = blhdn.Value;
                        String[] lbVals = lb.Split('$');
                        String me = mshdn.Value;
                        String[] meVals = me.Split('$');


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

                DataTable headR = Exp.getHeadRecord_Weekly(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), sfcode, dt3, WeekId.SelectedValue.ToString());
                if (headR.Rows[0]["Status"].ToString() == "1" || headR.Rows[0]["Status"].ToString() == "7" || headR.Rows[0]["Status"].ToString() == "8")
                {
                    btnSave.Visible = false;
                    btnDrftSave.Visible = false;
                    messageId.Visible = true;
                    messageId.Text = "Expense yet to proccess";
                    if (dsFileName.Tables[0].Rows[0][0].ToString() != "")
                    {
                        divLinkattach.Visible = true;
                        aTagAttach.HRef = "~/" + dsFileName.Tables[0].Rows[0]["File_Path"].ToString();
                        string[] str = dsFileName.Tables[0].Rows[0]["File_Path"].ToString().Split('/');
                        lblViewAttach.Text = "Bills Download Here";
                        dvPage.Visible = false;
                        divAttach.Visible = false;
                    }
                    else
                    {
                        lnkAttachment.Visible = false;
                        lbFileDel.Visible = false;
                        divAttach.Visible = false;
                    }

                }
                else if (headR.Rows[0]["Status"].ToString() == "2")
                {
                    messageId.Visible = true;
                    messageId.Text = "Expense proccessed";
                    btnSave.Visible = false;
                    btnDrftSave.Visible = false;
                    if (dsFileName.Tables[0].Rows[0][0].ToString() != "")
                    {
                        divLinkattach.Visible = true;
                        aTagAttach.HRef = "~/" + dsFileName.Tables[0].Rows[0]["File_Path"].ToString();
                        string[] str = dsFileName.Tables[0].Rows[0]["File_Path"].ToString().Split('/');
                        lblViewAttach.Text = "Bills Download Here";
                        dvPage.Visible = false;
                        divAttach.Visible = false;
                    }
                    else
                    {
                        lnkAttachment.Visible = false;
                        lbFileDel.Visible = false;
                        divAttach.Visible = false;
                    }


                }
                else
                {
                    messageId.Visible = false;

                }



            }
            else
            {



                DataSet dsleavetyp = null;
                expenseDataset = Exp.getExpense_MGR_Weekly(sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), WeekId.SelectedValue.ToString());
                //placeDataset = Exp.getPlaceMGRNEW(sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());
                if (divcode == "13" || divcode == "6" || divcode == "14" || divcode == "9" || divcode == "7" || divcode == "15" || divcode == "4" || divcode == "31")
                {
                    placeDataset = Exp.MGR_Placeofwork_chm_stk(sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), divcode);
                }
                else
                {
                    placeDataset = Exp.getPlaceMGRNEW(sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());
                }
                MgrAllwTyp = Exp.getMGRAllowTyp(sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());
                DataTable excondnMGR = Exp1.EXCondnMGR(divcode, sfcode);

                dsleavetyp = Exp1.getleaveTyp(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), sfcode);
                DataTable leavtyp = dsleavetyp.Tables[0];
                Dictionary<String, String> allowValues = new Dictionary<String, String>();
                DataTable tt = Exp1.getMgrAppr(divcode);
                string osContn = "OS";
                if (tt.Rows.Count > 0)
                {
                    if ("EX".Equals(tt.Rows[0]["Last_Os_Wrkconsider"].ToString()))
                    {
                        osContn = "EX";
                    }
                    else
                    {
                        osContn = "OS";
                    }
                }
                string osSingleContn = "OS";
                if (tt.Rows.Count > 0)
                {
                    if ("EX".Equals(tt.Rows[0]["Last_Os_Wrkconsider"].ToString()))
                    {
                        osSingleContn = "EX";
                    }
                    else
                    {
                        osSingleContn = "OS";
                    }
                }

                DataTable t1 = expenseDataset.Tables[0];
                DataTable t2 = placeDataset.Tables[0];
                DataTable t7 = MgrAllwTyp.Tables[0];

                foreach (DataRow row in t1.Rows)
                {
                    //String filter = "Activity_Date='" + row["Activity_Date"].ToString() + "'";
                    String filter = "dcr_date1='" + row["ADate"].ToString() + "'";
                    DataRow[] rows = t2.Select(filter);


                    if (!(row["Worktype_Name_M"].Equals("Field Work")))
                    {
                        string filter8 = "Work_Type_Name='" + row["Worktype_Name_M"].ToString() + "'";
                        DataRow[] ss = owt.Select(filter8);
                        if (ss.Count() > 0)
                        {
                            row["Type_Code"] = ss[0]["Work_Type_Code"];
                        }
                    }

                    foreach (DataRow r in rows)
                    {

                        if (row["TerrPlaces"] != null && row["TerrPlaces"].ToString() != "")
                        {
                            row["TerrPlaces"] = row["TerrPlaces"].ToString() + "," + r["TerrPlaces"] + "(" + r["Type_Code"].ToString() + ")";
                        }
                        else
                        {
                            row["TerrPlaces"] = r["TerrPlaces"] + "(" + r["Type_Code"].ToString() + ")";
                        }


                        String old = "";
                        String curr = "";
                        string curr1 = r["Hill_station"].ToString();

                        if ((curr1 != "" || curr1 != null) && curr1 == "Y")
                        {
                            row["Hill_Station"] = "Y";
                            row["Hill_Fare"] = r["Fare"].ToString();
                        }
                        if (row["Type_Code"] != null)
                        {
                            old = row["Type_Code"].ToString();
                        }
                        if (r["Type_Code"] != null)
                        {
                            curr = r["Type_Code"].ToString();
                        }
                        if (old == "")
                        {
                            row["Type_Code"] = curr;
                        }
                        else if (old.Equals("OS-EX"))
                        {
                        }
                        else if (curr.Equals("OS-EX"))
                        {
                            row["Type_Code"] = curr;
                        }
                        else if (curr.Equals("OS") && !old.Equals("OS-EX"))
                        {
                            row["Type_Code"] = curr;
                        }
                        else if (old.Equals("OS"))
                        {
                        }
                        else if (old.Equals("EX"))
                        {
                        }
                        else if (old.Equals("HQ") && curr.Equals("EX"))
                        {
                            row["Type_Code"] = curr;
                        }
                        else
                        {
                            row["Type_Code"] = curr;
                        }
                    }
                    DataRow[] rows1 = t7.Select(filter);
                    foreach (DataRow r1 in rows1)
                    {
                        string tp1 = r1["typcode"].ToString();
                        row["TypMGR"] = r1["typcode"];

                        if (tp1 == "OS")
                        {
                            row["Type_Code"] = "OS";
                        }

                    }

                }

                t1.Columns.Add("PrevType");
                t1.Columns.Add("NextType");
                t1.Columns.Add("PrevName");
                t1.Columns.Add("NextName");
                t1.Columns.Add("Allowance");
                t1.Columns.Add("Distance");
                t1.Columns.Add("Fare");
                t1.Columns.Add("Total");
                t1.Columns.Add("catTemp");
                t1.Columns.Add("temtyp");
                t1.Columns.Add("PrevPlace");
                t1.Columns.Add("NextPlace");
                t1.Columns.Add("Nextsfcode");
                t1.Columns.Add("Prevsfcode");
                t1.Columns.Add("PrevMGRType");
                t1.Columns.Add("NextMGRType");
                t1.Columns.Add("PrevWtype");
                t1.Columns.Add("NextWtype");
                t1.Rows.Add();
                string toPlace = "";
                double tDistance = 0;
                for (int i = 0; i < t1.Rows.Count; i++)
                {
                    try
                    {

                        int prevIndex = (i == 0 ? i : i - 1);
                        int nextIndex = (i == t1.Rows.Count - 1 ? i : i + 1);
                        DataRow currRow = t1.Rows[i];
                        DataRow prevRow = t1.Rows[prevIndex];
                        DataRow nextRow = t1.Rows[nextIndex];
                        currRow["PrevType"] = prevRow["Type_Code"];
                        currRow["NextType"] = nextRow["Type_Code"];
                        currRow["PrevMGRType"] = prevRow["TypMGR"];
                        currRow["NextMGRType"] = nextRow["TypMGR"];
                        String prev = currRow["PrevType"].ToString();
                        String next = currRow["PrevType"].ToString();
                        currRow["PrevName"] = prevRow["sf_Name"];
                        currRow["NextName"] = nextRow["sf_Name"];
                        String prev1 = currRow["PrevName"].ToString();
                        String next1 = currRow["NextName"].ToString();
                        currRow["PrevPlace"] = prevRow["TerrPlaces"];
                        currRow["NextPlace"] = nextRow["TerrPlaces"];
                        currRow["PrevWtype"] = prevRow["Worktype_Name_M"];
                        currRow["NextWtype"] = nextRow["Worktype_Name_M"];
                        currRow["Prevsfcode"] = prevRow["Territory_Name1"];
                        currRow["Nextsfcode"] = nextRow["Territory_Name1"];
                        currRow["Allowance"] = (currRow["Type_Code"] == null ? "0" : (currRow["Type_Code"].ToString() == "HQ" ? hq : currRow["Type_Code"].ToString() == "OS" ? os : currRow["Type_Code"].ToString() == "EX" ? ex : currRow["Type_Code"].ToString() == "OS-EX" ? os : "0"));
                        string nextPlace = currRow["NextPlace"].ToString();
                        string currPlace = currRow["TerrPlaces"].ToString();
                        string prevPlace = currRow["PrevPlace"].ToString();
                        string curwtype = currRow["Worktype_Name_M"].ToString();
                        string prevwtype = currRow["PrevWtype"].ToString();
                        string nextwtype = currRow["NextWtype"].ToString();
                        string prevsfcode = currRow["Prevsfcode"].ToString();
                        string nextsfcode = currRow["Nextsfcode"].ToString();
                        string currsfcode = currRow["Territory_Name1"].ToString();
                        string prevMGRTyp = currRow["PrevMGRType"].ToString();
                        string nextMGRTyp = currRow["NextMGRType"].ToString();
                        string currMGRTyp = currRow["TypMGR"].ToString();
                        string currsfname1 = currRow["Territory_Name2"].ToString();
                        String currCatType = "";
                        String prevCatType = "";
                        String nextCatType = "";
                        String currsfname = "";
                        if (curwtype != "" && curwtype != "Field Work" && currsfname1 != "")
                        {
                            String filterp1 = "Work_Type_Name='" + currRow["Worktype_Name_M"].ToString() + "'";
                            DataRow[] othallw = allowanceTab1.Select(filterp1);
                            if (othallw.Count() > 0)
                            {
                                foreach (DataRow r1 in othallw)
                                {

                                    ex = r1["Fixed_amount1"].ToString();
                                    os = r1["Fixed_amount2"].ToString();
                                    hq = r1["Fixed_amount"].ToString();
                                }
                            }
                            else
                            {
                                foreach (DataRow row in allowanceTab.Rows)
                                {
                                    ex = row["ex_allowance"].ToString();
                                    os = row["os_allowance"].ToString();
                                    hq = row["hq_allowance"].ToString();
                                    hill = row["os_allowance"].ToString();
                                    fare = Convert.ToDouble(row["fare"].ToString());
                                    rangeFare = Convert.ToDouble(row["Range_of_Fare1"].ToString());
                                    rangeFare2 = Convert.ToDouble(row["Range_of_Fare2"].ToString());
                                    allowStr = ex + "@" + os + "@" + hq + "@" + fare + "@" + hill;
                                }
                            }
                        }
                        else
                        {
                            foreach (DataRow row in allowanceTab.Rows)
                            {
                                ex = row["ex_allowance"].ToString();
                                os = row["os_allowance"].ToString();
                                hq = row["hq_allowance"].ToString();
                                hill = row["os_allowance"].ToString();
                                fare = Convert.ToDouble(row["fare"].ToString());
                                rangeFare = Convert.ToDouble(row["Range_of_Fare1"].ToString());
                                rangeFare2 = Convert.ToDouble(row["Range_of_Fare2"].ToString());
                                allowStr = ex + "@" + os + "@" + hq + "@" + fare + "@" + hill;
                            }
                        }
                        currRow["Allowance"] = (currRow["Type_Code"] == null ? "0" : (currRow["Type_Code"].ToString() == "HQ" ? hq : currRow["Type_Code"].ToString() == "OS" ? os : currRow["Type_Code"].ToString() == "EX" ? ex : currRow["Type_Code"].ToString() == "OS-EX" ? os : "0"));
                        if (currRow["Activity_Date"].ToString() != "")
                        {
                            String filterp = "Activity_Date='" + currRow["Activity_Date"].ToString() + "'";
                            DataRow[] lp = leavtyp.Select(filterp);

                            foreach (DataRow r in lp)
                            {

                                currRow["Worktype_Name_M"] = r["WType_SName"].ToString();
                            }
                        }
                        currsfname = currRow["territory_code2"].ToString();
                        if (currsfname.Contains(','))
                        {
                            currsfname = currRow["Territory_Name3"].ToString();
                        }
                        if (currRow["TypMGR"].ToString() == "OS")
                        {
                            currRow["Type_Code"] = "OS";
                        }
                        if (currRow["Type_Code"] != null)
                        {
                            currCatType = currRow["Type_Code"].ToString();
                        }
                        if (prevRow["prevType"] != null)
                        {
                            prevCatType = currRow["prevType"].ToString();
                        }
                        if (nextRow["nextType"] != null)
                        {
                            nextCatType = currRow["nextType"].ToString();

                        }
                        int intcnt = 0;
                        string temptype = "";
                        if (curwtype != "Field Work")
                        {

                            if (currCatType == "FA" && nextCatType == "FA" && curwtype == nextwtype && curwtype == prevwtype && i != 0 && (prevCatType == "FA" || prevCatType == "FF" || prevCatType == "FM"))
                            {
                                intcnt = 1;
                                temptype = "FM";
                            }
                            else if (currCatType == "FA" && nextCatType == "FA" && curwtype != nextwtype && curwtype != prevwtype && (prevCatType == "FA" || prevCatType == "FF" || prevCatType == "FM"))
                            {
                                intcnt = 1;
                                temptype = "FD";
                            }
                            else if (currCatType == "FA" && nextCatType == "FA" && curwtype != nextwtype && curwtype == prevwtype && (prevCatType == "FA" || prevCatType == "FF" || prevCatType == "FM"))
                            {
                                intcnt = 1;
                                temptype = "FF";
                            }
                            else if (currCatType == "FA" && nextCatType != "FA" && curwtype == nextwtype && curwtype != prevwtype && (prevCatType == "FA" || prevCatType == "FF" || prevCatType == "FM"))
                            {
                                intcnt = 1;
                                temptype = "FF";
                            }
                            else if (currCatType == "FA" && (prevCatType != "FA" || i == 0) && curwtype == nextwtype)
                            {
                                intcnt = 1;
                                temptype = "FF";
                            }
                            else if (currCatType == "FA" && curwtype != nextwtype && curwtype != prevwtype)
                            {
                                intcnt = 1;
                                temptype = "FD";
                            }
                            else if (currCatType == "FA" && curwtype != nextwtype)
                            {
                                intcnt = 1;
                                temptype = "FF";
                            }
                        }
                        currRow["temtyp"] = temptype;
                        if (currCatType == "HQ")
                        {
                            currRow["Territory_Name"] = getDisplayPlaceOfWork(currRow["Territory_Name2"].ToString());
                            currRow["Distance"] = "0";
                            currRow["Fare"] = 0;
                            double allow;
                            String filter = "sf_code='" + currsfname + "'";
                            DataRow[] ss2 = excondnMGR.Select(filter);
                            if (ss2.Count() > 0)
                            {
                                currRow["Allowance"] = ex;
                                currRow["Type_Code"] = "EX";
                            }
                            DataTable oscondnMGR = Exp1.OSCondnMGR(divcode, sfcode, currsfname);

                            if (oscondnMGR.Rows.Count > 0)
                            {
                                currRow["Allowance"] = os;
                                currRow["Type_Code"] = "OS";
                            }

                            else
                            {
                                currRow["Allowance"] = hq;
                            }

                            double Hill_fare = 0;
                            if (currRow["Hill_Station"].ToString() == "Y")
                            {
                                currRow["Allowance"] = hill;
                                allow = Convert.ToDouble(hill.ToString());
                                Hill_fare = Convert.ToDouble(currRow["Hill_Fare"].ToString());
                            }
                            else
                            {
                                allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            }
                            currRow["Total"] = allow;

                            totalAllowance = totalAllowance + allow;
                            grandTotal = grandTotal + allow;


                        }
                        else if (currCatType == "EX" && curwtype == "Field Work")
                        {
                            currRow["Territory_Name"] = getDisplayPlaceOfWork(currRow["Territory_Name2"].ToString());

                            currRow["Allowance"] = ex;



                            double allow;
                            double Hill_fare = 0;
                            if (currRow["Hill_Station"].ToString() == "Y")
                            {
                                currRow["Allowance"] = hill;
                                allow = Convert.ToDouble(hill.ToString());
                                Hill_fare = Convert.ToDouble(currRow["Hill_Fare"].ToString());
                            }
                            else
                            {
                                allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            }



                            double total = +allow;
                            currRow["Total"] = total;
                            totalAllowance = totalAllowance + allow;

                            grandTotal = grandTotal + total;
                            pList = new ArrayList();
                            toPlace = "";



                        }




                        else if ((currCatType.Equals("OS") || currCatType.Equals("OS-EX")) && (prevCatType.Equals("HQ") || prevCatType.Equals("EX") || prevCatType.Equals("NA") || prevCatType.Equals("") || prevCatType.Equals("AS-FA") || prevCatType.Equals("FA") || prevCatType.Equals("FD") || prevCatType.Equals("FF") || i == 0) && (nextCatType.Equals("HQ") || nextCatType.Equals("EX") || nextCatType.Equals("NA") || nextCatType.Equals("") || nextCatType.Equals("AS-FE") || nextCatType.Equals("AS-FA") || nextCatType.Equals("FA") || nextCatType.Equals("FD") || nextCatType.Equals("FF")))
                        {
                            currRow["Territory_Name"] = getDisplayPlaceOfWork(currRow["Territory_Name2"].ToString());
                            if ("EX".Equals(osSingleContn))
                            {
                                if (currCatType.Equals("OS") || currCatType.Equals("OS-EX"))
                                {
                                    currRow["Allowance"] = ex;
                                    currRow["Type_Code"] = "EX";
                                }

                            }
                            else
                            {
                                if (currCatType.Equals("OS") || currCatType.Equals("OS-EX"))
                                {
                                    currRow["Allowance"] = ex;
                                    currRow["Type_Code"] = "EX";
                                }

                            }



                            double allow;
                            double Hill_fare = 0;
                            if (currRow["Hill_Station"].ToString() == "Y")
                            {
                                currRow["Allowance"] = hill;
                                allow = Convert.ToDouble(hill.ToString());
                                Hill_fare = Convert.ToDouble(currRow["Hill_Fare"].ToString());
                            }
                            else
                            {
                                allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            }




                            double total = allow;
                            currRow["Total"] = total;
                            totalAllowance = totalAllowance + allow;

                            grandTotal = grandTotal + total;
                            pList = new ArrayList();
                            toPlace = "";
                        }
                        else if ((currCatType.Equals("OS") || currCatType.Equals("OS-EX")) && (nextCatType.Equals("HQ") || nextCatType.Equals("EX") || nextCatType.Equals("NA") || nextCatType.Equals("") || nextCatType.Equals("AS-FA") || nextCatType.Equals("FA") || nextCatType.Equals("AS-FE")))
                        {
                            currRow["Territory_Name"] = getDisplayPlaceOfWork(currRow["Territory_Name2"].ToString());
                            if ("EX".Equals(osContn))
                            {
                                if (currCatType.Equals("OS") || currCatType.Equals("OS-EX"))
                                {
                                    currRow["Allowance"] = ex;
                                    currRow["Type_Code"] = "EX";
                                }

                            }
                            else
                            {
                                if (currCatType.Equals("OS") || currCatType.Equals("OS-EX"))
                                {
                                    currRow["Allowance"] = os;
                                    currRow["Type_Code"] = "OS";
                                }

                            }


                            double allow;
                            double Hill_fare = 0;
                            if (currRow["Hill_Station"].ToString() == "Y")
                            {
                                currRow["Allowance"] = hill;
                                allow = Convert.ToDouble(hill.ToString());
                                Hill_fare = Convert.ToDouble(currRow["Hill_Fare"].ToString());
                            }
                            else
                            {
                                allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            }



                            double total = allow;
                            currRow["Total"] = total;
                            totalAllowance = totalAllowance + allow;

                            grandTotal = grandTotal + total;

                            toPlace = "";



                            pList = new ArrayList();
                        }

                        else if ((currCatType.Equals("OS") || currCatType.Equals("OS-EX")) && (nextCatType.Equals("OS") || nextCatType.Equals("OS-EX") || nextCatType.Equals("")))
                        {

                            currRow["Territory_Name"] = getDisplayPlaceOfWork(currRow["Territory_Name2"].ToString());






                            double allow;

                            double Hill_fare = 0;
                            if (currRow["Hill_Station"].ToString() == "Y")
                            {
                                currRow["Allowance"] = hill;
                                allow = Convert.ToDouble(hill.ToString());
                                Hill_fare = Convert.ToDouble(currRow["Hill_Fare"].ToString());
                            }
                            else
                            {
                                allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            }



                            double total = allow;
                            currRow["Total"] = total;
                            totalAllowance = totalAllowance + allow;


                            grandTotal = grandTotal + total;


                            toPlace = "";


                            pList = new ArrayList();





                        }

                        else if (!(currRow["Worktype_Name_M"].Equals("Field Work")) && !(currRow["Worktype_Name_M"].Equals("Weekly Off")) && !(currRow["Worktype_Name_M"].Equals("Holiday")))
                        {
                            currRow["Total"] = "0";

                            currRow["Distance"] = "0";
                            currRow["Fare"] = 0;
                            String filter = "Work_Type_Name='" + currRow["Worktype_Name_M"].ToString() + "'";
                            DataRow[] ss = owt.Select(filter);
                            if (ss.Count() > 0)
                            {
                                if (intcnt == 1)
                                {
                                    currRow["temtyp"] = temptype;
                                    currRow["type_code"] = temptype;
                                }
                                else
                                {
                                    currRow["catTemp"] = ss[0]["Allow_type"];
                                }
                            }
                        }
                        else
                        {
                            currRow["Territory_Name"] = getDisplayPlaceOfWork(currRow["Territory_Name2"].ToString());
                            double allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            currRow["Total"] = allow;
                            String filter = "Work_Type_Name='" + currRow["Worktype_Name_M"].ToString() + "'";
                            DataRow[] ss = owt.Select(filter);
                            if (ss.Count() > 0)
                            {
                                currRow["Type_Code"] = ss[0]["Allow_type"];
                            }
                            if (currRow["Allowance"].ToString().Equals("0"))
                            {

                                currRow["Allowance"] = "";
                                currRow["Distance"] = "0";
                            }
                            else
                            {

                                currRow["Distance"] = "0";
                            }



                            double totFare = fare;

                            totalAllowance = totalAllowance + allow;
                            totalDistance = totalDistance + 0;

                            grandTotal = grandTotal + allow;

                            toPlace = "";
                        }
                        if (currRow["Activity_Date"].ToString() == null || currRow["Activity_Date"].ToString() == "")
                        {
                            currRow["Allowance"] = totalAllowance;

                            currRow["Total"] = grandTotal;



                        }
                        if (currRow["Worktype_Name_M"].ToString().Equals("Weekly Off") || currRow["Worktype_Name_M"].ToString().Equals("Holiday"))
                        {

                            currRow["theDayName"] = "<span style='background-color:#FFE2D5'>" + currRow["theDayName"].ToString() + "</span>";
                        }

                    }
                    catch (Exception ex1)
                    {
                        Console.WriteLine("Exception Type: {0}", ex1.GetType());
                        Console.WriteLine("  Message: {0}", ex1.Message);
                    }

                }


                misExp.Visible = true;
                grdExpMain.Visible = true;
                grdExpMain.DataSource = t1;
                grdExpMain.DataBind();


            }




            // fixedExpense.InnerHtml = "180";
            Othtotal.Value = "0";
            double tot = grandTotal + otherExpAmnttot;
            grandTotalName.InnerHtml = tot.ToString();

            foreach (GridViewRow gridRow in grdExpMain.Rows)
            {
                Label lblCat = (Label)gridRow.FindControl("lblCat");
                Label lblWorkType = (Label)gridRow.FindControl("lblWorkType");
                HiddenField allowTypeVal = (HiddenField)gridRow.FindControl("allowTypeHidden");
                HiddenField allowTypeHidden = (HiddenField)gridRow.FindControl("allowTypeHidden1");
                HiddenField allowTypeHidden2 = (HiddenField)gridRow.FindControl("allowTypeHidden2");
                DropDownList allowType = ((DropDownList)gridRow.FindControl("AllowType"));
                DropDownList toBox = ((DropDownList)gridRow.FindControl("toPlace"));
                Label allTypLbl = ((Label)gridRow.FindControl("lblCat"));
                TextBox txtAllow = ((TextBox)gridRow.FindControl("txtAllow"));
                TextBox txtDist = ((TextBox)gridRow.FindControl("txtDist"));
                Label allowLbl = ((Label)gridRow.FindControl("lblAllw"));
                TextBox txtFare = ((TextBox)gridRow.FindControl("txtFare"));
                Label fareLbl = ((Label)gridRow.FindControl("lblFare"));
                Label lblDistance = ((Label)gridRow.FindControl("lblDistance"));
                Label lbl_aDate = (Label)gridRow.FindControl("lbl_ADate");
                string date = lbl_aDate.Text + "_MT";

                HtmlTable tablid = ((HtmlTable)gridRow.FindControl("MT_table"));
                HtmlTable tablid2 = ((HtmlTable)gridRow.FindControl("tableId2"));
                HtmlTable tablid3 = ((HtmlTable)gridRow.FindControl("tableId3"));
                HiddenField toHidden = (HiddenField)gridRow.FindControl("toHidden");
                HtmlButton dtlBtn = ((HtmlButton)gridRow.FindControl("dtlBtn"));
                String filter = "Work_Type_Name='" + lblWorkType.Text + "' and Allow_type='" + allTypLbl.Text + "'";
                String filter1 = "Work_Type_Name='" + lblWorkType.Text + "'";
                string filter2 = "work_Type_Name='" + lblWorkType.Text + "'";
                if ("Field Work".Equals(lblWorkType.Text) && ("".Equals(allTypLbl.Text) || "0".Equals(allTypLbl.Text) || "--Select--".Equals(allTypLbl.Text)))
                {
                    allTypLbl.Text = "AE-FE";
                    allowTypeHidden.Value = "AE-FE";
                    allowTypeHidden2.Value = "AE-FE";
                }
                if (lblWorkType.Text == "" )//|| lblWorkType.Text == "Weekly Off" || lblWorkType.Text == "Holiday" || lblWorkType.Text.Contains("Leave"))
                {
                    tablid.Visible = false;
                    tablid2.Visible = false;
                    tablid3.Visible = false;
                    //gridRow.Cells[7].Text = ""; 
                    //gridRow.Cells[7].Controls.Add(getMTTable());
                    //gridRow.Cells[8].Text = "";
                    //gridRow.Cells[9].Text = "";


                }

                if ((divcode.ToString() == "2" || divcode.ToString() == "6") && ("OS".Equals(allTypLbl.Text)))
                {
                    txtAllow.Visible = true;
                    allowLbl.Visible = false;

                }


                if (!"Field Work".Equals(lblWorkType.Text) || !"Weekly Off".Equals(lblWorkType.Text) || !"Holiday".Equals(lblWorkType.Text) || !"Leave".Equals(lblWorkType.Text))
                {

                    if ("AA-NF".Equals(allowTypeHidden2.Value, StringComparison.OrdinalIgnoreCase))
                    {

                        allowType.Visible = false;
                        allTypLbl.Visible = true;
                        txtAllow.Visible = false;
                        allowLbl.Visible = true;

                        //  changeFromToCtrl(toLists, toBox, toHidden.Value, colors);
                    }
                    else if ("NA-FA".Equals(allowTypeHidden2.Value, StringComparison.OrdinalIgnoreCase))
                    {
                        allowType.Visible = false;
                        allTypLbl.Visible = true;
                        allowLbl.Text = "";
                        txtAllow.Visible = false;
                        allowLbl.Visible = true;
                        allowLbl.Text = "0";

                        // changeFromToCtrl(toLists, toBox, toHidden.Value, colors);
                    }
                    else if ("AE-FE".Equals(allowTypeHidden2.Value, StringComparison.OrdinalIgnoreCase))
                    {

                        allowType.Visible = false;
                        allowType.SelectedValue = allowTypeVal.Value;
                        allTypLbl.Visible = true;
                        txtAllow.Visible = true;
                        allowLbl.Visible = false;

                        // changeFromToCtrl(toLists, toBox, toHidden.Value, colors);
                    }
                    else if ("AA-FE".Equals(allowTypeHidden2.Value, StringComparison.OrdinalIgnoreCase))
                    {

                        allowType.Visible = false;
                        allTypLbl.Visible = true;
                        txtAllow.Visible = false;
                        allowLbl.Visible = true;

                        // changeFromToCtrl(toLists, toBox, toHidden.Value, colors);
                    }
                    else if ("AA-FA".Equals(allowTypeHidden2.Value, StringComparison.OrdinalIgnoreCase))
                    {
                        allowType.Visible = false;
                        allTypLbl.Visible = true;
                        txtAllow.Visible = false;
                        allowLbl.Visible = true;

                        //changeFromToCtrl(toLists, toBox, toHidden.Value, colors);
                    }
                    else if ("AS-FA".Equals(allowTypeHidden2.Value, StringComparison.OrdinalIgnoreCase))
                    {
                        allowType.Visible = true;
                        allowType.SelectedValue = allowTypeVal.Value;
                        allTypLbl.Visible = false;
                        txtAllow.Visible = false;
                        allowLbl.Visible = true;

                        // changeFromToCtrl(toLists, toBox, toHidden.Value, colors);
                    }
                    else if ("FA".Equals(allowTypeHidden2.Value, StringComparison.OrdinalIgnoreCase))
                    {
                        allowType.Visible = false;
                        allTypLbl.Visible = true;
                        txtAllow.Visible = false;
                        allowLbl.Visible = true;

                        // changeFromToCtrl(toLists, toBox, toHidden.Value, colors);
                    }
                    else if ("FF".Equals(allowTypeHidden2.Value, StringComparison.OrdinalIgnoreCase))
                    {
                        allowType.Visible = false;
                        allTypLbl.Visible = true;
                        txtAllow.Visible = false;
                        allowLbl.Visible = true;

                        // changeFromToCtrl(toLists, toBox, toHidden.Value, colors);
                    }
                    else if ("FM".Equals(allowTypeHidden2.Value, StringComparison.OrdinalIgnoreCase))
                    {
                        allowType.Visible = false;
                        allTypLbl.Visible = true;
                        txtAllow.Visible = false;
                        allowLbl.Visible = true;

                        // changeFromToCtrl(toLists, toBox, toHidden.Value, colors);
                    }
                    else if ("FD".Equals(allowTypeHidden2.Value, StringComparison.OrdinalIgnoreCase))
                    {
                        allowType.Visible = false;
                        allTypLbl.Visible = true;
                        txtAllow.Visible = false;
                        allowLbl.Visible = true;

                        //  changeFromToCtrl(toLists, toBox, toHidden.Value, colors);
                    }
                    else if ("AS-FE".Equals(allowTypeHidden2.Value, StringComparison.OrdinalIgnoreCase))
                    {
                        allowType.Visible = true;
                        allowType.SelectedValue = allowTypeVal.Value;
                        allTypLbl.Visible = false;
                        txtAllow.Visible = false;
                        allowLbl.Visible = true;

                        //changeFromToCtrl(toLists, toBox, toHidden.Value, colors);
                    }
                    else if ("AE-FA".Equals(allowTypeHidden2.Value, StringComparison.OrdinalIgnoreCase))
                    {

                        allowType.Visible = false;
                        allTypLbl.Visible = true;
                        txtAllow.Visible = true;
                        allowLbl.Visible = false;
                        // changeFromToCtrl(toLists, toBox, toHidden.Value, colors);
                    }
                }

            }



        }
        catch (Exception ex)
        {
            Console.WriteLine("Exception Type: {0}", ex.GetType());
            Console.WriteLine("  Message: {0}", ex.Message);
            Response.Write(ex.Message);
        }
    }
    protected void lbFileDel_Onclick(object sender, EventArgs e)
    {
        lblAttachment.Text = "";
        lbFileDel.Visible = false;
        //pnlViewInbox.Style.Add("visibility", "hidden");
        //pnlViewMailInbox.Style.Add("visibility", "hidden");

    }

    private double rangeDistanceCalcOtherType(int d, double totFare, int indOs)
    {
        if (range > 0)
        {
            int onewayDistance = indOs;
            if (onewayDistance > range2 && range2 > 0)
            {
                if ("Consolidated".Equals(rangeType2))
                {
                    totFare = d * rangeFare2;
                }
                else
                {
                    //double f1 = ((onewayDistance - range2) * rangeFare2)*2;
                    // double f2 = (range2*2) * fare;
                    double f1 = ((onewayDistance - range2) * rangeFare2);
                    double f2 = ((range2 - range) * rangeFare);
                    double f3 = (range) * fare;
                    totFare = f1 + f2 + f3;
                }
            }
            else if (onewayDistance > range && range > 0)
            {
                if ("Consolidated".Equals(rangeType))
                {
                    totFare = d * rangeFare;
                }
                else
                {
                    double f1 = ((onewayDistance - range) * rangeFare);
                    double f2 = (range) * fare;

                    totFare = f1 + f2;
                }
            }
            else
            {
                totFare = d * fare;
            }

        }
        return totFare;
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
        values["wk"] = WeekId.SelectedValue.ToString();
        values["period"] = "";
        values["File_Path"] = Attachpath;
        HiddenField frmTovalues = (HiddenField)FindControl("frmTovalues");
        values["frmTovalues"] = frmTovalues.Value;
        if (flag)
        {
            values["flag"] = "1";
        }
        else
        {
            values["flag"] = "0";
        }


        int iReturn = -1;
        Distance_calculation_001 dist = new Distance_calculation_001();
        DataTable ds1 = dist.getFieldForce(divcode, sfcode);
        string soj = ds1.Rows[0]["sf_joining_date"].ToString();
        values["soj"] = soj;
        sNo = dist.getValidheadRecordNo_Weekly(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), sfcode, soj, WeekId.SelectedValue.ToString());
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

        dist.addHeadRecordMgr_Weekly(values);

        Dictionary<int, Dictionary<String, String>> valueList = new Dictionary<int, Dictionary<String, String>>();
        int count = 0;
        foreach (GridViewRow gridRow in grdExpMain.Rows)
        {

            values = new Dictionary<String, String>();
            values["sf_code"] = sfcode;
            values["div_code"] = divcode;
            values["month"] = monthId.SelectedValue.ToString();
            values["year"] = yearID.SelectedValue.ToString();
            values["wk"] = WeekId.SelectedValue.ToString();
            Label lbl_aDate = (Label)gridRow.FindControl("lbl_ADate");
            string date = lbl_aDate.Text;
            Label lblDayName = (Label)gridRow.FindControl("lblDayName");
            Label lblWorkType = (Label)gridRow.FindControl("lblWorkType");
            Label lblTerritoryName = (Label)gridRow.FindControl("lblTerritoryName");
            Label lblCat = (Label)gridRow.FindControl("lblCat");
            HiddenField adateHidden = (HiddenField)gridRow.FindControl("adateHidden");
            HiddenField allowTypeHidden = (HiddenField)gridRow.FindControl("allowTypeHidden");
            HiddenField allowTypeHidden1 = (HiddenField)gridRow.FindControl("allowTypeHidden1");
            Label lblAllw = (Label)gridRow.FindControl("lblAllw");
            HiddenField allowHidden = (HiddenField)gridRow.FindControl("allowHidden");
            Label lblTotal = (Label)gridRow.FindControl("lblTotal");
            HiddenField totHidden = (HiddenField)gridRow.FindControl("totHidden");
            HiddenField mtHidden = (HiddenField)gridRow.FindControl("mtHiddenCon");
            HiddenField mtHidden1 = (HiddenField)gridRow.FindControl("lbHiddenCon");
            HiddenField mtHidden2 = (HiddenField)gridRow.FindControl("meHiddenCon");
            HiddenField mtHiddenamt = (HiddenField)gridRow.FindControl("mtHiddenField");
            HiddenField mtHidden1amt = (HiddenField)gridRow.FindControl("lbHiddenField");
            HiddenField mtHidden2amt = (HiddenField)gridRow.FindControl("meHiddenField");

            //HiddenField remarksHidden = (HiddenField)gridRow.FindControl("remarksHidden");
            values["dayName"] = lblDayName.Text;
            values["adate"] = date;
            values["soj"] = soj;
            values["adate1"] = adateHidden.Value;
            values["dayName"] = lblDayName.Text;
            values["workType"] = lblWorkType.Text;
            values["terrName"] = lblTerritoryName.Text;
            values["cat"] = allowTypeHidden.Value;
            values["allowance"] = allowHidden.Value;
            values["distance"] = "";
            values["remarks"] = "";
            values["fare"] = "";
            values["total"] = totHidden.Value;
            values["from"] = "";
            values["to"] = "";
            values["catTemp"] = allowTypeHidden1.Value;
            values["Place_travel"] = mtHidden.Value;
            values["Boad_lodge"] = mtHidden1.Value;
            values["Mis_exp"] = mtHidden2.Value;
            values["Place_Amt"] = mtHiddenamt.Value;
            values["Boad_lodge_Amt"] = mtHidden1amt.Value;
            values["Mis_exp_Amt"] = mtHidden2amt.Value;
            if (date != "")
            {
                valueList[count] = values;
                count = count + 1;
                //iReturn = dist.addDetailRecord(values);
            }
        }


        iReturn = dist.addAllDetailRecordMgr_Weekly(valueList);


        //HiddenField otherExpValues = (HiddenField)FindControl("otherExpValues");
        //dist.deleteOtheExp(sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), soj);
        //string[] splitVal = otherExpValues.Value.Split('~');
        //string[] rms = splitVal[0].Split(',');
        //string[] amount = splitVal[1].Split(',');
        //string[] exp = splitVal[2].Split(',');
        //for (int p = 0; p < exp.Length; p++)
        //{
        //    isEmpty = false;
        //    string[] e = exp[p].Split('=');
        //    iReturn = dist.addOthExpRecord(e[0], e[1], amount[p], rms[p], sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), soj);
        //}


        if (iReturn > 0)
        {


            //ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');</script>");
            //if ("1".Equals(home))
            //{
            //    Response.Redirect("../../Default_MGR.aspx");
            //}
            //else
            //{
            //    Response.Redirect("RptAutoExpense_Mgr_RM_script.aspx");
            //}
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='RptAutoExpense_Mgr_RM_script.aspx'</script>");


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
        addHeaderColStyle(cell3);
        label.Text = "Comments";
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
    private void generateOtherExpControls(Distance_calculation_001 dist)
    {
        DataTable ds = dist.getFieldForce(divcode, sfcode);
        string dt3 = ds.Rows[0]["sf_joining_date"].ToString();
        DataTable t2 = dist.getSavedOtheExpRecord(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), sfcode, dt3);
        HtmlTable htmlTable = (HtmlTable)FindControl("tableId");
        DataTable otherExp1 = dist.getOthrExpMGR(divcode, ds.Rows[0]["Designation_Code"].ToString());

        for (int p = htmlTable.Rows.Count - 1; p > 0; p--)
        {
            if (t2.Rows.Count > 0)
                htmlTable.Rows.RemoveAt(p);
            else
            {
                //generateOtherExpListData(otherExp1);
            }

        }
        for (int i = 0; i < t2.Rows.Count; i++)
        {

            HtmlTableRow r = new HtmlTableRow();
            DropDownList d = new DropDownList();
            d.ID = "otherExp_" + i;
            d.CssClass = "otherExp";


            if (otherExp1.Rows.Count > 0)
            {
                foreach (DataRow row in otherExp1.Rows)
                {
                    ListItem list = new ListItem();
                    list.Text = row["Expense_Parameter_Name"].ToString();
                    list.Value = row["Expense_Parameter_Code"].ToString() + "##" + row["Fixed_Amount1"].ToString();
                    d.Items.Add(list);
                }
                d.Items.Insert(0, new ListItem("--Select--", "0"));

            }
            string amnt = t2.Rows[i]["amt"].ToString();
            otherExpAmnttot = otherExpAmnttot + Convert.ToInt32(amnt);
            string rm = t2.Rows[i]["remarks"].ToString();
            d.Text = t2.Rows[i]["Paritulars"].ToString();
            d.Items.FindByText(t2.Rows[i]["Paritulars"].ToString()).Selected = true;
            HtmlTableCell cell1 = new HtmlTableCell();
            cell1.Controls.Add(d);
            r.Cells.Add(cell1);

            HtmlTableCell cell2 = new HtmlTableCell();
            TextBox box = new TextBox();
            Literal lit = new Literal();
            lit.Text = @"<input type='text' class='textbox' name='OthExpVal' id='OthExpVal_" + i + "' runat='server' value='" + amnt + "' size='6' maxlength=4 onkeyup='OthExpCalc(this)'/>";
            HtmlTable table = new HtmlTable();
            System.Text.StringBuilder sb = new System.Text.StringBuilder("");
            System.IO.StringWriter tw = new System.IO.StringWriter(sb);
            HtmlTextWriter hw = new HtmlTextWriter(tw);
            box.RenderControl(hw);


            cell2.Controls.Add(lit);
            r.Cells.Add(cell2);
            HtmlTableCell cell3 = new HtmlTableCell();
            TextBox box1 = new TextBox();
            lit = new Literal();
            lit.Text = @"<input type='text' class='textbox' name='OthExpRmk' id='OthExpRmk_" + i + "' runat='server' value='" + rm + "' size='50' onkeyup='OthExpCalc(this)'/>";
            sb = new System.Text.StringBuilder("");
            tw = new System.IO.StringWriter(sb);
            hw = new HtmlTextWriter(tw);
            box1.RenderControl(hw);

            cell3.Controls.Add(lit);
            r.Cells.Add(cell3);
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
        }
    }



}