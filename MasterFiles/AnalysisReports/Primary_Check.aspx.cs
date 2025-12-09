using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Bus_EReport;
using System.Net;
using DBase_EReport;
using System.Data;
using System.Data.SqlClient;


public partial class MasterFiles_AnalysisReports_Primary_Check : System.Web.UI.Page
{
    string div_code = string.Empty;
    DataSet dsYear = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();

        if (!Page.IsPostBack) // Only on first time page load
        {
            menu1.Title = this.Page.Title;
            menu1.FindControl("btnBack").Visible = false;
            //Populate Year dropdown
            FillYear();
        }
    }
    private void FillYear()
    {

        TourPlan tp = new TourPlan();
        dsYear = tp.Get_TP_Edit_Year(div_code); // Get the Year for the Division
        if (dsYear.Tables[0].Rows.Count > 0)
        {
            for (int k = Convert.ToInt16(dsYear.Tables[0].Rows[0]["Year"]); k <= DateTime.Now.Year + 1; k++)
            {
                ddlYear.Items.Add(k.ToString());

            }
        }
        ddlYear.SelectedValue = DateTime.Now.Year.ToString();
        ddlMonth.SelectedValue = DateTime.Now.Month.ToString();


    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (rdocheck.SelectedValue == "1" || rdocheck.SelectedValue == "2")
        {
            grdFF.Visible = false;
            grdStockist.Visible = true;
            grdProduct.Visible = false;
            FillStockAct_Deact();
        }
        else if (rdocheck.SelectedValue == "3")
        {
            grdFF.Visible = false;
            grdStockist.Visible = false;
            grdProduct.Visible = true;
            FillProd_Deact();
        }
        else if (rdocheck.SelectedValue == "4")
        {
            grdFF.Visible = true;
            grdStockist.Visible = false;
            grdProduct.Visible = false;
            FillFF_Deact();
        }
    }
    private void FillStockAct_Deact()
    {
        SalesForce sf = new SalesForce();
        DCR dcc = new DCR();
        DB_EReporting db = new DB_EReporting();
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        string sProc_Name = "";
        if (rdocheck.SelectedValue == "1")
        {
             sProc_Name = "Primary_Check_Act_Stockist_FF_CB_OB";
        }
        else if (rdocheck.SelectedValue == "2")
        {
             sProc_Name = "Primary_Check_DeAct_Stockist_FF_Status";
        }
            SqlCommand cmd = new SqlCommand(sProc_Name, con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@div_code", div_code);
        cmd.Parameters.AddWithValue("@imonth", ddlMonth.SelectedValue);
        cmd.Parameters.AddWithValue("@iyear", ddlYear.SelectedValue);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet dsts = new DataSet();
        da.Fill(dsts);
        if (dsts.Tables[0].Rows.Count > 0)
        {
            grdStockist.DataSource = dsts;
            grdStockist.DataBind();
        }
        else
        {
            grdStockist.DataSource = dsts;
            grdStockist.DataBind();
        }
    }
    protected void grdStockist_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            e.Row.Attributes.Add("onmouseover", "this.className='highlight'");
            e.Row.Attributes.Add("onmouseout", "this.className='normal'");
        }
    }
    protected void grdStockist_RowDataBound(object sender, GridViewRowEventArgs e)
    {

        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblprim = (Label)e.Row.FindControl("lblprim");
            Label lblstatus = (Label)e.Row.FindControl("lblstatus");
            Label lblsec = (Label)e.Row.FindControl("lblsec");
            Label lblsstatus = (Label)e.Row.FindControl("lblsstatus");
            Label lblPQty = (Label)e.Row.FindControl("lblPQty");
            Label lblSQty = (Label)e.Row.FindControl("lblSQty");

            Label lblCQty = (Label)e.Row.FindControl("lblCQty");
            Label lblOQty = (Label)e.Row.FindControl("lblOQty");
            Label lblcbob = (Label)e.Row.FindControl("lblcbob");
            if (lblstatus.Text == "Yes")
            {
                lblstatus.ForeColor = System.Drawing.Color.Green;
                lblstatus.Style.Add("font-size", "12pt");
                lblstatus.Style.Add("font-weight", "Bold");
            }
            if (lblstatus.Text == "No")
            {
                lblstatus.ForeColor = System.Drawing.Color.Red;
                lblstatus.Style.Add("font-size", "12pt");
                lblstatus.Style.Add("font-weight", "Bold");
            }
            if (lblprim.Text == "Yes")
            {
                lblprim.Text = "✔";
                lblprim.ToolTip = lblPQty.Text;
            }
            else if (lblprim.Text == "No")
            {
                lblprim.Text = "✕";
                lblprim.ToolTip = lblPQty.Text;
            }
            if (lblsec.Text == "Yes")
            {
                lblsec.Text = "✔";
              
            }
            else if (lblsec.Text == "No")
            {
                lblsec.Text = "✕";
            }
            if (lblsstatus.Text == "Yes")
            {
                lblsstatus.Text = "✔";
                lblsstatus.ToolTip = lblSQty.Text;
            }
            else if (lblsstatus.Text == "No")
            {
                lblsstatus.Text = "✕";
                lblsstatus.ToolTip = lblSQty.Text;
                if (lblprim.Text != "✕" && lblsec.Text != "✕")
                {
                    e.Row.Attributes.CssStyle.Value = "Background: LightGray;color:Red;font-weight:Bold";
                }

            }
            if (lblcbob.Text == "Yes")
            {
                lblcbob.Text = "✔";
                lblcbob.ToolTip = lblCQty.Text +" - "+ lblOQty.Text;
            }
            else if (lblcbob.Text == "No")
            {
                lblcbob.Text = "✕";
                lblcbob.ToolTip = lblCQty.Text + " - " + lblOQty.Text;

                if (lblsec.Text != "✕")
                {
                    e.Row.Attributes.CssStyle.Value = "Background: LightBlue;color:Red;font-weight:Bold";
                }
                if (lblCQty.Text != "" && lblOQty.Text == "")
                {
                    e.Row.Attributes.CssStyle.Value = "Background: LightBlue;color:Red;font-weight:Bold";

                }
            }
            if (lblprim.Text == "✕" && lblsec.Text == "✕" && lblsstatus.Text == "✕")
            {
                lblcbob.Text = "✕";
                lblcbob.ToolTip = "";
            }
        }
    }

    private void FillProd_Deact()
    {
        SalesForce sf = new SalesForce();
        DCR dcc = new DCR();
        DB_EReporting db = new DB_EReporting();
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        string sProc_Name = "";
      
            sProc_Name = "Primary_Check_Act_Product";
        
        SqlCommand cmd = new SqlCommand(sProc_Name, con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@div_code", div_code);
        cmd.Parameters.AddWithValue("@imonth", ddlMonth.SelectedValue);
        cmd.Parameters.AddWithValue("@iyear", ddlYear.SelectedValue);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet dsts = new DataSet();
        da.Fill(dsts);
        if (dsts.Tables[0].Rows.Count > 0)
        {
            grdProduct.DataSource = dsts;
            grdProduct.DataBind();
        }
        else
        {
            grdProduct.DataSource = dsts;
            grdProduct.DataBind();
        }
    }
    protected void grdProduct_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            e.Row.Attributes.Add("onmouseover", "this.className='highlight'");
            e.Row.Attributes.Add("onmouseout", "this.className='normal'");
        }
    }
    protected void grdProduct_RowDataBound(object sender, GridViewRowEventArgs e)
    {

        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblprim = (Label)e.Row.FindControl("lblprim");
            Label lblsec = (Label)e.Row.FindControl("lblsec");
            Label lblProduct_Code = (Label)e.Row.FindControl("lblProduct_Code");
            Label lblProduct_detail = (Label)e.Row.FindControl("lblProduct_detail");
            Label lblProdName = (Label)e.Row.FindControl("lblProdName");
            if (lblprim.Text == "Yes")
            {
                lblprim.Text = "✔";
                HyperLink hLink = new HyperLink();
                hLink.Text = lblprim.Text;
               
              hLink.Attributes.Add("href", "javascript:showstock('" + div_code + "', '" + ddlMonth.SelectedValue + "', '" + ddlYear.SelectedValue + "', '" + lblProduct_Code.Text.Trim() + "','"+ lblProdName .Text+ "',1)");
                //hLink.ToolTip = "Click here";
                hLink.ForeColor = System.Drawing.Color.Blue;
                //hLink.Style.Add("text-decoration", "none");
                //hLink.Style.Add("color", "black");
                //hLink.Style.Add("cursor", "hand");
                lblprim.Controls.Add(hLink);
            }
            else if (lblprim.Text == "No")
            {
                lblprim.Text = "✕";
            }
            if (lblsec.Text == "Yes")
            {
                lblsec.Text = "✔";
                HyperLink hLink = new HyperLink();
                hLink.Text = lblsec.Text;

                hLink.Attributes.Add("href", "javascript:showstock('" + div_code + "', '" + ddlMonth.SelectedValue + "', '" + ddlYear.SelectedValue + "', '" + lblProduct_detail.Text.Trim() + "','" + lblProdName.Text + "',2)");
                //hLink.ToolTip = "Click here";
                hLink.ForeColor = System.Drawing.Color.Blue;
                //hLink.Style.Add("text-decoration", "none");
                //hLink.Style.Add("color", "black");
                //hLink.Style.Add("cursor", "hand");
                lblsec.Controls.Add(hLink);
            }
            else if (lblsec.Text == "No")
            {
                lblsec.Text = "✕";
            }
        }
    }

    protected void rdocheck_SelectedIndexChanged(object sender, EventArgs e)
    {
        grdStockist.Visible = false;
        grdProduct.Visible = false;
        grdFF.Visible = false;
    }
    private void FillFF_Deact()
    {
        SalesForce sf = new SalesForce();
        DCR dcc = new DCR();
        DB_EReporting db = new DB_EReporting();
        string strConn = System.Configuration.ConfigurationManager.ConnectionStrings["Ereportcon"].ToString();
        SqlConnection con = new SqlConnection(strConn);
        string sProc_Name = "";

        sProc_Name = "Primary_Check_FF_Deact_Status";

        SqlCommand cmd = new SqlCommand(sProc_Name, con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@div_code", div_code);
        cmd.Parameters.AddWithValue("@imonth", ddlMonth.SelectedValue);
        cmd.Parameters.AddWithValue("@iyear", ddlYear.SelectedValue);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet dsts = new DataSet();
        da.Fill(dsts);
        if (dsts.Tables[0].Rows.Count > 0)
        {
            grdFF.DataSource = dsts;
            grdFF.DataBind();
        }
        else
        {
            grdFF.DataSource = dsts;
            grdFF.DataBind();
        }
    }
    protected void grdFF_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            e.Row.Attributes.Add("onmouseover", "this.className='highlight'");
            e.Row.Attributes.Add("onmouseout", "this.className='normal'");
        }
    }
    protected void grdFF_RowDataBound(object sender, GridViewRowEventArgs e)
    {
      
       

        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblprim = (Label)e.Row.FindControl("lblprim");
            Label lblsec = (Label)e.Row.FindControl("lblsec");
            Label lblstatus = (Label)e.Row.FindControl("lblavi");
            Label lblsstatus = (Label)e.Row.FindControl("lblsstatus");
            Label lblPQty = (Label)e.Row.FindControl("lblPQty");
            Label lblSQty = (Label)e.Row.FindControl("lblSQty");

            Label lblCQty = (Label)e.Row.FindControl("lblCQty");
            Label lblOQty = (Label)e.Row.FindControl("lblOQty");
            Label lblcbob = (Label)e.Row.FindControl("lblcbob");
            if (lblstatus.Text == "Yes")
            {
                lblstatus.ForeColor = System.Drawing.Color.Green;
                lblstatus.Style.Add("font-size", "12pt");
                lblstatus.Style.Add("font-weight", "Bold");
            }
            if (lblstatus.Text == "No")
            {
                lblstatus.ForeColor = System.Drawing.Color.Red;
                lblstatus.Style.Add("font-size", "12pt");
                lblstatus.Style.Add("font-weight", "Bold");
            }
            if (lblprim.Text == "Yes")
            {
                lblprim.Text = "✔";
                lblprim.ToolTip = lblPQty.Text;
            }
            else if (lblprim.Text == "No")
            {
                lblprim.Text = "✕";
                lblprim.ToolTip = lblPQty.Text;
            }
            if (lblsec.Text == "Yes")
            {
                lblsec.Text = "✔";
            }
            else if (lblsec.Text == "No")
            {
                lblsec.Text = "✕";
            }
          
            if (lblsstatus.Text == "Yes")
            {
                lblsstatus.Text = "✔";
                lblsstatus.ToolTip = lblSQty.Text;
            }
            else if (lblsstatus.Text == "No")
            {
                lblsstatus.Text = "✕";
                lblsstatus.ToolTip = lblSQty.Text;
                if (lblprim.Text != "✕" && lblsec.Text != "✕")
                {
                    e.Row.Attributes.CssStyle.Value = "Background: LightGray;color:Red;font-weight:Bold";
                }

            }
           
            if (lblcbob.Text == "Yes")
            {
                lblcbob.Text = "✔";
                lblcbob.ToolTip = lblCQty.Text + " - " + lblOQty.Text;
            }
            else if (lblcbob.Text == "No")
            {
                lblcbob.Text = "✕";
                lblcbob.ToolTip = lblCQty.Text + " - " + lblOQty.Text;

                if (lblsec.Text != "✕" && lblprim.Text != "✕")
                {
                    e.Row.Attributes.CssStyle.Value = "Background: LightBlue;color:Red;font-weight:Bold";
                }

                if(lblCQty.Text != "" && lblOQty.Text == "")
                {
                    e.Row.Attributes.CssStyle.Value = "Background: LightBlue;color:Red;font-weight:Bold";

                }

            }
            if (lblstatus.Text == "No")
            {
                lblprim.Text = "";
                lblsec.Text = "";
                lblsstatus.Text = "";
            }
        }
    }
}