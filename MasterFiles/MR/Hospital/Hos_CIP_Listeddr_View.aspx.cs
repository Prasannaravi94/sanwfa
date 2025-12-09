using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using DBase_EReport;
using System.Data.SqlClient;

public partial class MasterFiles_MR_Hospital_Hos_CIP_Listeddr_View : System.Web.UI.Page
{

    string div_code = string.Empty;
    string sf_code = string.Empty;
    DataSet dsSalesforce = null;
    DataSet dshospital = null;
    string sf_type = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        sf_code = Session["sf_code"].ToString();
        sf_type = Session["sf_type"].ToString();

        if (sf_type == "3")
        {
            div_code = Session["div_code"].ToString();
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
            if (Session["sf_type"].ToString() == "2" || Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
            {
                FillMR();
            }
           
        }
        if (Session["sf_type"].ToString() == "1")
        {
            sf_code = Session["sf_code"].ToString();
            UserControl_MR_Menu c1 =
                (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
            Divid.Controls.Add(c1);
            c1.FindControl("btnBack").Visible = false;
            c1.Title = this.Page.Title;
            pnlSf.Visible = false;

           // pnltype.Visible = true;
        }
        else if (Session["sf_type"].ToString() == "2")
        {
            sf_code = Session["sf_code"].ToString();
            UserControl_MGR_Menu c1 =
            (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
            Divid.Controls.Add(c1);
            c1.FindControl("btnBack").Visible = false;
            c1.Title = this.Page.Title;
            pnlSf.Visible = true;
            //pnltype.Visible = true;
            // FillMR();
            //btnGo_Click(sender, e);

        }
        else if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
        {
            sf_code = Session["sf_code"].ToString();
            if (Session["sf_code_Temp"] != null)
            {
                sf_code = Session["sf_code_Temp"].ToString();
            }
            UserControl_MenuUserControl c1 =
                   (UserControl_MenuUserControl)LoadControl("~/UserControl/MenuUserControl.ascx");
            Divid.Controls.Add(c1);
            c1.FindControl("btnBack").Visible = false;
            c1.Title = this.Page.Title;
            pnlSf.Visible = true;
            //pnltype.Visible = true;
            //btnGo_Click(sender, e);
        }
       
    }
    protected void Grd_HoscipLstdr_View_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            int iInx = e.Row.RowIndex;

            //for (int i = 2; i < e.Row.Cells.Count; i++)
            //{
            //    if (e.Row.Cells[i].Text == "0")
            //    {
            //        e.Row.Cells[i].Text = "-";

            //    }
            //    else
            //    {

            //        e.Row.Cells[2].Text = string.Join(",", e.Row.Cells[2].Text);

            //    }

            //}

            //for (int i = 8, j = 0; i < e.Row.Cells.Count; i++)
            //{
            //if (e.Row.Cells[i].Text != "0")
            //{
            HyperLink hLink = new HyperLink();
            HyperLink hLink1 = new HyperLink();
         
            hLink.Text = e.Row.Cells[3].Text;
            hLink1.Text = e.Row.Cells[4].Text;


            hLink.Attributes.Add("href", "javascript:showModalPopUp('" + e.Row.Cells[1].Text + "', '" + sf_code + "','1','" + ddlFieldForce .SelectedItem.Text+ "')");
            hLink1.Attributes.Add("href", "javascript:showModalPopUp('" + e.Row.Cells[1].Text + "', '" + sf_code + "','2','" + ddlFieldForce.SelectedItem.Text + "')");
         
            hLink.ToolTip = "Click here";
            hLink1.ToolTip = "Click here";
         

            hLink.ForeColor = System.Drawing.Color.Blue;
            hLink1.ForeColor = System.Drawing.Color.Blue;
        

            e.Row.Cells[3].Controls.Add(hLink);
            e.Row.Cells[4].Controls.Add(hLink1);
          

            int k = Convert.ToInt32(e.Row.Cells[0].Text) - 1;
            //e.Row.Attributes.Add("style", "background-color:" + "#" + Convert.ToString(dtrowClr.Rows[k][6].ToString()));
            //j++;

            //if (e.Row.Cells[i].Text == "&nbsp;" || e.Row.Cells[i].Text == "0")
            //{
            //    e.Row.Cells[i].Text = "-";
            //}
            e.Row.Cells[3].Attributes.Add("align", "center");
            e.Row.Cells[4].Attributes.Add("align", "center");
         


            // }

           e.Row.Cells[1].Visible = false;

        }


    }
    private void Fill_HosCiplstDr_Vw()
    {
        sf_code = ddlFieldForce.SelectedValue;

        Hospital hos = new Hospital();
        dshospital = hos.gethoscipdrvw(sf_code, div_code);
        if(dshospital.Tables[0].Rows.Count>0)
        {

            Grd_HoscipLstdr_View.Visible = true;
            Grd_HoscipLstdr_View.DataSource = dshospital;
            Grd_HoscipLstdr_View.DataBind();
        }
        else
        {
            Grd_HoscipLstdr_View.DataSource = dshospital;
            Grd_HoscipLstdr_View.DataBind();
        }

        int k = hos.RecordCount_count(sf_code, div_code);
        HyperLink1.Text = "UnMapped Doctor Count: " + k.ToString();
        HyperLink hLink = new HyperLink();
        hLink.Text = HyperLink1.Text;

        hLink.Attributes.Add("href", "javascript:showModalPopUp_New('" + ddlFieldForce.SelectedValue + "','" + ddlFieldForce.SelectedItem + "' )");
        hLink.ToolTip = "Click here";
        //hLink.ForeColor = System.Drawing.Color.Blue;
        hLink.Style.Add("text-decoration", "none");
        //hLink.Style.Add("color", "black");
        hLink.Style.Add("cursor", "hand");
        HyperLink1.Controls.Add(hLink);
    }
    protected void AddMergedCells(GridViewRow objgridviewrow, TableCell objtablecell, int rowSpan, int colspan, string celltext, string backcolor, bool bRowspan)
    {
        objtablecell = new TableCell();
        objtablecell.Text = celltext;
        objtablecell.ColumnSpan = colspan;
        objtablecell.RowSpan = rowSpan;
        objtablecell.Style.Add("background-color", backcolor);
        objtablecell.Style.Add("color", "white");
        objtablecell.Style.Add("border-color", "black");
        objtablecell.HorizontalAlign = HorizontalAlign.Center;
        objtablecell.Wrap = false;
        objgridviewrow.Cells.Add(objtablecell);
    }
  
