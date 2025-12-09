using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Drawing; 
public partial class MasterFiles_MR_ListedDr_Approval_Pending : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsDoc = null;
    string div_code = string.Empty;
    string sfCode = string.Empty;
    DataSet dsListedDR = null;
    string sQryStr = string.Empty;
    int search = 0;
    DataSet dslst = null;
    ListedDR lisapp = new ListedDR();
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sfCode = Session["sf_code"].ToString();
     
        if (!Page.IsPostBack)
        {
            
         //menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;
            btnAdd_Pending.BackColor = Color.LightGreen;
            btnDeact_Pending.BackColor = Color.LightPink;
            btnReject.BackColor = Color.LightPink;
            lblADD.Visible = true;
            FillDoc();
        }        
    }
  
    private void FillDoc()
    {
        grddeactive.Visible = false;
        grdreject.Visible = false;
        grdDoctor.Visible = true;
        ListedDR LstDoc = new ListedDR();
        dslst = lisapp.Getlstddr(sfCode, div_code);
        if (dslst.Tables[0].Rows.Count > 0 && dslst.Tables[0].Rows[0]["lstdr_am1"].ToString() != null && dslst.Tables[0].Rows[0]["lstdr_am1"].ToString() != "")
        {
            dsDoc = LstDoc.getListedDr_Add_approve_OnePendingsts_Twin(sfCode);
            
        }
        else
        {
            dsDoc = LstDoc.getListedDr_Add_approve_OnePendingsts_single(sfCode);
            
        }

           // dsDoc = LstDoc.getListedDr_Add_approve_OnePendingsts(sfCode);impo
        if (dsDoc.Tables[0].Rows.Count > 0)
        {
           
            grdDoctor.Visible = true;

            grdDoctor.DataSource = dsDoc;
            grdDoctor.DataBind();
        }
        else
        {
            grdDoctor.DataSource = dsDoc;
            grdDoctor.DataBind();
        }
    }
    protected void grdDoctor_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.Header)
        {
            Territory terr = new Territory();
            DataSet dsTerritory = new DataSet();
            dsTerritory = terr.getWorkAreaName(div_code);
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                e.Row.Cells[7].Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();                      
            }
        }
    }
    private void FillDoc_React()
    {
        grdDoctor.Visible = false;
        grdreject.Visible = false;
        grddeactive.Visible = true;
        ListedDR LstDoc = new ListedDR();
        dsDoc = LstDoc.getListedDr_React_approve(sfCode);
        if (dsDoc.Tables[0].Rows.Count > 0)
        {
           
            grddeactive.Visible = true;
            grddeactive.DataSource = dsDoc;
            grddeactive.DataBind();
        }
        else
        {
            grddeactive.DataSource = dsDoc;
            grddeactive.DataBind();
        }
    }
    private void FillDoc_Reject()
    {
        grddeactive.Visible = false;
        grdDoctor.Visible = false;
        grdreject.Visible = true;
        ListedDR LstDoc = new ListedDR();
        dsDoc = LstDoc.getListedDr_Reject_Temp(sfCode);
        if (dsDoc.Tables[0].Rows.Count > 0)
        {
            grdreject.Visible = true;
            grdreject.DataSource = dsDoc;
            grdreject.DataBind();
        }
        else
        {
            grdreject.DataSource = dsDoc;
            grdreject.DataBind();
        }
    }   
    protected DataSet Doc_Territory()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.FetchTerritory(sfCode);
        return dsListedDR;
    }

    protected DataSet Doc_Category()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.FetchCategory(sfCode);
        return dsListedDR;
    }

    protected DataSet Doc_Speciality()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.FetchSpeciality(sfCode);
        return dsListedDR;
    }

    protected DataSet Doc_Class()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.FetchClass(sfCode);
        return dsListedDR;
    }
    protected DataSet Doc_Qualification()
    {
        ListedDR lstDR = new ListedDR();
        dsListedDR = lstDR.FetchQualification(sfCode);
        return dsListedDR;
    }

    protected void btnAdd_Pending_Click(object sender, EventArgs e)
    {
        lblADD.Visible = true;
        lblDeAct.Visible = false;
        lblReject.Visible = false;
        btnAdd_Pending.BackColor = Color.LightGreen;
        btnDeact_Pending.BackColor = Color.LightPink;
        btnReject.BackColor = Color.LightPink;
        FillDoc();
       
    }
    protected void btnDeact_Pending_Click(object sender, EventArgs e)
    {
        lblADD.Visible = false;
        lblDeAct.Visible = true;
        lblReject.Visible = false;
        btnDeact_Pending.BackColor = Color.LightGreen;
        btnAdd_Pending.BackColor = Color.LightPink;
        btnReject.BackColor = Color.LightPink;
        FillDoc_React();
        
    }
    protected void btnReject_Click(object sender, EventArgs e)
    {
        lblReject.Visible = true;
        lblADD.Visible = false;
        lblDeAct.Visible = false;
        btnDeact_Pending.BackColor = Color.LightPink;
        btnAdd_Pending.BackColor = Color.LightPink;
        btnReject.BackColor = Color.LightGreen;
        FillDoc_Reject();
    }
}