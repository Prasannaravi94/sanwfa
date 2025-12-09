using System;
using System.Web.UI.HtmlControls;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Windows;
using System.IO;
using System.Data;
using iTextSharp.text;
using iTextSharp.text.pdf;
using iTextSharp.text.html;
using iTextSharp.text.html.simpleparser;
using System.Text;
using Bus_EReport;
using System.Net;
using DBase_EReport;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class MasterFiles_MR_Hospital_Hos_CIPlstdr_Zoom : System.Web.UI.Page
{
    string Hospital_Code = string.Empty;
    string div_code = string.Empty;
    string sf_code = string.Empty;
    DataSet dshospital = null;
    string Type = string.Empty;
    string sf_name = string.Empty;
    string sf_type = string.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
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
            Hospital_Code = Request.QueryString["Hospital_Code"];
            sf_name = Request.QueryString["sf_name"];
            sf_code = Request.QueryString["sf_code"];
            Type = Request.QueryString["Type"];
            Hos_Recortd();
        }
    }
    private void Hos_Recortd()
    {
      
        Hospital hos = new Hospital();
        dshospital = hos.Hos_record(Hospital_Code,sf_code,Type,div_code);
        if (dshospital.Tables[0].Rows.Count > 0)
        {

            Grd_HosCIP.Visible = true;
            Grd_HosCIP.DataSource = dshospital;
            Grd_HosCIP.DataBind();
        }
        else
        {
            Grd_HosCIP.DataSource = dshospital;
            Grd_HosCIP.DataBind();
        }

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
        objgridviewrow.Cells.Add(objtablecell);
    }
    protected void Grd_HosCIP_RowCreated(object sender, GridViewRowEventArgs e)
    {

        if (e.Row.RowType == DataControlRowType.Header)
        {
            //
            #region Object
            //Creating a gridview object            
            GridView objGridView = (GridView)sender;

            //Creating a gridview row object
            GridViewRow objgridviewrow = new GridViewRow(1, 0, DataControlRowType.Header, DataControlRowState.Insert);
            //Creating a table cell object
            TableCell objtablecell = new TableCell();
            #endregion
            //
            #region Merge cells
            if (Type == "2")
            {
                LblForceName.Text = sf_name;
                typecnt.Text = "CIP Drs Count";
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "S.No", "#0097AC", true);
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "CIP Name", "#0097AC", true);
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Address", "#0097AC", true);
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Mobile", "#0097AC", true);
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Hospital Name", "#0097AC", true);
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Class", "#0097AC", true);
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Qualification", "#0097AC", true);
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Department", "#0097AC", true);
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Designation", "#0097AC", true);

                objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);
            }
            else if(Type=="1")
            {

                LblForceName.Text = sf_name;
                typecnt.Text = "Listed Drs Count";
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "S.No", "#0097AC", true);
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Listeddr Name", "#0097AC", true);
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Address", "#0097AC", true);
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Speciality", "#0097AC", true);
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Category", "#0097AC", true);
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Class", "#0097AC", true);
                AddMergedCells(objgridviewrow, objtablecell, 1, 0, "Qualification", "#0097AC", true);

                objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);
            }
            //
            #endregion
            //
        }
    }
  
}