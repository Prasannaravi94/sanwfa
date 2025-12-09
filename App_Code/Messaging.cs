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
using Newtonsoft.Json;

/// <summary>
/// Summary description for Messaging
/// </summary>
[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
[System.Web.Script.Services.ScriptService]
public class Messaging : System.Web.Services.WebService
{

    public Messaging()
    {

        //Uncomment the following line if using designed components 
        //InitializeComponent(); 
    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public List<Field_Name> GetFieldForceName()
    {
        List<Field_Name> objField = new List<Field_Name>();
        try
        {
            SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
            string div_code = HttpContext.Current.Session["div_code"].ToString();
            string sf_code = HttpContext.Current.Session["sf_code"].ToString();

            SalesForce sf = new SalesForce();

            DataSet dsSalesforce = new DataSet();
            SqlCommand cmd = new SqlCommand("sp_get_Rep_DivCode_MGR", conn);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.Add("@div_Code", SqlDbType.Int).Value = div_code;
            cmd.Parameters.Add("@sf_code", SqlDbType.VarChar).Value = sf_code;
            SqlDataAdapter da = new SqlDataAdapter();
            da.SelectCommand = cmd;

            conn.Open();
            da.Fill(dsSalesforce);
            conn.Close();

            if (dsSalesforce.Tables[0].Rows.Count > 0)
            {
                foreach (DataRow dr in dsSalesforce.Tables[0].Rows)
                {
                    Field_Name objFFDet = new Field_Name();
                    objFFDet.Field_Sf_Code = dr["SF_Code"].ToString();
                    objFFDet.Field_Sf_Name = dr["Sf_Name"].ToString();
                    objField.Add(objFFDet);
                }
            }
        }
        catch (Exception ex)
        {
            throw ex;
        }

        return objField;
    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public string GetDoctor(string obj_Sf_Code)
    {
        string objField = string.Empty;
        try
        {
            SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);

            string div_code = HttpContext.Current.Session["div_code"].ToString();
            DataSet dsRep = new DataSet();

            dsRep = SelectDataSet("SELECT '', d.ListedDr_Name [Listed Doctor Name], d.Doc_Cat_ShortName [Category],d.Doc_Spec_ShortName [Speciality], " +
                        " d.Doc_Qua_Name [Qualification], d.Doc_Class_ShortName [Class],  " +
                        " stuff((select '~ '+territory_Name  " +
                        " FROM Mas_Territory_Creation t  " +
                        " WHERE t.SF_Code = d.Sf_Code  and  " +
                        " CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0  for XML path('')),1,2,'' ) [Territory],  " +
                        " ListedDr_Email Email, ListedDr_Mobile Mobile " +
                        " FROM Mas_ListedDr d WHERE d.Sf_Code = '" + obj_Sf_Code + "' and d.ListedDr_Active_Flag = 0  " +
                        " order by ListedDr_Name");

            if (dsRep.Tables[0].Rows.Count > 0)
            {
                objField = JsonConvert.SerializeObject(dsRep.Tables[0]);
            }
        }
        catch (Exception ex)
        {
            throw ex;
        }

        return objField;
    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public string GetDoctors(string obj_Sf_Code)
    {
        string objField = string.Empty;
        try
        {
            SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);

            string div_code = HttpContext.Current.Session["div_code"].ToString();
            DataSet dsRep = new DataSet();

            dsRep = SelectDataSet("SELECT '', d.ListedDr_Name [Listed Doctor Name], d.Doc_Cat_ShortName [Category],d.Doc_Spec_ShortName [Speciality], " +
                        " d.Doc_Qua_Name [Qualification], d.Doc_Class_ShortName [Class],  " +
                        " stuff((select '~ '+territory_Name  " +
                        " FROM Mas_Territory_Creation t  " +
                        " WHERE t.SF_Code = d.Sf_Code  and  " +
                        " CHARINDEX(cast(t.Territory_Code as varchar),d.Territory_Code) > 0  for XML path('')),1,2,'' ) [Territory],  " +
                        " ListedDr_Email Email, ListedDr_Mobile Mobile, d.ListedDrCode " +
                        " FROM Mas_ListedDr d WHERE d.Sf_Code = '" + obj_Sf_Code + "' and d.ListedDr_Active_Flag = 0  " +
                        " order by ListedDr_Name");

            if (dsRep.Tables[0].Rows.Count > 0)
            {
                objField = JsonConvert.SerializeObject(dsRep.Tables[0]);
            }
        }
        catch (Exception ex)
        {
            throw ex;
        }

        return objField;
    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public string GetConsentDoctors(string obj_Sf_Code)
    {
        
        string objField = string.Empty;
        try
        {
            SqlConnection conn = new SqlConnection("Data Source=146.0.255.98;Initial Catalog=Allergan;Persist Security Info=True;User ID=sa;Password=VC7uBZsuKjn5fpj");

            string div_code = HttpContext.Current.Session["div_code"].ToString();
            DataSet dsRep = new DataSet();

            dsRep = SelectDataSet_One("SELECT '', d.Doctor_Name [Listed Doctor Name], d.Doctor_category [Category], " +
                                    "	d.Doctor_Specialty [Speciality], d.Doctor_Deisg [Qualification], d.Visit_hours [Class],  "+
                                    "	(SELECT Town_Name FROM Town_Master "+
                                    "	WHERE Town_Code = d.Town_Code) [Territory], Doctor_Email Email, Doctor_Mobile Mobile, Doctor_Code as ListedDrCode " +
                                    "	FROM Doctor_Master d "+
                                    "	WHERE d.Sf_Code = 'APMR21' AND d.Doctor_Active_flag = 0 AND ccontact = 1 " +
                                    "	order by d.Doctor_Name");

            if (dsRep.Tables[0].Rows.Count > 0)
            {
                objField = JsonConvert.SerializeObject(dsRep.Tables[0]);
            }
        }
        catch (Exception ex)
        {
            throw ex;
        }

        return objField;
    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public string GetNonConsentDoctors(string obj_Sf_Code)
    {

        string objField = string.Empty;
        try
        {
            SqlConnection conn = new SqlConnection("Data Source=146.0.255.98;Initial Catalog=Allergan;Persist Security Info=True;User ID=sa;Password=VC7uBZsuKjn5fpj");

            string div_code = HttpContext.Current.Session["div_code"].ToString();
            DataSet dsRep = new DataSet();

            dsRep = SelectDataSet_One("SELECT '', d.Doctor_Name [Listed Doctor Name], d.Doctor_category [Category], " +
                                    "	d.Doctor_Specialty [Speciality], d.Doctor_Deisg [Qualification], d.Visit_hours [Class],  " +
                                    "	(SELECT Town_Name FROM Town_Master " +
                                    "	WHERE Town_Code = d.Town_Code) [Territory], Doctor_Email Email, Doctor_Mobile Mobile, Doctor_Code as ListedDrCode " +
                                    "	FROM Doctor_Master d " +
                                    "	WHERE d.Sf_Code = 'APMR21' AND d.Doctor_Active_flag = 0 AND ISNULL(ccontact, 0) = 0 " +
                                    "	order by d.Doctor_Name");

            if (dsRep.Tables[0].Rows.Count > 0)
            {
                objField = JsonConvert.SerializeObject(dsRep.Tables[0]);
            }
        }
        catch (Exception ex)
        {
            throw ex;
        }

        return objField;
    }

    [WebMethod(EnableSession = true)]
    [ScriptMethod]
    public string SendMail()
    {
        string objField = string.Empty;

        HttpContext postedContext = HttpContext.Current;
        HttpPostedFile file = postedContext.Request.Files[0];

        objField = file.FileName.ToString();

        return objField;        
    }

    public DataSet SelectDataSet(string SQL)
    {
        SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
        //SqlConnection conn = new SqlConnection("Data Source=146.0.255.98;Initial Catalog=Allergan;Persist Security Info=True;User ID=sa;Password=VC7uBZsuKjn5fpj");
        SqlDataAdapter da = new SqlDataAdapter();
        SqlCommand cmd = conn.CreateCommand();
        cmd.CommandText = SQL;
        da.SelectCommand = cmd;
        DataSet ds = new DataSet();

        conn.Open();
        da.Fill(ds);
        conn.Close();

        return ds;
    }

    public DataSet SelectDataSet_One(string SQL)
    {
        //SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
        SqlConnection conn = new SqlConnection("Data Source=146.0.255.98;Initial Catalog=Allergan;Persist Security Info=True;User ID=sa;Password=VC7uBZsuKjn5fpj");
        SqlDataAdapter da = new SqlDataAdapter();
        SqlCommand cmd = conn.CreateCommand();
        cmd.CommandText = SQL;
        da.SelectCommand = cmd;
        DataSet ds = new DataSet();

        conn.Open();
        da.Fill(ds);
        conn.Close();

        return ds;
    }
}