using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using Bus_EReport;
using DBase_EReport;

public partial class MasterFiles_Dashboard_Sample_Input_Request : System.Web.UI.Page
{
    #region Declaration
    DataTable dtrowClr = new System.Data.DataTable();
    DataSet dsTP = null;
    DataSet dsSalesForce = null;
    string div_code = string.Empty;
    string sf_code = string.Empty;
    string sf_type = string.Empty;
    string cFMnth = string.Empty;
    string cFYear = string.Empty;
    string cTMnth = string.Empty;
    string cTYear = string.Empty;
    string sCurrentDate = string.Empty;
    int cfmonth;
    int cfyear;
    int ctmonth;
    int ctyear;
    List<int> iLstVstCnt = new List<int>();
    List<int> iLstVstmnt = new List<int>();
    List<int> iLstVstyr = new List<int>();
    #endregion

    #region Page_Events
    protected void Page_Load(object sender, EventArgs e)
    {
        Page.Header.DataBind();
        //Session["div_code"] = Request.QueryString["div"].ToString();
        try
        {
            sf_code = Request.QueryString["SF"].ToString();
            div_code = Request.QueryString["Div_Code"].ToString();
            sf_type = Request.QueryString["SFTyp"].ToString();
        }
        catch
        {
            div_code = Request.QueryString["div_Code"].ToString();
            sf_code = Request.QueryString["sfcode"].ToString();
            // sf_type = Request.QueryString["sf_type"].ToString();
            cFMnth = Request.QueryString["cMnth"].ToString();
            cFYear = Request.QueryString["cYr"].ToString();
            cTMnth = Request.QueryString["cMnth"].ToString();
            cTYear = Request.QueryString["cYr"].ToString();
        }
        div_code = div_code.Replace(",", "");
        if (sf_code.Contains("MR"))
        {
            sf_type = "1";
        }
        else if (sf_code.Contains("MGR"))
        {
            sf_type = "2";
        }
        else
        {
            sf_type = "3";
        }

        if (!Page.IsPostBack)
        {
            if (sf_type == "1" || sf_type == "MR")
            {
                FillManagers();
                ddlFieldForce.SelectedValue = sf_code;
                ddlFieldForce.Enabled = false;
            }
            else if (sf_type == "2" || sf_type == "MGR")
            {
                FillManagers();
                ddlFieldForce.SelectedIndex = 1;
            }
            else
            {
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                FillManagers();
                ddlFieldForce.SelectedIndex = 1;
            }

            TourPlan tp = new TourPlan();
            dsTP = tp.Get_TP_Edit_Year(div_code);
            if (dsTP.Tables[0].Rows.Count > 0)
            {
                for (int k = Convert.ToInt16(dsTP.Tables[0].Rows[0]["Year"]); k <= DateTime.Now.Year + 1; k++)
                {
                    ddlYear.Items.Add(k.ToString());
                    ddlYear.SelectedValue = cFYear;
                }
            }
            ddlMonth.SelectedValue = cFMnth;
            FillDate();
            //FillReport();
        }
        else
        {
            if (sf_type == "1" || sf_type == "MR")
            {

            }
            else if (sf_type == "2" || sf_type == "MGR")
            {

            }
            else
            {
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
            }
        }
    }
    #endregion

