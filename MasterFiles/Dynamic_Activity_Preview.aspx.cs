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
using AjaxControlToolkit;

public partial class MasterFiles_Dynamic_Activity_Preview : System.Web.UI.Page
{
    string div_code = string.Empty;
    string Act_Id = string.Empty;
    string Act_Name = string.Empty;
    SqlDataAdapter da;
    DataSet ds;
    SqlCommand cmd;
    SqlConnection con;
    int countTimes = 1;
    protected void Page_Load(object sender, EventArgs e)
    {
        div_code = Session["div_code"].ToString();

        Act_Id = Request.QueryString["Act_Id"];
        Act_Name = Request.QueryString["Act_Name"];
        if (!Page.IsPostBack)
        {
            FillActivityScreen();
            lblact.Text = Act_Name;
            //GVFill();
        }
    }

    public void GVFill()
    {
        string constr = ConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString;
        using (SqlConnection sqlcon = new SqlConnection(constr))
        {
            sqlcon.Open();
            SqlDataAdapter sqlda = new SqlDataAdapter("select * from dynamic_customer_fixation where Division_Code='" + div_code + "' ", sqlcon);
            DataTable dtbl = new DataTable();
            sqlda.Fill(dtbl);
            grdActivity.DataSource = dtbl;
            grdActivity.DataBind();

        }

    }
    private void FillActivityScreen()
    {
        try
        {
            AdminSetup adm = new AdminSetup();
            DataSet dsAct = new DataSet();
            dsAct = adm.getActivity_screen_category(div_code, Act_Id);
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
    public void grdActivity_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            SqlConnection con = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["Ereportcon"].ConnectionString);

            if (e.Row.DataItem != null)
            {

                SqlCommand cmdgrouppara;
                SqlDataAdapter dagrouppara;
                DataTable dtgrouppara;
                string groupparaid = string.Empty;
                string fields = string.Empty;
                string fields2 = string.Empty;
                int value;

                int create_id = Convert.ToInt32(((System.Data.DataRowView)(e.Row.DataItem)).Row.ItemArray[0]);
                int categorycode = Convert.ToInt32(((System.Data.DataRowView)(e.Row.DataItem)).Row.ItemArray[3]);
                string fieldname = Convert.ToString(((System.Data.DataRowView)(e.Row.DataItem)).Row.ItemArray[5]);
                int con_id = Convert.ToInt32(((System.Data.DataRowView)(e.Row.DataItem)).Row.ItemArray[6]);
                string para = Convert.ToString(((System.Data.DataRowView)(e.Row.DataItem)).Row.ItemArray[8]);
                string groupcreationid = Convert.ToString(((System.Data.DataRowView)(e.Row.DataItem)).Row.ItemArray[17]);
                System.Web.UI.WebControls.Panel pnl = (System.Web.UI.WebControls.Panel)e.Row.FindControl("pnlView");
                System.Web.UI.WebControls.Panel pnl2 = (System.Web.UI.WebControls.Panel)e.Row.FindControl("pnlView2");


                if (con_id == 1 || con_id == 2)
                {



                    if (groupcreationid == "0")
                    {
                        System.Web.UI.WebControls.TextBox txt = new System.Web.UI.WebControls.TextBox();
                        //   txt.TextMode = TextBoxMode.MultiLine;
                        txt.MaxLength = Convert.ToInt32(para);
                        pnl.Controls.Add(txt);
                    }

                    else if (countTimes == 1)
                    //else
                    {

                        //e.Row.Cells[4].Visible = false;


                        //cmdgrouppara = new SqlCommand("select Control_Para from dynamic_customer_fixation where sl_no='" + groupcreationid + "' and division_code='" + div_code + "'", con);
                        cmdgrouppara = new SqlCommand("select a.Control_Para,b.Field_Name from dynamic_customer_fixation a join dynamic_customer_fixation b on a.cat_code=b.cat_code where a.sl_no='" + groupcreationid + "' and a.division_code='" + div_code + "'  and b.Group_Creation_ID='" + groupcreationid + "' and b.control_id='" + con_id + "'", con);

                        dagrouppara = new SqlDataAdapter(cmdgrouppara);
                        dtgrouppara = new DataTable();
                        dagrouppara.Fill(dtgrouppara);

                        if (dtgrouppara.Rows.Count == 1)
                        {
                            groupparaid = dtgrouppara.Rows[0][0].ToString();
                            fields = dtgrouppara.Rows[0][1].ToString();
                            value = Convert.ToInt32(groupparaid);
                            //value2 = Convert.ToInt32(groupparaid);


                            System.Web.UI.WebControls.Label lbl = new System.Web.UI.WebControls.Label();
                            lbl.Text = fields;
                            pnl.Controls.Add(lbl);
                            pnl.Controls.Add(new LiteralControl("<br />"));
                            //pnl.Attributes.Add("rowspan","2");

                            for (int i = 0; i < value; i++)
                            {
                                System.Web.UI.WebControls.TextBox txt = new System.Web.UI.WebControls.TextBox();
                                txt.MaxLength = Convert.ToInt32(para);
                                //txt.Width=200;

                                pnl.Controls.Add(txt);
                            }

                            pnl.Controls.Add(new LiteralControl("<br />"));
                            //e.Row.Cells[4].Attributes.Add("rowspan", "2");

                        }
                        //if ((dtgrouppara.Rows.Count > 0) && (dtgrouppara.Rows.Count < 2))
                        else
                        {
                            {
                                //foreach (DataRow rows in dtgrouppara.Rows)
                                {


                                    //fields = rows["Field_Name"].ToString();
                                    groupparaid = dtgrouppara.Rows[0][0].ToString();
                                    fields = dtgrouppara.Rows[0][1].ToString();
                                    fields2 = dtgrouppara.Rows[1][1].ToString();
                                    value = Convert.ToInt32(groupparaid);
                                    //value2 = Convert.ToInt32(groupparaid);


                                    System.Web.UI.WebControls.Label lbl = new System.Web.UI.WebControls.Label();
                                    lbl.Text = fields;
                                    pnl.Controls.Add(lbl);
                                    pnl.Controls.Add(new LiteralControl("<br />"));

                                    for (int i = 0; i < value; i++)
                                    {
                                        System.Web.UI.WebControls.TextBox txt = new System.Web.UI.WebControls.TextBox();
                                        txt.MaxLength = Convert.ToInt32(para);
                                        //txt.Width=200;

                                        pnl.Controls.Add(txt);
                                    }

                                    pnl.Controls.Add(new LiteralControl("<br />"));

                                    //e.Row.Cells[5].Visible = false;
                                    e.Row.Cells[5].Text = "&nbsp;";
                                    e.Row.Cells[5].Attributes.Add("rowspan", "2");
                                    e.Row.Cells[6].Attributes.Add("rowspan", "2");
                                    int temp = grdActivity.Columns.Count;
                                    //e.Row.Cells[7].Style.Add("border", "0");
                                    //grdActivity.Columns[5].ItemStyle.Wrap = false;
                                }
                            }


                            if (dtgrouppara.Rows.Count == 2)
                            {
                                //foreach (DataRow rows in dtgrouppara.Rows)
                                {


                                    //fields = rows["Field_Name"].ToString();
                                    //groupparaid = rows["Control_Para"].ToString();
                                    value = Convert.ToInt32(groupparaid);
                                    //value2 = Convert.ToInt32(groupparaid);


                                    System.Web.UI.WebControls.Label lbl = new System.Web.UI.WebControls.Label();
                                    lbl.Text = fields2;
                                    pnl2.Controls.Add(lbl);
                                    pnl2.Controls.Add(new LiteralControl("<br />"));

                                    for (int i = 0; i < value; i++)
                                    {
                                        System.Web.UI.WebControls.TextBox txt = new System.Web.UI.WebControls.TextBox();
                                        txt.MaxLength = Convert.ToInt32(para);
                                        //txt.Width=200;

                                        pnl2.Controls.Add(txt);
                                    }

                                    pnl2.Controls.Add(new LiteralControl("<br />"));



                                }
                            }
                        }
                        // groupparaid = dtgrouppara.Rows[0][0].ToString();
                        // value = Convert.ToInt32(groupparaid);

                        //e.Row.Cells[3].Visible = false;
                        //System.Web.UI.WebControls.Label lbl = new System.Web.UI.WebControls.Label();
                        //lbl.Text = fieldname;
                        //e.Row.Cells[2].Visible = false;




                        countTimes++;
                    }

                    else
                    {
                        e.Row.Cells[5].Visible = false;
                        e.Row.Cells[6].Visible = false;
                        //e.Row.Cells[6].Style.Add("border-color", "white");
                    }
                }

                else if (con_id == 14)
                {


                    //cmdgrouppara = new SqlCommand("select Field_Name from dynamic_customer_fixation  where sl_no='" + groupcreationid + "' and division_code='" + div_code + "'  and control_id='" + con_id + "'", con);
                    //dagrouppara = new SqlDataAdapter(cmdgrouppara);
                    //dtgrouppara = new DataTable();
                    //dagrouppara.Fill(dtgrouppara);
                    //groupparaid = dtgrouppara.Rows[0][0].ToString();


                    //e.Row.Cells[5].Text = "&nbsp;";

                    System.Web.UI.WebControls.Label lbl = new System.Web.UI.WebControls.Label();
                    lbl.Text = fieldname;
                    lbl.Width = 300;
                    lbl.Style["FONT-SIZE"] = "10pt";
                    lbl.Style["color"] = "#262729";
                    pnl.Controls.Add(lbl);
                }

                else if (con_id == 3)
                {

                    System.Web.UI.WebControls.TextBox txt = new System.Web.UI.WebControls.TextBox();
                    txt.TextMode = TextBoxMode.MultiLine;
                    txt.MaxLength = Convert.ToInt32(para);
                    pnl.Controls.Add(txt);
                }

                else if (con_id == 4)
                {


                    System.Web.UI.WebControls.TextBox txtDate = new System.Web.UI.WebControls.TextBox();
                    //txtd.ID = "txtid";
                    //txtDate.ID = "txtDate" + create_id;
                    //CalendarExtender myCalExt = new CalendarExtender();
                    //myCalExt.ID = "Calendar1";
                    //myCalExt.TargetControlID = "txtDate" + create_id;
                    //myCalExt.Format = "MM/dd/yyyy";
                    //myCalExt.PopupPosition = CalendarPosition.BottomLeft;
                    //pnl.Controls.Add(txtDate);
                    txtDate.Width = 100;
                    txtDate.CssClass = "FDate";
                    pnl.Controls.Add(txtDate);
                }
                else if (con_id == 5)
                {
                    System.Web.UI.WebControls.TextBox txtDate = new System.Web.UI.WebControls.TextBox();
                    System.Web.UI.WebControls.TextBox txtDate2 = new System.Web.UI.WebControls.TextBox();
                    Label lbl = new Label();
                    lbl.Text = " : ";
                    txtDate.Width = 100;
                    txtDate.CssClass = "FDate";
                    txtDate2.Width = 100;
                    txtDate2.CssClass = "TDate";
                    pnl.Controls.Add(txtDate);
                    pnl.Controls.Add(lbl);
                    pnl.Controls.Add(txtDate2);
                }
                else if (con_id == 6)
                {
                    DropDownList rbl = new DropDownList();
                    DropDownList rbl2 = new DropDownList();
                    Label lbl = new Label();
                    lbl.Text = " : ";
                    for (int index = 1; index <= 24; index++)
                    {
                        rbl.Items.Add(index.ToString("00"));
                    }
                    for (int index1 = 1; index1 <= 60; index1++)
                    {
                        rbl2.Items.Add(index1.ToString("00"));
                    }
                    pnl.Controls.Add(rbl);
                    pnl.Controls.Add(lbl);
                    pnl.Controls.Add(rbl2);
                }
                else if (con_id == 7)
                {
                    DropDownList rbl = new DropDownList();
                    DropDownList rbl2 = new DropDownList();
                    DropDownList rbl3 = new DropDownList();
                    DropDownList rbl4 = new DropDownList();
                    Label lbl = new Label();
                    Label lbl2 = new Label();
                    Label lbl3 = new Label();
                    lbl.Text = " : ";
                    lbl2.Text = " : ";
                    lbl3.Text = " : ";
                    for (int index = 1; index <= 24; index++)
                    {
                        rbl.Items.Add(index.ToString("00"));
                    }
                    for (int index1 = 1; index1 <= 60; index1++)
                    {
                        rbl2.Items.Add(index1.ToString("00"));
                    }
                    for (int index = 1; index <= 24; index++)
                    {
                        rbl3.Items.Add(index.ToString("00"));
                    }
                    for (int index1 = 1; index1 <= 60; index1++)
                    {
                        rbl4.Items.Add(index1.ToString("00"));
                    }
                    pnl.Controls.Add(rbl);
                    pnl.Controls.Add(lbl);
                    pnl.Controls.Add(rbl2);
                    pnl.Controls.Add(lbl3);
                    pnl.Controls.Add(rbl3);
                    pnl.Controls.Add(lbl2);
                    pnl.Controls.Add(rbl4);
                }
                else if (con_id == 8)
                {
                    ds = new DataSet();
                    DropDownList rbl = new DropDownList();
                    if (para == "Mas_Product_Brand")
                    {
                        cmd = new SqlCommand("select top(20) Product_Brd_Code,Product_Brd_Name from Mas_Product_Brand where Division_code='" + div_code + "'  ", con);
                    }
                    else if (para == "Mas_Gift")
                    {
                        cmd = new SqlCommand("select top(20) Gift_Code,Gift_Name from Mas_Gift where Division_code='" + div_code + "' and Gift_Active_Flag=0  ", con);
                    }
                    else if (para == "Mas_Product_Detail")
                    {
                        cmd = new SqlCommand("select top(20) Product_Detail_Code,Product_Detail_Name from Mas_Product_Detail where Division_code='" + div_code + "' and Product_Active_Flag=0  ", con);
                    }
                    else if (para == "Mas_ListedDr")
                    {
                        cmd = new SqlCommand("select top(10) ListedDrCode,ListedDr_Name from Mas_ListedDr where Division_code='" + div_code + "' and ListedDr_Active_Flag=0  ", con);
                    }
                    else if (para == "Mas_Chemists")
                    {
                        cmd = new SqlCommand("select top(20) Chemists_Code,Chemists_Name from Mas_Chemists where Division_code='" + div_code + "' and Chemists_Active_Flag=0  ", con);
                    }
                    else if (para == "mas_subdivision")
                    {
                        cmd = new SqlCommand("select subdivision_code,subdivision_name from mas_subdivision where Div_Code='" + div_code + "' and SubDivision_Active_Flag=0  ", con);
                    }
                    else if (para == "Mas_Doc_SubCategory")
                    {
                        cmd = new SqlCommand("select top(20) Doc_SubCatCode,Doc_SubCatName from Mas_Doc_SubCategory where Division_code='" + div_code + "' and Doc_SubCat_ActiveFlag=0  ", con);
                    }
                    else if (para == "Mas_Stockist")
                    {
                        cmd = new SqlCommand("select top(20) Stockist_Code,Stockist_Name from Mas_Stockist where Division_code='" + div_code + "' and Stockist_Active_Flag=0  ", con);
                    }
                    else if (para == "Mas_Hospital")
                    {
                        cmd = new SqlCommand("select top(20) Hospital_Code,Hospital_Name from Mas_Hospital where Division_code='" + div_code + "' and Hospital_Active_Flag=0   ", con);
                    }
                    da = new SqlDataAdapter(cmd);

                    da.Fill(ds);
                    rbl.DataSource = ds;
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        rbl.DataValueField = ds.Tables[0].Columns[0].ColumnName;
                        rbl.DataTextField = ds.Tables[0].Columns[1].ColumnName;
                        rbl.DataBind();
                    }
                    pnl.Controls.Add(rbl);

                }
                else if (con_id == 9)
                {

                    ListBox rbl = new ListBox();
                    rbl.ID = "lst";
                    rbl.SelectionMode = ListSelectionMode.Multiple;

                    rbl.Width = 200;
                    if (para == "Mas_Product_Brand")
                    {
                        cmd = new SqlCommand("select top(20) Product_Brd_Code,Product_Brd_Name from Mas_Product_Brand where Division_code='" + div_code + "'  ", con);
                    }
                    else if (para == "Mas_Gift")
                    {
                        cmd = new SqlCommand("select top(20) Gift_Code,Gift_Name from Mas_Gift where Division_code='" + div_code + "' and Gift_Active_Flag=0  ", con);
                    }
                    else if (para == "Mas_Product_Detail")
                    {
                        cmd = new SqlCommand("select top(20) Product_Detail_Code,Product_Detail_Name from Mas_Product_Detail where Division_code='" + div_code + "' and Product_Active_Flag=0  ", con);
                    }
                    else if (para == "Mas_ListedDr")
                    {
                        cmd = new SqlCommand("select top(10) ListedDrCode,ListedDr_Name from Mas_ListedDr where Division_code='" + div_code + "' and ListedDr_Active_Flag=0  ", con);
                    }
                    else if (para == "Mas_Chemists")
                    {
                        cmd = new SqlCommand("select top(20) Chemists_Code,Chemists_Name from Mas_Chemists where Division_code='" + div_code + "' and Chemists_Active_Flag=0  ", con);
                    }
                    else if (para == "mas_subdivision")
                    {
                        cmd = new SqlCommand("select subdivision_code,subdivision_name from mas_subdivision where Div_Code='" + div_code + "' and SubDivision_Active_Flag=0  ", con);
                    }
                    else if (para == "Mas_Doc_SubCategory")
                    {
                        cmd = new SqlCommand("select top(20) Doc_SubCatCode,Doc_SubCatName from Mas_Doc_SubCategory where Division_code='" + div_code + "' and Doc_SubCat_ActiveFlag=0  ", con);
                    }
                    else if (para == "Mas_Stockist")
                    {
                        cmd = new SqlCommand("select top(20) Stockist_Code,Stockist_Name from Mas_Stockist where Division_code='" + div_code + "' and Stockist_Active_Flag=0  ", con);
                    }
                    else if (para == "Mas_Hospital")
                    {
                        cmd = new SqlCommand("select top(20) Hospital_Code,Hospital_Name from Mas_Hospital where Division_code='" + div_code + "' and Hospital_Active_Flag=0   ", con);
                    }
                    da = new SqlDataAdapter(cmd);

                    ds = new DataSet();
                    da.Fill(ds);
                    rbl.DataSource = ds;
                    rbl.DataValueField = ds.Tables[0].Columns[0].ColumnName;
                    rbl.DataTextField = ds.Tables[0].Columns[1].ColumnName;
                    rbl.DataBind();
                    pnl.Controls.Add(rbl);
                }
                else if (con_id == 10)
                {

                    System.Web.UI.WebControls.FileUpload txt = new System.Web.UI.WebControls.FileUpload();

                    pnl.Controls.Add(txt);
                }
                else if (con_id == 11)
                {
                    ds = new DataSet();
                    DropDownList rbl = new DropDownList();
                    Label lbl = new Label();
                    System.Web.UI.WebControls.TextBox txt = new System.Web.UI.WebControls.TextBox();
                    lbl.Text = "  ";
                    txt.Width = 50;
                    var dt = new System.Data.DataTable("dt");

                    // create fields
                    dt.Columns.Add("val", typeof(int));
                    dt.Columns.Add("currency", typeof(string));


                    // insert row values
                    dt.Rows.Add(new Object[]{
                0,
                "--Select--"
           });
                    dt.Rows.Add(new Object[]{
                1,
                "Rs"
           });
                    dt.Rows.Add(new Object[]{
                2,
                "Dollar"
           });
                    dt.Rows.Add(new Object[]{
               3,
                "Euro"
           });
                    dt.Rows.Add(new Object[]{
                4,
                "Yen"
           });

                    rbl.DataSource = dt;
                    rbl.DataValueField = "val";
                    rbl.DataTextField = "currency";
                    rbl.DataBind();
                    pnl.Controls.Add(rbl);
                    pnl.Controls.Add(lbl);
                    pnl.Controls.Add(txt);


                }
                else if (con_id == 12)
                {

                    if (groupcreationid == "0")
                    {
                        ds = new DataSet();
                        DropDownList rbl = new DropDownList();

                        cmd = new SqlCommand("select Mas_Sl_No,Customized_Name from Mas_Customized_Table_Cus where Division_code='" + div_code + "' and Name_Tables='" + para.Trim() + "' and Active_Flag=0 ", con);
                        da = new SqlDataAdapter(cmd);

                        da.Fill(ds);
                        rbl.DataSource = ds;
                        if (ds.Tables[0].Rows.Count > 0)
                        {
                            rbl.DataValueField = ds.Tables[0].Columns[0].ColumnName;
                            rbl.DataTextField = ds.Tables[0].Columns[1].ColumnName;
                            rbl.DataBind();
                        }
                        pnl.Controls.Add(rbl);
                    }

                    else
                    {

                        cmdgrouppara = new SqlCommand("select a.Control_Para,b.Field_Name from dynamic_customer_fixation a join dynamic_customer_fixation b on a.cat_code=b.cat_code where a.sl_no='" + groupcreationid + "' and a.division_code='" + div_code + "'  and b.Group_Creation_ID='" + groupcreationid + "' ", con);

                        dagrouppara = new SqlDataAdapter(cmdgrouppara);
                        dtgrouppara = new DataTable();
                        dagrouppara.Fill(dtgrouppara);

                        groupparaid = dtgrouppara.Rows[0][0].ToString();
                        fields = dtgrouppara.Rows[0][1].ToString();
                        fields2 = dtgrouppara.Rows[1][1].ToString();
                        value = Convert.ToInt32(groupparaid);


                        System.Web.UI.WebControls.Label lbl = new System.Web.UI.WebControls.Label();
                        lbl.Text = fields;
                        pnl.Controls.Add(lbl);

                        for (int i = 0; i < value; i++)
                        {

                            ds = new DataSet();
                            DropDownList rbl = new DropDownList();

                            cmd = new SqlCommand("select Mas_Sl_No,Customized_Name from Mas_Customized_Table_Cus where Division_code='" + div_code + "' and Name_Tables='" + para.Trim() + "' and Active_Flag=0 ", con);
                            da = new SqlDataAdapter(cmd);

                            da.Fill(ds);
                            rbl.DataSource = ds;
                            if (ds.Tables[0].Rows.Count > 0)
                            {
                                rbl.DataValueField = ds.Tables[0].Columns[0].ColumnName;
                                rbl.DataTextField = ds.Tables[0].Columns[1].ColumnName;
                                rbl.DataBind();
                            }
                            rbl.Width = 170;
                            pnl.Controls.Add(rbl);


                            e.Row.Cells[5].Text = "&nbsp;";
                            e.Row.Cells[5].Attributes.Add("rowspan", "2");
                            e.Row.Cells[6].Attributes.Add("rowspan", "2");

                        }
                        if (dtgrouppara.Rows.Count == 2)
                        {

                            System.Web.UI.WebControls.Label lbl2 = new System.Web.UI.WebControls.Label();
                            lbl2.Text = fields2;
                            pnl2.Controls.Add(lbl2);

                            for (int i = 0; i < value; i++)
                            {
                                System.Web.UI.WebControls.TextBox txt = new System.Web.UI.WebControls.TextBox();

                                pnl2.Controls.Add(txt);
                            }

                            pnl2.Controls.Add(new LiteralControl("<br />"));
                            //e.Row.Cells[6].Style["border-color"] = "white";
                        }


                    }
                }
                else if (con_id == 13)
                {
                    ds = new DataSet();
                    ListBox rbl = new ListBox();
                    rbl.ID = "lst";
                    rbl.SelectionMode = ListSelectionMode.Multiple;

                    rbl.Width = 200;

                    cmd = new SqlCommand("select Mas_Sl_No,Customized_Name from Mas_Customized_Table_Cus where Division_code='" + div_code + "' and Name_Tables='" + para.Trim() + "' and Active_Flag=0 ", con);
                    da = new SqlDataAdapter(cmd);

                    da.Fill(ds);
                    rbl.DataSource = ds;
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        rbl.DataValueField = ds.Tables[0].Columns[0].ColumnName;
                        rbl.DataTextField = ds.Tables[0].Columns[1].ColumnName;
                        rbl.DataBind();
                    }
                    pnl.Controls.Add(rbl);
                }
            }
        }
    }
}