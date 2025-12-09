using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Bus_EReport;

public partial class MasterFiles_CIP_Add_Qualification : System.Web.UI.Page
{
    string divcode = string.Empty;
    string id = string.Empty;
    string Qual_CIP_SName = string.Empty;
    string QualCipName = string.Empty;
    DateTime ServerStartTime;
    DateTime ServerEndTime;
    DataSet dsqualCip = null;
    string sChkType = string.Empty;
    int time;
    int iIndex = -1;
    protected void Page_Load(object sender, EventArgs e)
    {

        Session["backurl"] = "CIP_Qualification_List.aspx";
        divcode = Convert.ToString(Session["div_code"]);

        id = Request.QueryString["id"];

        if (!Page.IsPostBack)
        {
            menu1.Title = this.Page.Title;
            ServerStartTime = DateTime.Now;
            base.OnPreInit(e);
            menu1.FindControl("btnBack").Visible = true;

            if (id != "" && id != null)
            {
                CIP Cipqual = new CIP();
                dsqualCip = Cipqual.getQualCIP(divcode, id);
                if (dsqualCip.Tables[0].Rows.Count > 0)
                {
                    txtQual_CIP_SName.Text = dsqualCip.Tables[0].Rows[0].ItemArray.GetValue(0).ToString();
                    txtQualCIPName.Text = dsqualCip.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();
                    //string str = dsqualCip.Tables[0].Rows[0]["Type"].ToString();
                    //string[] strClstype;
                    //iIndex = -1;
                    //strClstype = str.Split(',');
                    ////  Session["Value"] = str.Remove(str.Length - 1);
                    //Session["Text"] = str;
                    //foreach (string type in strClstype)
                    //{
                    //    for (iIndex = 0; iIndex < ChktypeCode.Items.Count; iIndex++)
                    //    {
                    //        if (type == ChktypeCode.Items[iIndex].Value)
                    //        {
                    //            ChktypeCode.Text = "";
                    //            ChktypeCode.Items[iIndex].Selected = true;

                    //            if (ChktypeCode.Items[iIndex].Selected == true)
                    //            {
                    //                sChkType += ChktypeCode.Items[iIndex].Text + ",";
                    //            }
                    //        }
                    //    }
                    //}
                }
            }
            txtQual_CIP_SName.Focus();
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
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        System.Threading.Thread.Sleep(time);
        CIP Cipdesig = new CIP();
        Qual_CIP_SName = txtQual_CIP_SName.Text;
        QualCipName = txtQualCIPName.Text;
        //string schkvalue = string.Empty;
        //for (int i = 0; i < ChktypeCode.Items.Count; i++)
        //{
        //    if (ChktypeCode.Items[i].Selected)
        //    {
        //        schkvalue = schkvalue + ChktypeCode.Items[i].Value;
        //        //sChktype = sChktype + ChktypeCode.Items[i].Text + ",";
        //    }
        //}
        if (id == null)
        {
            // Add New Doctor Category

            int iReturn = Cipdesig.RecordAddQual(divcode, Qual_CIP_SName, QualCipName);

            if (iReturn > 0)
            {
                //menu1.Status = "Doctor Category Created Successfully ";
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Created Successfully');</script>");
                Resetall();
            }
            else if (iReturn == -2)
            {
                //menu1.Status = "Doctor Category already Exist!!";
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Name Already Exist');</script>");
                txtQualCIPName.Focus();
            }
            else if (iReturn == -3)
            {
                //menu1.Status = "Doctor Category already Exist!!";
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
                txtQual_CIP_SName.Focus();
            }
        }
        else
        {
            int QualCIPCode = Convert.ToInt16(id);
            int iReturn = Cipdesig.RecordUpdateQual(QualCIPCode, Qual_CIP_SName, QualCipName, divcode);
            if (iReturn > 0)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Updated Successfully');window.location='CIP_Qualification_List.aspx';</script>");
            }
            else if (iReturn == -2)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Name Already Exist');</script>");
                txtQualCIPName.Focus();
            }
            else if (iReturn == -3)
            {
                ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Short Name Already Exist');</script>");
            }
        }
    }
    private void Resetall()
    {
        txtQual_CIP_SName.Text = "";
        txtQualCIPName.Text = "";
    }

}