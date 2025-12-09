using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Data.SqlClient;

public partial class MasterFiles_ModeofTravel_Setup : System.Web.UI.Page
{
    string div_code = string.Empty;
    string sfCode = string.Empty;
    DataSet dsSalesForce = new DataSet();
    DataSet dsTP = new DataSet();
    DataSet dsdesig = null;
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            div_code = Session["div_code"].ToString();
            sfCode = Session["sf_code"].ToString();

            if (!Page.IsPostBack)
            {
                menu1.Title = Page.Title;
                menu1.FindControl("btnBack").Visible = false;
                btnSave.Visible = false;

                Distance_calculation tp = new Distance_calculation();
                dsSalesForce = tp.GetModeType_Division(div_code);
                if (dsSalesForce.Tables[0].Rows.Count > 0)
                {
                    grdWTAllowance.DataSource = dsSalesForce;
                    grdWTAllowance.DataBind();
                    lblSelect.Visible = false;
                    btnSave.Visible = true;
                }
              
            }
        }
        catch (Exception ex)
        {
            throw ex;
        }


      


    }

    protected void grvMergeHeader_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.Header)
        {
            GridView grdWTAllowance = (GridView)sender;
            GridViewRow objgridviewrow = new GridViewRow(1, 0, DataControlRowType.Header, DataControlRowState.Insert);
            //Creating a table cell object
            TableCell objtablecell = new TableCell();

            GridViewRow objgridviewrow1 = new GridViewRow(2, 0, DataControlRowType.Header, DataControlRowState.Insert);
            //Creating a table cell object
            TableCell objtablecell1 = new TableCell();
            GridViewRow objgridviewrow2 = new GridViewRow(3, 0, DataControlRowType.Header, DataControlRowState.Insert);
            //Creating a table cell object
            TableCell objtablecell2 = new TableCell();


            AddMergedCells(objgridviewrow, objtablecell, 0, "S.No", "#5E5D8E", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Mode Type", "#5E5D8E", true);


            AddMergedCells(objgridviewrow, objtablecell, 3, "Editable", "#5E5D8E", true);
            AddMergedCells(objgridviewrow1, objtablecell1, 1, "HQ", "#A6A6D2", false);
            AddMergedCells(objgridviewrow1, objtablecell1, 1, "EX", "#A6A6D2", false);
            AddMergedCells(objgridviewrow1, objtablecell1, 1, "OS", "#A6A6D2", false);



            AddMergedCells(objgridviewrow, objtablecell, 3, "Automatic", "#5E5D8E", true);
            AddMergedCells(objgridviewrow1, objtablecell1, 1, "HQ", "#A6A6D2", false);
            AddMergedCells(objgridviewrow1, objtablecell1, 1, "EX", "#A6A6D2", false);
            AddMergedCells(objgridviewrow1, objtablecell1, 1, "OS", "#A6A6D2", false);




            grdWTAllowance.Controls[0].Controls.AddAt(0, objgridviewrow);
            grdWTAllowance.Controls[0].Controls.AddAt(1, objgridviewrow1);
        }
    }

    protected void AddMergedCells(GridViewRow objgridviewrow, TableCell objtablecell, int colspan, string celltext, string backcolor, bool bRowspan)
    {
        objtablecell = new TableCell();
        objtablecell.Text = celltext;
        objtablecell.ColumnSpan = colspan;
        if ((colspan == 0) && bRowspan)
        {
            objtablecell.RowSpan = 2;
        }
        objtablecell.Style.Add("background-color", backcolor);
        objtablecell.Style.Add("color", "white");
        objtablecell.Style.Add("font-weight", "bold");
        //objtablecell.Style.Add("BorderWidth", "1px");
        // objtablecell.Style.Add("BorderStyle", "solid");
        // objtablecell.Style.Add("BorderColor", "Black");

        objtablecell.HorizontalAlign = HorizontalAlign.Center;
        objtablecell.Wrap = false;
        objgridviewrow.Cells.Add(objtablecell);
    }

    protected void chkAHQ_CheckedChanged(object sender, EventArgs e)
    {
        GridViewRow row = ((GridViewRow)((CheckBox)sender).NamingContainer);
        int index = row.RowIndex;
        CheckBox cb1 = (CheckBox)grdWTAllowance.Rows[index].FindControl("chkAHQ");
        CheckBox cb2 = (CheckBox)grdWTAllowance.Rows[index].FindControl("chkAEX");
        CheckBox cb3 = (CheckBox)grdWTAllowance.Rows[index].FindControl("chkAOS");
        CheckBox cb4 = (CheckBox)grdWTAllowance.Rows[index].FindControl("EdiHQ");
        CheckBox cb5 = (CheckBox)grdWTAllowance.Rows[index].FindControl("EdiEX");
        CheckBox cb6 = (CheckBox)grdWTAllowance.Rows[index].FindControl("EdiOS");

        if (cb1.Checked == true) { cb4.Enabled = false; } else { cb4.Enabled = true; }
        if (cb2.Checked == true) { cb5.Enabled = false; } else { cb5.Enabled = true; }
        if (cb3.Checked == true) { cb6.Enabled = false; } else { cb6.Enabled = true; }

        if (cb4.Checked == true) { cb1.Enabled = false; } else { cb1.Enabled = true; }
        if (cb5.Checked == true) { cb2.Enabled = false; } else { cb2.Enabled = true; }
        if (cb6.Checked == true) { cb3.Enabled = false; } else { cb3.Enabled = true; }
        //here you can find your control and get value(Id).

    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        try
        {
            int iReturn = -1;

            foreach (GridViewRow gridRow in grdWTAllowance.Rows)
            {
                CheckBox chk1 = (CheckBox)gridRow.FindControl("chkAHQ");
                CheckBox chk2 = (CheckBox)gridRow.FindControl("chkAEX");
                CheckBox chk3 = (CheckBox)gridRow.FindControl("chkAOS");
                CheckBox chk4 = (CheckBox)gridRow.FindControl("EdiHQ");
                CheckBox chk5 = (CheckBox)gridRow.FindControl("EdiEX");
                CheckBox chk6 = (CheckBox)gridRow.FindControl("EdiOS");
                HiddenField modeid = (HiddenField)gridRow.FindControl("Mode_ID");
                string mode = modeid.Value;
                int chkAHQ = 0; int chkAEX = 0; int chkAOS = 0; int EdiHQ = 0; int EdiOS = 0; int EdiEX = 0;

                if (chk1.Checked == true) { chkAHQ = 1; } else { chkAHQ = 0; }
                if (chk2.Checked == true) { chkAEX = 1; } else { chkAEX = 0; }
                if (chk3.Checked == true) { chkAOS = 1; } else { chkAOS = 0; }
                if (chk4.Checked == true) {EdiHQ =1; } else {EdiHQ = 0;}
                if (chk6.Checked == true) {EdiOS=1; } else {EdiOS= 0; }
                if (chk5.Checked == true) { EdiEX = 1; } else { EdiEX = 0; }

                using (SqlConnection connection = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString))
                {

                    connection.Open();
                    SqlCommand command = connection.CreateCommand();

                    command.CommandText = "update Mas_ModeOfTravel set Auto_HQ=" + chkAHQ + ",Auto_EX=" + chkAEX + ",Auto_OS=" + chkAOS + ",Edit_HQ=" + EdiHQ + ",Edit_EX=" + EdiEX + ",Edit_OS=" + EdiOS + " WHERE Mode_ID='" + mode + "'";
                    command.ExecuteNonQuery();
                }
            }

            Response.Redirect("Options/Expense_Setup.aspx");
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');</script>");

            if (iReturn > 0)
            {
               

            }
        }
        catch (Exception ex)
        {

        }
    }

    protected void grdWTAllowance_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        try
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                //if (ddlDesignation.SelectedValue == "1" || ddlDesignation.SelectedValue == "2")
                //{
               

                CheckBox chkAHQ = (CheckBox)e.Row.FindControl("chkAHQ");
                CheckBox chkAEX = (CheckBox)e.Row.FindControl("chkAEX");
                CheckBox chkAOS = (CheckBox)e.Row.FindControl("chkAOS");
                CheckBox EdiHQ = (CheckBox)e.Row.FindControl("EdiHQ");
                CheckBox EdiEX = (CheckBox)e.Row.FindControl("EdiEX");
                CheckBox EdiOS = (CheckBox)e.Row.FindControl("EdiOS");
                HiddenField hqedit = (HiddenField)e.Row.FindControl("AutoHQ");
                HiddenField exedit = (HiddenField)e.Row.FindControl("AutoEX");
                HiddenField osedit = (HiddenField)e.Row.FindControl("AutoOS");
                HiddenField hqauto = (HiddenField)e.Row.FindControl("EditHQ");
                HiddenField exauto = (HiddenField)e.Row.FindControl("EditEX");
                HiddenField osauto = (HiddenField)e.Row.FindControl("EditOS");

                string edithq = hqedit.Value; string editex = exedit.Value; string editos = osedit.Value;
                string autohq = hqauto.Value; string autoex = exauto.Value; string autoos = osauto.Value;

                if (edithq == "1") { chkAHQ.Checked = true; } else { chkAHQ.Checked = false; }
                if (editex == "1") { chkAHQ.Checked = true; } else { chkAEX.Checked = false; }
                if (editos == "1") { chkAOS.Checked = true; } else { chkAOS.Checked = false; }
                if (autohq == "1") { EdiHQ.Checked = true; } else { EdiHQ.Checked = false; }
                if (autoex == "1") { EdiEX.Checked = true; } else { EdiEX.Checked = false; }
                if (autoos == "1") { EdiOS.Checked = true; } else { EdiOS.Checked = false; }

            }
        }
        catch (Exception ex)
        {
            throw ex;
        }
    }

    protected void OnSelectedIndexChanged(object sender, EventArgs e)
    {
        foreach (GridViewRow gridRow in grdWTAllowance.Rows)
        {
            DropDownList frmBox = ((DropDownList)gridRow.FindControl("Territory_Type"));
            TextBox txtAllow = ((TextBox)gridRow.FindControl("txtfixed_amt"));
            TextBox txtAllow1 = ((TextBox)gridRow.FindControl("txtfixed_amt1"));
            TextBox txtAllow2 = ((TextBox)gridRow.FindControl("txtfixed_amt2"));
            TextBox txtAllow3 = ((TextBox)gridRow.FindControl("txtfixed_amt3"));
            TextBox txtAllow4 = ((TextBox)gridRow.FindControl("txtfixed_amt4"));
            TextBox txtAllow5 = ((TextBox)gridRow.FindControl("txtfixed_amt5"));
            TextBox txtfixed_amt6 = (TextBox)gridRow.FindControl("txtfixed_amt6");
            TextBox txtfixed_amt7 = (TextBox)gridRow.FindControl("txtfixed_amt7");
            TextBox txtfixed_amt8 = (TextBox)gridRow.FindControl("txtfixed_amt8");
            TextBox txtfixed_amt9 = (TextBox)gridRow.FindControl("txtfixed_amt9");
            TextBox txtfixed_amt10 = (TextBox)gridRow.FindControl("txtfixed_amt10");
            TextBox txtfixed_amt11 = (TextBox)gridRow.FindControl("txtfixed_amt11");
            TextBox txtfixed_amt12 = (TextBox)gridRow.FindControl("txtfixed_amt12");
            TextBox txtfixed_amt13 = (TextBox)gridRow.FindControl("txtfixed_amt13");
            TextBox txtfixed_amt14 = (TextBox)gridRow.FindControl("txtfixed_amt14");
            TextBox txtfixed_amt15 = (TextBox)gridRow.FindControl("txtfixed_amt15");
            TextBox txtfixed_amt16 = (TextBox)gridRow.FindControl("txtfixed_amt16");
            TextBox txtfixed_amt17 = (TextBox)gridRow.FindControl("txtfixed_amt17");

            if (frmBox.Text == "FA")
            {
                txtAllow.Visible = true;
                txtAllow1.Visible = true;
                txtAllow2.Visible = true;
                txtAllow3.Visible = true;
                txtAllow4.Visible = true;
                txtAllow5.Visible = true;
                txtfixed_amt6.Visible = true;
                txtfixed_amt7.Visible = true;
                txtfixed_amt8.Visible = true;
                txtfixed_amt9.Visible = true;
                txtfixed_amt10.Visible = true;
                txtfixed_amt11.Visible = true;
                txtfixed_amt12.Visible = true;
                txtfixed_amt13.Visible = true;
                txtfixed_amt14.Visible = true;
                txtfixed_amt15.Visible = true;
                txtfixed_amt16.Visible = true;
                txtfixed_amt17.Visible = true;


            }
            else
            {
                txtAllow.Visible = false;
                txtAllow1.Visible = false;
                txtAllow2.Visible = false;
                txtAllow3.Visible = false;
                txtAllow4.Visible = false;
                txtAllow5.Visible = false;
                txtfixed_amt6.Visible = false;
                txtfixed_amt7.Visible = false;
                txtfixed_amt8.Visible = false;
                txtfixed_amt9.Visible = false;
                txtfixed_amt10.Visible = false;
                txtfixed_amt11.Visible = false;
                txtfixed_amt12.Visible = false;
                txtfixed_amt13.Visible = false;
                txtfixed_amt14.Visible = false;
                txtfixed_amt15.Visible = false;
                txtfixed_amt16.Visible = false;
                txtfixed_amt17.Visible = false;
            }

        }
    }








}