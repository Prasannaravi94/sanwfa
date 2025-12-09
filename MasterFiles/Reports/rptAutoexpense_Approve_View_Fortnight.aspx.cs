using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;
public partial class MasterFiles_Subdiv_Salesforcewise : System.Web.UI.Page
{

    #region "Declaration"
    DataSet dsSubDivision = null;
    int subdivcode = 0;
    int subdivision_code = 0;
    string divcode = string.Empty;
    string sfcode = string.Empty;
    string subdiv_sname = string.Empty;
    string subdiv_name = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    string strMultiDiv = string.Empty;
    int time;
    string sf_type = "";
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Convert.ToString(Session["div_code"]);

        if (Session["sf_type"].ToString() == "1")
        {
            sfcode = Session["sf_code"].ToString();
            UserControl_MR_Menu Usc_MR =
            (UserControl_MR_Menu)LoadControl("~/UserControl/MR_Menu.ascx");
            Divid.Controls.Add(Usc_MR);
            Usc_MR.Title = this.Page.Title;
            Usc_MR.FindControl("btnBack").Visible = false;
            //lblTerrritory.Text = "<span style='font-weight: bold;color:Blue;font-names:verdana'>HQ :</span>" +
              //                   "<span style='font-weight: bold;color:Red'>  " + Session["sf_HQ"] + "</span>";
            //btnBack.Visible = true;

        }
        else
        {
            sfcode = Session["sf_code"].ToString();
            UserControl_MGR_Menu c1 =
             (UserControl_MGR_Menu)LoadControl("~/UserControl/MGR_Menu.ascx");
            Divid.Controls.Add(c1);
            c1.FindControl("btnBack").Visible = false;
            //btnBack.Visible = true;
            c1.Title = this.Page.Title;
            //   Session["backurl"] = "LstDoctorList.aspx";
            //lblTerrritory.Text = "<span style='font-weight: bold;color:Blue;font-names:verdana'>HQ :</span>" +
              //                   "<span style='font-weight: bold;color:Red'>  " + Session["sf_HQ"] + "</span>";

        }
         


        //sfcode = Convert.ToString(Session["Sf_Code"]); 
        if (!Page.IsPostBack)
        {
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            if (Session["sf_type"].ToString() == "2")
            {
                //Filldiv();
                DataSet dsdiv = new DataSet();
                Product prd = new Product();
                dsdiv = prd.getMultiDivsf_Name(sfcode);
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
                        //FillProd();
                    }

                }
            }
            //menu1.Title = this.Page.Title;
            //menu1.FindControl("btnBack").Visible = false;
            FillFieldForcediv(divcode);
            ddlSubdiv.Focus();
            GetMyMonthList();
            bind_year_ddl();
        }
    }
    protected void ddldivision_OnSelectedIndexChanged(object sender, EventArgs e)
    {

        FillFieldForcediv(divcode);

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
    public void GetMyMonthList()
    {
        DateTime month = Convert.ToDateTime("1/1/2012");
        for (int i = 0; i < 12; i++)
        {
            DateTime nextMonth = month.AddMonths(i);
            ListItem list = new ListItem();
            list.Text = nextMonth.ToString("MMMM");
            list.Value = nextMonth.Month.ToString();
            monthId.Items.Add(list);
        }
        monthId.Items.Insert(0, new ListItem("  Select Month  ", "0"));
    }

    private void bind_year_ddl()
    {
        int year = (System.DateTime.Now.Year);
        for (int intCount = 2015; intCount <= year + 1; intCount++)
        {
            yearID.Items.Add(intCount.ToString());
        }
        yearID.Items.Insert(0, new ListItem("  Select Year  ", "0"));
    }
    protected void ddlSubdiv_SelectedIndexChanged(object sender, EventArgs e)
    {
        sfcode = ddlSubdiv.SelectedValue;
        
    }
    private void FillFieldForcediv(string divcode)
    {
        if (Session["sf_type"].ToString() == "2")
        {
            if (Session["MultiDivision"] != "")
            {
                divcode = ddlDivision.SelectedValue.ToString();
            }
            else
            {
                divcode = Session["div_code"].ToString();
            }
        }
        Distance_calculation dv = new Distance_calculation();
        SalesForce sf1 = new SalesForce();
        DataTable typeDT=dv.getFieldForce(divcode, sfcode);
        sf_type=typeDT.Rows[0]["sf_type"].ToString();
        if (typeDT.Rows.Count > 0 && sf_type == "1")
        {
            ddlSubdiv.Visible = true;
            dsSubDivision = sf1.sp_UserListMr_Doc_List(sfcode, divcode);
        }
        else
        {
            ddlSubdiv.Visible = true;
            SalesForce sf= new SalesForce();
            dsSubDivision = sf.SalesForceListMgrGet(divcode, sfcode);
        }
        
        if (dsSubDivision.Tables[0].Rows.Count > 0)
        {
            ddlSubdiv.DataTextField = "sf_name";
            ddlSubdiv.DataValueField = "sf_code";
            ddlSubdiv.DataSource = dsSubDivision;
            ddlSubdiv.DataBind();
        }
        sfcode = ddlSubdiv.SelectedValue;

    }
    
    //protected void btnSF_Click(object sender, EventArgs e)
    //{
    //    ScriptManager.RegisterStartupScript(Page, typeof(Page), "newWindow", "window.open('RptAutoexpense_zoom.aspx?month=" + monthId.SelectedValue.ToString() + "&year=" + yearID.SelectedValue.ToString() + "&prdID=" + prdId.SelectedValue.ToString() + "&divCode=" + divcode + "&sf_code=" + sfcode + "','_blank','resizable=yes,scrollbars=1,toolbar=no,menubar=no,status=no,width=800,height=600,left=0,top=0');", true);
    //    //Response.Write("<script>window.open('RptAutoexpense_zoom.aspx?month=" + monthId.SelectedValue.ToString() + "&year=" + yearID.SelectedValue.ToString() + "&divCode=" + divcode + "&sf_code=" + sfcode + "','_blank');</script>");
    //}
}