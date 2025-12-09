using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;
using Bus_EReport;
using System.Web.Services;
using System.Web.Script.Services;
using System.Collections.Generic;

public partial class MasterFiles_Activity_Screen_Creation : System.Web.UI.Page
{
    string div_code = string.Empty;
    SqlConnection con;
    DataSet ds;
    SqlDataAdapter da;
    SqlCommand cmd;
    bool bIsValid = false;
    int iErrReturn = -1;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;
            FillActivity();
            FillControl();
            Filltable();
            for (int index = 1; index <= 50; index++)
            {
                ddlorder.Items.Add(index.ToString());
            }
            ddlorder.Items.Insert(0, "--Select--");
        }
    }
    private void FillActivity()
    {
        con = new SqlConnection(WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
        cmd = new SqlCommand("select Activity_SlNo,Activity_Mode,Activity_Desig,Activity_SName,Activity_Name from Mas_Activity where Division_code='" + div_code + "' and Active_Flag=0 ", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            ddlact.DataSource = ds;
            ddlact.DataValueField = ds.Tables[0].Columns["Activity_SlNo"].ColumnName;
            ddlact.DataTextField = ds.Tables[0].Columns["Activity_Name"].ColumnName;
            ddlact.DataBind();
            ListItem li = new ListItem();
            li.Text = "--Select Activity--";
            li.Value = "0";
            ddlact.Items.Insert(0, li);
        }
    }
    private void FillControl()
    {
        con = new SqlConnection(WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
        cmd = new SqlCommand("select Control_Id,Control_Name from mas_control   ", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            ddlControl.DataSource = ds;
            ddlControl.DataValueField = ds.Tables[0].Columns["Control_Id"].ColumnName;
            ddlControl.DataTextField = ds.Tables[0].Columns["Control_Name"].ColumnName;
            ddlControl.DataBind();
            //ListItem li = new ListItem();
            //li.Text = "--Select Control--";
            //li.Value = "-1";
            //ddlControl.Items.Insert(0, li);

        }
    }

    private void Filltable()
    {
        con = new SqlConnection(WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
        cmd = new SqlCommand("select Sl_No,Name_Table from Mas_Customized_Table_Name where Active_Flag=0 and Division_Code ='"+div_code+"'  ", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            ddltab.DataSource = ds;
            ddltab.DataValueField = ds.Tables[0].Columns["Sl_No"].ColumnName;
            ddltab.DataTextField = ds.Tables[0].Columns["Name_Table"].ColumnName;
            ddltab.DataBind();
            ListItem li = new ListItem();
            li.Text = "--Select Table--";
            li.Value = "0";
            ddltab.Items.Insert(0, li);
        }
        else
        {
            ListItem li = new ListItem();
            li.Text = "--Select Table--";
            li.Value = "0";
            ddltab.Items.Insert(0, li);
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        int iRet = -1;
        string type = string.Empty;
        string Act_id = ddlact.SelectedValue;
        string Act_Name = ddlact.SelectedItem.Text.Trim();
        string Cap_Name = txtCap.Text.Trim();
        string Cont_Name = ddlControl.Items[ddlControl.SelectedIndex].Text;
        string Cont_Id = ddlControl.Items[ddlControl.SelectedIndex].Value;
        string para = string.Empty;
        string table = ddltable.Items[ddltable.SelectedIndex].Value;
        string tab = ddltab.Items[ddltab.SelectedIndex].Text;
        string doll = ddldoll.Items[ddldoll.SelectedIndex].Text;
        AdminSetup adm = new AdminSetup();
        string code = string.Empty;
        string name = string.Empty;
        if(Cont_Id == "0")
        {
            para ="0";
        }
        else if (Cont_Id == "1" || Cont_Id == "2" || Cont_Id == "3")
        {
            para = txtMax.Text;
         
        }
        else if (Cont_Id == "4" || Cont_Id == "5")
        {
            para = "C";
        }
        else if (Cont_Id == "6" || Cont_Id == "7")
        {
            para = "H:M";
        }
        else if (Cont_Id == "8" || Cont_Id == "9")
        {
            if (table == "1")
            {
                para = "Mas_Product_Brand";
                code = "Product_Brd_Code";
                name = "Product_Brd_Name";
            }
            else if (table == "2")
            {
                para = "Mas_Product_Detail";
                code = "Product_Detail_Code";
                name = "Product_Detail_Name";
            }
            else if (table == "3")
            {
                para = "Mas_ListedDr";
                code = "ListedDrCode";
                name = "ListedDr_Name";
            }
            else if (table == "4")
            {
                para = "Mas_Chemists";
                code = "Chemists_Code";
                name = "Chemists_Name";
            }
            else if (table == "5")
            {
                para = "Mas_Stockist";
                code = "Stockist_Code";
                name = "Stockist_Name";
            }
            else if (table == "6")
            {
                para = "Mas_Gift";
                code = "Gift_Code";
                name = "Gift_Name";
            }
            else if (table == "7")
            {
                para = "mas_subdivision";
                code = "subdivision_code";
                name = "subdivision_name";
            }
            else if (table == "8")
            {
                para = "Mas_Doc_SubCategory";
                code = "Doc_SubCatCode";
                name = "Doc_SubCatName";
            }
            else if (table == "9")
            {
                para = "Mas_Hospital";
                code = "Hospital_Code";
                name = "Hospital_Name";
            }
        }
        else if (Cont_Id == "10")
        {
            para = "Browse";
        }
        else if (Cont_Id == "11")
        {
            // para = "Rs/Dollar/Euro/Yen";
            para = doll;
        }
        else if (Cont_Id == "12" || Cont_Id == "13")
        {
            para = tab;
            code = "Mas_Sl_No";
            name = "Customized_Name";
        }
        if (ViewState["hidCreateID"] == null)
        {
            //bool bRecordExist = adm.ActivityExist(Act_SName, Act_Name, div_code);
            //if (bRecordExist == false)

            iRet = adm.Activity_Screen_RecordAdd(Act_id, Cap_Name, Cont_Id, Cont_Name, para, div_code, Act_Name, Convert.ToInt32(ddlorder.SelectedValue), code,name, rdoman.SelectedValue);
        }
        else
            iRet = adm.Activity_Screen_RecordUpdate(Convert.ToInt32(ViewState["hidCreateID"].ToString().Trim()), Act_id, Cap_Name, Cont_Id, Cont_Name, para, div_code, Act_Name, Convert.ToInt32(ddlorder.SelectedValue), code,name, rdoman.SelectedValue);

        if (iRet > 0)
        {
            if (ViewState["hidCreateID"] != null)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Activity Screen has been updated Successfully');</script>");
                btnSubmit.Text = "Submit";
                ViewState["hidCreateID"] = null;
                hidCreateID.Value = "";
            }
            else
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Activity Screen has been created Successfully');</script>");


            hidCreateID.Value = "";
            ClearAll2();
            FillActivityScreen();
        }

    }
    protected void grdActivity_RowEditing(object sender, GridViewEditEventArgs e)
    {
    }

    protected void grdActivity_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
    }

    protected void grdActivity_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
    }


    protected void btnReset_Click(object sender, EventArgs e)
    {
        ClearAll();
    }
    private void ClearAll()
    {
        txtCap.Text = "";
        txtMax.Text = "";
        ddlorder.SelectedIndex = 0;
        ddldoll.SelectedIndex = 0;
        ddltable.SelectedIndex = 0;

        rdoman.ClearSelection();
        txtMax.CssClass = "none";
        lblMax.CssClass = "none";
        chkCal.CssClass = "none";
        chktime.CssClass = "none";
        lblsingle.CssClass = "none";
     
        lbldoll.CssClass = "none";
        lbltab.CssClass = "none";
        ddltable.Attributes.Add("style", "display:none");
        ddldoll.Attributes.Add("style", "display:none");
        ddltab.Attributes.Add("style", "display:none");
        ddlact.SelectedValue = "0";
        ddlControl.SelectedIndex =-1;
        btnSubmit.Text = "Submit";
        head.InnerText = "";
        FillActivityScreen();
        
    }
    private void ClearAll2()
    {
        txtCap.Text = "";
        txtMax.Text = "";
        ddlorder.SelectedIndex = 0;
        ddldoll.SelectedIndex = 0;
        ddltable.SelectedIndex = 0;
        txtMax.CssClass = "none";
        lblMax.CssClass = "none";
        chkCal.CssClass = "none";
        chktime.CssClass = "none";
        lblsingle.CssClass = "none";
        lbltab.CssClass = "none";
        lbldoll.CssClass = "none";
        rdoman.ClearSelection();
        ddltable.Attributes.Add("style", "display:none");
        ddldoll.Attributes.Add("style", "display:none");
        ddltab.Attributes.Add("style", "display:none");
        ddlControl.SelectedIndex = -1;
        btnSubmit.Text = "Submit";
        head.InnerText = ddlact.SelectedItem.Text.Trim();
        FillActivityScreen();
    }
    protected void grdActivity_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Edit")
        {
            string str = " - Edit";
            head.InnerHtml = ddlact.SelectedItem.Text + "<span style='color:Red;'>" + str + "</span>";
           // ddldoll.SelectedIndex = 0;
            ddltable.SelectedIndex = 0;
            DataSet dsAct = new DataSet();
            int col_sno = Convert.ToInt16(e.CommandArgument);
           
            AdminSetup adm = new AdminSetup();
            dsAct = adm.getActivity_Screen_ID(col_sno);
            if (dsAct != null)
            {
                if (dsAct.Tables[0].Rows.Count > 0)
                {
                    txtCap.Text = dsAct.Tables[0].Rows[0]["Field_Name"].ToString();
                    ddlorder.SelectedValue = dsAct.Tables[0].Rows[0]["Order_by"].ToString();

                    ddlControl.SelectedIndex = Convert.ToInt32(dsAct.Tables[0].Rows[0]["Control_Id"].ToString());
                    if (dsAct.Tables[0].Rows[0]["Mandatory"].ToString() == "1")
                    {
                        rdoman.SelectedValue = "1";
                    }
                    else if (dsAct.Tables[0].Rows[0]["Mandatory"].ToString() == "0")
                    {
                        rdoman.SelectedValue = "0";
                    }
                    else
                    {
                        rdoman.ClearSelection();
                    }

                    if (ddlControl.SelectedIndex == 1 || ddlControl.SelectedIndex == 2 || ddlControl.SelectedIndex == 3)
                    {

                        txtMax.CssClass = "visible";
                        lblMax.CssClass = "visible";
                        chkCal.CssClass = "none";
                        chktime.CssClass = "none";
                        lblsingle.CssClass = "none";

                        lbldoll.CssClass = "none";
                        //chkdoll.CssClass = "none";
                        ddltable.Attributes.Add("style", "display:none");
                        ddldoll.Attributes.Add("style", "display:none");
                        lbltab.CssClass = "none";
                        ddltab.Attributes.Add("style", "display:none");
                        txtMax.Text = dsAct.Tables[0].Rows[0]["Control_Para"].ToString();
                    }
                    else if (ddlControl.SelectedIndex == 4 || ddlControl.SelectedIndex == 5)
                    {
                        chkCal.CssClass = "visible";
                        txtMax.CssClass = "none";
                        lblMax.CssClass = "none";
                        chktime.CssClass = "none";
                        lblsingle.CssClass = "none";
                        ddltable.Attributes.Add("style", "display:none");
                        ddldoll.Attributes.Add("style", "display:none");
                        lbldoll.CssClass = "none";
                        lbltab.CssClass = "none";
                        ddltab.Attributes.Add("style", "display:none");
                        //  chkdoll.CssClass = "none";

                        // chkCal.Text = dsAct.Tables[0].Rows[0]["Control_Para"].ToString();
                    }
                    else if (ddlControl.SelectedIndex == 6 || ddlControl.SelectedIndex == 7)
                    {
                        chktime.CssClass = "visible";
                        chkCal.CssClass = "none";
                        txtMax.CssClass = "none";
                        lblMax.CssClass = "none";
                        lblsingle.CssClass = "none";
                        lbldoll.CssClass = "none";
                        //  chkdoll.CssClass = "none";
                        ddltable.Attributes.Add("style", "display:none");
                        ddldoll.Attributes.Add("style", "display:none");
                        lbltab.CssClass = "none";
                        ddltab.Attributes.Add("style", "display:none");
                        // chktime.Text = dsAct.Tables[0].Rows[0]["Control_Para"].ToString();
                    }
                    else if (ddlControl.SelectedIndex == 8 || ddlControl.SelectedIndex == 9)
                    {
                        lblsingle.CssClass = "visible";
                        chktime.CssClass = "none";
                        chkCal.CssClass = "none";
                        txtMax.CssClass = "none";
                        lblMax.CssClass = "none";
                        ddltable.Attributes.Add("style", "display:block");
                        lbldoll.CssClass = "none";
                        // chkdoll.CssClass = "none";
                        ddldoll.Attributes.Add("style", "display:none");
                        lbltab.CssClass = "none";
                        ddltab.Attributes.Add("style", "display:none");
                        string para_Name = dsAct.Tables[0].Rows[0]["Control_Para"].ToString().Trim();
                        if (para_Name == "Mas_Product_Brand")
                        {
                            ddltable.SelectedIndex = 1;
                        }
                        else if (para_Name == "Mas_Product_Detail")
                        {
                            ddltable.SelectedIndex = 2;
                        }
                        else if (para_Name == "Mas_ListedDr")
                        {
                            ddltable.SelectedIndex = 3;
                        }
                        else if (para_Name == "Mas_Chemists")
                        {
                            ddltable.SelectedIndex = 4;
                        }
                        else if (para_Name == "Mas_Stockist")
                        {
                            ddltable.SelectedIndex = 5;
                        }
                        else if (para_Name == "Mas_Gift")
                        {
                            ddltable.SelectedIndex = 6;
                        }
                        else if (para_Name == "mas_subdivision")
                        {
                            ddltable.SelectedIndex = 7;
                        }
                        else if (para_Name == "Mas_Doc_SubCategory")
                        {
                            ddltable.Items[ddltable.SelectedIndex].Value = "8";
                        }
                        else if (para_Name == "Mas_Hospital")
                        {
                            ddltable.SelectedIndex = 9;
                        }
                        //    ddltable.SelectedValue = dsAct.Tables[0].Rows[0]["Control_Para"].ToString();
                    }
                    else if (ddlControl.SelectedIndex == 11)
                    {
                        lbldoll.CssClass = "visible";
                        // chkdoll.CssClass = "visible";
                        chktime.CssClass = "none";
                        chkCal.CssClass = "none";
                        txtMax.CssClass = "none";
                        lblMax.CssClass = "none";
                        lblsingle.CssClass = "none";
                        ddltable.Attributes.Add("style", "display:none");
                        ddldoll.Attributes.Add("style", "display:block");
                        lbltab.CssClass = "none";
                        ddltab.Attributes.Add("style", "display:none");
                        ddldoll.Items[ddldoll.SelectedIndex].Text = dsAct.Tables[0].Rows[0]["Control_Para"].ToString();
                    }
                    else if (ddlControl.SelectedIndex == 12 || ddlControl.SelectedIndex == 13)
                    {
                        lbldoll.CssClass = "none";
                        // chkdoll.CssClass = "visible";
                        chktime.CssClass = "none";
                        chkCal.CssClass = "none";
                        txtMax.CssClass = "none";
                        lblMax.CssClass = "none";
                        lblsingle.CssClass = "none";
                        ddltable.Attributes.Add("style", "display:none");
                        ddltab.Attributes.Add("style", "display:block");
                        lbltab.CssClass = "visible";
                        ddldoll.Attributes.Add("style", "display:none");
                        ddltab.Items[ddltab.SelectedIndex].Text = dsAct.Tables[0].Rows[0]["Control_Para"].ToString();
                    }
                        btnSubmit.Text = "Update";
                    hidCreateID.Value = col_sno.ToString();
                    ViewState["hidCreateID"] = hidCreateID.Value;
                }
            }
        }

        if (e.CommandName == "Deactivate")
        {


            string constr = WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
           
            using (SqlConnection con = new SqlConnection(constr))
                {
                string[] arg = new string[2];
                arg = e.CommandArgument.ToString().Split(';');
                string col_sno = arg[0];
                string col_flag = arg[1];
                SqlCommand cmd = new SqlCommand();
                if (col_flag == "0")
                {
                    cmd.CommandText = "update Mas_Dynamic_Screen_Creation set Active_Flag=1 where  Creation_Id=@col_sno ";
                    cmd.Connection = con;
                    cmd.Parameters.Add(new SqlParameter("@col_sno", col_sno));
                    con.Open();
                    cmd.ExecuteNonQuery();
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Deactivated Successfully');</script>");
                }
                else if (col_flag == "1")
                {
                    cmd.CommandText = "update Mas_Dynamic_Screen_Creation set Active_Flag=0 where  Creation_Id=@col_sno ";
                    cmd.Connection = con;
                    cmd.Parameters.Add(new SqlParameter("@col_sno", col_sno));
                    con.Open();
                    cmd.ExecuteNonQuery();
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Reactivated Successfully');</script>");
                }
                    FillActivityScreen();
                con.Close();
                }
          
        }
    }

    private void FillActivityScreen()
    {
        try
        {
            AdminSetup adm = new AdminSetup();
            DataSet dsAct = new DataSet();
            dsAct = adm.getActivity_screen_ALL(div_code, ddlact.SelectedValue);
            if (dsAct.Tables[0].Rows.Count > 0)
            {
                btnGen.Visible = true;
                btnClear.Visible = true;
                grdActivity.DataSource = dsAct;
                grdActivity.DataBind();
            }
            else
            {
                btnGen.Visible = false;
                btnClear.Visible = false;
                grdActivity.DataSource = dsAct;
                grdActivity.DataBind();
            }
        }
        catch (Exception ex)
        {
        }
    }

    protected void grdActivity_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblact = (Label)e.Row.FindControl("lblact");
        
            LinkButton lnkdeact = (LinkButton)e.Row.FindControl("lnkDeactivate");
            LinkButton lnkEdit = (LinkButton)e.Row.FindControl("lnkEdit");
            TextBox txtSlNo = (TextBox)e.Row.FindControl("txtSlNo");
            if (lblact.Text == "0")
            {
                lnkdeact.Text = "Deactivate";
               // e.Row.Attributes.CssStyle.Value = "color: Red";
                lnkdeact.Style.Add("color", "Red");
                lnkdeact.Style.Add("font-size", "8pt");
                //lnkdeact.Style.Add("font-weight", "Bold");
            }
            else if (lblact.Text == "1")
            {
                lnkdeact.Text = "Reactivate";
                lnkdeact.Style.Add("color", "Green");
                lnkdeact.Style.Add("font-size", "8pt");
                txtSlNo.Visible = false;
                lnkEdit.Visible = false;
            }
            
        }
    }
    protected void ddlact_SelectedIndexChanged(object sender, EventArgs e)
    {
        hidCreateID.Value = "";
        // ClearAll();
        txtMax.Text = "";
        ddldoll.SelectedIndex = 0;
        ddltable.SelectedIndex = 0;
        txtMax.CssClass = "none";
        lblMax.CssClass = "none";
        chkCal.CssClass = "none";
        chktime.CssClass = "none";
        lblsingle.CssClass = "none";

        ddltable.Attributes.Add("style", "display:none");
     
        lbldoll.CssClass = "none";
      //  chkdoll.CssClass = "none";
        ddldoll.Attributes.Add("style", "display:none");
        ddlorder.SelectedIndex = 0;
        txtCap.Text = "";
        ddlControl.SelectedIndex = -1;
        btnSubmit.Text = "Submit";
        head.InnerText = ddlact.SelectedItem.Text;
        btnGen.Visible = true;
        btnClear.Visible = true;
        FillActivityScreen();
    }

    protected void BtnCreate_Click(object sender, EventArgs e)
    {
        Response.Redirect("Activity_Master_Creation.aspx");
    }
    protected void btnCustomized_Click(object sender, EventArgs e)
    {
        Response.Redirect("Activity_Table_Creation.aspx");
    }

    protected void btnGen_Click(object sender, EventArgs e)
    {
        bool isError = false;
       
        if (btnGen.Text == "Generate - Sl No")
        {
            int i = 1;
            int iVal = 1;
            string sVal = string.Empty;
            sVal = ",";

            foreach (GridViewRow gridRow in grdActivity.Rows)
            {
                TextBox txtSNo = (TextBox)gridRow.Cells[1].FindControl("txtSlNo");
                LinkButton lnkdeact = (LinkButton)gridRow.Cells[1].FindControl("lnkDeactivate");
                if (txtSNo.Text.Length > 0)
                {
                    if (lnkdeact.Text != "Reactivate")
                    {
                        if (grdActivity.Rows.Count >= Convert.ToInt16(txtSNo.Text.Trim()))
                        {
                            sVal = sVal + txtSNo.Text + ',';
                        }
                        else
                        {
                            isError = true;
                            break;
                        }
                    }
                }
                i++;
            }
            if (isError == false)
            {

                if (sVal == "")
                {
                    foreach (GridViewRow gridRow in grdActivity.Rows)
                    {
                        Label lblSNo = (Label)gridRow.Cells[1].FindControl("lblSNo");
                        TextBox txtSNo = (TextBox)gridRow.Cells[1].FindControl("txtSlNo");
                        LinkButton lnkdeact = (LinkButton)gridRow.Cells[1].FindControl("lnkDeactivate");
                        if (lnkdeact.Text != "Reactivate")
                        {
                            txtSNo.Text = lblSNo.Text;
                        }
                    }
                }
                else
                {
                    iVal = 1;
              
                    foreach (GridViewRow gridRow in grdActivity.Rows)
                    {

                        TextBox txtSNo = (TextBox)gridRow.Cells[1].FindControl("txtSlNo");
                        LinkButton lnkdeact = (LinkButton)gridRow.Cells[1].FindControl("lnkDeactivate");
                        if (txtSNo.Text.Length <= 0)
                        {
                            if (lnkdeact.Text != "Reactivate")
                            {
                                for (iVal = 1; iVal <= i; iVal++)
                                {
                                    string schk = ',' + iVal.ToString() + ',';
                                    if (sVal.IndexOf(schk) != -1)
                                    {
                                        //Do Nothing
                                    }
                                    else
                                    {
                                        sVal = sVal + iVal.ToString() + ',';
                                        break;
                                    }
                                }

                                txtSNo.Text = iVal.ToString();
                            }
                        }

                    }
                }
                btnGen.Focus();
                btnGen.Text = "Save";
            }
            else if (isError == true)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Enter Valid Number');</script>");
            }
        }
        else
        {
            
            // Save
            foreach (GridViewRow gridRow in grdActivity.Rows)
            {
                TextBox txtSNo = (TextBox)gridRow.Cells[1].FindControl("txtSlNo");
             //   txtSlNo = txtSNo.Text;
                Label lblCreate = (Label)gridRow.Cells[0].FindControl("lblCreate");
                // Doc_Cat_Code = lDoc_Cat_Code.Text;

                //Doc_Cat_Code  = gridRow.Cells[0].Text;

                // Update Division
                AdminSetup dv = new AdminSetup();
                int iReturn = dv.Update_Sno(lblCreate.Text.Trim(), txtSNo.Text.Trim());
                if (iReturn > 0)
                {
                    // menu1.Status = "Sl No Updated Successfully ";
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Sl No Updated Successfully');</script>");
                }
                else if (iReturn == -2)
                {
                    //menu1.Status = "SlNo could not be updated!!";
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('SlNo could not be updated');</script>");
                }
            }

        }
    }

    protected void btnClear_Click(object sender, EventArgs e)
    {
        btnGen.Text = "Generate - Sl No";
        foreach (GridViewRow gridRow in grdActivity.Rows)
        {
            TextBox txtSNo = (TextBox)gridRow.Cells[1].FindControl("txtSlNo");
            txtSNo.Text = "";
        }
    }
}