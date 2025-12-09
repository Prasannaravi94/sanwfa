using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Net;
using System.IO;
using Newtonsoft.Json;
using System.Globalization;
public partial class _Default : System.Web.UI.Page
{
    DataSet dsDivision = null;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataSet dsAdmin = null;
    DataSet dsAdmin1 = null;
    DataSet dsdiv = null;
    double totaldrscnt = 0;
    DataSet dsFlash = null;
    //added by sri for HO Users
    string sf_type = string.Empty;
    string HO_ID = string.Empty;
    string division_code = string.Empty;
    string div_codeadm = string.Empty;
    string Flash = string.Empty;
    string sf_code = string.Empty;
    string sf_HO_ID = string.Empty;
    string FlashNews = string.Empty;
    int time;
    string Support = string.Empty;
    string SupportName = string.Empty;
    int div_code;
    protected void Page_Load(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        //added by sri for HO Users
        sf_type = Session["sf_type"].ToString();
        HO_ID = Session["HO_ID"].ToString();
        // CreateBlockingSites_details();
        //bool urlExist = URLExists("http://146.0.227.202:8080/san/billing/v1/AllBlockedClients");
        //if (urlExist)
        //{

        //    CreateBlockingSites_details();
        //}
        //else
        //{

        //}
        if (Session["Sub_HO_ID"] != null)
        {
            sf_HO_ID = Session["Sub_HO_ID"].ToString();
        }
        if (sf_type == "3")
        {
            division_code = Session["division_code"].ToString();
        }
        else
        {
            division_code = Session["div_code"].ToString();
        }
        if (division_code == "45,")
        {
            rose.Visible = false;
            talk.Visible = false;
        }
        if (division_code == "46,")
        {
            btnSelect.Visible = true;
            btndash.Text = "Enter W/O Dashboard";
            btndash.Width =160;
        }
        if (!Page.IsPostBack)
        {
            btnSelect.Focus();
            MailCount();
            FillDivision();
            menu.FindControl("pnlHeader").Visible = false;
            dd1division.SelectedIndex = 0;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            string script = "$(document).ready(function () { $('[id*= menu]').click(); });";
            //  ddldivision_DataBound(sender, e);
            gettalk();
            AdminSetup adm1 = new AdminSetup();

            string[] strDivSplit1 = division_code.Split(',');
            foreach (string strdiv1 in strDivSplit1)
            {
                if (strdiv1 != "")
                {
                    dsFlash = adm1.Get_Flash_News_adm(strdiv1);

                    if (dsFlash.Tables[0].Rows.Count > 0)
                    {
                        Flash = dsFlash.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                        FlashNews = Flash;
                        lblFlash.Text += FlashNews + "&nbsp;&nbsp;| &nbsp; &nbsp;";
                    }

                }
            }


        }
    }
    public bool URLExists(string url)
    {
        System.Net.WebRequest webRequest = System.Net.WebRequest.Create(url);
        webRequest.Method = "HEAD";
        try
        {
            using (System.Net.HttpWebResponse response = (System.Net.HttpWebResponse)webRequest.GetResponse())
            {
                if (response.StatusCode.ToString() == "OK")
                {
                    return true;
                }
                return false;
            }
        }
        catch
        {
            return false;
        }
    }
    private void FillDivision()
    {
        Division dv = new Division();
        if (sf_type == "3")
        {
            string[] strDivSplit = division_code.Split(',');
            foreach (string strdiv in strDivSplit)
            {
                if (strdiv != "")
                {
                    dsdiv = dv.getDivisionHO(strdiv);
                    ListItem liTerr = new ListItem();
                    liTerr.Value = dsdiv.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                    liTerr.Text = dsdiv.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                    dd1division.Items.Add(liTerr);
                }
            }
        }
        else if (sf_type == "" || sf_type == null)
        {
            dsDivision = dv.getDivision_list();
            if (dsDivision.Tables[0].Rows.Count > 0)
            {
                dd1division.DataValueField = "Division_Code";
                dd1division.DataTextField = "Division_Name";
                dd1division.SelectedIndex = 0;

                dd1division.DataSource = dsDivision;
                dd1division.DataBind();
                btnSelect.Visible = false;
                lblenter.Visible = false;
            }
        }
    }
    private void gettalk()
    {
        AdminSetup adm = new AdminSetup();
        string[] strDivSplit = division_code.Split(',');
        foreach (string strdiv in strDivSplit)
        {
            if (strdiv != "")
            {
                dsAdmin = adm.Get_talktous(strdiv);

                if (dsAdmin.Tables[0].Rows.Count > 0)
                {
                    Support = dsAdmin.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                    SupportName = Support;
                    lblSupport.Text += SupportName + "&nbsp;&nbsp;| &nbsp; &nbsp;";
                }

            }
        }
    }
    private void MailCount()
    {
        AdminSetup ad = new AdminSetup();
        DataSet dsMailCount = new DataSet();

        if (sf_code.Contains("MR") || sf_code.Contains("MGR"))
        {
            sf_code = Session["sf_code"].ToString();
        }
        else if (sf_HO_ID == "0")
        {
            sf_code = Session["sf_code"].ToString();
        }
        else if (sf_HO_ID != "0")
        {
            sf_code = Session["Corporate"].ToString();
        }

        int count;
        count = ad.get_MailCount(division_code, HO_ID);
        if (count != 0)
        {
            lblNoMail.Visible = false;
            LnkNoMail.Visible = true;
            lblimg.Visible = true;
            //LnkNoMail.Text = "You have " + count + " New Mail(s) in your Mail Box";
            LnkNoMail.Text = "Click here go to Mail System";
        }
        else
        {
            lblNoMail.Visible = true;
        }
    }
    protected void ddldivision_DataBound(object sender, EventArgs e)
    {


        ListBox list = sender as ListBox;

        if (list != null)
        {

            foreach (ListItem li in list.Items)
            {
                Division dv1 = new Division();
                dsDivision = dv1.Division_State(Convert.ToInt16(li.Value));
                li.Attributes["title"] = dsDivision.Tables[0].Rows[0]["statename"].ToString();


            }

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
        //ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('" + serverTimeDiff.Ticks + "');</script>");
        time = serverTimeDiff.Minutes;

    }
    protected void btnSelect_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        // string[] str = dd1division.SelectedItem.Text.ToString().Split('.');
        Session["div_code"] = dd1division.SelectedItem.Value.ToString();
        Session["div_name"] = dd1division.SelectedItem.Text.ToString();
        // Server.Transfer("BasicMaster.aspx");
        Server.Transfer("Admin_Dashboard.aspx");
    }
    protected void btndash_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        // string[] str = dd1division.SelectedItem.Text.ToString().Split('.');
        Session["div_code"] = dd1division.SelectedItem.Value.ToString();
        Session["div_name"] = dd1division.SelectedItem.Text.ToString();
        // Server.Transfer("BasicMaster.aspx");
        Server.Transfer("BasicMaster.aspx");
    }
    protected void ddldivision_OnSelectedIndexChanged(object sender, EventArgs e)
    {

    }
    private const string URL = "http://146.0.227.202:8080/san/billing/v1/AllBlockedClients";


    private void CreateBlockingSites_details()
    {
        HttpWebRequest request = (HttpWebRequest)WebRequest.Create(URL);
        request.Method = "GET";
        request.ContentType = "application/json";
        //  request.ContentLength = DATA.Length;
        //using (Stream webStream = request.GetRequestStream())
        //using (StreamWriter requestWriter = new StreamWriter(webStream, System.Text.Encoding.ASCII))
        //{
        //    requestWriter.Write(DATA);
        //}

        try
        {
            WebResponse webResponse = request.GetResponse();
            using (Stream webStream = webResponse.GetResponseStream() ?? Stream.Null)
            using (StreamReader responseReader = new StreamReader(webStream))
            {
                string jsonString = responseReader.ReadToEnd();
                //String jsonString = File.ReadAllText(Server.MapPath("`/blocking.json"));
                DataSet myDataSet = new DataSet();
                myDataSet = JsonConvert.DeserializeObject<DataSet>(jsonString);
                DataTable dtt = myDataSet.Tables[0];
                string div = Session["division_code"].ToString();
                string divfinal = div.Remove(div.Length - 1, 1);
                string filter = "divisionCode in('" + divfinal + "') and urlname='sanwfa'";
                DataRow[] drw = dtt.Select(filter);
                DataTable ddt = null;
                if (drw.Count() > 0)
                {
                    Distance_calculation dc = new Distance_calculation();
                    DataTable dtfm = null;
                    ddt = drw.CopyToDataTable();
                    DateTime Effective_dt = Convert.ToDateTime(ddt.Rows[0]["effectivedt"]);
                    DateTime to_date = Convert.ToDateTime(ddt.Rows[0]["todate"]);
                    dtfm = dc.getdateformats();
                    DateTime currdt = Convert.ToDateTime(dtfm.Rows[0]["current_dt"]);
                    if (currdt > Effective_dt && currdt < to_date)
                    {
                        ModalPopupExtender1.Show();
                        ModalPopupExtender2.Hide();
                    }
                    else if (currdt >= to_date)
                    {
                        ModalPopupExtender2.Show();
                        //btnCancel.Visible = false;
                        ModalPopupExtender1.Hide();
                    }
                    else
                    {
                        ModalPopupExtender1.Hide();
                        ModalPopupExtender2.Hide();
                    }

                    foreach (DataRow row in ddt.Rows)
                    {
                        totaldrscnt = totaldrscnt + Convert.ToDouble(row["invoiceAmount"].ToString());
                    }
                    Lblfinalamt.Text = "Please Note that you have an outstanding of Rs : " + totaldrscnt.ToString("0,0.00", CultureInfo.CreateSpecificCulture("hi-IN"));
                    Lblfinalamt1.Text = "Please Note that you have an outstanding of Rs : " + totaldrscnt.ToString("0,0.00", CultureInfo.CreateSpecificCulture("hi-IN"));
                    if (ddt.Rows[0]["minusDiffFromGetDt"].ToString() == "1" || ddt.Rows[0]["minusDiffFromGetDt"].ToString() == "0")
                    {
                        Label5.Text = "Access of Mobile APP & Admin Portal will be auto locked in " + "<span style=\"font-size:30px\">" + ddt.Rows[0]["minusDiffFromGetDt"] + "</span>" + " day. ";
                        Label14.Text = "Access of Mobile APP & Admin Portal will be auto locked in " + "<span style=\"font-size:30px\">" + ddt.Rows[0]["minusDiffFromGetDt"] + "</span>" + " day. ";
                    }
                    else
                    {
                        Label5.Text = "Access of Mobile APP & Admin Portal will be auto locked in " + "<span style=\"font-size:30px\">" + ddt.Rows[0]["minusDiffFromGetDt"] + "</span>" + " days. ";
                        Label14.Text = "Access of Mobile APP & Admin Portal will be auto locked in " + "<span style=\"font-size:30px\">" + ddt.Rows[0]["minusDiffFromGetDt"] + "</span>" + " days. ";
                    }

                    GridViewosdeeclaration.DataSource = ddt;
                    GridViewosdeeclaration.DataBind();
                    GridViewblock.DataSource = ddt;
                    GridViewblock.DataBind();
                }



            }
        }
        catch (Exception e)
        {
            throw (e);
        }
    }
}