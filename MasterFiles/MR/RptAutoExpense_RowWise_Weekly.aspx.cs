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
using System.Data.SqlClient;
public partial class MasterFiles_MR_RptAutoExpense : System.Web.UI.Page
{

    bool isSavedPage = false;
    bool isEmpty = true;
    string strFileDateTime = string.Empty;
    string sfcode = string.Empty;
    string divcode = string.Empty;
    DataSet expenseDataset = null;
    DataSet placeDataset = null;
    DataSet AliasplaceDataset = null;
    DataTable HillStationPlaces = null;
    double otherExpAmnttot = 0;
    int typ = 0;
    int sNo = 0;
    string frmToPls = string.Empty;
    ArrayList pList = new ArrayList();
    ArrayList pList1 = new ArrayList();
    string home = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        sfcode = Convert.ToString(Session["Sf_Code"]);
        divcode = Convert.ToString(Session["div_code"]);
        sfCode.Value = sfcode;
        divCode.Value = divcode;

        if (Request.QueryString["home"] != null)
        {
            home = Request.QueryString["home"].ToString();
        }
        if (!IsPostBack)
        {
            GetMyMonthList();
            bind_year_ddl();

        }
        if (Request.QueryString["type"] != null)
        {
            //mainDiv.Style.Remove("background-color");
            //heading.Visible = true;
            string mon = Request.QueryString["mon"].ToString();
            string yr = Request.QueryString["year"].ToString();
            sfcode = Request.QueryString["sf_code"].ToString();
            monthId.SelectedValue = mon;
            yearID.SelectedValue = yr;


            //menu1.Visible = false;
            btnBack.Visible = false;
            //menuId.Visible = false;
            //heading.Visible = true;
            //twdid.Visible = true;
            //misExp.Visible = true;
            //grdExpMain.Visible = true;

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
        monthId.Items.Insert(0, new ListItem("  Select Month  ", "0"));
    }

