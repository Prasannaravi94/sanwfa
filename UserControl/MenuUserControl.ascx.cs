using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Web.Configuration;
using System.Data;
using Bus_EReport;
using System.Drawing;

public partial class UserControl_MenuUserControl : System.Web.UI.UserControl
{
    string _isErr;
    string _sURL;
    string div_code = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    string menu_name = string.Empty;
    DataSet dsdiv = new DataSet();
    DataSet dsSub = new DataSet();
    string sub_id = string.Empty;
    DataSet dsHODivision = new DataSet();
    string Menu_Name2 = string.Empty;
    DataSet dschemstk = new DataSet();
    string chemist = string.Empty;
    string stokiest = string.Empty;
    DataSet dsprim = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        LblUser.Text = "Welcome " + Session["Corporate"];
        if (Session["div_name"] != null)
        {
            lbldivision.Text = Session["div_name"].ToString();

        }
        if (!Page.IsPostBack)
        {

            //ServerStartTime = DateTime.Now;
            //base.OnPreRender(e);

            //Session["Reset"] = true;
            //ScriptManager.RegisterStartupScript(this, typeof(Page), "OnClientClicking", "noBack()", true);
            //Configuration conf = WebConfigurationManager.OpenWebConfiguration(System.Web.Hosting.HostingEnvironment.ApplicationVirtualPath);
            //SessionStateSection section = (SessionStateSection)conf.GetSection("system.web/sessionState");
            //int timeout = (int)section.Timeout.TotalMinutes * 1000 * 60;
            //string script = "<script language='JavaScript'>SessionExpireAlert(" + timeout + ");</script>";
            //Page.RegisterStartupScript("myscript", script);
            li_rate.Visible = true;
            li_rate_naris.Visible = false;
            if (div_code == "132")
            {
                liprdwsecredit.Visible = true;

                li_rate.Visible = false;
                li_rate_naris.Visible = true;
            }

            if (div_code == "58")
            {
                liDesig.Visible = true;
                lim35.Visible = false;
            }
            else
            {
                lim35.Visible = false;
                liDesig.Visible = true;
            }

            SalesForce sales = new SalesForce();
            dschemstk = sales.getchmstk(div_code);
            if (dschemstk.Tables[0].Rows.Count > 0)
            {
                chemist = dschemstk.Tables[0].Rows[0]["C_N"].ToString();
                if (chemist == "Y")
                {
                    lim16.Visible = true;
                    lblchmt.Text = dschemstk.Tables[0].Rows[0]["C_Name"].ToString();

                    liChClassList.Visible = true;
                    lblchmcls.Text = dschemstk.Tables[0].Rows[0]["C_Name"].ToString();

                    lim21.Visible = true;
                    lblchem.Text = dschemstk.Tables[0].Rows[0]["C_Name"].ToString();

                    LiCPBE13.Visible = true;
                    lblchmprdt.Text = dschemstk.Tables[0].Rows[0]["C_Name"].ToString();

                    liMis_Chm_Ul.Visible = true;
                    lblchmunlst.Text = dschemstk.Tables[0].Rows[0]["C_Name"].ToString();

                    li37.Visible = true;
                    lblchmdump.Text = dschemstk.Tables[0].Rows[0]["C_Name"].ToString();

                    liOp31.Visible = true;
                    lblchmupld.Text = dschemstk.Tables[0].Rows[0]["C_Name"].ToString();

                    liOp32.Visible = true;
                    lblchmbulk.Text = dschemstk.Tables[0].Rows[0]["C_Name"].ToString();

                }
                else if (chemist == null || chemist == "")
                {
                    lim16.Visible = true;
                    liChClassList.Visible = true;
                    lim21.Visible = true;
                    LiCPBE13.Visible = true;
                    liMis_Chm_Ul.Visible = true;
                    li37.Visible = true;
                    liOp31.Visible = true;
                    liOp32.Visible = true;
                }
                else if (chemist == "N")
                {
                    lim16.Visible = false;
                    liChClassList.Visible = false;
                    lim21.Visible = false;
                    LiCPBE13.Visible = false;
                    liMis_Chm_Ul.Visible = false;
                    li37.Visible = false;
                    liOp31.Visible = false;
                    liOp32.Visible = false;
                }
                stokiest = dschemstk.Tables[0].Rows[0]["S_N"].ToString();
                if (stokiest == "Y")
                {
                    ulliStock.Visible = true;
                    lblstk.Text = dschemstk.Tables[0].Rows[0]["S_Name"].ToString();
                    lblstkvw.Text = dschemstk.Tables[0].Rows[0]["S_Name"].ToString();
                    lblstkhq.Text = dschemstk.Tables[0].Rows[0]["S_Name"].ToString();
                    lblstkhqup.Text = dschemstk.Tables[0].Rows[0]["S_Name"].ToString();
                    lib1.Visible = true;
                    lblstkview.Text = dschemstk.Tables[0].Rows[0]["S_Name"].ToString();
                    liOp34.Visible = true;
                    lblstkup.Text = dschemstk.Tables[0].Rows[0]["S_Name"].ToString();
                    //  lim26.Visible = true;
                    // lblstkfldentry.Text= dschemstk.Tables[0].Rows[0]["S_Name"].ToString();
                }
                else if (stokiest == null || stokiest == "")
                {
                    ulliStock.Visible = true;
                    lib1.Visible = true;
                    liOp34.Visible = true;
                    //  lim26.Visible = true;
                }
                else if (stokiest == "N")
                {
                    ulliStock.Visible = false;
                    lib1.Visible = false;
                    liOp34.Visible = false;
                    // lim26.Visible = false;
                }
            }
            Division div = new Division();
            dsdiv = div.getLogo(div_code);

            if (dsdiv.Tables[0].Rows.Count > 0)
            {
                img.Src = dsdiv.Tables[0].Rows[0]["div_logo"].ToString();
            }
            DataSet dsTerritory = new DataSet();
            Territory terr = new Territory();
            dsTerritory = terr.getWorkAreaName(div_code);
            if (dsTerritory.Tables[0].Rows.Count > 0)
            {
                //menu1.Title = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"] + " " + "List";
                lblTerritory.Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
                lblRoute.Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
                lblTerr.Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString() + " - Listed Doctor";
            }
            DataSet ds = new DataSet();
            UserLogin ul = new UserLogin();
            ds = ul.Master_Menu_View(Session["HO_ID"].ToString());
            if (ds.Tables[0].Rows.Count > 0)
            {
                menu_name = ds.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
            }
            UserLogin dv = new UserLogin();
            dsSub = dv.Get_Sub_Id(Session["HO_ID"].ToString());
            if (dsSub.Tables[0].Rows.Count > 0)
            {
                sub_id = dsSub.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
            }
            if (sub_id != "0")
            {
                dsHODivision = dv.Master_Menu_View(sub_id);
                if (dsHODivision.Tables[0].Rows.Count > 0)
                {
                    Menu_Name2 = dsHODivision.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                }

            }
            menu_name = menu_name + Menu_Name2;
            string[] menu;

            menu = menu_name.Split(',');
            foreach (string st in menu)
            {
                validateMenuItem(ulMas, st);
                validateMenuItem(ulAct, st);
                validateMenuItem(ulActR, st);
                validateMenuItem(ulmis, st);
                validateMenuItem(ulopt, st);
            }
                        
       


            if (div_code == "12")
            {
                ulli_SampInpt_Req.Visible = true;
            }
            else
            {
                ulli_SampInpt_Req.Visible = false;
            }
            if (div_code == "119" || div_code == "118" || div_code == "122" || div_code == "114")
            {
                li98.Visible = true;
                li100.Visible = true;
            }
            else
            {
                li98.Visible = false;
                li100.Visible = false;
            }
            if (div_code == "35" || div_code == "47" || div_code == "46")
            {

                liOp44.Visible = false;

            }
            //if (div_code == "74")
            //{
            //    ullipriBill.Visible = true;
               
            //}
            if (div_code == "28")
            {
                ullicip.Visible = false;
                li33.Visible = false;
            }
            if (div_code == "29")
            {
                lidump.Visible = true;
                liDrCo.Visible = true;
                dcrrefer.Visible = true;
                Li50.Visible = true;
                referstatus.Visible = true;
                mtd.Visible = true;
            }
            if (div_code == "54" || div_code == "69")
            {
                li57.Visible = false;
                liMis13.Visible = false;
                liMis14.Visible = false;
                liMis8.Visible = false;
                liMisCon.Visible = false;
                Li86.Visible = false;
                li8.Visible = false;
                li12.Visible = false;
                liMis24.Visible = false;
                prdunlisted.Visible = false;
                Li13.Visible = false;
                ullidigi.Visible = false;
            }
            if (div_code == "48" || div_code == "72")
            {
                lipc.Visible = true;
                Liexpensefile.Visible = true;
            }
            if (div_code == "119" || div_code == "118" || div_code == "122" || div_code == "114" || div_code == "156" || div_code == "154")
            {
                lim33.Visible = false;
                liAlloaddrage.Visible = true;
            }
            if (div_code == "48")
            {
                ulliTargetconsolidated.Visible = true;
                ulliTarget.Visible = false;
            }
            if (div_code == "76")
            {
                ulliHosBus.Visible = true;
            }

            Distance_calculation Exp = new Distance_calculation();
            DataTable DCFort = new DataTable();
            DCFort = Exp.getMgrAppr_Fortnight(div_code);
            if ("1".Equals(DCFort.Rows[0]["ExpSub_Basedon"].ToString()))
            {
                liFort.Visible = true;
                LiFortcons.Visible = true;
                L.Visible = false;
                Li2.Visible = false;
                LResig.Visible = false;

            }
            else
            {
                L.Visible = true;
                Li2.Visible = true;
                LResig.Visible = true;
            }
            //else
            //{
            //lidump.Visible = true;
            //liDrCo.Visible = false;
            //dcrrefer.Visible = false;
            //Li50.Visible = false;
            //referstatus.Visible = false;
            //mtd.Visible = false;
            //}
            AdminSetup adm = new AdminSetup();
            dsprim = adm.getSetup_forTargetFix(div_code);
            if (dsprim.Tables[0].Rows.Count > 0)
            {

                if (dsprim.Tables[0].Rows[0]["stp_needed"].ToString() == "Y")
                {
                    LiStpReset.Visible = true;
                    //Li5stp.Visible = true;
                    ulliSDP.Visible = true;
                }
                else {
                    LiStpReset.Visible = false;
                    //Li5stp.Visible = true;
                    ulliSDP.Visible = false;
                }
            }
            Get_unique();
            //if (div_code != "2")
            //{
            //    liNewUni.Visible = true;
            //    liA1.Visible = false;
            //    liA2.Visible = false;
            //    liOp29.Visible = false;
            //    liOp30.Visible = false;
            //}
        }
        Get_SSUploadStatus();
    }
    private void Get_SSUploadStatus()
    {
        SecSale ss = new SecSale();
        DataSet dsCrm = ss.Get_SSUploadStatusFlag(div_code);
        if (dsCrm.Tables[0].Rows.Count > 0)
        {
            string Status = dsCrm.Tables[0].Rows[0]["Stockist_upload_needed"].ToString();

            if (Status == "Y")
            {
                liSSUpload.Visible = true;
            }
            else
            {
                liSSUpload.Visible = false;
            }
        }
    }
    private void Get_unique()
    {
        AdminSetup adm = new AdminSetup();
        DataSet dsadmin = new DataSet();
        dsadmin = adm.getSetup_forTargetFix(div_code);
        if (dsadmin.Tables[0].Rows.Count > 0)
        {
            string Unique_dr = dsadmin.Tables[0].Rows[0]["Unique_DRs_Needed"].ToString();
            string Unique_chem = dsadmin.Tables[0].Rows[0]["Unique_Chem_Needed"].ToString();
            string Unique_hsptl = dsadmin.Tables[0].Rows[0]["Unique_Hsptl_Needed"].ToString();

            if (Unique_dr == "Y")
            {
                liunidrapp.Visible = true;
                liA1.Visible = false;
                liA2.Visible = false;
                licdr.Visible = true;
                liOp29.Visible = false;
                liOp30.Visible = false;

            }
            else
            {
                liunidrapp.Visible = false;
                liA1.Visible = true;
                liA2.Visible = true;
                licdr.Visible = false;

            }
            if (Unique_chem == "Y")
            {
                li64.Visible = true;
                //liChemAppr.Visible = false;
                //liChemDeact.Visible = false;
                licchem.Visible = true;
                liOp31.Visible = false;
                liOp32.Visible = false;
            }
            else
            {
                li64.Visible = false;
                //liChemAppr.Visible = true;
                //liChemDeact.Visible = true;
                licchem.Visible = false;
            }
            if (Unique_hsptl == "Y")
            {
                liunihsptl.Visible = true;
                //liA1.Visible = false;
                //liA2.Visible = false;
                lihsptl.Visible = true;
                li21.Visible = false;
                //liOp30.Visible = false;

            }
            else
            {
                liunihsptl.Visible = false;
                //liA1.Visible = true;
                //liA2.Visible = true;
                lihsptl.Visible = false;

            }
            //if (Unique_chem == "Y")
            //{
            //    li64.Visible = true;
            //    liChemAppr.Visible = false;
            //    liChemDeact.Visible = false;
            //    licchem.Visible = true;
            //    liOp31.Visible = false;
            //    liOp32.Visible = false;
            //}
            //else
            //{
            //    li64.Visible = false;
            //    liChemAppr.Visible = true;
            //    liChemDeact.Visible = true;
            //    licchem.Visible = false;
            //}
        }
    }
    private void validateMenuItem(System.Web.UI.HtmlControls.HtmlGenericControl ulMenu, string menuId)
    {
        foreach (Control element in ulMenu.Controls)
        {
            //  list.Add(element);
            if (element.ID != null)
            {
                if (element.ID == menuId || element.ID.Contains("ulli"))
                {
                    if (element.ID == menuId)
                    {
                        element.Visible = false;
                        break;
                    }
                    else
                    {
                        foreach (Control ulliMenu in FindControl(element.ID).Controls)
                        {
                            if (ulliMenu.ID != null)
                            {
                                if (ulliMenu.ID == menuId || ulliMenu.ID.Contains("ulul"))
                                {
                                    if (ulliMenu.ID == menuId)
                                    {
                                        ulliMenu.Visible = false;
                                        break;
                                    }
                                    else
                                    {
                                        foreach (Control ululMenu in FindControl(ulliMenu.ID).Controls)
                                        {
                                            if (ululMenu.ID == menuId && ululMenu.ID != null)
                                            {
                                                ululMenu.Visible = false;
                                                break;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    string _title;
    public string Title
    {
        get
        {
            return this._title;
        }
        set
        {
            this._title = value;
            lblHeading.Text = value;
        }
    }

    string _status;
    public string Status
    {
        get
        {
            return this._status;
        }
        set
        {
            this._status = value;
            lblStatus.Text = value;
            if (_isErr == "error")
                lblStatus.ForeColor = System.Drawing.Color.Red;
        }
    }


    public string isERR
    {
        get
        {
            return this._isErr;
        }
        set
        {
            this._isErr = value;
        }
    }

    protected void Page_PreRender(object sender, EventArgs e)
    {

        ServerEndTime = DateTime.Now;
        TrackPageTime();//It will give you page load time  
    }
    public void TrackPageTime()
    {
        TimeSpan serverTimeDiff = ServerEndTime.Subtract(ServerStartTime);
        time = serverTimeDiff.Minutes;

    }
    protected void btnBack_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        Response.Redirect(Session["backurl"].ToString());
    }

    protected void Page_Init(object sender, EventArgs e)
    {
        if (Context.Session != null)
        {
            if (Session.IsNewSession)
            {
                HttpCookie newSessionIdCookie = Request.Cookies["ASP.NET_SessionId"];
                if (newSessionIdCookie != null)
                {
                    string newSessionIdCookieValue = newSessionIdCookie.Value;
                    if (newSessionIdCookieValue != string.Empty)
                    {
                        // This means Session was timed Out and New Session was started
                        Response.Redirect("~/Index.aspx");
                    }
                }
            }
        }
    }

}