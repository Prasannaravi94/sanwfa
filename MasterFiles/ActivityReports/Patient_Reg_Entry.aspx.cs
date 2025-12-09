using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Data.SqlClient;
using System.Configuration;
using System.Web;
using System.Web.Services;
using System.Web.Script.Serialization;
using System.Text;
public partial class MasterFiles_ActivityReports_Patient_Reg_Entry : System.Web.UI.Page
{
    string div_code = string.Empty;
    string sf_code = string.Empty;
    DataSet dssf = new DataSet();
    DataSet dsSalesForce = new DataSet();
    public SqlConnection con;
    public SqlCommand com;
    string constr;
    static SqlDataAdapter da;
    static DataTable dt;
    static string ssf_Code = string.Empty;
    static string sHos = string.Empty;
    static string sPat = string.Empty;
    static string sdiv_code = string.Empty;
    string PId_No = string.Empty;
    string Patient_Town = string.Empty;
    string Patient_Mobile_No = string.Empty;
    string Patient_Age = string.Empty;
    string Name_Of_Patient = string.Empty;
    string Patient_Guardian_Name = string.Empty;
    string Patient_Email_ID = string.Empty;
    string Patient_G_Mobile_No = string.Empty;
    string Enterable_Manual_PID = string.Empty;
    string Hospital_Branch_ID = string.Empty;
    string Hospital_Name = string.Empty;
    string Ref_Doc_ID = string.Empty;
    string Ref_Doc_Name = string.Empty;
    string Ref_Hospital_Name = string.Empty;
    string Ref_Doc_Town = string.Empty;
    string Ref_Doc_Mobile_No = string.Empty;
    string Ref_Doc_Remarks = string.Empty;
    string Ref_Doc_Add_Info = string.Empty;
    string Admission_date = string.Empty;
    string Gender = string.Empty;
    string Payment = string.Empty;











