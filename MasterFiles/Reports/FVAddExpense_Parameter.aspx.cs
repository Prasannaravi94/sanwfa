using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data;
using System.Configuration;
using Bus_EReport;
using System.Data.SqlClient;

public partial class MasterFiles_FVAddExpense_Parameter : System.Web.UI.Page
{
    string div_code = string.Empty;
    string sfCode = string.Empty;

    string exp_param_code = string.Empty;
    DataSet dsExpParam = null;
    DataSet dsDesig = null;
    DataSet dsexpparamDesig=null;
    DataSet dsexpparamTyp = null;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sfCode = Session["sf_code"].ToString();
        exp_param_code = Request.QueryString["Expense_Parameter_Code"];
        if (!Page.IsPostBack)
        {
            FillCheckBoxList();
            
			Session["backurl"] = "FVExpense_Parameter.aspx";
            menu1.Title = Page.Title;
            if (exp_param_code != "" || exp_param_code != null)
            {
                Distance_calculation ds = new Distance_calculation();
                dsExpParam = ds.getFixedVariable(div_code, exp_param_code);
                if (dsExpParam.Tables[0].Rows.Count > 0)
                {
                    txtParameter.Text = dsExpParam.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                    ddlExpenseType.Text = dsExpParam.Tables[0].Rows[0].ItemArray.GetValue(2).ToString();

                }

            
            }
        }


    }
    private void FillCheckBoxList()
    {
    

            Distance_calculation dist = new Distance_calculation();
            dsDesig = dist.getdesigForFV(div_code);
            if (dsDesig.Tables[0].Rows.Count > 0)
            {
                grdDesig.Visible = true;
                grdDesig.DataSource = dsDesig;
                grdDesig.DataBind();
            }
            else

            {
                grdDesig.DataSource = dsDesig;
                grdDesig.DataBind();
            }

       

    }
    protected void OnSelectedIndex_ddlExpenseType(object sender, EventArgs e)
    {
        if (this.ddlExpenseType.SelectedItem.Value == "L")
        {
            foreach (GridViewRow row in this.grdDesig.Rows)
            {
                TextBox tb = row.FindControl("txtFixedAmt") as TextBox;
               // tb.Text = string.Empty;
                tb.Visible = true;

            }
        }
        else
        {
            foreach (GridViewRow row in this.grdDesig.Rows)
            {
                TextBox tb = row.FindControl("txtFixedAmt") as TextBox;
               // tb.Text = string.Empty;
                tb.Visible = false;
            }
        }

    }
    protected void grdDesig_RowDataBound(object sender, GridViewRowEventArgs e)
    {
       

        if (e.Row.RowType == DataControlRowType.DataRow)
        {




            TextBox txtFixedAmt = (TextBox)e.Row.FindControl("txtFixedAmt");
            Label lblDesigCode = (Label)e.Row.FindControl("lblDesigCode");
            string lbldesig=lblDesigCode.Text.ToString();
            CheckBox chkDesig = (CheckBox)e.Row.FindControl("chkDesig");

            

              Territory trr = new Territory();
              dsexpparamTyp = trr.Get_Exp_param_type(exp_param_code,  div_code);


              if (dsexpparamTyp.Tables[0].Rows.Count > 0)
                {
                if (dsexpparamTyp.Tables[0].Rows[0].ItemArray.GetValue(2).ToString() == "L")
                {
                    txtFixedAmt.Visible = true;
                }
    
                }

            dsexpparamDesig = trr.Get_Exp_param_designation(exp_param_code,lblDesigCode.Text,div_code);


            if (dsexpparamDesig.Tables[0].Rows.Count > 0)
            {
                if (lbldesig == dsexpparamDesig.Tables[0].Rows[0].ItemArray.GetValue(1).ToString())
                {
                    chkDesig.Checked = true;
                    txtFixedAmt.Text = dsexpparamDesig.Tables[0].Rows[0].ItemArray.GetValue(2).ToString();
                }
               
            }
          
        }
       
    }
    private void clearData()
    {
        txtParameter.Text = "";
        ddlExpenseType.SelectedIndex = 0;
       
    }
    protected void btnSave_Click(object sender, EventArgs e)
    {
        try
        {
            int iReturn = -1;
            Territory terr = new Territory();

            iReturn = terr.ExpenseParameter_Insert_New(txtParameter.Text, ddlExpenseType.SelectedValue, div_code,exp_param_code);
            if (exp_param_code != "" && exp_param_code != null)
            {
                iReturn = terr.GetdeletefixedDesig(exp_param_code, div_code);
            }

            foreach (GridViewRow gridRow in grdDesig.Rows)
            {
                Label lblDesigCode = (Label)gridRow.Cells[0].FindControl("lblDesigCode");
                string lblDesgCode = lblDesigCode.Text.ToString();
                TextBox txtFixedAmt=(TextBox)gridRow.Cells[0].FindControl("txtFixedAmt");


                CheckBox chkRelease = (CheckBox)gridRow.Cells[1].FindControl("chkDesig");
                bool bCheck = chkRelease.Checked;


                if ((lblDesgCode.Trim().Length > 0) && (bCheck == true))
                {

                    iReturn = terr.ExpenseParameter_Insert_Designation(txtParameter.Text, lblDesgCode, div_code, txtFixedAmt.Text, ddlExpenseType.SelectedValue);
                }
            }

            if (iReturn > 0)
            {
                
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Created Successfully');</script>");
               Server.Transfer("FVExpense_Parameter.aspx");
                
            }
            else if (iReturn == -2)
            {
                
                ClientScript.RegisterStartupScript(GetType(), "TestAlert", "alert(\'Parameter Name already Exist.\');", true);
            }
            clearData();

        }
        catch (Exception ex)
        {
            throw ex;
        }
    }

   
}