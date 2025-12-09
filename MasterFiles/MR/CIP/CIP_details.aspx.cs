using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;

public partial class MasterFiles_MR_CIP_CIP_details : System.Web.UI.Page
{
    string sfCode = string.Empty;
    string sf_name = string.Empty;
    string div_code = string.Empty;
    DataSet dsSalesForce = null;
    string strAdd = string.Empty;
    string strEdit = string.Empty;
    string strView = string.Empty;
    string strDeact = string.Empty;
    DataSet dsTerritory = null;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    int search = 0;
    DataSet dsCIP = null;
    DataSet dsListedCIP = null;
    DataSet dsListedDR = null;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        // sf_name = ddlSFCode.SelectedItem.Text;
        if (Session["sf_code"] != null && Session["sf_code"].ToString() != "")
        {
            sfCode = Session["sf_code"].ToString();
        }
        if (Session["sf_code_Temp"] != null)
        {
            sfCode = Session["sf_code_Temp"].ToString();
        }
        //if (Session["sf_code_Temp"] != null)
        //{
        //    sfCode = Session["sf_code_Temp"].ToString();
        //}

        // sf_name = ddlSFCode.SelectedItem.Text;


        if (!Page.IsPostBack)
        {
            //menu1.Title = this.Page.Title;
            //menu1.FindControl("btnBack").Visible = false;

            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            btncAdd.Focus();
            if (Session["sf_type"].ToString() == "1")
            {
                sfCode = Session["sf_code"].ToString();
                //menu1.Visible = true;
                //menu1.Title = this.Page.Title;
                UserControl_MR_Menu Usc_MR =
                (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                Divid.Controls.Add(Usc_MR);
                Usc_MR.Title = this.Page.Title;
                pnlAdmin.Visible = false;
                Usc_MR.FindControl("btnBack").Visible = false;
                //menu1.FindControl("btnBack").Visible = false;
                btnBack.Visible = false;
                ddlSFCode.SelectedIndex = 1;
                lblSelect.Visible = true;
                pnlselect.Visible = true;
                FillDoc();
                lblSelect.Visible = false;
                

            }
            else if (Session["sf_type"].ToString() == "3" || Session["sf_type"].ToString() == "")
            {

                getddlSF_Code();
                pnlAdmin.Visible = true;
                UserControl_MenuUserControl Usc_Menu =
                (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
                Divid.Controls.Add(Usc_Menu);
                Usc_Menu.Title = this.Page.Title;
                btnBack.Visible = false;
                //menu1.Visible = false;
                Session["backurl"] = "HospitalList.aspx";
                //menu1.FindControl("btnBack").Visible = false;
                Usc_Menu.FindControl("btnBack").Visible = false;
                // FillDoc();
                lblSelect.Visible = true;
                pnlselect.Visible = true;

            }
            ButtonDisable();
        }


        else
        {


            if (Session["sf_type"].ToString() == "1")
            {
                sfCode = Session["sf_code"].ToString();
                //menu1.Visible = true;
                //menu1.Title = this.Page.Title;
                UserControl_MR_Menu Usc_MR =
                (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                Divid.Controls.Add(Usc_MR);
                Usc_MR.Title = this.Page.Title;

                Usc_MR.FindControl("btnBack").Visible = false;
                FillDoc();

                lblSelect.Visible = false;
               

            }
            else if (Session["sf_type"].ToString() == "3" || Session["sf_type"].ToString() == "")
            {

                UserControl_MenuUserControl Usc_Menu =
                (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
                Divid.Controls.Add(Usc_Menu);
                Usc_Menu.Title = this.Page.Title;
                btnBack.Visible = false;
                //menu1.Visible = false;

                Usc_Menu.FindControl("btnBack").Visible = false;

            }
        }
    }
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
        CIP Lstcip = new CIP();
        dtGrid = Lstcip.getCIPDetail_DataTable(div_code);
        return dtGrid;
    }
    protected void GrdCIP_Sorting(object sender, GridViewSortEventArgs e)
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
        GrdCIP.DataSource = sortedView;
        GrdCIP.DataBind();
    }
    private void getddlSF_Code()
    {
        Territory terr = new Territory();
        dsTerritory = terr.getSFCode(div_code);
        if (dsTerritory.Tables[0].Rows.Count > 0)
        {
            ddlSFCode.DataTextField = "Sf_Name";
            ddlSFCode.DataValueField = "Sf_Code";
            ddlSFCode.DataSource = dsTerritory;
            ddlSFCode.DataBind();

            if (Session["sf_code"] == null || Session["sf_code"].ToString() == "admin")
            {
                ddlSFCode.SelectedIndex = 1;
                sfCode = ddlSFCode.SelectedValue.ToString();
                Session["sf_code_Temp"] = sfCode;
            }

        }

    }
    //protected void GrdCIP_RowCommand(object sender, GridViewCommandEventArgs e)
    //{
    //    if (e.CommandName == "Deactivate")
    //    {
    //        string id = Convert.ToString(e.CommandArgument);


    //        //Deactivate
    //        CIP cip = new CIP();
    //        int iReturn = cip.DeActivate(id);
    //        if (iReturn > 0)
    //        {
    //            // menu1.Status = "Chemists has been Deactivated Successfully";
    //            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Deactivated Successfully');</script>");
    //        }
    //        else
    //        {
    //            // menu1.Status = "Unable to Deactivate";
    //            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Unable to Deactivate');</script>");
    //        }
    //        FillDoc();
    //        lblSelect.Visible = false;
    //        pnlselect.Visible = false;
    //    }
    //}

    protected void ddlSrch_SelectedIndexChanged(object sender, EventArgs e)
    {
        search = Convert.ToInt32(ddlSrch.SelectedValue);
        txtsearch.Text = string.Empty;
        GrdCIP.PageIndex = 0;


        if (search == 2 || search == 7 || search == 8)
        {
            txtsearch.Visible = true;
            Btnsrc.Visible = true;
            ddlSrc2.Visible = false;
        }
        else
        {

            txtsearch.Visible = false;
            ddlSrc2.Visible = true;
            Btnsrc.Visible = true;
        }
        if (search == 3)
        {
            FillQual();
        }
        if (search == 4)
        {
            FillDepartment();
        }
        if (search == 5)
        {
            FillDesignation();
        }
        if (search == 6)
        {
            FillClass();
        }


    }
    private void FillQual()
    {
        CIP lstCip = new CIP();
        dsListedCIP = lstCip.FetchQualification(sfCode);
        if (dsListedCIP.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "name";
            ddlSrc2.DataValueField = "id";
            ddlSrc2.DataSource = dsListedCIP;
            ddlSrc2.DataBind();
        }

    }
    private void FillDepartment()
    {
        CIP lstCip = new CIP();
        dsListedCIP = lstCip.FetchDepartment(sfCode);
        if (dsListedCIP.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "Cip_Department_Name";
            ddlSrc2.DataValueField = "Cip_Department_Code";
            ddlSrc2.DataSource = dsListedCIP;
            ddlSrc2.DataBind();
        }

    }
    private void FillDesignation()
    {
        CIP lstCip = new CIP();
        dsListedCIP = lstCip.FetchDesignation(sfCode);
        if (dsListedCIP.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "name";
            ddlSrc2.DataValueField = "id";
            ddlSrc2.DataSource = dsListedCIP;
            ddlSrc2.DataBind();
        }

    }
    private void FillClass()
    {
        CIP lstCip = new CIP();
        dsListedCIP = lstCip.FetchClass(sfCode);
        if (dsListedCIP.Tables[0].Rows.Count > 0)
        {
            ddlSrc2.DataTextField = "Doc_ClsName";
            ddlSrc2.DataValueField = "Doc_ClsCode";
            ddlSrc2.DataSource = dsListedCIP;
            ddlSrc2.DataBind();
        }

    }


    protected void Btnsrc_Click(object sender, EventArgs e)
    {
        CIP LstCIP = new CIP();
        search = Convert.ToInt32(ddlSrch.SelectedValue);

        for (int i = 1; i < ddlSFCode.Items.Count; i++)
        {
            if (Session["sf_code_Temp"] != null)
            {
                sfCode = Session["sf_code_Temp"].ToString();
            }
            else
            {
                sfCode = Session["sf_code"].ToString();
            }
            if (ddlSFCode.Items[i].Value == sfCode)
            {
                ddlSFCode.SelectedIndex = i;

            }
        }

        if (search == 1)
        {
            dsCIP = LstCIP.getciprecordall(sfCode, div_code);
            if (dsCIP.Tables[0].Rows.Count > 0)
            {

                GrdCIP.Visible = true;
                GrdCIP.Visible = true;
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }
            else
            {
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }
        }
        else if (search == 2)
        {
            if (Session["div_code"].ToString() == "46")
            {
                dsCIP = LstCIP.getciprecordnameApex(sfCode, div_code, txtsearch.Text);
            }
            else
            {
                dsCIP = LstCIP.getciprecordname(sfCode, div_code, txtsearch.Text);
            }

            if (dsCIP.Tables[0].Rows.Count > 0)
            {

                GrdCIP.Visible = true;
                GrdCIP.Visible = true;
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }
            else
            {
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }

        }
        else if (search == 3)
        {
            if (Session["div_code"].ToString() == "46")
            {
                dsCIP = LstCIP.getciprecordqualApex(sfCode, div_code, ddlSrc2.SelectedValue);
            }
            else
            {
               
                dsCIP = LstCIP.getciprecordqual(sfCode, div_code, ddlSrc2.SelectedValue);
            }

            if (dsCIP.Tables[0].Rows.Count > 0)
            {

                GrdCIP.Visible = true;
                GrdCIP.Visible = true;
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }
            else
            {
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }

        }
        else if (search == 4)
        {
            if (Session["div_code"].ToString() == "46")
            {
                dsCIP = LstCIP.getciprecorddepartApex(sfCode, div_code, ddlSrc2.SelectedValue);
            }
            else
            {
                dsCIP = LstCIP.getciprecorddepart(sfCode, div_code, ddlSrc2.SelectedValue);
            }
            if (dsCIP.Tables[0].Rows.Count > 0)
            {

                GrdCIP.Visible = true;
                GrdCIP.Visible = true;
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }
            else
            {
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }

        }
        else if (search == 5)
        {
            if (Session["div_code"].ToString() == "46")
            {
                dsCIP = LstCIP.getciprecorddesigApex(sfCode, div_code, ddlSrc2.SelectedValue);
            }
            else
            {
                dsCIP = LstCIP.getciprecorddesig(sfCode, div_code, ddlSrc2.SelectedValue);
            }
            if (dsCIP.Tables[0].Rows.Count > 0)
            {

                GrdCIP.Visible = true;
                GrdCIP.Visible = true;
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }
            else
            {
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }

        }
        else if (search == 6)
        {
            if (Session["div_code"].ToString() == "46")
            {
                dsCIP = LstCIP.getciprecordclassApex(sfCode, div_code, ddlSrc2.SelectedValue);
            }
            else
            {
                dsCIP = LstCIP.getciprecordclass(sfCode, div_code, ddlSrc2.SelectedValue);
            }
            if (dsCIP.Tables[0].Rows.Count > 0)
            {

                GrdCIP.Visible = true;
                GrdCIP.Visible = true;
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }
            else
            {
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }

        }
        else if (search == 7)
        {
            if (Session["div_code"].ToString() == "46")
            {
                dsCIP = LstCIP.getciprecordhospitalApex(sfCode, div_code, txtsearch.Text);
            }
            else
            {
                dsCIP = LstCIP.getciprecordhospitalname(sfCode, div_code, txtsearch.Text);
            }

            if (dsCIP.Tables[0].Rows.Count > 0)
            {

                GrdCIP.Visible = true;
                GrdCIP.Visible = true;
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }
            else
            {
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }

        }
        else if (search == 8)
        {
            if (Session["div_code"].ToString() == "46")
            {
                dsCIP = LstCIP.getciprecordTerritoryApex(sfCode, div_code, txtsearch.Text);
            }
            else
            {
                dsCIP = LstCIP.getciprecordterritoryname(sfCode, div_code, txtsearch.Text);
            }

            if (dsCIP.Tables[0].Rows.Count > 0)
            {

                GrdCIP.Visible = true;
                GrdCIP.Visible = true;
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }
            else
            {
                GrdCIP.DataSource = dsCIP;
                GrdCIP.DataBind();
            }

        }

        lblSelect.Visible = false;
        pnlselect.Visible = false;
    }
    private void FillDoc()
    {

        ListedDR LstDoc = new ListedDR();
        for (int i = 1; i < ddlSFCode.Items.Count; i++)
        {
            if (Session["sf_code_Temp"] != null)
            {
                sfCode = Session["sf_code_Temp"].ToString();
            }
            else
            {
                sfCode = Session["sf_code"].ToString();
            }
            if (ddlSFCode.Items[i].Value == sfCode)
            {
                ddlSFCode.SelectedIndex = i;

            }
        }
        if (Session["div_code"].ToString() == "46")
        {
            dsCIP = LstDoc.getciprecordApex(sfCode, div_code);
        }
        else
        {
            dsCIP = LstDoc.getciprecord1(sfCode, div_code);
        }

        if (dsCIP.Tables[0].Rows.Count > 0)
        {

            GrdCIP.Visible = true;
            GrdCIP.Visible = true;
            GrdCIP.DataSource = dsCIP;
            GrdCIP.DataBind();
        }
        else
        {
            GrdCIP.DataSource = dsCIP;
            GrdCIP.DataBind();
        }
    }
    protected void GrdCIP_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GrdCIP.PageIndex = e.NewPageIndex;
        //sCmd = Session["GetCmdArgChar"].ToString();
        CIP LstCIP = new CIP();

        //if (sCmd == "All")
        //{
        FillDoc();
        //}
        //else if (sCmd != "")
        //{
        //FillDoc(sCmd);
        //}
        //else if (txtsearch.Text != "")
        //{
        // dsCIP = LstCIP.getListedCipforName(sfCode, txtsearch.Text);
        if (dsCIP.Tables[0].Rows.Count > 0)
        {
            GrdCIP.Visible = true;
            //dlAlpha.Visible = true;
            GrdCIP.DataSource = dsCIP;
            GrdCIP.DataBind();
        }
        else
        {
            //dlAlpha.Visible = false;
            GrdCIP.DataSource = dsCIP;
            GrdCIP.DataBind();
        }
    }



