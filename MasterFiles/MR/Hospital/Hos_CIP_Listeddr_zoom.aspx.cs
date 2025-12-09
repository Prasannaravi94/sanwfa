using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.IO;
using System.ComponentModel;
using System.Drawing;
using System.Text;
using Bus_EReport;
using DBase_EReport;
using System.Web.Services;
using System.Web.Script.Services;
using System.Web.Script.Serialization;
using Newtonsoft.Json;
using System.Data.SqlClient;
using DocumentFormat.OpenXml.Office2010.Excel;

public partial class MasterFiles_MR_Hospital_Hos_CIP_Listeddr_zoom : System.Web.UI.Page
{
    string sf_code = string.Empty;
    string sf_name = string.Empty;
    string div_code = string.Empty;
    private int fin;
    DataSet dsDet = new DataSet();
    private object ddlFieldForce;
    SalesForce sf = new SalesForce();
    protected void Page_Load(object sender, EventArgs e)
    {
       
        sf_code = Request.QueryString["Sf_Code"].ToString();
        div_code = Session["Div_Code"].ToString();
        sf_name = Request.QueryString["sfname"].ToString();
       
        if (!this.IsPostBack)
        {
            FillHospital();
            Label1.Text = "Field Force Name: " + sf_name;
            dsDet = sf.GetMr_Det(div_code, sf_code);
            lblDesgination.Text = " " + dsDet.Tables[0].Rows[0].ItemArray.GetValue(2).ToString();
            lblHQ.Text = " " + dsDet.Tables[0].Rows[0].ItemArray.GetValue(1).ToString();


        }
        Hospital hos = new Hospital();
        DataSet ds = hos.RecordCount_count_dev(sf_code, div_code);
        GridView1.DataSource = ds;
        GridView1.DataBind();

    }

    protected void Grd_HoscipLstdr_View_RowDataBound(object sender, GridViewRowEventArgs e)

    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblprod_name = (Label)e.Row.FindControl("lbldr_code");
            Label lblSNo = (Label)e.Row.FindControl("lblprd_code");
            int k = e.Row.RowIndex;

            HyperLink hy = new HyperLink();
            HyperLink he = new HyperLink();


            LinkButton hLink = new LinkButton();
            hLink.Text = lblSNo.Text;

            hLink.OnClientClick = "Linkbtnclass_Click(" + lblprod_name.Text + ",'" + lblSNo.Text + "')";
          
            
            hLink.ToolTip = "Click here";
          
            hLink.Style.Add("text-decoration", "none");
           
            hLink.Style.Add("cursor", "hand");
            lblSNo.Controls.Add(hLink);

            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                HyperLink hyperlink = (HyperLink)e.Row.FindControl("HyperLink1");
                if (hyperlink != null)
                {
                    hyperlink.Enabled = false;
                }
            }

           
        }

    }


    private void FillHospital()
    {
        Hospital ds = new Hospital();
        Hospital name = new Hospital();
        DataSet code = new DataSet();

        DataSet dsName = ds.hospital_list(sf_code, div_code);
        if (dsName.Tables[0].Rows.Count > 0)
        {
            ListBox1.DataTextField = "Hospital_name";
            ListBox1.DataValueField = "Hospital_Code";
            ListBox1.DataSource = dsName.Tables[0];
            ListBox1.DataBind();
        }
    }
    protected void btnUpdate_Click1(object sender, EventArgs e)
    {
        
       string hoscode = ListBox1.SelectedValue;

        string drcode = hidedrcode.Value;
        int iReturn = -1;
        Hospital lst = new Hospital();

        foreach (System.Web.UI.WebControls.ListItem item in ListBox1.Items)
        {
            if (item.Selected)
            {
                hoscode = item.Value;

                if (!string.IsNullOrEmpty(hoscode))
                {

                   iReturn = lst.HospitalDoctorsMap(hoscode, drcode, sf_code, div_code);

                }
                
            }
        }
        ClientScript.RegisterStartupScript(GetType(), "Message", "<SCRIPT LANGUAGE='javascript'>alert('Mapped Successfully');</script>");
    }

}














        