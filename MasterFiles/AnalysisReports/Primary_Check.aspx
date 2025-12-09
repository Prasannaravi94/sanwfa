<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Primary_Check.aspx.cs" Inherits="MasterFiles_AnalysisReports_Primary_Check" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Primary Check </title>
        <link type="text/css" rel="stylesheet" href="../css/style.css" />
      <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
      <script type = "text/javascript">
           var popUpObj;
           debugger
           function showstock(div_code, fmon, fyr, prod_code,prod_Name,mode) {
               //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
               popUpObj = window.open("rpt_Primary_Check_Stock.aspx?div_code=" + div_code + "&FMonth=" + fmon + "&FYear=" + fyr + "&prod_code=" + prod_code + "&prod_name=" + prod_Name + "&mode=" + mode,
            "_blank",
    "ModalPopUp," +
    "0," +
    "toolbar=no," +
    "scrollbars=yes," +
    "location=no," +
    "statusbar=no," +
    "menubar=no," +
    "addressbar=no," +
    "resizable=yes," +
    "width=800," +
    "height=600," +
    "left = 0," +
    "top = 0"
    );
               popUpObj.focus();
               //  LoadModalDiv();
               $(popUpObj.document.body).ready(function () {

                   var ImgSrc = "https://s17.postimg.org/his04fcbz/v00106.gif"


                   $(popUpObj.document.body).append('<div><p style="color:red;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:200px; height: 200px;position: fixed;top: 10%;left: 10%;"  alt="" /></div>');


               });
           }

    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <ucl:Menu ID="menu1" runat="server" />
          
            <br />
            <center>
               <asp:RadioButtonList ID="rdocheck" runat="server" RepeatDirection="Horizontal" AutoPostBack="true" OnSelectedIndexChanged="rdocheck_SelectedIndexChanged">
                            <asp:ListItem Value="1" Text = "Active Stockists&nbsp;&nbsp;&nbsp;" Selected="True"></asp:ListItem>
                            <asp:ListItem Value="2" Text = "Deactivate Stockists&nbsp;&nbsp;&nbsp;" ></asp:ListItem>
                            <asp:ListItem Value="3" Text = "Deactivate Products &nbsp;&nbsp;&nbsp;"></asp:ListItem>
                     <asp:ListItem Value="4" Text = "Deactivate FF"></asp:ListItem>
                        </asp:RadioButtonList>   
            <br />
                 <asp:Label ID="lblMonth" runat="server" Text="Month " SkinID="lblMand" ></asp:Label>
                  
                        <asp:DropDownList ID="ddlMonth" runat="server" SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Jan"></asp:ListItem>
                            <asp:ListItem Value="2" Text="Feb"></asp:ListItem>
                            <asp:ListItem Value="3" Text="Mar"></asp:ListItem>
                            <asp:ListItem Value="4" Text="Apr"></asp:ListItem>
                            <asp:ListItem Value="5" Text="May"></asp:ListItem>
                            <asp:ListItem Value="6" Text="Jun"></asp:ListItem>
                            <asp:ListItem Value="7" Text="Jul"></asp:ListItem>
                            <asp:ListItem Value="8" Text="Aug"></asp:ListItem>
                            <asp:ListItem Value="9" Text="Sep"></asp:ListItem>
                            <asp:ListItem Value="10" Text="Oct"></asp:ListItem>
                            <asp:ListItem Value="11" Text="Nov"></asp:ListItem>
                            <asp:ListItem Value="12" Text="Dec"></asp:ListItem>
                        </asp:DropDownList>
                        &nbsp;&nbsp;
                        <asp:Label ID="lblYear" runat="server" Text="Year " SkinID="lblMand"></asp:Label>
                        
                        <asp:DropDownList ID="ddlYear" runat="server" SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                        </asp:DropDownList>  &nbsp;&nbsp;
              <asp:Button ID="btnSubmit" runat="server" Text="Go" CssClass="BUTTON" 
                         Width="30px" Height="25px" OnClick="btnSubmit_Click" />
            <br />
                <br />
                <asp:GridView ID="grdStockist" runat="server" Width="80%" HorizontalAlign="Center" EmptyDataText="No Records Found"
                                        AutoGenerateColumns="False"  OnRowCreated="grdStockist_RowCreated"  OnRowDataBound="grdStockist_RowDataBound"                          
                                        GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt"                                        
                                        ShowHeader="true">
                                        <HeaderStyle Font-Bold="False" />
                                        <PagerStyle CssClass="gridview1"></PagerStyle>
                                        <RowStyle Wrap="true" />
                                        <SelectedRowStyle BackColor="BurlyWood" />
                                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                        <Columns>
                                            <asp:TemplateField HeaderText="S.No">
                                                <ControlStyle Width="90%"></ControlStyle>
                                                <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblSNo" runat="server" Text='<%#  (grdStockist.PageIndex * grdStockist.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Stockist_Code" Visible="false">                                              
                                                   <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblStockist_Code" runat="server" Text='<%# Bind("Stockist_Code") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="ERP Code" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblERP" runat="server" Text='<%# Bind("Stockist_Designation") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                               <asp:TemplateField HeaderText="Stockist Name" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblStockName" runat="server" Text='<%# Bind("Stockist_Name") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="HQ" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblHQ" runat="server" Text='<%# Bind("Territory") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="State" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblState" runat="server" Text='<%# Bind("State") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                               <asp:TemplateField HeaderText="FF Available" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblstatus" runat="server" Text='<%# Bind("status") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="Receipt as per Primary" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblprim" runat="server" Text='<%# Bind("Avail_prim") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="SS Entry Status" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblsec" runat="server" Text='<%# Bind("Avail_sec") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="PQty" Visible="false">                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblPQty" runat="server" Text='<%# Bind("P_qty") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="SQty" Visible="false">                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblSQty" runat="server" Text='<%# Bind("S_qty") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="Receipt as per Secondary" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblsstatus" runat="server" Text='<%# Bind("s_status") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                                      <asp:TemplateField HeaderText="CQty" Visible="false">                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblCQty" runat="server" Text='<%# Bind("C_qty") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="OQty" Visible="false">                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblOQty" runat="server" Text='<%# Bind("O_qty") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="CB - OB Check" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblcbob" runat="server" Text='<%# Bind("OB_status") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            </Columns>
                    </asp:GridView>

                  <asp:GridView ID="grdProduct" runat="server" Width="80%" HorizontalAlign="Center" EmptyDataText="No Records Found"
                                        AutoGenerateColumns="False"  OnRowCreated="grdProduct_RowCreated"  OnRowDataBound="grdProduct_RowDataBound"                          
                                        GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt"                                        
                                        ShowHeader="true">
                                        <HeaderStyle Font-Bold="False" />
                                        <PagerStyle CssClass="gridview1"></PagerStyle>
                                        <RowStyle Wrap="true" />
                                        <SelectedRowStyle BackColor="BurlyWood" />
                                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                        <Columns>
                                            <asp:TemplateField HeaderText="S.No">
                                                <ControlStyle Width="90%"></ControlStyle>
                                                <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblSNo" runat="server" Text='<%#  (grdProduct.PageIndex * grdProduct.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Product_Code" Visible="false">                                              
                                                   <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblProduct_Code" runat="server" Text='<%# Bind("Product_Code_SlNo") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                               <asp:TemplateField HeaderText="Product_Code2" Visible="false">                                              
                                                   <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblProduct_detail" runat="server" Text='<%# Bind("Product_Detail_Code") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="ERP Code" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblERP" runat="server" Text='<%# Bind("Sale_Erp_Code") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                               <asp:TemplateField HeaderText="Product Name" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblProdName" runat="server" Text='<%# Bind("Product_Detail_Name") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            
                                             <asp:TemplateField HeaderText="Receipt as per Primary" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblprim" runat="server" Text='<%# Bind("Avail_prim") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="Receipt as per Secondary" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblsec" runat="server" Text='<%# Bind("Avail_sec") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            </Columns>
                    </asp:GridView>
                 <asp:GridView ID="grdFF" runat="server" Width="90%" HorizontalAlign="Center" EmptyDataText="No Records Found"
                                        AutoGenerateColumns="False"  OnRowCreated="grdFF_RowCreated"  OnRowDataBound="grdFF_RowDataBound"                          
                                        GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt"                                        
                                        ShowHeader="true">
                                        <HeaderStyle Font-Bold="False" />
                                        <PagerStyle CssClass="gridview1"></PagerStyle>
                                        <RowStyle Wrap="true" />
                                        <SelectedRowStyle BackColor="BurlyWood" />
                                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                        <Columns>
                                            <asp:TemplateField HeaderText="S.No">
                                                <ControlStyle Width="90%"></ControlStyle>
                                                <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblSNo" runat="server" Text='<%#  (grdFF.PageIndex * grdFF.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="sf_code" Visible="false">                                              
                                                   <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblsf_code" runat="server" Text='<%# Bind("sf_code") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="FieldForce Name" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblsf" runat="server" Text='<%# Bind("Sf_Name") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                               <asp:TemplateField HeaderText="Desig." >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lbldes" runat="server" Text='<%# Bind("sf_Designation_Short_Name") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="HQ" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblhq" runat="server" Text='<%# Bind("Sf_HQ") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="Available Stockist" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblavi" runat="server" Text='<%# Bind("status") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="Stockist Name" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblst" runat="server" Text='<%# Bind("Stockist_Name") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Status" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="left">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblsta" runat="server" Text='<%# Bind("Stockist_Active_Flag") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="Receipt as per Primary" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblprim" runat="server" Text='<%# Bind("Avail_prim") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="SS Entry Status" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblsec" runat="server" Text='<%# Bind("Avail_sec") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="PQty" Visible="false">                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblPQty" runat="server" Text='<%# Bind("P_qty") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="SQty" Visible="false">                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblSQty" runat="server" Text='<%# Bind("S_qty") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="Receipt as per Secondary" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblsstatus" runat="server" Text='<%# Bind("s_status") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                              <asp:TemplateField HeaderText="CQty" Visible="false">                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblCQty" runat="server" Text='<%# Bind("C_qty") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="OQty" Visible="false">                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblOQty" runat="server" Text='<%# Bind("O_qty") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="CB - OB Check" >                                               
                                                 <ItemStyle BorderStyle="Solid" BorderWidth="1px"  HorizontalAlign="Center">
                                                </ItemStyle>
                                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblcbob" runat="server" Text='<%# Bind("OB_status") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            </Columns>
                    </asp:GridView>
        </center>
            <br />

        </div>
    </form>
</body>
</html>
