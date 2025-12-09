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
using iTextSharp.text.xml.simpleparser;
using iTextSharp.text.xml;
using iTextSharp.text.io;
using System.Text;
using Bus_EReport;
using System.Net;
using DBase_EReport;
using System.Data;
using System.Data.SqlClient;
using System.Threading.Tasks;
using System.Globalization;

public partial class MasterFiles_Reports_rptExp_Consolidated_View : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsSubDivision = new DataSet();
    string divcode = string.Empty;
    string sfcode = string.Empty;
    DataSet dsSF = new DataSet();
   
    string sf_code = string.Empty;
    string FMonth = string.Empty;
    string FYear = string.Empty;
    string Fmode = string.Empty;
    List<string> Selval = new List<string>();
    string selValues = string.Empty;

    List<int> iLstMonth = new List<int>();
    List<int> iLstYear = new List<int>();
    DataTable dtrowClr = new System.Data.DataTable();

    string strMonth = string.Empty;
    string strYear = string.Empty;
    string strFieldForce = string.Empty;


    string SerName = string.Empty;

    string Saneffa = string.Empty;
    string sansfa = string.Empty;
    string sansfe = string.Empty;
    string sanesfa = string.Empty;
    string sanereport = string.Empty;
    string sanonline = string.Empty;
    string sancrm = string.Empty;
    string sanpharma = string.Empty;
    string sanfms = string.Empty;
    string sanffe = string.Empty;
    string sanffr = string.Empty;
    string sanffs = string.Empty;
    string sanffaorg = string.Empty;
    string sansfeMedley = string.Empty;
    string sanclm = string.Empty;
    string sanwfa = string.Empty;
    string sanforce = string.Empty;
    string crmsanclm = string.Empty;
    string sankpi = string.Empty;
    string sanreport = string.Empty;
    string sanwfathemis = string.Empty;
    string sanecrm = string.Empty;
    string SANsfaTablets = string.Empty;
    string SanecrmWockhardt = string.Empty;
    string divname = string.Empty;

    DataSet ds1 = new DataSet();
    DataSet ds2 = new DataSet();
    DataSet ds3 = new DataSet();
    DataSet ds4 = new DataSet();
    DataSet ds5 = new DataSet();
    DataSet ds6 = new DataSet();
    DataSet ds7 = new DataSet();
    DataSet ds8 = new DataSet();
    DataSet ds9 = new DataSet();
    DataSet dssanffe = new DataSet();
    DataSet dssanffr = new DataSet();
    DataSet dssanffs = new DataSet();
    DataSet dssanffaorg = new DataSet();
    DataSet dssansfeMedley = new DataSet();
    DataSet dssanclm = new DataSet();
    DataSet dssanwfa = new DataSet();
    DataSet dssaneforce = new DataSet();
    DataSet dscrmsanclm = new DataSet();
    DataSet dssankpi = new DataSet();
    DataSet dssanreport = new DataSet();
    DataSet dssanwfathemis = new DataSet();
    DataSet dssanecrm = new DataSet();
    DataSet dsSANsfaTablets = new DataSet();
    DataSet dsSanecrmWockhardt = new DataSet();
    //int StrVac = 0;
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
       // strFieldForce = Request.QueryString["sfname"].ToString();
       // sfcode = Request.QueryString["sf_code"].ToString();
        //divname = Request.QueryString["div_name"].ToString();
        divcode = Convert.ToString(Session["div_code"]);
        hiddiv.Value = Convert.ToString(Session["div_code"]);
        //StrVac = Convert.ToInt16(Request.QueryString["StrVac"].ToString());
        lblcode.Visible = false;
        lblname.Visible = false;
        fieldwrk.Visible = false;
        div.Visible = false;
        Record.Visible = false;
        missed.Visible = false;
        delay.Visible = false;
        leave.Visible = false;
        if (!Page.IsPostBack)
        {
            FillManagers();
        }
    }
    
    private void FillCompany()
    {
        DataSet ds = new DataSet();
        DataSet dssan = new DataSet();
        DataSet dsFin = new DataSet();
        SerName = "sanffa";
        Saneffa = "saneffa";
        sansfa = "sansfa";
        sansfe = "sansfe";
        sanesfa = "sanesfa";
        sanereport = "sanereport";
        sanonline = "sanonline";
        sancrm = "sancrm";
        sanpharma = "sanpharma";
        sanfms = "sanfms";
        sanffe = "sanffe";
        sanffr = "sanffr";
        sanffs = "sanffs";
        sanffaorg = "sanffaorg";
        sansfeMedley = "sansfeMedley";
        sanclm = "sanclm";
        sanwfa = "sanwfa";
        sanforce = "sanforce";
        crmsanclm = "crmsanclm";
        sankpi = "sankpi";
        sanreport = "sanreport";
        sanwfathemis = "sanwfathemis";
        sanecrm = "sanecrm";
        SANsfaTablets = "SANsfaTablets";
        SanecrmWockhardt = "SanecrmWockhardt";
        string constr = System.Configuration.ConfigurationManager.AppSettings[SerName].ToString();
        string constr1 = System.Configuration.ConfigurationManager.AppSettings[Saneffa].ToString();
        string constr2 = System.Configuration.ConfigurationManager.AppSettings[sansfa].ToString();
        string constr3 = System.Configuration.ConfigurationManager.AppSettings[sansfe].ToString();
        string constr4 = System.Configuration.ConfigurationManager.AppSettings[sanesfa].ToString();
        string constr5 = System.Configuration.ConfigurationManager.AppSettings[sanereport].ToString();
        string constr6 = System.Configuration.ConfigurationManager.AppSettings[sanonline].ToString();
        string constr7 = System.Configuration.ConfigurationManager.AppSettings[sancrm].ToString();
        string constr8 = System.Configuration.ConfigurationManager.AppSettings[sanpharma].ToString();
        string constr9 = System.Configuration.ConfigurationManager.AppSettings[sanfms].ToString();
        string constr10 = System.Configuration.ConfigurationManager.AppSettings[sanffe].ToString();
        string constr11 = System.Configuration.ConfigurationManager.AppSettings[sanffr].ToString();
        string constr12 = System.Configuration.ConfigurationManager.AppSettings[sanffs].ToString();
        string constr13 = System.Configuration.ConfigurationManager.AppSettings[sanffaorg].ToString();
        string constr14 = System.Configuration.ConfigurationManager.AppSettings[sansfeMedley].ToString();
        string constr15 = System.Configuration.ConfigurationManager.AppSettings[sanclm].ToString();
        string constr16 = System.Configuration.ConfigurationManager.AppSettings[sanwfa].ToString();
        string constr17 = System.Configuration.ConfigurationManager.AppSettings[sanforce].ToString();
        string constr18 = System.Configuration.ConfigurationManager.AppSettings[crmsanclm].ToString();
        string constr19 = System.Configuration.ConfigurationManager.AppSettings[sankpi].ToString();
        string constr20 = System.Configuration.ConfigurationManager.AppSettings[sanreport].ToString();
        string constr21 = System.Configuration.ConfigurationManager.AppSettings[sanwfathemis].ToString();
        string constr22 = System.Configuration.ConfigurationManager.AppSettings[sanecrm].ToString();
        string constr23 = System.Configuration.ConfigurationManager.AppSettings[SANsfaTablets].ToString();
        //string constr24 = System.Configuration.ConfigurationManager.AppSettings[SanecrmWockhardt].ToString();

        //Included by PS ON 16/01/2021 AT 10.10 A.M

        //using (SqlConnection con = new SqlConnection(constr24))
        //{
        //    using (SqlCommand cmd = new SqlCommand())
        //    {
        //        cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'SanecrmWockhardt' as Division_Name,Div_Sl_No " +
        //                 " FROM mas_division " +
        //                 " WHERE division_active_flag=0 " +
        //                 " order by Div_Sl_No ";
        //        cmd.CommandType = CommandType.Text;
        //        cmd.Connection = con;
        //        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
        //        {

        //            sda.Fill(dsSanecrmWockhardt);
        //        }
        //    }

        //}


        //End by PS ON 16/01/2021 AT 10.10 A.M

        //Included by PS ON 16/01/2021 AT 10.10 A.M

        using (SqlConnection con = new SqlConnection(constr23))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'SANsfaTablets' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(dsSANsfaTablets);
                }
            }

        }

        dsSANsfaTablets.Merge(dsSanecrmWockhardt);
        //End by PS ON 16/01/2021 AT 10.10 A.M


        //Included by PS ON 14/02/2020 AT 10.48 A.M
        using (SqlConnection con = new SqlConnection(constr22))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanecrm' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(dssanecrm);
                }
            }

        }
        dssanecrm.Merge(dsSANsfaTablets);

        //End by PS ON 14/02/2020 AT 10.48 P.M


        //Included by PS ON 04/07/2019 AT 2.08 P.M
        using (SqlConnection con = new SqlConnection(constr21))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanwfathemis' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(dssanwfathemis);
                }
            }

        }
        dssanwfathemis.Merge(dssanecrm);

        //End by PS ON 04/07/2019 AT 2.08 P.M


        //Included by PS ON 03/07/2019 AT 2.05 P.M
        using (SqlConnection con = new SqlConnection(constr20))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanreport' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(dssanreport);
                }
            }
        }
        dssanreport.Merge(dssanwfathemis);
        //End by PS ON 03/07/2019 AT 2.05 P.M
        //Included by PS ON 06/02/2019 AT 7.05 P.M
        using (SqlConnection con = new SqlConnection(constr19))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sankpi' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(dssankpi);
                }
            }
        }
        dssankpi.Merge(dssanreport);
        //End by PS ON 06/02/2019 AT 7.05 P.M

        //Included by PS ON 19/10/2018 AT 3.05 P.M
        using (SqlConnection con = new SqlConnection(constr18))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT convert(tinyint,division_code)Division_Code,Division_Name+' ~ '+'crmsanclm' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(dscrmsanclm);
                }
            }
        }
        dscrmsanclm.Merge(dssankpi);
        //End by PS ON 19/10/2018 AT 3.05 P.M

        using (SqlConnection con = new SqlConnection(constr17))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanforce' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(dssaneforce);
                }
            }
        }
        dssaneforce.Merge(dscrmsanclm);
        using (SqlConnection con = new SqlConnection(constr14))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sansfeMedley' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(dssansfeMedley);
                }
            }
        }
        dssansfeMedley.Merge(dssaneforce);
        using (SqlConnection con = new SqlConnection(constr16))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanwfa' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(dssanwfa);
                }
            }
        }
        dssanwfa.Merge(dssansfeMedley);
        using (SqlConnection con = new SqlConnection(constr15))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanclm' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(dssanclm);
                }
            }
        }
        dssanclm.Merge(dssanwfa);
        using (SqlConnection con = new SqlConnection(constr13))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanffaorg' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(dssanffaorg);
                }
            }
        }
        dssanffaorg.Merge(dssanclm);
        using (SqlConnection con = new SqlConnection(constr12))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanffs' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(dssanffs);
                }
            }
        }
        dssanffs.Merge(dssanffaorg);
        using (SqlConnection con = new SqlConnection(constr11))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanffr' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(dssanffr);
                }
            }
        }
        dssanffr.Merge(dssanffs);
        //using (SqlConnection con = new SqlConnection(constr10))
        //{
        //    using (SqlCommand cmd = new SqlCommand())
        //    {
        //        cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanffe' as Division_Name,Div_Sl_No " +
        //                 " FROM mas_division " +
        //                 " WHERE division_active_flag=0 " +
        //                 " order by Div_Sl_No ";
        //        cmd.CommandType = CommandType.Text;
        //        cmd.Connection = con;
        //        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
        //        {

        //            sda.Fill(dssanffe);

        //        }
        //    }
        //}
        //dssanffe.Merge(dssanffr);

        using (SqlConnection con = new SqlConnection(constr9))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanfms' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(ds9);
                    //ddlcompany.DataSource = ds.Tables[0];
                    //ddlcompany.DataTextField = "Division_Name";
                    //ddlcompany.DataValueField = "Division_Code";
                    //ddlcompany.DataBind();
                }
            }
        }
        ds9.Merge(dssanffr);
        using (SqlConnection con = new SqlConnection(constr8))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanpharma' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(ds8);
                    //ddlcompany.DataSource = ds.Tables[0];
                    //ddlcompany.DataTextField = "Division_Name";
                    //ddlcompany.DataValueField = "Division_Code";
                    //ddlcompany.DataBind();
                }
            }
        }
        ds8.Merge(ds9);
        using (SqlConnection con = new SqlConnection(constr7))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sancrm' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(ds7);
                    //ddlcompany.DataSource = ds.Tables[0];
                    //ddlcompany.DataTextField = "Division_Name";
                    //ddlcompany.DataValueField = "Division_Code";
                    //ddlcompany.DataBind();
                }
            }
        }
        ds7.Merge(ds8);
        using (SqlConnection con = new SqlConnection(constr6))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanonline' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(ds6);

                }
            }
        }
        ds6.Merge(ds7);
        using (SqlConnection con = new SqlConnection(constr5))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanereport' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(ds5);

                }
            }
        }
        ds5.Merge(ds6);
        using (SqlConnection con = new SqlConnection(constr4))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanesfa' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(ds4);

                }
            }
        }
        ds4.Merge(ds5);
        using (SqlConnection con = new SqlConnection(constr3))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sansfe' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(ds3);

                }
            }
        }
        ds3.Merge(ds4);
        using (SqlConnection con = new SqlConnection(constr2))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sansfa' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(ds2);

                }
            }
        }
        ds2.Merge(ds3);
        using (SqlConnection con = new SqlConnection(constr1))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'saneffa' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(ds1);

                }
            }
        }
        ds1.Merge(ds2);
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Code,Division_Name+' ~ '+'sanffa' as Division_Name,Div_Sl_No " +
                         " FROM mas_division " +
                         " WHERE division_active_flag=0 " +
                         " order by Div_Sl_No ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {

                    sda.Fill(ds);

                }
            }
        }
        ds.Merge(ds1);
        //grdExpense.DataBind();
        //ddlcompany.DataSource = ds.Tables[0];
        //ddlcompany.DataTextField = "Division_Name";
        //ddlcompany.DataValueField = "Division_Name";
        //ddlcompany.DataBind();
    }
    protected void btndelete_Click(object sender, EventArgs e)
    {
        int iReturn = -1;
        string strQry = string.Empty;
        DB_EReporting db = new DB_EReporting();
        strQry = "delete from TbMyDayPlan where convert(varchar(10),pln_date,103)='" + txtdate.Text + "'   and sf_code='" + ddlFieldForce.SelectedValue + "' ";
        iReturn = db.ExecQry(strQry);

        Response.Redirect("~/MasterFiles/Options/Other_setup.aspx");
    }
    private void FillManagers()
    {
        SalesForce sf = new SalesForce();
        DataSet dsSalesForce = null;
        if (ddlFFType.SelectedValue.ToString() == "1")
        {
            ddlAlpha.Visible = false;
            dsSalesForce = sf.UserListTP_Hierarchy(divcode, "admin");
        }
        else if (ddlFFType.SelectedValue.ToString() == "0")
        {
            FillSF_Alpha();
            ddlAlpha.Visible = true;
            dsSalesForce = sf.UserListTP_Alpha(divcode, "admin");
        }
        else if (ddlFFType.SelectedValue.ToString() == "2")
        {
            dsSalesForce = sf.UserList_HQ(divcode, "admin");
        }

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
    protected void ddlAlpha_SelectedIndexChanged(object sender, EventArgs e)
    {
        SalesForce sf = new SalesForce();
        DataSet dsSalesForce = null;
        dsSalesForce = sf.UserListTP_Alphasearch(divcode, "admin", ddlAlpha.SelectedValue);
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

    protected void ddlFFType_SelectedIndexChanged(object sender, EventArgs e)
    {
        FillManagers();
        //FillColor();
    }
    private void FillSF_Alpha()
    {
        SalesForce sf = new SalesForce();
        DataSet dsSalesForce = null;
        dsSalesForce = sf.getSalesForcelist_Alphabet(divcode);
        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {
            ddlAlpha.DataTextField = "sf_name";
            ddlAlpha.DataValueField = "val";
            ddlAlpha.DataSource = dsSalesForce;
            ddlAlpha.DataBind();
            ddlAlpha.SelectedIndex = 0;
        }
    }
    protected void btngo_Click(object sender, EventArgs e)
    {
        FillCompany();
        FillDetails();
        //FillCompany();
    }

    private void FillDetails()
    {
        lblcode.Text = "Worktype Code";
        lblname.Text = "Worktype Name";
        fieldwrk.Text = "Fieldwork Indicator";
        div.Text = "Division Code";
        Record.Text = "DCR flag value";
        missed.Text = "Missed Flag";
        delay.Text = "Delayed Flag";
        leave.Text = "Leave Form";

        string[] name = divname.Split('~');
        SerName = name[1].Trim().ToString();
        Division sf = new Division();
        DataSet dsf = new DataSet();
        string constr = System.Configuration.ConfigurationManager.AppSettings[SerName].ToString();

        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " SELECT Division_Name,division_code FROM mas_division WHERE Division_Name = '" + name[0].Trim().ToString() + "' ";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {
                    // DataSet ds = new DataSet();
                    sda.Fill(dsf);
                }
            }
        }
        divcode = dsf.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();

        Distance_calculation dv = new Distance_calculation();
        //DataTable ds = dv.getFieldForce(divcode, sfcode);

        ////lblHead.Text = "Brand wise Star Rating for the Month of " + getMonthName(Convert.ToInt16(strMonth)) + " - " + strYear.ToString();
        
        //lblFieldForceName.Text = "Field Force Name : " + strFieldForce;
        //lblHQ.Text = "HQ : " + ds.Rows[0]["sf_hq"].ToString();
        //lblDesig.Text = "Designation : " + ds.Rows[0]["sf_designation_short_name"].ToString();
        var date = txtEffFrom.Text;
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText =
          " select convert(varchar,isnull(Work_Type,'null'))+'(trans)' as code,isnull(WorkType_Name,'null')+'(trans)' as name,isnull(FieldWork_Indicator,'null')+'(trans)' as fieldwork, " +
          " Division_Code,convert(varchar,Confirmed)+'(trans)' as flag from " +
          " DCRMain_Trans where sf_code='" + sfcode + "' " +
          " and CONVERT(date, Activity_Date)=(CONVERT(varchar(10), CONVERT(date, '" + date + "', 103), 120))" +
          " union " +
          " select convert(varchar, isnull(Work_Type,'null')) + '(temp)' as code, isnull(WorkType_Name,'null') + '(temp)' as name, isnull(FieldWork_Indicator,'null') + '(temp)' as fieldwork, " +
          " Division_Code,convert(varchar,Confirmed)+'(temp)' as flag from " +
          " DCRMain_Temp where sf_code = '" + sfcode + "' " +
           " and CONVERT(date, Activity_Date) =(CONVERT(varchar(10), CONVERT(date, '" + date + "', 103), 120))";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {
                    //DataSet ds1 = new DataSet();
                    DataTable dso = new DataTable();
                    sda.Fill(dso);

                    lblcode.Visible = true;
                    lblname.Visible = true;
                    fieldwrk.Visible = true;
                    div.Visible = true;
                    Record.Visible = true;
                    missed.Visible = true;
                    delay.Visible = true;
                    leave.Visible = true;

                    if (dso.Rows.Count > 1)
                    {                        
                        lblcode.Text = lblcode.Text +": " + dso.Rows[0]["code"].ToString() + " " + dso.Rows[1]["code"].ToString();
                        lblname.Text = lblname.Text+": "+dso.Rows[0]["name"].ToString() + " " + dso.Rows[1]["name"].ToString();
                        fieldwrk.Text = fieldwrk.Text+":"+ dso.Rows[0]["fieldwork"].ToString() + " " + dso.Rows[1]["fieldwork"].ToString();
                        div.Text = div.Text+":"+dso.Rows[0]["Division_Code"].ToString();
                        Record.Text = Record.Text+":"+ dso.Rows[0]["flag"].ToString() + " " + dso.Rows[1]["flag"].ToString();
                    }
                    else if(dso.Rows.Count > 0)
                    {
                        lblcode.Text = lblcode.Text + ": " + dso.Rows[0]["code"].ToString();
                        lblname.Text = lblname.Text + ": " + dso.Rows[0]["name"].ToString();
                        fieldwrk.Text = fieldwrk.Text + ":" + dso.Rows[0]["fieldwork"].ToString();
                        div.Text = div.Text + ":" + dso.Rows[0]["Division_Code"].ToString();
                        Record.Text = Record.Text + ":" + dso.Rows[0]["flag"].ToString();
                    }
                }
            }
        }
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " select case when Status=0 then 'Missed' " +
                  " when status = 1 then 'Missed Released' " +
                  " when status = 2 then 'Missed Completed' " +
                  " when status = 3 then 'TP Deviation' " +
                  " when status = 3 then 'TP Deviation Released' " +
                  " when status = 3 then 'TP Deviation done' end as status from DCR_MissedDates where sf_code = '" + sfcode + "' " +
                  " and convert(date, Dcr_Missed_Date)= (CONVERT(varchar(10), CONVERT(date, '" + date + "', 103), 120))";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {
                    //DataSet ds1 = new DataSet();
                    DataTable dso = new DataTable();
                    sda.Fill(dso);
                    
                    if (dso.Rows.Count > 1)
                    {
                        missed.Text = missed.Text + ": " + dso.Rows[0]["status"].ToString() + " " + dso.Rows[1]["status"].ToString();
                    }
                    else if (dso.Rows.Count > 0)
                    {
                        missed.Text = missed.Text + ": " + dso.Rows[0]["status"].ToString();
                    }
                }
            }
        }
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " select case when delayed_flag=0 then 'Delayed' " +
                  " when delayed_flag = 1 then 'Delayed Released' " +
                  " when delayed_flag = 2 then 'Delayed done' end as delaystatus from DCR_Delay_Dtls where sf_code = '" + sfcode + "' " +
                  " and convert(date, Delayed_Date)= (CONVERT(varchar(10), CONVERT(date, '" + date + "', 103), 120))";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {
                    //DataSet ds1 = new DataSet();
                    DataTable dso = new DataTable();
                    sda.Fill(dso);

                    if (dso.Rows.Count > 1)
                    {
                        delay.Text = delay.Text + ": " + dso.Rows[0]["delaystatus"].ToString() + " " + dso.Rows[1]["delaystatus"].ToString();
                    }
                    else if (dso.Rows.Count > 0)
                    {
                        delay.Text = delay.Text + ": " + dso.Rows[0]["delaystatus"].ToString();
                    }
                }
            }
        }
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.CommandText = " select case when Leave_Active_Flag=0 then 'Approved' " +
                  " when Leave_Active_Flag = 1 then 'Rejected' " +
                  " when Leave_Active_Flag = 2 then 'Approval pending' end as leavestatus from mas_leave_form where sf_code = '" + sfcode + "' " +
                  " and (CONVERT(varchar(10), CONVERT(date, '" + date + "', 103), 120)) between convert(date,From_Date) and convert(date,To_Date)";
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {
                    //DataSet ds1 = new DataSet();
                    DataTable dso = new DataTable();
                    sda.Fill(dso);

                    if (dso.Rows.Count > 1)
                    {
                        leave.Text = leave.Text + ": " + dso.Rows[0]["leavestatus"].ToString() + " " + dso.Rows[1]["leavestatus"].ToString();
                    }
                    else if (dso.Rows.Count > 0)
                    {
                        leave.Text = leave.Text + ": " + dso.Rows[0]["leavestatus"].ToString();
                    }
                }
            }
        }

    }
    private string getMonthName(int iMonth)
    {
        string sReturn = string.Empty;

        if (iMonth == 1)
        {
            sReturn = "January";
        }
        else if (iMonth == 2)
        {
            sReturn = "February";
        }
        else if (iMonth == 3)
        {
            sReturn = "March";
        }
        else if (iMonth == 4)
        {
            sReturn = "April";
        }
        else if (iMonth == 5)
        {
            sReturn = "May";
        }
        else if (iMonth == 6)
        {
            sReturn = "June";
        }
        else if (iMonth == 7)
        {
            sReturn = "July";
        }
        else if (iMonth == 8)
        {
            sReturn = "August";
        }
        else if (iMonth == 9)
        {
            sReturn = "September";
        }
        else if (iMonth == 10)
        {
            sReturn = "October";
        }
        else if (iMonth == 11)
        {
            sReturn = "November";
        }
        else if (iMonth == 12)
        {
            sReturn = "December";
        }
        return sReturn;
    }

    //added by gowsi

    protected void AddMergedCells(GridViewRow objgridviewrow, TableCell objtablecell, int colspan, string celltext, string backcolor, bool bRowspan)
    {
        objtablecell = new TableCell();
        objtablecell.Text = celltext;
        objtablecell.ColumnSpan = colspan;
        if ((colspan == 0) && bRowspan)
        {
            objtablecell.RowSpan = 2;
        }
        objtablecell.Style.Add("background-color", backcolor);
        objtablecell.Style.Add("color", "white");
        objtablecell.Style.Add("border-color", "black");
        objtablecell.HorizontalAlign = HorizontalAlign.Center;
        objgridviewrow.Cells.Add(objtablecell);
    }

    protected void grdExpense_RowCreated(object sender, GridViewRowEventArgs e)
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

            AddMergedCells(objgridviewrow, objtablecell, 0, "Sno", "#0097AC", true);
            
            AddMergedCells(objgridviewrow, objtablecell, 0, "FieldForce Name", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Head Quater", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Designation", "#0097AC", true);
            AddMergedCells(objgridviewrow, objtablecell, 0, "Employee Code", "#0097AC", true);
           
            ListedDR LstDR = new ListedDR();
            //dsSF = LstDR.Get_DetailDrs_Visit_brand(sf_code, divcode, selValues.Replace("'", ""),"1");
            GridViewRow objgridviewrow2 = new GridViewRow(2, 0, DataControlRowType.Header, DataControlRowState.Insert);
            TableCell objtablecell2 = new TableCell();
           
            if (dsSF.Tables[0].Rows.Count > 0)
            {
                //grdExpense.DataSource = dsSF;
                //grdExpense.DataBind();
                int a = dsSF.Tables[0].Rows.Count-1;
                for (int i = 0; i <=a ;i++)
                {
                    AddMergedCells(objgridviewrow, objtablecell, 6, dsSF.Tables[0].Rows[i][0].ToString(),"#0097AC", true);

                    AddMergedCells(objgridviewrow2, objtablecell2, 0, "★", "#0097AC", false);
                    AddMergedCells(objgridviewrow2, objtablecell2, 0, "★★", "#0097AC", false);
                    AddMergedCells(objgridviewrow2, objtablecell2, 0, "★★★", "#0097AC", false);
                    AddMergedCells(objgridviewrow2, objtablecell2, 0, "★★★★", "#0097AC", false);
                    AddMergedCells(objgridviewrow2, objtablecell2, 0, "★★★★★", "#0097AC", false);
                    AddMergedCells(objgridviewrow2, objtablecell2, 0, "NIL", "#0097AC", false);
                   
                }
            }
          
            //Lastly add the gridrow object to the gridview object at the 0th position
            //Because, the header row position is 0.
            objGridView.Controls[0].Controls.AddAt(0, objgridviewrow);

            objGridView.Controls[0].Controls.AddAt(1, objgridviewrow2);
            #endregion
        }
    }

    protected void grdExpense_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            int indx = e.Row.RowIndex;
            int k = e.Row.Cells.Count - 5;

            int mnth = Convert.ToInt32(Request.QueryString["Frm_Month"].ToString());
            int Yr = Convert.ToInt32(Request.QueryString["Frm_year"].ToString());

            for (int i = 5; i < e.Row.Cells.Count; i++)
            {
                if (dtrowClr.Rows.Count - 1 != indx)
                {
                    if (e.Row.Cells[i].Text != "0" && e.Row.Cells[i].Text != "-" && e.Row.Cells[i].Text != "" && e.Row.Cells[i].Text != "&nbsp;")
                    {
                        HyperLink hLink = new HyperLink();
                        hLink.Text = e.Row.Cells[i].Text;
                        

                        hLink.Attributes.Add("class", "btnDrSn");
                        hLink.Attributes.Add("onclick", "javascript:showModalPopUp('" + sfcode + "', '" + divcode + "', '" + mnth + "', '" + Yr + "', '" + Fmode + "','" + Convert.ToString(dtrowClr.Rows[indx][8].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][2].ToString()) + "',1,'" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "')");
                        hLink.ToolTip = "Click here";
                        hLink.Attributes.Add("style", "cursor:pointer");
                        hLink.Font.Underline = true;
                        hLink.ForeColor = System.Drawing.Color.Blue;
                        e.Row.Cells[i].Controls.Add(hLink);
                    }
                }
                string sSf_code = dtrowClr.Rows[indx][1].ToString();
                string sSf_name = dtrowClr.Rows[indx][2].ToString();
                
                if (e.Row.Cells[i].Text == "0")
                {
                    if (e.Row.Cells[i].Text == "0")
                    {
                        e.Row.Cells[i].Text = "-";
                        e.Row.Cells[i].Attributes.Add("style", "color:black;font-weight:normal;");
                    }
                }
                e.Row.Cells[i].Attributes.Add("align", "center");
                try
                {
                    int j = Convert.ToInt32(e.Row.Cells[0].Text) - 1;
                    e.Row.Attributes.Add("style", "background-color:" + "#" + Convert.ToString(dtrowClr.Rows[j][7].ToString()));
                }
                catch
                {
                    e.Row.Attributes.Add("style", "background-color:" + "#FFFFFF");
                }               
               
                i = i + 5;

            }
            for (int i = 6; i < e.Row.Cells.Count; i++)
            {
                if (dtrowClr.Rows.Count - 1 != indx)
                {
                    if (e.Row.Cells[i].Text != "0" && e.Row.Cells[i].Text != "-" && e.Row.Cells[i].Text != "" && e.Row.Cells[i].Text != "&nbsp;")
                    {
                        HyperLink hLink = new HyperLink();
                        hLink.Text = e.Row.Cells[i].Text;


                        hLink.Attributes.Add("class", "btnDrSn");
                        hLink.Attributes.Add("onclick", "javascript:showModalPopUp('" + sfcode + "', '" + divcode + "', '" + mnth + "', '" + Yr + "', '" + Fmode + "','" + Convert.ToString(dtrowClr.Rows[indx][8].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][2].ToString()) + "',2,'" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "')");
                        hLink.ToolTip = "Click here";
                        hLink.Attributes.Add("style", "cursor:pointer");
                        hLink.Font.Underline = true;
                        hLink.ForeColor = System.Drawing.Color.Blue;
                        e.Row.Cells[i].Controls.Add(hLink);
                    }
                }
                string sSf_code = dtrowClr.Rows[indx][1].ToString();
                string sSf_name = dtrowClr.Rows[indx][2].ToString();

                if (e.Row.Cells[i].Text == "0")
                {
                    if (e.Row.Cells[i].Text == "0")
                    {
                        e.Row.Cells[i].Text = "-";
                        e.Row.Cells[i].Attributes.Add("style", "color:black;font-weight:normal;");
                    }
                }
                e.Row.Cells[i].Attributes.Add("align", "center");
                try
                {
                    int j = Convert.ToInt32(e.Row.Cells[0].Text) - 1;
                    e.Row.Attributes.Add("style", "background-color:" + "#" + Convert.ToString(dtrowClr.Rows[j][7].ToString()));
                }
                catch
                {
                    e.Row.Attributes.Add("style", "background-color:" + "#FFFFFF");
                }

                i = i + 5;

            }
            for (int i = 7; i < e.Row.Cells.Count; i++)
            {
                if (dtrowClr.Rows.Count - 1 != indx)
                {
                    if (e.Row.Cells[i].Text != "0" && e.Row.Cells[i].Text != "-" && e.Row.Cells[i].Text != "" && e.Row.Cells[i].Text != "&nbsp;")
                    {
                        HyperLink hLink = new HyperLink();
                        hLink.Text = e.Row.Cells[i].Text;


                        hLink.Attributes.Add("class", "btnDrSn");
                        hLink.Attributes.Add("onclick", "javascript:showModalPopUp('" + sfcode + "', '" + divcode + "', '" + mnth + "', '" + Yr + "', '" + Fmode + "','" + Convert.ToString(dtrowClr.Rows[indx][8].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][2].ToString()) + "',3,'" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "')");
                        hLink.ToolTip = "Click here";
                        hLink.Attributes.Add("style", "cursor:pointer");
                        hLink.Font.Underline = true;
                        hLink.ForeColor = System.Drawing.Color.Blue;
                        e.Row.Cells[i].Controls.Add(hLink);
                    }
                }
                string sSf_code = dtrowClr.Rows[indx][1].ToString();
                string sSf_name = dtrowClr.Rows[indx][2].ToString();

                if (e.Row.Cells[i].Text == "0")
                {
                    if (e.Row.Cells[i].Text == "0")
                    {
                        e.Row.Cells[i].Text = "-";
                        e.Row.Cells[i].Attributes.Add("style", "color:black;font-weight:normal;");
                    }
                }
                e.Row.Cells[i].Attributes.Add("align", "center");
                try
                {
                    int j = Convert.ToInt32(e.Row.Cells[0].Text) - 1;
                    e.Row.Attributes.Add("style", "background-color:" + "#" + Convert.ToString(dtrowClr.Rows[j][7].ToString()));
                }
                catch
                {
                    e.Row.Attributes.Add("style", "background-color:" + "#FFFFFF");
                }

                i = i + 5;

            }
            for (int i = 8; i < e.Row.Cells.Count; i++)
            {
                if (dtrowClr.Rows.Count - 1 != indx)
                {
                    if (e.Row.Cells[i].Text != "0" && e.Row.Cells[i].Text != "-" && e.Row.Cells[i].Text != "" && e.Row.Cells[i].Text != "&nbsp;")
                    {
                        HyperLink hLink = new HyperLink();
                        hLink.Text = e.Row.Cells[i].Text;


                        hLink.Attributes.Add("class", "btnDrSn");
                        hLink.Attributes.Add("onclick", "javascript:showModalPopUp('" + sfcode + "', '" + divcode + "', '" + mnth + "', '" + Yr + "', '" + Fmode + "','" + Convert.ToString(dtrowClr.Rows[indx][8].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][2].ToString()) + "',4,'" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "')");
                        hLink.ToolTip = "Click here";
                        hLink.Attributes.Add("style", "cursor:pointer");
                        hLink.Font.Underline = true;
                        hLink.ForeColor = System.Drawing.Color.Blue;
                        e.Row.Cells[i].Controls.Add(hLink);
                    }
                }
                string sSf_code = dtrowClr.Rows[indx][1].ToString();
                string sSf_name = dtrowClr.Rows[indx][2].ToString();

                if (e.Row.Cells[i].Text == "0")
                {
                    if (e.Row.Cells[i].Text == "0")
                    {
                        e.Row.Cells[i].Text = "-";
                        e.Row.Cells[i].Attributes.Add("style", "color:black;font-weight:normal;");
                    }
                }
                e.Row.Cells[i].Attributes.Add("align", "center");
                try
                {
                    int j = Convert.ToInt32(e.Row.Cells[0].Text) - 1;
                    e.Row.Attributes.Add("style", "background-color:" + "#" + Convert.ToString(dtrowClr.Rows[j][7].ToString()));
                }
                catch
                {
                    e.Row.Attributes.Add("style", "background-color:" + "#FFFFFF");
                }

                i = i + 5;

            }
            for (int i = 9; i < e.Row.Cells.Count; i++)
            {
                if (dtrowClr.Rows.Count - 1 != indx)
                {
                    if (e.Row.Cells[i].Text != "0" && e.Row.Cells[i].Text != "-" && e.Row.Cells[i].Text != "" && e.Row.Cells[i].Text != "&nbsp;")
                    {
                        HyperLink hLink = new HyperLink();
                        hLink.Text = e.Row.Cells[i].Text;


                        hLink.Attributes.Add("class", "btnDrSn");
                        hLink.Attributes.Add("onclick", "javascript:showModalPopUp('" + sfcode + "', '" + divcode + "', '" + mnth + "', '" + Yr + "', '" + Fmode + "','" + Convert.ToString(dtrowClr.Rows[indx][8].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][2].ToString()) + "',5,'" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "')");
                        hLink.ToolTip = "Click here";
                        hLink.Attributes.Add("style", "cursor:pointer");
                        hLink.Font.Underline = true;
                        hLink.ForeColor = System.Drawing.Color.Blue;
                        e.Row.Cells[i].Controls.Add(hLink);
                    }
                }
                string sSf_code = dtrowClr.Rows[indx][1].ToString();
                string sSf_name = dtrowClr.Rows[indx][2].ToString();

                if (e.Row.Cells[i].Text == "0")
                {
                    if (e.Row.Cells[i].Text == "0")
                    {
                        e.Row.Cells[i].Text = "-";
                        e.Row.Cells[i].Attributes.Add("style", "color:black;font-weight:normal;");
                    }
                }
                e.Row.Cells[i].Attributes.Add("align", "center");
                try
                {
                    int j = Convert.ToInt32(e.Row.Cells[0].Text) - 1;
                    e.Row.Attributes.Add("style", "background-color:" + "#" + Convert.ToString(dtrowClr.Rows[j][7].ToString()));
                }
                catch
                {
                    e.Row.Attributes.Add("style", "background-color:" + "#FFFFFF");
                }

                i = i + 5;

            }
            for (int i = 10; i < e.Row.Cells.Count; i++)
            {
                if (dtrowClr.Rows.Count - 1 != indx)
                {
                    if (e.Row.Cells[i].Text != "0" && e.Row.Cells[i].Text != "-" && e.Row.Cells[i].Text != "" && e.Row.Cells[i].Text != "&nbsp;")
                    {
                        HyperLink hLink = new HyperLink();
                        hLink.Text = e.Row.Cells[i].Text;


                        hLink.Attributes.Add("class", "btnDrSn");
                        hLink.Attributes.Add("onclick", "javascript:showModalPopUp('" + sfcode + "', '" + divcode + "', '" + mnth + "', '" + Yr + "', '" + Fmode + "','" + Convert.ToString(dtrowClr.Rows[indx][8].ToString()) + "','" + Convert.ToString(dtrowClr.Rows[indx][2].ToString()) + "',0,'" + Convert.ToString(dtrowClr.Rows[indx][1].ToString()) + "')");
                        hLink.ToolTip = "Click here";
                        hLink.Attributes.Add("style", "cursor:pointer");
                        hLink.Font.Underline = true;
                        hLink.ForeColor = System.Drawing.Color.Blue;
                        e.Row.Cells[i].Controls.Add(hLink);
                    }
                }
                string sSf_code = dtrowClr.Rows[indx][1].ToString();
                string sSf_name = dtrowClr.Rows[indx][2].ToString();

                if (e.Row.Cells[i].Text == "0")
                {
                    if (e.Row.Cells[i].Text == "0")
                    {
                        e.Row.Cells[i].Text = "-";
                        e.Row.Cells[i].Attributes.Add("style", "color:black;font-weight:normal;");
                    }
                }
                e.Row.Cells[i].Attributes.Add("align", "center");
                try
                {
                    int j = Convert.ToInt32(e.Row.Cells[0].Text) - 1;
                    e.Row.Attributes.Add("style", "background-color:" + "#" + Convert.ToString(dtrowClr.Rows[j][7].ToString()));
                }
                catch
                {
                    e.Row.Attributes.Add("style", "background-color:" + "#FFFFFF");
                }

                i = i + 5;

            }
            
            e.Row.Cells[1].Wrap = false;
            e.Row.Cells[2].Wrap = false;
            e.Row.Cells[3].Wrap = false;
            e.Row.Cells[4].Wrap = false;
            e.Row.Cells[5].Wrap = false;
            e.Row.Cells[6].Wrap = false;
            e.Row.Cells[7].Wrap = false;
            e.Row.Cells[8].Wrap = false;
            
        }
    }

}