    #region FillManagers
    private void FillManagers()
    {
        SalesForce sf = new SalesForce();

        dsSalesForce = sf.SalesForceListMgrGet(div_code, sf_code);

        //if (dsSalesForce.Tables[0].Rows.Count > 0)
        //{
        //    ddlFieldForce.DataTextField = "sf_name";
        //    ddlFieldForce.DataValueField = "sf_code";
        //    ddlFieldForce.DataSource = dsSalesForce;
        //    ddlFieldForce.DataBind();
        //    ddlFieldForce.Items.Insert(0, new ListItem("--Select--", ""));
        //}
        DataSet DsAudit = sf.SF_Hierarchy(div_code, sf_code);

        if (DsAudit.Tables[0].Rows.Count > 0 || sf_type == "1")
        {

            if (dsSalesForce.Tables[0].Rows.Count > 0)
            {
                for (int i = dsSalesForce.Tables[0].Rows.Count - 1; i >= 0; i--)
                {
                    DataRow dr = dsSalesForce.Tables[0].Rows[i];
                    if (dr["sf_code"].ToString() == "admin")
                        dr.Delete();
                }

                dsSalesForce.AcceptChanges();
                ddlFieldForce.DataTextField = "sf_name";
                ddlFieldForce.DataValueField = "sf_code";
                ddlFieldForce.DataSource = dsSalesForce;
                ddlFieldForce.DataBind();
                ddlFieldForce.Items.Insert(0, new ListItem("--Select--", ""));

            }
        }
        else
        {
            // Fetch Managers Audit Team
            DataSet dsmgrsf = new DataSet();
            DataSet dsTP = new DataSet();
            DataTable dt = sf.getAuditManagerTeam(div_code, sf_code, 0);
            dsmgrsf.Tables.Add(dt);
            dsTP = dsmgrsf;

            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsTP;
            ddlFieldForce.DataBind();
            ddlFieldForce.Items.Insert(0, new ListItem("--Select--", ""));
            //ddlSF.DataTextField = "Des_Color";
            //ddlSF.DataValueField = "sf_code";
            //ddlSF.DataSource = dsTP;
            //ddlSF.DataBind();
        }
    }
    #endregion


    #region FillDate
    private void FillDate()
    {
        int Date_Exist = 0;
        ListedDR LstDoc = new ListedDR();
        DataSet dsDoc = LstDoc.get_Date_Samp_inp_req(ddlFieldForce.SelectedValue.ToString(), div_code, ddlMonth.SelectedValue.ToString(), ddlYear.SelectedValue.ToString(), ddlMode.SelectedValue.ToString());

        if (dsDoc.Tables[0].Rows.Count > 0)
        {
            Date_Exist = Convert.ToInt32(dsDoc.Tables[0].Rows[0]["Trans_day"].ToString());
        }
        ddlDay.Items.Clear();
        ListItem lt = new ListItem();
        //lt.Text = "DD";
        //lt.Value = "0";
        //ddlDay.Items.Add(lt);
        int days = DateTime.DaysInMonth(Convert.ToInt32(ddlYear.SelectedItem.ToString()), Convert.ToInt32(ddlMonth.SelectedValue.ToString()));
        string Month_nw = string.Empty;

        int Month = Convert.ToInt32(ddlMonth.SelectedValue.ToString());
        if (Month >= 10)
        {
            Month_nw = Month.ToString();
        }
        else
        {
            Month_nw = "0" + (Month.ToString());
        }

        for (int i = 1; i <= days; i++)
        {
            lt = new ListItem();
            if (i >= 10)
            {
                lt.Text = ((i.ToString()) + '/' + (Month_nw) + '/' + (ddlYear.SelectedValue.ToString()));
            }
            else
            {
                lt.Text = ((("0") + (i.ToString())) + '/' + (Month_nw) + '/' + (ddlYear.SelectedValue.ToString()));
            }
            lt.Value = i.ToString();
            ddlDay.Items.Add(lt);
            if (Date_Exist != 0)
            {
                if (Date_Exist == i)
                {
                    ddlDay.Items[i - 1].Attributes.Add("style", "background-color:" + "#BCB922");
                }
                else
                {
                    ddlDay.Items[i - 1].Attributes["disabled"] = "Enabled";
                }
            }
            //else
            //{
            //    if (i > 10)
            //    {
            //        ddlDay.Items[i - 1].Attributes["disabled"] = "Enabled";
            //        //ddlDay.Items.FindByValue("").Enabled = false;
            //        //ddlDay.ToolTip = "Click here";
            //        //ddlDay.Attributes.Add("style", "cursor:pointer");
            //    }
            //    else
            //    {
            //        //ddlDay.Items[i - 1].Attributes["disabled"] = "disabled";
            //    }
            //}
        }
        //ddlDay.Items.FindByValue(DateTime.Now.Day.ToString()).Selected = true;
    }
    #endregion

