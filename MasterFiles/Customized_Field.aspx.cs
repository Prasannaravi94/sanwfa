using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Web.Services;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.Configuration;
using Bus_EReport;
using System.Drawing.Imaging;
using System.Collections.Specialized;

public partial class MasterFiles_Customized_Field : System.Web.UI.Page
{

    //string div_code = string.Empty;
    #region "Declaration"
    DataSet dsStockist = null;
    DataSet dsTerritory = null;
    string divcode = string.Empty;
    string stockist_code = string.Empty;
    string stockist_name = string.Empty;
    string stockist_Address = string.Empty;
    string stockist_ContactPerson = string.Empty;
    string stockist_Designation = string.Empty;
    string stockist_mobileno = string.Empty;
    string Territory = string.Empty;
    string State = string.Empty;
    string sf_code = string.Empty;
    string sCmd = string.Empty;
    string sChkSalesforce = string.Empty;
    string div_code = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    string S_Name = string.Empty;
    string c_type = string.Empty;
    string code = string.Empty;
    string name = string.Empty;
    SqlConnection con;
    DataSet ds;
    SqlDataAdapter da;
    SqlCommand cmd;

    string val = string.Empty;

    int time;

    string[] statecd;
    string state_cd = string.Empty;
    string sState = string.Empty;
    string state_code = string.Empty;

    #endregion


    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        //ddltab1.Visible = false;
        if (!Page.IsPostBack)
        {
            Session["Char"] = "All";

            FillGroup();
            //btnNew.Focus();
            menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;

            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);


            for (int index = 1; index <= 50; index++)
            {
                ddlorder.Items.Add(index.ToString());
            }
            ddlorder.Items.Insert(0, "---Select---");

