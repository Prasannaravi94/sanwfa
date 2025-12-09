using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Drawing.Imaging;
using System.Globalization;
using System.Text.RegularExpressions;
using System.Configuration;
public partial class MasterFiles_Options_SetupScreen : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsAutoMail = null;
    DataSet dsAutoMailDB = null;
    DataSet dsAutoMailgv = null;
    string div_code = string.Empty;
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        Page.Header.DataBind();

        div_code = Session["div_code"].ToString();
        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;

            FillgvAutoMail();
            FillMonth();
        }
    }

    public void FillgvAutoMail()
    {
        AdminSetup dv = new AdminSetup();
        dsAutoMail = null;
        dsAutoMail = dv.getEmptyAutoMail();        

        if (dsAutoMail.Tables[0].Rows.Count > 0)
        {
            gvAutoMail.DataSource = dsAutoMail;
            gvAutoMail.DataBind();
        }

        Label lblRptName1 = (Label)gvAutoMail.Rows[0].FindControl("lblRptName");
        lblRptName1.Text = "Coverage Analysis";
       

        #region Variable
        Label lblRptName;
        //DropDownList ddlRqMnthFrom;
        //DropDownList ddlRqMnthTo;
        TextBox txtRqFrom;
        TextBox txtRqTo;
        TextBox txtRqDate;
        RadioButtonList rblPeriod;
        TextBox txtSubject;
        TextBox txtContent;
        TextBox txthdnContent;
        TextBox txtEMail;
        CheckBox chkSelect;
        #endregion

        foreach (GridViewRow row in gvAutoMail.Rows)
        {
            lblRptName = (Label)row.FindControl("lblRptName");
            //ddlRqMnthFrom = (DropDownList)row.FindControl("ddlRqMnthFrom");
            //ddlRqMnthTo = (DropDownList)row.FindControl("ddlRqMnthTo");
            txtRqFrom = (TextBox)row.FindControl("txtRqFrom");
            txtRqTo = (TextBox)row.FindControl("txtRqTo");
            txtRqDate = (TextBox)row.FindControl("txtRqDate");
            rblPeriod = (RadioButtonList)row.FindControl("rblPeriod");
            txtSubject = (TextBox)row.FindControl("txtSubject");
            txtContent = (TextBox)row.FindControl("txtContent");
            txthdnContent = (TextBox)row.FindControl("txthdnContent");
            txtEMail = (TextBox)row.FindControl("txtEMail");
            chkSelect = (CheckBox)row.FindControl("chkSelect");

            dsAutoMailgv = dv.AutoMail_RecordExist(lblRptName.Text.Trim(), div_code);

            if (dsAutoMailgv.Tables[0].Rows.Count > 0)
            {
                //ddlRqMnthFrom.Enabled = true;
                //ddlRqMnthTo.Enabled = true;
                txtRqFrom.Enabled = true;
                if (lblRptName.Text == "Coverage Analysis")
                {
                    txtRqTo.Enabled = false;
                }
                else
                {
                    txtRqTo.Enabled = true;
                }
                txtRqDate.Enabled = true;
                txtEMail.Enabled = true;

                //ddlRqMnthFrom.SelectedValue = dsAutoMailgv.Tables[0].Rows[0]["Rqd_Mnth_Frm"].ToString().Trim();
                //ddlRqMnthTo.SelectedValue = dsAutoMailgv.Tables[0].Rows[0]["Rqd_Mnth_To"].ToString().Trim();
                txtRqFrom.Text = dsAutoMailgv.Tables[0].Rows[0]["Rqd_Year_Frm"].ToString().Trim() + "-" + dsAutoMailgv.Tables[0].Rows[0]["Rqd_Mnth_Frm"].ToString().Trim();
                txtRqTo.Text = dsAutoMailgv.Tables[0].Rows[0]["Rqd_Year_To"].ToString().Trim() + "-" + dsAutoMailgv.Tables[0].Rows[0]["Rqd_Mnth_To"].ToString().Trim();
                txtRqDate.Text = string.Format("{0:yyyy-MM-dd}", dsAutoMailgv.Tables[0].Rows[0]["Job_Date"]);
                rblPeriod.SelectedValue = dsAutoMailgv.Tables[0].Rows[0]["Periodic_Flag"].ToString();
                txtSubject.Text = dsAutoMailgv.Tables[0].Rows[0]["Subject"].ToString();
                txthdnContent.Text = dsAutoMailgv.Tables[0].Rows[0]["Content"].ToString();
               // txtContent.Text = Regex.Replace(txthdnContent.Text, @"<[^>]*>|&nbsp", String.Empty);
                txtEMail.Text = dsAutoMailgv.Tables[0].Rows[0]["MailTo"].ToString();
                string chk = dsAutoMailgv.Tables[0].Rows[0]["Active_Flag"].ToString();

                if (chk == "True")
                {
                    chkSelect.Checked = true;
                }
                else
                {
                    chkSelect.Checked = false;
                }
            }
        }
    }

    public void FillMonth()
    {

    }

    protected void gvAutoMail_DataBound(object sender, EventArgs e)
    {
        if (gvAutoMail.Rows.Count > 0)
        {
            gvAutoMail.HeaderRow.TableSection = TableRowSection.TableHeader;
        }
    }

    //protected void chkSelect_CheckedChanged(object sender, EventArgs e)
    //{
    //    CheckBox chkSelect = (CheckBox)sender;
    //    GridViewRow row = (GridViewRow)chkSelect.NamingContainer;

    //    DropDownList ddlRqMnthFrom = (DropDownList)row.FindControl("ddlRqMnthFrom");
    //    DropDownList ddlRqMnthTo = (DropDownList)row.FindControl("ddlRqMnthTo");
    //    TextBox txtRqDate = (TextBox)row.FindControl("txtRqDate");
    //    TextBox txtSubject = (TextBox)row.FindControl("txtSubject");
    //    TextBox txtContent = (TextBox)row.FindControl("txtContent");
    //    TextBox txtEMail = (TextBox)row.FindControl("txtEMail");

    //    if (chkSelect.Checked == false)
    //    {
    //        ddlRqMnthFrom.SelectedValue = "0";
    //        ddlRqMnthTo.SelectedValue = "0";
    //        txtRqDate.Text = string.Empty;
    //        txtSubject.Text = string.Empty;
    //        txtContent.Text = string.Empty;
    //        txtEMail.Text = string.Empty;
    //    }
    //}

    protected void txtRqFrom_TextChanged(object sender, EventArgs e)
    {
        TextBox txtRqFrom = (TextBox)sender;
        GridViewRow row = (GridViewRow)txtRqFrom.NamingContainer;
        Label lblRptName = (Label)row.FindControl("lblRptName");
        TextBox txtRqTo = (TextBox)row.FindControl("txtRqTo");
        TextBox txtRqDate = (TextBox)row.FindControl("txtRqDate");
        RadioButtonList rblPeriod = (RadioButtonList)row.FindControl("rblPeriod");
        TextBox txtSubject = (TextBox)row.FindControl("txtSubject");
        TextBox txtContent = (TextBox)row.FindControl("txtContent");
        TextBox txthdnContent = (TextBox)row.FindControl("txthdnContent");
        TextBox txtEMail = (TextBox)row.FindControl("txtEMail");

        if (lblRptName.Text == "Coverage Analysis")
        {
            if (txtRqFrom.Text != string.Empty)
            {
                txtRqTo.Enabled = false;
                txtRqTo.Text = txtRqFrom.Text;
                txtRqTo_TextChanged(sender, e);

                txtSubject.Text = string.Empty;
                txtContent.Text = string.Empty;
                txthdnContent.Text = string.Empty;
		txtSubject.Text = lblRptName.Text.Trim() + " as on date for the month of " + txtRqFrom.Text ;
                //txtSubject.Text = lblRptName.Text.Trim() + " for month(s) " + txtRqFrom.Text + " to " + txtRqTo.Text;
                txthdnContent.Text = "<p>Dear Sir/Madam,</p> " +
                                    "<p>&nbsp;</p> " +
                                    "<p>Herewith we have attached " + txtSubject.Text + ".</p> " +
                                    "<p>&nbsp;</p> " +
                                    "<p>Regards,</p> " +
                                    "<p>Saneforce Support</p>";
                txtContent.Enabled = true;
                //txtContent.Text = Regex.Replace(txthdnContent.Text, @"<[^>]*>|&nbsp", String.Empty);
            }
            else
            {
                txtRqTo.Text = string.Empty;
                txtRqDate.Text = string.Empty;
                rblPeriod.SelectedValue = "0";
                txtSubject.Text = string.Empty;
                txtContent.Text = string.Empty;
                txtEMail.Text = string.Empty;

                txtRqTo.Enabled = false;
                txtRqDate.Enabled = false;
                rblPeriod.Enabled = false;
                txtSubject.Enabled = false;
                txtContent.Enabled = false;
                txtEMail.Enabled = false;
            }
        }
        else
        {
            if (txtRqFrom.Text != string.Empty)
            {
                txtRqTo.Enabled = true;
                txtRqTo.Text = string.Empty;
                txtSubject.Text = string.Empty;
                txtContent.Text = string.Empty;
                txthdnContent.Text = string.Empty;
                txtSubject.Text = lblRptName.Text.Trim() + " for month(s) " + txtRqFrom.Text + " to " + txtRqTo.Text;
                txthdnContent.Text = "<p>Dear Sir/Madam,</p> " +
                                    "<p>&nbsp;</p> " +
                                    "<p>Herewith we have attached " + txtSubject.Text + ".</p> " +
                                    "<p>&nbsp;</p> " +
                                    "<p>Regards,</p> " +
                                    "<p>Saneforce Support</p>";
               // txtContent.Text = Regex.Replace(txthdnContent.Text, @"<[^>]*>|&nbsp", String.Empty);
                txtContent.Enabled = true;
            }
            else
            {
                txtRqTo.Text = string.Empty;
                txtRqDate.Text = string.Empty;
                rblPeriod.SelectedValue = "0";
                txtSubject.Text = string.Empty;
                txtContent.Text = string.Empty;
                txtEMail.Text = string.Empty;

                txtRqTo.Enabled = false;
                txtRqDate.Enabled = false;
                rblPeriod.Enabled = false;
                txtSubject.Enabled = false;
                txtContent.Enabled = false;
                txtEMail.Enabled = false;
            }
        }
    }

    protected void txtRqTo_TextChanged(object sender, EventArgs e)
    {
        TextBox txtRqTo = (TextBox)sender;
        GridViewRow row = (GridViewRow)txtRqTo.NamingContainer;
        Label lblRptName = (Label)row.FindControl("lblRptName");
        TextBox txtRqFrom = (TextBox)row.FindControl("txtRqFrom");
        TextBox txtRqDate = (TextBox)row.FindControl("txtRqDate");
        RadioButtonList rblPeriod = (RadioButtonList)row.FindControl("rblPeriod");
        TextBox txtSubject = (TextBox)row.FindControl("txtSubject");
        TextBox txtContent = (TextBox)row.FindControl("txtContent");
        TextBox txthdnContent = (TextBox)row.FindControl("txthdnContent");
        TextBox txtEMail = (TextBox)row.FindControl("txtEMail");

        DateTime date1 = new DateTime(Convert.ToInt32(txtRqFrom.Text.Substring(0, 4).Trim()), Convert.ToInt32(txtRqFrom.Text.Substring(5, 2).Trim()), 1, 0, 0, 0);
        DateTime date2 = new DateTime(Convert.ToInt32(txtRqTo.Text.Substring(0, 4).Trim()), Convert.ToInt32(txtRqTo.Text.Substring(5, 2).Trim()), 1, 0, 0, 0);
        int result = DateTime.Compare(date1, date2);

        if (result > 0)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "alert", "$(document).ready(function() { alert('To month must be greater than From month'); });", true);
            txtRqTo.Text = string.Empty;
            txtRqDate.Text = string.Empty;
            rblPeriod.SelectedValue = "0";
            txtSubject.Text = string.Empty;
            txtContent.Text = string.Empty;
            txtEMail.Text = string.Empty;

            txtRqDate.Enabled = false;
            rblPeriod.Enabled = false;
            txtSubject.Enabled = false;
            txtContent.Enabled = false;
            txtEMail.Enabled = false;
            return;
        }
        else
        {
            if (txtRqTo.Text != string.Empty)
            {
                txtRqDate.Enabled = true;
                txtSubject.Text = string.Empty;
                txtContent.Text = string.Empty;
                txthdnContent.Text = string.Empty;
                txtSubject.Text = lblRptName.Text.Trim() + " for month(s) " + txtRqFrom.Text + " to " + txtRqTo.Text;
                txthdnContent.Text = "<p>Dear Sir/Madam,</p> " +
                                    "<p>&nbsp;</p> " +
                                    "<p>Herewith we have attached " + txtSubject.Text + ".</p> " +
                                    "<p>&nbsp;</p> " +
                                    "<p>Regards,</p> " +
                                    "<p>Saneforce Support</p>";
                // txtContent.Text = Regex.Replace(txthdnContent.Text, @"<[^>]*>|&nbsp", String.Empty);
                txtContent.Enabled = true;
            }
            else
            {
                txtRqDate.Text = string.Empty;
                rblPeriod.SelectedValue = "0";
                txtSubject.Text = string.Empty;
                txtContent.Text = string.Empty;
                txtEMail.Text = string.Empty;

                txtRqDate.Enabled = false;
                rblPeriod.Enabled = false;
                txtSubject.Enabled = false;
                txtContent.Enabled = false;
                txtEMail.Enabled = false;
            }
        }
    }

    //protected void ddlRqMnthFrom_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    DropDownList ddlRqMnthFrom = (DropDownList)sender;
    //    GridViewRow row = (GridViewRow)ddlRqMnthFrom.NamingContainer;
    //    Label lblRptName = (Label)row.FindControl("lblRptName");
    //    DropDownList ddlRqMnthTo = (DropDownList)row.FindControl("ddlRqMnthTo");
    //    TextBox txtRqDate = (TextBox)row.FindControl("txtRqDate");
    //    TextBox txtSubject = (TextBox)row.FindControl("txtSubject");
    //    TextBox txtContent = (TextBox)row.FindControl("txtContent");
    //    TextBox txthdnContent = (TextBox)row.FindControl("txthdnContent");
    //    TextBox txtEMail = (TextBox)row.FindControl("txtEMail");

    //    if (ddlRqMnthFrom.SelectedValue != "0")
    //    {
    //        ddlRqMnthTo.Enabled = true;
    //        ddlRqMnthTo.SelectedValue = "0";
    //        txtSubject.Text = string.Empty;
    //        txtContent.Text = string.Empty;
    //        txthdnContent.Text = string.Empty;
    //        txtSubject.Text = lblRptName.Text.Trim() + " for month(s) " + ddlRqMnthFrom.SelectedItem.Text.Substring(0, 3) + " " + DateTime.Now.Year + " to " + ddlRqMnthTo.SelectedItem.Text.Substring(0, 3) + " " + DateTime.Now.Year;
    //        txthdnContent.Text = "<p>Dear Sir/Madam,</p> " +
    //                            "<p>&nbsp;</p> " +
    //                            "<p>Herewith we have attached " + txtSubject.Text + ".</p> " +
    //                            "<p>&nbsp;</p> " +
    //                            "<p>Regards,</p> " +
    //                            "<p>Saneforce Support</p>";
    //        txtContent.Text = Regex.Replace(txthdnContent.Text, @"<[^>]*>|&nbsp;", String.Empty);
    //    }
    //    else
    //    {
    //        ddlRqMnthTo.SelectedValue = "0";
    //        txtRqDate.Text = string.Empty;
    //        txtSubject.Text = string.Empty;
    //        txtContent.Text = string.Empty;
    //        txtEMail.Text = string.Empty;

    //        ddlRqMnthTo.Enabled = false;
    //        txtRqDate.Enabled = false;
    //        txtSubject.Enabled = false;
    //        txtContent.Enabled = false;
    //        txtEMail.Enabled = false;
    //    }
    //}

    //protected void ddlRqMnthTo_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    DropDownList ddlRqMnthTo = (DropDownList)sender;
    //    GridViewRow row = (GridViewRow)ddlRqMnthTo.NamingContainer;
    //    Label lblRptName = (Label)row.FindControl("lblRptName");
    //    DropDownList ddlRqMnthFrom = (DropDownList)row.FindControl("ddlRqMnthFrom");
    //    TextBox txtRqDate = (TextBox)row.FindControl("txtRqDate");
    //    TextBox txtSubject = (TextBox)row.FindControl("txtSubject");
    //    TextBox txtContent = (TextBox)row.FindControl("txtContent");
    //    TextBox txthdnContent = (TextBox)row.FindControl("txthdnContent");
    //    TextBox txtEMail = (TextBox)row.FindControl("txtEMail");

    //    int frm = Convert.ToInt32(ddlRqMnthFrom.SelectedValue);
    //    int to = Convert.ToInt32(ddlRqMnthTo.SelectedValue);

    //    if (ddlRqMnthTo.SelectedValue != "0" && frm > to)
    //    {
    //        ScriptManager.RegisterStartupScript(this, GetType(), "alert", "$(document).ready(function() { alert('To month must be greater than From month'); });", true);
    //        ddlRqMnthTo.SelectedValue = "0";
    //        txtRqDate.Text = string.Empty;
    //        txtSubject.Text = string.Empty;
    //        txtContent.Text = string.Empty;
    //        txtEMail.Text = string.Empty;

    //        txtRqDate.Enabled = false;
    //        txtSubject.Enabled = false;
    //        txtContent.Enabled = false;
    //        txtEMail.Enabled = false;
    //        return;
    //    }
    //    else
    //    {
    //        if (ddlRqMnthTo.SelectedValue != "0")
    //        {
    //            txtRqDate.Enabled = true;
    //            txtSubject.Text = string.Empty;
    //            txtContent.Text = string.Empty;
    //            txthdnContent.Text = string.Empty;
    //            txtSubject.Text = lblRptName.Text.Trim() + " for month(s) " + ddlRqMnthFrom.SelectedItem.Text.Substring(0, 3) + " " + DateTime.Now.Year + " to " + ddlRqMnthTo.SelectedItem.Text.Substring(0, 3) + " " + DateTime.Now.Year;
    //            txthdnContent.Text = "<p>Dear Sir/Madam,</p> " +
    //                                "<p>&nbsp;</p> " +
    //                                "<p>Herewith we have attached " + txtSubject.Text + ".</p> " +
    //                                "<p>&nbsp;</p> " +
    //                                "<p>Regards,</p> " +
    //                                "<p>Saneforce Support</p>";
    //            txtContent.Text = Regex.Replace(txthdnContent.Text, @"<[^>]*>|&nbsp;", String.Empty);
    //        }
    //        else
    //        {
    //            txtRqDate.Text = string.Empty;
    //            txtSubject.Text = string.Empty;
    //            txtContent.Text = string.Empty;
    //            txtEMail.Text = string.Empty;

    //            txtRqDate.Enabled = false;
    //            txtSubject.Enabled = false;
    //            txtContent.Enabled = false;
    //            txtEMail.Enabled = false;
    //        }
    //    }
    //}

    protected void txtRqDate_TextChanged(object sender, EventArgs e)
    {
        TextBox txtRqDate = (TextBox)sender;
        GridViewRow row = (GridViewRow)txtRqDate.NamingContainer;
        Label lblRptName = (Label)row.FindControl("lblRptName");
        //DropDownList ddlRqMnthFrom = (DropDownList)row.FindControl("ddlRqMnthFrom");
        //DropDownList ddlRqMnthTo = (DropDownList)row.FindControl("ddlRqMnthTo");
        TextBox txtRqFrom = (TextBox)row.FindControl("txtRqFrom");
        TextBox txtRqTo = (TextBox)row.FindControl("txtRqTo");
        RadioButtonList rblPeriod = (RadioButtonList)row.FindControl("rblPeriod");
        TextBox txtSubject = (TextBox)row.FindControl("txtSubject");
        TextBox txtContent = (TextBox)row.FindControl("txtContent");
        TextBox txthdnContent = (TextBox)row.FindControl("txthdnContent");
        TextBox txtEMail = (TextBox)row.FindControl("txtEMail");

        if (txtRqDate.Text != string.Empty)
        {
            txtSubject.Text = lblRptName.Text.Trim() + " for month(s) " + txtRqFrom.Text + " to " + txtRqTo.Text;
            txthdnContent.Text = "<p>Dear Sir/Madam,</p> " +
                                "<p>&nbsp;</p> " +
                                "<p>Herewith we have attached " + txtSubject.Text + ".</p> " +
                                "<p>&nbsp;</p> " +
                                "<p>Regards,</p> " +
                                "<p>Saneforce Support</p>";
            //   txtContent.Text = Regex.Replace(txthdnContent.Text, @"<[^>]*>|&nbsp", String.Empty);
            txtContent.Enabled = true;
            rblPeriod.Enabled = true;
            txtEMail.Enabled = true;
        }
        else
        {
            rblPeriod.SelectedValue = "0";
            txtSubject.Text = string.Empty;
            txtContent.Text = string.Empty;
            txtEMail.Text = string.Empty;

            rblPeriod.Enabled = false;
            txtSubject.Enabled = false;
            txtContent.Enabled = false;
            txtEMail.Enabled = false;
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            System.Data.Common.DbConnectionStringBuilder builder = new System.Data.Common.DbConnectionStringBuilder();
            builder.ConnectionString = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
            string database = builder["Initial Catalog"] as string;

            #region Variable
            Label lblRptName;
            //DropDownList ddlRqMnthFrom;
            //DropDownList ddlRqMnthTo;
            TextBox txtRqFrom;
            TextBox txtRqTo;
            TextBox txtRqDate;
            RadioButtonList rblPeriod;
            TextBox txtSubject;
            TextBox txthdnContent;
            TextBox txtEMail;
            CheckBox chkSelect;
            int iReturn = 0;
            #endregion

            foreach (GridViewRow row in gvAutoMail.Rows)
            {
                lblRptName = (Label)row.FindControl("lblRptName");
                //ddlRqMnthFrom = (DropDownList)row.FindControl("ddlRqMnthFrom");
                //ddlRqMnthTo = (DropDownList)row.FindControl("ddlRqMnthTo");
                txtRqFrom = (TextBox)row.FindControl("txtRqFrom");
                txtRqTo = (TextBox)row.FindControl("txtRqTo");
                txtRqDate = (TextBox)row.FindControl("txtRqDate");
                rblPeriod = (RadioButtonList)row.FindControl("rblPeriod");
                txtSubject = (TextBox)row.FindControl("txtSubject");
                txthdnContent = (TextBox)row.FindControl("txthdnContent");
                txtEMail = (TextBox)row.FindControl("txtEMail");
                chkSelect = (CheckBox)row.FindControl("chkSelect");

                if (txtRqFrom.Text != string.Empty && txtRqTo.Text != string.Empty && txtRqDate.Text != string.Empty &&
                    txtSubject.Text != string.Empty && txthdnContent.Text != string.Empty && txtEMail.Text != string.Empty)
                {
                    iReturn = InsertAutoMail(database, lblRptName, txtRqFrom, txtRqTo, txtRqDate, rblPeriod, txtSubject, txthdnContent, txtEMail, chkSelect);
                }
            }

            ScriptManager.RegisterStartupScript(this, GetType(), "alert", "$(document).ready(function() { alert('Setup Updated Successfully'); });", true);
        }
        catch (Exception ex)
        {
            //Response.Write(ex.Message);
        }
    }

    #region InsertAutoMail
    private int InsertAutoMail(string database, Label lblRptName, TextBox txtRqFrom, TextBox txtRqTo, TextBox txtRqDate, RadioButtonList rblPeriod, TextBox txtSubject, TextBox txthdnContent, TextBox txtEMail, CheckBox chkSelect)
    {
        int iReturn = -1;
        int iReturnSP = -1;
        string chk = string.Empty;

        if(chkSelect.Checked == true)
        {
            chk = "1";
        }
        else
        {
            chk = "0";
        }

        AdminSetup admin = new AdminSetup();

        string currentDate = DateTime.Now.ToString("yyyy-MM-dd").Substring(0, 10);
        dsAutoMailDB = admin.AutoMail_RecordExist(lblRptName.Text.Trim(), div_code);

        if (dsAutoMailDB.Tables[0].Rows.Count == 0)
        {
            iReturn = admin.rcrdAddAutoMail(lblRptName.Text.Trim(), txtRqFrom.Text.Substring(5, 2).Trim(), txtRqTo.Text.Substring(5, 2).Trim(),
                txtSubject.Text.Trim(), txthdnContent.Text.Trim(), txtEMail.Text, database, chk, txtRqDate.Text.Trim(), rblPeriod.SelectedValue, "0", div_code, txtRqFrom.Text.Substring(0, 4).Trim(), txtRqTo.Text.Substring(0, 4).Trim());

            if (txtRqDate.Text.Trim() == currentDate && chk == "1")
            {
                iReturnSP = admin.spAutoMail(lblRptName.Text.Trim(), txtRqFrom.Text.Substring(5, 2).Trim(), txtRqTo.Text.Substring(5, 2).Trim(),
                    txtSubject.Text.Trim(), txthdnContent.Text.Trim(), txtEMail.Text, database, chk, txtRqDate.Text.Trim(), rblPeriod.SelectedValue, div_code, txtRqFrom.Text.Substring(0, 4).Trim(), txtRqTo.Text.Substring(0, 4).Trim());
            }
        }
        else
        {
            iReturn = admin.rcrdUpdAutoMail(lblRptName.Text.Trim(), txtRqFrom.Text.Substring(5, 2).Trim(), txtRqTo.Text.Substring(5, 2).Trim(),
                txtSubject.Text.Trim(), txthdnContent.Text.Trim(), txtEMail.Text, database, chk, txtRqDate.Text.Trim(), rblPeriod.SelectedValue, div_code, txtRqFrom.Text.Substring(0, 4).Trim(), txtRqTo.Text.Substring(0, 4).Trim());

            if (txtRqDate.Text.Trim() == currentDate
            && dsAutoMailDB.Tables[0].Rows[0]["Status"].ToString() == "0" || dsAutoMailDB.Tables[0].Rows[0]["Status"].ToString() == ""
            && chk == "1")
            {
                iReturnSP = admin.spAutoMail(lblRptName.Text.Trim(), txtRqFrom.Text.Substring(5, 2).Trim(), txtRqTo.Text.Substring(5, 2).Trim(),
                    txtSubject.Text.Trim(), txthdnContent.Text.Trim(), txtEMail.Text, database, chk, txtRqDate.Text.Trim(), rblPeriod.SelectedValue, div_code, txtRqFrom.Text.Substring(0, 4).Trim(), txtRqTo.Text.Substring(0, 4).Trim());
            }
            else if (txtRqDate.Text.Trim() != currentDate
            && dsAutoMailDB.Tables[0].Rows[0]["Status"].ToString() != "0")
            {
                iReturnSP = admin.rcrdUpdAutoMailStatus("0", lblRptName.Text.Trim(), div_code);
            }
        }

        return iReturn;
    }
    #endregion

    //protected void txtEMail_TextChanged(object sender, EventArgs e)
    //{ 
    //    TextBox txtEMail = (TextBox)sender;
    //    GridViewRow row = (GridViewRow)txtEMail.NamingContainer;
    //    RegularExpressionValidator retxtEMail = (RegularExpressionValidator)row.FindControl("retxtEMail");
    //    CheckBox chkSelect = (CheckBox)row.FindControl("chkSelect");

    //    if (retxtEMail.IsValid)
    //    {
    //        if (txtEMail.Text != string.Empty && retxtEMail.IsValid)
    //        {
    //            chkSelect.Checked = true;
    //        }
    //        else
    //        {
    //            chkSelect.Checked = false;
    //        }
    //    }
    //}
}