    #region SelectMonth
    protected void ddlMonth_SelectedIndexChanged(object sender, EventArgs e)
    {
        FillDate();

        Grd_Samp_inp.Visible = false;
    }
    #endregion


    #region FillReq
    private void FillDoc()
    {
        ListedDR LstDoc = new ListedDR();
        try
        {
            DataSet dsDoc = null;
            if (ddlMode.SelectedValue.ToString() == "S")
            {
                dsDoc = LstDoc.get_Product_Samp_inp_req(ddlFieldForce.SelectedValue.ToString(), div_code, ddlMonth.SelectedValue.ToString(), ddlYear.SelectedValue.ToString(), ddlDay.SelectedItem.ToString());
            }
            else if (ddlMode.SelectedValue.ToString() == "I")
            {
                dsDoc = LstDoc.get_Gift_Samp_inp_req(ddlFieldForce.SelectedValue.ToString(), div_code, ddlMonth.SelectedValue.ToString(), ddlYear.SelectedValue.ToString(), ddlDay.SelectedItem.ToString());
            }

            if (dsDoc.Tables[0].Rows.Count > 0)
            {
                //btnSubmit.Visible = true;
                btnClear.Visible = false;
                btnSave.Visible = true;
                Grd_Samp_inp.Visible = true;

                lblQty_Tot.Visible = true;
                TxtQty_Tot.Visible = true;

                Grd_Samp_inp.DataSource = dsDoc;
                Grd_Samp_inp.DataBind();

                if (dsDoc.Tables[1].Rows.Count > 0)
                {
                    TxtQty_Tot.Text = dsDoc.Tables[1].Rows[0]["Request_Qty"].ToString();
                }
                else
                {
                    TxtQty_Tot.Text = "0";
                }
            }
            else
            {
                //btnSubmit.Visible = false;
                btnClear.Visible = false;
                btnSave.Visible = false;
                lblQty_Tot.Visible = false;
                TxtQty_Tot.Visible = false;

                Grd_Samp_inp.DataSource = null;
                Grd_Samp_inp.DataBind();
                Grd_Samp_inp.Visible = true;
            }
        }
        catch (Exception ex)
        {

        }
    }
    #endregion