    protected void btnBack_Click(object sender, EventArgs e)
    {

    }
    protected void Alpha_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        try
        {
            sfCode = ddlSFCode.SelectedValue;
            Session["sf_code_Temp"] = sfCode;

            Session["sfName"] = ddlSFCode.SelectedItem.Text;
            FillDoc();

        }
        catch (Exception ex)
        {

        }
        lblSelect.Visible = false;
        pnlselect.Visible = false;

    }

    protected void ButtonDisable()
    {
        try
        {
            if (Session["sf_type"].ToString() == "1")
            {
                AdminSetup adm = new AdminSetup();
                dsSalesForce = adm.Get_Admin_FieldForce_Setup(sfCode, div_code);
                if (dsSalesForce.Tables[0].Rows.Count > 0)
                {
                    strAdd = dsSalesForce.Tables[0].Rows[0]["CIP_Add_Option"].ToString();
                    if (strAdd == "1")
                    {
                        btncAdd.Visible = false;
                    }
                    strEdit = dsSalesForce.Tables[0].Rows[0]["CIP_Edit_Option"].ToString();
                    if (Session["div_code"].ToString() == "46")
                    {
                        if (strEdit == "1")
                        {
                            btnEdit.Visible = false;
                            GrdCIP.Columns[7].Visible = false;
                            GrdCIP.Columns[8].Visible = false;
                        }
                        else
                        {
                            GrdCIP.Columns[7].Visible = false;
                            GrdCIP.Columns[8].Visible = true;

                        }

                    }
                    else
                    {
                        if (strEdit == "1")
                        {
                            btnEdit.Visible = false;
                            GrdCIP.Columns[7].Visible = false;
                            GrdCIP.Columns[8].Visible = false;
                        }
                        else
                        {
                            GrdCIP.Columns[7].Visible = true;
                            GrdCIP.Columns[8].Visible = false;


                        }

                    }
                  

                    strDeact = dsSalesForce.Tables[0].Rows[0]["CIP_Deactivate_Option"].ToString();
                    if (strDeact == "1")
                    {
                        btnDeAc.Visible = false;
                        //GrdCIP.Columns[7].Visible = false;
                    }

                    strView = dsSalesForce.Tables[0].Rows[0]["CIP_Reactivate_Option"].ToString();
                    if (strView == "1")
                    {
                        //GrdCIP.Columns[6].Visible = false;
                    }
                    strView = dsSalesForce.Tables[0].Rows[0]["Class_Reactivate_Option"].ToString();
                    if (strView == "1")
                    {
                        btnReAc.Visible = false;
                    }

                }
            }
            else
            {
                if (Session["div_code"].ToString() == "46")
                {
                    GrdCIP.Columns[7].Visible = false;
                    GrdCIP.Columns[8].Visible = true;
                }
                else
                {
                    GrdCIP.Columns[7].Visible = true;
                    GrdCIP.Columns[8].Visible = false;

                }
            }
        }
        catch (Exception ex)
        {

        }
    }


    protected void btnCAdd_Click(object sender, EventArgs e)
    {
        if(Session["div_code"].ToString()=="46")
        {
            Response.Redirect("CIP_Add_Apex.aspx");
        }
        else
        {
            Response.Redirect("CIP_Add.aspx");
        }

       
    }
    protected void btnEdit_Click(object sender, EventArgs e)
    {
        Response.Redirect("CIP_Edit.aspx");
    }
    protected void btnDeAc_Click(object sender, EventArgs e)
    {
        //sfCode = ddlSFCode.SelectedValue;
        //Session["sf_code"] = sfCode;
        //Session["sfName"] = ddlSFCode.SelectedItem.Text;
        Response.Redirect("CIP_Deactivate.aspx");
    }
    protected void btnReAc_Click(object sender, EventArgs e)
    {
        Response.Redirect("CIP_Reactivate.aspx");
    }
}