using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;

public partial class MasterFiles_DoctorClass : System.Web.UI.Page
{
    #region "Declaration"
    DataSet dsDoc = null;
    string Doc_ClsCode = string.Empty;
    string divcode = string.Empty;
    string Doc_Cls_SName = string.Empty;
    string DocClsName = string.Empty;
    string sChkType = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    int time;
    int iIndex = -1;
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
        Session["backurl"] = "DoctorClassList.aspx";
        divcode = Convert.ToString(Session["div_code"]);
        Doc_ClsCode = Request.QueryString["Doc_ClsCode"];
        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
           
            if (Doc_ClsCode != "" && Doc_ClsCode != null)
            {
                Doctor dv = new Doctor();
                dsDoc = dv.getDocCls(divcode, Doc_ClsCode);

                if (dsDoc.Tables[0].Rows.Count > 0)
                {
                    txtDoc_Cls_SName.Text = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                    txtDocClsName.Text = dsDoc.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                    string str = dsDoc.Tables[0].Rows[0]["Type"].ToString();
                    string[] strClstype;
                    iIndex = -1;
                    strClstype = str.Split(',');
                    //  Session["Value"] = str.Remove(str.Length - 1);
                    Session["Text"] = str;
                    foreach (string type in strClstype)
                    {
                        for (iIndex = 0; iIndex < ChktypeCode.Items.Count; iIndex++)
                        {
                            if (type == ChktypeCode.Items[iIndex].Value)
                            {
                                ChktypeCode.Text = "";
                                ChktypeCode.Items[iIndex].Selected = true;

                                if (ChktypeCode.Items[iIndex].Selected == true)
                                {
                                    sChkType += ChktypeCode.Items[iIndex].Text + ",";
                                }
                            }
                        }
                    }
                }

            }
           
        }
        txtDoc_Cls_SName.Focus();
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
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
         System.Threading.Thread.Sleep(time);
        Doc_Cls_SName = txtDoc_Cls_SName.Text;
        DocClsName = txtDocClsName.Text;
        string schkvalue = string.Empty;
        for (int i = 0; i < ChktypeCode.Items.Count; i++)
        {
            if (ChktypeCode.Items[i].Selected)
            {
                schkvalue = schkvalue + ChktypeCode.Items[i].Value +",";
                //sChktype = sChktype + ChktypeCode.Items[i].Text + ",";
            }
        }
        if (Doc_ClsCode == null)
        {
            // Add New Doctor Class
            Doctor dv = new Doctor();
            int iReturn = dv.RecordAddCls(divcode, Doc_Cls_SName, DocClsName, schkvalue);

             if (iReturn > 0 )
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Created Successfully');</script>");
                ResetAll();
            }
             else if (iReturn == -2)
             {
                 ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Name Already Exist');</script>");
                 txtDocClsName.Focus();
             }
             else if (iReturn == -3)
             {
                 ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
                 txtDoc_Cls_SName.Focus();
             }
        }
        else
        {
            Doctor dv = new Doctor();
            int DocClsCode = Convert.ToInt16(Doc_ClsCode);
            int iReturn = dv.RecordUpdateCls(DocClsCode, Doc_Cls_SName, DocClsName,divcode, schkvalue);
             if (iReturn > 0 )
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');window.location='DoctorClassList.aspx';</script>");
            }
             else if (iReturn == -2)
             {
                 ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Name Already Exist');</script>");
                 txtDocClsName.Focus();
             }
             else if (iReturn == -3)
             {
                 ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
                 txtDoc_Cls_SName.Focus();
             }
        }
    }
    private void ResetAll()
    {
        txtDoc_Cls_SName.Text = "";
        txtDocClsName.Text = "";
        for (iIndex = 0; iIndex < ChktypeCode.Items.Count; iIndex++)
        {
            ChktypeCode.Items[iIndex].Selected = false;
        }
    }
}