using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;
using System.Data.SqlClient;
using System.Web.Configuration;
using System.Net.Mail;
using System.Web.Services;
using System.Web.Script.Services;
using System.Collections.Generic;
using Bus_EReport;

public partial class MasterFiles_Options_Quiz_Process : System.Web.UI.Page
{
    static string div_code = string.Empty;
    static int surveyID;
    static string sf_code = string.Empty;
    static string[] SfName_Arr;
    static string Month;
    static string Year;
    static string Noofques;
    static string Processed;
    static string From_date;
    static string To_Date;
    string[] statecd;
    string state_cd = string.Empty;
    string sState = string.Empty;
    DataSet dsDesig = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        menu1.Title = this.Page.Title;

        div_code = Session["div_code"].ToString();
        sf_code = Session["sf_code"].ToString();

        Session["backurl"] = "Quiz_List.aspx";

        // string Month = Session["Month"].ToString();
        //string Year = Session["Year"].ToString();

        menu1.Title = this.Page.Title;
        if (Request.QueryString["Survey_Id"] != null)
        {
            BindDate();
            Get_State();
            FillDesig();
            // hidSurveyID.Value = Request.QueryString["Survey_Id"];
            surveyID = Convert.ToInt32(Request.QueryString["Survey_Id"]);
            Month = Request.QueryString["Month"];
            Year = Request.QueryString["Year"];
            Noofques = Request.QueryString["NQues"];
            Processed = Request.QueryString["Processed"];
            From_date = Request.QueryString["From_date"];
            To_Date = Request.QueryString["To_Date"];
            Session["SurveyID"] = surveyID.ToString();
            Session["Month"] = Month.ToString();
            Session["Year"] = Year.ToString();

            if (Noofques == "0")
            {
                Response.Write("<script language='javascript'>window.alert('Questions are not Available');window.location='Quiz_List.aspx';</script>");
            }
            //if (Processed == "Processed")
            //{               
            //    btnProcess.Attributes.Add("class", btnProcess.Attributes["class"].ToString().Replace("ProcessBtn", ""));
            //    btnProcess.Disabled = true;
            //}
            if (From_date != "" && From_date != null)
            {
                datepickerFrom.Value = From_date.Replace("-", "/");
            }
            else
            {

                datepickerFrom.Value = DateTime.Today.ToString("dd/MM/yyyy");
            }
            if (To_Date != "" && To_Date != null)
            {
                datepickerTo.Value = To_Date.Replace("-", "/");
            }
            else
            {

                datepickerTo.Value = DateTime.Today.ToString("dd/MM/yyyy");
            }
            SqlConnection con = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
            con.Open();
            string _qry = " select q.Survey_Id,i.* from QuizTitleCreation q join AddQuestions a on q.Survey_ID=a.SurveyID" +
                          " join AddInputOptions I on a.question_id=I.question_id " +
                          "  Where q.Survey_Id ='" + surveyID + "' and I.Correct_Ans=1";

            SqlCommand cmdSurvey = new SqlCommand(_qry, con);

            DataSet dsProcess = new DataSet();
            SqlDataAdapter da = new SqlDataAdapter(cmdSurvey);
            da.Fill(dsProcess);

            if (dsProcess.Tables[0].Rows.Count > 0)
            {
                if (dsProcess.Tables[0].Rows.Count > 1)
                {
                    _qry = " select * from addquestions " +
                          "  Where SurveyId ='" + surveyID + "'";

                    cmdSurvey = new SqlCommand(_qry, con);

                    DataSet sdsProcess = new DataSet();
                    SqlDataAdapter sda = new SqlDataAdapter(cmdSurvey);
                    sda.Fill(sdsProcess);
                    if (dsProcess.Tables[0].Rows.Count != sdsProcess.Tables[0].Rows.Count)
                    {
                        Response.Write("<script language='javascript'>window.alert('Questions&Answers are not Updated.Check Preview');window.location='Quiz_List.aspx';</script>");
                    }
                }
                if (dsProcess.Tables[0].Rows.Count > 1)
                {
                    _qry = " select q.Survey_Id,i.* from QuizTitleCreation q join AddQuestions a on q.Survey_ID=a.SurveyID" +
                          " join AddInputOptions I on a.question_id=I.question_id " +
                          " join Processing_UserList p on p.SurveyID=a.SurveyID " +
                          " join Quiz_Result R on R.Survey_ID=a.SurveyID " +
                          "  Where q.Survey_Id ='" + surveyID + "' and I.Correct_Ans=1";

                    SqlCommand subcmdSurvey = new SqlCommand(_qry, con);

                    DataSet dssubProcess = new DataSet();
                    SqlDataAdapter da1 = new SqlDataAdapter(subcmdSurvey);
                    da1.Fill(dssubProcess);

                    if (dssubProcess.Tables[0].Rows.Count > 0)
                    {
                        Label1.Text = "(Processed & Attempted)";
                        btnProcess.Attributes.Add("class", btnProcess.Attributes["class"].ToString().Replace("ProcessBtn", ""));
                        btnProcess.Disabled = true;
                    }
                    else
                    {
                        _qry = " select q.Survey_Id,i.* from QuizTitleCreation q join AddQuestions a on q.Survey_ID=a.SurveyID" +
                          " join AddInputOptions I on a.question_id=I.question_id " +
                          " join Processing_UserList p on p.SurveyID=a.SurveyID " +
                          "  Where q.Survey_Id ='" + surveyID + "' and I.Correct_Ans=1";
                        SqlCommand subcmd = new SqlCommand(_qry, con);

                        DataSet dssub = new DataSet();
                        SqlDataAdapter da2 = new SqlDataAdapter(subcmd);
                        da2.Fill(dssub);

                        if (dssub.Tables[0].Rows.Count > 0)
                        {
                            Label1.Text = "(Processed & Not Attempted)";
                        }
                        else
                        {
                            Label1.Text = "";
                        }
                    }

                }

            }
            else
            {
                Response.Write("<script language='javascript'>window.alert('Questions&Answers are not Updated.Check Preview');window.location='Quiz_List.aspx';</script>");
            }
            con.Close();
            cmdSurvey.Dispose();

        }
    }
    private void Get_State()
    {
        Division dv = new Division();
        DataSet dsDivision;
        dsDivision = dv.getStatePerDivision(div_code);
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
            // dsState = st.getStateChkBox(state_cd);

            dsState = st.getSt(state_cd);

            ddlst.DataTextField = "statename";
            ddlst.DataValueField = "state_code";
            ddlst.DataSource = dsState;
            ddlst.DataBind();
            ddlst.Items.Insert(0, new ListItem("ALL", "0"));

        }
    }
    private void FillDesig()
    {
        Designation des = new Designation();
        dsDesig = des.getDesignation_count(div_code);
        if (dsDesig.Tables[0].Rows.Count > 0)
        {
            ddlDesig.DataTextField = "Designation_Short_Name";
            ddlDesig.DataValueField = "Designation_Code";
            ddlDesig.DataSource = dsDesig;
            ddlDesig.DataBind();
        }
    }

    private void BindDate()
    {
        TourPlan tp = new TourPlan();
        DataSet dsTP = new DataSet();

        dsTP = tp.Get_TP_Edit_Year(div_code);
        if (dsTP.Tables[0].Rows.Count > 0)
        {
            for (int k = Convert.ToInt16(dsTP.Tables[0].Rows[0]["Year"]); k <= DateTime.Now.Year + 1; k++)
            {
                ddlTo.Items.Add(k.ToString());

            }

            ddlTo.Text = DateTime.Now.Year.ToString();

            //   ddlFrom.SelectedValue = DateTime.Now.Month.ToString();

        }
    }

}

