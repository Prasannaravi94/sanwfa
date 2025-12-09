using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Bus_EReport;
using System.Data;
using System.Web.UI.HtmlControls;
using System.Web.Services;
using System.Globalization;
using DBase_EReport;
using System.Data.SqlClient;
using System.Collections;
using DBase_EReport;
//visit_details_Chmst_ProductWise_Sale
//GetDcrDetailView_MGR_New
//GetDcrDetailView_New


//Created by Preethi
public partial class MasterFiles_ActivityReports_Sample_Input_Request : System.Web.UI.Page
{
    string sfCode = string.Empty;
    DCRBusinessEntry objDCRBusiness = new DCRBusinessEntry();

    Territory objTerritory = new Territory();
    DataSet dsDoc = null;
    DataSet dsTrans_Bus = null;
    ListedDR lstDR = new ListedDR();
    DataSet dsTP = null;
    DataSet dsTerritory = null;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    string div_code = string.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
        sfCode = Session["sf_code"].ToString();
        if (Session["sf_code"] != null && Session["sf_code"].ToString() != "")
        {
            sfCode = Session["sf_code"].ToString();
        }
        if (!Page.IsPostBack)
        {
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            if (Session["sf_type"].ToString() == "1")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MR_Menu c1 =
               (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;

                FillMRManagers();
            }
            else if (Session["sf_type"].ToString() == "2")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MGR_Menu c1 =
               (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
                FillManagers();
            }

            else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                div_code = Session["div_code"].ToString();
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                UserControl_MenuUserControl c1 =
               (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
            }
            FillYear();
            FillDate();
        }
        else
        {
            if (Session["sf_type"].ToString() == "1")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MR_Menu c1 =
               (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
            }
            else if (Session["sf_type"].ToString() == "2")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MGR_Menu c1 =
               (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
            }
            else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                div_code = Session["div_code"].ToString();
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                UserControl_MenuUserControl c1 =
               (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
            }
        }
    }

    private void FillYear()
    {

        TourPlan tp = new TourPlan();
        DataSet dsTP = new DataSet();
        dsTP = tp.Get_TP_Edit_Year(div_code);
        if (dsTP.Tables[0].Rows.Count > 0)
        {
            for (int k = Convert.ToInt16(dsTP.Tables[0].Rows[0]["Year"]); k <= DateTime.Now.Year + 1; k++)
            {
                ddlYear.Items.Add(k.ToString());
                ddlYear.SelectedValue = DateTime.Now.Year.ToString();
            }
        }
        ddlMonth.SelectedValue = DateTime.Now.Month.ToString();
        ddlMonth.Enabled = false;
    }

    private void FillDate()
    {
        int Date_Exist = 0;
        ListedDR LstDoc = new ListedDR();
        dsDoc = LstDoc.get_Date_Samp_inp_req(sfCode, div_code, ddlMonth.SelectedValue.ToString(), ddlYear.SelectedValue.ToString(), ddlMode.SelectedValue.ToString());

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

    private void FillMRManagers()
    {
        SalesForce sf = new SalesForce();
        DataSet dsSalesForce = sf.SalesForceListMgrGet(div_code, sfCode);
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();
        }
    }

    private void FillManagers()
    {
        string strQry = string.Empty;
        DataSet dsSalesForce = null;

        DB_EReporting db_ER = new DB_EReporting();
        strQry = "Select Sf_Name,Sf_Code from mas_salesforce where sf_code='" + sfCode + "'";
        dsSalesForce = db_ER.Exec_DataSet(strQry);

        //SalesForce sf = new SalesForce();
        //DataSet dsSalesForce = sf.SalesForceListMgrGet(div_code, sfCode);
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();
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

    protected void ddlMonth_SelectedIndexChanged(object sender, EventArgs e)
    {
        FillDate();
    }

    private void FillDoc()
    {
        ListedDR LstDoc = new ListedDR();
        try
        {
            if (ddlMode.SelectedValue.ToString() == "S")
            {
                dsDoc = LstDoc.get_Product_Samp_inp_req(sfCode, div_code, ddlMonth.SelectedValue.ToString(), ddlYear.SelectedValue.ToString(), ddlDay.SelectedItem.ToString());
            }
            else if (ddlMode.SelectedValue.ToString() == "I")
            {
                dsDoc = LstDoc.get_Gift_Samp_inp_req(sfCode, div_code, ddlMonth.SelectedValue.ToString(), ddlYear.SelectedValue.ToString(), ddlDay.SelectedItem.ToString());
            }

            if (dsDoc.Tables[0].Rows.Count > 0)
            {
                btnSubmit.Visible = true;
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
                btnSubmit.Visible = false;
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

    protected void btnGo_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        try
        {
            int Date_Exist = 0;
            ListedDR LstDoc = new ListedDR();
            dsDoc = LstDoc.get_Date_Samp_inp_Relese(sfCode, div_code, ddlMonth.SelectedValue.ToString(), ddlYear.SelectedValue.ToString(), ddlMode.SelectedValue.ToString());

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
                DataSet dsDoc_Ext = LstDoc.get_Date_Samp_inp_req(sfCode, div_code, ddlMonth.SelectedValue.ToString(), ddlYear.SelectedValue.ToString(), ddlMode.SelectedValue.ToString());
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
                    ddlMonth.Enabled = false;
                    ddlYear.Enabled = false;
                    ddlDay.Enabled = false;
                    ddlFieldForce.Enabled = false;
                    ddlMode.Enabled = false;
                    lblHeadLock.Visible = false;
                }
                else if (Convert.ToInt32(System.DateTime.Now.Day.ToString()) <= 20)
                {
                    FillDoc();
                    ddlMonth.Enabled = false;
                    ddlYear.Enabled = false;
                    ddlDay.Enabled = false;
                    ddlFieldForce.Enabled = false;
                    ddlMode.Enabled = false;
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
                ddlMonth.Enabled = false;
                ddlYear.Enabled = false;
                ddlDay.Enabled = false;
                ddlFieldForce.Enabled = false;
                ddlMode.Enabled = false;
                lblHeadLock.Visible = false;

                btnSubmit.Visible = false;
                btnSave.Visible = false;

                Grd_Samp_inp.Enabled = false;
            }
            else
            {
                //if (Convert.ToInt32(System.DateTime.Now.Day.ToString()) <= Date_Exist && Convert.ToInt32(System.DateTime.Now.Day.ToString()) == Convert.ToInt32(ddlMonth.SelectedValue.ToString()))

                if (Convert.ToInt32(System.DateTime.Now.Day.ToString()) <= Date_Exist)
                {
                    FillDoc();
                    ddlMonth.Enabled = false;
                    ddlYear.Enabled = false;
                    ddlDay.Enabled = false;
                    ddlFieldForce.Enabled = false;
                    ddlMode.Enabled = false;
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

    protected void btnSave_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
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

    protected void Grd_Samp_inp_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.Header)
        {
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

    protected void btnClear_Click(object sender, EventArgs e)
    {
        Response.Redirect(Request.Url.AbsoluteUri);

        ddlMonth.Enabled = true;
        ddlYear.Enabled = true;
        ddlFieldForce.Enabled = true;
        ddlMode.Enabled = true;
    }

    //private void FillColor()
    //{
    //    int j = 0;
    //    foreach (ListItem ColorItems in ddlSF.Items)
    //    {
    //        string bcolor = "#" + ColorItems.Text;
    //        ddlFieldForce.Items[j].Attributes.Add("style", "background-color:" + bcolor);
    //        j = j + 1;
    //    }
    //}



    protected void txtRate_TextChanged(object sender, EventArgs e)
    {

    }
}