    private void FillMR()
    {
        SalesForce sf = new SalesForce();
        // Added by Sridevi - to Check for Audit Manager

        DataSet dsmgrsf = new DataSet();
        SalesForce ds = new SalesForce();

        // Check if the manager has a team
        DataSet DsAudit = ds.SF_Hierarchy(div_code, sf_code);
        if (DsAudit.Tables[0].Rows.Count > 0)
        {
            dsSalesforce = sf.SalesForceList_New_GetMr(div_code, sf_code);
        }
        else
        {
            // Fetch Managers Audit Team
            DataTable dt = ds.getAuditManagerTeam_GetMR(div_code, sf_code, 0);
            dsmgrsf.Tables.Add(dt);
            dsSalesforce = dsmgrsf;
        }
        if (dsSalesforce.Tables[0].Rows.Count > 0)
        {
            ddlFieldForce.DataValueField = "SF_Code";
            ddlFieldForce.DataTextField = "Sf_Name";
            ddlFieldForce.DataSource = dsSalesforce;
            ddlFieldForce.DataBind();

        }
    }
    protected void btnGo_Click(object sender, EventArgs e)
    {
        sf_code = ddlFieldForce.SelectedValue;

        Fill_HosCiplstDr_Vw();
    }
    protected void Grd_HoscipLstdr_View_RowCreated(object sender, GridViewRowEventArgs e)
    {

        if (e.Row.RowType == DataControlRowType.Header)
        {
            #region Object
            //Creating a gridview object            
            GridView objGridView = (GridView)sender;

            //Creating a gridview row object
            GridViewRow objgridviewrow = new GridViewRow(1, 0, DataControlRowType.Header, DataControlRowState.Insert);
            //Creating a table cell object
            TableCell objtablecell = new TableCell();

            GridViewRow objgridviewrow1 = new GridViewRow(2, 0, DataControlRowType.Header, DataControlRowState.Insert);
            // Creating a table cell object
            TableCell objtablecell1 = new TableCell();


            GridViewRow objgridviewrow2 = new GridViewRow(3, 0, DataControlRowType.Header, DataControlRowState.Insert);
            //Creating a table cell object
            TableCell objtablecell2 = new TableCell();
            #endregion
            #region Merge cells

            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "S.No", "#A6A6D2", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Hospital Name", "#A6A6D2", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Listeddr Count", "#A6A6D2", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "CIP Count", "#A6A6D2", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, 0, "Total", "#A6A6D2", true);


            objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);
            //objGridView.Controls[0].Controls.AddAt(1, objgridviewrow1);
            //objGridView.Controls[0].Controls.AddAt(2, objgridviewrow2);

            #endregion
        }
    }
}