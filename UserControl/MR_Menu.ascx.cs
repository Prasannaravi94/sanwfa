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
public partial class UserControl_MR_Menu : System.Web.UI.UserControl
{
    string _isErr;
    string _sURL;
    string div_code = string.Empty;
    
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataSet dsTerritory = null;
    DataSet dsdiv = null;
    string menu_name = string.Empty;
    DataSet dschemstk = new DataSet();
    string chemist = string.Empty;

    int time;
    protected void Page_Load(object sender, EventArgs e)
    {

        div_code = Session["div_code"].ToString();
        LblUser.Text = "Welcome " + Session["sf_name"] + " - " + Session["Designation_Short_Name"] + " - " + Session["Sf_HQ"];
        LblDiv.Text = Session["div_name"].ToString();
        if (Session["div_name"] != null)
        {
            //LblDiv.Text = Session["div_name"].ToString();
        }
        if (!Page.IsPostBack)
        {
         
            //ServerStartTime = DateTime.Now;
            //base.OnPreRender(e);
            //Session["Reset"] = true;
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
                    lblchm.Text = dschemstk.Tables[0].Rows[0]["C_Name"].ToString();
                    lblchmst.Text = dschemstk.Tables[0].Rows[0]["C_Name"].ToString();
                }
                else if(chemist=="" || chemist==null)
                {
                    lblchm.Visible = true;
                    lblchmst.Visible = true;
                }
                else if(chemist=="N")
                {
                    ulliChem.Visible = false;
                    LiMrCPBE13.Visible = false;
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
                lblTerritory1.Text = dsTerritory.Tables[0].Rows[0]["wrk_area_Name"].ToString();
            }
            DataSet ds = new DataSet();
            UserLogin ul = new UserLogin();
            ds = ul.MR_Menu_View_Div(Session["div_code"].ToString());
            if (ds.Tables[0].Rows.Count > 0)
            {
                menu_name = ds.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
            }
            string[] menu;

            menu = menu_name.Split(',');
            foreach (string st in menu)
            {

                validateMenuItem(ul_Inf, st);
                validateMenuItem(ul_Act, st);
                validateMenuItem(ul_Mis, st);
                validateMenuItem(ul_Opt, st);

                //if (LiDiv.ID == st)
                //{
                //    LiDiv.Visible = false;
                //}
            }

            if (div_code == "132")
            {
                //liprdwsecredit.Visible = true;
            }

            if (Session["sf_Code"].ToString() == "MR1637")
            {
                ulliMrSS.Visible = false;
            }

            if (div_code == "12")
            {
                ulli_SampInpt_Req.Visible = true;
            }
            else
            {
                ulli_SampInpt_Req.Visible = false;
            }

            //if (div_code == "15")
            //{
            //   // lblChange.Visible = false;
            //    liMRIn14.Visible = true;
            //}
            if(div_code=="18" || div_code == "19")
            {
                ulliUn.Visible = true;
            }
            if (div_code == "54" || div_code == "69")
            {
                ulliBill.Visible = true;
                liMrOpt6.Visible = false;
            }
            if (div_code != "9"&& div_code != "48" && div_code != "72")
            {
                ulliSamDes.Visible = false;
                ulliInDes.Visible = false;
            }
            if (div_code == "48" || div_code == "72")
            {
                ulliSamDes.Visible = true;
                ulliInDes.Visible = true;
                liA14.Visible = false;
                liA9.Visible = false;
            }
            else
            {
                ulliSamDes.Visible = false;
                ulliInDes.Visible = false;
            }
            if (div_code == "48" || div_code == "72")
            {
                ulliTargetconsolidated.Visible = true;
                ulliTarget.Visible = false;
                ulliBill.Visible = true;
            }
            if (div_code == "76")
            {
                ulliHosBus.Visible = true;
            }

            if (div_code == "119" || div_code == "118" || div_code == "122" || div_code == "114")
            {
                LiEntitle.Visible = true;
                liMrAct11.Visible = true;
            }
            //if (div_code == "6")
            //{
            //    Lileave_prev.Visible = true;
            //}
            //else
            //{
            //    Lileave_prev.Visible = false;
            //}
            Get_unique();
            //if (div_code != "2")
            //{
            //    liunique.Visible = true;

            //}
            //if (div_code == "8" || div_code == "9" || div_code == "10")
            //{
            //    liMrAct8.Visible = false;
            //}
            //if (div_code != "2")
            //{
            //    ulliDoc.Visible = false;
            //}
            //else
            //{
            //    ulliDoc.Visible = true;
            //}
            //if (div_code != "43")
            //{

            //    lblpay.Visible = false;
            //    lipay.Visible = false;
            //}

            //DataTable DCExp = new DataTable();
            //Distance_calculation Exp = new Distance_calculation();
            //DCExp = Exp.osCalcRwwisestpCnt(div_code);
            //if (div_code == "6")
            //{
            //    liWkExp.Visible = true;
            //}
            //else { 
            //if ("1".Equals(DCExp.Rows[0]["rwwise_calc"].ToString()))
            //    {
            //        liMRRwExp.Visible = true;
            //    }
            //    else
            //    {
            //        liMrAct12.Visible = true;
            //    }

            //}
            if(div_code == "48" || div_code == "72")
            {
                li22Recpt.Visible = true;
                liMrAct11.Visible = false;
            }
            //else
            //{
            //    li22Recpt.Visible = false;
            //    liMrAct11.Visible = true;
            //}
            DataTable DCExp = new DataTable();
            Distance_calculation Exp = new Distance_calculation();
            DCExp = Exp.MGRstpCntMode(div_code, Session["Designation_Short_Name"].ToString());
            DataTable dcfort = new DataTable();
            dcfort = Exp.getMgrAppr_Fortnight(div_code);
            if (div_code=="48" || div_code == "72")
            {
                liSFC.Visible = true;
                liSFCEntry.Visible = false;
            }
            //if (div_code != "48")
            //{
            if (div_code == "48" || div_code == "72")
            {

                lisemi_New.Visible = true;
                liMrAct13.Visible = true;

            }
            else
            {
                if (div_code == "76") {
                    liMRRwExp.Visible = false;
                    liMRRwExp_Neo.Visible = true;
                }
                else
                {

                    if (div_code == "59")
                    {
                        liMRRwExp_Path.Visible = true;
                        liMRRwExp.Visible = false;
                        liMrAct13.Visible = true;

                    }

                    else
                    {
                        if ("1".Equals(dcfort.Rows[0]["ExpSub_Basedon"].ToString()))
                        {
                            li1ExpfortNight.Visible = true;
                            liExpfortvw.Visible = true;
                        }
                        else
                        {
                            liMRRwExp_Path.Visible = false;
                            liMRRwExp.Visible = true;
                        }

                        if (DCExp.Rows.Count > 0)
                        {
                            if ("1".Equals(dcfort.Rows[0]["ExpSub_Basedon"].ToString()))
                            {
                                li1ExpfortNight.Visible = true;
                                liExpfortvw.Visible = true;
                            }
                            else if ("A".Equals(DCExp.Rows[0]["Designation_Mode"].ToString()))
                            {
                                liMRRwExp.Visible = true;
                                liMrAct13.Visible = true;
                            }
                            else if ("SA".Equals(DCExp.Rows[0]["Designation_Mode"].ToString()))
                            {
                                if (div_code == "48" || div_code == "72")
                                {
                                    lisemi_New.Visible = true;
                                    liMrAct13.Visible = true;
                                }
                                else
                                {
                                    lisemi.Visible = true;
                                    liMrAct13.Visible = true;
                                }
                            }
                            else if ("M".Equals(DCExp.Rows[0]["Designation_Mode"].ToString()) && div_code == "6")
                            {
                                //liMRRwExp.Visible = true;
                                //liMrAct13.Visible = true;
                                liWkExp.Visible = true;
                                liweekvw.Visible = true;
                            }
                            else if ("M".Equals(DCExp.Rows[0]["Designation_Mode"].ToString()))
                            {
                                liMRRwExp.Visible = true;
                                liMrAct13.Visible = true;
                            }
                            else
                            {
                                liWkExp.Visible = true;
                                liweekvw.Visible = true;

                                //liself.Visible = true;
                            }
                        }
                        else
                        {
                            if ("1".Equals(dcfort.Rows[0]["ExpSub_Basedon"].ToString()))
                            {
                                li1ExpfortNight.Visible = true;
                                liExpfortvw.Visible = true;
                            }
                            else
                            {
                                liMRRwExp.Visible = true;
                                liMrAct13.Visible = true;
                            }
                        }
                    }
                }
           }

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
                liSSUplo.Visible = true;
            }
            else
            {
                liSSUplo.Visible = false;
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
                liunique.Visible = true;
                ulliDoc.Visible = false;
            }
            else
            {
                liunique.Visible = false;
                ulliDoc.Visible = true;
            }
            if (Unique_chem == "Y")
            {
                liuniqueC.Visible = true;
                ulliChem.Visible = false;
            }
            else
            {
                liuniqueC.Visible = false;
                ulliChem.Visible = true;
            }
            if (Unique_hsptl == "Y")
            {
                liuniqueH.Visible = true;
                ulliHos.Visible = false;
            }
            else
            {
                liuniqueH.Visible = false;
                ulliHos.Visible = true;
            }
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
    protected void btnSend_Click(object sender, EventArgs e)
    {
        AdminSetup adm = new AdminSetup();
        int iReturn = adm.AddQuery(ddlProb.SelectedItem.Text, txtQuery.Text, div_code, Session["sf_code"].ToString());

        if (iReturn > 0)
        {    
           
   
            
        }
        ddlProb.SelectedIndex = -1;
        txtQuery.Text = "";


    }

  
}