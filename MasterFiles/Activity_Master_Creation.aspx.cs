using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Web.Configuration;
using System.Data.SqlClient;
public partial class MasterFiles_Activity_Master_Creation : System.Web.UI.Page
{
    DataSet dsAct = new DataSet();
    string div_code = string.Empty;
    string Act_SName = string.Empty;
    string Act_Name = string.Empty;
    string Doc_Cat_Code = string.Empty;
    bool bIsValid = false;
    int iErrReturn = -1;
    string act_for = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();
        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;
            FillActivity();
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        int iRet = -1;
        string type = string.Empty;
        Act_Name = txtActName.Text.Trim();
        Act_SName = txtActSName.Text.Trim();
        string desig = string.Empty;
        bIsValid = true;

        if (Act_SName.Length == 0)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Enter Short Name');</script>");
            bIsValid = false;
        }

        if (Act_Name.Length == 0)
        {
            ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Enter Name');</script>");
            bIsValid = false;
        }

        for (int i = 0; i < lstfor.Items.Count; i++)
        {
            if (lstfor.Items[i].Selected)
            {
                act_for += lstfor.Items[i].Value + ",";
                //}
            }
        }
        //if(act_for == "")
        //{
        //    act_for = "0,";
        //}

        AdminSetup adm = new AdminSetup();
        if (bIsValid)
        {
            if (ddlDesType.SelectedValue == "1")
            {
                type = "B";
            }
            else if (ddlDesType.SelectedValue == "2")
            {
                type = "M";

            }
            else if (ddlDesType.SelectedValue == "3")
            {
                type = "B,M";

            }
            DataSet ds = adm.getdesig_Mode(div_code, ddlDesType.SelectedValue);
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    desig = ds.Tables[0].Rows[0]["Designation_Short_Name"].ToString();
                }
            }
            if (ViewState["hidActID"] == null)
            {
                bool bRecordExist = adm.ActivityExist(Act_SName, Act_Name, div_code);
                if (bRecordExist == false)
                 
                    iRet = adm.Activity_RecordAdd(Act_Name, Act_SName, div_code,type,desig, act_for);
            }
            else
                iRet = adm.Activity_RecordUpdate(Convert.ToInt32(ViewState["hidActID"].ToString().Trim()), Act_Name, Act_SName, div_code, type, desig, act_for);

            if (iRet > 0)
            {
                if (ViewState["hidActID"] != null)
                {
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Activity Master has been updated Successfully');</script>");
                    btnSubmit.Text = "Submit";
                    ViewState["hidActID"] = null;
                    hidActID.Value = "";
                }
                else
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Activity Master has been created Successfully');</script>");


                hidActID.Value = "";
                ClearAll();
                FillActivity();
            }
        }

    }

    private void ClearAll()
    {
        ViewState["hidActID"] = null;
        txtActName.Text = "";
        txtActSName.Text = "";
        ddlDesType.SelectedValue = "1";
        btnSubmit.Text = "Submit";
        head.InnerHtml = "Activity List";
        lstfor.ClearSelection();
    }

    protected void grdActivity_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Edit")
        {
            int col_sno = Convert.ToInt16(e.CommandArgument);
            AdminSetup adm = new AdminSetup();
            dsAct = adm.getActivity_ID(col_sno);
            string str = " - Edit";
            head.InnerHtml = "Activity List <span style='color:Red;'>" + str + "</span>";
            if (dsAct != null)
            {
                if (dsAct.Tables[0].Rows.Count > 0)
                {
                    txtActSName.Text = dsAct.Tables[0].Rows[0]["Activity_SName"].ToString();
                    txtActName.Text = dsAct.Tables[0].Rows[0]["Activity_Name"].ToString();
                    if (dsAct.Tables[0].Rows[0]["Activity_Mode"].ToString() == "B")
                    {
                        ddlDesType.SelectedValue = "1";
                    }
                    else
                    {
                        ddlDesType.SelectedValue = "2";

                    }
                    lstfor.ClearSelection();
                    string value = dsAct.Tables[0].Rows[0]["Activity_For"].ToString();

                    //if (value != "0,")
                    //{
                        string[] strSplit = value.Split(',');
                        foreach (string strf in strSplit)
                        {

                            for (int iIndex = 0; iIndex < lstfor.Items.Count; iIndex++)
                            {
                                if (strf.Trim() == lstfor.Items[iIndex].Value.Trim())
                                {
                                    lstfor.Items[iIndex].Selected = true;

                                }
                            }

                        }
                  //  }
                    btnSubmit.Text = "Update";
                    hidActID.Value = col_sno.ToString();
                    ViewState["hidActID"] = hidActID.Value;
                }
            }
        }
        if (e.CommandName == "Deactivate")
        {


            string constr = WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(constr))
            {
               
                string col_sno = e.CommandArgument.ToString();
               
                SqlCommand cmd = new SqlCommand();
              
                    cmd.CommandText = "update Mas_Activity set Active_Flag=1 where  Activity_SlNo=@col_sno ";
                    cmd.Connection = con;
                    cmd.Parameters.Add(new SqlParameter("@col_sno", col_sno));
                    con.Open();
                    cmd.ExecuteNonQuery();
                    ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Deactivated Successfully');</script>");

                FillActivity();
                con.Close();
            }

        }
    }

    private void FillActivity()
    {
        try
        {
            AdminSetup adm = new AdminSetup();
            dsAct = adm.getActivity(div_code);
            if (dsAct.Tables[0].Rows.Count > 0)
            {
                grdActivity.DataSource = dsAct;
                grdActivity.DataBind();
            }
            else
            {
                grdActivity.DataSource = dsAct;
                grdActivity.DataBind();
            }
        }
        catch (Exception ex)
        {
        }
    }
    protected void grdActivity_RowEditing(object sender, GridViewEditEventArgs e)
    {
    }

    protected void grdActivity_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
    }

    protected void grdActivity_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
    }


    protected void btnReset_Click(object sender, EventArgs e)
    {
        ClearAll();
    }

    protected void btnscreen_Click(object sender, EventArgs e)
    {
        Response.Redirect("Activity_Screen_Creation.aspx");
    }
    protected void btnCustomized_Click(object sender, EventArgs e)
    {
        Response.Redirect("Activity_Table_Creation.aspx");
    }
}