    #region FillReport
    private void FillReport()
    {
        try
        {
            DataSet dsDoc = null;
            int Date_Exist = 0;
            ListedDR LstDoc = new ListedDR();
            dsDoc = LstDoc.get_Date_Samp_inp_Relese(ddlFieldForce.SelectedValue.ToString(), div_code, ddlMonth.SelectedValue.ToString(), ddlYear.SelectedValue.ToString(), ddlMode.SelectedValue.ToString());
            if (dsDoc.Tables[0].Rows.Count > 0)
            {
                Date_Exist = Convert.ToInt32(dsDoc.Tables[0].Rows[0]["Trans_day"].ToString());
            }
            else
            {
                Date_Exist = 0;
            }
            if (Date_Exist == 0)
            {
                DataSet dsDoc_Ext = LstDoc.get_Date_Samp_inp_req(ddlFieldForce.SelectedValue.ToString(), div_code, ddlMonth.SelectedValue.ToString(), ddlYear.SelectedValue.ToString(), ddlMode.SelectedValue.ToString());
                if (dsDoc_Ext.Tables[0].Rows.Count > 0)
                {
                    Date_Exist = 32;  //Already Exit
                }
            }
            if (Date_Exist == 0)
            {
                if (Convert.ToInt32(ddlMonth.SelectedValue.ToString()) > Convert.ToInt32(System.DateTime.Now.Month.ToString()))
                {
                    FillDoc();
                    //ddlMonth.Enabled = false;
                    //ddlYear.Enabled = false;
                    //ddlDay.Enabled = false;
                    //ddlFieldForce.Enabled = false;
                    //ddlMode.Enabled = false;
                    lblHeadLock.Visible = false;
                }
                else if (Convert.ToInt32(System.DateTime.Now.Day.ToString()) <= 10)
                {
                    FillDoc();
                    //ddlMonth.Enabled = false;
                    //ddlYear.Enabled = false;
                    //ddlDay.Enabled = false;
                    //ddlFieldForce.Enabled = false;
                    //ddlMode.Enabled = false;
                    lblHeadLock.Visible = false;
                }
                else
                {
                    lblHeadLock.Visible = true;
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Sample/Input Request Locked... Please Contact Admin');</script>");
                }
            }
            else if (Date_Exist == 32)
            {
                FillDoc();
                //ddlMonth.Enabled = false;
                //ddlYear.Enabled = false;
                //ddlDay.Enabled = false;
                //ddlFieldForce.Enabled = false;
                //ddlMode.Enabled = false;
                lblHeadLock.Visible = false;

                //btnSubmit.Visible = false;
                btnSave.Visible = false;
                btnClear.Visible = false;
                Grd_Samp_inp.Enabled = false;
            }
            else
            {
                //if (Convert.ToInt32(System.DateTime.Now.Day.ToString()) <= Date_Exist && Convert.ToInt32(System.DateTime.Now.Day.ToString()) == Convert.ToInt32(ddlMonth.SelectedValue.ToString()))

                if (Convert.ToInt32(System.DateTime.Now.Day.ToString()) <= Date_Exist)
                {
                    FillDoc();
                    //ddlMonth.Enabled = false;
                    //ddlYear.Enabled = false;
                    //ddlDay.Enabled = false;
                    //ddlFieldForce.Enabled = false;
                    //ddlMode.Enabled = false;
                    lblHeadLock.Visible = false;
                }
                else
                {
                    lblHeadLock.Visible = true;
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Sample/Input Request Locked... Please Contact Admin');</script>");
                }
            }
        }
        catch (Exception ex)
        {

        }
    }
    #endregion


