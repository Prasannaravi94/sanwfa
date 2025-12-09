using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Data.SqlClient;
public partial class MasterFiles_UniqueChem_Add_App_admin : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsDoc = null;
    DataSet dsListedDR = null;
    string sfCode = string.Empty;
    string sf_code = string.Empty;
    string ListedDrCode = string.Empty;
    string div_code = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    string sQryStr = string.Empty;
    string sfcode = string.Empty;
    string mode = string.Empty;
    int ChemCodeNew;
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sfCode = Session["sf_code"].ToString();

        sQryStr = Request.QueryString["sfcode"].ToString();
        mode = Request.QueryString["mode"].ToString();
        hdnSfCode.Value = Request.QueryString["sfcode"].ToString();
        hdnMode.Value = Request.QueryString["mode"].ToString();
        // MR_Code = sQryStr.Substring(0, sQryStr.IndexOf('-'));
        if (!Page.IsPostBack)
        {

            Session["FF_Code"] = hdnSfCode.Value;


            //  menumas.Title = this.Page.Title;
            //  menumas.FindControl("btnBack").Visible = false;
            if (mode.Trim() == "New")
            {
                //menumas.Title = "New Unique Hospitals - Approval";
                FillHsptl();
            }
            else if (mode.Trim() == "Existing")
            {
                //  menumas.Title = "Existing Unique Hospitals - Approval";
                FillHsptl_Ex();
            }

        }
        //if (mode.Trim() == "New")
        //{
        //  //  menumas.Title = "New Unique Hospitals - Approval";
        //    FillHsptl();
        //}
        //else if (mode.Trim() == "Existing")
        //{
        //  //  menumas.Title = "Existing Unique Hospitals - Approval";
        //    FillHsptl_Ex();
        //}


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
    private void FillHsptl()
    {
        Chemist chem = new Chemist();
        if (sfCode.Contains("MGR"))
        {
            dsDoc = chem.getNew_Hsptl_mgr_List(sQryStr, div_code);
        }
        else if (sfCode.Contains("admin"))
        {
            dsDoc = chem.getNew_Hsptl_admin_List(sQryStr, div_code);
        }
        if (dsDoc.Tables[0].Rows.Count > 0)
        {
            grdChem.Visible = true;
            grdChem.DataSource = dsDoc;
            grdChem.DataBind();
        }
        else
        {
            btnApprove.Visible = false;
            grdChem.DataSource = dsDoc;
            grdChem.DataBind();
        }
    }
    private void FillHsptl_Ex()
    {
        Chemist chem = new Chemist();
        if (sfCode.Contains("MGR"))
        {
            dsDoc = chem.getHsptl_mgr_List_Ex(sQryStr, div_code);
        }
        else if (sfCode.Contains("admin"))
        {
            dsDoc = chem.getHsptl_admin_List_Ex(sQryStr, div_code);
        }

        if (dsDoc.Tables[0].Rows.Count > 0)
        {
            grdChem.Visible = true;
            grdChem.DataSource = dsDoc;
            grdChem.DataBind();
        }
        else
        {
            btnApprove.Visible = false;
            grdChem.DataSource = dsDoc;
            grdChem.DataBind();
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
                //   e.Row.Cells[9].Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();           

            }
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
        ListedDR LstDoc = new ListedDR();
        dtGrid = LstDoc.getListedDoctorList_DataTable_React(sfCode);
        return dtGrid;
    }
    protected void grdChem_Sorting(object sender, GridViewSortEventArgs e)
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
        grdChem.DataSource = sortedView;
        grdChem.DataBind();
    }
    protected void grdChem_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            e.Row.Attributes.Add("onmouseover", "this.ClassName='highlight'");
            e.Row.Attributes.Add("onmouseout", "this.ClassName='Normal'");
        }
    }




    protected void btnBack_Click(object sender, EventArgs e)
    {
        if (sfCode.Contains("MGR"))
        {
            Response.Redirect("~/Default_MGR.aspx");
        }
        else if (sfCode.Contains("admin"))
        {
            System.Threading.Thread.Sleep(time);
            Response.Redirect("Unique_hsptl_app_admin.aspx");
        }
    }
    protected void btnApprove_Click(object sender, EventArgs e)
    {

        SqlConnection con4 = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
        con4.Open();
        string max = "SELECT isnull(Max(Hospital_Code)+1,'1') Hospitals_Code from Mas_Hospital";
        SqlCommand cmdmax;
        cmdmax = new SqlCommand(max, con4);

        SqlDataAdapter dam = new SqlDataAdapter(cmdmax);
        DataSet dsmaxSlno = new DataSet();
        dam.Fill(dsmaxSlno);
        con4.Close();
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
                int iReturn = -1;

                ListedDR LstDoc = new ListedDR();
                int i = 0;
                foreach (GridViewRow gridRow in grdChem.Rows)
                {
                    CheckBox chkDR = (CheckBox)gridRow.Cells[1].FindControl("chkAppDCR");
                    bool bCheck = chkDR.Checked;

                    Label lblChemCode = (Label)gridRow.Cells[2].FindControl("lblChemCode");
                    string chemcode = lblChemCode.Text.ToString();

                    Label lblCommon = (Label)gridRow.Cells[2].FindControl("lblCommon");
                    string c_chem = lblCommon.Text.ToString();
                    if (mode.Trim() == "New")
                    {
                        if (sfCode.Contains("MGR"))
                        {
                            if ((bCheck == true))
                            {
                                command.CommandText = " update Mas_Hospitals_One set Hospitals_Active_Flag=5 where sf_code='" + Request.QueryString["sfcode"].ToString() + "' and Hospitals_Code = '" + chemcode + "' and Hospitals_Active_Flag = 2 and C_Hospital_Code ='" + c_chem + "' ";
                                command.ExecuteNonQuery();
                            }
                        }
                        else if (sfCode.Contains("admin"))
                        {
                            if ((bCheck == true))
                            {
                                // ListerDrCodeNew = LstDoc.GetListedDrCode();

                                if (dsmaxSlno.Tables[0].Rows.Count > 0)
                                {
                                    ChemCodeNew = Convert.ToInt32(dsmaxSlno.Tables[0].Rows[0][0].ToString());
                                }
                                ChemCodeNew = Convert.ToInt32(ChemCodeNew) + i;

                                command.CommandText = " insert into Mas_Hospital(Hospital_Code, Hospital_Name, Hospital_Address1, Hospital_Contact, Territory_Code, Hospital_Phone, Hospital_Fax, Hospital_EMail, Hospital_Mobile,Hospital_Active_Flag,Division_Code,Sf_Code,Created_Date,Hospital_Address3,C_Hospital_Code) " +
                                                      " (SELECT '" + ChemCodeNew + "', Hospitals_Name, Hospitals_Address, '', Territory_Code, '', '', Hospitals_EMail, Hospitals_Mobile,0,Division_Code,Sf_Code,getdate(),Hospitals_Address,C_Hospital_Code " +
                                                      " from mas_Hospitals_One where sf_code='" + Request.QueryString["sfcode"].ToString() + "' and Hospitals_Code = '" + chemcode + "' and Hospitals_Active_Flag = 5 and C_Hospital_Code ='" + c_chem + "')";

                                command.ExecuteNonQuery();

                                command.CommandText = "DELETE from mas_Hospitals_One where sf_code='" + Request.QueryString["sfcode"].ToString() + "' and Hospitals_Code = '" + chemcode + "' and Hospitals_Active_Flag = 5 and C_Hospital_Code ='" + c_chem + "' ";
                                command.ExecuteNonQuery();

                                command.CommandText = "update Mas_Common_Hsptl set C_Active_Flag=0 where C_Hospital_Code='" + c_chem + "' ";
                                command.ExecuteNonQuery();
                                i++;
                            }
                        }
                    }
                    else if (mode.Trim() == "Existing")
                    {
                        if (sfCode.Contains("MGR"))
                        {
                            if ((bCheck == true))
                            {
                                command.CommandText = " UPDATE Mas_Hospital" +
                      " SET Hospital_Active_Flag=5, " +
                      " LastUpdt_Date = getdate() " +
                      " where Hospitals_Code = '" + chemcode + "' and Hospital_Active_Flag = 2 and C_Hospital_Code ='" + c_chem + "'";
                                command.ExecuteNonQuery();
                            }
                        }
                        else if (sfCode.Contains("admin"))
                        {
                            if ((bCheck == true))
                            {
                                command.CommandText = " UPDATE Mas_Hospital" +
                         " SET Hospital_Active_Flag=0, " +
                         " LastUpdt_Date = getdate() " +
                         " where Hospital_Code = '" + chemcode + "' and Hospital_Active_Flag = 5 and C_Hospital_Code ='" + c_chem + "'";
                                command.ExecuteNonQuery();
                            }
                        }
                    }
                }
                transaction.Commit();
                connection.Close();
                if (mode.Trim() == "New")
                {
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<script>alert('Approved Successfully');</script>");
                    FillHsptl();
                }
                else if (mode.Trim() == "Existing")
                {
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<script>alert('Approved Successfully');</script>");
                    FillHsptl_Ex();
                }

            }

            catch (Exception ex)
            {

                Console.WriteLine("Commit Exception Type: {0}", ex.GetType());

                Console.WriteLine("Message: {0}", ex.Message);


                // Attempt to roll back the transaction.
                try
                {

                    transaction.Rollback();

                }

                catch (Exception ex2)
                {

                    // This catch block will handle any errors that may have occurred
                    // on the server that would cause the rollback to fail, such as
                    // a closed connection.
                    Console.WriteLine("Rollback Exception Type: {0}", ex2.GetType());

                    Console.WriteLine("  Message: {0}", ex2.Message);

                }
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Error Exists!');</script>");


            }
        }

    }

}