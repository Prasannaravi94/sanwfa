using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.Data;
using Bus_EReport;
using System.Configuration;
using System.Data.SqlClient;
using System.Text;
using System.Xml;
using System.IO;
using System.Web.Services;
using System.Web.Script.Services;
using System.Xml.Linq;
using System.Collections;

public partial class MasterFiles_Stockist_HQ_Updation_Frm : System.Web.UI.Page
{
    #region "Declaration"
    string divcode = string.Empty;

    string SF_Name = string.Empty;
    string SF_Code = string.Empty;
    string SF_Type = string.Empty;

    string[] statecd;
    string state_cd = string.Empty;
    string sState = string.Empty;
    string state_code = string.Empty;

    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    #endregion 

    protected void Page_Load(object sender, EventArgs e)
    {
        divcode = Convert.ToString(Session["div_code"]);
        if (!Page.IsPostBack)
        {
           // ServerStartTime = DateTime.Now;
           // base.OnPreInit(e);
            menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;
            FillManagers();
            FillColor();
            //btnAdd_Hq.Visible = false;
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

    private void FillManagers()
    {
        DataSet dsSalesForce;
        SalesForce sf = new SalesForce();

        dsSalesForce = sf.UserList_Hierarchy(divcode, "admin");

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

    private void FillColor()
    {
        int j = 0;

        foreach (ListItem ColorItems in ddlSF.Items)
        {
            string bcolor = "#" + ColorItems.Text;
            ddlFieldForce.Items[j].Attributes.Add("style", "background-color:" + bcolor);
            j = j + 1;

        }
    }

    //protected void btnHq_Click(object sender, EventArgs e)
    //{
    //    Stockist Sk = new Stockist();

    //    string Sf_Code = "admin";
    //    int iReturn = Sk.Add_Stockist_HQ(divcode, txtPool_Sname.Text, txtPool_Name.Text, Sf_Code);

    //    if (iReturn > 0)
    //    {
    //        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>createCustomAlert('Created Successfully');</script>");
    //        Resetall();
    //    }
    //    else if (iReturn == -2)
    //    {
    //        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>createCustomAlert('HQ Name Already Exist');</script>");
    //        txtPool_Name.Focus();
    //    }
    //    else if (iReturn == -3)
    //    {
    //        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>createCustomAlert('HQ Short Name Already Exist');</script>");
    //        txtPool_Sname.Focus();
    //    }

    //    //BindGridview();
    //}

    //private void Resetall()
    //{
    //    txtPool_Sname.Text = "";
    //    txtPool_Name.Text = "";
    //}

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public static List<Stockist_Data_HQ> BindStockist_Data(Stockist_Data_HQ objStockist)
    {

        string Sf_Code = string.Empty;
        string div_code = HttpContext.Current.Session["div_code"].ToString();

        DataSet dsFieldForce = new DataSet();
        List<Stockist_Data_HQ> objData = new System.Collections.Generic.List<Stockist_Data_HQ>();

        Stockist_Data_HQ F_Data = new Stockist_Data_HQ();
        F_Data.Sf_Code = objStockist.Sf_Code;
        F_Data.Sf_Name = objStockist.Sf_Name;
        F_Data.Sf_Type = objStockist.Sf_Type;

        SalesForce sf = new SalesForce();

        if (F_Data.Sf_Type == "1")
        {
            dsFieldForce = sf.getSecSales_MR(div_code, "admin");
        }
        else
        {
            dsFieldForce = sf.getSecSales_MR(div_code, F_Data.Sf_Code);
        }

        if (dsFieldForce.Tables[0].Rows.Count > 0)
        {
            foreach (DataRow dr in dsFieldForce.Tables[0].Rows)
            {
                string SfCode = dr["SF_Code"].ToString();
                Sf_Code += SfCode + ",";
            }

            Sf_Code = Sf_Code.Substring(0, Sf_Code.Length - 1);

            DataSet dsStockist;
            Stockist objStock = new Stockist();

            dsStockist = objStock.GetStockist_Detail(div_code, Sf_Code);

            foreach (DataRow dr in dsStockist.Tables[0].Rows)
            {
                Stockist_Data_HQ objStockDet = new Stockist_Data_HQ();
                objStockDet.Sf_Code = dr["SF_Code"].ToString();
                objStockDet.Stock_Code = Convert.ToInt32(dr["Stockist_Code"]);
                objStockDet.Stock_Name = dr["Stockist_Name"].ToString();
                objStockDet.HQ_Name = dr["Territory"].ToString();
                objStockDet.ERPCode = dr["Stockist_Designation"].ToString();
                objStockDet.State = dr["State"].ToString();
                objData.Add(objStockDet);
            }


        }

        return objData;

    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public static List<Stockist_Data_HQ> bindHQName(string objState)
    {
        DataSet dsStockist = new DataSet();
        List<Stockist_Data_HQ> objData = new System.Collections.Generic.List<Stockist_Data_HQ>();

        string divcode = HttpContext.Current.Session["div_code"].ToString();

        string Sf_code = "admin";

        Stockist sk = new Stockist();
        dsStockist = sk.Get_HQ_Detail(divcode, Sf_code,objState);

        if (dsStockist.Tables[0].Rows.Count > 0)
        {
            for (int i = 0; i < dsStockist.Tables[0].Rows.Count; i++)
            {
                objData.Add(new Stockist_Data_HQ
                {
                    PoolId = Convert.ToInt32(dsStockist.Tables[0].Rows[i]["Pool_Id"]),
                    Name = dsStockist.Tables[0].Rows[i]["Pool_Name"].ToString()
                });
            }
        }
        return objData;

    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public static List<Stockist_Data_HQ> BindState()
    {
        DataSet dsStockist = new DataSet();
        List<Stockist_Data_HQ> objData = new System.Collections.Generic.List<Stockist_Data_HQ>();

        string divcode = HttpContext.Current.Session["div_code"].ToString();

        string Sf_code = "admin";
        string[] statecd;
        string state_cd = string.Empty;
        string sState = string.Empty;
        string state_code = string.Empty;

        Division dv = new Division();
        DataSet dsDivision;
        dsDivision = dv.getStatePerDivision(divcode);
        if (dsDivision.Tables[0].Rows.Count > 0)
        {
            int i = 0;
            state_cd = string.Empty;
            sState = dsDivision.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
            statecd = sState.Split(',');
            foreach (string st_cd in statecd)
            {
                if (i == 0)
                {
                    state_cd = state_cd + st_cd;
                }
                else
                {
                    if (st_cd.Trim().Length > 0)
                    {
                        state_cd = state_cd + "," + st_cd;
                    }
                }
                i++;
            }

            State st = new State();
            DataSet dsState;
           // dsState = st.getState_Stock(state_cd, divcode);

            dsState = st.getStateChkBox(state_cd);

            if (dsState.Tables[0].Rows.Count > 0)
            {
                for (int j = 0; j < dsState.Tables[0].Rows.Count; j++)
                {
                    objData.Add(new Stockist_Data_HQ
                    {
                        StateCode = dsState.Tables[0].Rows[j]["state_code"].ToString(),
                        StateName = dsState.Tables[0].Rows[j]["statename"].ToString()
                    });
                }
            }
        }

        return objData;

    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public static List<Stockist_Data_HQ> GetHQDetail()
    {
        DataSet dsStockist = new DataSet();
        List<Stockist_Data_HQ> objData = new System.Collections.Generic.List<Stockist_Data_HQ>();

        string divcode = HttpContext.Current.Session["div_code"].ToString();

        string Sf_code = "admin";

        Stockist sk = new Stockist();
        dsStockist = sk.getPool_Name(divcode, Sf_code);

        if (dsStockist.Tables[0].Rows.Count > 0)
        {
            for (int i = 0; i < dsStockist.Tables[0].Rows.Count; i++)
            {
                objData.Add(new Stockist_Data_HQ
                {
                    PoolId = Convert.ToInt32(dsStockist.Tables[0].Rows[i]["Pool_Id"]),
                    Name = dsStockist.Tables[0].Rows[i]["Pool_Name"].ToString()
                });
            }
        }
        return objData;

    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public static void UpdateStockistDet(List<string> objStockData)
    {
        SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
        string div_code = HttpContext.Current.Session["div_code"].ToString();

        string U_Data;

        StringBuilder Sb_Stockist = new StringBuilder();
        Sb_Stockist.Append("<root>");

        for (int i = 0; i < objStockData.Count; i++)
        {
            U_Data = objStockData[i].ToString();

            string[] values = U_Data.Split('^');

            Stockist_Data_HQ objStock = new Stockist_Data_HQ();
            objStock.Stock_Code =Convert.ToInt32(values[0]);
            objStock.Stock_Name = values[1];
            objStock.ERPCode = values[2];
            objStock.StateName = values[3];
            objStock.HQ_Name = values[4];

            string HQ = values[4].Replace("&", "&amp;");

            Sb_Stockist.Append("<Product Stock_Code='" + Convert.ToInt32(objStock.Stock_Code) + "'  ERPCode='" + objStock.ERPCode + "' StateName='" + objStock.StateName + "' HQ_Name='" + HQ + "'  Div_Code='" + div_code + "'/>");


            //Sb_Stockist.Append("<Product Stock_Code='" + Convert.ToInt32(objStock.Stock_Code) + "'  ERPCode='" + objStock.ERPCode + "' StateName='" + objStock.StateName + "' HQ_Name='" + objStock.HQ_Name + "'  Div_Code='" + div_code + "'/>");

        }

        Sb_Stockist.Append("</root>");

        conn.Open();      
        SqlCommand cmd = new SqlCommand("SP_BulkUpdate_Stockist_Detail", conn);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.Add("@XMLTransUpdate_Val", SqlDbType.VarChar);
        cmd.Parameters[0].Value = Sb_Stockist.ToString();
        cmd.Parameters.Add("@retValue", SqlDbType.Int);
        cmd.Parameters["@retValue"].Direction = ParameterDirection.Output;
        cmd.ExecuteNonQuery();
        int iReturn = Convert.ToInt32(cmd.Parameters["@retValue"].Value.ToString());
        conn.Close();

       // return iReturn;
    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public static List<Stockist_Data_HQ> Bind_Stockist_Statewise(Stockist_Data_HQ objState)
    {

        string Sf_Code = string.Empty;
        string div_code = HttpContext.Current.Session["div_code"].ToString();

        DataSet dsFieldForce = new DataSet();
        List<Stockist_Data_HQ> objData = new System.Collections.Generic.List<Stockist_Data_HQ>();

        Stockist_Data_HQ F_Data = new Stockist_Data_HQ();
        F_Data.StateName = objState.StateName;    

        Stockist ss = new Stockist();
        DataSet dsStock = ss.Get_Statewise_Stockist_Detail(div_code, F_Data.StateName);

        if (dsStock.Tables[0].Rows.Count > 0)  
        {

            foreach (DataRow dr in dsStock.Tables[0].Rows)
            {
                Stockist_Data_HQ objStockDet = new Stockist_Data_HQ();
                objStockDet.Sf_Code = dr["SF_Code"].ToString();
                objStockDet.Stock_Code = Convert.ToInt32(dr["Stockist_Code"]);
                objStockDet.Stock_Name = dr["Stockist_Name"].ToString();
                objStockDet.HQ_Name = dr["Territory"].ToString();
                objStockDet.ERPCode = dr["Stockist_Designation"].ToString();
                objStockDet.State = dr["State"].ToString();
                objData.Add(objStockDet);
            }


        }

        return objData;

    }

    protected void btnEdit_Click(object sender, EventArgs e)
    {
        Response.Redirect("Stock_HQ_Bulk_Edit.aspx");
    }
}

public class Stockist_Data_HQ
{
    public int Stock_Code { get; set; }
    public string Stock_Name { get; set; }
    public string HQ_Name { get; set; }
    public string Sf_Name { get; set; }
    public string Sf_Code { get; set; }
    public string Sf_Type { get; set; }
    public int PoolId { get; set; }
    public string Name { get; set; }
    public string ERPCode { get; set; }
    public string Sname { get; set; }
    public string State { get; set; }
    public string StateCode { get; set; }
    public string StateName { get; set; }
}