using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.Data;
using System.Collections;
using System.Configuration;
using Bus_EReport;
public partial class MasterFiles_MR_Miscellanious_Zoom : System.Web.UI.Page
{
    bool isSavedPage  = false;
    string sfcode = "";
    string monthId = "";
    string yearID = "";
    string divCode = "";
    string gt = "";
    double DA = 0;
    Distance_calculation Exp = new Distance_calculation();
    protected void Page_Load(object sender, EventArgs e)
    {
        
        sfcode = Request.QueryString["sf_code"].ToString();
        monthId = Request.QueryString["month"].ToString();
        divCode = Convert.ToString(Session["div_code"]);

        yearID = Request.QueryString["year"].ToString();
        mnthtxtId.InnerHtml = monthId;
        yrtxtId.InnerHtml = yearID;
 		

        DataTable ds = Exp.getFieldForce(divCode, sfcode);
       
        fieldforceId.InnerHtml = "Fieldforce Name :" + ds.Rows[0]["sf_name"].ToString();
        hqId.InnerHtml = "HQ :" + ds.Rows[0]["sf_hq"].ToString();
        empId.InnerHtml = "Employee_ID :" + ds.Rows[0]["Employee_Id"].ToString();

        DataTable t1 = Exp.getmissZoom(monthId, yearID, sfcode);
       


       
        grdExpMain.Visible = true;
        grdExpMain.DataSource = t1;
        grdExpMain.DataBind();

        
      
    }
    protected void grdExpense_RowDataBound(object sender, GridViewRowEventArgs e)
    {


        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            string str = string.Empty;
            string con_Fare = string.Empty;
            string con_Mis = string.Empty;


            Label lbl_MisAmt = (Label)e.Row.FindControl("lbl_MisAmt");
            if (lbl_MisAmt.Text != "")
            {
                DA += Convert.ToDouble(lbl_MisAmt.Text);
            }
        }
        if (e.Row.RowType == DataControlRowType.Footer)
        {


            Label ftlblMisAmt = (Label)e.Row.FindControl("ftlblMisAmt");
            if (DA != 0)
            {
                ftlblMisAmt.Text = DA.ToString();
            }
        }
    }

   
}