    private void bind_year_ddl()
    {
        int year = (System.DateTime.Now.Year);
        for (int intCount = 2017; intCount <= year + 1; intCount++)
        {
            yearID.Items.Add(intCount.ToString());
        }
        yearID.Items.Insert(0, new ListItem("  Select Year  ", "0"));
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
                string p1 = p.Substring(0, p.LastIndexOf('('));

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
                        //distinctValues = distinctValues + p1;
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
                    return "'" + i.Substring(0, i.LastIndexOf('(')) + "'";
                }
            }
        }
        return "''";
    }
    private string getOSEXPlace(string places)
    {
        if (null != places && places != "")
        {

            String[] iteams = places.Split(',');
            foreach (string i in iteams)
            {
                if (!i.Contains("(OS)") && i.Contains("(OS-EX"))
                {
                    return "'" + i.Substring(0, i.LastIndexOf('(')) + "'";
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
            string p1 = p.Substring(0, p.LastIndexOf('('));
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
            string p1 = p.Substring(0, p.LastIndexOf('('));
            if (distinctValues != "'")
                distinctValues = distinctValues + ",'" + p1 + "'";
            else
                distinctValues = distinctValues + p1 + "'";
        }

        return distinctValues.Replace("<span style=\"background-color:yellow\">", "");
    }
    private string getDisplayRemoveHQPlaces(string places)
    {
        string distinctValues = "";
        if (null != places && places != "")
        {
            String[] iteams = places.Split(',');
            var distSet = new HashSet<String>(iteams);
            int counter = 0;
            foreach (string p in distSet)
            {
                if (p.Contains("(EX"))
                {

                    string p1 = p.Substring(0, p.LastIndexOf('('));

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
        }
        return distinctValues;
    }
    protected void btnBack_Click(object sender, EventArgs e)
    {
        //mainDiv.Visible = false;
        //System.Threading.Thread.Sleep(time);
        //_css = "removeMainDiv";
        Response.Redirect("RptAutoExpense_RowWise_Weekly.aspx");
        mainDiv.Style.Remove("background-color");
        //mainDiv.Attributes.Add("class", mainDiv.Attributes["class"].Replace("mainDiv", "removeMainDiv"));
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
            //mainDiv.Style.Value = "background-color:white;padding:0 100px 100px";
            mainDiv.Style.Value = "background-color:white;padding:0 100px 100px;margin-left:-95px;width:100%;";
            Distance_calculation Exp = new Distance_calculation();
            Distance_calculation_001 Exp1 = new Distance_calculation_001();
            DataTable ds = Exp.getFieldForce(divcode, sfcode);
            DataTable owt = Exp.getotherWorkType(divcode);
            DataTable ofwt = Exp.getotherFieldWorkType(divcode);
            DataTable ofwtexos = Exp.getotherFieldWorkTypeEXOS(divcode);
            menuId.Visible = false;
            heading.Visible = true;
         
            mnthtxtId.InnerHtml = monthId.SelectedItem.ToString();
            yrtxtId.InnerHtml = yearID.SelectedValue.ToString();
            fieldforceId.InnerHtml = "Fieldforce Name :" + ds.Rows[0]["sf"].ToString();
            doj.InnerHtml = "DOJ :" + ds.Rows[0]["doj"].ToString();
            empId.InnerHtml = "Employee Code :" + ds.Rows[0]["Employee_Id"].ToString();
            DivId.InnerHtml = "Division Name :" + ds.Rows[0]["Division_name"].ToString();
            StsId.InnerHtml = "Status :" + ds.Rows[0]["Fieldforce_Type1"].ToString();
            Confirmdt.InnerHtml = "Confirmed date :" + ds.Rows[0]["sf_date_confirm"].ToString();
            double totalAllowance = 0;
            double totalDistance = 0;
            double totalFare = 0;
            double grandTotal = 0;
            double totaddexp = 0;
            otherExpAmnttot = 0;
           
            DataTable frmPlaceDT = Exp.getFrmandTo(divcode, sfcode);
            DataTable dist = Exp.getDist(divcode, sfcode);


            ListItem[] toLists = new ListItem[frmPlaceDT.Rows.Count];

            if (frmPlaceDT.Rows.Count > 0)
            {
                for (int i = 0; i < frmPlaceDT.Rows.Count; i++)
                {
                    DataRow row = frmPlaceDT.Rows[i];
                    ListItem list = new ListItem();
                    list.Text = row["Alias_Name"].ToString();
                    list.Value = row["territory_code"].ToString() + "~~" + row["Town_Cat"];
                    toLists[i] = list;
                }
            }




            DataSet dsAllowance = Exp.getAllow(sfcode);
            DataTable allowanceTab = dsAllowance.Tables[0];
            DataTable otherExpTable = Exp.getOthrExp(divcode, ds.Rows[0]["Designation_code"].ToString());

            String ex = "0";
            String os = "0";
            String hq = "0";
            String ex11 = "0";
            String os1 = "0";
            String hq1 = "0";
            string hill = "0";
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
                    hill = row["hill_allowance"].ToString();
                    fare = Convert.ToDouble(row["fare"].ToString());
                    rangeFare = Convert.ToDouble(row["Range_of_Fare1"].ToString());
                    rangeFare2 = Convert.ToDouble(row["Range_of_Fare2"].ToString());
                    allowStr = ex + "@" + os + "@" + hq + "@" + fare;
                }
                allowString.Value = allowStr;
            }

            String disValue = "";
            foreach (DataRow r in dist.Rows)
            {
                double fare11 = rangeDistanceCalcOtherType(Convert.ToInt32(r["Distance"]), fare, Convert.ToInt32(r["Distance"]));
                disValue = disValue + r["ToTown"].ToString().Trim() + "#" + r["Distance"] + "@" + fare11 + "$";

            }
            distString.Value = disValue;
            DataSet dsAllowance1 = null;

            if (ds.Rows[0]["sf_desgn"].ToString() == "N")
            {
                dsAllowance1 = Exp.NonMetro(divcode, ds.Rows[0]["Fieldforce_Type"].ToString());
            }
            else
            {
                dsAllowance1 = Exp.getAllowWorkTypeMetro(divcode, ds.Rows[0]["Fieldforce_Type"].ToString());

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
                    divAttach.Visible = false;
                }
            }
            else
            {
                dvPage.Visible = true;
                divAttach.Visible = true;
            }
           
            string dt3 = ds.Rows[0]["sf_joining_date"].ToString();
            if (Exp1.headRecordExist_Weekly(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), sfcode, dt3, WeekId.SelectedValue.ToString()))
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

                DataTable headR = Exp1.getHeadRecord_Weekly(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), sfcode, dt3, WeekId.SelectedValue.ToString());
                if (headR.Rows[0]["Status"].ToString() == "1" || headR.Rows[0]["Status"].ToString() == "7" || headR.Rows[0]["Status"].ToString() == "8")
                {
                    btnSave.Visible = false;
                    btnDrftSave.Visible = false;
                    messageId.Visible = true;
                    messageId.Text = "Expense yet to proccess";
                    if (dsFileName.Tables[0].Rows.Count > 0)
                    {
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


                DataSet dsExDist = null;
                DataSet dsleavetyp = null;
                DataSet dsExPlaces = null;
                expenseDataset = Exp.getExpense_MR_Weekly(sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(),WeekId.SelectedValue.ToString());
                placeDataset = Exp.getPlace(divcode, sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());
                dsExDist = Exp.getExDistance(divcode, sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());
                dsExPlaces = Exp.exmaxplaces(sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());
                DataTable exDistTab = dsExDist.Tables[0];
                DataTable dsExPlacesTab = dsExPlaces.Tables[0];
                dsleavetyp = Exp.getleaveTyp(monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString(), sfcode);
                DataTable leavtyp = dsleavetyp.Tables[0];
                Dictionary<String, String> allowValues = new Dictionary<String, String>();
                //bool FA = false;
                //bool VA = false;

                DataTable tt = Exp.getMgrAppr(divcode);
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
                if (tt.Rows.Count > 0)
                {
                    if ("Y".Equals(tt.Rows[0]["Row_wise_textbox"].ToString()))
                    {
                        grdExpMain.Columns[10].Visible = true;
                        grdExpMain.Columns[11].Visible = true;

                    }
                }


                DataTable t1 = expenseDataset.Tables[0];
                DataTable t2 = placeDataset.Tables[0];
                if (t1.Rows.Count <= 0)
                {
                    btnSave.Visible = false;
                }

                foreach (DataRow row in t1.Rows)
                {



                    String filter = "activity_Date1='" + row["ADate"].ToString() + "'";
                    //String filter = "Activity_Date='" + row["Activity_Date"].ToString() + "'";
                    DataRow[] rows = t2.Select(filter);
                    foreach (DataRow r in rows)
                    {

                        if (row["Territory_Name"] != null && row["Territory_Name"].ToString() != "")
                        {
                            row["Territory_Name"] = row["Territory_Name"].ToString() + "," + r["Territory_Name"] + "(" + r["Territory_Cat"].ToString() + "-" + r["cnt"].ToString() + ")";
                        }
                        else
                        {
                            row["Territory_Name"] = r["Territory_Name"] + "(" + r["Territory_Cat"].ToString() + "-" + r["cnt"].ToString() + ")";
                        }
                        if (row["Territory_Name1"] != null && row["Territory_Name1"].ToString() != "")
                        {
                            row["Territory_Name1"] = row["Territory_Name"].ToString() + "," + r["Territory_Name"] + "(" + r["Territory_Cat1"].ToString() + "-" + r["cnt"].ToString() + ")";
                        }
                        else
                        {
                            row["Territory_Name1"] = r["Territory_Name"] + "(" + r["Territory_Cat1"].ToString() + "-" + r["cnt"].ToString() + ")";
                        }

                        String old = "";
                        String curr = "";
                        string curr1 = r["Hill_station"].ToString();

                        if ((curr1 != "" || curr1 != null) && curr1 == "Y")
                        {
                            row["Hill_Station"] = "Y";
                        }
                        if (row["Territory_Cat"] != null)
                        {
                            old = row["Territory_Cat"].ToString();
                        }
                        if (r["Territory_Cat"] != null)
                        {
                            curr = r["Territory_Cat"].ToString();
                        }
                        if (old == "")
                        {
                            row["Territory_Cat"] = curr;
                        }
                        else if (old.Equals("OS-EX"))
                        {
                        }
                        else if (curr.Equals("OS-EX"))
                        {
                            row["Territory_Cat"] = curr;
                        }
                        else if (curr.Equals("OS") && !old.Equals("OS-EX"))
                        {
                            row["Territory_Cat"] = curr;
                        }
                        else if (old.Equals("OS"))
                        {
                        }
                        else if (old.Equals("EX"))
                        {
                        }
                        else if (old.Equals("HQ") && curr.Equals("EX"))
                        {
                            row["Territory_Cat"] = curr;
                        }
                        else
                        {
                            row["Territory_Cat"] = curr;
                        }
                    }
                    string curterr = row["Territory_Name1"].ToString();
                    //if (!(row["Worktype_Name_B"].Equals("Field Work")) && curterr == "" && curterr == null)
                    if (!(row["Worktype_Name_B"].Equals("Field Work")) && (curterr == "" || curterr == null))
                    {
                        filter = "Work_Type_Name='" + row["Worktype_Name_B"].ToString() + "'";
                        DataRow[] ss = owt.Select(filter);
                        if (ss.Count() > 0)
                        {
                            row["Territory_Cat"] = ss[0]["Allow_type"];
                        }
                    }
                }

                t1.Columns.Add("PrevType");
                t1.Columns.Add("NextType");
                t1.Columns.Add("Allowance");
                t1.Columns.Add("Distance");
                t1.Columns.Add("From_place");
                t1.Columns.Add("To_place");
                t1.Columns.Add("Fare");
                t1.Columns.Add("Total");
                t1.Columns.Add("catTemp");
                t1.Columns.Add("temtyp");
                t1.Columns.Add("rw_amount");
                t1.Columns.Add("rw_rmks");
                t1.Columns.Add("PrevPlace");
                t1.Columns.Add("NextPlace");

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
                        currRow["PrevType"] = prevRow["Territory_Cat"];
                        currRow["NextType"] = nextRow["Territory_Cat"];
                        String prev = currRow["PrevType"].ToString();
                        String next = currRow["PrevType"].ToString();
                        currRow["PrevPlace"] = prevRow["Territory_Name"];
                        currRow["NextPlace"] = nextRow["Territory_Name"];

                        currRow["PrevWtype"] = prevRow["Worktype_Name_B"];
                        currRow["NextWtype"] = nextRow["Worktype_Name_B"];
                        currRow["Allowance"] = (currRow["Territory_Cat"] == null ? "0" : (currRow["Territory_Cat"].ToString() == "HQ" ? hq : currRow["Territory_Cat"].ToString() == "OS" ? os : currRow["Territory_Cat"].ToString() == "EX" ? ex : currRow["Territory_Cat"].ToString() == "OS-EX" ? os : "0"));
                        String nextPlace = currRow["NextPlace"].ToString();
                        String currPlace = currRow["Territory_Name"].ToString();
                        string prevPlace = currRow["PrevPlace"].ToString();
                        string curwtype = currRow["Worktype_Name_B"].ToString();
                        string prevwtype = currRow["PrevWtype"].ToString();
                        string nextwtype = currRow["NextWtype"].ToString();

                        String currCatType = "";
                        String prevCatType = "";
                        String nextCatType = "";
                        if (curwtype != "" && curwtype != "Field Work" && currPlace != "")
                        {
                            String filterp1 = "Work_Type_Name='" + currRow["Worktype_Name_B"].ToString() + "'";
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
                                    hill = row["Hill_Allowance"].ToString();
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
                                hill = row["Hill_Allowance"].ToString();
                                fare = Convert.ToDouble(row["fare"].ToString());
                                rangeFare = Convert.ToDouble(row["Range_of_Fare1"].ToString());
                                rangeFare2 = Convert.ToDouble(row["Range_of_Fare2"].ToString());
                                allowStr = ex + "@" + os + "@" + hq + "@" + fare + "@" + hill;
                            }
                        }
                        if (currRow["Activity_Date"].ToString() != "")
                        {
                            String filterp = "Activity_Date='" + currRow["Activity_Date"].ToString() + "'";
                            DataRow[] lp = leavtyp.Select(filterp);

                            foreach (DataRow r in lp)
                            {

                                currRow["Worktype_Name_B"] = r["WType_SName"].ToString();
                            }
                        }
                        if (currRow["Territory_Cat"] != null)
                        {
                            currCatType = currRow["Territory_Cat"].ToString();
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
                        currRow["catTemp"] = currCatType;
                        currRow["temtyp"] = temptype;

                        if (currCatType == "HQ")
                        {
                            currRow["From_place"] = "";
                            currRow["To_place"] = "";
                            currRow["Distance"] = "0";
                            currRow["Fare"] = 0;
                            //currRow["Allowance"] = hq;
                            //currRow["Total"] = hq;
                            //double allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            double allow;
                            if (currRow["Hill_Station"].ToString() == "Y")
                            {
                                currRow["Allowance"] = hill;
                                allow = Convert.ToDouble(hill.ToString());
                            }
                            else
                            {
                                currRow["Allowance"] = hq;
                                allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            }
                            currRow["Total"] = allow;
                            totalAllowance = totalAllowance + allow;
                            totalDistance = totalDistance + 0;
                            totalFare = totalFare + 0;
                            grandTotal = grandTotal + allow;
                            currRow["Territory_Name"] = getDisplayPlaceOfWork(currRow["Territory_Name1"].ToString());

                        }
                        else if (currCatType == "EX")
                        {

                            //if (currRow["Worktype_Name_B"].Equals("Field Work"))
                            //{
                            //    currRow["From_place"] = currRow["sf_hq"];
                            //    currRow["To_place"] = getDisplayToPlaces(currRow["Territory_Name"].ToString());
                            //    currRow["Territory_Name"] = getDisplayPlaceOfWork(currRow["Territory_Name"].ToString());
                            //}

                            currRow["From_place"] = "";
                            if (toPlace != "")
                                toPlace = toPlace + "," + currRow["Territory_Name"];
                            else
                            {
                                toPlace = currRow["Territory_Name"].ToString();
                            }

                            pList.Add(currRow["Territory_Name"].ToString());

                            currRow["To_place"] = "";
                            currRow["Territory_Name"] = getDisplayPlaceOfWork(currRow["Territory_Name1"].ToString());

                            //toPlace = getDistinctPlaces(toPlace);
                            //string pp1 = "";

                            //pp1 = getDisplayRemoveHQPlaces(toPlace);


                            //double osDistance = 0;
                            //double rngfare = 0;

                            //double rangeMult = 0;
                            //getExpenseAlloscondition(Exp, "S-END", pp1, out osDistance, out rngfare, "", "", out typ, out frmToPls, out rangeMult);
                            //DataTable InterchangePlaces = null;
                            //DataTable Interchangesfcode = null;

                            //int altyp = 0;
                            //InterchangePlaces = Exp.InterchangePlaces(sfcode, pp1);
                            //Interchangesfcode = Exp.Interchangesfcode(sfcode);
                            //if (InterchangePlaces.Rows.Count > 0 && Interchangesfcode.Rows.Count > 0)
                            //{
                            //    altyp = 1;
                            //}

                            //if (altyp == 1)
                            //{
                            //    frmToPls = frmToPls.Replace("Head Place", Interchangesfcode.Rows[0]["from_hq"].ToString());
                            //}
                            //else
                            //{
                            //    frmToPls = frmToPls.Replace("Head Place", currRow["sf_hq"].ToString());
                            //}
                            //if (frmTovalues.Value == "")
                            //    frmTovalues.Value = currRow["Activity_Date"].ToString() + frmToPls;
                            //else
                            //    frmTovalues.Value = frmTovalues.Value + "#" + currRow["Activity_Date"].ToString() + frmToPls;

                            //currRow["Distance"] = osDistance;
                            //currRow["Fare"] = rngfare;

                            //double allow;
                            //allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            //double total = rngfare + allow;
                            //currRow["Total"] = total;
                            //totalAllowance = totalAllowance + allow;
                            //totalDistance = totalDistance + osDistance;
                            //totalFare = totalFare + rngfare;
                            //grandTotal = grandTotal + total;

                            //String filter = "adate='" + currRow["Activity_Date"].ToString() + "'";
                            //DataRow[] rows = exDistTab.Select(filter);
                            //int d = 0;
                            //currRow["Distance"] = osDistance;

                            //double Totfare = 0;
                            //if (currRow["Hill_Station"].ToString() == "Y")
                            //{
                            //    HillStationPlaces = Exp.HillStationPlaces(sfcode, pp1);
                            //    currRow["Fare"] = osDistance * Convert.ToDouble(HillStationPlaces.Rows[0]["fare"].ToString());
                            //    Totfare = osDistance * Convert.ToDouble(HillStationPlaces.Rows[0]["fare"].ToString());
                            //}
                            //else
                            //{
                            //    currRow["Fare"] = rngfare;
                            //    Totfare = rngfare;
                            //}
                            //foreach (DataRow r in rows)
                            //{
                            //    d = Convert.ToInt32(r["dist"].ToString());
                            //    currRow["Distance"] = d;
                            //}
                            //double totFare = d * fare;
                            //if (range > 0)
                            //{
                            //    totFare = rangeDistanceCalc(d, totFare, d);
                            //}

                            //currRow["Fare"] = totFare;
                            double allow;
                            if (currRow["Hill_Station"].ToString() == "Y")
                            {
                                currRow["Allowance"] = hill;
                                allow = Convert.ToDouble(hill.ToString());
                            }
                            else
                            {
                                currRow["Allowance"] = ex;
                                allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            }
                            //double allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            //currRow["Allowance"] = ex;
                            double total =  allow;
                            currRow["Total"] = total;
                            totalAllowance = totalAllowance + allow;
                              grandTotal = grandTotal + total;
                            pList = new ArrayList();

                            toPlace = "";

                        }

                        else if ((currCatType.Equals("OS") || currCatType.Equals("OS-EX")) && (prevCatType.Equals("HQ") || prevCatType.Equals("EX") || prevCatType.Equals("NA") || prevCatType.Equals("") || prevCatType.Equals("AS-FE") || prevCatType.Equals("FD") || prevCatType.Equals("FF") || i == 0) && (nextCatType.Equals("HQ") || nextCatType.Equals("EX") || nextCatType.Equals("NA") || nextCatType.Equals("") || nextCatType.Equals("AS-FE") || nextCatType.Equals("FA") || nextCatType.Equals("AS-FA") || nextCatType.Equals("FD") || nextCatType.Equals("FF")))
                        {
                             
                            if ((currCatType.Equals("OS") || currCatType.Equals("OS-EX")) && currRow["Worktype_Name_B"].Equals("Field Work"))
                            {
                                currRow["Allowance"] = ex;
                                currRow["Territory_Cat"] = "EX";
                            }

                            if (currRow["Hill_Station"].ToString() == "Y")
                            {
                                currRow["Allowance"] = hill;

                            }

                            currRow["From_place"] = "";
                            if (toPlace != "")
                                toPlace = toPlace + "," + currRow["Territory_Name"];
                            else
                            {
                                toPlace = currRow["Territory_Name"].ToString();
                            }

                            pList.Add(currRow["Territory_Name"].ToString());

                            currRow["To_place"] = "";
                            //currRow["To_place"] = getDisplayToPlaces(toPlace);
                            currRow["Territory_Name"] = getDisplayPlaceOfWork(currRow["Territory_Name1"].ToString());
                            //toPlace = getDistinctPlaces(toPlace);




                            //string pp1 = "";

                            //pp1 = getDisplayToPlaces(toPlace);


                            //double osDistance = 0;
                            //double rngfare = 0;
                            //double rangeMult = 0;
                            //getExpenseAlloscondition(Exp, "S-END", pp1, out osDistance, out rngfare, "", "", out typ, out frmToPls, out rangeMult);
                            //frmToPls = frmToPls.Replace("Head Place", currRow["sf_hq"].ToString());
                            //if (frmTovalues.Value == "")
                            //    frmTovalues.Value = currRow["Activity_Date"].ToString() + frmToPls;
                            //else
                            //    frmTovalues.Value = frmTovalues.Value + "#" + currRow["Activity_Date"].ToString() + frmToPls;

                            //currRow["Distance"] = osDistance;
                            //double Totfare = 0;
                            //if (currRow["Hill_Station"].ToString() == "Y")
                            //{
                            //    HillStationPlaces = Exp.HillStationPlaces(sfcode, pp1);
                            //    currRow["Fare"] = osDistance * Convert.ToDouble(HillStationPlaces.Rows[0]["fare"].ToString());
                            //    Totfare = osDistance * Convert.ToDouble(HillStationPlaces.Rows[0]["fare"].ToString());
                            //}
                            //else
                            //{
                                //currRow["Fare"] = rngfare;
                                //Totfare = rngfare;
                            //}
                            //currRow["Fare"] = rngfare;

                            //double allow;
                            //allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            double allow;
                            if (currRow["Hill_Station"].ToString() == "Y")
                            {

                                allow = Convert.ToDouble(hill.ToString());
                            }
                            else
                            {

                                allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            }
                            double total =  allow;
                            currRow["Total"] = total;
                            totalAllowance = totalAllowance + allow;
                            //totalDistance = totalDistance ;
                            //totalFare = totalFare ;
                            grandTotal = grandTotal + total;
                            pList = new ArrayList();

                            toPlace = "";

                        }
                        else if ((currCatType.Equals("OS") || currCatType.Equals("OS-EX")) && (nextCatType.Equals("HQ") || nextCatType.Equals("EX") || nextCatType.Equals("NA") || nextCatType.Equals("") || nextCatType.Equals("AS-FA") || nextCatType.Equals("AS-FE") || nextCatType.Equals("FA") || nextCatType.Equals("FD") || nextCatType.Equals("FF")))
                        {
                            if ("EX".Equals(osContn))
                            {
                                if (currCatType.Equals("OS") || currCatType.Equals("OS-EX"))
                                {
                                    currRow["Allowance"] = ex;
                                    currRow["Territory_Cat"] = "EX";
                                }

                            }
                            else
                            {
                                if (currCatType.Equals("OS") || currCatType.Equals("OS-EX"))
                                {
                                    currRow["Allowance"] = os;

                                   
                                }

                            }
                            if (currRow["Hill_Station"].ToString() == "Y")
                            {
                                currRow["Allowance"] = hill;

                            }

                          


                            if (toPlace != "")
                                toPlace = toPlace + "," + currRow["Territory_Name"];
                            else
                            {
                                toPlace = currRow["Territory_Name"].ToString();
                            }
                            pList.Add(currRow["Territory_Name"].ToString());

                            currRow["Territory_Name"] = getDisplayPlaceOfWork(currRow["Territory_Name1"].ToString());
                            string places = getDistinctPlaces(toPlace);
                           
                            double allow;
                            if (currRow["Hill_Station"].ToString() == "Y")
                            {

                                allow = Convert.ToDouble(hill.ToString());
                            }
                            else
                            {

                                allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            }
                            double total =  allow;
                            currRow["Total"] = total;
                     
                            grandTotal = grandTotal + total;

                            tDistance = 0;

                            pList = new ArrayList();

                            toPlace = "";

                        }

                        else if ((currCatType.Equals("OS") || currCatType.Equals("OS-EX")) && (nextCatType.Equals("OS") || nextCatType.Equals("OS-EX") || nextCatType.Equals("")))
                        {
                            currRow["Allowance"] = os;

                           

                            if (toPlace != "")
                            {
                                toPlace = toPlace + "," + currRow["Territory_Name"];
                            }
                            else
                            {
                                toPlace = currRow["Territory_Name"].ToString();
                            }

                            pList.Add(currRow["Territory_Name"].ToString());

                            currRow["Territory_Name"] = getDisplayPlaceOfWork(currRow["Territory_Name1"].ToString());
                            string places = getDistinctPlaces(toPlace);
                            currRow["To_place"] = "";
                           
                            if (currRow["Hill_Station"].ToString() == "Y")
                            {
                                currRow["Allowance"] = hill;

                            }
                            double allow;
                            if (currRow["Hill_Station"].ToString() == "Y")
                            {

                                allow = Convert.ToDouble(hill.ToString());
                            }
                            else
                            {

                                allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            }

              


                            double total =  allow;
                            currRow["Total"] = total;
                            grandTotal = grandTotal + total;



                            tDistance = 0;

                            pList = new ArrayList();

                            toPlace = "";


                        }

                        else if (!(currRow["Worktype_Name_B"].Equals("Field Work")) && (prevCatType.Equals("OS") || prevCatType.Equals("OS-EX") || prevCatType.Equals("")))
                        {
                            currRow["Total"] = "0";
                            currRow["From_place"] = "";
                            currRow["To_place"] = "";
                            currRow["Distance"] = "0";
                            currRow["Fare"] = 0;
                            String filter = "Work_Type_Name='" + currRow["Worktype_Name_B"].ToString() + "'";
                            DataRow[] ss = owt.Select(filter);
                            if (ss.Count() > 0)
                            {
                                if (intcnt == 1)
                                {
                                    currRow["temtyp"] = temptype;
                                }
                                else
                                {
                                    currRow["catTemp"] = ss[0]["Allow_type"];
                                }
                            }
                        }
                        else
                        {
                            double allow = Convert.ToDouble(currRow["Allowance"].ToString());
                            currRow["Total"] = allow;
                            String filter = "Work_Type_Name='" + currRow["Worktype_Name_B"].ToString() + "'";
                            DataRow[] ss = owt.Select(filter);
                            if (ss.Count() > 0)
                            {
                                if (intcnt == 1)
                                {
                                    currRow["Territory_Cat"] = temptype;
                                }
                                else
                                {
                                    currRow["Territory_Cat"] = ss[0]["Allow_type"];
                                }
                            }
                            if (currRow["Allowance"].ToString().Equals("0"))
                            {
                                currRow["From_place"] = "";
                                currRow["Allowance"] = "0";
                                currRow["Distance"] = "0";
                                currRow["Fare"] = 0;
                            }
                            else
                            {
                                if (currRow["Worktype_Name_B"].Equals("Field Work"))
                                {
                                    currRow["From_place"] = currRow["sf_hq"];
                                }
                                currRow["Allowance"] = "0";
                                currRow["Distance"] = "0";
                                currRow["Fare"] = 0;
                            }

                            currRow["To_place"] = currRow["Territory_Name"];

                            double totFare = fare;

                            totalAllowance = totalAllowance + allow;
                            totalDistance = totalDistance + 0;
                            totalFare = totalFare + 0;
                            grandTotal = grandTotal + allow;

                            toPlace = "";
                        }
                        if (currRow["Activity_Date"].ToString() == null || currRow["Activity_Date"].ToString() == "")
                        {
                            currRow["Allowance"] = totalAllowance;
                            currRow["Distance"] = totalDistance;
                            currRow["Fare"] = totalFare;
                            currRow["Total"] = grandTotal;
                        }
                        if (currRow["Worktype_Name_B"].ToString().Equals("Weekly Off") || currRow["Worktype_Name_B"].ToString().Equals("Holiday"))
                        {
                            
                            currRow["theDayName"] = "<span style='background-color:#FFE2D5'>" + currRow["theDayName"].ToString() + "</span>";
                        }
                        if (currRow["Hill_Station"].ToString() == "Y")
                        {
                            currRow["theDayName"] = "<span style='background-color:#98C157' >" + currRow["theDayName"].ToString() + "</span>";
                        }
                       

                    }
                    catch (Exception ex1)
                    {
                        Console.WriteLine("Exception Type: {0}", ex1.GetType());
                        Console.WriteLine("  Message: {0}", ex1.Message);
                    }

                }

               

                misExp.Visible = true;
                grdExpMain.Visible = true;
                grdExpMain.DataSource = t1;
                grdExpMain.DataBind();
               

            }

            DataTable customExpTable = new DataTable();
            customExpTable.Columns.Add("Expense_Parameter_Name");
            customExpTable.Columns.Add("amount");
            customExpTable.Columns.Add("Expense_Parameter_Code");

            
            customExpTable.Columns.Add("pro_Rate");

            DataTable expParamsAmnt = Exp.sp_Get_Fixed_expense(divcode, sfcode, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());
            DataTable expDCRjoining = Exp.sp_DCRjoining(divcode, sfcode, dt3, monthId.SelectedValue.ToString(), yearID.SelectedValue.ToString());
            double otherExAmnt = 0;
            double twdys = 0;
            if (expParamsAmnt.Rows.Count > 0)
            {
                for (int i = 0; i < expParamsAmnt.Rows.Count; i++)
                {
                    string colName = "Fixed_Column" + (i + 1);
                    string prt = "pr" + (i + 1);
                    string fcdt = "fc" + (i + 1);
                    if (expParamsAmnt.Rows[i][colName].ToString() != "" && expDCRjoining.Rows.Count > 0)
                    {
                        
                        twdys = Convert.ToDouble(expParamsAmnt.Rows[i]["cnt"].ToString());
                        otherExAmnt = otherExAmnt + Convert.ToDouble(expParamsAmnt.Rows[i][prt].ToString());
                    }
                    else
                    {
                        if (expParamsAmnt.Rows[i][colName].ToString() != "")
                        {
                            otherExAmnt = otherExAmnt + Convert.ToDouble(expParamsAmnt.Rows[i][colName].ToString());
                        }
                    }
                    customExpTable.Rows.Add();
                    if (expDCRjoining.Rows.Count > 0)
                    {
                        twdys1.Visible = true;
                        Tworkdys.InnerHtml = twdys.ToString();
                        customExpTable.Rows[customExpTable.Rows.Count - 1]["Expense_Parameter_Name"] = expParamsAmnt.Rows[i]["Expense_Parameter_Name"] + "<span style=\"background-color:yellow\">" + " ( " + expParamsAmnt.Rows[i][fcdt] + " /- )" + "</span>";
                        customExpTable.Rows[customExpTable.Rows.Count - 1]["Expense_Parameter_Code"] = expParamsAmnt.Rows[i]["Expense_Parameter_Code"];
                        customExpTable.Rows[customExpTable.Rows.Count - 1]["amount"] = expParamsAmnt.Rows[i][colName] == "" ? "0" : expParamsAmnt.Rows[i][colName];
                        customExpTable.Rows[customExpTable.Rows.Count - 1]["pro_Rate"] = expParamsAmnt.Rows[i][prt] == "" ? "0" : expParamsAmnt.Rows[i][prt];
                    }
                    else
                    {

                        customExpTable.Rows[customExpTable.Rows.Count - 1]["Expense_Parameter_Name"] = expParamsAmnt.Rows[i]["Expense_Parameter_Name"];
                        customExpTable.Rows[customExpTable.Rows.Count - 1]["Expense_Parameter_Code"] = expParamsAmnt.Rows[i]["Expense_Parameter_Code"];
                        customExpTable.Rows[customExpTable.Rows.Count - 1]["amount"] = expParamsAmnt.Rows[i][colName] == "" ? "0" : expParamsAmnt.Rows[i][colName];
                        customExpTable.Rows[customExpTable.Rows.Count - 1]["pro_Rate"] = expParamsAmnt.Rows[i][colName] == "" ? "0" : expParamsAmnt.Rows[i][colName];
                    }
                }
                otherExpGrid.DataSource = customExpTable;
                otherExpGrid.DataBind();
            }


            Othtotal.Value = "0";
            double tot = otherExAmnt + grandTotal + otherExpAmnttot;
            grandTotalName.InnerHtml = tot.ToString();

            foreach (GridViewRow gridRow in grdExpMain.Rows)
            {
                Label lblCat = (Label)gridRow.FindControl("lblCat");
                Label lblWorkType = (Label)gridRow.FindControl("lblWorkType");
                HiddenField allowTypeVal = (HiddenField)gridRow.FindControl("allowTypeHidden");
                HiddenField allowTypeHidden = (HiddenField)gridRow.FindControl("allowTypeHidden1");
                HiddenField allowTypeHidden2 = (HiddenField)gridRow.FindControl("allowTypeHidden2");
                DropDownList allowType = ((DropDownList)gridRow.FindControl("AllowType"));

                Label allTypLbl = ((Label)gridRow.FindControl("lblCat"));
                TextBox txtAllow = ((TextBox)gridRow.FindControl("txtAllow"));
                TextBox txtDist = ((TextBox)gridRow.FindControl("txtDist"));
                Label allowLbl = ((Label)gridRow.FindControl("lblAllw"));

                Label lbl_aDate = (Label)gridRow.FindControl("lbl_ADate");
                string date = lbl_aDate.Text + "_MT";

                HtmlTable tablid = ((HtmlTable)gridRow.FindControl("MT_table"));
                HtmlTable tablid2 = ((HtmlTable)gridRow.FindControl("tableId2"));
                HtmlTable tablid3 = ((HtmlTable)gridRow.FindControl("tableId3"));
            
                String filter = "Work_Type_Name='" + lblWorkType.Text + "' and Allow_type='" + allTypLbl.Text + "'";
                String filter1 = "Work_Type_Name='" + lblWorkType.Text + "'";
                string filter2 = "work_Type_Name='" + lblWorkType.Text + "'";
                if (lblWorkType.Text == "")//|| lblWorkType.Text == "Weekly Off" || lblWorkType.Text == "Holiday" || lblWorkType.Text.Contains("Leave"))
                {
                    tablid.Visible = false;
                    tablid2.Visible = false;
                    tablid3.Visible = false;
                   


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
            Console.WriteLine("  Message: {0}", ex.Message);
            Response.Write(ex.Message);
        }
    }
    protected void lbFileDel_Onclick(object sender, EventArgs e)
    {
        lblAttachment.Text = "";
        lbFileDel.Visible = false;


    }
    private double rangeDistanceCalc(int d, double totFare, int indOs)
    {
        if (range > 0)
        {
            int onewayDistance = indOs / 2;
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
                    double f1 = ((onewayDistance - range2) * rangeFare2) * 2;
                    double f2 = ((range2 - range) * rangeFare) * 2;
                    double f3 = (range * 2) * fare;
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
                    double f1 = ((onewayDistance - range) * rangeFare) * 2;
                    double f2 = (range * 2) * fare;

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
        //Expense ex = new Expense();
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
            Label lblTerritoryName = (Label)gridRow.FindControl("lblTerrName");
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
                
            }
        }


        iReturn = dist.addAllDetailRecordMgr_Weekly(valueList);




        if (iReturn > 0)
        {


           
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='RptAutoExpense_RowWise_Weekly.aspx'</script>");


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


}