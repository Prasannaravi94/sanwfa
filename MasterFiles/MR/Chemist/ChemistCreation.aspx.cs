using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;

public partial class MasterFiles_MR_Chemist_ChemistCreation : System.Web.UI.Page
{
    DataSet dsChemist = null;
    DataSet dsHosDivision = null;
    DataSet dsHosp = null;
    string sf_code = string.Empty;
    string Chemists_Name = string.Empty;
    string Chemists_Address1 = string.Empty;
    string Chemists_Contact = string.Empty;
    string Chemists_Phone = string.Empty;
    string Chemists_Terr = string.Empty;
    string Chemists_Cat = string.Empty;
    string Chemists_Code = string.Empty;
    string div_code = string.Empty;
    int iCnt = -1;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataSet dschemstk = new DataSet();
    string chemist = string.Empty;
    int time;
    int iIndex = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        if (Session["sf_type"].ToString() == "1")
        {
            sf_code = Session["sf_code"].ToString();
          //  menu1.Visible = true;
            UserControl_MR_Menu Usc_MR =
           (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
            Divid.Controls.Add(Usc_MR);
            SalesForce sales = new SalesForce();
            dschemstk = sales.getchmstk(div_code);
            if (dschemstk.Tables[0].Rows.Count > 0)
            {
                chemist = dschemstk.Tables[0].Rows[0]["C_N"].ToString();
                if (chemist == "Y")
                {
                    Usc_MR.Title = dschemstk.Tables[0].Rows[0]["C_Name"].ToString() + " " + "Creation";
                }
                else
                {
                    Usc_MR.Title = this.Page.Title;
                }
            }
            lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                                 "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                                  "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
            btnBack.Visible = false;

        }
        else
        {
            sf_code = Session["sf_code"].ToString();
            if (Session["sf_code_Temp"] != null)
            {
                sf_code = Session["sf_code_Temp"].ToString();
            }
            UserControl_MenuUserControl Usc_Menu =
         (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
            Divid.Controls.Add(Usc_Menu);
            // menu1.Visible = false;
            Session["backurl"] = "ChemistList.aspx";
            SalesForce sales = new SalesForce();
            dschemstk = sales.getchmstk(div_code);
            if (dschemstk.Tables[0].Rows.Count > 0)
            {
                chemist = dschemstk.Tables[0].Rows[0]["C_N"].ToString();
                if (chemist == "Y")
                {
                    Usc_Menu.Title = dschemstk.Tables[0].Rows[0]["C_Name"].ToString() + " " + "Creation";
                }
                else
                {
                    Usc_Menu.Title = this.Page.Title;
                }
            }
            btnBack.Visible = false;
            lblTerrritory.Text = "( " + "<span style='font-weight: bold;color:Maroon;'>For " + Session["sfName"] + " </span>" + " - " +
                              "<span style='font-weight: bold;color:Maroon;'> " + Session["sf_Designation_Short_Name"] + " </span>" + " - " +
                               "<span style='font-weight: bold;color:Maroon;'>  " + Session["sf_HQ"] + "</span>" + " )";
        }
        //sf_code = Session["sf_code"].ToString();
        if (!Page.IsPostBack)
        {
            Session["backurl"] = "ChemistList.aspx";
            // menu1.Title = this.Page.Title;
            //SalesForce sales = new SalesForce();
            //dschemstk = sales.getchmstk(div_code);
            //if (dschemstk.Tables[0].Rows.Count > 0)
            //{
            //    chemist = dschemstk.Tables[0].Rows[0]["C_N"].ToString();
            //    if (chemist == "Y")
            //    {
            //        menu1.Title = dschemstk.Tables[0].Rows[0]["C_Name"].ToString() + " " + "Creation";
            //    }
            //    else
            //    {
            //        menu1.Title = this.Page.Title;
            //    }
            //}
            FillChemist();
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

    protected void grdChemist_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            e.Row.Attributes.Add("onmouseover", "this.className='highlight_clr'");
            e.Row.Attributes.Add("onmouseout", "this.className='normal'");
        }
    }
    protected DataSet FillCheckBoxList()
    {
        SubDivision dv = new SubDivision();
        dsHosDivision = dv.gethoscode(sf_code);
        return dsHosDivision;
    }
    private void FillChemist()
    {
        Chemist chem = new Chemist();
        iCnt = chem.RecordCount(sf_code);
        ViewState["iCnt"] = iCnt.ToString();

        dsChemist = chem.getEmptyChemist();
        if (dsChemist.Tables[0].Rows.Count > 0)
        {
            grdChemist.Visible = true;
            grdChemist.DataSource = dsChemist;
            grdChemist.DataBind();
        }
        else
        {
            grdChemist.DataSource = dsChemist;
            grdChemist.DataBind();
        }
    }

    protected DataSet FillTerritory()
    {
        ListedDR lstDR = new ListedDR();
        dsChemist = lstDR.FetchTerritory(sf_code);
        return dsChemist;
    }
    protected void Hospitalcode_SelectedIndexChanged(object sender, EventArgs e)
    {

        string name1 = "";
        string id1 = "";
        GridViewRow gv = (GridViewRow)((Control)sender).NamingContainer;
        CheckBoxList check = (CheckBoxList)gv.FindControl("Hospital_Code");
        TextBox txthospital = (TextBox)gv.FindControl("TextBox1");
        HiddenField hdnhospitalId = (HiddenField)gv.FindControl("hdnhospitalId");
        txthospital.Text = "";
        hdnhospitalId.Value = "";
        for (int i = 0; i < check.Items.Count; i++)
        {
            if (check.Items[i].Selected)
            {
                name1 += check.Items[i].Text + ",";
                id1 += check.Items[i].Value + ",";
            }
        }
        txthospital.Text = name1.Replace("/", "").Replace("<", "").Replace("span", "").Replace("style", "").
             Replace("=", "").Replace("color", "").Replace(":", "").Replace("red", "").Replace(";", "").Replace("font", "").
             Replace("-", "").Replace("weight", "").Replace("bold", "").Replace(">", "");

        //hdnhospitalId.Value = id1.TrimEnd(',');
    }


    protected void btnSave_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        int iReturn = -1;
        foreach (GridViewRow gridRow in grdChemist.Rows)
        {
            Label lbl_Chemist_Code = (Label)gridRow.Cells[1].FindControl("Chemists_Code");
            Chemists_Code = lbl_Chemist_Code.Text.ToString();
            TextBox txt_Chemist_Name = (TextBox)gridRow.Cells[2].FindControl("Chemists_Name");
            Chemists_Name = txt_Chemist_Name.Text.ToString();
            TextBox txt_chemist_address = (TextBox)gridRow.Cells[3].FindControl("Chemists_Address1");
            Chemists_Address1 = txt_chemist_address.Text.ToString().Replace("'", " ");

            DropDownList ddl_Terr = (DropDownList)gridRow.Cells[5].FindControl("ddlTerr");
            Chemists_Terr = ddl_Terr.SelectedValue.ToString();
            DropDownList ddl_Cat = (DropDownList)gridRow.Cells[4].FindControl("ddlCat");
            Chemists_Cat = ddl_Cat.SelectedValue.ToString();

            Chemist chemi = new Chemist();
            DataSet dschemist_Admin = chemi.getChemist_Allow_Admin(div_code);
            DataSet dschemist_Count = chemi.getChemist_Count(sf_code, div_code);
            CheckBoxList check = (CheckBoxList)gridRow.Cells[6].FindControl("Hospital_Code");
            if (dschemist_Count.Tables[0].Rows[0][0].ToString() == dschemist_Admin.Tables[0].Rows[0][0].ToString())
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Message", " alert('Cannot enter more than " + dschemist_Admin.Tables[0].Rows[0][0].ToString() + " Pharmacy');", true);

            }

            else
            {

                if ((Chemists_Name.Trim().Length > 0) && (Chemists_Terr.Trim().Length > 0))
                {
                    // Add New Listed Doctor   
                    if (Session["sf_code_Temp"] != null)
                    {
                        sf_code = Session["sf_code_Temp"].ToString();
                    }
                    else if (Session["sf_code"] != null)
                    {
                        sf_code = Session["sf_code"].ToString();
                    }
                    //foreach (GridViewRow gv in grdChemist.Rows)
                    //{
                        string Hospital_Code = string.Empty;
                        //string Hospital_Name = string.Empty;

                    
                        for (int i = 0; i < check.Items.Count; i++)
                        {
                            if (check.Items[i].Selected)
                            {
                                Hospital_Code = Hospital_Code + check.Items[i].Value + ",";
                                //Hospital_Name = Hospital_Name + check.Items[i].Text + ",";
                            }

                        }

                        Chemist chem = new Chemist();
                        iReturn = chem.RecordAdd(Chemists_Name, Chemists_Address1, Chemists_Contact, Chemists_Phone, Chemists_Terr, Chemists_Cat, Hospital_Code, sf_code);
                        if (iReturn > 0)
                        {
                            //menu1.Status = "Chemists Created Successfully!!";
                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Created Successfully');</script>");
                            FillChemist();
                        }
                        else if (iReturn == -2)
                        {
                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Pharmacy Name Already Exist');</script>");

                        }

                    //}

                }

            }

        }
    }

    protected void grdChemist_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblSNo = (Label)e.Row.FindControl("lblSNo");
            lblSNo.Text = Convert.ToString(Convert.ToInt32(lblSNo.Text) + Convert.ToInt32(ViewState["iCnt"].ToString()));

            Label Chemist_Code = (Label)e.Row.FindControl("Chemists_Code");

            CheckBoxList check = (CheckBoxList)e.Row.FindControl("Hospital_Code");
            TextBox txthosName = (TextBox)e.Row.FindControl("TextBox1");
            HiddenField hdnSubDivisionId = (HiddenField)e.Row.FindControl("hdnhospitalId");
            //txthosName.Text = "";
            //hdnSubDivisionId.Value = "";
            SalesForce dv = new SalesForce();
            dsHosp = dv.gethoscode_Selected(div_code, sf_code, Chemist_Code.Text);

            // DataTable dtDiv = new DataTable();
            string strDiv = dsHosp.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
            string[] strDivSplit = strDiv.Split(',');
            //if (strDiv == "")
            //{
            //    TextBox1.Text = "NIL";
            //}
            foreach (string strsubdv in strDivSplit)
            {
                if (strsubdv.ToString() != "")
                {

                    dsHosDivision.Tables[0].DefaultView.RowFilter = "Hospital_Code in ('" + strsubdv + "')";
                    DataTable dtDiv = dsHosDivision.Tables[0].DefaultView.ToTable();
                    //  txthosName.Text += dtDiv.Rows[0].ItemArray.GetValue(1).ToString() + ",";
                }

                string[] strchkdiv;
                strchkdiv = txthosName.Text.Split(',');
                foreach (string chkdiv in strchkdiv)
                {
                    for (iIndex = 0; iIndex < check.Items.Count; iIndex++)
                    {
                        if (chkdiv.Trim() == check.Items[iIndex].Text.Trim())
                        {
                            check.Items[iIndex].Selected = true;

                        }

                    }
                }
            }
        }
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
                chemist = dschemstk.Tables[0].Rows[0]["C_N"].ToString();
                if (chemist == "Y")
                {
                    e.Row.Cells[1].Text = dschemstk.Tables[0].Rows[0]["C_Name"].ToString();
                }
            }
        }
    }    

    protected void btnClear_Click(object sender, EventArgs e)
    {
        FillChemist(); 
    }
    protected void btnBack_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        try
        {
            Server.Transfer("ChemistList.aspx");
        }
        catch (Exception ex)
        {

        }
    }

    protected DataSet FillCategory()
    {
        Chemist chem = new Chemist();
        dsChemist = chem.FetchCategory(sf_code);
        return dsChemist;
    }
}