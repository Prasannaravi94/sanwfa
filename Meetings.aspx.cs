using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

public partial class Meetings : System.Web.UI.Page
{
    string sf_code = string.Empty;
    string div_code = string.Empty;
    string d_code = string.Empty;
    string flag = string.Empty;
    string link = string.Empty;
    string id = string.Empty;
    string constring = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
    
    int objField = -1;

    protected void Page_Load(object sender, EventArgs e)
    {
        sf_code = Request.QueryString["sf_code"].ToString();
        div_code = Request.QueryString["div_code"].ToString();
        d_code = Request.QueryString["d_code"].ToString();
        flag = Request.QueryString["flag"].ToString();
        link = Request.QueryString["link"].ToString();
        id = Request.QueryString["id"].ToString();
        //link = link.Split('?')[0];        

        try
        {
            if (flag == "1")
            {
                using (SqlConnection con = new SqlConnection(constring))
                {
                    using (SqlCommand cmd = new SqlCommand("UPDATE MST_Meeting SET Response_Flag = 1 WHERE Dr_code = '" + d_code + "' AND API_Meeting_ID like '%" + id + "%' AND Sf_code = '" + sf_code + "' AND Division_Code = '" + div_code + "' AND Response_Flag != '4' ", con))
                    {
                        cmd.CommandType = CommandType.Text;
                        con.Open();
                        objField = cmd.ExecuteNonQuery();
                        con.Close();
                    }
                }
            }
            else if (flag == "2")
            {
                using (SqlConnection con = new SqlConnection(constring))
                {
                    using (SqlCommand cmd = new SqlCommand("UPDATE MST_Meeting SET Response_Flag = 2 WHERE Dr_code = '" + d_code + "' AND API_Meeting_ID like '%" + id + "%' AND Sf_code = '" + sf_code + "' AND Division_Code = '" + div_code + "' AND Response_Flag != '4' ", con))
                    {
                        cmd.CommandType = CommandType.Text;
                        con.Open();
                        objField = cmd.ExecuteNonQuery();
                        con.Close();
                    }
                }
            }
            else if (flag == "3")
            {
                using (SqlConnection con = new SqlConnection(constring))
                {
                    using (SqlCommand cmd = new SqlCommand("UPDATE MST_Meeting SET Response_Flag = 3 WHERE Dr_code = '" + d_code + "' AND API_Meeting_ID like '%" + id + "%' AND Sf_code = '" + sf_code + "' AND Division_Code = '" + div_code + "' AND Response_Flag != '4' ", con))
                    {
                        cmd.CommandType = CommandType.Text;
                        con.Open();
                        objField = cmd.ExecuteNonQuery();
                        con.Close();
                    }
                }
            }
            else if (flag == "5")
            {
                if (id != "")
                {
                    SqlConnection conn = new SqlConnection(constring);
                    SqlCommand cmd1 = new System.Data.SqlClient.SqlCommand("MST_Meeting_ConstantUpdate", conn);
                    cmd1.CommandType = System.Data.CommandType.StoredProcedure;
                    cmd1.Parameters.Add("@sl", SqlDbType.NVarChar).Value = id;
                    cmd1.Parameters.Add("@flg", SqlDbType.NVarChar).Value =flag;
                    

                    conn.Open();
                    cmd1.ExecuteNonQuery();
                    conn.Close();
                }
                //else
                //{
                //    using (SqlConnection con = new SqlConnection(constring))
                //    {
                //        using (SqlCommand cmd = new SqlCommand("UPDATE mas_listeddr SET CContact=1 WHERE Doctor_Code = '" + d_code + "' AND Sf_Code = '" + sf_code + "' AND Division_Code = '" + div_code + "' ", con))
                //        {
                //            cmd.CommandType = CommandType.Text;
                //            con.Open();
                //            objField = cmd.ExecuteNonQuery();
                //            con.Close();
                //        }
                //    }
                //}
            }
            else if (flag == "6")
            {
                if (id != "")
                {
                    SqlConnection conn = new SqlConnection(constring);
                    SqlCommand cmd1 = new System.Data.SqlClient.SqlCommand("MST_Meeting_ConstantUpdate", conn);
                    cmd1.CommandType = System.Data.CommandType.StoredProcedure;
                    cmd1.Parameters.Add("@sl", SqlDbType.NVarChar).Value = id;
                    cmd1.Parameters.Add("@flg", SqlDbType.NVarChar).Value = flag;


                    conn.Open();
                    cmd1.ExecuteNonQuery();
                    conn.Close();
                }
                //else
                //{
                //    using (SqlConnection con = new SqlConnection(constring))
                //    {
                //        using (SqlCommand cmd = new SqlCommand("UPDATE mas_listeddr SET CContact=0 WHERE Doctor_Code = '" + d_code + "' AND Sf_Code = '" + sf_code + "' AND Division_Code = '" + div_code + "' ", con))
                //        {
                //            cmd.CommandType = CommandType.Text;
                //            con.Open();
                //            objField = cmd.ExecuteNonQuery();
                //            con.Close();
                //        }
                //    }
                //}
            }

            if (flag != "4" && flag != "0")
            {
                ScriptManager.RegisterStartupScript(this.Page, Page.GetType(), "text", "Success()", true);
            }
            else if (flag == "4")
            {
                LinkButton lb = new LinkButton();
                lb.ID = "lnkJoin";
                lb.Text = "Click here to JOIN";
                string url = link;
                lb.Click += new System.EventHandler(lnkButton_Click);
                //lb.OnClientClick = "RedirectPage('" + url + "');return false;";
                this.Panel1.Controls.Add(lb);
                this.Panel1.Controls.Add(new LiteralControl("<br/>"));
            }
            else if (flag == "0")
            {
                Response.Redirect(link);
            }
        }
        catch (Exception ex)
        {
            throw ex;
        }
    }

    protected void lnkButton_Click(object sender, EventArgs e)
    {
        using (SqlConnection con = new SqlConnection(constring))
        {
            using (SqlCommand cmd = new SqlCommand("UPDATE MST_Meeting SET Response_Flag = 4 WHERE Dr_code = '" + d_code + "' AND API_Meeting_ID like '%" + id + "%' AND Sf_code = '" + sf_code + "' AND Division_Code = '" + div_code + "' ", con))
            {
                cmd.CommandType = CommandType.Text;
                con.Open();
                objField = cmd.ExecuteNonQuery();
                con.Close();
            }
        }
        Response.Redirect(link);
    }

    protected void lnkButton2_Click(object sender, EventArgs e)
    {
        Response.Redirect(link);
    }
}