    int iErrReturn = -1;
    DataSet dsPatient = null;
    bool bIsValid = false;
  
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        sdiv_code = Session["div_code"].ToString();
        sf_code = Session["sf_code"].ToString();
        if (!Page.IsPostBack)
        {

            FillMRManagers();
          
            GetHospital();
         //  GetPatientall();
           

        }

      
    }
    [WebMethod]
    public static string GetPersonDetails(string name)
    {
        string jsonData = "";

        string constr = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
      
        string[] arr = name.Split('^');
        sPat = arr[0];
        string[] splitString = sPat.Split('(');
        ssf_Code = arr[1];
        sHos = arr[2];
        string Patient = splitString[0].Trim();
        using (SqlConnection con = new SqlConnection(constr))
        {

         
            using (SqlCommand cmd = new SqlCommand("select Patient_ID as Sl_No,Name_Of_Patient,Patient_Guardian_Name,Patient_Town,Patient_Mobile_No,ID_No,Patient_Age,Patient_Email_ID,Patient_G_Mobile_No,'Patient' as mode, " +
                                                             " '0' as Ref_Doc_ID,'' as Ref_Doc_Name,'' as Ref_Hospital_Name,'' as Ref_Doc_Town,'' as Ref_Doc_Mobile_No,'' as Ref_Doc_Remarks,Enterable_Manual_PID " +
                                                             " from Trans_Patient_Master where Name_Of_Patient ='" + Patient + "'  " +
                                                             " union all " +
                                                             " select Sl_No,Name_Of_Patient,Patient_Guardian_Name,Patient_Town,Patient_Mobile_No,ID_No,Patient_Age,Patient_Email_ID,Patient_G_Mobile_No,'App' as mode,Ref_Doc_ID,Ref_Doc_Name,Ref_Hospital_Name,Ref_Doc_Town," +
                                                             " Ref_Doc_Mobile_No, " +
                                                             " Ref_Doc_Remarks,Enterable_Manual_PID  from Trans_Patient_Reg_Temp where SF_Code='" + ssf_Code + "' and Hospital_Branch_ID='" + sHos + "' and Name_Of_Patient ='" + Patient + "' and Division_Code='" + sdiv_code + "'", con))
            {
             //  cmd.Parameters.AddWithValue("@Name", Patient);
                con.Open();
                SqlDataReader sdr = cmd.ExecuteReader();
                if (sdr.Read())
                {

                    var input = new
                    {
                        Id = sdr["Sl_No"],
                        Name = sdr["Name_Of_Patient"],
                        Guard = sdr["Patient_Guardian_Name"],
                        Town = sdr["Patient_Town"],
                        Mob = sdr["Patient_Mobile_No"],
                        Age = sdr["Patient_Age"],
                        Email = sdr["Patient_Email_ID"],
                        Gmob = sdr["Patient_G_Mobile_No"],
                        mode = sdr["mode"],
                        Ref_Doc = sdr["Ref_Doc_ID"],
                        Ref_Hos = sdr["Ref_Hospital_Name"],
                        Ref_Town = sdr["Ref_Doc_Town"],
                        Ref_Mob = sdr["Ref_Doc_Mobile_No"],
                        Remark = sdr["Ref_Doc_Remarks"],
                        Id_No = sdr["ID_No"],
                        //ManualID=["Enterable_Manual_PID"]
                        //Gender = sdr["Gender"]
                    };
                    jsonData = (new JavaScriptSerializer()).Serialize(input);
                }
                con.Close();
            }
        }

        return jsonData;
    }
    private void connection()
    {
        constr = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
        con = new SqlConnection(constr);
        con.Open();


    }
    [WebMethod]
    public static List<Patient> getPatient(string PName)
    {
        List<Patient> PObj = new List<Patient>();
        string[] arr = PName.Split('^');
        sPat = arr[0];
        ssf_Code = arr[1];
        sHos = arr[2];
        string cs = ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        try
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                using (SqlCommand com = new SqlCommand())
                {
                    //com.CommandText = string.Format(" select Patient_ID as Sl_No,Name_Of_Patient,Patient_Guardian_Name,Patient_Town,Patient_Mobile_No,ID_No,'Patient' as mode from Trans_Patient_Master where Name_Of_Patient like '%" + sPat + "%' " +
                    //                                " union all " +
                    //                                " select Sl_No,Name_Of_Patient,Patient_Guardian_Name,Patient_Town,Patient_Mobile_No,ID_No,'App' as mode  from Trans_Patient_Reg_Temp where SF_Code='" + ssf_Code + "' and Hospital_Branch_ID='"+sHos+"' and Name_Of_Patient like '%" + sPat + "%' ");

                    com.CommandText = string.Format(" select Patient_ID as Sl_No,Name_Of_Patient,Patient_Guardian_Name,Patient_Town,Patient_Mobile_No,ID_No,'Patient' as mode,Enterable_Manual_PID from Trans_Patient_Master where Name_Of_Patient like '%" + sPat + "%' " +
                                                   " union all " +
                                                   " select Sl_No,Name_Of_Patient,Patient_Guardian_Name,Patient_Town,Patient_Mobile_No,ID_No,'App' as mode,Enterable_Manual_PID  from Trans_Patient_Reg_Temp where SF_Code='" + ssf_Code + "' and Hospital_Branch_ID='" + sHos + "' and Name_Of_Patient like '%" + sPat + "%' ");


                    com.Connection = con;
                    con.Open();
                    SqlDataReader sdr = com.ExecuteReader();
                    Patient Pa = null;
                    while (sdr.Read())
                    {
                        Pa = new Patient();
                        Pa.PSlno = Convert.ToInt32(sdr["Sl_No"]);
                        Pa.PName = Convert.ToString(sdr["Name_Of_Patient"]);
                        Pa.PGurd = Convert.ToString(sdr["Patient_Guardian_Name"]);
                        Pa.PTown = Convert.ToString(sdr["Patient_Town"]);
                        Pa.PMob = Convert.ToString(sdr["Patient_Mobile_No"]);
                        PObj.Add(Pa);
                    }
                }
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine("Error {0}", ex.Message);
        }
        return PObj;
    }
    public class Patient
    {
        public int PSlno { get; set; }
        public string PName { get; set; }
        public string PGurd { get; set; }
        public string PTown { get; set; }
        public string mode { get; set; }
        public string PMob { get; set; }
    }
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> GetSearch(string prefixText)
    {
        using (SqlConnection con = new SqlConnection())
        {
            con.ConnectionString = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;

            using (SqlCommand com = new SqlCommand())
            {
                string str = "select Name_Of_Patient from Trans_Patient_Reg_Temp where " + " Name_Of_Patient like '%" + prefixText + "%'";

                da = new SqlDataAdapter(str, con);
                dt = new DataTable();
                da.Fill(dt);
                List<string> Output = new List<string>();
                for (int i = 0; i < dt.Rows.Count; i++)
                    Output.Add(dt.Rows[i][0].ToString());
                return Output;


            }

        }

    }


    private void GetProductMasterDet(string ProductName)
    {
        connection();
        com = new SqlCommand("GetPatient", con);
        com.CommandType = CommandType.StoredProcedure;
        com.Parameters.AddWithValue("@PatientName", ProductName);
        SqlDataAdapter da = new SqlDataAdapter(com);
        DataSet ds = new DataSet();
        da.Fill(ds);
        DataTable dt = ds.Tables[0];
        con.Close();
        //Binding TextBox From dataTable  
        if (dt.Rows.Count > 0)
        {
            txtgurd.Text = dt.Rows[0]["Patient_Guardian_Name"].ToString();
            txttown.Text = dt.Rows[0]["Patient_Town"].ToString();
            //   txtRDoc.Text = dt.Rows[0]["Ref_Doc_Name"].ToString();
        }

    }
    private void GetHospital()
    {
        using (SqlConnection con = new SqlConnection())
        {
            con.ConnectionString = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
            string str = string.Empty;
            using (SqlCommand com = new SqlCommand())
            {
                if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
                {
                    str = " select Hospital_Branch_ID,Hospital_Name,Hospital_Town from Mas_Hospital_Branch where Division_code ='" + div_code + "' and Active_Flag=0";
                }
                else if (Session["sf_type"].ToString() == "1")

                {

                    str= "declare @MSf_code varchar(50)"+
                        "declare @div_code varchar(20)" +
                        "SET @MSf_code='" +sf_code+"'"+
                        "set @div_code='"+div_code+"'" +
                       "declare @Mgr_code varchar(max)"+
                          "declare @Sf_code varchar(max)"+
                          "SET @Mgr_code = (SELECT distinct MGR_Code FROM Mas_Hospital_Branch where  (Sf_Code like  @MSf_code + ',' + '%' or Sf_code like '%' + ',' + @MSf_code + ',' + '%')  )" +
                          "select Hospital_Branch_ID,Hospital_Name,Hospital_Town from Mas_Hospital_Branch where Division_code =@div_code and Active_Flag=0 and  MGR_Code=@Mgr_code";
                }
                else
                {
                    str = " select Hospital_Branch_ID,Hospital_Name,Hospital_Town from Mas_Hospital_Branch where Division_code ='" + div_code + "' and Active_Flag=0 and  MGR_Code='"+ sf_code + "'";
                }
                da = new SqlDataAdapter(str, con);
                DataSet ds = new DataSet();
                da.Fill(ds);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    ddlHospital.DataTextField = "Hospital_Name";
                    ddlHospital.DataValueField = "Hospital_Branch_ID";
                    ddlHospital.DataSource = ds;
                    ddlHospital.DataBind();

                }
  
                ddlHospital.Items.Insert(0, new ListItem("--Select--", "0"));
            }
        }

    }
    private void GetPatientall()
    {
        using (SqlConnection con = new SqlConnection())
        {
            con.ConnectionString = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;

            using (SqlCommand com = new SqlCommand())
            {
                //string str = " select Sl_No,ID_No,Name_Of_Patient,Patient_Guardian_Name,Patient_Town,Patient_Mobile_No,Patient_Age ,Patient_Email_ID, " +
                //                                   " Patient_G_Mobile_No,Ref_Doc_ID,Ref_Doc_Name,Ref_Hospital_Name,Ref_Doc_Town,Ref_Doc_Mobile_No,Ref_Doc_Remarks,Ref_Doc_Add_Info,Gender,SF_Code from Trans_Patient_Registration where SF_Code='" + ddlFieldForce.SelectedValue + "' and Hospital_Branch_ID='" + ddlHospital.SelectedValue + "' ";

                string str = " select Sl_No,ID_No,Name_Of_Patient,Patient_Guardian_Name,Patient_Town,Patient_Mobile_No,Patient_Age ,Patient_Email_ID, " +
                                                   " Patient_G_Mobile_No,Ref_Doc_ID,Ref_Doc_Name,Ref_Hospital_Name,Ref_Doc_Town,Ref_Doc_Mobile_No,Ref_Doc_Remarks,Ref_Doc_Add_Info,Gender,SF_Code,Enterable_Manual_PID,Payment_Mode from Trans_Patient_Registration where SF_Code='" + ddlFieldForce.SelectedValue + "' and Hospital_Branch_ID='" + ddlHospital.SelectedValue + "' and Active_Flag = 0 ";
                da = new SqlDataAdapter(str, con);
                DataSet ds = new DataSet();
                da.Fill(ds);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    grdPatient.Visible = true;
                    grdPatient.DataSource = ds;
                    grdPatient.DataBind();
                }
                else
                {
                    grdPatient.DataSource = ds;
                    grdPatient.DataBind();
                }
            }
        }

    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        int iReturn = -1;


        

     



        bIsValid = true;
        ListedDR lst = new ListedDR();
        String Id = txtReg.Text.Trim();
   
        Name_Of_Patient = txtPatient.Text.Trim();
   
        Patient_Mobile_No = txtmob.Text.Trim();
  
        Enterable_Manual_PID = txtmpid.Text.Trim();
 
        Ref_Hospital_Name = txtRHos.Text.Trim();
  
        Ref_Doc_ID = ddlDoctor.SelectedValue.ToString();
       
        Ref_Doc_Name = ddlDoctor.SelectedItem.Text.Trim();
     
        Patient_Town = txttown.Text.Trim();
  
        Patient_Guardian_Name = txtgurd.Text.Trim();


     
        Ref_Doc_Mobile_No = txtDMob.Text.Trim();
     
        Patient_G_Mobile_No = txtGmob.Text.Trim();
     
        Patient_Age = txtage.Text.Trim();
      
        Patient_Email_ID = txtEmail.Text.Trim();

        
        Ref_Doc_Town = txtDtown.Text.Trim();

      
        Ref_Doc_Remarks = txtRemark.Text.Trim();

       
        Admission_date = txtadmDate.Text.Trim();
     
        Gender = rblGender.SelectedValue.ToString();
        Payment = rdoPayment.SelectedValue.ToString();


        iReturn = lst.Patient_RecordUpdate(Id, Ref_Doc_Mobile_No, Patient_Town, Name_Of_Patient, Ref_Doc_ID, Ref_Doc_Name, Ref_Hospital_Name,Patient_Mobile_No, Gender, Admission_date, Ref_Doc_Remarks, Ref_Doc_Town, Patient_Email_ID, Patient_Age, Patient_G_Mobile_No, Patient_Guardian_Name, Enterable_Manual_PID, Payment);

            if (iReturn > 0)
            {

            ClientScript.RegisterStartupScript(GetType(), "Message", "<script>alert('Patient Entry has been updated Successfully');window.location='Patient_Reg_Entry.aspx';</script>");


 
                 
                
            }
               

               
            
        

    }
 




 
  
    protected void grdPatient_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int iReturn = -1;

        if (e.CommandName == "Edit")
        {

            ddlFieldForce.Enabled = false;
            ddlHospital.Enabled = false;


            //int col_sno = Convert.ToInt16(e.CommandArgument);
            string col_sno = Convert.ToString(e.CommandArgument);
            //  grdPatient.EditIndex = col_sno;

            ListedDR lst = new ListedDR();
            dsPatient = lst.getPatientMode(col_sno);



            if (txtPatient.Text.Trim() != "Patient Name")
            {
                if (dsPatient != null)
                {
                    if (dsPatient.Tables[0].Rows.Count > 0)
                    {
                        txtReg.Text = dsPatient.Tables[0].Rows[0]["ID_No"].ToString();
                        txtPatient.Text = dsPatient.Tables[0].Rows[0]["Name_Of_Patient"].ToString();
                        txtmob.Text = dsPatient.Tables[0].Rows[0]["Patient_Mobile_No"].ToString();

                        txtmpid.Text = dsPatient.Tables[0].Rows[0]["Enterable_Manual_PID"].ToString();

                        txtRHos.Text = dsPatient.Tables[0].Rows[0]["Ref_Hospital_Name"].ToString();
                        ddlDoctor.SelectedValue = dsPatient.Tables[0].Rows[0]["Ref_Doc_ID"].ToString();
                        txttown.Text = dsPatient.Tables[0].Rows[0]["Patient_Town"].ToString();
                        txtgurd.Text = dsPatient.Tables[0].Rows[0]["Patient_Guardian_Name"].ToString();


                        txtDMob.Text = dsPatient.Tables[0].Rows[0]["Ref_Doc_Mobile_No"].ToString();
                        txtGmob.Text = dsPatient.Tables[0].Rows[0]["Patient_G_Mobile_No"].ToString();
                        txtage.Text = dsPatient.Tables[0].Rows[0]["Patient_Age"].ToString();
                        txtEmail.Text = dsPatient.Tables[0].Rows[0]["Patient_Email_ID"].ToString();

                        txtDtown.Text = dsPatient.Tables[0].Rows[0]["Ref_Doc_Town"].ToString();

                        txtRemark.Text = dsPatient.Tables[0].Rows[0]["Ref_Doc_Remarks"].ToString();

                        txtadmDate.Text = dsPatient.Tables[0].Rows[0]["Admission_date"].ToString();
                        //DateTime adate = Convert.ToDateTime(txtadmDate.Text);
                        //string addate = adate.Month.ToString() + "-" + adate.Day + "-" + adate.Year;



                        //txtadmDate.Text = DateTime.Now.ToShortDateString();

                        rblGender.SelectedValue = dsPatient.Tables[0].Rows[0]["Gender"].ToString();
                        rdoPayment.SelectedValue = dsPatient.Tables[0].Rows[0]["Payment_Mode"].ToString();





                        btnSubmit.Visible = false;
                        btnUpdate.Visible = true;
                        hidPatient_Id.Value = col_sno.ToString();
                        ViewState["hidPatient_Id"] = hidPatient_Id.Value;


                    }
                }
            }
        }

        else if (e.CommandName == "Deactivate")
        {


            string col_sno = Convert.ToString(e.CommandArgument);

            ListedDR lst = new ListedDR();
            iReturn = lst.Patient_Deactivate(col_sno);
            if (iReturn > 0)
            {
        

                ClientScript.RegisterStartupScript(GetType(), "Message", "<script>alert('Deactivated Successfully');window.location='Patient_Reg_Entry.aspx';</script>");

            }
           
        }

    }
    private void GetListeddr()
    {
        ListedDR lst = new ListedDR();
        DataSet dslst = new DataSet();
        dslst = lst.getListedDr_MR(ddlFieldForce.SelectedValue, div_code);
        if (dslst.Tables[0].Rows.Count > 0)
        {
            ddlDoctor.DataTextField = "ListedDr_Name";
            ddlDoctor.DataValueField = "ListedDrCode";
            ddlDoctor.DataSource = dslst;
            ddlDoctor.DataBind();

        }

    }

    protected void grdPatient_RowEditing(object sender, GridViewEditEventArgs e)
    {
    }

    protected void grdPatient_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
    }

    protected void grdPatient_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
    }



    //protected void txtPatient_TextChanged(object sender, EventArgs e)
    //{
    //    //calling method and ing Values  
    //    GetProductMasterDet(txtPatient.Text);
    //}  
    private void FillMRManagers()
    {
        SalesForce sf = new SalesForce();
        //ddlFFType.Visible = false;
        //ddlAlpha.Visible = false;
        DataSet dsmgrsf = new DataSet();
        SalesForce ds = new SalesForce();

        // Check if the manager has a team
        if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
        {
            dsSalesForce = sf.SalesForceList_New_GetMr(div_code, sf_code);
        }
        else if (Session["sf_type"].ToString() == "2")
        {
            dsSalesForce = sf.Get_Mr_Pat(sf_code);

        }
        else if (Session["sf_type"].ToString() == "1")
        {
            dsSalesForce = sf.Get_Mr_Patient(sf_code);

        }

        if (dsSalesForce.Tables[0].Rows.Count > 0)
        {


            ddlFieldForce.DataTextField = "sf_name";
            ddlFieldForce.DataValueField = "sf_code";
            ddlFieldForce.DataSource = dsSalesForce;
            ddlFieldForce.DataBind();
            ddlFieldForce.Items.Insert(0, new ListItem("--Select--", ""));

        }
        // FillColor();


    }
    //protected void btnGo_Click(object sender, EventArgs e)
    //{
    //    pnlpat.Enabled = true;
    //    GetListeddr();
    //    GetPatientall();
    //    Clear();
    //    txtadmDate.Text = DateTime.Now.ToShortDateString();
    //    SlnoGen();

    //}
    private void SlnoGen()
    {
        SqlConnection con1 = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
        con1.Open();
        string ChkHead = "SELECT  max(Cast(SubString(ID_No,3, LEN(ID_No)) as int))+1 ID_No FROM Trans_Patient_Master where ID_No like 'ID%'";
        SqlCommand cmd1;
        cmd1 = new SqlCommand(ChkHead, con1);
        SqlDataAdapter da1 = new SqlDataAdapter(cmd1);
        DataSet dsid = new DataSet();
        da1.Fill(dsid);
        int id = Convert.ToInt32(dsid.Tables[0].Rows[0]["ID_No"].ToString());
        txtReg.Text = "ID" + Convert.ToString(id);
        txtReg.Enabled = false;
    }
    private void Clear()
    {
        txtPatient.Text = "";
        txtEmail.Text = "";      
        txtage.Text = "";
        txtDMob.Text = "";
        txtDtown.Text = "";
        txtGmob.Text = "";
        txtgurd.Text = "";
        txtmob.Text = "";
        txtmpid.Text = "";
        txtadmDate.Text = DateTime.Now.ToShortDateString();
        txtRemark.Text = "";
        txtRHos.Text = "";
        txttown.Text = "";
        ddlDoctor.SelectedIndex = -1;
        rblGender.SelectedIndex = -1;

        btnSubmit.Visible = true;
        btnUpdate.Visible = false;
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string EntryMode = string.Empty;
        string mgr_code =string.Empty;
        string mgr_name =string.Empty;
        string mode = hdnmode.Value;
        if (Request.Browser.IsMobileDevice)
        {
            EntryMode = "Mobile";
        }
        else
        {
            EntryMode = "Desktop";
        }
        using (SqlConnection connection = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString))
        {

            connection.Open();
            SqlCommand command = connection.CreateCommand();
            SqlTransaction transaction;

            transaction = connection.BeginTransaction();

            command.Connection = connection;

            command.Transaction = transaction;

            SqlConnection con1 = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
            con1.Open();
            string ChkHead = "SELECT isnull(max(Sl_No)+1,'1') Sl_No from Trans_Patient_Registration";
            SqlCommand cmd1;
            cmd1 = new SqlCommand(ChkHead, con1);
          
            SqlDataAdapter da1 = new SqlDataAdapter(cmd1);
            DataSet dsid = new DataSet();
            da1.Fill(dsid);
            int id = Convert.ToInt32(dsid.Tables[0].Rows[0]["Sl_No"].ToString());


            string ChkHead2 = "SELECT isnull(max(Patient_ID)+1,'1') Patient_ID from Trans_Patient_Master";
            SqlCommand cmd2;
            cmd2 = new SqlCommand(ChkHead2, con1);
          
            SqlDataAdapter da2 = new SqlDataAdapter(cmd2);
            DataSet dsid2 = new DataSet();
            da2.Fill(dsid2);
            int Patient_ID = Convert.ToInt32(dsid2.Tables[0].Rows[0]["Patient_ID"].ToString());

            string ChkHead3 = "SELECT Patient_ID,ID_No from Trans_Patient_Master where Name_Of_Patient ='" + txtPatient.Text.Trim() + "' and ID_No='" + txtReg.Text.Trim() + "'";
            SqlCommand cmd3;
            cmd3 = new SqlCommand(ChkHead3, con1);

            SqlDataAdapter da3 = new SqlDataAdapter(cmd3);
            DataSet dspat = new DataSet();
            da3.Fill(dspat);

            con1.Close();

            SalesForce sf = new SalesForce();
            DataSet dsSal =new DataSet();
            dsSal = sf.Mgr_det(ddlFieldForce.SelectedValue);
            if (dsSal.Tables[0].Rows.Count > 0)
            {
           
            mgr_code = dsSal.Tables[0].Rows[0]["mgr_code"].ToString();
            mgr_name = dsSal.Tables[0].Rows[0]["mgr_name"].ToString();
         
            }
            try
            {

                DateTime adate = Convert.ToDateTime(txtadmDate.Text);
                string addate = adate.Month.ToString() + "-" + adate.Day + "-" + adate.Year;

                if (dspat.Tables[0].Rows.Count > 0)
                {
                  

                    command.CommandText = " UPDATE Trans_Patient_Master SET Patient_Town = '" + txttown.Text.Trim() + "',Patient_Mobile_No = '" + txtmob.Text.Trim() + "' " +
                                         " Patient_Age = '" + txtage.Text.Trim() + "',Patient_Guardian_Name = '" + txtgurd.Text.Trim() + "',Patient_Email_ID = '" + txtEmail.Text.Trim() + "' " +
                                       " Patient_G_Mobile_No='" + txtGmob.Text.Trim() + "' where Name_Of_Patient ='" + txtPatient.Text.Trim() + "' and ID_No='" + txtReg.Text.Trim() + "' and Enterable_Manual_PID = '" + txtmpid.Text.Trim() + "'";

                    command.CommandText = " INSERT INTO Trans_Patient_Registration(Sl_No,Hospital_Branch_ID,Hospital_Name,Mode_Patient, " +
                                       " Name_Of_Patient,ID_No,Patient_Town,Patient_Mobile_No,Patient_Age,Patient_Guardian_Name," +
                                       " Patient_Email_ID,Patient_G_Mobile_No,Ref_Doc_ID,Ref_Doc_Name,Ref_Hospital_Name,Ref_Doc_Town, " +
                                       " Ref_Doc_Mobile_No,Ref_Doc_Remarks,Ref_Doc_Add_Info,Division_Code,Created_Date,Entry_Mode,Active_Flag," +
                                       " SF_Code,SF_Name_HQ_Desig,Patient_ID,SF_Mgr_Code,SF_MGR_Name,Admission_date,Enterable_Manual_PID,Payment_Mode ) VALUES " +
                                       " (" + id + ", '" + ddlHospital.SelectedValue + "', '" + ddlHospital.SelectedItem.Text.Trim() + "'," +
                                       " '','" + txtPatient.Text.Trim() + "','" + dspat.Tables[0].Rows[0]["ID_No"].ToString() + "','" + txttown.Text + "','" + txtmob.Text + "','" + txtage.Text + "'," +
                                       " '" + txtgurd.Text.Trim() + "', '" + txtEmail.Text + "', '" + txtGmob.Text.Trim() + "'," + ddlDoctor.SelectedValue + ",'" + ddlDoctor.SelectedItem.Text.Trim() + "', " +
                                       " '" + txtRHos.Text.Trim() + "','" + txtDtown.Text.Trim() + "','" + txtDMob.Text.Trim() + "','" + txtRemark.Text.Trim() + "', " +
                                       " '','" + div_code + "',getdate(),'" + EntryMode + "',0,'" + ddlFieldForce.SelectedValue + "','" + ddlFieldForce.SelectedItem.Text.Trim() + "'," +
                                       " '" + dspat.Tables[0].Rows[0]["Patient_ID"].ToString() + "','" + mgr_code + "','" + mgr_name + "','" + addate + "','" + txtmpid.Text + "','"+ rdoPayment.SelectedItem.Text.Trim() + "' )";

                    command.ExecuteNonQuery();

                }
                else
                {

                  

                    command.CommandText = " INSERT INTO Trans_Patient_Master(Patient_ID,Mode_Patient,Name_Of_Patient,ID_No, " +
                                          " Patient_Town,Patient_Mobile_No,Patient_Age,Patient_Guardian_Name, " +
                                          " Patient_Email_ID,Patient_G_Mobile_No,Gender,Enterable_Manual_PID) " +
                                          " VALUES('" + Patient_ID + "','','" + txtPatient.Text.Trim() + "','" + txtReg.Text.Trim() + "', " +
                                          " '" + txttown.Text.Trim() + "','" + txtmob.Text + "','" + txtage.Text + "'," +
                                          " '" + txtgurd.Text.Trim() + "', '" + txtEmail.Text + "', '" + txtGmob.Text.Trim() + "','" + rblGender.SelectedItem.Text.Trim() + "','" + txtmpid.Text + "')";

                    command.ExecuteNonQuery();


                    command.CommandText = " INSERT INTO Trans_Patient_Registration(Sl_No,Hospital_Branch_ID,Hospital_Name,Mode_Patient, " +
                                          " Name_Of_Patient,ID_No,Patient_Town,Patient_Mobile_No,Patient_Age,Patient_Guardian_Name," +
                                          " Patient_Email_ID,Patient_G_Mobile_No,Ref_Doc_ID,Ref_Doc_Name,Ref_Hospital_Name,Ref_Doc_Town, " +
                                          " Ref_Doc_Mobile_No,Ref_Doc_Remarks,Ref_Doc_Add_Info,Division_Code,Created_Date,Entry_Mode,Active_Flag," +
                                          " SF_Code,SF_Name_HQ_Desig,Patient_ID,SF_Mgr_Code,SF_MGR_Name,Admission_date,Gender,Enterable_Manual_PID,Payment_Mode) VALUES " +
                                          " (" + id + ", '" + ddlHospital.SelectedValue + "', '" + ddlHospital.SelectedItem.Text.Trim() + "'," +
                                          " '','" + txtPatient.Text.Trim() + "','" + txtReg.Text + "','" + txttown.Text + "','" + txtmob.Text + "','" + txtage.Text + "'," +
                                          " '" + txtgurd.Text.Trim() + "', '" + txtEmail.Text + "', '" + txtGmob.Text.Trim() + "'," + ddlDoctor.SelectedValue + ",'" + ddlDoctor.SelectedItem.Text.Trim() + "', " +
                                          " '" + txtRHos.Text.Trim() + "','" + txtDtown.Text.Trim() + "','" + txtDMob.Text.Trim() + "','" + txtRemark.Text.Trim() + "', " +
                                          " '','" + div_code + "',getdate(),'" + EntryMode + "',0,'" + ddlFieldForce.SelectedValue + "','" + ddlFieldForce.SelectedItem.Text.Trim() + "'," +
                                          " '" + Patient_ID + "','" + mgr_code + "','" + mgr_name + "','" + addate + "','" + rblGender.SelectedItem.Text.Trim() + "','" + txtmpid.Text + "','"+ rdoPayment.SelectedItem.Text.Trim() + "' )";

                    command.ExecuteNonQuery();
                }

                if (mode.Trim() == "App")
                {
                    command.CommandText = " update Trans_Patient_Reg_Temp set Active_Flag=1 where Name_Of_Patient ='" + txtPatient.Text.Trim() + "' and Patient_Mobile_No='" + txtmob.Text.Trim() + "' and SF_Code='" + ssf_Code + "' and Hospital_Branch_ID='" + sHos + "'";
                    command.ExecuteNonQuery();
                }

                transaction.Commit();
                connection.Close();

                ClientScript.RegisterStartupScript(GetType(), "Message", "<script>alert('Submitted Successfully');window.location='Patient_Reg_Entry.aspx';</script>");


            }

            catch (Exception ex)
            {

                Console.WriteLine("Commit Exception Type: {0}", ex.GetType());

                Console.WriteLine("Message: {0}", ex.Message);


                // Attempt to roll back the transaction.
                try
                {

                    transaction.Rollback();

                }

                catch (Exception ex2)
                {

                    // This catch block will handle any errors that may have occurred
                    // on the server that would cause the rollback to fail, such as
                    // a closed connection.
                    Console.WriteLine("Rollback Exception Type: {0}", ex2.GetType());

                    Console.WriteLine("  Message: {0}", ex2.Message);

                }
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Error Exists!');window.location='Patient_Reg_Entry.aspx';</script>");

            }
        }
    }
    protected void btnClear_Click(object sender, EventArgs e)
    {
        Clear();
    }
    protected void btnBack_Click(object sender, EventArgs e)
    {

        //  Response.Redirect("~/BasicMaster.aspx");
        if (Session["sf_type"].ToString() == "" || Session["sf_type"].ToString() == "3")
        {
            Server.Transfer("~/BasicMaster.aspx");
        }
        else if (Session["sf_type"].ToString() == "2") // MGR Login
        {
            Server.Transfer("~/MGR_Home.aspx");
        }
        else if (Session["sf_type"].ToString() == "1")
        {
            Server.Transfer("~/Default_MR.aspx");

        }
    }
    protected void OnPageIndexChanging(object sender, GridViewPageEventArgs e)
    {
       
        grdPatient.PageIndex = e.NewPageIndex;
        this.GetPatientall();
    }


    protected void ddlFieldForce_SelectedIndexChanged(object sender, EventArgs e)
    {
        pnlpat.Enabled = true;
        GetListeddr();
        GetPatientall();
        Clear();
       txtadmDate.Text = DateTime.Now.ToShortDateString();
        SlnoGen();
    }

   
}