    #region BtnSave
    protected void btnSave_Click(object sender, EventArgs e)
    {
        try
        {
            string MR_Code = string.Empty;
            string MR_Name = string.Empty;
            int flag = 0;

            Label lblProd_Code;
            Label lblProd_Name;
            Label lblPack;
            Label lblSl_No;
            TextBox txtRate;
            TextBox txtReason;

            MR_Code = ddlFieldForce.SelectedValue.ToString();
            MR_Name = ddlFieldForce.SelectedItem.ToString();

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
                    DataSet dsleave = new DataSet();
                    SqlConnection con1 = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);

                    string Ex_SNo_Hd = string.Empty;
                    DataSet ds_ExTrns_No_Hd = new DataSet();
                    command.CommandText = " select Trans_SlNo from trans_sample_input_request_head where Division_Code='" + div_code + "' and Sf_Code='" + MR_Code + "' and Trans_Month='" + Convert.ToInt32(ddlMonth.SelectedValue.ToString()) + "' and Trans_Year='" + Convert.ToInt32(ddlYear.SelectedItem.ToString()) + "'  and convert(char(11),Trans_Date,103)='" + (ddlDay.SelectedItem.ToString()) + "' and Mode='" + ddlMode.SelectedValue + "'";
                    SqlDataAdapter daExTrans = new SqlDataAdapter(command);
                    daExTrans.Fill(ds_ExTrns_No_Hd);
                    if (ds_ExTrns_No_Hd.Tables[0].Rows.Count > 0)
                    {
                        Ex_SNo_Hd = ds_ExTrns_No_Hd.Tables[0].Rows[0]["Trans_SlNo"].ToString();
                    }
                    string days = ddlDay.SelectedItem.ToString();

                    string Day_Date = (Convert.ToDateTime(ddlDay.SelectedItem.ToString())).Month.ToString() + "-" + (Convert.ToDateTime(ddlDay.SelectedItem.ToString())).Day + "-" + (Convert.ToDateTime(ddlDay.SelectedItem.ToString())).Year;
                    if (Ex_SNo_Hd == "")
                    {
                        command.CommandText =
                              "insert into trans_sample_input_request_head  values((select (isnull((max(cast((Trans_SlNo)as int))),0))+1  from trans_sample_input_request_head),'" + MR_Code + "','" + MR_Name + "',  '" + Convert.ToInt32(ddlMonth.SelectedValue.ToString()) + "', " +
                          " '" + Convert.ToInt32(ddlYear.SelectedItem.ToString()) + "','" + Day_Date + "', '" + div_code + "',getdate(),'" + (ddlMode.SelectedValue.ToString()) + "','" + flag + "',getdate())";
                        command.ExecuteNonQuery();
                    }
                    else
                    {
                        command.CommandText =
                             "Update trans_sample_input_request_head set Updated_Date=getdate() where Trans_SlNo='" + Ex_SNo_Hd + "' and sf_code='" + MR_Code + "' and Division_Code='" + div_code + "'";
                        command.ExecuteNonQuery();
                    }

                    string Spent_value = string.Empty;
                    foreach (GridViewRow gridrow in Grd_Samp_inp.Rows)
                    {
                        #region Variables
                        lblProd_Code = (Label)gridrow.FindControl("lblProd_Code");
                        lblProd_Name = (Label)gridrow.FindControl("lblProd_Name");
                        lblPack = (Label)gridrow.FindControl("lblPack");
                        lblSl_No = (Label)gridrow.FindControl("lblSl_No");
                        txtRate = (TextBox)gridrow.FindControl("txtRate");
                        txtReason = (TextBox)gridrow.FindControl("txtReason");

                        string Bus_value = string.Empty;

                        if (txtRate.Text == "")
                        {
                            Bus_value = "0";
                        }
                        else
                        {
                            Bus_value = txtRate.Text;
                        }

                        #endregion
                        if (lblProd_Code.Text != "")
                        {
                            string Ex_SNo_Dtl = string.Empty;
                            DataSet ds_ExTrns_No_Dtl = new DataSet();
                            command.CommandText = " select distinct Trans_SlNo from trans_sample_input_request_Detail where cast((Trans_SlNo)as varchar(20))='" + Ex_SNo_Hd + "' and Division_Code='" + div_code + "' ";
                            SqlDataAdapter daExTrans_Dtl = new SqlDataAdapter(command);
                            daExTrans_Dtl.Fill(ds_ExTrns_No_Dtl);
                            if (ds_ExTrns_No_Dtl.Tables[0].Rows.Count > 0)
                            {
                                Ex_SNo_Dtl = ds_ExTrns_No_Dtl.Tables[0].Rows[0]["Trans_SlNo"].ToString();
                            }
                            if (Ex_SNo_Dtl == "")
                            {
                                command.CommandText =
                              "insert into trans_sample_input_request_Detail values((select Trans_SlNo from trans_sample_input_request_head where Division_Code='" + div_code + "' and Sf_Code='" + MR_Code + "' and Trans_Month='" + Convert.ToInt32(ddlMonth.SelectedValue.ToString()) + "' and Trans_Year='" + Convert.ToInt32(ddlYear.SelectedItem.ToString()) + "'  and Trans_Date='" + Day_Date + "' and Mode='" + ddlMode.SelectedValue + "'), " +
                              " '" + lblProd_Code.Text + "',  '" + lblProd_Name.Text + "',  '" + Convert.ToSingle(Bus_value) + "',  '" + txtReason.Text + "',  '" + div_code + "')";
                                command.ExecuteNonQuery();
                            }
                            else
                            {
                                command.CommandText =
                            "Update trans_sample_input_request_Detail set Request_Qty='" + Convert.ToSingle(Bus_value) + "' , Remarks='" + txtReason.Text + "' where Trans_SlNo='" + Ex_SNo_Hd + "' and Sample_Input_Code='" + Convert.ToInt32(lblProd_Code.Text) + "' and Division_Code='" + div_code + "' ";
                                command.ExecuteNonQuery();
                            }
                        }
                    }
                    transaction.Commit();
                    connection.Close();

                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Sample/Input Request Entry Updated Successfully');window.location ='" + Request.Url.AbsoluteUri + "';</script>");

                    ddlMonth.Enabled = true;
                    ddlYear.Enabled = true;
                    ddlFieldForce.Enabled = true;
                    ddlMode.Enabled = true;
                }
                catch (Exception ex)
                {
                    Console.WriteLine("Commit Exception Type: {0}", ex.GetType());
                    Console.WriteLine("  Message: {0}", ex.Message);

                    // Attempt to roll back the transaction.
                    try
                    {
                        transaction.Rollback();
                    }
                    catch (Exception ex2)
                    {
                        Console.WriteLine("Rollback Exception Type: {0}", ex2.GetType());
                        Console.WriteLine("  Message: {0}", ex2.Message);
                    }
                }
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Error Exists!');</script>");
            }
        }
        catch (Exception ex2)
        {

        }
    }
    #endregion


    #region Grd_Samp_inp
    protected void Grd_Samp_inp_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.Header)
        {
            e.Row.Cells[0].Style.Add("background-color", "#0097AC");
            e.Row.Cells[1].Style.Add("background-color", "#0097AC");
            e.Row.Cells[2].Style.Add("background-color", "#0097AC");
            e.Row.Cells[3].Style.Add("background-color", "#0097AC");
            e.Row.Cells[4].Style.Add("background-color", "#0097AC");
            e.Row.Cells[5].Style.Add("background-color", "#0097AC");
            e.Row.Cells[6].Style.Add("background-color", "#0097AC");

            if (ddlMode.SelectedValue == "S")
            {
                e.Row.Cells[3].Text = "Product Name";
            }
            else if (ddlMode.SelectedValue == "I")
            {
                e.Row.Cells[3].Text = "Input Name";
                e.Row.Cells[4].Visible = false;
            }
        }
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            int iInx = e.Row.RowIndex;

            if (ddlMode.SelectedValue == "I")
            {
                e.Row.Cells[4].Visible = false;
            }
        }
    }
    #endregion

    #region btnClear_Click
    protected void btnClear_Click(object sender, EventArgs e)
    {
        Response.Redirect(Request.Url.AbsoluteUri);

        ddlMonth.Enabled = true;
        ddlYear.Enabled = true;
        ddlFieldForce.Enabled = true;
        ddlMode.Enabled = true;
        btnClear.Visible = false;
    }
    #endregion


    #region btnback_Click
    protected void btnback_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/MasterFiles/Dashboard_Menu.aspx?sfcode=" + sf_code + "&cMnth=" + DateTime.Now.Month.ToString().Trim() + "&cYr=" + DateTime.Now.Year.ToString().Trim() + "&div_code=" + div_code + "&sf_type=" + sf_type + "");
    }
    #endregion

    #region btnGo_Click
    protected void btnGo_Click(object sender, EventArgs e)
    {
        if (ddlFieldForce.SelectedValue != "0"
            && ddlMode.SelectedValue != ""
            && ddlMonth.SelectedValue != "0"
            )
        {
            Grd_Samp_inp.Enabled = true;
            FillReport();
        }
    }
    #endregion
}