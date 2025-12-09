using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using Bus_EReport;
using System.Drawing.Imaging;
using System.Configuration;
public partial class MasterFiles_Options_MR_MR_Transfer : System.Web.UI.Page
{
    string div_code = string.Empty;
    string sf_code = string.Empty;
    DataSet dsSalesForce = null;
    DataSet dsChemists = null;
    DataSet dsTerritory = null;
    DataSet dsListedDR = null;
    DataSet dsHos = null;
    DataTable dtListedDR = null;
    DataTable dtChemists = null;
    DataTable dtChem = null;
    DataTable dt;
    DataTable dtHospital = null;
    DataTable dtHos = null;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataSet dschemstk = new DataSet();
    string Chemist = string.Empty; 
    int time;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        
        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;
            FillSalesForce();
            FillToSalesForce();
            lblSelect.Visible = true;
            ddlToFieldForce.Enabled = false;
            ddlToTerr.Enabled = false;
           // FillSF_Alpha();
            GetWorkName();
           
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
    private void GetWorkName()
    {

        Territory terr = new Territory();
        dsTerritory = terr.getWorkAreaName(div_code);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {

            lblterrFrom.Text = "Transfer From " + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
            lblterrTo.Text = "Transfer To " + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
            lblTerr1.Text = "Please Select the Transfer From " + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
            lblToTerr.Text = "Please Select the Transfer To " + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
        }

        SalesForce sales = new SalesForce();
        dschemstk = sales.getchmstk(div_code);
        if (dschemstk.Tables[0].Rows.Count > 0)
        {
            Chemist = dschemstk.Tables[0].Rows[0]["C_N"].ToString();
            if (Chemist == "Y")
            {
                rdotransfer.Items.Insert(1, new ListItem(dschemstk.Tables[0].Rows[0]["C_Name"].ToString() + " " + " "));
            }
            else if(Chemist == "" || Chemist == null)
            {
                rdotransfer.Items.Insert(1, new ListItem("Chemist"));
            }
           
        }

    }
    private void FillSalesForce()
    {
       
        SalesForce sf = new SalesForce();
        dsSalesForce = sf.getFieldForce_Transfer_Emp1(div_code);
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFromFieldForce.DataTextField = "sf_name";
            ddlFromFieldForce.DataValueField = "sf_code";
            ddlFromFieldForce.DataSource = dsSalesForce;
            ddlFromFieldForce.DataBind();
        }
    }

    private void FillToSalesForce()
    {
        SalesForce sf = new SalesForce();
        dsSalesForce = sf.getFieldForce_Transfer_Emp(div_code, ddlFromFieldForce.SelectedValue);
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlToFieldForce.DataTextField = "sf_name";
            ddlToFieldForce.DataValueField = "sf_code";
            ddlToFieldForce.DataSource = dsSalesForce;
            ddlToFieldForce.DataBind();
        }
    }
    protected void rdotransfer_SelectedIndexChanged(object sender, EventArgs e)
    {
        //if (rdotransfer.Items[0].Selected)
        //{
        //    grdDoctor.Visible = true;
        //    grdChem.Visible = false;

        //}
        //else if (rdotransfer.Items[1].Selected)
        //{
        //    grdDoctor.Visible = false;         
        //    grdChem.Visible = true;
        //    FillChemists();
        //}
        ddlFromFieldForce.SelectedIndex = 0;
        ddlToFieldForce.SelectedIndex = 0;
        ddlFromTerr.SelectedIndex = 0;
        ddlToTerr.SelectedIndex = 0;
        grdDoctor.Visible = false;
        GrdTransfer.Visible = false;
        grdChem.Visible = false;
        grdChemist.Visible = false;
        gvhos.Visible = false;
        grdhos.Visible = false;
        btnTransfer.Visible = false;
        btnClear.Visible = false;
        lblCount.Text = "";
    }
    private void FillChemists()
    {
        Chemist chem = new Chemist();


        dsChemists = chem.getChemists_transfer(ddlFromFieldForce.SelectedValue, ddlFromTerr.SelectedValue);
        if (dsChemists.Tables[0].Rows.Count > 0)
        {
            grdChem.Visible = true;
            grdChem.DataSource = dsChemists;
            grdChem.DataBind();
            dtChem = dsChemists.Tables[0];
            ViewState["SelectedChemist"] = dtChem;
        }
        else
        {
            grdChem.DataSource = dsChemists;
            grdChem.DataBind();
        }
    }
    private void FillChemists_Trans()
    {
        Chemist chem = new Chemist();
        dsChemists = chem.getChemists_transfer(ddlToFieldForce.SelectedValue, ddlToTerr.SelectedValue);
        if (dsChemists.Tables[0].Rows.Count > 0)
        {
            grdChemist.Visible = true;
            grdChemist.DataSource = dsChemists;
            grdChemist.DataBind();
        }
        else
        {
            grdChemist.DataSource = dsChemists;
            grdChemist.DataBind();
        }
    }

    private void FillHos()
    {
        Hospital hos = new Hospital();
        dsHos = hos.getHospital_transfer(ddlFromFieldForce.SelectedValue, ddlFromTerr.SelectedValue);
        if (dsHos.Tables[0].Rows.Count > 0)
        {
            grdhos.Visible = true;
            grdhos.DataSource = dsHos;
            grdhos.DataBind();
            dtHos = dsHos.Tables[0];
            ViewState["SelectedHos"] = dtHos;
        }
        else
        {
            grdhos.DataSource = dsHos;
            grdhos.DataBind();
        }
    }
    private void FillHos_Trans()
    {
        Hospital hos = new Hospital();
        dsHos = hos.getHospital_transfer(ddlToFieldForce.SelectedValue, ddlToTerr.SelectedValue);
        if (dsChemists.Tables[0].Rows.Count > 0)
        {
            gvhos.Visible = true;
            gvhos.DataSource = dsHos;
            gvhos.DataBind();
        }
        else
        {
            gvhos.DataSource = dsHos;
            gvhos.DataBind();
        }
    }

    //private void BindPrimaryGrid()
    //{
    //    string constr = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
    //    string query = "SELECT d.ListedDrCode,d.ListedDr_Name, d.ListedDr_Sl_No,c.Doc_Cat_Name,c.Doc_Cat_SName,s.Doc_Special_Name,s.Doc_Special_SName ,dc.Doc_ClsName,dc.Doc_ClsSName ,g.Doc_QuaName, " +
    //        //" (select t.territory_Name FROM Mas_Territory_Creation t where t.Territory_Code like d.Territory_Code) territory_Name "+
    //                 " stuff((select ', '+territory_Name from Mas_Territory_Creation t where t.Sf_Code =  '" + ddlFromFieldForce.SelectedValue + "' and charindex(cast(t.Territory_Code as varchar)+',',d.Territory_Code+',')>0 for XML path('')),1,2,'') territory_Name  FROM " +
    //                 "Mas_ListedDr d,Mas_Doctor_Category c,Mas_Doctor_Speciality s,Mas_Doc_Class dc, Mas_Doc_Qualification g " +
    //                 "WHERE d.Sf_Code =  '" + ddlFromFieldForce.SelectedValue + "'" +
    //                 "and d.Doc_Special_Code = s.Doc_Special_Code " +
    //                 "and d.Doc_ClsCode= dc.Doc_ClsCode " +
    //                 " and d.Doc_QuaCode = g.Doc_QuaCode " +
    //                 "and d.Doc_Cat_Code = c.Doc_Cat_Code  " +
    //                 "and d.ListedDr_Active_Flag = 0" +
    //                 " order by ListedDr_Sl_No";
    //    SqlConnection con = new SqlConnection(constr);
    //    SqlDataAdapter sda = new SqlDataAdapter(query, con);
    //    DataTable dt = new DataTable();
    //    sda.Fill(dt);
    //    GrdTransfer.DataSource = dt;
    //    GrdTransfer.DataBind();
    //}

    protected void ddlFromTerr_SelectedIndexChanged(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        lblTerr1.Visible = false;
        if (rdotransfer.SelectedIndex == 0)
        {
            ListedDR lstdr = new ListedDR();
            if (ddlFromFieldForce.SelectedValue.ToString().Trim().Length > 0)
                dsListedDR = lstdr.getListedDrforTerr_Camp(ddlFromFieldForce.SelectedValue, ddlFromTerr.SelectedValue);
            if (dsListedDR.Tables[0].Rows.Count > 0)
            {
                grdDoctor.Enabled = false;
                grdChem.Visible = false;
                grdhos.Visible = false;
                lblTo.Visible = true;
                ddlToFieldForce.Enabled = true;
                ddlToTerr.Enabled = true;
                grdDoctor.DataSource = dsListedDR;
                grdDoctor.DataBind();
                dt = dsListedDR.Tables[0];
                ViewState["SelectedRecords"] = dt;
            }
            else
            {
                grdDoctor.DataSource = dsListedDR;
                grdDoctor.DataBind();
            }
        }
        else if(rdotransfer.SelectedIndex == 1)
        {
            grdChem.Enabled = false;
            lblTo.Visible = true;
            ddlToFieldForce.Enabled = true;
            ddlToTerr.Enabled = true;
            FillChemists();
        }
        else if (rdotransfer.SelectedIndex == 2 || rdotransfer.SelectedIndex==3 || rdotransfer.SelectedIndex == 4 )
        {
            grdhos.Enabled = false;
            lblTo.Visible = true;
            ddlToFieldForce.Enabled = true;
            ddlToTerr.Enabled = true;
            FillHos();
        }
        FillToSalesForce();
    }
    protected void grdDoctor_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.Header)
        {

            Territory terr = new Territory();
            DataSet dsTerritory = new DataSet();
            dsTerritory = terr.getWorkAreaName(div_code);
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                e.Row.Cells[5].Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();

            }
        }
    }
    protected void GrdTransfer_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblColor = (Label)e.Row.FindControl("lblColor");
            if (lblColor.Text == "Y")
                e.Row.BackColor = System.Drawing.Color.PapayaWhip;
        }
        if (e.Row.RowType == DataControlRowType.Header)
        {

            Territory terr = new Territory();
            DataSet dsTerritory = new DataSet();
            dsTerritory = terr.getWorkAreaName(div_code);
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                  e.Row.Cells[6].Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
              
            }
        }
    }
    protected void grdChemist_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblColor = (Label)e.Row.FindControl("lblColor");
            if (lblColor.Text == "Y")
                e.Row.BackColor = System.Drawing.Color.PapayaWhip;
        }
        if (e.Row.RowType == DataControlRowType.Header)
        {

            Territory terr = new Territory();
            DataSet dsTerritory = new DataSet();
            dsTerritory = terr.getWorkAreaName(div_code);
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                e.Row.Cells[4].Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();

            }
            SalesForce sales = new SalesForce();
            dschemstk = sales.getchmstk(div_code);
            if (dschemstk.Tables[0].Rows.Count > 0)
            {
                Chemist = dschemstk.Tables[0].Rows[0]["C_N"].ToString();
                if (Chemist == "Y")
                {
                    e.Row.Cells[2].Text = dschemstk.Tables[0].Rows[0]["C_Name"].ToString() + " " + "Name";
                }
                else  if (Chemist == "" || Chemist == null)
                {
                    e.Row.Cells[2].Text = "Chemist Name";
                }
            }
        }
    }
    protected void grdChem_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.Header)
        {

            Territory terr = new Territory();
            DataSet dsTerritory = new DataSet();
            dsTerritory = terr.getWorkAreaName(div_code);
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                e.Row.Cells[5].Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();

            }

            SalesForce sales = new SalesForce();
            dschemstk = sales.getchmstk(div_code);
            if (dschemstk.Tables[0].Rows.Count > 0)
            {
                Chemist = dschemstk.Tables[0].Rows[0]["C_N"].ToString();
                if (Chemist == "Y")
                {
                    e.Row.Cells[2].Text = dschemstk.Tables[0].Rows[0]["C_Name"].ToString()+ " "+ "Name";
                }
                if (Chemist == "" || Chemist == null)
                {
                    e.Row.Cells[2].Text = "Chemist Name";
                }
            }
        }
    }
    protected void ddlToTerr_SelectedIndexChanged(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        if (rdotransfer.SelectedIndex == 0)
        {
            ListedDR lstdr = new ListedDR();
            grdDoctor.Enabled = true;
            grdChemist.Visible = false;
            lblTo.Visible = false;
            lblToTerr.Visible = false;
            btnTran.Enabled = true;
            btnClr.Enabled = true;
            int iReturn = lstdr.RecordCount_Transfer(ddlToFieldForce.SelectedValue, ddlToTerr.SelectedValue);


            lblCount.Text = "Total Listed Doctor Count:" + iReturn.ToString();


            dtListedDR = lstdr.getListedDrforTerr_Trans(ddlToFieldForce.SelectedValue, ddlToTerr.SelectedValue);

            if (dtListedDR != null)
            {
                GrdTransfer.DataSource = dtListedDR;
                GrdTransfer.DataBind();
                //  dtListedDR = dsListedDR.Tables[0];
                ViewState["MoveRecords"] = dtListedDR;
            }
        }
        else if (rdotransfer.SelectedIndex == 1)
        {
            Chemist chem = new Chemist();
            grdChem.Enabled = true;
            
            lblTo.Visible = false;
            lblToTerr.Visible = false;
          //  FillChemists_Trans();
            dtChemists = chem.getChem_transfer(ddlToFieldForce.SelectedValue, ddlToTerr.SelectedValue);
            if (dtChemists != null)
            {
                grdChemist.Visible = true;
                grdChemist.DataSource = dtChemists;
                grdChemist.DataBind();

                ViewState["MoveChem"] = dtChemists;
            }
        }
        else if (rdotransfer.SelectedIndex == 2 || rdotransfer.SelectedIndex == 3|| rdotransfer.SelectedIndex == 4)
        {
            Hospital hos = new Hospital();
            grdhos.Enabled = true;

            lblTo.Visible = false;
            lblToTerr.Visible = false;
            //  FillChemists_Trans();
            dtHos = hos.getHos_transfer(ddlToFieldForce.SelectedValue, ddlToTerr.SelectedValue);
            if (dtHos != null)
            {
                gvhos.Visible = true;
                gvhos.DataSource = dtHos;
                gvhos.DataBind();

                ViewState["MoveHos"] = dtHos;
            }
        }

    }    
   

    protected void CheckBox_CheckChanged(object sender, EventArgs e)
    {
        CheckBox chkListedDR = (CheckBox)sender;
        // GridViewRow gridRow = (GridViewRow)chkListedDR.Parent.Parent;
        CheckBox chkAll = (CheckBox)grdDoctor.HeaderRow.Cells[0].FindControl("chkAll");
        if (chkAll.Checked == true)
        {
            foreach (GridViewRow gridRow in grdDoctor.Rows)
            {

                //Label lblDocCode = (Label)gridRow.Cells[1].FindControl("lblDocCode");
                Label lblDocName = (Label)gridRow.Cells[1].FindControl("lblDocName");
                Label lblcat = (Label)gridRow.Cells[1].FindControl("lblcat");
                Label lblSpl = (Label)gridRow.Cells[1].FindControl("lblSpl");
                Label lblterr = (Label)gridRow.Cells[1].FindControl("lblterr");
                Label lblterr_code = (Label)gridRow.Cells[1].FindControl("lblterr_code");
                CheckBox chkall = (CheckBox)gridRow.Cells[1].FindControl("chkAll");
             //   CheckBox chkListedDR1 = (CheckBox)gridRow.Cells[gridRow.RowIndex].FindControl("chkListedDR");

                dtListedDR = (DataTable)ViewState["MoveRecords"];
                DataRow drAll = dtListedDR.NewRow();

                drAll["ListedDr_Name"] = lblDocName.Text;
                drAll["Doc_Special_Name"] = lblSpl.Text;
                drAll["Doc_Cat_Name"] = lblcat.Text;
                drAll["territory_Name"] = lblterr.Text;
                drAll["color"] = "Y";

                dtListedDR.Rows.InsertAt(drAll, 0);
                dt = (DataTable)ViewState["SelectedRecords"];
                if (chkAll.Checked == true)
                {
                    List<DataRow> rows_to_remove1 = new List<DataRow>();

                    foreach (DataRow row in dt.Rows)
                    {
                        Label lblDocCode = (Label)gridRow.FindControl("lblDocCode");
                        drAll["Listeddrcode"] = lblDocCode.Text;
                        if (row["ListedDrCode"].ToString().Trim() == lblDocCode.Text.ToString().Trim())
                        {
                            rows_to_remove1.Add(row);
                        }
                    }


                    foreach (DataRow row in rows_to_remove1)
                    {
                        dt.Rows.Remove(row);
                        dt.AcceptChanges();
                    }
                }
            }
        }
        else
        {
            GridViewRow gridRow1 = (GridViewRow)chkListedDR.Parent.Parent;
            Label lblDocName = (Label)gridRow1.Cells[1].FindControl("lblDocName");
            Label lblcat = (Label)gridRow1.Cells[1].FindControl("lblcat");
            Label lblSpl = (Label)gridRow1.Cells[1].FindControl("lblSpl");
            Label lblterr = (Label)gridRow1.Cells[1].FindControl("lblterr");
            Label lblterr_code = (Label)gridRow1.Cells[1].FindControl("lblterr_code");

            Label lblDocCode = (Label)gridRow1.Cells[1].FindControl("lblDocCode");
            dtListedDR = (DataTable)ViewState["MoveRecords"];

            DataRow dr = dtListedDR.NewRow();

            dr["ListedDrCode"] = lblDocCode.Text;
            dr["ListedDr_Name"] = lblDocName.Text;
            dr["Doc_Cat_Name"] = lblcat.Text;
            dr["Doc_Special_Name"] = lblSpl.Text;
            dr["territory_Name"] = lblterr.Text;
            dr["color"] = "Y";

            //   dtListedDR.Rows.Add(dr);
            dtListedDR.Rows.InsertAt(dr, 0);
            dt = (DataTable)ViewState["SelectedRecords"];


            List<DataRow> rows_to_remove = new List<DataRow>();

            foreach (DataRow rowDR in dt.Rows)
            {
                if (rowDR["ListedDrCode"].ToString().Trim() == lblDocCode.Text.ToString().Trim())
                {
                    rows_to_remove.Add(rowDR);
                }
            }

            foreach (DataRow row in rows_to_remove)
            {
                dt.Rows.Remove(row);
                dt.AcceptChanges();
            }
        }

        btnTransfer.Visible = true;
        btnClear.Visible = true;
        btnTran.Enabled = true;
        btnClr.Enabled = true;
        GrdTransfer.Visible = true;

        GrdTransfer.DataSource = dtListedDR;
        GrdTransfer.DataBind();
        ViewState["MoveRecords"] = dtListedDR;

        grdDoctor.Visible = true;
        grdDoctor.DataSource = dt;
        grdDoctor.DataBind();
        ViewState["SelectedRecords"] = dt;


       
    
    }

    protected void chkChemist_Changed(object sender, EventArgs e)
    {
         CheckBox chkAll = (CheckBox)grdChem.HeaderRow.Cells[0].FindControl("chkAllchem");
           if (chkAll.Checked == true)
           {

               foreach (GridViewRow gridRow in grdChem.Rows)
               {

                   //Label lblDocCode = (Label)gridRow.Cells[1].FindControl("lblDocCode");
                 //  Label Chemists_Code = (Label)gridRow.Cells[1].FindControl("Chemists_Code");
                   Label lblChemName = (Label)gridRow.Cells[1].FindControl("lblChemName");
                   Label lblContact = (Label)gridRow.Cells[1].FindControl("lblContact");
                   Label lblterr = (Label)gridRow.Cells[1].FindControl("lblterr");
                   CheckBox chkall = (CheckBox)gridRow.Cells[1].FindControl("chkAll");
                   //   CheckBox chkListedDR1 = (CheckBox)gridRow.Cells[gridRow.RowIndex].FindControl("chkListedDR");

                   dtChemists = (DataTable)ViewState["MoveChem"];
                 
                   DataRow dr = dtChemists.NewRow();
                  // dr["Chemists_Code"] = Chemists_Code.Text;
                   dr["Chemists_Name"] = lblChemName.Text;
                   dr["Chemists_Contact"] = lblContact.Text;
                   dr["territory_Name"] = lblterr.Text;
                   dr["color"] = "Y";

                   dtChemists.Rows.InsertAt(dr, 0);
                   dtChem = (DataTable)ViewState["SelectedChemist"];
                   if (chkAll.Checked == true)
                   {
                       List<DataRow> rows_to_remove1 = new List<DataRow>();

                       foreach (DataRow row in dtChem.Rows)
                       {
                           Label Chemists_Code = (Label)gridRow.FindControl("Chemists_Code");
                           dr["Chemists_Code"] = Chemists_Code.Text;
                           if (row["Chemists_Code"].ToString().Trim() == Chemists_Code.Text.ToString().Trim())
                           {
                               rows_to_remove1.Add(row);
                           }
                       }


                       foreach (DataRow row in rows_to_remove1)
                       {
                           dtChem.Rows.Remove(row);
                           dtChem.AcceptChanges();
                       }
                   }
               }
           }
           else
           {
        CheckBox chkChemist = (CheckBox)sender;
        GridViewRow gridRow = (GridViewRow)chkChemist.Parent.Parent;
        Label Chemists_Code = (Label)gridRow.Cells[1].FindControl("Chemists_Code");
        Label lblChemName = (Label)gridRow.Cells[1].FindControl("lblChemName");
        Label lblContact = (Label)gridRow.Cells[1].FindControl("lblContact");
        Label lblterr = (Label)gridRow.Cells[1].FindControl("lblterr");
        if (chkChemist.Checked == true)
        {
            dtChemists = (DataTable)ViewState["MoveChem"];

            DataRow dr = dtChemists.NewRow();
            dr["Chemists_Code"] = Chemists_Code.Text;
            dr["Chemists_Name"] = lblChemName.Text;
            dr["Chemists_Contact"] = lblContact.Text;
            dr["territory_Name"] = lblterr.Text;
            dr["color"] = "Y";

            dtChemists.Rows.InsertAt(dr, 0);
            dtChem = (DataTable)ViewState["SelectedChemist"];


            List<DataRow> rows_to_remove = new List<DataRow>();

            foreach (DataRow rowDR in dtChem.Rows)
            {
                if (rowDR["Chemists_Code"].ToString().Trim() == Chemists_Code.Text.ToString().Trim())
                //if (rowDR["plan_no"].ToString().Trim() == lblPlanNo_CopyMove.Text.ToString().Trim())
                {
                    rows_to_remove.Add(rowDR);
                }
            }

            foreach (DataRow row in rows_to_remove)
            {
                dtChem.Rows.Remove(row);
                dtChem.AcceptChanges();
            }


        }
        }
        btnTransfer.Visible = true;
        btnClear.Visible = true;
        btnTran.Enabled = true;
        btnClr.Enabled = true;
        grdChemist.Visible = true;
    
        grdChemist.DataSource = dtChemists;
        grdChemist.DataBind();
        ViewState["MoveChem"] = dtChemists;

        grdChem.Visible = true;
        grdChem.DataSource = dtChem;
        grdChem.DataBind();
        ViewState["SelectedChemist"] = dtChem;

    
    }
    protected void chkhos_Changed(object sender, EventArgs e)
    {
        CheckBox chkhos = (CheckBox)sender;
        // GridViewRow gridRow = (GridViewRow)chkListedDR.Parent.Parent;
        CheckBox chkAll = (CheckBox)grdhos.HeaderRow.Cells[0].FindControl("chkAllhos");
        if (chkAll.Checked == true)
        {
            foreach (GridViewRow gridRow in grdhos.Rows)
            {

                //Label lblDocCode = (Label)gridRow.Cells[1].FindControl("lblDocCode");
                Label lblHospitalName = (Label)gridRow.Cells[1].FindControl("lblHospitalName");
                Label lblcontactprn = (Label)gridRow.Cells[1].FindControl("lblcontactprn");
                Label lblterrhos = (Label)gridRow.Cells[1].FindControl("lblterrhos");

                CheckBox chkall = (CheckBox)gridRow.Cells[1].FindControl("chkAll");
                //   CheckBox chkListedDR1 = (CheckBox)gridRow.Cells[gridRow.RowIndex].FindControl("chkListedDR");


                dtHospital = (DataTable)ViewState["MoveHos"];
                DataRow drAll = dtHospital.NewRow();
                //dtHospital = (DataTable)ViewState["MoveRecords"];
                //DataRow drAll = dtListedDR.NewRow();

                drAll["Hospital_Name"] = lblHospitalName.Text;
                drAll["Hospital_Contact"] = lblcontactprn.Text;
                drAll["Territory_Name"] = lblterrhos.Text;

                drAll["color"] = "Y";

                dtHospital.Rows.InsertAt(drAll, 0);
                dtHos = (DataTable)ViewState["SelectedHos"];
                if (chkAll.Checked == true)
                {
                    List<DataRow> rows_to_remove1 = new List<DataRow>();

                    foreach (DataRow row in dtHos.Rows)
                    {
                        Label lblHospital_Code = (Label)gridRow.FindControl("lblHospital_Code");
                        drAll["Hospital_Code"] = lblHospital_Code.Text;
                        if (row["Hospital_Code"].ToString().Trim() == lblHospital_Code.Text.ToString().Trim())
                        {
                            rows_to_remove1.Add(row);
                        }
                    }


                    foreach (DataRow row in rows_to_remove1)
                    {
                        dtHos.Rows.Remove(row);
                        dtHos.AcceptChanges();
                    }
                }
            }
        }
        else
        {
            GridViewRow gridRow1 = (GridViewRow)chkhos.Parent.Parent;
            Label lblHospitalName = (Label)gridRow1.Cells[1].FindControl("lblHospitalName");
            Label lblcontactprn = (Label)gridRow1.Cells[1].FindControl("lblcontactprn");
            Label lblterrhos = (Label)gridRow1.Cells[1].FindControl("lblterrhos");

            Label lblHospital_Code = (Label)gridRow1.Cells[1].FindControl("lblHospital_Code");
            dtHospital = (DataTable)ViewState["MoveHos"];

            DataRow dr = dtHospital.NewRow();

            dr["Hospital_Code"] = lblHospital_Code.Text;
            dr["Hospital_Name"] = lblHospitalName.Text;
            dr["Hospital_Contact"] = lblcontactprn.Text;
            dr["Territory_Name"] = lblterrhos.Text;

            dr["color"] = "Y";

            //   dtListedDR.Rows.Add(dr);
            dtHospital.Rows.InsertAt(dr, 0);
            dtHos = (DataTable)ViewState["SelectedHos"];


            List<DataRow> rows_to_remove = new List<DataRow>();

            foreach (DataRow rowDR in dtHos.Rows)
            {
                if (rowDR["Hospital_Code"].ToString().Trim() == lblHospital_Code.Text.ToString().Trim())
                {
                    rows_to_remove.Add(rowDR);
                }
            }

            foreach (DataRow row in rows_to_remove)
            {
                dtHos.Rows.Remove(row);
                dtHos.AcceptChanges();
            }
        }

        btnTransfer.Visible = true;
        btnClear.Visible = true;
        btnTran.Enabled = true;
        btnClr.Enabled = true;
        gvhos.Visible = true;

        gvhos.DataSource = dtHospital;
        gvhos.DataBind();
        ViewState["MoveHos"] = dtHospital;

        grdhos.Visible = true;
        grdhos.DataSource = dtHos;
        grdhos.DataBind();
        ViewState["SelectedHos"] = dtHos;

    }


    protected void btnTransfer_Click(object sender, EventArgs e)
    {
        if (rdotransfer.SelectedIndex == 0)
        {
            foreach (GridViewRow gridRow in GrdTransfer.Rows)
            {
                int iReturn = -1;
                //CheckBox chkCopyMove = (CheckBox)gridRow.Cells[1].FindControl("chkCopyMove");
                //CheckBox chkListedDR = (CheckBox)gridRow.Cells[1].FindControl("chkListedDR");
                Label lblDocCode = (Label)gridRow.Cells[1].FindControl("lblDocCode");
                Label lblDocName = (Label)gridRow.Cells[1].FindControl("lblDocName");
                Label lblcat = (Label)gridRow.Cells[1].FindControl("lblcat");
                Label lblSpl = (Label)gridRow.Cells[1].FindControl("lblSpl");
                Label lblterr = (Label)gridRow.Cells[1].FindControl("lblterr");
                Label lblterr_code = (Label)gridRow.Cells[1].FindControl("lblterr_code");

                ListedDR lstDR = new ListedDR();

                if (ViewState["MoveRecords"] != null)
                {
                    iReturn = lstDR.Transfer_Doctor(lblDocCode.Text.ToString(), ddlToTerr.SelectedValue, ddlFromFieldForce.SelectedValue, ddlToFieldForce.SelectedValue, ddlFromTerr.SelectedValue);
                }
                else
                {

                }
                if (iReturn > 0)
                {
                    ClientScript.RegisterStartupScript(GetType(), "TestAlert", "alert(\'Transfered Sucessfully.\');", true);
                }

            }
        }
        else if (rdotransfer.SelectedIndex == 1)
        {
            foreach (GridViewRow gridRow in grdChemist.Rows)
            {
                int iReturn = -1;
                //CheckBox chkCopyMove = (CheckBox)gridRow.Cells[1].FindControl("chkCopyMove");
                //CheckBox chkListedDR = (CheckBox)gridRow.Cells[1].FindControl("chkListedDR");
                Label Chemists_Code = (Label)gridRow.Cells[1].FindControl("Chemists_Code");
                Label lblChemName = (Label)gridRow.Cells[1].FindControl("lblChemName");
                Label lblContact = (Label)gridRow.Cells[1].FindControl("lblContact");
                Label lblterr = (Label)gridRow.Cells[1].FindControl("lblterr");

                Chemist chem = new Chemist();

                if (ViewState["MoveChem"] != null)
                {
                    iReturn = chem.Transfer_Chemists(Chemists_Code.Text.ToString(), ddlToTerr.SelectedValue, ddlFromFieldForce.SelectedValue, ddlToFieldForce.SelectedValue, ddlFromTerr.SelectedValue);

                }
                else
                {

                }
                if (iReturn > 0)
                {
                    ClientScript.RegisterStartupScript(GetType(), "TestAlert", "alert(\'Transfered Sucessfully.\');", true);
                }

            }
        }
        else if (rdotransfer.SelectedIndex == 2)
        {
            foreach (GridViewRow gridRow in gvhos.Rows)
            {
                int iReturn = -1;
                //CheckBox chkCopyMove = (CheckBox)gridRow.Cells[1].FindControl("chkCopyMove");
                //CheckBox chkListedDR = (CheckBox)gridRow.Cells[1].FindControl("chkListedDR");
                Label lblHospital_Code = (Label)gridRow.Cells[1].FindControl("lblHospital_Code");
                Label lblHosName = (Label)gridRow.Cells[1].FindControl("lblHospital_Name");
                Label lblcnthos = (Label)gridRow.Cells[1].FindControl("lblContact");
               // Label lblterrhos = (Label)gridRow.Cells[1].FindControl("lblterr");

                Hospital hos = new Hospital();

                if (ViewState["MoveHos"] != null)
                {
                    iReturn = hos.Transfer_Hospital(lblHospital_Code.Text.ToString(), lblHosName.Text.ToString(), ddlToTerr.SelectedValue, ddlFromFieldForce.SelectedValue, ddlToFieldForce.SelectedValue, ddlFromTerr.SelectedValue);
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Transferred Successfully');</script>");
                }
                else
                {

                }
                if (iReturn > 0)
                {
                    //ClientScript.RegisterStartupScript(GetType(), "TestAlert", "alert(\'Transfered Sucessfully.\');", true);
                }
            }
        }
        else if (rdotransfer.SelectedIndex == 3)
        {
            foreach (GridViewRow gridRow in gvhos.Rows)
            {
                int iReturn = -1;
                //CheckBox chkCopyMove = (CheckBox)gridRow.Cells[1].FindControl("chkCopyMove");
                //CheckBox chkListedDR = (CheckBox)gridRow.Cells[1].FindControl("chkListedDR");
                Label lblHospital_Code = (Label)gridRow.Cells[1].FindControl("lblHospital_Code");
                Label lblHosName = (Label)gridRow.Cells[1].FindControl("lblHospital_Name");
                Label lblcnthos = (Label)gridRow.Cells[1].FindControl("lblContact");
                Label lblterrhos = (Label)gridRow.Cells[1].FindControl("lblterr");

                Hospital hos = new Hospital();

                if (ViewState["MoveHos"] != null)
                {
                    iReturn = hos.Transfer_Hospitalcopy(lblHospital_Code.Text.ToString(), lblHosName.Text.ToString(), ddlToTerr.SelectedValue, ddlFromFieldForce.SelectedValue, ddlToFieldForce.SelectedValue, ddlFromTerr.SelectedValue);
                }
                else
                {

                }
                if (iReturn > 0)
                {
                    ClientScript.RegisterStartupScript(GetType(), "TestAlert", "alert(\'Transfered Sucessfully.\');", true);
                }
            }
        }
        else if (rdotransfer.SelectedIndex == 4)
        {
            foreach (GridViewRow gridRow in gvhos.Rows)
            {
                int iReturn = -1;
                //CheckBox chkCopyMove = (CheckBox)gridRow.Cells[1].FindControl("chkCopyMove");
                //CheckBox chkListedDR = (CheckBox)gridRow.Cells[1].FindControl("chkListedDR");
                Label lblHospital_Code = (Label)gridRow.Cells[1].FindControl("lblHospital_Code");
                Label lblHosName = (Label)gridRow.Cells[1].FindControl("lblHospital_Name");
                Label lblcnthos = (Label)gridRow.Cells[1].FindControl("lblContact");
                Label lblterrhos = (Label)gridRow.Cells[1].FindControl("lblterr");

                Hospital hos = new Hospital();

                if (ViewState["MoveHos"] != null)
                {
                    iReturn = hos.Transfer_Hospital_CIP_Ldrs(lblHospital_Code.Text.ToString(), lblHosName.Text.ToString(),  ddlToTerr.SelectedValue, ddlFromFieldForce.SelectedValue, ddlToFieldForce.SelectedValue, ddlFromTerr.SelectedValue, div_code);
                }
                else
                {

                }
                if (iReturn > 0)
                {
                    ClientScript.RegisterStartupScript(GetType(), "TestAlert", "alert(\'Transfered Sucessfully.\');", true);
                }
            }
        }
    }

    protected void btnClear_Click(object sender, EventArgs e)
    {
        ddlFromFieldForce.SelectedIndex = 0;
        ddlToFieldForce.SelectedIndex = 0;
        ddlFromTerr.SelectedIndex = 0;
        ddlToTerr.SelectedIndex = 0;
        grdDoctor.Visible = false;
        GrdTransfer.Visible = false;
        grdChem.Visible = false;
        grdChemist.Visible = false;
        grdhos.Visible = false;
        gvhos.Visible = false;
        btnTransfer.Visible = false;
        btnClear.Visible = false;
        lblCount.Text = "";
        
    }

    protected void btnFrom_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        lblSelect.Visible = false;
        lblTerr1.Visible = true;
        Territory terr = new Territory();
        dsTerritory = terr.getTerritory_Transfer(ddlFromFieldForce.SelectedValue);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            ddlFromTerr.DataTextField = "Territory_Name";
            ddlFromTerr.DataValueField = "Territory_Code";
            ddlFromTerr.DataSource = dsTerritory;
            ddlFromTerr.DataBind();
        }
    }
    protected void btnTo_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Territory terr = new Territory();
        lblToTerr.Visible = true;
        lblTo.Visible = false;
        dsTerritory = terr.getTerritory_Transfer(ddlToFieldForce.SelectedValue);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            ddlToTerr.DataTextField = "Territory_Name";
            ddlToTerr.DataValueField = "Territory_Code";
            ddlToTerr.DataSource = dsTerritory;
            ddlToTerr.DataBind();
        }
    }
    protected void ddlToFieldForce_SelectedIndexChanged(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Territory terr = new Territory();
        lblToTerr.Visible = true;
        lblTo.Visible = false;
        dsTerritory = terr.getTerritory_Transfer(ddlToFieldForce.SelectedValue);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            ddlToTerr.DataTextField = "Territory_Name";
            ddlToTerr.DataValueField = "Territory_Code";
            ddlToTerr.DataSource = dsTerritory;
            ddlToTerr.DataBind();
        }
    }
    protected void ddlFromFieldForce_SelectedIndexChanged(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        lblSelect.Visible = false;
        lblTerr1.Visible = true;
        Territory terr = new Territory();
        dsTerritory = terr.getTerritory_Transfer(ddlFromFieldForce.SelectedValue);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            ddlFromTerr.DataTextField = "Territory_Name";
            ddlFromTerr.DataValueField = "Territory_Code";
            ddlFromTerr.DataSource = dsTerritory;
            ddlFromTerr.DataBind();
        }
    }
    protected void grdhos_RowDataBound(object sender, GridViewRowEventArgs e)
    {

        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblHospitalName = (Label)e.Row.FindControl("lblHospitalName");
            Label lbldrtaggedcount = (Label)e.Row.FindControl("lbldrtaggedcount");
            Label lblRightlyMappedDrcount = (Label)e.Row.FindControl("lblRightlyMappedDrcount");
            CheckBox chcktrans = (CheckBox)e.Row.FindControl("chkhos");
            CheckBox chkAll = (CheckBox)grdhos.HeaderRow.Cells[0].FindControl("chkAllhos");
            if (lbldrtaggedcount.Text != lblRightlyMappedDrcount.Text)
            {
                chcktrans.Enabled = false;
                //lblRightlyMappedDrcount.Text = lblRightlyMappedDrcount.Text +  "   (Some Mapped Doctors Are Not In Hospitals Territory Kindly Update And Transfer)";
                //lblRightlyMappedDrcount.Attributes.Add("style", "background-color:" + "#81d89e");
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('For " + lblHospitalName.Text + " Some Mapped Doctors Are Not In Hospitals Territory Kindly Update And Transfer')", true);
                chkAll.Enabled = false;
            }

        }
    }
}