            //GetChemistsCategory();
            //GetControlList();

        }
        GVFill();
        //string s = ddlctrl.Value;

    }

    public void GVFill()
    {
        string constr = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
        using (SqlConnection sqlcon = new SqlConnection(constr))
        {

            //string mode = Request.Form["ddlmode"];
            //if (mode == "1")
            //{



            sqlcon.Open();
            //SqlDataAdapter sqlda = new SqlDataAdapter("select Doc_Cat_Name as category, count(*) as FieldCount,'Customers' as Mode,a.Cat_code from  dynamic_customer_fixation a join mas_doctor_category b on a.Activity_SlNo=b.Doc_Cat_Code where a.Division_Code='" + div_code + "' group by Doc_Cat_Name  ,a.Cat_code union select Chem_Cat_Name as category, count(*) as FieldCount,'Chemists' as Mode,a.Cat_code from dynamic_customer_fixation a join mas_chemist_category c on a.Activity_SlNo=c.Cat_Code   where a.Division_Code='" + div_code + "' group by Chem_Cat_Name ,a.Cat_code ", sqlcon);

            SqlDataAdapter sqlda = new SqlDataAdapter("select Cat_code, Cat_Name, Count(Cat_Name) as FieldCount, case when Type='CU' then 'Customers' when Type='CH' then 'Chemists' 	 else 'Hospitals' end as Mode from dynamic_customer_fixation where Division_Code='" + div_code + "' group by Cat_Name,Type,Cat_code order by Cat_Name", sqlcon);
            DataTable dtbl = new DataTable();
            sqlda.Fill(dtbl);
            gvcustom.DataSource = dtbl;
            gvcustom.DataBind();
            //}
            //else if (mode == "2")
            //{ 
            //    sqlcon.Open();
            //    SqlDataAdapter sqlda = new SqlDataAdapter("select *,b.Chem_Cat_Name as Category  from Dynamic_Customer_Fixation a join mas_chemist_category b on a.Activity_SlNo=b.Cat_Code where a.Division_Code='" + div_code + "'", sqlcon);
            //    DataTable dtbl = new DataTable();
            //    sqlda.Fill(dtbl);
            //    gvcustom.DataSource = dtbl;
            //    gvcustom.DataBind();
            //}
        }

    }

    protected void lnkSelect_click(object sender, EventArgs e)
    {
        int id = Convert.ToInt32((sender as LinkButton).CommandArgument);
    }

    private void FillGroup()
    {
        con = new SqlConnection(WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
        // cmd = new SqlCommand("select distinct Field_Name from dynamic_customer_fixation where control_id='14' and Division_Code='" + div_code + "'  ", con);

        cmd = new SqlCommand("select * from (SELECT Field_Name,sl_no,  ROW_NUMBER() OVER(Partition by Field_Name ORDER BY Field_Name)AS Row_Number  FROM dynamic_customer_fixation  where control_id='14' and Division_Code='" + div_code + "') as dd where Row_Number=1   ", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            ddlGroup.DataSource = ds;
            ddlGroup.DataValueField = ds.Tables[0].Columns["sl_no"].ColumnName;
            ddlGroup.DataTextField = ds.Tables[0].Columns["Field_Name"].ColumnName;
            ddlGroup.DataBind();
            ListItem li = new ListItem();
            li.Text = "--NIL--";
            li.Value = "0";
            ddlGroup.Items.Insert(0, li);


        }
    }

    [WebMethod]
    public static List<ListItem> GetDoctorsCategory()
    {
        List<ListItem> customers = new List<ListItem>();
        string div_code = HttpContext.Current.Session["div_code"].ToString();
        try
        {

            //string query = "select distinct t.Doc_Cat_Code,t.Doc_Cat_Name from Mas_Doctor_Category t join mas_listeddr m on m.Division_Code=t.Division_Code order by Doc_Cat_Code, Doc_Cat_Name    ";
            //string query = "select distinct t.Doc_Cat_Code,t.Doc_Cat_Name from Mas_Doctor_Category t join mas_listeddr m on m.Division_Code=t.Division_Code where t.Division_Code='" + id + "' order by Doc_Cat_Code, Doc_Cat_Name";
            //string query = "select distinct t.Doc_Cat_Code,t.Doc_Cat_Name from Mas_Doctor_Category t join mas_listeddr m on m.Division_Code=t.Division_Code where t.Division_Code='" + div_code + "' order by Doc_Cat_Code, Doc_Cat_Name";
            //string query = "select Doc_Cat_Code,Doc_Cat_Name from Mas_Doctor_Category where division_code='" + div_code + "'";


            string query = "select '' as Doc_Cat_Code,'All' as Doc_Cat_Name from Mas_Doctor_Category union select Doc_Cat_Code,Doc_Cat_Name from Mas_Doctor_Category where division_code='" + div_code + "'";
            string constr = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
            using (SqlConnection con = new SqlConnection(constr))
            {
                using (SqlCommand cmd = new SqlCommand(query))
                {
                    cmd.CommandType = CommandType.Text;
                    cmd.Connection = con;
                    con.Open();
                    using (SqlDataReader sdr = cmd.ExecuteReader())
                    {
                        while (sdr.Read())
                        {
                            customers.Add(new ListItem
                            {
                                Value = sdr["Doc_Cat_Code"].ToString(),
                                Text = sdr["Doc_Cat_Name"].ToString()
                            });
                        }
                    }
                    con.Close();
                }
            }
        }
        catch (Exception e)
        {
        }
        return customers;

    }

    public void getselectType()
    {
        string s = Request.Form["ddlctrl"];
        int val = Convert.ToInt32(s);
        if ((val == 8) || (val == 9))
        {
        }
        else
        {
            GetTableCategory();
        }
    }




    [WebMethod]
    public static List<ListItem> GetTableCategory()
    {
        List<ListItem> customers = new List<ListItem>();
        string div_code = HttpContext.Current.Session["div_code"].ToString();

        try
        {

            string query = "select Sl_No,Name_Table from mas_customized_table_name_cus where division_code='" + div_code + "'";
            string constr = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
            using (SqlConnection con = new SqlConnection(constr))
            {
                using (SqlCommand cmd = new SqlCommand(query))
                {
                    cmd.CommandType = CommandType.Text;
                    cmd.Connection = con;
                    con.Open();
                    using (SqlDataReader sdr = cmd.ExecuteReader())
                    {
                        while (sdr.Read())
                        {
                            customers.Add(new ListItem
                            {
                                Value = sdr["Sl_No"].ToString(),
                                Text = sdr["Name_Table"].ToString()
                            });
                        }
                    }
                    con.Close();
                }
            }
        }
        catch (Exception e)
        {
        }
        return customers;

    }

    [WebMethod]
    public static List<ListItem> GetChemistsCategory()
    {

        List<ListItem> Chemist = new List<ListItem>();
        string div_code = HttpContext.Current.Session["div_code"].ToString();
        try
        {
            //string query = "select Cat_Code,Chem_Cat_Name from mas_chemist_category where division_code='" + div_code + "'";


            string query = "select '' as Cat_Code,'All' as Chem_Cat_Name from mas_chemist_category union select Cat_Code,Chem_Cat_Name from mas_chemist_category where division_code='" + div_code + "'";
            string constr = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
            using (SqlConnection con = new SqlConnection(constr))
            {
                using (SqlCommand cmd = new SqlCommand(query))
                {
                    cmd.CommandType = CommandType.Text;
                    cmd.Connection = con;
                    con.Open();
                    using (SqlDataReader sdr = cmd.ExecuteReader())
                    {
                        while (sdr.Read())
                        {
                            Chemist.Add(new ListItem
                            {
                                Value = sdr["Cat_Code"].ToString(),
                                Text = sdr["Chem_Cat_Name"].ToString()
                            });
                        }
                    }
                    con.Close();
                }
            }
        }
        catch (Exception e)
        {
        }
        return Chemist;
    }




    [WebMethod]
    public static List<ListItem> GetHospitalCategory()
    {

        List<ListItem> Chemist = new List<ListItem>();
        string div_code = HttpContext.Current.Session["div_code"].ToString();
        try
        {
            //string query = "select Doc_ClsCode,Doc_ClsName from Mas_Doc_Class d where division_code='" + div_code + "' and charindex(','+cast('H' as varchar)+',',','+ d.Type) >0";


            string query = "select '' as Doc_ClsCode,'All' as Doc_ClsName from Mas_Doc_Class union select Doc_ClsCode,Doc_ClsName from Mas_Doc_Class d where division_code='" + div_code + "' and charindex(','+cast('H' as varchar)+',',','+ d.Type) >0";
            string constr = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
            using (SqlConnection con = new SqlConnection(constr))
            {
                using (SqlCommand cmd = new SqlCommand(query))
                {
                    cmd.CommandType = CommandType.Text;
                    cmd.Connection = con;
                    con.Open();
                    using (SqlDataReader sdr = cmd.ExecuteReader())
                    {
                        while (sdr.Read())
                        {
                            Chemist.Add(new ListItem
                            {
                                Value = sdr["Doc_ClsCode"].ToString(),
                                Text = sdr["Doc_ClsName"].ToString()
                            });
                        }
                    }
                    con.Close();
                }
            }
        }
        catch (Exception e)
        {
        }
        return Chemist;
    }




    [WebMethod]
    public static List<ListItem> GetControlList()
    {

        List<ListItem> result = new List<ListItem>();
        try
        {
            string query = "select Control_Id,Control_Name from mas_control order by Control_Id,Control_Name";

            string constr = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
            using (SqlConnection con = new SqlConnection(constr))
            {
                using (SqlCommand cmd = new SqlCommand(query))
                {
                    cmd.CommandType = CommandType.Text;
                    cmd.Connection = con;
                    con.Open();
                    using (SqlDataReader sdr = cmd.ExecuteReader())
                    {
                        while (sdr.Read())
                        {
                            result.Add(new ListItem
                            {
                                Value = sdr["Control_Id"].ToString(),
                                Text = sdr["Control_Name"].ToString()
                            });
                        }
                    }
                    con.Close();
                }
            }
        }
        catch (Exception e)
        {
        }
        return result;
    }


    protected void btnGo_Click(object sender, EventArgs e)
    {



        int iRet = -1;
        string type = string.Empty;
        string categorycode = string.Empty;

        string mode = Request.Form["ddlmode"];
        string b = ddlctrl.ID;
        string cname = ddlctrl.Value;
        string cat_id = Request.Form["ddlSF"];
        string firstname = HttpContext.Current.Request["ddlctrl"];

        string mode_val = ddlmode.SelectedItem.Text;
        string category_val = ddlSF.SelectedItem.Text;
        string categoryId_val = ddlSF.SelectedItem.Value;

        string Cont_Id = Request.Form["ddlctrl"];
        string Ctrl_val = ddlctrl.Name;
        string para = string.Empty;
        string table = Request.Form["ddltable"];
        string tab = Request.Form["ddltab"];
        string tab1 = ddltab1.Items[ddltab1.SelectedIndex].Text;
        string tab2 = ddltab1.SelectedItem.Text;
        string tab3 = ddltab1.SelectedValue;
        string doll = Request.Form["ddldoll"];
        string name_field = txtnamefield.Text.Trim();
        string order = Request.Form["ddlorder"];
        string man = rdoman.SelectedValue;
        string parameter = txtrow.Text;
        string ctab = Request.Form["ddltab1"];
        AdminSetup adm = new AdminSetup();

        if (Cont_Id == "0")
        {
            para = "0";
        }
        else if (Cont_Id == "1" || Cont_Id == "2" || Cont_Id == "3")
        {
            para = txtMax.Text;

        }
        else if (Cont_Id == "4" || Cont_Id == "5")
        {
            para = "C";
        }
        else if (Cont_Id == "6" || Cont_Id == "7")
        {
            para = "H:M";
        }
        else if (Cont_Id == "8" || Cont_Id == "9")
        {
            if (table == "1")
            {
                para = "Mas_Product_Brand";
                code = "Product_Brd_Code";
                name = "Product_Brd_Name";
            }
            else if (table == "2")
            {
                para = "Mas_Product_Detail";
                code = "Product_Detail_Code";
                name = "Product_Detail_Name";
            }
            else if (table == "3")
            {
                para = "Mas_ListedDr";
                code = "ListedDrCode";
                name = "ListedDr_Name";
            }
            else if (table == "4")
            {
                para = "Mas_Chemists";
                code = "Chemists_Code";
                name = "Chemists_Name";
            }
            else if (table == "5")
            {
                para = "Mas_Stockist";
                code = "Stockist_Code";
                name = "Stockist_Name";
            }
            else if (table == "6")
            {
                para = "Mas_Gift";
                code = "Gift_Code";
                name = "Gift_Name";
            }
            else if (table == "7")
            {
                para = "mas_subdivision";
                code = "subdivision_code";
                name = "subdivision_name";
            }
            else if (table == "8")
            {
                para = "Mas_Doc_SubCategory";
                code = "Doc_SubCatCode";
                name = "Doc_SubCatName";
            }
            else if (table == "9")
            {
                para = "Mas_Hospital";
                code = "Hospital_Code";
                name = "Hospital_Name";
            }
        }
        else if (Cont_Id == "10")
        {
            para = "Browse";
        }
        else if (Cont_Id == "11")
        {
            para = doll;
        }
        else if (Cont_Id == "12" || Cont_Id == "13")
        {

            SqlConnection sqlconn = new SqlConnection(ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);

            SqlCommand cmd__ = new SqlCommand("select  Name_Table from mas_customized_table_name_cus  where Division_Code='" + div_code + "' and sl_no='" + ctab + "'", sqlconn);
            SqlDataAdapter da_ = new SqlDataAdapter(cmd__);
            DataTable dt_ = new DataTable();
            da_.Fill(dt_);
            string table_val = dt_.Rows[0][0].ToString();

            para = table_val;

            code = "Mas_Sl_No";
            name = "Customized_Name";
        }

        else if (Cont_Id == "14")
        {
            para = parameter;

        }
        string con = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
        SqlConnection sqlcon = new SqlConnection(con);

        SqlCommand cmd = new SqlCommand("select Control_Name from mas_control where Control_Id= '" + Cont_Id + "'  ", sqlcon);
        SqlDataAdapter dadapter = new SqlDataAdapter(cmd);
        DataTable dtable = new DataTable();
        dadapter.Fill(dtable);
        string ctrlname = dtable.Rows[0][0].ToString();

        if (mode == "1")
        {
            c_type = "CU";

            if (cat_id != "0")
            {

                SqlCommand cmd_cat_value = new SqlCommand("select Doc_Cat_Name from mas_doctor_category where Doc_Cat_Code= '" + cat_id + "' and Division_Code='" + div_code + "' ", sqlcon);
                SqlDataAdapter da = new SqlDataAdapter(cmd_cat_value);
                DataTable dt = new DataTable();
                da.Fill(dt);
                string main_cat = dt.Rows[0][0].ToString();


                SqlCommand cmd_count = new SqlCommand("select count(cat_name) as countval  from dynamic_customer_fixation where Cat_code='" + cat_id + "'  and Division_Code='" + div_code + "' ", sqlcon);
                SqlDataAdapter da_count = new SqlDataAdapter(cmd_count);
                DataTable dt_count = new DataTable();
                da_count.Fill(dt_count);
                string dup_val = dt_count.Rows[0][0].ToString();


                if (dup_val == "0")
                {

                    string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                     "VALUES ('" + c_type + "','1','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "', '0')";
                    SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                    sqlcon.Open();
                    sqlcomm.ExecuteNonQuery();
                    sqlcon.Close();

                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
                }

                else
                {

                    if (Cont_Id == "14")
                    {

                        int org_val = Convert.ToInt32(dup_val);
                        org_val++;
                        string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                         "VALUES ('" + c_type + "','" + org_val + "','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','0')";
                        SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                        sqlcon.Open();
                        sqlcomm.ExecuteNonQuery();
                        sqlcon.Close();

                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
                    }

                    else
                    {
                        int org_val = Convert.ToInt32(dup_val);
                        org_val++;
                        string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                         "VALUES ('" + c_type + "','" + org_val + "','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','" + ddlGroup.SelectedItem.Value + "')";
                        SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                        sqlcon.Open();
                        sqlcomm.ExecuteNonQuery();
                        sqlcon.Close();

                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
                    }
                }
            }
            else
            {

                SqlCommand cmdall = new SqlCommand("select Doc_Cat_Code,Doc_Cat_Name from Mas_Doctor_Category where division_code='" + div_code + "'", sqlcon);
                SqlDataAdapter daall = new SqlDataAdapter(cmdall);
                DataTable dtall = new DataTable();
                daall.Fill(dtall);

                foreach (DataRow rows in dtall.Rows)
                {

                    categorycode = rows["Doc_Cat_Code"].ToString();

                    SqlCommand cmd_cat_value = new SqlCommand("select Doc_Cat_Name from mas_doctor_category where Doc_Cat_Code= '" + categorycode + "' and Division_Code='" + div_code + "' ", sqlcon);
                    SqlDataAdapter da = new SqlDataAdapter(cmd_cat_value);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    string main_cat = dt.Rows[0][0].ToString();


                    SqlCommand cmd_count = new SqlCommand("select count(cat_name) as countval  from dynamic_customer_fixation where Cat_code='" + categorycode + "'  and Division_Code='" + div_code + "' ", sqlcon);
                    SqlDataAdapter da_count = new SqlDataAdapter(cmd_count);
                    DataTable dt_count = new DataTable();
                    da_count.Fill(dt_count);
                    string dup_val = dt_count.Rows[0][0].ToString();


                    if (dup_val == "0")
                    {

                        string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                         "VALUES ('" + c_type + "','1','" + categorycode + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','0')";
                        SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                        sqlcon.Open();
                        sqlcomm.ExecuteNonQuery();
                        sqlcon.Close();

                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
                    }

                    else
                    {
                        if (Cont_Id == "14")
                        {

                            int org_val = Convert.ToInt32(dup_val);
                            org_val++;
                            string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                             "VALUES ('" + c_type + "','" + org_val + "','" + categorycode + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','0')";
                            SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                            sqlcon.Open();
                            sqlcomm.ExecuteNonQuery();
                            sqlcon.Close();

                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
                        }
                        else
                        {
                            int org_val = Convert.ToInt32(dup_val);
                            org_val++;
                            string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                             "VALUES ('" + c_type + "','" + org_val + "','" + categorycode + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','" + ddlGroup.SelectedItem.Value + "')";
                            SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                            sqlcon.Open();
                            sqlcomm.ExecuteNonQuery();
                            sqlcon.Close();

                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");

                        }
                    }

                }
            }
        }
        else if (mode == "2")
        {
            c_type = "CH";

            if (cat_id != "0")
            {

                SqlCommand cmd_cat_value = new SqlCommand("select Chem_Cat_Name from mas_chemist_category where Cat_Code= '" + cat_id + "'  ", sqlcon);
                SqlDataAdapter da = new SqlDataAdapter(cmd_cat_value);
                DataTable dt = new DataTable();
                da.Fill(dt);
                string main_cat = dt.Rows[0][0].ToString();



                SqlCommand cmd_count = new SqlCommand("select count(cat_name) as countval  from dynamic_customer_fixation where Cat_code='" + cat_id + "'  and Division_Code='" + div_code + "' ", sqlcon);
                SqlDataAdapter da_count = new SqlDataAdapter(cmd_count);
                DataTable dt_count = new DataTable();
                da_count.Fill(dt_count);
                string dup_val = dt_count.Rows[0][0].ToString();
                if (dup_val == "0")
                {

                    string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                     "VALUES ('" + c_type + "','1','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','0')";
                    SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                    sqlcon.Open();
                    sqlcomm.ExecuteNonQuery();
                    sqlcon.Close();

                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
                }

                else
                {
                    if (Cont_Id == "14")
                    {
                        int org_val = Convert.ToInt32(dup_val);
                        org_val++;
                        string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                         "VALUES ('" + c_type + "','" + org_val + "','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','0')";
                        SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                        sqlcon.Open();
                        sqlcomm.ExecuteNonQuery();
                        sqlcon.Close();

                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
                    }
                    else
                    {
                        int org_val = Convert.ToInt32(dup_val);
                        org_val++;
                        string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                         "VALUES ('" + c_type + "','" + org_val + "','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','" + ddlGroup.SelectedItem.Value + "')";
                        SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                        sqlcon.Open();
                        sqlcomm.ExecuteNonQuery();
                        sqlcon.Close();

                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");


                    }
                }
            }

            else
            {

                //do for all option

                SqlCommand cmdall = new SqlCommand("select Cat_Code,Chem_Cat_Name from mas_chemist_category where division_code='" + div_code + "'", sqlcon);
                SqlDataAdapter daall = new SqlDataAdapter(cmdall);
                DataTable dtall = new DataTable();
                daall.Fill(dtall);

                foreach (DataRow rows in dtall.Rows)
                {

                    categorycode = rows["Cat_Code"].ToString();


                    //start
                    SqlCommand cmd_cat_value = new SqlCommand("select Chem_Cat_Name from mas_chemist_category where Cat_Code= '" + categorycode + "'  ", sqlcon);
                    SqlDataAdapter da = new SqlDataAdapter(cmd_cat_value);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    string main_cat = dt.Rows[0][0].ToString();



                    SqlCommand cmd_count = new SqlCommand("select count(cat_name) as countval  from dynamic_customer_fixation where Cat_code='" + categorycode + "'  and Division_Code='" + div_code + "' ", sqlcon);
                    SqlDataAdapter da_count = new SqlDataAdapter(cmd_count);
                    DataTable dt_count = new DataTable();
                    da_count.Fill(dt_count);
                    string dup_val = dt_count.Rows[0][0].ToString();
                    if (dup_val == "0")
                    {

                        string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                         "VALUES ('" + c_type + "','1','" + categorycode + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','" + ddlGroup.SelectedItem.Value + "')";
                        SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                        sqlcon.Open();
                        sqlcomm.ExecuteNonQuery();
                        sqlcon.Close();

                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
                    }

                    else
                    {

                        if (Cont_Id == "14")
                        {
                            int org_val = Convert.ToInt32(dup_val);
                            org_val++;
                            string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                             "VALUES ('" + c_type + "','" + org_val + "','" + categorycode + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','0')";
                            SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                            sqlcon.Open();
                            sqlcomm.ExecuteNonQuery();
                            sqlcon.Close();

                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");

                        }

                        else
                        {
                            int org_val = Convert.ToInt32(dup_val);
                            org_val++;
                            string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                             "VALUES ('" + c_type + "','" + org_val + "','" + categorycode + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','" + ddlGroup.SelectedItem.Value + "')";
                            SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                            sqlcon.Open();
                            sqlcomm.ExecuteNonQuery();
                            sqlcon.Close();

                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");


                        }


                    }

                    //end

                }


            }

            //string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory) " +
            //           "VALUES ('" + c_type + "','" + cat_id + "','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "')";
            //SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
            ////sqlcomm.Parameters.AddWithValue("@Type",c_type);
            //sqlcon.Open();
            //sqlcomm.ExecuteNonQuery();
            //sqlcon.Close();
        }
        else
        {
            c_type = "HO";

            if (cat_id != "0")
            {
                SqlCommand cmd_cat_value = new SqlCommand("select Doc_ClsName from Mas_Doc_Class where Doc_ClsCode= '" + cat_id + "' and Division_Code='" + div_code + "' ", sqlcon);
                SqlDataAdapter da = new SqlDataAdapter(cmd_cat_value);
                DataTable dt = new DataTable();
                da.Fill(dt);
                string main_cat = dt.Rows[0][0].ToString();


                SqlCommand cmd_count = new SqlCommand("select count(cat_name) as countval  from dynamic_customer_fixation where Cat_code='" + cat_id + "'  and Division_Code='" + div_code + "' ", sqlcon);
                SqlDataAdapter da_count = new SqlDataAdapter(cmd_count);
                DataTable dt_count = new DataTable();
                da_count.Fill(dt_count);
                string dup_val = dt_count.Rows[0][0].ToString();
                if (dup_val == "0")
                {

                    string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                     "VALUES ('" + c_type + "','1','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','" + ddlGroup.SelectedItem.Value + "')";
                    SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                    sqlcon.Open();
                    sqlcomm.ExecuteNonQuery();
                    sqlcon.Close();

                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
                }

                else
                {
                    if (Cont_Id == "14")
                    {
                        int org_val = Convert.ToInt32(dup_val);
                        org_val++;
                        string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                         "VALUES ('" + c_type + "','" + org_val + "','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','0')";
                        SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                        sqlcon.Open();
                        sqlcomm.ExecuteNonQuery();
                        sqlcon.Close();

                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");

                    }

                    else
                    {
                        int org_val = Convert.ToInt32(dup_val);
                        org_val++;
                        string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                         "VALUES ('" + c_type + "','" + org_val + "','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','" + ddlGroup.SelectedItem.Value + "')";
                        SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                        sqlcon.Open();
                        sqlcomm.ExecuteNonQuery();
                        sqlcon.Close();

                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");

                    }
                }
            }
            else
            {


                SqlCommand cmdall = new SqlCommand("select Doc_ClsCode,Doc_ClsName from Mas_Doc_Class d where division_code='" + div_code + "' and charindex(','+cast('H' as varchar)+',',','+ d.Type) >0", sqlcon);
                SqlDataAdapter daall = new SqlDataAdapter(cmdall);
                DataTable dtall = new DataTable();
                daall.Fill(dtall);

                foreach (DataRow rows in dtall.Rows)
                {

                    categorycode = rows["Doc_ClsCode"].ToString();

                    SqlCommand cmd_cat_value = new SqlCommand("select Doc_ClsName from Mas_Doc_Class where Doc_ClsCode= '" + categorycode + "' and Division_Code='" + div_code + "' ", sqlcon);
                    SqlDataAdapter da = new SqlDataAdapter(cmd_cat_value);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    string main_cat = dt.Rows[0][0].ToString();


                    SqlCommand cmd_count = new SqlCommand("select count(cat_name) as countval  from dynamic_customer_fixation where Cat_code='" + categorycode + "'  and Division_Code='" + div_code + "' ", sqlcon);
                    SqlDataAdapter da_count = new SqlDataAdapter(cmd_count);
                    DataTable dt_count = new DataTable();
                    da_count.Fill(dt_count);
                    string dup_val = dt_count.Rows[0][0].ToString();
                    if (dup_val == "0")
                    {

                        string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                         "VALUES ('" + c_type + "','1','" + categorycode + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','" + ddlGroup.SelectedItem.Value + "')";
                        SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                        sqlcon.Open();
                        sqlcomm.ExecuteNonQuery();
                        sqlcon.Close();

                        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
                    }

                    else
                    {
                        if (Cont_Id == "14")
                        {

                            int org_val = Convert.ToInt32(dup_val);
                            org_val++;
                            string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                             "VALUES ('" + c_type + "','" + org_val + "','" + categorycode + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','0')";
                            SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                            sqlcon.Open();
                            sqlcomm.ExecuteNonQuery();
                            sqlcon.Close();

                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");

                        }

                        else
                        {
                            int org_val = Convert.ToInt32(dup_val);
                            org_val++;
                            string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory,Group_Creation_ID) " +
                                             "VALUES ('" + c_type + "','" + org_val + "','" + categorycode + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "','" + ddlGroup.SelectedItem.Value + "')";
                            SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
                            sqlcon.Open();
                            sqlcomm.ExecuteNonQuery();
                            sqlcon.Close();

                            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");

                        }
                    }
                }
            }
        }


        GVFill();
    }


    //protected void btnGo_Click(object sender, EventArgs e)
    //{

    //    int iRet = -1;
    //    string type = string.Empty;
    //    string categorycode = string.Empty;
    //    string mode = Request.Form["ddlmode"];
    //    string cname = ddlctrl.Value;
    //    string cat_id = Request.Form["ddlSF"];

    //    string mode_val = ddlmode.SelectedItem.Text;
    //    string category_val = ddlSF.SelectedItem.Text;
    //    string categoryId_val = ddlSF.SelectedItem.Value;

    //    string Cont_Id = Request.Form["ddlctrl"];
    //    string Ctrl_val = ddlctrl.Name;
    //    string para = string.Empty;
    //    string table = Request.Form["ddltable"];
    //    string tab = Request.Form["ddltab"];
    //    string tab1 = ddltab1.Items[ddltab1.SelectedIndex].Text;
    //    string tab2 = ddltab1.SelectedItem.Text;
    //    string tab3 = ddltab1.SelectedValue;
    //    string doll = Request.Form["ddldoll"];
    //    string name_field = txtnamefield.Text.Trim();
    //    string order = Request.Form["ddlorder"];
    //    string man = rdoman.SelectedValue;
    //    string parameter = txtrow.Text;
    //    string ctab = Request.Form["ddltab1"];
    //    AdminSetup adm = new AdminSetup();

    //    if (Cont_Id == "0")
    //    {
    //        para = "0";
    //    }
    //    else if (Cont_Id == "1" || Cont_Id == "2" || Cont_Id == "3")
    //    {
    //        para = txtMax.Text;

    //    }
    //    else if (Cont_Id == "4" || Cont_Id == "5")
    //    {
    //        para = "C";
    //    }
    //    else if (Cont_Id == "6" || Cont_Id == "7")
    //    {
    //        para = "H:M";
    //    }
    //    else if (Cont_Id == "8" || Cont_Id == "9")
    //    {
    //        if (table == "1")
    //        {
    //            para = "Mas_Product_Brand";
    //            code = "Product_Brd_Code";
    //            name = "Product_Brd_Name";
    //        }
    //        else if (table == "2")
    //        {
    //            para = "Mas_Product_Detail";
    //            code = "Product_Detail_Code";
    //            name = "Product_Detail_Name";
    //        }
    //        else if (table == "3")
    //        {
    //            para = "Mas_ListedDr";
    //            code = "ListedDrCode";
    //            name = "ListedDr_Name";
    //        }
    //        else if (table == "4")
    //        {
    //            para = "Mas_Chemists";
    //            code = "Chemists_Code";
    //            name = "Chemists_Name";
    //        }
    //        else if (table == "5")
    //        {
    //            para = "Mas_Stockist";
    //            code = "Stockist_Code";
    //            name = "Stockist_Name";
    //        }
    //        else if (table == "6")
    //        {
    //            para = "Mas_Gift";
    //            code = "Gift_Code";
    //            name = "Gift_Name";
    //        }
    //        else if (table == "7")
    //        {
    //            para = "mas_subdivision";
    //            code = "subdivision_code";
    //            name = "subdivision_name";
    //        }
    //        else if (table == "8")
    //        {
    //            para = "Mas_Doc_SubCategory";
    //            code = "Doc_SubCatCode";
    //            name = "Doc_SubCatName";
    //        }
    //        else if (table == "9")
    //        {
    //            para = "Mas_Hospital";
    //            code = "Hospital_Code";
    //            name = "Hospital_Name";
    //        }
    //    }
    //    else if (Cont_Id == "10")
    //    {
    //        para = "Browse";
    //    }
    //    else if (Cont_Id == "11")
    //    {
    //        // para = "Rs/Dollar/Euro/Yen";
    //        para = doll;
    //    }
    //    else if (Cont_Id == "12" || Cont_Id == "13")
    //    {

    //        SqlConnection sqlconn = new SqlConnection(ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);

    //        SqlCommand cmd__ = new SqlCommand("select  Name_Table from mas_customized_table_name_cus  where Division_Code='" + div_code + "' and sl_no='" + ctab + "'", sqlconn);
    //        SqlDataAdapter da_ = new SqlDataAdapter(cmd__);
    //        DataTable dt_ = new DataTable();
    //        da_.Fill(dt_);
    //        string table_val = dt_.Rows[0][0].ToString();

    //        para = table_val;

    //        code = "Mas_Sl_No";
    //        name = "Customized_Name";
    //    }

    //    else if (Cont_Id == "14")
    //    {
    //        para = parameter;

    //    }
    //    string con = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
    //    SqlConnection sqlcon = new SqlConnection(con);

    //    SqlCommand cmd = new SqlCommand("select Control_Name from mas_control where Control_Id= '" + Cont_Id + "'  ", sqlcon);
    //    // cmd.CommandType=CommandType.StoredProcedure;
    //    //cmd.Parameters.AddWithValue("@username", "username");
    //    SqlDataAdapter dadapter = new SqlDataAdapter(cmd);
    //    DataTable dtable = new DataTable();
    //    dadapter.Fill(dtable);
    //    string ctrlname = dtable.Rows[0][0].ToString();
    //    //Response.Write(str.ToString()); 

    //    if (mode == "1")
    //    {
    //        c_type = "CU";

    //        if (cat_id != "0")
    //        {


    //            SqlCommand cmd_cat_value = new SqlCommand("select Doc_Cat_Name from mas_doctor_category where Doc_Cat_Code= '" + cat_id + "' and Division_Code='" + div_code + "' ", sqlcon);
    //            SqlDataAdapter da = new SqlDataAdapter(cmd_cat_value);
    //            DataTable dt = new DataTable();
    //            da.Fill(dt);
    //            string main_cat = dt.Rows[0][0].ToString();


    //            SqlCommand cmd_count = new SqlCommand("select count(cat_name) as countval  from dynamic_customer_fixation where Cat_code='" + cat_id + "'  and Division_Code='" + div_code + "' ", sqlcon);
    //            SqlDataAdapter da_count = new SqlDataAdapter(cmd_count);
    //            DataTable dt_count = new DataTable();
    //            da_count.Fill(dt_count);
    //            string dup_val = dt_count.Rows[0][0].ToString();


    //            if (dup_val == "0")
    //            {

    //                string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory) " +
    //                                 "VALUES ('" + c_type + "','1','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "')";
    //                SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
    //                sqlcon.Open();
    //                sqlcomm.ExecuteNonQuery();
    //                sqlcon.Close();

    //                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
    //            }

    //            else
    //            {

    //                int org_val = Convert.ToInt32(dup_val);
    //                org_val++;
    //                string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory) " +
    //                                 "VALUES ('" + c_type + "','" + org_val + "','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "')";
    //                SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
    //                sqlcon.Open();
    //                sqlcomm.ExecuteNonQuery();
    //                sqlcon.Close();

    //                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
    //            }
    //        }

    //        else
    //        {
    //            SqlCommand cmdall = new SqlCommand("select Doc_Cat_Code,Doc_Cat_Name from Mas_Doctor_Category where division_code='" + div_code + "'", sqlcon);
    //            SqlDataAdapter daall = new SqlDataAdapter(cmdall);
    //            DataTable dtall = new DataTable();
    //            daall.Fill(dtall);

    //            foreach (DataRow rows in dtall.Rows)
    //            {

    //                categorycode = rows["Doc_Cat_Code"].ToString();

    //                SqlCommand cmd_cat_value = new SqlCommand("select Doc_Cat_Name from mas_doctor_category where Doc_Cat_Code= '" + categorycode + "' and Division_Code='" + div_code + "' ", sqlcon);
    //                SqlDataAdapter da = new SqlDataAdapter(cmd_cat_value);
    //                DataTable dt = new DataTable();
    //                da.Fill(dt);
    //                string main_cat = dt.Rows[0][0].ToString();


    //                SqlCommand cmd_count = new SqlCommand("select count(cat_name) as countval  from dynamic_customer_fixation where Cat_code='" + categorycode + "'  and Division_Code='" + div_code + "' ", sqlcon);
    //                SqlDataAdapter da_count = new SqlDataAdapter(cmd_count);
    //                DataTable dt_count = new DataTable();
    //                da_count.Fill(dt_count);
    //                string dup_val = dt_count.Rows[0][0].ToString();


    //                if (dup_val == "0")
    //                {

    //                    string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory) " +
    //                                     "VALUES ('" + c_type + "','1','" + categorycode + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "')";
    //                    SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
    //                    sqlcon.Open();
    //                    sqlcomm.ExecuteNonQuery();
    //                    sqlcon.Close();

    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
    //                }

    //                else
    //                {

    //                    int org_val = Convert.ToInt32(dup_val);
    //                    org_val++;
    //                    string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory) " +
    //                                     "VALUES ('" + c_type + "','" + org_val + "','" + categorycode + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "')";
    //                    SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
    //                    sqlcon.Open();
    //                    sqlcomm.ExecuteNonQuery();
    //                    sqlcon.Close();

    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
    //                }

    //            }
    //        }
    //    }
    //    else if (mode == "2")
    //    {
    //        c_type = "CH";

    //        if (cat_id != "0")
    //        {
    //            SqlCommand cmd_cat_value = new SqlCommand("select Chem_Cat_Name from mas_chemist_category where Cat_Code= '" + cat_id + "'  ", sqlcon);
    //            SqlDataAdapter da = new SqlDataAdapter(cmd_cat_value);
    //            DataTable dt = new DataTable();
    //            da.Fill(dt);
    //            string main_cat = dt.Rows[0][0].ToString();



    //            SqlCommand cmd_count = new SqlCommand("select count(cat_name) as countval  from dynamic_customer_fixation where Cat_code='" + cat_id + "'  and Division_Code='" + div_code + "' ", sqlcon);
    //            SqlDataAdapter da_count = new SqlDataAdapter(cmd_count);
    //            DataTable dt_count = new DataTable();
    //            da_count.Fill(dt_count);
    //            string dup_val = dt_count.Rows[0][0].ToString();
    //            if (dup_val == "0")
    //            {

    //                string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory) " +
    //                                 "VALUES ('" + c_type + "','1','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "')";
    //                SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
    //                sqlcon.Open();
    //                sqlcomm.ExecuteNonQuery();
    //                sqlcon.Close();

    //                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
    //            }

    //            else
    //            {

    //                int org_val = Convert.ToInt32(dup_val);
    //                org_val++;
    //                string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory) " +
    //                                 "VALUES ('" + c_type + "','" + org_val + "','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "')";
    //                SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
    //                sqlcon.Open();
    //                sqlcomm.ExecuteNonQuery();
    //                sqlcon.Close();

    //                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
    //            }
    //        }

    //        else
    //        {

    //            SqlCommand cmdall = new SqlCommand("select Cat_Code,Chem_Cat_Name from mas_chemist_category where division_code='" + div_code + "'", sqlcon);
    //            SqlDataAdapter daall = new SqlDataAdapter(cmdall);
    //            DataTable dtall = new DataTable();
    //            daall.Fill(dtall);

    //            foreach (DataRow rows in dtall.Rows)
    //            {

    //                categorycode = rows["Cat_Code"].ToString();


    //                //start
    //                SqlCommand cmd_cat_value = new SqlCommand("select Chem_Cat_Name from mas_chemist_category where Cat_Code= '" + categorycode + "'  ", sqlcon);
    //                SqlDataAdapter da = new SqlDataAdapter(cmd_cat_value);
    //                DataTable dt = new DataTable();
    //                da.Fill(dt);
    //                string main_cat = dt.Rows[0][0].ToString();



    //                SqlCommand cmd_count = new SqlCommand("select count(cat_name) as countval  from dynamic_customer_fixation where Cat_code='" + categorycode + "'  and Division_Code='" + div_code + "' ", sqlcon);
    //                SqlDataAdapter da_count = new SqlDataAdapter(cmd_count);
    //                DataTable dt_count = new DataTable();
    //                da_count.Fill(dt_count);
    //                string dup_val = dt_count.Rows[0][0].ToString();
    //                if (dup_val == "0")
    //                {

    //                    string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory) " +
    //                                     "VALUES ('" + c_type + "','1','" + categorycode + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "')";
    //                    SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
    //                    sqlcon.Open();
    //                    sqlcomm.ExecuteNonQuery();
    //                    sqlcon.Close();

    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
    //                }

    //                else
    //                {

    //                    int org_val = Convert.ToInt32(dup_val);
    //                    org_val++;
    //                    string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory) " +
    //                                     "VALUES ('" + c_type + "','" + org_val + "','" + categorycode + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "')";
    //                    SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
    //                    sqlcon.Open();
    //                    sqlcomm.ExecuteNonQuery();
    //                    sqlcon.Close();

    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
    //                }
    //            }
    //        }
    //    }
    //    else
    //    {
    //        c_type = "HO";

    //        if (cat_id != "0")
    //        {
    //            SqlCommand cmd_cat_value = new SqlCommand("select Doc_ClsName from Mas_Doc_Class where Doc_ClsCode= '" + cat_id + "' and Division_Code='" + div_code + "' ", sqlcon);
    //            SqlDataAdapter da = new SqlDataAdapter(cmd_cat_value);
    //            DataTable dt = new DataTable();
    //            da.Fill(dt);
    //            string main_cat = dt.Rows[0][0].ToString();


    //            SqlCommand cmd_count = new SqlCommand("select count(cat_name) as countval  from dynamic_customer_fixation where Cat_code='" + cat_id + "'  and Division_Code='" + div_code + "' ", sqlcon);
    //            SqlDataAdapter da_count = new SqlDataAdapter(cmd_count);
    //            DataTable dt_count = new DataTable();
    //            da_count.Fill(dt_count);
    //            string dup_val = dt_count.Rows[0][0].ToString();
    //            if (dup_val == "0")
    //            {

    //                string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory) " +
    //                                 "VALUES ('" + c_type + "','1','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "')";
    //                SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
    //                sqlcon.Open();
    //                sqlcomm.ExecuteNonQuery();
    //                sqlcon.Close();

    //                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
    //            }

    //            else
    //            {

    //                int org_val = Convert.ToInt32(dup_val);
    //                org_val++;
    //                string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory) " +
    //                                 "VALUES ('" + c_type + "','" + org_val + "','" + cat_id + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "')";
    //                SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
    //                sqlcon.Open();
    //                sqlcomm.ExecuteNonQuery();
    //                sqlcon.Close();

    //                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
    //            }
    //        }

    //        else
    //        {
    //            SqlCommand cmdall = new SqlCommand("select Doc_ClsCode,Doc_ClsName from Mas_Doc_Class d where division_code='" + div_code + "' and charindex(','+cast('H' as varchar)+',',','+ d.Type) >0", sqlcon);
    //            SqlDataAdapter daall = new SqlDataAdapter(cmdall);
    //            DataTable dtall = new DataTable();
    //            daall.Fill(dtall);

    //            foreach (DataRow rows in dtall.Rows)
    //            {

    //                categorycode = rows["Doc_ClsCode"].ToString();

    //                SqlCommand cmd_cat_value = new SqlCommand("select Doc_ClsName from Mas_Doc_Class where Doc_ClsCode= '" + categorycode + "' and Division_Code='" + div_code + "' ", sqlcon);
    //                SqlDataAdapter da = new SqlDataAdapter(cmd_cat_value);
    //                DataTable dt = new DataTable();
    //                da.Fill(dt);
    //                string main_cat = dt.Rows[0][0].ToString();


    //                SqlCommand cmd_count = new SqlCommand("select count(cat_name) as countval  from dynamic_customer_fixation where Cat_code='" + categorycode + "'  and Division_Code='" + div_code + "' ", sqlcon);
    //                SqlDataAdapter da_count = new SqlDataAdapter(cmd_count);
    //                DataTable dt_count = new DataTable();
    //                da_count.Fill(dt_count);
    //                string dup_val = dt_count.Rows[0][0].ToString();
    //                if (dup_val == "0")
    //                {

    //                    string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory) " +
    //                                     "VALUES ('" + c_type + "','1','" + categorycode + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "')";
    //                    SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
    //                    sqlcon.Open();
    //                    sqlcomm.ExecuteNonQuery();
    //                    sqlcon.Close();

    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
    //                }

    //                else
    //                {

    //                    int org_val = Convert.ToInt32(dup_val);
    //                    org_val++;
    //                    string sqlquery = "INSERT INTO Dynamic_Customer_Fixation(Type,Activity_SlNo,Cat_code,Cat_Name,Field_Name,Control_Id,Control_Name,Control_Para,Division_Code,Created_date,Order_by,Active_Flag,Table_code,Table_name,Mandatory) " +
    //                                     "VALUES ('" + c_type + "','" + org_val + "','" + categorycode + "','" + main_cat + "','" + name_field + "','" + Cont_Id + "','" + ctrlname + "','" + para + "','" + div_code + "',getdate(),'" + order + "','0','" + code + "','" + name + "','" + man + "')";
    //                    SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
    //                    sqlcon.Open();
    //                    sqlcomm.ExecuteNonQuery();
    //                    sqlcon.Close();

    //                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Saved Successfully');window.location='Customized_Field.aspx'</script>");
    //                }

    //            }
    //        }
    //    }




    //    GVFill();
    //}

    protected void gvcustom_RowDataBound(object sender, GridViewRowEventArgs e)
    {

        string val = Request.Form["ddlSF"]; ;
        //string con = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
        SqlConnection sqlcon = new SqlConnection(ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);

        SqlCommand cmd = new SqlCommand("select  Doc_Cat_Name from Mas_Doctor_Category  where  Doc_Cat_Code = '" + val + "'  ", sqlcon);
        // cmd.CommandType=CommandType.StoredProcedure;  
        //cmd.Parameters.AddWithValue("@username", "username");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        string catname = dt.Rows[0][0].ToString();






        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblSNo = (Label)e.Row.FindControl("lblSNo");




            //LinkButton lnkdeact = (LinkButton)e.Row.FindControl("lnkDeactivate");
            //LinkButton lnkEdit = (LinkButton)e.Row.FindControl("lnkEdit");
            //TextBox txtSlNo = (TextBox)e.Row.FindControl("txtSlNo");
            //if (lblSNo.Text == "0")
            //{
            //    lnkdeact.Text = "Deactivate";
            //    // e.Row.Attributes.CssStyle.Value = "color: Red";
            //    lnkdeact.Style.Add("color", "Red");
            //    lnkdeact.Style.Add("font-size", "8pt");
            //    //lnkdeact.Style.Add("font-weight", "Bold");
            //}
            //else if (lblSNo.Text == "1")
            //{
            //    lnkdeact.Text = "Reactivate";
            //    lnkdeact.Style.Add("color", "Green");
            //    lnkdeact.Style.Add("font-size", "8pt");
            //    txtSlNo.Visible = false;
            //    lnkEdit.Visible = false;
            //}

        }
    }

    public void GetCtrName()
    {
        string Cot_Id = Request.Form["ddlctrl"];
        //string con = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
        //SqlConnection sqlcon = new SqlConnection(con);
        //string sqlquery = "select Control_Name from mas_control where Control_Id= '" + Cot_Id + "'  ";
        //SqlCommand sqlcomm = new SqlCommand(sqlquery, sqlcon);
        //sqlcon.Open();
        //sqlcomm.ExecuteNonQuery();
        //sqlcon.Close();
        SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);
        SqlCommand cmd = new SqlCommand("select Control_Name from mas_control where Control_Id= '" + Cot_Id + "'  ", conn);
        // cmd.CommandType=CommandType.StoredProcedure;  
        //cmd.Parameters.AddWithValue("@username", "username");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        string str = dt.Rows[0][0].ToString();
        Response.Write(str.ToString());
    }


    protected void btnCustomized_Click(object sender, EventArgs e)
    {
        Response.Redirect("Dynamic_Activity_table_Creation.aspx");
    }
}