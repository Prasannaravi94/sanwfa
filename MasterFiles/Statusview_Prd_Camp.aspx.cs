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
    string tot_chm1 = string.Empty;
    string tot_chm6 = string.Empty;
    string tot_stk1 = string.Empty;
    string tot_stk2 = string.Empty;
    DataSet dsDoc5 = null;
    DataSet dsDoc6 = null;
    DataSet dsstk1 = null;
    DataSet dsstk2 = null;
    string tot_chm = string.Empty;
    string tot_stk = string.Empty;
    DataSet dschm = null;
    DataSet dsstk = null;
    string strMultiDiv = string.Empty;
    string total_doc_reg = string.Empty;
    string tot_dr_draft = string.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
        sf_code = Session["sf_code"].ToString();
        sf_type = Session["sf_type"].ToString();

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

            if (Session["sf_type"].ToString() == "2")
            {
                div_code = Session["div_code"].ToString();
                UserControl_MGR_Menu c1 =
               (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
                Divid.Controls.Add(c1);
                c1.Title = Page.Title;
                c1.FindControl("btnBack").Visible = false;
                if (Session["sf_type"].ToString() == "2")
                {
                    DataSet dsdiv = new DataSet();
                    Product prd = new Product();
                    dsdiv = prd.getMultiDivsf_Name(sf_code);
                    if (dsdiv.Tables[0].Rows.Count > 0)
                    {
                        if (dsdiv.Tables[0].Rows[0]["IsMultiDivision"].ToString() == "1")
                        {
                            strMultiDiv = dsdiv.Tables[0].Rows[0][1].ToString().Remove(dsdiv.Tables[0].Rows[0][1].ToString().Length - 1, 1);
                            ddlDivision.Visible = true;
                            lblDivision.Visible = true;
                            getDivision();
                            Session["MultiDivision"] = ddlDivision.SelectedValue;
                        }
                        else
                        {
                            Session["MultiDivision"] = "";
                            ddlDivision.Visible = false;
                            lblDivision.Visible = false;
                           
                        }

                        FillMR();
                    }
                }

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
              
                FillManagers();
            }
            Filldiv();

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
             
            }
           
        }
        FillColor();
    
    }
    private void getDivision()
    {
        Division dv = new Division();
        DataSet dsDivision = new DataSet();
        dsDivision = dv.getMultiDivision(strMultiDiv);
        if (dsDivision.Tables[0].Rows.Count > 0)
        {
            ddlDivision.DataTextField = "Division_Name";
            ddlDivision.DataValueField = "Division_Code";
            ddlDivision.DataSource = dsDivision;
            ddlDivision.DataBind();
        }
    }
   
    private void FillMR()
    {

        if (Session["sf_type"].ToString() == "2")
        {
            if (Session["MultiDivision"] != "")
            {
                div_code = ddlDivision.SelectedValue.ToString();
            }
            else
            {
                div_code = Session["div_code"].ToString();
            }
        }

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
                    if (dsdiv.Tables[0].Rows.Count > 0)
                    {
                        liTerr.Value = dsdiv.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                        liTerr.Text = dsdiv.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                    }


                    ddlDivision.Items.Add(liTerr);
                }
            }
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
        ddlFieldForce.Visible = true;
        linkcheck.Visible = false;
        txtNew.Visible = true;
        btnGo.Enabled = true;

    }
    protected void ddlDivision_SelectedIndexChanged(object sender, EventArgs e)
    {
        FillMR();
        FillColor();
    }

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
        FillSalesForce();
    }

    private void FillSalesForce()
    {
        string sURL = string.Empty;

        tbl.Rows.Clear();
        //doctor_total = 0;
        DB_EReporting db_ER = new DB_EReporting();
        string strQry = string.Empty;


        SalesForce sf = new SalesForce();
        if (ddlmode.SelectedValue == "3")
        {
            dsSalesForce = sf.SalesForceListMgrGet_MgrOnly(Session["div_code"].ToString(), ddlFieldForce.SelectedValue.ToString());
        }
        else
        {
           // dsSalesForce = sf.sp_UserList_getMR_Doc_List(ddlDivision.SelectedValue.ToString(), ddlFieldForce.SelectedValue.ToString());

            strQry = "EXEC sp_get_Rep_DivCode '" + Session["div_code"].ToString() + "', '" + ddlFieldForce.SelectedValue.ToString() + "' ";
            dsSalesForce = db_ER.Exec_DataSet(strQry);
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

                TableCell tc_status4 = new TableCell();
                tc_status4.BorderStyle = BorderStyle.Solid;
                tc_status4.BorderWidth = 1;
                tc_status4.Width = 80;
                tc_status4.RowSpan = 1;
                Literal lit_status4 = new Literal();
                lit_status4.Text = "<center>No.of.Lst.Chm</center>";
                tc_status4.BorderColor = System.Drawing.Color.Black;
                tc_status4.Attributes.Add("Class", "rptCellBorder");
                tc_status4.Style.Add("font-family", "Calibri");
                tc_status4.Style.Add("font-size", "10pt");
                tc_status4.Controls.Add(lit_status4);
                tr_header.Cells.Add(tc_status4);

                TableCell tc_status5 = new TableCell();
                tc_status5.BorderStyle = BorderStyle.Solid;
                tc_status5.BorderWidth = 1;
                tc_status5.Width = 80;
                tc_status5.RowSpan = 1;
                Literal lit_status5 = new Literal();
                lit_status5.Text = "<center>Tagged Chm</center>";
                tc_status5.BorderColor = System.Drawing.Color.Black;
                tc_status5.Attributes.Add("Class", "rptCellBorder");
                tc_status5.Style.Add("font-family", "Calibri");
                tc_status5.Style.Add("font-size", "10pt");
                tc_status5.Controls.Add(lit_status5);
                tr_header.Cells.Add(tc_status5);

                TableCell tc_status6 = new TableCell();
                tc_status6.BorderStyle = BorderStyle.Solid;
                tc_status6.BorderWidth = 1;
                tc_status6.Width = 80;
                tc_status6.RowSpan = 1;
                Literal lit_status6 = new Literal();
                lit_status6.Text = "<center>UnTagged Chm</center>";
                tc_status6.BorderColor = System.Drawing.Color.Black;
                tc_status6.Attributes.Add("Class", "rptCellBorder");
                tc_status6.Style.Add("font-family", "Calibri");
                tc_status6.Style.Add("font-size", "10pt");
                tc_status6.Controls.Add(lit_status6);
                tr_header.Cells.Add(tc_status6);

                TableCell tc_status7 = new TableCell();
                tc_status7.BorderStyle = BorderStyle.Solid;
                tc_status7.BorderWidth = 1;
                tc_status7.Width = 80;
                tc_status7.RowSpan = 1;
                Literal lit_status7 = new Literal();
                lit_status7.Text = "<center>No.of.Lst.Stk</center>";
                tc_status7.BorderColor = System.Drawing.Color.Black;
                tc_status7.Attributes.Add("Class", "rptCellBorder");
                tc_status7.Style.Add("font-family", "Calibri");
                tc_status7.Style.Add("font-size", "10pt");
                tc_status7.Controls.Add(lit_status7);
                tr_header.Cells.Add(tc_status7);

                TableCell tc_status8 = new TableCell();
                tc_status8.BorderStyle = BorderStyle.Solid;
                tc_status8.BorderWidth = 1;
                tc_status8.Width = 80;
                tc_status8.RowSpan = 1;
                Literal lit_status8 = new Literal();
                lit_status8.Text = "<center>Tagged Stk</center>";
                tc_status8.BorderColor = System.Drawing.Color.Black;
                tc_status8.Attributes.Add("Class", "rptCellBorder");
                tc_status8.Style.Add("font-family", "Calibri");
                tc_status8.Style.Add("font-size", "10pt");
                tc_status8.Controls.Add(lit_status8);
                tr_header.Cells.Add(tc_status8);

                TableCell tc_status9 = new TableCell();
                tc_status9.BorderStyle = BorderStyle.Solid;
                tc_status9.BorderWidth = 1;
                tc_status9.Width = 80;
                tc_status9.RowSpan = 1;
                Literal lit_status9 = new Literal();
                lit_status9.Text = "<center>UnTagged Stk</center>";
                tc_status9.BorderColor = System.Drawing.Color.Black;
                tc_status9.Attributes.Add("Class", "rptCellBorder");
                tc_status9.Style.Add("font-family", "Calibri");
                tc_status9.Style.Add("font-size", "10pt");
                tc_status9.Controls.Add(lit_status9);
                tr_header.Cells.Add(tc_status9);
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

                dsDoc = sf.getDrprdMap_Status(drFF["sf_code"].ToString(), Session["div_code"].ToString(), ddlmode.SelectedValue);
                dschm = sf.getchmMap_Status(drFF["sf_code"].ToString(), Session["div_code"].ToString(), ddlmode.SelectedValue);
                dsstk = sf.getstkMap_Status(drFF["sf_code"].ToString(), Session["div_code"].ToString(), ddlmode.SelectedValue);


                //if (ddlmode.SelectedValue == "1")
                //{

                dsDoc = sf.getDrprdMap_Status(drFF["sf_code"].ToString(), Session["div_code"].ToString(), ddlmode.SelectedValue);
                TableCell tc_lst_month = new TableCell();
                HyperLink hyp_lst_month = new HyperLink();
                HyperLink hyp_lst_month1 = new HyperLink();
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

                if (ddlmode.SelectedValue == "10")
                {
                    if (dsDoc.Tables[0].Rows.Count > 0)
                        sfcsts = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                    if (sfcsts == "0")
                    {
                        hyp_lst_month.Text = "✓";
                    }
                    //else if (sfcsts == "1")
                    //{
                    //    hyp_lst_month.Text = "✘";
                    //}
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
                    if (dschm.Tables[0].Rows.Count > 0)
                    {
                        tot_chm = dschm.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                    }
                    else
                    {
                        tot_chm = "0";
                    }

                    if (dsstk.Tables[0].Rows.Count > 0)
                    {
                        tot_stk = dsstk.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                    }
                    else
                    {
                        tot_stk = "0";
                    }
                    if (ddlmode.SelectedValue == "5")
                    {
                        if (dsDoc.Tables[0].Rows.Count > 0)
                            tot_dr = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                        if (ddlmode.SelectedValue == "11")
                            total_doc_reg = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(2).ToString();

                    }
                    else if (ddlmode.SelectedValue == "11")
                    {
                        tot_dr = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                        total_doc_reg = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(2).ToString();
                        total_doc = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                    }
                    else
                    {
                        if (dsDoc.Tables[0].Rows.Count > 0)
                            tot_dr = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                        total_doc = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                        //}
                    }
                    if (ddlmode.SelectedValue != "4")
                    {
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

                    dsDoc1 = sf.getDrgeoMap_Status(drFF["sf_code"].ToString(), Session["div_code"].ToString(), ddlmode.SelectedValue);
                    TableCell tc_lst_month1 = new TableCell();
                    //  HyperLink hyp_lst_month1 = new HyperLink();
                    if (dsDoc1.Tables[0].Rows.Count > 0)

                        tot_dr1 = dsDoc1.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();

                    if (tot_dr1 != "0")
                    {
                        //iTotLstCount += Convert.ToInt16(tot_dr);
                        hyp_lst_month1.Text = tot_dr1;
                        sURL = "&sf_code=" + drFF["Sf_Code"] + "";
                        sURL = "Geo_ShowMap.aspx?sfcode=" + drFF["sf_code"].ToString() + " ";
                        hyp_lst_month1.Attributes["onclick"] = "javascript:window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                        hyp_lst_month1.NavigateUrl = "#";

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

                    dsDoc2 = sf.getUnDrgeoMap_Status(drFF["sf_code"].ToString(), Session["div_code"].ToString(), ddlmode.SelectedValue);
                    TableCell tc_lst_month2 = new TableCell();
                    HyperLink hyp_lst_month2 = new HyperLink();
                    if (dsDoc2.Tables[0].Rows.Count > 0)

                        tot_dr2 = dsDoc2.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();

                    if (tot_dr2 != "0")
                    {
                        //iTotLstCount += Convert.ToInt16(tot_dr);
                        hyp_lst_month2.Text = tot_dr2;
                        // sURL = "&sf_code=" + drFF["Sf_Code"] + "";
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

                    TableCell tc_lst_chm = new TableCell();
                    HyperLink hyp_lst_chm = new HyperLink();

                    if (tot_chm != "0")
                    {
                        hyp_lst_chm.Text = tot_chm;
                        sURL = "&sf_code=" + drFF["Sf_Code"] + "&sf_name=" + drFF["sf_name"] + "&sf_short=" + drFF["sf_Designation_Short_Name"] + "&sf_hq=" + drFF["Sf_HQ"] + "";

                        hyp_lst_chm.Attributes.Add("href", "javascript:showModalPopUpchm('" + drFF["sf_code"].ToString() + "', '" + drFF["sf_name"] + "','" + drFF["sf_Designation_Short_Name"] + "','" + drFF["Sf_HQ"] + "')");
                        hyp_lst_chm.Attributes["onclick"] = "javascript:showModalPopUpchm('" + sURL + "')";
                        hyp_lst_chm.NavigateUrl = "#";
                        hyp_lst_chm.BackColor = System.Drawing.Color.White;
                    }

                    else
                    {
                        hyp_lst_chm.Text = "-";
                    }

                    tc_lst_chm.BorderStyle = BorderStyle.Solid;
                    tc_lst_chm.BorderWidth = 1;
                    tc_lst_chm.BackColor = System.Drawing.Color.White;
                    tc_lst_chm.Width = 200;
                    tc_lst_chm.HorizontalAlign = HorizontalAlign.Center;
                    tc_lst_chm.VerticalAlign = VerticalAlign.Middle;
                    tc_lst_chm.Controls.Add(hyp_lst_chm);
                    tc_lst_chm.Style.Add("font-family", "Calibri");
                    tc_lst_chm.Style.Add("font-size", "10pt");
                    tc_lst_chm.Style.Add("text-align", "center");
                    tc_lst_chm.Attributes.Add("Class", "rptCellBorder");
                    tr_det.Cells.Add(tc_lst_chm);

                    dsDoc5 = sf.getChmgeoMap_Status(drFF["sf_code"].ToString(), Session["div_code"].ToString(), ddlmode.SelectedValue);
                    TableCell tc_lst_chm1 = new TableCell();
                    HyperLink hyp_lst_chm1 = new HyperLink();
                    if (dsDoc5.Tables[0].Rows.Count > 0)

                        tot_chm1 = dsDoc5.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();

                    if (tot_chm1 != "0")
                    {
                        //iTotLstCount += Convert.ToInt16(tot_dr);
                        hyp_lst_chm1.Text = tot_chm1;
                        sURL = "&sf_code=" + drFF["Sf_Code"] + "";
                        sURL = "Geo_ShowMap_Chm.aspx?sfcode=" + drFF["sf_code"].ToString() + " ";
                        hyp_lst_chm1.Attributes["onclick"] = "javascript:window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                        hyp_lst_chm1.NavigateUrl = "#";
                    }
                    else
                    {
                        hyp_lst_chm1.Text = "-";
                    }

                    tc_lst_chm1.BorderStyle = BorderStyle.Solid;
                    tc_lst_chm1.BorderWidth = 1;
                    tc_lst_chm1.BackColor = System.Drawing.Color.White;
                    tc_lst_chm1.Width = 200;
                    tc_lst_chm1.HorizontalAlign = HorizontalAlign.Center;
                    tc_lst_chm1.VerticalAlign = VerticalAlign.Middle;
                    tc_lst_chm1.Controls.Add(hyp_lst_chm1);
                    tc_lst_chm1.Style.Add("font-family", "Calibri");
                    tc_lst_chm1.Style.Add("font-size", "10pt");
                    tc_lst_chm1.Style.Add("text-align", "center");
                    tc_lst_chm1.Attributes.Add("Class", "rptCellBorder");
                    tr_det.Cells.Add(tc_lst_chm1);

                    dsDoc6 = sf.getUnChmgeoMap_Status(drFF["sf_code"].ToString(), Session["div_code"].ToString(), ddlmode.SelectedValue);
                    TableCell tc_lst_chm2 = new TableCell();
                    HyperLink hyp_lst_chm2 = new HyperLink();
                    if (dsDoc6.Tables[0].Rows.Count > 0)

                        tot_chm6 = dsDoc6.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();

                    if (tot_chm6 != "0")
                    {
                        hyp_lst_chm2.Text = tot_chm6;
                    }
                    else
                    {
                        hyp_lst_chm2.Text = "-";
                    }
                    tc_lst_chm2.BorderStyle = BorderStyle.Solid;
                    tc_lst_chm2.BorderWidth = 1;
                    tc_lst_chm2.BackColor = System.Drawing.Color.White;
                    tc_lst_chm2.Width = 200;
                    tc_lst_chm2.HorizontalAlign = HorizontalAlign.Center;
                    tc_lst_chm2.VerticalAlign = VerticalAlign.Middle;
                    tc_lst_chm2.Controls.Add(hyp_lst_chm2);
                    tc_lst_chm2.Style.Add("font-family", "Calibri");
                    tc_lst_chm2.Style.Add("font-size", "10pt");
                    tc_lst_chm2.Style.Add("text-align", "center");
                    tc_lst_chm2.Attributes.Add("Class", "rptCellBorder");
                    tr_det.Cells.Add(tc_lst_chm2);
                    TableCell tc_lst_stk = new TableCell();
                    HyperLink hyp_lst_stk = new HyperLink();

                    if (tot_stk != "0")
                    {
                        hyp_lst_stk.Text = tot_stk;
                        sURL = "&sf_code=" + drFF["Sf_Code"] + "&sf_name=" + drFF["sf_name"] + "&sf_short=" + drFF["sf_Designation_Short_Name"] + "&sf_hq=" + drFF["Sf_HQ"] + "";

                        hyp_lst_stk.Attributes.Add("href", "javascript:showModalPopUpstk('" + drFF["sf_code"].ToString() + "', '" + drFF["sf_name"] + "','" + drFF["sf_Designation_Short_Name"] + "','" + drFF["Sf_HQ"] + "')");
                        hyp_lst_stk.Attributes["onclick"] = "javascript:showModalPopUpstk('" + sURL + "')";
                        hyp_lst_stk.NavigateUrl = "#";
                        hyp_lst_stk.BackColor = System.Drawing.Color.White;
                    }
                    else
                    {
                        hyp_lst_stk.Text = "-";
                    }

                    tc_lst_stk.BorderStyle = BorderStyle.Solid;
                    tc_lst_stk.BorderWidth = 1;
                    tc_lst_stk.BackColor = System.Drawing.Color.White;
                    tc_lst_stk.Width = 200;
                    tc_lst_stk.HorizontalAlign = HorizontalAlign.Center;
                    tc_lst_stk.VerticalAlign = VerticalAlign.Middle;
                    tc_lst_stk.Controls.Add(hyp_lst_stk);
                    tc_lst_stk.Style.Add("font-family", "Calibri");
                    tc_lst_stk.Style.Add("font-size", "10pt");
                    tc_lst_stk.Style.Add("text-align", "center");
                    tc_lst_stk.Attributes.Add("Class", "rptCellBorder");
                    tr_det.Cells.Add(tc_lst_stk);

                    dsstk1 = sf.getStkgeoMap_Status(drFF["sf_code"].ToString(), Session["div_code"].ToString(), ddlmode.SelectedValue);
                    TableCell tc_lst_stk1 = new TableCell();
                    HyperLink hyp_lst_stk1 = new HyperLink();
                    if (dsstk1.Tables[0].Rows.Count > 0)
                        tot_stk1 = dsstk1.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                    if (tot_stk1 != "0")
                    {
                        //iTotLstCount += Convert.ToInt16(tot_dr);
                        hyp_lst_stk1.Text = tot_stk1;
                        sURL = "&sf_code=" + drFF["Sf_Code"] + "";
                        sURL = "Geo_ShowMap_stk.aspx?sfcode=" + drFF["sf_code"].ToString() + " ";
                        hyp_lst_stk1.Attributes["onclick"] = "javascript:window.open('" + sURL + "','_blank','PopUp',0,'resizable=yes,toolbar=no,menubar=no,status=no,width=1000,height=600,left=0,top=0');";
                        hyp_lst_stk1.NavigateUrl = "#";
                    }
                    else
                    {
                        hyp_lst_stk1.Text = "-";
                    }
                    tc_lst_stk1.BorderStyle = BorderStyle.Solid;
                    tc_lst_stk1.BorderWidth = 1;
                    tc_lst_stk1.BackColor = System.Drawing.Color.White;
                    tc_lst_stk1.Width = 200;
                    tc_lst_stk1.HorizontalAlign = HorizontalAlign.Center;
                    tc_lst_stk1.VerticalAlign = VerticalAlign.Middle;
                    tc_lst_stk1.Controls.Add(hyp_lst_stk1);
                    tc_lst_stk1.Style.Add("font-family", "Calibri");
                    tc_lst_stk1.Style.Add("font-size", "10pt");
                    tc_lst_stk1.Style.Add("text-align", "center");
                    tc_lst_stk1.Attributes.Add("Class", "rptCellBorder");
                    tr_det.Cells.Add(tc_lst_stk1);

                    dsstk2 = sf.getUnStkgeoMap_Status(drFF["sf_code"].ToString(), Session["div_code"].ToString(), ddlmode.SelectedValue);
                    TableCell tc_lst_stk2 = new TableCell();
                    HyperLink hyp_lst_stk2 = new HyperLink();
                    if (dsstk2.Tables[0].Rows.Count > 0)
                        tot_stk2 = dsstk2.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();

                    if (tot_stk2 != "0")
                    {
                        hyp_lst_stk2.Text = tot_stk2;
                    }
                    else
                    {
                        hyp_lst_stk2.Text = "-";
                    }
                    tc_lst_stk2.BorderStyle = BorderStyle.Solid;
                    tc_lst_stk2.BorderWidth = 1;
                    tc_lst_stk2.BackColor = System.Drawing.Color.White;
                    tc_lst_stk2.Width = 200;
                    tc_lst_stk2.HorizontalAlign = HorizontalAlign.Center;
                    tc_lst_stk2.VerticalAlign = VerticalAlign.Middle;
                    tc_lst_stk2.Controls.Add(hyp_lst_stk2);
                    tc_lst_stk2.Style.Add("font-family", "Calibri");
                    tc_lst_stk2.Style.Add("font-size", "10pt");
                    tc_lst_stk2.Style.Add("text-align", "center");
                    tc_lst_stk2.Attributes.Add("Class", "rptCellBorder");
                    tr_det.Cells.Add(tc_lst_stk2);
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
}