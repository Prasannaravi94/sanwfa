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
public partial class UserControl_MGR_Menu : System.Web.UI.UserControl
{
    string _isErr;
    string _sURL;
    string div_code = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataSet dsdiv = null;
    DataSet dschemstk = new DataSet();
    string chemist = string.Empty;
    string menu_name = string.Empty;
    int time;

    protected void Page_Load(object sender, EventArgs e)
    {
        LblUser.Text = "Welcome " + Session["sf_name"] + " - " + Session["Designation_Short_Name"] + " - " + Session["Sf_HQ"];
        div_code = Session["div_code"].ToString();
        if (Session["div_name"] != null)
        {
            LblDiv.Text = Session["div_name"].ToString();
        }
        if (!Page.IsPostBack)
        {

            //ServerStartTime = DateTime.Now;
            //base.OnPreRender(e);
            //Session["Reset"] = true;
            ////Configuration config = WebConfigurationManager.AppSettings.Get("");
            //Configuration conf = WebConfigurationManager.OpenWebConfiguration(System.Web.Hosting.HostingEnvironment.ApplicationVirtualPath);
            //SessionStateSection section = (SessionStateSection)conf.GetSection("system.web/sessionState");
            //int timeout = (int)section.Timeout.TotalMinutes * 1000 * 60;
            //string script = "<script language='JavaScript'>SessionExpireAlert(" + timeout + ");</script>";
            //Page.RegisterStartupScript("myscript", script);
            SalesForce sales = new SalesForce();
            dschemstk = sales.getchmstk(div_code);
            if (dschemstk.Tables[0].Rows.Count > 0)
            {
                chemist = dschemstk.Tables[0].Rows[0]["C_N"].ToString();

                if (chemist == "Y")
                {
                    lblchmt.Text = dschemstk.Tables[0].Rows[0]["C_Name"].ToString();
                    lblchmdoc.Text = dschemstk.Tables[0].Rows[0]["C_Name"].ToString();
                }
                else if(chemist == "" || chemist == null)
                {
                    lblchmt.Visible = false;
                    lblchmdoc.Visible = false;
                }
                else if(chemist=="N")
                {
                    liIn4.Visible = false;
                    liMis_Chm_Ul.Visible = false;
                }
            }
            DataSet dsPat = new DataSet();
            AdminSetup adm = new AdminSetup();
            dsPat = adm.GetHosMgr(Session["sf_Code"].ToString());
            if (dsPat.Tables[0].Rows.Count > 0)
            {
                Li65.Visible = true;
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
               // lblTerritory.Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
                lblRoute.Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
            }

            //if (div_code != "45")
            //{
            //    liOp43.Visible = false;
            //}
         

            DataSet ds = new DataSet();
            UserLogin ul = new UserLogin();
            ds = ul.MGR_Menu_View_Div(Session["div_code"].ToString());
            if (ds.Tables[0].Rows.Count > 0)
            {
                menu_name = ds.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
            }
            string[] menu;

            menu = menu_name.Split(',');
            foreach (string st in menu)
            {
                validateMenuItem(ul_MGRInf, st);
                validateMenuItem(ul_Act, st);
                validateMenuItem(ul_Mis, st);
                validateMenuItem(ul_Opt, st);

                //if (LiDiv.ID == st)
                //{
                //    LiDiv.Visible = false;
                //}
            }
            if (Session["sf_Code"].ToString() == "MGR0554")
            {
                ulliMgrSS.Visible = false;
            }
            //if (div_code != "2")
            //{
            //    liIn7.Visible = false;
            //    liIn8.Visible = false;
            //    liMgrAct8.Visible = false;
            //}

            //DataTable DCExp = new DataTable();
            //Distance_calculation Exp = new Distance_calculation();
            //DCExp = Exp.MGRstpCnt(div_code, Session["Designation_Short_Name"].ToString());
            ////if (div_code == "35")
            ////{
            //    if ("1".Equals(DCExp.Rows[0]["cnt"].ToString()))
            //    {
            //        liaimil123.Visible = true;
            //    }
            //    else
            //    {
            //        lioths.Visible = true;

            //    }


            if (div_code == "132")
            {
                //liprdwsecredit.Visible = true;
            }
            if (div_code == "48")
            {
                ulliTarget.Visible = false;
                liSFCVw1.Visible = false;
                ulliMGE.Visible = true;
                ulliBill.Visible = true;
            }
            if (div_code == "76")
            {
                ulliHosBus.Visible = true;
            }
            if (div_code == "50")
            {
                liIn9.Visible = true;
            }
            if (div_code == "54" || div_code == "69")
            {
                ulliBill.Visible = true;
                liMgrOpt7.Visible = false;
                liSFC.Visible = false;
            }
            

            if (div_code == "119" || div_code == "118" || div_code == "122" || div_code == "114")
            {
                LiEntitle.Visible = true;
            }



            DataTable DCExp = new DataTable();
            Distance_calculation Exp = new Distance_calculation();
            DCExp = Exp.MGRstpCntMode(div_code, Session["Designation_Short_Name"].ToString());
            if (div_code != "58")
            {
                if (DCExp.Rows.Count > 0)
                {
                    if ("A".Equals(DCExp.Rows[0]["Designation_Mode"].ToString()))
                    {
                        liaimil123.Visible = true;
                    }
                    else if ("SA".Equals(DCExp.Rows[0]["Designation_Mode"].ToString()))
                    {
                        liSemiAuto.Visible = true;
                    }
                    else if ("M".Equals(DCExp.Rows[0]["Designation_Mode"].ToString()) && div_code == "6")
                    {
                        liMgrAct11.Visible = true;
                        liself.Visible = true;
                    }
                    else if ("M".Equals(DCExp.Rows[0]["Designation_Mode"].ToString()))
                    {
                        lioths.Visible = true;
                    }
                    else
                    {
                        liMgrAct11.Visible = true;
                        liself.Visible = true;
                    }
                }
                else
                {
                    lioths.Visible = true;
                }
            }
            else
            {
                liprov.Visible = true;
            }

            if (div_code == "13" || div_code == "14" || div_code == "9"  || div_code == "7" || div_code == "15" || div_code == "4")
            {
                ulliTP.Visible = false;
                liMgrAct3.Visible = false;
                liMgrAct4.Visible = false;
                liMgrAct6.Visible = false;
                liMgrAct7.Visible = false;
                ulliDCR.Visible = false;
                liMgrAct8.Visible = false;
                liMgrAct9.Visible = false;
                liMgrAct10.Visible = false;
                //ulliEX.Visible = true;
                //liMgrAct11.Visible = false;
                //liMgrAct12.Visible = false;
                //liaimil123.Visible = false;
               // liSemiAuto.Visible = false;
               // liself.Visible = false;
                ulliLeave.Visible = false;
                ululLeave.Visible = false;
                liMgrOpt6.Visible = false;
                liMgrOpt7.Visible = false;
            }
            if (div_code == "13" || div_code == "14" || div_code == "9" || div_code == "7" || div_code == "15" || div_code == "4" || div_code == "27")
            {
                li33cc.Visible = true;
            }
            if (div_code == "12")
            {
                ulli_SampInpt_Req.Visible = true;
            }
            else
            {
                ulli_SampInpt_Req.Visible = false;
            }

            //if (div_code == "6")
            //{
            //    Lileave_prev.Visible = true;
            //}
            //else
            //{
            //    Lileave_prev.Visible = false;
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
        Response.Redirect(Session["backurl"].ToString());
    }
    protected void btnSend_Click(object sender, EventArgs e)
    {
        AdminSetup adm = new AdminSetup();
        int iReturn = adm.AddQuery(ddlProb.SelectedItem.Text, txtQuery.Text, div_code, Session["sf_code"].ToString());
        if (txtQuery.Text != "")
        {
            if (iReturn > 0)
            {

                // ScriptManager.RegisterStartupScript(this.Page, typeof(System.Web.UI.Page), "ShowEmailPreview", "alert('Send Successfully');", true);

            }
        }
        ddlProb.SelectedIndex = -1;
        txtQuery.Text = "";


    }
}