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

public partial class MasterFiles_Options_DC_Transfer : System.Web.UI.Page
{
    string div_code = string.Empty;
    string sf_code = string.Empty;
    DataSet dsSalesForce = null;
    DataSet dsChemists = null;
    DataSet dsTerritory = null;
    DataSet dsListedDR = null;
    DataTable dtListedDR = null;
    DataTable dtChemists = null;
    DataTable dtChem = null;
    DataTable dt;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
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
            //lblSelect.Visible = true;
            ddlToFieldForce.Enabled = true;
            ddlToTerr.Enabled = true;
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
            //lblTerr1.Text = "Please Select the Transfer From " + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
            //lblToTerr.Text = "Please Select the Transfer To " + dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
        }

    }
    private void FillSalesForce()
    {

        SalesForce sf = new SalesForce();
        dsSalesForce = sf.getFieldForce_Transfer_Emp(div_code);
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
        dsSalesForce = sf.getFieldForce_Transfer_Emp(div_code);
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

        btnTransfer.Visible = false;
        btnClear.Visible = false;
        //lblCount.Text = "";
    }
    private void FillChemists()
    {
        Chemist chem = new Chemist();


        dsChemists = chem.getChemists_transfer(ddlFromFieldForce.SelectedValue, ddlFromTerr.SelectedValue);
        if (dsChemists.Tables[0].Rows.Count > 0)
        {

            dtChem = dsChemists.Tables[0];
            ViewState["SelectedChemist"] = dtChem;
        }
        else
        {

        }
    }
    private void FillChemists_Trans()
    {
        Chemist chem = new Chemist();
        dsChemists = chem.getChemists_transfer(ddlToFieldForce.SelectedValue, ddlToTerr.SelectedValue);
        if (dsChemists.Tables[0].Rows.Count > 0)
        {

        }
        else
        {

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
        //lblTerr1.Visible = false;
        if (rdotransfer.SelectedIndex == 0)
        {
            ListedDR lstdr = new ListedDR();
            if (ddlFromFieldForce.SelectedValue.ToString().Trim().Length > 0)
                dsListedDR = lstdr.getListedDrforTerr_Camp(ddlFromFieldForce.SelectedValue, ddlFromTerr.SelectedValue);
            if (dsListedDR.Tables[0].Rows.Count > 0)
            {
                ddlToFieldForce.Enabled = true;
                ddlToTerr.Enabled = true;
                dt = dsListedDR.Tables[0];
                ViewState["SelectedRecords"] = dt;
            }
        }
        else if (rdotransfer.SelectedIndex == 1)
        {

            ddlToFieldForce.Enabled = true;
            ddlToTerr.Enabled = true;
            FillChemists();
        }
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

    protected void ddlToTerr_SelectedIndexChanged(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        if (rdotransfer.SelectedIndex == 0)
        {
            ListedDR lstdr = new ListedDR();
            btnTran.Enabled = true;
            btnClr.Enabled = true;
            int iReturn = lstdr.RecordCount_Transfer(ddlToFieldForce.SelectedValue, ddlToTerr.SelectedValue);


            //lblCount.Text = "Total Listed Doctor Count:" + iReturn.ToString();


            dtListedDR = lstdr.getListedDrforTerr_Trans(ddlToFieldForce.SelectedValue, ddlToTerr.SelectedValue);

            if (dtListedDR != null)
            {
                //  dtListedDR = dsListedDR.Tables[0];
                ViewState["MoveRecords"] = dtListedDR;
            }
        }
        else if (rdotransfer.SelectedIndex == 1)
        {
            Chemist chem = new Chemist();

            //  FillChemists_Trans();
            dtChemists = chem.getChem_transfer(ddlToFieldForce.SelectedValue, ddlToTerr.SelectedValue);
            if (dtChemists != null)
            {

                ViewState["MoveChem"] = dtChemists;
            }
        }

    }


    protected void CheckBox_CheckChanged(object sender, EventArgs e)
    {


    }

    protected void chkChemist_Changed(object sender, EventArgs e)
    {


    }

    protected void btnClear1_Click(object sender, EventArgs e)
    {
        ddlFromFieldForce.SelectedIndex = 0;
        //ddlToFieldForce.SelectedIndex = 0;
        ddlFromTerr.SelectedIndex = 0;
        ddlFromTerr.Items.Clear();
        ddlFromTerr.Items.Add("---Select---");
        // ddlToTerr.SelectedIndex = 0;
        ddlFromFieldForce.Enabled = true;
        txtFrom.Text="";
        //lblCount.Text = "";

    }
    protected void btnClear2_Click(object sender, EventArgs e)
    {
        ddlToFieldForce.SelectedIndex = 0;
        //ddlToFieldForce.SelectedIndex = 0;
        ddlToTerr.SelectedIndex = 0;
        ddlToTerr.Items.Clear();
        ddlToTerr.Items.Add("---Select---");
        // ddlToTerr.SelectedIndex = 0;
        ddlToFieldForce.Enabled = true;
        txtTo.Text = "";
        //lblCount.Text = "";

    }
    protected void btnTransfer_Click(object sender, EventArgs e)
    {
        int iReturn = -1;
        ListedDR lstDR = new ListedDR();
        using (SqlConnection connection = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString))
        {
            connection.Open();
            SqlCommand command = connection.CreateCommand();
            SqlTransaction transaction;
            transaction = connection.BeginTransaction();
            command.Connection = connection;
            command.Transaction = transaction;

            try
            {


                HiddenField otherExpValues = (HiddenField)FindControl("otherExpValues");
                string[] splitVal = otherExpValues.Value.Split('~');
                string[] desig = splitVal[0].Split(',');
                string[] dropMode = splitVal[1].Split(',');
                for (int p = 0; p < desig.Length; p++)
                {
                    string[] e1 = desig[p].Split('=');
                    string[] e2 = dropMode[p].Split('=');
                    if (e1[0] != "0")
                    {

                        string[] frmterrcode = e1[0].Split('$');
                        string[] frmterrname = e1[1].Split('$');
                        string[] toterrcode = e2[0].Split('$');
                        string[] toterrname = e2[1].Split('$');


                        //command.CommandText = "SELECT ISNULL(MAX(ListedDrCode),0)+1 FROM Mas_ListedDr ";
                        //SqlDataAdapter daExTrans_Dtl = new SqlDataAdapter(command);
                        //daExTrans_Dtl.Fill(ds_ExTrns_No_Dtl);
                        //Listed_DR_Code = Convert.ToInt32(ds_ExTrns_No_Dtl.Tables[0].Rows[0][0].ToString());
                        command.CommandText = " Insert into Mas_ListedDr(ListedDrCode,SF_Code,ListedDr_Name,ListedDr_Address1,ListedDr_Phone, " +
" ListedDr_Mobile,ListedDr_Email,ListedDr_DOB,ListedDr_DOW,Doc_Special_Code,Doc_Cat_Code,Territory_Code, " +
" Doc_QuaCode,ListedDr_Active_Flag,ListedDr_Created_Date,ListedDr_Deactivate_Date, " +
" ListedDr_Sl_No,ListedDr_Special_No,Division_Code,SLVNo,Doc_ClsCode,LastUpdt_Date,visit_days,Visit_Hours,Doc_Cat_ShortName,Doc_Spec_ShortName,Doc_Class_ShortName,Doc_Qua_Name,Transfer_MR_Listeddr,C_Doctor_Code,Visiting_Card) " +
" Select  ( Select ISNULL(MAX(ListedDrCode),0)+1 from Mas_ListedDr) - 1 + row_number() over (order by (select NULL)) as ListedDrCode,'" + ddlToFieldForce.SelectedValue + "' as sf_code,ListedDr_Name,ListedDr_Address1,ListedDr_Phone, " +
" ListedDr_Mobile,ListedDr_Email,ListedDr_DOB,ListedDr_DOW,Doc_Special_Code,Doc_Cat_Code, " +
" '" + toterrcode[0] + "' as Territory_Code, " +
" Doc_QuaCode,'0' as ListedDr_Active_Flag,getdate() as ListedDr_Created_Date,ListedDr_Deactivate_Date, " +
" ( Select ISNULL(MAX(ListedDrCode),0)+1 from Mas_ListedDr) - 1 + row_number() over (order by (select NULL)) as ListedDr_Sl_No,ListedDr_Special_No,Division_Code,( Select ISNULL(MAX(ListedDrCode),0)+1 from Mas_ListedDr) - 1 + row_number() over (order by (select NULL)) as SLVNo,Doc_ClsCode,LastUpdt_Date,visit_days,Visit_Hours,Doc_Cat_ShortName,Doc_Spec_ShortName,Doc_Class_ShortName,Doc_Qua_Name, getdate(),C_Doctor_Code,Visiting_Card " +
" from Mas_ListedDr a where  Sf_Code= '" + ddlFromFieldForce.SelectedValue + "' and  Territory_Code ='" + frmterrcode[0] + "' and ListedDr_Active_Flag=0 ";
                        command.ExecuteNonQuery();
                        command.CommandText = "update Mas_ListedDr set ListedDr_Active_Flag=1,Transfer_MR_Listeddr = getdate(),ListedDr_Deactivate_Date= getdate() where sf_code = '" + ddlFromFieldForce.SelectedValue + "' and Territory_Code ='" + frmterrcode[0] + "' and ListedDr_Active_Flag=0"; command.ExecuteNonQuery();

                        //command.CommandText = "SELECT ISNULL(MAX(Chemists_Code),0)+1 FROM Mas_Chemists ";
                        //SqlDataAdapter daExTrans_Dtl2 = new SqlDataAdapter(command);
                        //daExTrans_Dtl2.Fill(ds_ExTrns_No_Dtl2);
                        //chemists_cd = Convert.ToInt32(ds_ExTrns_No_Dtl2.Tables[0].Rows[0][0].ToString());
                        command.CommandText = "insert into Mas_Chemists (Chemists_Code,Chemists_Name,Chemists_Address1,Chemists_Phone,Chemists_Contact, Territory_Code, " +
" Division_Code, Sf_Code, Chemists_Active_Flag, Created_Date,Cat_Code) " +
" Select (SELECT ISNULL(MAX(Chemists_Code),0)+1 FROM Mas_Chemists ) - 1 + row_number() over (order by (select NULL)) as Chemists_Code,Chemists_Name,Chemists_Address1,Chemists_Phone,Chemists_Contact,  " +

"'" + toterrcode[0] + "' as Territory_Code, " +
" Division_Code, '" + ddlToFieldForce.SelectedValue + "' as Sf_Code, '0' as Chemists_Active_Flag, getdate() as Created_Date,Cat_Code " +
 " from Mas_Chemists a  where  Sf_Code= '" + ddlFromFieldForce.SelectedValue + "' and  Territory_Code ='" + frmterrcode[0] + "' and Chemists_Active_Flag=0  ";
                        command.ExecuteNonQuery();

                        command.CommandText = "update mas_chemists set Chemists_Active_Flag=1,Transfer_MR_Chemist = getdate(),Chemists_DeActivate_Date= getdate() where sf_code = '" + ddlFromFieldForce.SelectedValue + "' and Territory_Code ='" + frmterrcode[0] + "' and Chemists_Active_Flag=0"; command.ExecuteNonQuery();


                        //iReturn = lstDR.Transfer_DoctorandChemists(frmterrcode[0], toterrcode[0], ddlFromFieldForce.SelectedValue, ddlToFieldForce.SelectedValue, div_code);
                        //iReturn = lstDR.Transfer_DoctorandChemists(ddlFromTerr.SelectedValue, ddlToTerr.SelectedValue, ddlFromFieldForce.SelectedValue, ddlToFieldForce.SelectedValue, div_code);

//                        command.CommandText = " Insert into Mas_ListedDr(ListedDrCode,SF_Code,ListedDr_Name,ListedDr_Address1,ListedDr_Phone, " +
//" ListedDr_Mobile,ListedDr_Email,ListedDr_DOB,ListedDr_DOW,Doc_Special_Code,Doc_Cat_Code,Territory_Code, " +
//" Doc_QuaCode,ListedDr_Active_Flag,ListedDr_Created_Date,ListedDr_Deactivate_Date, " +
//" ListedDr_Sl_No,ListedDr_Special_No,Division_Code,SLVNo,Doc_ClsCode,LastUpdt_Date,visit_days,Visit_Hours,Doc_Cat_ShortName,Doc_Spec_ShortName,Doc_Class_ShortName,Doc_Qua_Name,Transfer_MR_Listeddr,C_Doctor_Code,Visiting_Card) " +
//" Select  ( Select ISNULL(MAX(ListedDrCode),0)+1 from Mas_ListedDr) - 1 + row_number() over (order by (select NULL)) as ListedDrCode,'" + ddlToFieldForce.SelectedValue + "' as sf_code,ListedDr_Name,ListedDr_Address1,ListedDr_Phone, " +
//" ListedDr_Mobile,ListedDr_Email,ListedDr_DOB,ListedDr_DOW,Doc_Special_Code,Doc_Cat_Code, " +
//" '" + toterrcode[0] + "' as Territory_Code, " +
//" Doc_QuaCode,'0' as ListedDr_Active_Flag,getdate() as ListedDr_Created_Date,ListedDr_Deactivate_Date, " +
//"  ( Select ISNULL(MAX(ListedDrCode),0)+1 from Mas_ListedDr) - 1 + row_number() over (order by (select NULL)) as ListedDr_Sl_No,ListedDr_Special_No,Division_Code, ( Select ISNULL(MAX(ListedDrCode),0)+1 from Mas_ListedDr) - 1 + row_number() over (order by (select NULL)) as SLVNo,Doc_ClsCode,LastUpdt_Date,visit_days,Visit_Hours,Doc_Cat_ShortName,Doc_Spec_ShortName,Doc_Class_ShortName,Doc_Qua_Name, getdate(),C_Doctor_Code,Visiting_Card " +
//" from Mas_ListedDr a where  Sf_Code= '" + ddlFromFieldForce.SelectedValue + "' and  Territory_Code ='" + frmterrcode[0] + "' and ListedDr_Active_Flag=0 ";
//                        command.ExecuteNonQuery();
//                        command.CommandText = "update Mas_ListedDr set ListedDr_Active_Flag=1,Transfer_MR_Listeddr = getdate(),ListedDr_Deactivate_Date= getdate() where sf_code = '" + ddlFromFieldForce.SelectedValue + "' and Territory_Code ='" + frmterrcode[0] + "' and ListedDr_Active_Flag=0"; command.ExecuteNonQuery();

//                        command.CommandText = "insert into Mas_Chemists (Chemists_Code,Chemists_Name,Chemists_Address1,Chemists_Phone,Chemists_Contact, Territory_Code, " +
//" Division_Code, Sf_Code, Chemists_Active_Flag, Created_Date,Cat_Code) " +
//" Select (SELECT ISNULL(MAX(Chemists_Code),0)+1 FROM Mas_Chemists ) - 1 + row_number() over (order by (select NULL)) as Chemists_Code,Chemists_Name,Chemists_Address1,Chemists_Phone,Chemists_Contact,  " +

//"'" + toterrcode[0] + "' as Territory_Code, " +
//" Division_Code, '" + ddlToFieldForce.SelectedValue + "' as Sf_Code, '0' as Chemists_Active_Flag, getdate() as Created_Date,Cat_Code " +
//" from Mas_Chemists a  where  Sf_Code= '" + ddlFromFieldForce.SelectedValue + "' and  Territory_Code ='" + frmterrcode[0] + "' and Chemists_Active_Flag=0  ";
//                        command.ExecuteNonQuery();

//                        command.CommandText = "update mas_chemists set Chemists_Active_Flag=1,Transfer_MR_Chemist = getdate(),Chemists_DeActivate_Date= getdate() where sf_code = '" + ddlFromFieldForce.SelectedValue + "' and Territory_Code ='" + frmterrcode[0] + "' and Chemists_Active_Flag=0"; command.ExecuteNonQuery();


                    }

                    //if (iReturn > 0)
                    {
                      
                    }
                }

                transaction.Commit();
                connection.Close();


                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Transferred Successfully');</script>");
                ddlFromFieldForce.SelectedIndex = 0;
                ddlFromTerr.SelectedIndex = 0;
                ddlFromTerr.Items.Clear();
                ddlFromTerr.Items.Add("---Select---");
                ddlFromFieldForce.Enabled = true;
                txtFrom.Text = "";
                ddlToFieldForce.SelectedIndex = 0;
                ddlToTerr.SelectedIndex = 0;
                ddlToTerr.Items.Clear();
                ddlToTerr.Items.Add("---Select---");
                ddlToFieldForce.Enabled = true;
                txtTo.Text = "";
            }
            catch (Exception ex)
            {

                Console.WriteLine("Commit Exception Type: {0}", ex.GetType());
                Console.WriteLine("Message: {0}", ex.Message);
                try
                {
                    transaction.Rollback();
                }
                catch (Exception ex2)
                {
                    Console.WriteLine("Rollback Exception Type: {0}", ex2.GetType());
                    Console.WriteLine("  Message: {0}", ex2.Message);

                }

                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Eror Exist .Kindly resubmit again');window.location='DC_Transfer.aspx'</script>");
            }
        }
    }
    protected void btnClear_Click(object sender, EventArgs e)
    {
        ddlFromFieldForce.SelectedIndex = 0;
        ddlToFieldForce.SelectedIndex = 0;
        ddlFromTerr.SelectedIndex = 0;
        ddlToTerr.SelectedIndex = 0;
        btnTransfer.Visible = false;
        btnClear.Visible = false;
        //lblCount.Text = "";

    }

    protected void btnFrom_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        //lblSelect.Visible = false;
        //lblTerr1.Visible = true;
        //Territory terr = new Territory();
        ListedDR terr = new ListedDR();
        dsTerritory = terr.getTerritory_Transfer_count(ddlFromFieldForce.SelectedValue,div_code);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            ddlFromTerr.DataTextField = "Territory_Name";
            ddlFromTerr.DataValueField = "Territory_Code";
            ddlFromTerr.DataSource = dsTerritory;
            ddlFromTerr.DataBind();
            ddlFromFieldForce.Enabled = false;
        }
    }
    protected void btnTo_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Territory terr = new Territory();
        dsTerritory = terr.getTerritory_Transfer(ddlToFieldForce.SelectedValue);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            ddlToTerr.DataTextField = "Territory_Name";
            ddlToTerr.DataValueField = "Territory_Code";
            ddlToTerr.DataSource = dsTerritory;
            ddlToTerr.DataBind();
            ddlToFieldForce.Enabled = false;
        }
    }
    protected void ddlToFieldForce_SelectedIndexChanged(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Territory terr = new Territory();
        dsTerritory = terr.getTerritory_Transfer(ddlToFieldForce.SelectedValue);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            ddlToTerr.DataTextField = "Territory_Name";
            ddlToTerr.DataValueField = "Territory_Code";
            ddlToTerr.DataSource = dsTerritory;
            ddlToTerr.DataBind();


            ddlToFieldForce.Enabled = false;
        }
    }
    protected void ddlFromFieldForce_SelectedIndexChanged(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        //lblSelect.Visible = false;
        //lblTerr1.Visible = true;
        ListedDR terr = new ListedDR();
        dsTerritory = terr.getTerritory_Transfer_count(ddlFromFieldForce.SelectedValue,div_code);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            ddlFromTerr.DataTextField = "Territory_Name";
            ddlFromTerr.DataValueField = "Territory_Code";
            ddlFromTerr.DataSource = dsTerritory;
            ddlFromTerr.DataBind();

            ddlFromFieldForce.Enabled = false;
        }
    }
}