using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Drawing;
public partial class MasterFiles_UniqueChem_Approval_Pending : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsDoc = null;
    string div_code = string.Empty;
    string sfCode = string.Empty;
    DataSet dsListedDR = null;
    string sQryStr = string.Empty;
    int search = 0;
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sfCode = Session["sf_code"].ToString();
     
        if (!Page.IsPostBack)
        {
            
         //menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;
            btnAdd_Pending.BackColor = Color.LightPink;
            lblReject.Visible = true;
            btnReject.BackColor = Color.LightGreen;
            lblADD.Visible = false;
            FillHsptl_Reject();
        }        
    }
  
    private void FillHsptl()
    {
        grdChem.Columns[6].Visible = false;
        Chemist LstDoc = new Chemist();
        dsDoc = LstDoc.Hsptl_Pending(sfCode, div_code);
        if (dsDoc.Tables[0].Rows.Count > 0)
        {
            grdChem.Visible = true;
            grdChem.DataSource = dsDoc;
            grdChem.DataBind();
        }
        else
        {
            grdChem.DataSource = dsDoc;
            grdChem.DataBind();
        }
    }
    protected void grdChem_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.Header)
        {
            //Territory terr = new Territory();
            //DataSet dsTerritory = new DataSet();
            //dsTerritory = terr.getWorkAreaName(div_code);
            //if (dsTerritory.Tables[0].Rows.Count > 0)
            //{
            //    e.Row.Cells[8].Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();                      
            //}
        }
    }
 
    private void FillHsptl_Reject()
    {
      
       grdChem.Columns[6].Visible = true;
       Chemist LstDoc = new Chemist();
        dsDoc = LstDoc.Hsptl_Rej_List(sfCode,div_code);
        if (dsDoc.Tables[0].Rows.Count > 0)
        {
            grdChem.Visible = true;
            grdChem.DataSource = dsDoc;
            grdChem.DataBind();
            foreach (GridViewRow row in grdChem.Rows)
            {
                LinkButton lnkdeact = (LinkButton)row.FindControl("lnkcount");
                Label lblmode = (Label)row.FindControl("lblmode");

             
            }
        }
        else
        {
            grdChem.DataSource = dsDoc;
            grdChem.DataBind();
        }
    }   
    protected DataSet Doc_Territory()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.FetchTerritory(sfCode);
        return dsListedDR;
    }




    protected void btnAdd_Pending_Click(object sender, EventArgs e)
    {
        lblADD.Visible = true;   
        lblReject.Visible = false;
        btnAdd_Pending.BackColor = Color.LightGreen;     
        btnReject.BackColor = Color.LightPink;
        FillHsptl();
       
    }
   
    protected void btnReject_Click(object sender, EventArgs e)
    {
        lblReject.Visible = true;
        lblADD.Visible = false;
    
     
        btnAdd_Pending.BackColor = Color.LightPink;
        btnReject.BackColor = Color.LightGreen;
        FillHsptl_Reject();
    }
}