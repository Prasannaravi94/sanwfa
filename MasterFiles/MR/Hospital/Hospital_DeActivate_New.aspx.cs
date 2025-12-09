using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;

public partial class MasterFiles_MR_Hospital_Hospital_DeActivate_New : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsHospital = null;
    string div_code = string.Empty;
    string sfCode = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataSet dsSalesForce = new DataSet();
    DataSet dsSalesForceHospital = new DataSet();
    DataSet dsSalesForceCIP = new DataSet();
    DataSet dsSalesForceDoc_Hos_Cip = new DataSet();
    int i = 0;
    int time;
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        //sfCode = Session["sf_code"].ToString();
        if (Session["sf_type"].ToString() == "1")
        {
            sfCode = Session["sf_code"].ToString();
            UserControl_MR_Menu Usc_MR =
   (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
            Divid.Controls.Add(Usc_MR);
            Usc_MR.Title = this.Page.Title;
            lblTerrritory.Text = "(" + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                               "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                                "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
            btnBack.Visible = false;

        }
        else
        {
            sfCode = Session["sf_code"].ToString();
            if (Session["sf_code_Temp"] != null)
            {
                sfCode = Session["sf_code_Temp"].ToString();
            }
            UserControl_MenuUserControl c1 =
         (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
            Divid.Controls.Add(c1);
            c1.Title = this.Page.Title;
            btnBack.Visible = false;
            //menu1.Visible = false;
            Session["backurl"] = "HospitalList.aspx";
            lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                               "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                                "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
        }
        if (!Page.IsPostBack)
        {
            FillHospital();
            getVisit_Hospital();
            //menu1.Title = this.Page.Title;
            Session["backurl"] = "HospitalList.aspx";
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
        }

    }
    protected override void OnLoadComplete(EventArgs e)
    {

        ServerEndTime = DateTime.Now;
        TrackPageTime();//It will give you page load time  
    }
    public void TrackPageTime()
    {
        TimeSpan serverTimeDiff = ServerEndTime.Subtract(ServerStartTime);
        time = serverTimeDiff.Minutes;
    }



    protected void grdHospital_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
          {

            //i = 0;

            //CheckBox chkSelect = (CheckBox)e.Row.FindControl("chkHospital");
            //CheckBox chkAll = (CheckBox)e.Row.FindControl("chkAll");
            //Image imgCross = (Image)e.Row.FindControl("imgCross");
            //Image imgCross1 = (Image)e.Row.FindControl("imgCross1");
            //Image imgCross2 = (Image)e.Row.FindControl("imgCross2");
            //Label lblHospitalName = (Label)e.Row.FindControl("lblHospitalName");
            //Label lblHospitalCode = (Label)e.Row.FindControl("lblHospitalCode");
            //Label lblDoc = (Label)e.Row.FindControl("lblDocName");
            //Label lblCIP = (Label)e.Row.FindControl("lblCipName");
            //Label lblSNo = (Label)e.Row.FindControl("lblSNo");
            //Label lblVisitdate = (Label)e.Row.FindControl("lblVisit");
            //Label lblcommon = (Label)e.Row.FindControl("lblcom");
            //ListedDR LstHosdr = new ListedDR();

            //if (lblDoc.Text != "")
            //{
            //    chkSelect.Visible = false;
            //    imgCross2.Visible = true;
            //    lblVisitdate.Text = "Doctor";
            //    lblVisitdate.ForeColor = System.Drawing.Color.DarkGreen;
            //    imgCross1.Visible = false;
            //    chkSelect.Visible = false;
            //    imgCross.Visible = false;

            //}

            //if (lblCIP.Text != "")
            //{
            //    imgCross1.Visible = true;
            //    lblVisitdate.Text = "CIP";
            //    lblVisitdate.ForeColor = System.Drawing.Color.DeepPink;
            //    chkSelect.Visible = false;
            //    imgCross2.Visible = false;
            //    imgCross.Visible = false;
            //}

            //ListedDR LstHos = new ListedDR();
            //dsSalesForce = LstHos.Deact_Visithos(sfCode, lblHospitalCode.Text);

            //if (dsSalesForce.Tables[0].Rows.Count > 0)
            //{
            //    imgCross.Visible = true;
            //    lblVisitdate.Text = dsSalesForce.Tables[0].Rows[0]["Activity_Date"].ToString();
            //    imgCross2.Visible = false;
            //    imgCross1.Visible = false;
            //    chkSelect.Visible = false;
            //}


            //    dsSalesForceHospital = LstHosdr.Deact_VisitHosdr(sfCode, lblHospitalCode.Text, div_code);

            //    ListedDR Lsthospcip = new ListedDR();
            //    dsSalesForceCIP = Lsthospcip.Deact_hospCip(sfCode, lblHospitalCode.Text, div_code);

            //    ListedDR LstDoc_Hos_Cip = new ListedDR();
            //    dsSalesForceDoc_Hos_Cip = LstDoc_Hos_Cip.DeactDoc_hospCip(sfCode, lblHospitalCode.Text, div_code);



            //    if (dsSalesForceHospital.Tables[0].Rows.Count > 0)
            //    {
            //        if (lblHospitalName.Text == "")
            //        {

            //            imgCross2.Visible = false;
            //            chkSelect.Visible = false;
            //        }
            //        else
            //        {
            //            imgCross2.Visible = true;
            //            lblVisitdate.Text = "Doctor";
            //            lblVisitdate.ForeColor = System.Drawing.Color.DarkGreen;
            //            imgCross1.Visible = false;
            //            chkSelect.Visible = false;
            //        }
            //    }

            //    if (lblDoc.Text != "")
            //    {
            //        chkSelect.Visible = false;
            //        imgCross2.Visible = true;

            //    }
            //    if (dsSalesForceCIP.Tables[0].Rows.Count > 0)
            //    {
            //        imgCross1.Visible = true;
            //        lblVisitdate.Text = "CIP";
            //        lblVisitdate.ForeColor = System.Drawing.Color.DeepPink;
            //        chkSelect.Visible = false;
            //        imgCross2.Visible = false;
            //    }
            //    if (dsSalesForceDoc_Hos_Cip.Tables[0].Rows.Count > 0)
            //    {
            //        imgCross1.Visible = true;
            //        chkSelect.Visible = false;
            //        imgCross2.Visible = false;
            //    }

            //    ListedDR LstHos = new ListedDR();
            //    dsSalesForce = LstHos.Deact_Visithos(sfCode, lblHospitalCode.Text);

            //    if (dsSalesForce.Tables[0].Rows.Count > 0)
            //    {
            //        imgCross.Visible = true;
            //        lblVisitdate.Text = dsSalesForce.Tables[0].Rows[0]["Activity_Date"].ToString();
            //        imgCross2.Visible = false;
            //        imgCross1.Visible = false;
            //        chkSelect.Visible = false;
            //    }

        }


        if (e.Row.RowType == DataControlRowType.Header)
        {
            Territory terr = new Territory();
            DataSet dsTerritory = new DataSet();

            dsTerritory = terr.getWorkAreaName(div_code);
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                // e.Row.Cells[5].Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
                LinkButton LnkHeaderText = e.Row.Cells[5].Controls[0] as LinkButton;
                LnkHeaderText.Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
            }
        }
    }
    //private void getVisit()
    //{
    //    string Hosp = "Hospital";
    //    string CIP = "CIP";
    //    string Hosp_Cip = "Hospital,CIP";


    //    foreach (GridViewRow gridRow in grdHospital.Rows)
    //    {

    //        CheckBox chkSelect = (CheckBox)gridRow.FindControl("chkHospital");
    //        CheckBox chkAll = (CheckBox)gridRow.FindControl("chkAll");
    //        CheckBox checklist = (CheckBox)gridRow.FindControl("chkHospital");
    //        Image imgCross = (Image)gridRow.FindControl("imgCross");
    //        Image imgCross1 = (Image)gridRow.FindControl("imgCross1");
    //        Image imgCross2 = (Image)gridRow.FindControl("imgCross2");
    //        Label lblVisitdate = (Label)gridRow.FindControl("lblVisit");
    //        Label lblHospitalCode = (Label)gridRow.FindControl("lblHospitalCode");
    //        Label lblSNo = (Label)gridRow.FindControl("lblSNo");

    //        ListedDR LstHos = new ListedDR();
    //        dsSalesForce = LstHos.Deact_Visithos(sfCode, lblHospitalCode.Text);

    //        ListedDR LstHosdr = new ListedDR();
    //        dsSalesForceHospital = LstHosdr.Deact_VisitHosdr(sfCode, lblHospitalCode.Text, div_code);

    //        ListedDR Lsthospcip = new ListedDR();
    //        dsSalesForceCIP = Lsthospcip.Deact_hospCip(sfCode, lblHospitalCode.Text, div_code);

    //        ListedDR LstDoc_Hos_Cip = new ListedDR();
    //        dsSalesForceDoc_Hos_Cip = LstDoc_Hos_Cip.DeactDoc_hospCip(sfCode, lblHospitalCode.Text, div_code);


    //        if (dsSalesForceHospital != null)
    //        {
    //            foreach (DataRow drDoc in dsSalesForceHospital.Tables[0].Rows)
    //            {
    //                gridRow.Enabled = false;
    //                gridRow.BackColor = System.Drawing.Color.White;
    //                imgCross2.Visible = true;
    //                imgCross1.Visible = false;
    //                checklist.Visible = false;

    //                lblVisitdate.Text = Hosp;
    //                lblVisitdate.ForeColor = System.Drawing.Color.DarkGreen;
    //                lblVisitdate.Font.Bold = true;

    //            }

    //        }
    //        if (dsSalesForceCIP != null)
    //        {
    //            foreach (DataRow drDoc in dsSalesForceCIP.Tables[0].Rows)
    //            {
    //                gridRow.Enabled = false;
    //                gridRow.BackColor = System.Drawing.Color.White;
    //                imgCross1.Visible = true;
    //                imgCross2.Visible = false;
    //                checklist.Visible = false;

    //                lblVisitdate.Text = CIP;
    //                lblVisitdate.ForeColor = System.Drawing.Color.DeepPink;
    //                lblVisitdate.Font.Bold = true;
    //            }
    //        }
    //        if (dsSalesForceDoc_Hos_Cip != null)
    //        {
    //            foreach (DataRow drDoc in dsSalesForceDoc_Hos_Cip.Tables[0].Rows)
    //            {
    //                gridRow.Enabled = false;
    //                gridRow.BackColor = System.Drawing.Color.White;
    //                imgCross1.Visible = true;
    //                imgCross2.Visible = false;
    //                checklist.Visible = false;

    //                lblVisitdate.Text = Hosp_Cip;
    //                lblVisitdate.ForeColor = System.Drawing.Color.Tomato;
    //                lblVisitdate.Font.Bold = true;
    //            }
    //        }


    //        if (dsSalesForce != null)
    //        {
    //            foreach (DataRow drDoc in dsSalesForce.Tables[0].Rows)
    //            {
    //                gridRow.Enabled = false;
    //                gridRow.BackColor = System.Drawing.Color.White;
    //                imgCross.Visible = true;
    //                imgCross2.Visible = false;
    //                imgCross1.Visible = false;
    //                checklist.Visible = false;
    //                lblVisitdate.Text = dsSalesForce.Tables[0].Rows[0]["Activity_Date"].ToString();

    //            }
    //        }
    //    }
    //}


    private void getVisit_Hospital()
    {
        string Hosp = "Hospital";
    string CIP = "CIP";
    string Hosp_Cip = "Hospital,CIP";


        foreach (GridViewRow gridRow in grdHospital.Rows)
        {
            CheckBox chkSelect = (CheckBox)gridRow.FindControl("chkHospital");
            CheckBox chkAll = (CheckBox)gridRow.FindControl("chkAll");
            Image imgCross = (Image)gridRow.FindControl("imgCross");
            Image imgCross1 = (Image)gridRow.FindControl("imgCross1");
            Image imgCross2 = (Image)gridRow.FindControl("imgCross2");
            Label lblHospitalName = (Label)gridRow.FindControl("lblHospitalName");
            Label lblHospitalCode = (Label)gridRow.FindControl("lblHospitalCode");
            Label lblDoc = (Label)gridRow.FindControl("lblDocName");
            Label lblCIP = (Label)gridRow.FindControl("lblCipName");
            Label lblSNo = (Label)gridRow.FindControl("lblSNo");
            Label lblVisitdate = (Label)gridRow.FindControl("lblVisit");
            // Label lblcommon = (Label)e.Row.FindControl("lblcom");
            //ListedDR LstHosdr = new ListedDR();
            //// dsSalesForceHospital = LstHosdr.Deact_VisitHosdr_New(sfCode, lblHospitalCode.Text, div_code);
            //dsSalesForceHospital = LstHosdr.Deact_VisitHosdr(sfCode, lblHospitalCode.Text, div_code);

            //ListedDR Lsthospcip = new ListedDR();
            //dsSalesForceCIP = Lsthospcip.Deact_hospCip(sfCode, lblHospitalCode.Text, div_code);

            //ListedDR LstDoc_Hos_Cip = new ListedDR();
            //dsSalesForceDoc_Hos_Cip = LstDoc_Hos_Cip.DeactDoc_hospCip(sfCode, lblHospitalCode.Text, div_code);

            if (lblDoc.Text != "" && lblVisitdate.Text == "" && lblCIP.Text == "")
            {
                chkSelect.Visible = false;
                imgCross2.Visible = true;
                lblVisitdate.Text = "Doctor";
                lblVisitdate.ForeColor = System.Drawing.Color.DarkGreen;
                imgCross1.Visible = false;
                chkSelect.Visible = false;
                imgCross.Visible = false;

            }
            if (lblDoc.Text != "" && lblVisitdate.Text == "" && lblCIP.Text != "")
            {
                chkSelect.Visible = false;
                imgCross2.Visible = true;
                lblVisitdate.Text = "CIP/Doctor";
                lblVisitdate.ForeColor = System.Drawing.Color.DarkBlue;
                imgCross1.Visible = false;
                chkSelect.Visible = false;
                imgCross.Visible = false;

            }

            if (lblCIP.Text != "" && lblVisitdate.Text == "" && lblDoc.Text == "")
            {
                imgCross1.Visible = true;
                lblVisitdate.Text = "CIP";
                lblVisitdate.ForeColor = System.Drawing.Color.DeepPink;
                chkSelect.Visible = false;
                imgCross2.Visible = false;
                imgCross.Visible = false;
            }

            if (lblVisitdate.Text != "" && lblCIP.Text == "" && lblDoc.Text == "")
            {
                imgCross.Visible = true;
                lblVisitdate.Text = lblVisitdate.Text;
               
                chkSelect.Visible = false;
                imgCross2.Visible = false;
                imgCross1.Visible = false;
            }

            if (lblVisitdate.Text == "" && lblCIP.Text == "" && lblDoc.Text == "")
            {
                imgCross.Visible = false;

               
                chkSelect.Visible = true;
                imgCross2.Visible = false;
                imgCross1.Visible = false;
            }




            //ListedDR LstHos = new ListedDR();
            //dsSalesForce = LstHos.Deact_Visithos(sfCode, lblHospitalCode.Text);

            //if (dsSalesForce.Tables[0].Rows.Count > 0)
            //{
            //    imgCross.Visible = true;
            //    lblVisitdate.Text = dsSalesForce.Tables[0].Rows[0]["Activity_Date"].ToString();
            //    imgCross2.Visible = false;
            //    imgCross1.Visible = false;
            //    chkSelect.Visible = false;
            //}





            //if (dsSalesForceHospital.Tables[0].Rows.Count > 0)
            //{
            //    if (lblHospitalName.Text == "")
            //    {

            //        imgCross2.Visible = false;
            //        chkSelect.Visible = false;
            //    }
            //    else
            //    {
            //        imgCross2.Visible = true;
            //        lblVisitdate.Text = "Doctor";
            //        lblVisitdate.ForeColor = System.Drawing.Color.DarkGreen;
            //        imgCross1.Visible = false;
            //        chkSelect.Visible = false;
            //    }
            //}

            //if (lblDoc.Text != "")
            //{
            //    chkSelect.Visible = false;
            //    imgCross2.Visible = true;

            //}
            //if (dsSalesForceCIP.Tables[0].Rows.Count > 0)
            //{
            //    imgCross1.Visible = true;
            //    lblVisitdate.Text = "CIP";
            //    lblVisitdate.ForeColor = System.Drawing.Color.DeepPink;
            //    chkSelect.Visible = false;
            //    imgCross2.Visible = false;
            //}
            //if (dsSalesForceDoc_Hos_Cip.Tables[0].Rows.Count > 0)
            //{
            //    imgCross1.Visible = true;
            //    chkSelect.Visible = false;
            //    imgCross2.Visible = false;
            //}



        }
    }
    private void FillHospital()
    {
        Hospital hosp = new Hospital();
       //  dsHospital = hosp.getHospital1(sfCode);
        dsHospital = hosp.getHospital_New_All_New(sfCode);
        if (dsHospital.Tables[0].Rows.Count > 0)
        {
            btnSave.Visible = true;
            grdHospital.Visible = true;
            grdHospital.DataSource = dsHospital;
            grdHospital.DataBind();
        }
        else
        {
            grdHospital.DataSource = dsHospital;
            grdHospital.DataBind();
        }
    }
    // Sorting 
    public SortDirection dir
    {
        get
        {
            if (ViewState["dirState"] == null)
            {
                ViewState["dirState"] = SortDirection.Ascending;
            }
            return (SortDirection)ViewState["dirState"];
        }
        set
        {
            ViewState["dirState"] = value;
        }
    }
    private DataTable BindGridView()
    {
        DataTable dtGrid = new DataTable();
        Hospital hosp = new Hospital();
       // dtGrid = hosp.getHospitallist_DataTable1(sfCode);
        dtGrid = hosp.getHospitallist_DataTable_New(sfCode);
        return dtGrid;
    }
    protected void grdHospital_Sorting(object sender, GridViewSortEventArgs e)
    {
        string sortingDirection = string.Empty;
        if (dir == SortDirection.Ascending)
        {
            dir = SortDirection.Descending;
            sortingDirection = "Desc";
        }
        else
        {
            dir = SortDirection.Ascending;
            sortingDirection = "Asc";
        }
        DataView sortedView = new DataView(BindGridView());
        sortedView.Sort = e.SortExpression + " " + sortingDirection;
        grdHospital.DataSource = sortedView;
        grdHospital.DataBind();
    }
    protected void btnSave_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        int iReturn = -1;
        foreach (GridViewRow gridRow in grdHospital.Rows)
        {
            CheckBox chkDR = (CheckBox)gridRow.Cells[0].FindControl("chkHospital");
            bool bCheck = chkDR.Checked;
            Label lblHospital_code = (Label)gridRow.Cells[2].FindControl("lblHospitalCode");
            string Hospital_Code = lblHospital_code.Text.ToString();

            if ((Hospital_Code.Trim().Length > 0) && (bCheck == true))
            {
                // De-Activate Hospital                
                Hospital hosp = new Hospital();
                iReturn = hosp.DeActivate(Hospital_Code);
            }
            else
            {
                //menu1.Status = "Enter all the values!!";
            }
        }

        if (iReturn != -1)
        {
            //menu1.Status = "Hospital De-Activated Successfully!!";
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('De-Activated Successfully');</script>");
            FillHospital();
        }

    }
    protected void btnBack_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        try
        {
            Server.Transfer("HospitalList.aspx");
        }
        catch (Exception ex)
        {

        }
    }


}