using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Drawing.Imaging;
using DBase_EReport;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI.HtmlControls;

public partial class MIS_Reports_Statusview_Prd_Camp : System.Web.UI.Page
{
    string div_code = string.Empty;
    DataSet dsSalesForce = null;
    DataSet dsDoc = null;
    DataSet dsDoc1 = null;
    DataSet dsDoc2 = null;
    DataSet dsDivision = null;
    DataSet dsdiv = null;
    string tot_dr = string.Empty;
    string total_doc = string.Empty;
    string tot_FWD = string.Empty;
    string tot_dcr_dr = string.Empty;
    string tot_dr1 = string.Empty;
    string total_doc1 = string.Empty;
    string tot_dr2 = string.Empty;
    string total_doc2 = string.Empty;
    string sCurrentDate = string.Empty;
    string sf_code = string.Empty;
    string sf_type = string.Empty;
    string sfcsts = string.Empty;
    string MultiSf_Code = string.Empty;
    int mode = -1;
    string strSf_Code = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    string sfcodeid = string.Empty;
    string divcodeid = string.Empty;
    string total_doc_reg = string.Empty;
    string tot_dr_draft = string.Empty;

    DB_EReporting db = new DB_EReporting();
    string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
    string sProc_Name = "";
    DataTable dtrowClr = new DataTable();
    protected void Page_Load(object sender, EventArgs e)
    {
        sf_code = Session["sf_code"].ToString();
        sf_type = Session["sf_type"].ToString();

        if (sf_type == "2")
        {
        }

        if (sf_type == "3")
        {
            div_code = Session["division_code"].ToString();
        }
        else
        {
            div_code = Session["div_code"].ToString();
        }

        if (div_code.Contains(','))
        {
            div_code = div_code.Remove(div_code.Length - 1);
        }
        if (!Page.IsPostBack)
        {
            if (Session["sf_type"].ToString() == "1")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MR_Menu c1 =
               (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
                //FillMRManagers();
                FillMR();
                ddlFieldForce.SelectedValue = sf_code;
                lblFilter.Visible = false;
                txtNew.Visible = false;
                linkcheck.Visible = false;
            }

            else if (Session["sf_type"].ToString() == "2")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MGR_Menu c1 =
               (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
                //FillMRManagers();
                FillMR();
            }
            else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                div_code = Session["division_code"].ToString();
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                UserControl_pnlMenu c1 =
               (UserControl_pnlMenu)LoadControl("~/UserControl/pnlMenu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
                // FillMRManagers();
                FillManagers();
            }
            Filldiv();

            //menu1.Title = this.Page.Title;
            //ServerStartTime = DateTime.Now;
            //base.OnPreInit(e);
            //menu1.FindControl("btnBack").Visible = false;
            //FillManagers();
        }
        else
        {
            if (Session["sf_type"].ToString() == "2")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MGR_Menu c1 =
               (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
                //FillMRManagers();
                //FillMR();
            }
            else if (Session["sf_type"].ToString() == "1")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MR_Menu c1 =
               (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
                //FillMRManagers();
                //FillMR();
            }
            else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                div_code = Session["division_code"].ToString();
                if (div_code.Contains(','))
                {
                    div_code = div_code.Remove(div_code.Length - 1);
                }
                UserControl_pnlMenu c1 =
               (UserControl_pnlMenu)LoadControl("~/UserControl/pnlMenu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
                // FillMRManagers();
                //FillManagers();
            }
            //Filldiv();

            //menu1.Title = this.Page.Title;
            //ServerStartTime = DateTime.Now;
            //base.OnPreInit(e);
            //menu1.FindControl("btnBack").Visible = false;
            //FillManagers();
        }
        FillColor();
    }

    private void Filldiv()
    {
        Division dv = new Division();
        //if (sf_type == "3")
        {
            string[] strDivSplit = div_code.Split(',');
            foreach (string strdiv in strDivSplit)
            {
                if (strdiv != "")
                {
                    dsdiv = dv.getDivisionHO(strdiv);
                    ListItem liTerr = new ListItem();
                    liTerr.Value = dsdiv.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                    liTerr.Text = dsdiv.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                    ddlDivision.Items.Add(liTerr);
                }
            }
        }
    }

