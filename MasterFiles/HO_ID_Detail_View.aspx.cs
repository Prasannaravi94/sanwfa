using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Data;
using System.Web.UI.WebControls;
using Bus_EReport;

public partial class MasterFiles_HO_ID_Detail_View : System.Web.UI.Page
{
    string sf_type = string.Empty;
    string div_code = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    int iLength = -1;
    DataSet dsDivision = null;
    string HO_ID = string.Empty;
    
    protected void Page_Load(object sender, EventArgs e)
    {
        sf_type = Session["sf_type"].ToString();
        HO_ID = Session["HO_ID"].ToString();

        if (sf_type == "3")
        {
            div_code = Session["division_code"].ToString();
        }
        else
        {
            div_code = Session["div_code"].ToString();
        }


        if (!Page.IsPostBack)
        {
            HO_ID_Detail();
          
        }

    }

    protected override void OnLoadComplete(EventArgs e)
    {
        ServerEndTime = DateTime.Now;
        TrackPageTime();//It will give you page load time  
    }
    public void TrackPageTime()
    {
        TimeSpan serverTimeDiff = ServerEndTime.Subtract(ServerStartTime);
        time = serverTimeDiff.Minutes;

    }
    private void HO_ID_Detail()
    {

        SalesForce dv = new SalesForce();

        if (sf_type == "3")
        {
            dsDivision = dv.getSubHO_DetailView(div_code, HO_ID);

            if (dsDivision.Tables[0].Rows.Count > 0)
            {
                grdSubHoIDdetail.Visible = true;
                grdSubHoIDdetail.DataSource = dsDivision;
                grdSubHoIDdetail.DataBind();
            }
            else
            {
                grdSubHoIDdetail.DataSource = dsDivision;
                grdSubHoIDdetail.DataBind();

            }
        }
    } 
}