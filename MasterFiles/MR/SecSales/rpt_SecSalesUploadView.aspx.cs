using Bus_EReport;
using DBase_EReport;
using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class MasterFiles_MR_SecSales_rpt_SecSalesUploadView : System.Web.UI.Page
{
    string div_code = string.Empty;
    string sf_code = string.Empty;
    string Month = string.Empty;
    string Year = string.Empty;
    string strFieledForceName = string.Empty;
    DataTable dtrowClr = new DataTable();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            div_code = Session["div_code"].ToString();
            sf_code = Request.QueryString["sf_code"].ToString();
            Month = Request.QueryString["Month"].ToString();
            Year = Request.QueryString["Year"].ToString();
            strFieledForceName = Request.QueryString["Sf_Name"].ToString();

            SalesForce sf = new SalesForce();
            string strFrmMonth = sf.getMonthName(Month.Trim());
            lblHead.Text = "Stockist statement Upload " + strFrmMonth + " " + Year;
            LblForceName.Text = "Field Force Name : " + strFieledForceName;
            FillReport();
        }
    }
    private void FillReport()
    {
        DB_EReporting db = new DB_EReporting();
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        SqlCommand cmd = new SqlCommand("Sp_SecSalesUploadView", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Division_Code", Convert.ToInt32(div_code));
        cmd.Parameters.AddWithValue("@SfCode", sf_code);
        cmd.Parameters.AddWithValue("@Trans_Month", Month);
        cmd.Parameters.AddWithValue("@Trans_Year", Year);
        cmd.CommandTimeout = 600;
        SqlDataAdapter da = new SqlDataAdapter(cmd);

        DataSet dsts = new DataSet();
        da.Fill(dsts);
        dsts.Tables[0].Columns.Remove("sf_code");
        dsts.Tables[0].Columns.Remove("Stockist_Code");

        dtrowClr = dsts.Tables[0].Copy();

        GrdFixation.DataSource = dsts.Tables[0];
        GrdFixation.DataBind();
    }
    protected void GrdFixation_RowCreated(object sender, GridViewRowEventArgs e)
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

            #region Merge cells

            AddMergedCells(objgridviewrow, objtablecell, 0, "FieldForce Name", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Emp code", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Designation", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "HQ", "#0097AC", true);

            AddMergedCells(objgridviewrow, objtablecell, 0, "Stockist", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Stockist ERP code", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Stockist HQ", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Stockist State", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Submitted Date", "#0097AC", true);

            AddMergedCells(objgridviewrow, objtablecell, 0, "Status", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Download link", "#0097AC", true);


            objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);
            #endregion
        }
    }
    protected void AddMergedCells(GridViewRow objgridviewrow, TableCell objtablecell, int colspan, string celltext, string backcolor, bool bRowspan)
    {
        objtablecell = new TableCell();
        objtablecell.Text = celltext;
        objtablecell.ColumnSpan = colspan;
        objtablecell.Style.Add("background-color", backcolor);
        objtablecell.Style.Add("color", "white");
        objtablecell.Style.Add("border-color", "black");
        objtablecell.HorizontalAlign = HorizontalAlign.Center;
        objgridviewrow.Cells.Add(objtablecell);
    }
    protected void GrdFixation_RowDataBound(object sender, GridViewRowEventArgs e)
    {

        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            int indx = e.Row.RowIndex;
            for (int l = 0; l < e.Row.Cells.Count; l++)
            {
                if (l == 8)
                {
                    if (dtrowClr.Rows[indx]["UploadPath"].ToString() == string.Empty)
                    {
                        e.Row.Cells[l].Text = string.Empty;
                        e.Row.Cells[l+2].Text = string.Empty;
                        e.Row.Cells[l + 1].Attributes.Add("style", "color:red;");
                    }
                    else { e.Row.Cells[l + 1].Attributes.Add("style", "color:green;"); }
                }

            }
        }
    }
    protected void DownloadFile(object sender, EventArgs e)
    {
        string filePath = "/SSUploadStatement/" + (sender as LinkButton).CommandArgument;
        Response.ContentType = ContentType;
        Response.AppendHeader("Content-Disposition", "attachment; filename=" + Path.GetFileName(filePath));
        Response.WriteFile(filePath);
        Response.End();
    }

}