    private void FillMR()
    {
        SalesForce sf = new SalesForce();
        //dsSalesForce = sf.SalesForceList_New_GetMr(div_code, sf_code);
        dsSalesForce = sf.UserList_Hierarchy(div_code, sf_code);
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataValueField = "SF_Code";
            ddlFieldForce.DataTextField = "Sf_Name";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();
        }
    }

    protected void linkcheck_Click(object sender, EventArgs e)
    {
       
        if (Session["sf_type"].ToString() == "2")
        {
            FillMR();
        }
        else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
        {
            FillManagers();
        }
        //if (ddlmode.SelectedValue == "11")
        //{
        //    FillAllUsers();
        //    FillColor();
        //}
        ddlFieldForce.Visible = true;
        linkcheck.Visible = false;
        txtNew.Visible = true;
        btnGo.Enabled = true;

    }

    protected void ddlDivision_SelectedIndexChanged(object sender, EventArgs e)
    {
        GrdFixation_Geo.Visible = false;
        FillManagers();
        FillColor();
    }
    //protected void ddlmode_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    if (ddlmode.SelectedValue == "11")
    //    {
    //        FillAllUsers();
    //        FillColor();
    //    }
    //    else
    //    {
    //        FillManagers();
    //        FillColor();
    //    }
            
    //}
    //private void FillAllUsers()
    //{
    //    SalesForce sf = new SalesForce();

    //    //if (ddlFFType.SelectedValue.ToString() == "1")
    //    //{
    //    //    ddlAlpha.Visible = false;
    //    //    dsSalesForce = sf.UserList_Hierarchy(ddlDivision.SelectedValue.ToString(), "admin");
    //    //}
    //    //else if (ddlFFType.SelectedValue.ToString() == "0")
    //    //{
    //    //    FillSF_Alpha();
    //    //    ddlAlpha.Visible = true;
    //    //    dsSalesForce = sf.UserList_Alpha(ddlDivision.SelectedValue.ToString(), "admin");
    //    //}
    //    dsSalesForce = sf.Hirarchy_UserList_All(ddlDivision.SelectedValue.ToString(), "admin");
    //    if (dsSalesForce.Tables[0].Rows.Count > 0)
    //    {
    //        ddlFieldForce.DataTextField = "sf_name";
    //        ddlFieldForce.DataValueField = "sf_code";
    //        ddlFieldForce.DataSource = dsSalesForce;
    //        ddlFieldForce.DataBind();

    //        ddlSF.DataTextField = "des_color";
    //        ddlSF.DataValueField = "sf_code";
    //        ddlSF.DataSource = dsSalesForce;
    //        ddlSF.DataBind();

    //    }
    //}

    private void FillManagers()
    {
        SalesForce sf = new SalesForce();
       
        //if (ddlFFType.SelectedValue.ToString() == "1")
        //{
        //    ddlAlpha.Visible = false;
        //    dsSalesForce = sf.UserList_Hierarchy(ddlDivision.SelectedValue.ToString(), "admin");
        //}
        //else if (ddlFFType.SelectedValue.ToString() == "0")
        //{
        //    FillSF_Alpha();
        //    ddlAlpha.Visible = true;
        //    dsSalesForce = sf.UserList_Alpha(ddlDivision.SelectedValue.ToString(), "admin");
        //}
        dsSalesForce = sf.UserList_Hierarchy(ddlDivision.SelectedValue.ToString(), "admin");
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();

            ddlSF.DataTextField = "des_color";
            ddlSF.DataValueField = "sf_code";
            ddlSF.DataSource = dsSalesForce;
            ddlSF.DataBind();

        }
    }
    //private void FillSF_Alpha()
    //{
    //    SalesForce sf = new SalesForce();
    //    dsSalesForce = sf.getSalesForcelist_Alphabet(ddlDivision.SelectedValue.ToString());
    //    if (dsSalesForce.Tables[0].Rows.Count > 0)
    //    {
    //        ddlAlpha.DataTextField = "sf_name";
    //        ddlAlpha.DataValueField = "val";
    //        ddlAlpha.DataSource = dsSalesForce;
    //        ddlAlpha.DataBind();
    //        ddlAlpha.SelectedIndex = 0;
    //    }
    //}

    protected void ddlAlpha_SelectedIndexChanged(object sender, EventArgs e)
    {

        SalesForce sf = new SalesForce();
        dsSalesForce = sf.UserList_Alphasearch(ddlDivision.SelectedValue.ToString(), "admin", "");
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();

            ddlSF.DataTextField = "des_color";
            ddlSF.DataValueField = "sf_code";
            ddlSF.DataSource = dsSalesForce;
            ddlSF.DataBind();

        }
        FillColor();

    }

    //protected void ddlFFType_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    lblFF.Text = "Field Force";
    //    FillManagers();
    //    FillColor();
    //}

    private void FillColor()
    {
        int j = 0;

        foreach (ListItem ColorItems in ddlSF.Items)
        {
            //ddlFieldForce.Items[j].Selected = true;

            string bcolor = "#" + ColorItems.Text;
            ddlFieldForce.Items[j].Attributes.Add("style", "background-color:" + bcolor);

            j = j + 1;

        }
    }
    protected void btnGo_Click(object sender, EventArgs e)
    {
        if (ddlmode.SelectedValue == "5")
        {
            GrdFixation_Geo.Visible = true;
            tbl.Visible = false;
            lblNoRecord.Visible = false;

            FillReport_Geo();
        }
        else if (ddlmode.SelectedValue == "11")
        {
            linkDetail.Visible = false;
            linkDetail.Attributes.Add("href", "javascript:showModalPopUp_VC('" + ddlFieldForce.SelectedValue.ToString() + "', '" + ddlFieldForce.SelectedItem.ToString() + "', '" + "" + "', '" + "" + "', '" + ddlDivision.SelectedValue.ToString() + "')");
            FillSalesForce();
        }
        else
        {
            GrdFixation_Geo.Visible = false;
            tbl.Visible = true;

            FillSalesForce();
        }
    }


    private void FillSalesForce()
    {
        string sURL = string.Empty;

        tbl.Rows.Clear();
        //doctor_total = 0;
        DB_EReporting db_ER = new DB_EReporting();
        string strQry = string.Empty;

        SalesForce sf = new SalesForce();

        if (Session["sf_type"].ToString() == "1")
        {
            sfcodeid = Session["sf_code"].ToString();
            divcodeid = Session["div_code"].ToString();

            strQry = "select Sf_Code,sf_HQ + '(' + Sf_Name + ')' As sf_Name, sf_type, sf_Designation_Short_Name, Sf_HQ  from mas_salesforce where sf_code='" + sfcodeid + "'  ";
            dsSalesForce = db_ER.Exec_DataSet(strQry);
        }
        else
        {
            sfcodeid = ddlFieldForce.SelectedValue.ToString();
            divcodeid = ddlDivision.SelectedValue.ToString();



            if (ddlmode.SelectedValue == "3")
            {
                dsSalesForce = sf.SalesForceListMgrGet_MgrOnly(divcodeid, sfcodeid);
            }
            else
            {
                // dsSalesForce = sf.sp_UserList_getMR_Doc_List(ddlDivision.SelectedValue.ToString(), ddlFieldForce.SelectedValue.ToString());

                strQry = "EXEC sp_get_Rep_DivCode '" + divcodeid + "', '" + sfcodeid + "' ";
                dsSalesForce = db_ER.Exec_DataSet(strQry);
            }
        }




        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            TableRow tr_header = new TableRow();
            tr_header.BorderStyle = BorderStyle.Solid;
            tr_header.BorderWidth = 1;

            tr_header.BackColor = System.Drawing.Color.FromName("#0097AC");
            tr_header.Style.Add("Color", "White");
            tr_header.BorderColor = System.Drawing.Color.Black;

            TableCell tc_SNo = new TableCell();
            tc_SNo.BorderStyle = BorderStyle.Solid;
            tc_SNo.BorderWidth = 1;
            tc_SNo.Width = 50;
            tc_SNo.RowSpan = 1;
            Literal lit_SNo =
                new Literal();
            lit_SNo.Text = "<center>S.No</center>";
            tc_SNo.BorderColor = System.Drawing.Color.Black;
            tc_SNo.Controls.Add(lit_SNo);
            tc_SNo.Style.Add("font-family", "Calibri");
            tc_SNo.Style.Add("font-size", "10pt");
            tc_SNo.Attributes.Add("Class", "rptCellBorder");
            tr_header.Cells.Add(tc_SNo);

            TableCell tc_DR_Code = new TableCell();
            tc_DR_Code.BorderStyle = BorderStyle.Solid;
            tc_DR_Code.BorderWidth = 1;
            tc_DR_Code.Width = 400;
            tc_DR_Code.RowSpan = 1;
            Literal lit_DR_Code = new Literal();
            lit_DR_Code.Text = "<center>SF Code</center>";
            tc_DR_Code.Controls.Add(lit_DR_Code);
            tc_DR_Code.Style.Add("font-family", "Calibri");
            tc_DR_Code.Style.Add("font-size", "10pt");
            tc_DR_Code.Attributes.Add("Class", "rptCellBorder");
            tc_DR_Code.BorderColor = System.Drawing.Color.Black;
            tc_DR_Code.Visible = false;
            tr_header.Cells.Add(tc_DR_Code);

            TableCell tc_DR_Name = new TableCell();
            tc_DR_Name.BorderStyle = BorderStyle.Solid;
            tc_DR_Name.BorderWidth = 1;
            tc_DR_Name.Width = 200;
            tc_DR_Name.RowSpan = 1;
            Literal lit_DR_Name = new Literal();
            lit_DR_Name.Text = "<center>Fieldforce&nbspName</center>";
            tc_DR_Name.BorderColor = System.Drawing.Color.Black;
            tc_DR_Name.Style.Add("font-family", "Calibri");
            tc_DR_Name.Style.Add("font-size", "10pt");
            tc_DR_Name.Attributes.Add("Class", "rptCellBorder");
            tc_DR_Name.Controls.Add(lit_DR_Name);
            tr_header.Cells.Add(tc_DR_Name);


            TableCell tc_DR_HQ = new TableCell();
            tc_DR_HQ.BorderStyle = BorderStyle.Solid;
            tc_DR_HQ.BorderWidth = 1;
            tc_DR_HQ.Width = 100;
            tc_DR_HQ.RowSpan = 1;
            Literal lit_DR_HQ = new Literal();
            lit_DR_HQ.Text = "<center>HQ</center>";
            tc_DR_HQ.BorderColor = System.Drawing.Color.Black;
            tc_DR_HQ.Style.Add("font-family", "Calibri");
            tc_DR_HQ.Style.Add("font-size", "10pt");
            tc_DR_HQ.Attributes.Add("Class", "rptCellBorder");
            tc_DR_HQ.Controls.Add(lit_DR_HQ);
            tr_header.Cells.Add(tc_DR_HQ);


            TableCell tc_DR_Des = new TableCell();
            tc_DR_Des.BorderStyle = BorderStyle.Solid;
            tc_DR_Des.BorderWidth = 1;
            tc_DR_Des.Width = 80;
            tc_DR_Des.RowSpan = 1;
            Literal lit_DR_Des = new Literal();
            lit_DR_Des.Text = "<center>Designation</center>";
            tc_DR_Des.BorderColor = System.Drawing.Color.Black;
            tc_DR_Des.Style.Add("font-family", "Calibri");
            tc_DR_Des.Style.Add("font-size", "10pt");
            tc_DR_Des.Attributes.Add("Class", "rptCellBorder");
            tc_DR_Des.Controls.Add(lit_DR_Des);
            tr_header.Cells.Add(tc_DR_Des);

            TableCell tc_status = new TableCell();
            tc_status.BorderStyle = BorderStyle.Solid;
            tc_status.BorderWidth = 1;
            tc_status.Width = 80;
            tc_status.RowSpan = 1;
            Literal lit_status = new Literal();
            if (ddlmode.SelectedValue == "5")
            {
                lit_status.Text = "<center>No.of.Lst.drs</center>";
            }
            else
            {
                lit_status.Text = "<center>Status</center>";
            }
            tc_status.BorderColor = System.Drawing.Color.Black;
            tc_status.Attributes.Add("Class", "rptCellBorder");
            tc_status.Style.Add("font-family", "Calibri");
            tc_status.Style.Add("font-size", "10pt");
            tc_status.Controls.Add(lit_status);
            tr_header.Cells.Add(tc_status);

            if (ddlmode.SelectedValue == "11")
            {
                TableCell tc_reg = new TableCell();
                tc_reg.BorderStyle = BorderStyle.Solid;
                tc_reg.BorderWidth = 1;
                tc_reg.Width = 80;
                tc_reg.RowSpan = 1;
                Literal lit_reg = new Literal();
                lit_reg.Text = "<center>Registration Number Status</center>";
                tc_reg.BorderColor = System.Drawing.Color.Black;
                tc_reg.Attributes.Add("Class", "rptCellBorder");
                tc_reg.Style.Add("font-family", "Calibri");
                tc_reg.Style.Add("font-size", "10pt");
                tc_reg.Controls.Add(lit_reg);
                tr_header.Cells.Add(tc_reg);
            }

            if (ddlmode.SelectedValue == "5")
            {
                TableCell tc_status2 = new TableCell();
                tc_status2.BorderStyle = BorderStyle.Solid;
                tc_status2.BorderWidth = 1;
                tc_status2.Width = 80;
                tc_status2.RowSpan = 1;
                Literal lit_status2 = new Literal();
                lit_status2.Text = "<center>Tagged drs</center>";
                tc_status2.BorderColor = System.Drawing.Color.Black;
                tc_status2.Attributes.Add("Class", "rptCellBorder");
                tc_status2.Style.Add("font-family", "Calibri");
                tc_status2.Style.Add("font-size", "10pt");
                tc_status2.Controls.Add(lit_status2);
                tr_header.Cells.Add(tc_status2);

                TableCell tc_status3 = new TableCell();
                tc_status3.BorderStyle = BorderStyle.Solid;
                tc_status3.BorderWidth = 1;
                tc_status3.Width = 80;
                tc_status3.RowSpan = 1;
                Literal lit_status3 = new Literal();
                lit_status3.Text = "<center>UnTagged drs</center>";
                tc_status3.BorderColor = System.Drawing.Color.Black;
                tc_status3.Attributes.Add("Class", "rptCellBorder");
                tc_status3.Style.Add("font-family", "Calibri");
                tc_status3.Style.Add("font-size", "10pt");
                tc_status3.Controls.Add(lit_status3);
                tr_header.Cells.Add(tc_status3);
            }
            tbl.Rows.Add(tr_header);

            if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                tr_header.BackColor = System.Drawing.Color.FromName("#336277");
            }

            if (dsSalesForce.Tables[0].Rows.Count > 0)
                ViewState["dsSalesForce"] = dsSalesForce;


            int iCount = 0;
            int iTotLstCount = 0;
            dsSalesForce = (DataSet)ViewState["dsSalesForce"];

            foreach (DataRow drFF in dsSalesForce.Tables[0].Rows)
            {
                TableRow tr_det = new TableRow();
                iCount += 1;
                strSf_Code += "'" + drFF["sf_code"].ToString() + "'" + ",";


                //S.No
                TableCell tc_det_SNo = new TableCell();
                Literal lit_det_SNo = new Literal();
                lit_det_SNo.Text = "<center>" + iCount.ToString() + "</center>";
                tc_det_SNo.BorderStyle = BorderStyle.Solid;
                tc_det_SNo.BorderWidth = 1;
                tc_det_SNo.Style.Add("font-family", "Calibri");
                tc_det_SNo.Style.Add("font-size", "10pt");
                tc_det_SNo.Style.Add("text-align", "left");
                tc_det_SNo.Attributes.Add("Class", "rptCellBorder");
                tc_det_SNo.Controls.Add(lit_det_SNo);
                tr_det.Cells.Add(tc_det_SNo);
                tr_det.BackColor = System.Drawing.Color.White;

                //SF_code
                TableCell tc_det_usr = new TableCell();
                Literal lit_det_usr = new Literal();
                lit_det_usr.Text = "&nbsp;" + drFF["Sf_Code"].ToString();
                tc_det_usr.BorderStyle = BorderStyle.Solid;
                tc_det_usr.BorderWidth = 1;
                tc_det_usr.Visible = false;
                tc_det_usr.Style.Add("font-family", "Calibri");
                tc_det_usr.Style.Add("font-size", "10pt");
                tc_det_usr.Style.Add("text-align", "left");
                tc_det_usr.Attributes.Add("Class", "rptCellBorder");
                tc_det_usr.Controls.Add(lit_det_usr);
                tr_det.Cells.Add(tc_det_usr);

                //SF Name
                TableCell tc_det_FF = new TableCell();
                Literal lit_det_FF = new Literal();
                lit_det_FF.Text = "&nbsp;" + drFF["sf_name"].ToString();
                tc_det_FF.BorderStyle = BorderStyle.Solid;
                tc_det_FF.BorderWidth = 1;
                tc_det_FF.Style.Add("font-family", "Calibri");
                tc_det_FF.Style.Add("font-size", "10pt");
                tc_det_FF.Style.Add("text-align", "left");
                tc_det_FF.Attributes.Add("Class", "rptCellBorder");
                tc_det_FF.Controls.Add(lit_det_FF);
                tr_det.Cells.Add(tc_det_FF);

                //hq
                TableCell tc_det_hq = new TableCell();
                Literal lit_det_hq = new Literal();
                lit_det_hq.Text = "&nbsp;" + drFF["sf_hq"].ToString();
                tc_det_hq.BorderStyle = BorderStyle.Solid;
                tc_det_hq.BorderWidth = 1;
                tc_det_hq.Style.Add("font-family", "Calibri");
                tc_det_hq.Style.Add("font-size", "10pt");
                tc_det_hq.Style.Add("text-align", "left");
                tc_det_hq.Attributes.Add("Class", "rptCellBorder");
                tc_det_hq.Controls.Add(lit_det_hq);
                tr_det.Cells.Add(tc_det_hq);

                //SF Designation Short Name
                TableCell tc_det_Designation = new TableCell();
                Literal lit_det_Designation = new Literal();
                if (ddlmode.SelectedValue == "3")
                {
                    lit_det_Designation.Text = "&nbsp;" + drFF["Designation_Short_Name"].ToString();
                }
                else
                {
                    lit_det_Designation.Text = "&nbsp;" + drFF["sf_Designation_Short_Name"].ToString();
                }
                tc_det_Designation.BorderStyle = BorderStyle.Solid;
                tc_det_Designation.BorderWidth = 1;
                tc_det_Designation.Style.Add("font-family", "Calibri");
                tc_det_Designation.Style.Add("font-size", "10pt");
                tc_det_Designation.Style.Add("text-align", "left");
                tc_det_Designation.Controls.Add(lit_det_Designation);
                tc_det_Designation.Attributes.Add("Class", "rptCellBorder");
                tr_det.Cells.Add(tc_det_Designation);


                TableCell tc_tot_month = new TableCell();
                HyperLink hyp_month = new HyperLink();
                iTotLstCount = 0;


                //if (ddlmode.SelectedValue == "1")
                //{

                dsDoc = sf.getDrprdMap_Status(drFF["sf_code"].ToString(), divcodeid, ddlmode.SelectedValue);
                TableCell tc_lst_month = new TableCell();
                HyperLink hyp_lst_month = new HyperLink();
                if (ddlmode.SelectedValue == "4")
                {
                    if (dsDoc.Tables[0].Rows.Count > 0)
                        sfcsts = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                    if (sfcsts == "*")
                    {
                        hyp_lst_month.ImageUrl = "../Images/correct.png";
                    }
                    else
                    {
                        hyp_lst_month.Text = "-";
                    }
                }

                else if (ddlmode.SelectedValue == "3")
                {
                    if (dsDoc.Tables[0].Rows.Count > 0)
                        tot_dr = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();

                    if (tot_dr != "0")
                    {

                        hyp_lst_month.Text = tot_dr;
                        sURL = "&sf_code=" + drFF["Sf_Code"] + "&sf_name=" + drFF["sf_name"] + "";

                        hyp_lst_month.Attributes.Add("href", "javascript:showModalPopUp1('" + drFF["sf_code"].ToString() + "','" + drFF["sf_name"] + "')");
                        hyp_lst_month.Attributes["onclick"] = "javascript:showModalPopUp1('" + sURL + "')";
                        hyp_lst_month.NavigateUrl = "#";
                        hyp_lst_month.BackColor = System.Drawing.Color.Yellow;
                        //hyp_lst_month.Width = 50;
                    }

                    else
                    {
                        hyp_lst_month.Text = "-";
                    }
                }
                else if (ddlmode.SelectedValue == "7")
                {
                    if (dsDoc.Tables[0].Rows.Count > 0)
                        tot_dr = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();

                    if (tot_dr != "0")
                    {

                        hyp_lst_month.Text = tot_dr;
                        sURL = "&sf_code=" + drFF["Sf_Code"] + "&sf_name=" + drFF["sf_name"] + "";

                        hyp_lst_month.Attributes.Add("href", "javascript:showModalPopUp2('" + drFF["sf_code"].ToString() + "','" + drFF["sf_name"] + "')");
                        hyp_lst_month.Attributes["onclick"] = "javascript:showModalPopUp2('" + sURL + "')";
                        hyp_lst_month.NavigateUrl = "#";
                        hyp_lst_month.BackColor = System.Drawing.Color.Yellow;
                        //hyp_lst_month.Width = 50;
                    }

                    else
                    {
                        hyp_lst_month.Text = "-";
                    }
                }
                else if (ddlmode.SelectedValue == "8")
                {
                    if (dsDoc.Tables[0].Rows.Count > 0)
                    {
                        hyp_lst_month.Text = "Yes";
                        hyp_lst_month.BackColor = System.Drawing.Color.Yellow;
                    }
                    else
                    {
                        hyp_lst_month.Text = "-";
                    }
                }
                else if (ddlmode.SelectedValue == "9")
                {
                    if (dsDoc.Tables[0].Rows.Count > 0)
                    {
                        hyp_lst_month.Text = "Yes";
                        hyp_lst_month.BackColor = System.Drawing.Color.Yellow;
                    }
                    else
                    {
                        hyp_lst_month.Text = "-";
                    }
                }
                else
                {
                    if (ddlmode.SelectedValue == "5")
                    {
                        if (dsDoc.Tables[0].Rows.Count > 0)
                            tot_dr = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();

                    }
                    else
                    {
                        if (dsDoc.Tables[0].Rows.Count > 0)
                            tot_dr = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                        total_doc = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                        if (ddlmode.SelectedValue == "11")
                            total_doc_reg = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(2).ToString();
                        //}
                    }
                    if (tot_dr != "0")
                    {
                        //iTotLstCount += Convert.ToInt16(tot_dr);
                        if (ddlmode.SelectedValue == "5")
                        {
                            hyp_lst_month.Text = tot_dr;
                        }
                        else
                        {
                            hyp_lst_month.Text = tot_dr + "/" + total_doc;
                            if (ddlmode.SelectedValue == "1" || ddlmode.SelectedValue == "6" || ddlmode.SelectedValue == "11")
                            {
                                sURL = "&sf_code=" + drFF["Sf_Code"] + "&sf_name=" + drFF["sf_name"] + "&sf_short=" + drFF["sf_Designation_Short_Name"] + "&sf_hq=" + drFF["Sf_HQ"] + "";
                                if (ddlmode.SelectedValue == "1")
                                {
                                    hyp_lst_month.Attributes.Add("href", "javascript:showModalPopUp('" + drFF["sf_code"].ToString() + "', '" + drFF["sf_name"] + "','" + drFF["sf_Designation_Short_Name"] + "','" + drFF["Sf_HQ"] + "')");
                                    hyp_lst_month.Attributes["onclick"] = "javascript:showModalPopUp('" + sURL + "')";
                                }
                                else if (ddlmode.SelectedValue == "11")
                                {
                                    hyp_lst_month.Attributes.Add("href", "javascript:showModalPopUp_VC('" + drFF["sf_code"].ToString() + "', '" + drFF["sf_name"] + "','" + drFF["sf_Designation_Short_Name"] + "','" + drFF["Sf_HQ"] + "','" + ddlDivision.SelectedValue + "',1)");
                                    hyp_lst_month.Attributes["onclick"] = "javascript:showModalPopUp_VC('" + sURL + "')";
                                }
                                else
                                {
                                    hyp_lst_month.Attributes.Add("href", "javascript:showModalPopUp5('" + drFF["sf_code"].ToString() + "', '" + drFF["sf_name"] + "','" + drFF["sf_Designation_Short_Name"] + "','" + drFF["Sf_HQ"] + "')");
                                    hyp_lst_month.Attributes["onclick"] = "javascript:showModalPopUp5('" + sURL + "')";
                                }
                                hyp_lst_month.NavigateUrl = "#";
                                hyp_lst_month.BackColor = System.Drawing.Color.Yellow;
                            }

                        }
                        if (ddlmode.SelectedValue == "5")
                        {
                            sURL = "&sf_code=" + drFF["Sf_Code"] + "&sf_name=" + drFF["sf_name"] + "&sf_short=" + drFF["sf_Designation_Short_Name"] + "&sf_hq=" + drFF["Sf_HQ"] + "";

                            hyp_lst_month.Attributes.Add("href", "javascript:showModalPopUp3('" + drFF["sf_code"].ToString() + "', '" + drFF["sf_name"] + "','" + drFF["sf_Designation_Short_Name"] + "','" + drFF["Sf_HQ"] + "')");
                            hyp_lst_month.Attributes["onclick"] = "javascript:showModalPopUp3('" + sURL + "')";
                            hyp_lst_month.NavigateUrl = "#";
                            hyp_lst_month.BackColor = System.Drawing.Color.White;
                        }
                        else
                        {
                            hyp_lst_month.BackColor = System.Drawing.Color.Yellow;
                        }

                    }
                    else
                    {
                        hyp_lst_month.Text = "-";
                    }
                }

                tc_lst_month.BorderStyle = BorderStyle.Solid;
                tc_lst_month.BorderWidth = 1;
                tc_lst_month.BackColor = System.Drawing.Color.White;
                tc_lst_month.Width = 200;
                tc_lst_month.HorizontalAlign = HorizontalAlign.Center;
                tc_lst_month.VerticalAlign = VerticalAlign.Middle;
                tc_lst_month.Controls.Add(hyp_lst_month);
                tc_lst_month.Style.Add("font-family", "Calibri");
                tc_lst_month.Style.Add("font-size", "10pt");
                tc_lst_month.Style.Add("text-align", "center");
                tc_lst_month.Attributes.Add("Class", "rptCellBorder");
                tr_det.Cells.Add(tc_lst_month);

                TableCell tcl_reg_val = new TableCell();
                HyperLink hyp_lst_month5 = new HyperLink();

                if (ddlmode.SelectedValue == "11")  //added by sujee
                {
                    tot_dr_draft = "0";
                    if (dsDoc.Tables[0].Rows.Count > 0)
                        tot_dr_draft = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                    if (tot_dr_draft != "0" && tot_dr_draft != "")
                    {
                        hyp_lst_month5.Text = total_doc_reg + "/" + total_doc;
                        //hyp_lst_month5.Text = total_doc + "/" + total_doc_reg;
                        sURL = "&sf_code=" + drFF["Sf_Code"] + "&sf_name=" + drFF["sf_name"] + "&div_code=" + ddlDivision.SelectedValue.ToString() + "";

                        hyp_lst_month5.Attributes.Add("href", "javascript:showModalPopUp_VC('" + drFF["sf_code"].ToString() + "', '" + drFF["sf_name"] + "','" + drFF["sf_Designation_Short_Name"] + "','" + drFF["Sf_HQ"] + "','" + ddlDivision.SelectedValue + "',2)");
                        hyp_lst_month5.Attributes["onclick"] = "javascript:showModalPopUp_VC('" + sURL + "')";
                        hyp_lst_month5.NavigateUrl = "#";
                        hyp_lst_month5.BackColor = System.Drawing.Color.Yellow;
                        //hyp_lst_month.Width = 50;                      

                    }

                    else
                    {
                        hyp_lst_month5.Text = "-";
                    }

                    tcl_reg_val.BorderStyle = BorderStyle.Solid;
                    tcl_reg_val.BorderWidth = 1;
                    tcl_reg_val.BackColor = System.Drawing.Color.White;
                    tcl_reg_val.Width = 200;
                    tcl_reg_val.HorizontalAlign = HorizontalAlign.Center;
                    tcl_reg_val.VerticalAlign = VerticalAlign.Middle;
                    tcl_reg_val.Controls.Add(hyp_lst_month5);
                    tcl_reg_val.Style.Add("font-family", "Calibri");
                    tcl_reg_val.Style.Add("font-size", "10pt");
                    tcl_reg_val.Style.Add("text-align", "center");
                    tcl_reg_val.Attributes.Add("Class", "rptCellBorder");
                    tr_det.Cells.Add(tcl_reg_val);
                }
                if (ddlmode.SelectedValue == "5")
                {

                    dsDoc1 = sf.getDrgeoMap_Status(drFF["sf_code"].ToString(), divcodeid, ddlmode.SelectedValue);
                    TableCell tc_lst_month1 = new TableCell();
                    HyperLink hyp_lst_month1 = new HyperLink();
                    if (dsDoc1.Tables[0].Rows.Count > 0)


                        tot_dr1 = dsDoc1.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();

                    if (tot_dr1 != "0")
                    {
                        //iTotLstCount += Convert.ToInt16(tot_dr);
                        hyp_lst_month1.Text = tot_dr1;
                        //sURL = "&sf_code=" + drFF["Sf_Code"] + "";
                        //sURL = "Geo_ShowMap.aspx?sfcode=" + drFF["sf_code"].ToString() + " ";
                        //hyp_lst_month1.Attributes["onclick"] = "javascript:window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                        //hyp_lst_month1.NavigateUrl = "#";
                    }

                    else
                    {
                        hyp_lst_month1.Text = "-";
                    }

                    tc_lst_month1.BorderStyle = BorderStyle.Solid;
                    tc_lst_month1.BorderWidth = 1;
                    tc_lst_month1.BackColor = System.Drawing.Color.White;
                    tc_lst_month1.Width = 200;
                    tc_lst_month1.HorizontalAlign = HorizontalAlign.Center;
                    tc_lst_month1.VerticalAlign = VerticalAlign.Middle;
                    tc_lst_month1.Controls.Add(hyp_lst_month1);
                    tc_lst_month1.Style.Add("font-family", "Calibri");
                    tc_lst_month1.Style.Add("font-size", "10pt");
                    tc_lst_month1.Style.Add("text-align", "center");
                    tc_lst_month1.Attributes.Add("Class", "rptCellBorder");
                    tr_det.Cells.Add(tc_lst_month1);

                    dsDoc2 = sf.getUnDrgeoMap_Status(drFF["sf_code"].ToString(), divcodeid, ddlmode.SelectedValue);
                    TableCell tc_lst_month2 = new TableCell();
                    HyperLink hyp_lst_month2 = new HyperLink();
                    if (dsDoc2.Tables[0].Rows.Count > 0)

                        tot_dr2 = dsDoc2.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();

                    if (tot_dr2 != "0")
                    {
                        //iTotLstCount += Convert.ToInt16(tot_dr);
                        hyp_lst_month2.Text = tot_dr2;
                        sURL = "&sf_code=" + drFF["Sf_Code"] + "";
                        //hyp_lst_month1.Attributes.Add("href", "javascript:showModalPopUp4('" + drFF["sf_code"].ToString() + "')");
                        //hyp_lst_month1.Attributes["onclick"] = "javascript:showModalPopUp4('" + sURL + "')";
                        //hyp_lst_month1.NavigateUrl = "#";
                        //sURL = "GeoUnList_ShowMap.aspx?sfcode=" + drFF["sf_code"].ToString() + " ";
                        //hyp_lst_month2.Attributes["onclick"] = "javascript:window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                        //hyp_lst_month2.NavigateUrl = "#";
                    }

                    else
                    {
                        hyp_lst_month2.Text = "-";
                    }

                    tc_lst_month2.BorderStyle = BorderStyle.Solid;
                    tc_lst_month2.BorderWidth = 1;
                    tc_lst_month2.BackColor = System.Drawing.Color.White;
                    tc_lst_month2.Width = 200;
                    tc_lst_month2.HorizontalAlign = HorizontalAlign.Center;
                    tc_lst_month2.VerticalAlign = VerticalAlign.Middle;
                    tc_lst_month2.Controls.Add(hyp_lst_month2);
                    tc_lst_month2.Style.Add("font-family", "Calibri");
                    tc_lst_month2.Style.Add("font-size", "10pt");
                    tc_lst_month2.Style.Add("text-align", "center");
                    tc_lst_month2.Attributes.Add("Class", "rptCellBorder");
                    tr_det.Cells.Add(tc_lst_month2);
                }

                tbl.Rows.Add(tr_det);
            }

        }
        else
        {
            TableRow tr_det_sno = new TableRow();
            TableCell tc_det_SNo = new TableCell();
            Literal lit_det_SNo = new Literal();
            lit_det_SNo.Text = "No Record Found";
            tc_det_SNo.BorderStyle = BorderStyle.Solid;
            tc_det_SNo.Attributes.Add("Class", "NoRecord");

            tc_det_SNo.HorizontalAlign = HorizontalAlign.Center;
            tc_det_SNo.BorderWidth = 1;
            tc_det_SNo.BorderStyle = BorderStyle.None;
            tc_det_SNo.Controls.Add(lit_det_SNo);
            tr_det_sno.Cells.Add(tc_det_SNo);

            tbl.Rows.Add(tr_det_sno);
        }
    }
    protected void linkDetail_Click(object sender, EventArgs e)
    {

        linkDetail.Attributes.Add("href", "javascript:showModalPopUp_VC('" + ddlFieldForce.SelectedValue.ToString() + "', '" + ddlFieldForce.SelectedItem.ToString() + "', '" + "" + "', '" + "" + "', '" + ddlDivision.SelectedValue.ToString() + "')");

    }
    #region GrdFixationGeo
    private void FillReport_Geo()
    {
        SqlConnection con = new SqlConnection(strConn);
        DataSet dsts = new DataSet();
        string Vacant = string.Empty;
        //if (chkVacant.Checked == true)
        //{
        //    Vacant = "1";
        //}
        //else
        //{
        //    Vacant = "0";
        //}


        Vacant = "1";

        //sProc_Name = "sp_StatusView_Geotag_crn";
        sProc_Name = "sp_StatusView_Geotag_Dev6";
        

        SqlCommand cmd = new SqlCommand(sProc_Name, con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@div_code", Convert.ToInt32(ddlDivision.SelectedValue.ToString()));
        cmd.Parameters.AddWithValue("@sf_code", ddlFieldForce.SelectedValue);
        cmd.Parameters.AddWithValue("@Vacant", Vacant);

        cmd.CommandTimeout = 600;
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        da.Fill(dsts);
        dtrowClr = dsts.Tables[0].Copy();

        dsts.Tables[0].Columns.Remove("Sf_Code");
        dsts.Tables[0].Columns.Remove("Hq");

        GrdFixation_Geo.DataSource = dsts;
        GrdFixation_Geo.DataBind();
    }


    protected void GrdFixation_Geo_RowCreated(object sender, GridViewRowEventArgs e)
    {
        SalesForce sf = new SalesForce();
        if (e.Row.RowType == DataControlRowType.Header)
        {
            //Creating a gridview object            
            GridView objGridView = (GridView)sender;

            //Creating a gridview row object
            GridViewRow objgridviewrow = new GridViewRow(1, 0, DataControlRowType.Header, DataControlRowState.Insert);

            //Creating a table cell object
            TableCell objtablecell = new TableCell();
            HyperLink hlink = new HyperLink();

            #region Merge cells


            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "S.No", "#336277", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Emp Code", "#336277", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "FieldForce Name", "#336277", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Designation", "#336277", true);

            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "No.of.Lst.drs", "#336277", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Tagged drs", "#336277", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Deactive Tagged drs", "#336277", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "UnTagged drs", "#336277", true);

            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "No.of.Lst.Chm", "#336277", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Tagged Chm", "#336277", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "UnTagged Chm", "#336277", true);

            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "No.of.Lst.Stk", "#336277", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Tagged Stk", "#336277", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "UnTagged Stk", "#336277", true);

            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "No.of.Lst.Hos", "#336277", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Tagged Hos", "#336277", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "UnTagged Hos", "#336277", true);

            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "No.of.Lst.UnlistedDr", "#336277", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Tagged UnlistedDr", "#336277", true);
            AddMergedCells(objgridviewrow, objtablecell, 1, 0, "UnTagged UnlistedDr", "#336277", true);
            //Lastly add the gridrow object to the gridview object at the 0th position
            //Because, the header row position is 0.

            objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);
            //objGridView.Controls[0].Controls.AddAt(1, objgridviewrow2);

            #endregion
        }
    }

    protected void AddMergedCells(GridViewRow objgridviewrow, TableCell objtablecell, int rowSpan, int colspan, string celltext, string backcolor, bool bRowspan)
    {
        objtablecell = new TableCell();
        objtablecell.Text = celltext;
        objtablecell.ColumnSpan = colspan;
        objtablecell.RowSpan = rowSpan;
        objtablecell.Font.Size = 10;
        objtablecell.Style.Add("background-color", backcolor);
        objtablecell.Style.Add("color", "white");
        objtablecell.Style.Add("border-color", "black");
        objtablecell.HorizontalAlign = HorizontalAlign.Center;
        objtablecell.VerticalAlign = VerticalAlign.Middle;
        objtablecell.Wrap = false;
        objgridviewrow.Cells.Add(objtablecell);
    }

    protected void GrdFixation_Geo_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            int indx = e.Row.RowIndex;
            int k = e.Row.Cells.Count - 5;
            int qty = 0;

            e.Row.Cells[0].Attributes.Add("style", "color:black;font-weight:normal;");
            e.Row.Cells[1].Attributes.Add("style", "color:black;font-weight:normal;");
            e.Row.Cells[2].Attributes.Add("style", "color:black;font-weight:normal;");
            e.Row.Cells[3].Attributes.Add("style", "color:black;font-weight:normal;");

            for (int i1 = 4; i1 < e.Row.Cells.Count; i1++)
            {
                e.Row.Cells[i1].Attributes.Add("style", "color:black;font-weight:normal;");
                if (e.Row.Cells[i1].Text == "0" || e.Row.Cells[i1].Text == "&nbsp;" || e.Row.Cells[i1].Text == "")
                {
                    e.Row.Cells[i1].Text = "-";
                    //e.Row.Cells[i1].Attributes.Add("style", "color:black;font-weight:normal;");
                }
                e.Row.Cells[i1].Attributes.Add("align", "center");

            }
            e.Row.Cells[0].Attributes.Add("align", "center");
            e.Row.Cells[1].Attributes.Add("align", "center");

            HyperLink hyp_lst_month = new HyperLink();
            HyperLink hyp_lst_month1 = new HyperLink();

            if (e.Row.Cells[4].Text != "0" && e.Row.Cells[4].Text != "-" && e.Row.Cells[4].Text != "-")
            {
                hyp_lst_month.Text = e.Row.Cells[4].Text;

                string sURL = "&sf_code=" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "&sf_name=" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "&sf_short=" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "&sf_hq=" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "";

                hyp_lst_month.Attributes.Add("href", "javascript:showModalPopUp3('" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "', '" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "')");
                hyp_lst_month.Attributes["onclick"] = "javascript:showModalPopUp3('" + sURL + "')";
                hyp_lst_month.NavigateUrl = "#";
                hyp_lst_month.BackColor = System.Drawing.Color.White;
                hyp_lst_month.ToolTip = "Click here";
                hyp_lst_month.Attributes.Add("style", "cursor:pointer");
                hyp_lst_month.Font.Underline = true;
                hyp_lst_month.Font.Bold = true;
                hyp_lst_month.ForeColor = System.Drawing.Color.Blue;
                e.Row.Cells[4].Controls.Add(hyp_lst_month);
                e.Row.Cells[4].Attributes.Add("align", "center");

            }



            if (e.Row.Cells[5].Text != "0" && e.Row.Cells[5].Text != "-" && e.Row.Cells[5].Text != "-")
            {
                hyp_lst_month1.Text = e.Row.Cells[5].Text;

                string sURL = "&sfcode=" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "&sfname=" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "&sf_short=" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "&sf_hq=" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "&Div_Code=" + ddlDivision.SelectedValue + "&Mode=D";
                hyp_lst_month1.Attributes.Add("href", "javascript:showModalPopUpGeoTag('" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "', '" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "', '" + ddlDivision.SelectedValue + "', 'D')");
                hyp_lst_month1.Attributes["onclick"] = "javascript:showModalPopUpGeoTag('" + sURL + "')";
                hyp_lst_month1.NavigateUrl = "#";
                hyp_lst_month1.BackColor = System.Drawing.Color.White;
                hyp_lst_month1.ToolTip = "Click here";
                hyp_lst_month1.Attributes.Add("style", "cursor:pointer");
                hyp_lst_month1.Font.Underline = true;
                hyp_lst_month1.Font.Bold = true;
                hyp_lst_month1.ForeColor = System.Drawing.Color.Blue;
                e.Row.Cells[5].Controls.Add(hyp_lst_month1);
                e.Row.Cells[5].Attributes.Add("align", "center");

            }

            HyperLink hyp_lst_DeactDr = new HyperLink();
            if (e.Row.Cells[6].Text != "0" && e.Row.Cells[6].Text != "-" && e.Row.Cells[6].Text != "-")
            {
                hyp_lst_DeactDr.Text = e.Row.Cells[6].Text;

                string sURL = "&sfcode=" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "&sfname=" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "&sf_short=" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "&sf_hq=" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "&Div_Code=" + ddlDivision.SelectedValue + "&Mode=DD";
                hyp_lst_DeactDr.Attributes.Add("href", "javascript:showModalPopUpGeoTag('" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "', '" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "', '" + ddlDivision.SelectedValue + "', 'DD')");
                hyp_lst_DeactDr.Attributes["onclick"] = "javascript:showModalPopUpGeoTag('" + sURL + "')";
                hyp_lst_DeactDr.NavigateUrl = "#";
                hyp_lst_DeactDr.BackColor = System.Drawing.Color.White;
                hyp_lst_DeactDr.ToolTip = "Click here";
                hyp_lst_DeactDr.Attributes.Add("style", "cursor:pointer");
                hyp_lst_DeactDr.Font.Underline = true;
                hyp_lst_DeactDr.Font.Bold = true;
                hyp_lst_DeactDr.ForeColor = System.Drawing.Color.Blue;
                e.Row.Cells[6].Controls.Add(hyp_lst_DeactDr);
                e.Row.Cells[6].Attributes.Add("align", "center");

            }

            HyperLink hyp_lst_chm1 = new HyperLink();
            if (e.Row.Cells[9].Text != "0" && e.Row.Cells[9].Text != "-" && e.Row.Cells[9].Text != "-")
            {
                hyp_lst_chm1.Text = e.Row.Cells[9].Text;

                string sURL = "&sfcode=" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "&sfname=" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "&sf_short=" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "&sf_hq=" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "&Div_Code=" + ddlDivision.SelectedValue + "&Mode=C";
                hyp_lst_chm1.Attributes.Add("href", "javascript:showModalPopUpGeoTag('" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "', '" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "', '" + ddlDivision.SelectedValue + "', 'C')");
                hyp_lst_chm1.Attributes["onclick"] = "javascript:showModalPopUpGeoTag('" + sURL + "')";
                hyp_lst_chm1.NavigateUrl = "#";
                hyp_lst_chm1.BackColor = System.Drawing.Color.White;
                hyp_lst_chm1.ToolTip = "Click here";
                hyp_lst_chm1.Attributes.Add("style", "cursor:pointer");
                hyp_lst_chm1.Font.Underline = true;
                hyp_lst_chm1.Font.Bold = true;
                hyp_lst_chm1.ForeColor = System.Drawing.Color.Blue;
                e.Row.Cells[9].Controls.Add(hyp_lst_chm1);
                e.Row.Cells[9].Attributes.Add("align", "center");

            }

            HyperLink hyp_lst_stk1 = new HyperLink();
            if (e.Row.Cells[12].Text != "0" && e.Row.Cells[12].Text != "-" && e.Row.Cells[12].Text != "-")
            {
                hyp_lst_stk1.Text = e.Row.Cells[12].Text;

                string sURL = "&sfcode=" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "&sfname=" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "&sf_short=" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "&sf_hq=" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "&Div_Code=" + ddlDivision.SelectedValue + "&Mode=S";
                hyp_lst_stk1.Attributes.Add("href", "javascript:showModalPopUpGeoTag('" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "', '" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "', '" + ddlDivision.SelectedValue + "', 'S')");
                hyp_lst_stk1.Attributes["onclick"] = "javascript:showModalPopUpGeoTag('" + sURL + "')";
                hyp_lst_stk1.NavigateUrl = "#";
                hyp_lst_stk1.BackColor = System.Drawing.Color.White;
                hyp_lst_stk1.ToolTip = "Click here";
                hyp_lst_stk1.Attributes.Add("style", "cursor:pointer");
                hyp_lst_stk1.Font.Underline = true;
                hyp_lst_stk1.Font.Bold = true;
                hyp_lst_stk1.ForeColor = System.Drawing.Color.Blue;
                e.Row.Cells[12].Controls.Add(hyp_lst_stk1);
                e.Row.Cells[12].Attributes.Add("align", "center");

            }
            HyperLink hyp_lst_hos1 = new HyperLink();
            if (e.Row.Cells[15].Text != "0" && e.Row.Cells[15].Text != "-" && e.Row.Cells[15].Text != "-")
            {
                hyp_lst_hos1.Text = e.Row.Cells[15].Text;

                string sURL = "&sfcode=" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "&sfname=" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "&sf_short=" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "&sf_hq=" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "&Div_Code=" + ddlDivision.SelectedValue + "&Mode=H";
                hyp_lst_hos1.Attributes.Add("href", "javascript:showModalPopUpGeoTag('" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "', '" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "', '" + ddlDivision.SelectedValue + "', 'H')");
                hyp_lst_hos1.Attributes["onclick"] = "javascript:showModalPopUpGeoTag('" + sURL + "')";
                hyp_lst_hos1.NavigateUrl = "#";
                hyp_lst_hos1.BackColor = System.Drawing.Color.White;
                hyp_lst_hos1.ToolTip = "Click here";
                hyp_lst_hos1.Attributes.Add("style", "cursor:pointer");
                hyp_lst_hos1.Font.Underline = true;
                hyp_lst_hos1.Font.Bold = true;
                hyp_lst_hos1.ForeColor = System.Drawing.Color.Blue;
                e.Row.Cells[15].Controls.Add(hyp_lst_hos1);
                e.Row.Cells[15].Attributes.Add("align", "center");

            }

            HyperLink hyp_lst_unlist1 = new HyperLink();
            if (e.Row.Cells[18].Text != "0" && e.Row.Cells[18].Text != "-" && e.Row.Cells[18].Text != "-")
            {
                hyp_lst_unlist1.Text = e.Row.Cells[18].Text;

                string sURL = "&sfcode=" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "&sfname=" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "&sf_short=" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "&sf_hq=" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "&Div_Code=" + ddlDivision.SelectedValue + "&Mode=U";
                hyp_lst_unlist1.Attributes.Add("href", "javascript:showModalPopUpGeoTag('" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "', '" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "', '" + ddlDivision.SelectedValue + "', 'U')");
                hyp_lst_unlist1.Attributes["onclick"] = "javascript:showModalPopUpGeoTag('" + sURL + "')";
                hyp_lst_unlist1.NavigateUrl = "#";
                hyp_lst_unlist1.BackColor = System.Drawing.Color.White;
                hyp_lst_unlist1.ToolTip = "Click here";
                hyp_lst_unlist1.Attributes.Add("style", "cursor:pointer");
                hyp_lst_unlist1.Font.Underline = true;
                hyp_lst_unlist1.Font.Bold = true;
                hyp_lst_unlist1.ForeColor = System.Drawing.Color.Blue;
                e.Row.Cells[18].Controls.Add(hyp_lst_unlist1);
                e.Row.Cells[18].Attributes.Add("align", "center");

            }
            HyperLink hyp_lst_chm = new HyperLink();

            if (e.Row.Cells[8].Text != "0" && e.Row.Cells[8].Text != "-" && e.Row.Cells[8].Text != "-")
            {
                hyp_lst_chm.Text = e.Row.Cells[8].Text;

                string sURL = "&sf_code=" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "&sf_name=" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "&sf_short=" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "&sf_hq=" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "";

                hyp_lst_chm.Attributes.Add("href", "javascript:showModalPopUpchm('" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "', '" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "')");
                hyp_lst_chm.Attributes["onclick"] = "javascript:showModalPopUpchm('" + sURL + "')";
                hyp_lst_chm.NavigateUrl = "#";
                hyp_lst_chm.BackColor = System.Drawing.Color.White;
                hyp_lst_chm.ToolTip = "Click here";
                hyp_lst_chm.Attributes.Add("style", "cursor:pointer");
                hyp_lst_chm.Font.Underline = true;
                hyp_lst_chm.Font.Bold = true;
                hyp_lst_chm.ForeColor = System.Drawing.Color.Blue;
                e.Row.Cells[8].Controls.Add(hyp_lst_chm);
                e.Row.Cells[8].Attributes.Add("align", "center");
            }

            HyperLink hyp_lst_stk = new HyperLink();
            if (e.Row.Cells[11].Text != "0" && e.Row.Cells[11].Text != "-" && e.Row.Cells[11].Text != "-")
            {
                hyp_lst_stk.Text = e.Row.Cells[11].Text;

                string sURL = "&sf_code=" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "&sf_name=" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "&sf_short=" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "&sf_hq=" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "";

                hyp_lst_stk.Attributes.Add("href", "javascript:showModalPopUpstk('" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "', '" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "')");
                hyp_lst_stk.Attributes["onclick"] = "javascript:showModalPopUpstk('" + sURL + "')";
                hyp_lst_stk.NavigateUrl = "#";
                hyp_lst_stk.BackColor = System.Drawing.Color.White;
                hyp_lst_stk.ToolTip = "Click here";
                hyp_lst_stk.Attributes.Add("style", "cursor:pointer");
                hyp_lst_stk.Font.Underline = true;
                hyp_lst_stk.Font.Bold = true;
                hyp_lst_stk.ForeColor = System.Drawing.Color.Blue;
                e.Row.Cells[11].Controls.Add(hyp_lst_stk);
                e.Row.Cells[11].Attributes.Add("align", "center");
            }

            HyperLink hyp_lst_Hos = new HyperLink();
            if (e.Row.Cells[14].Text != "0" && e.Row.Cells[14].Text != "-" && e.Row.Cells[14].Text != "-")
            {
                hyp_lst_Hos.Text = e.Row.Cells[14].Text;

                string sURL = "&sf_code=" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "&sf_name=" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "&sf_short=" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "&sf_hq=" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "";

                hyp_lst_Hos.Attributes.Add("href", "javascript:showModalPopUpHos('" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "', '" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "')");
                hyp_lst_Hos.Attributes["onclick"] = "javascript:showModalPopUpHos('" + sURL + "')";
                hyp_lst_Hos.NavigateUrl = "#";
                hyp_lst_Hos.BackColor = System.Drawing.Color.White;
                hyp_lst_Hos.ToolTip = "Click here";
                hyp_lst_Hos.Attributes.Add("style", "cursor:pointer");
                hyp_lst_Hos.Font.Underline = true;
                hyp_lst_Hos.Font.Bold = true;
                hyp_lst_Hos.ForeColor = System.Drawing.Color.Blue;
                e.Row.Cells[14].Controls.Add(hyp_lst_Hos);
                e.Row.Cells[14].Attributes.Add("align", "center");
            }
            HyperLink hyp_lst_unlist = new HyperLink();
            if (e.Row.Cells[17].Text != "0" && e.Row.Cells[17].Text != "-" && e.Row.Cells[17].Text != "-")
            {
                hyp_lst_unlist.Text = e.Row.Cells[17].Text;

                string sURL = "&sf_code=" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "&sf_name=" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "&sf_short=" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "&sf_hq=" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "";

                hyp_lst_unlist.Attributes.Add("href", "javascript:showModalPopUpUnlisted('" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "', '" + Convert.ToString(dtrowClr.Rows[indx][3].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][4].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][5].ToString()) + "')");
                hyp_lst_unlist.Attributes["onclick"] = "javascript:showModalPopUpUnlisted('" + sURL + "')";
                hyp_lst_unlist.NavigateUrl = "#";
                hyp_lst_unlist.BackColor = System.Drawing.Color.White;
                hyp_lst_unlist.ToolTip = "Click here";
                hyp_lst_unlist.Attributes.Add("style", "cursor:pointer");
                hyp_lst_unlist.Font.Underline = true;
                hyp_lst_unlist.Font.Bold = true;
                hyp_lst_unlist.ForeColor = System.Drawing.Color.Blue;
                e.Row.Cells[17].Controls.Add(hyp_lst_unlist);
                e.Row.Cells[17].Attributes.Add("align", "center");
            }

        }
    }
    #endregion




    public override void VerifyRenderingInServerForm(Control txt_salutaion)
    {
        /* Verifies that the control is rendered */
    }

    public static void PrintWebControl(Control ControlToPrint)
    {
        StringWriter stringWrite = new StringWriter();
        System.Web.UI.HtmlTextWriter htmlWrite = new System.Web.UI.HtmlTextWriter(stringWrite);
        if (ControlToPrint is WebControl)
        {
            Unit w = new Unit(100, UnitType.Percentage);
            ((WebControl)ControlToPrint).Width = w;
        }
        Page pg = new Page();
        pg.EnableEventValidation = false;
        HtmlForm frm = new HtmlForm();
        pg.Controls.Add(frm);
        frm.Attributes.Add("runat", "server");
        frm.Controls.Add(ControlToPrint);
        pg.DesignerInitialize();
        pg.RenderControl(htmlWrite);
        string strHTML = stringWrite.ToString();
        HttpContext.Current.Response.Clear();
        HttpContext.Current.Response.Write(strHTML);
        HttpContext.Current.Response.Write("<script>window.print();</script>");
        HttpContext.Current.Response.End();

    }
    protected void ddlRequired_SelectedIndexChanged(object sender, EventArgs e)
    {
        btnExcel.Visible = ddlmode.SelectedValue == "5";
    }

    protected void btnExcel_Click(object sender, EventArgs e)
    {
        string Export = this.Page.Title;
        string attachment = "attachment; filename=" + Export + ".xls";
        Response.ClearContent();
        Response.AddHeader("content-disposition", attachment);
        Response.ContentType = "application/ms-excel";
        StringWriter sw = new StringWriter();
        HtmlTextWriter htw = new HtmlTextWriter(sw);
        HtmlForm frm = new HtmlForm();
        pnlContents.Parent.Controls.Add(frm);
        frm.Attributes["runat"] = "server";
        frm.Controls.Add(pnlContents);
        frm.RenderControl(htw);
        Response.Write(sw.ToString());
        Response.End();


    }
}