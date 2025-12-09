<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.master" AutoEventWireup="true" CodeFile="deletesam.aspx.cs" Inherits="MasterFiles_AnalysisReports_deletesam" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .ddl
        {
            border:1px solid #1E90FF;
           border-radius:4px;
            margin:2px;
         
            
                      -webkit-appearance: none; 
        width:230px;
       background-image:url('css/download%20(2).png');
            background-position:88px;
            background-position:88px;
            background-repeat:no-repeat;
            text-indent: 0.01px;/*In Firefox*/
            text-overflow: '';/*In Firefox*/
        }
        .dd
        {
            border:1px solid #1E90FF;
           border-radius:4px;
            margin:2px;
            width: 70px;
         
         
            
                     
         background-image:url('css/download%20(2).png');
            background-position:88px;
            background-repeat:no-repeat;
            text-indent: 0.01px;/*In Firefox*/
            text-overflow: '';/*In Firefox*/
        }
        .ddl1
        {
           
            border:1px solid #1E90FF;
             border-radius:5px;
                      -webkit-appearance: none; 
      width: 190px;
    height: 21px;
    font:bold;
         background-image:url('Images/arrow_sort_d.gif');
          
            background-repeat:no-repeat;
            text-indent: 0.01px;/*In Firefox*/
            text-overflow:
            
        }
        #effect
        {
            width: 180px;
            height: 160px;
            padding: 0.4em;
            position: relative;
            overflow: auto;
        }
        .textbox
        {
            width: 185px;
            height: 14px;
        }
        body
        {
            font-size: 62.5%;
        }
        td.stylespc
        {
            padding-bottom: 5px;
            padding-right: 5px;
        }
        .style1
        {
            width: 195px;
        }
        .style2
        {
            width: 232px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server"><ucl:Menu ID="menu" runat="server" />
    <link type="text/css" href="../../css/Report.css" rel="Stylesheet" />
    <link type="text/css" href="../../css/multiple-select.css" rel="Stylesheet" />
    <script type="text/javascript" src="../../JsFiles/jquery.effects.core.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery.effects.blind.js"></script>
    <script type="text/javascript" src="../../JsFiles/multiple-select.js"></script>
    <%--<script type="text/javascript">
        function valit() {
            //            $("#lstFieldForce").css('display', 'none');
            //document.getElementById("lstFieldForce").options.length = 0;
            var select = document.getElementById("lstFieldForce");
                        var length = select.options.length;
                        for (i = 0; i < length; i++) {
                            select.options[i] = null;
                        }
        }
    </script>--%>
    <script language="javascript" type="text/javascript">
        function valitt(parameters) {
            $(document).ready(function () {
                $("#dialog-box").dialog({
                    autoOpen: false,
                    modal: true
                });

                $(".btnSave").click(function (e) {
                    var currentElem = $(this);
                    $("#dialog-box").dialog({
                        buttons: {
                            "Confirm": function () {
                                currentElem.remove()
                            },
                            "Cancel": function () {
                                $(this).dialog("close");
                            }
                        }
                    });

                    $("#dialog-box").dialog("open");
                });
            });
    }
    </script>
    <script language="javascript" type="text/javascript">
        $(function () {
            $("#effect").hide();
            //run the currently selected effect
            function runEffect() {
                //get effect type from
                if (!($('#effect').is(":visible"))) {
                    //run the effect
                    $("#effect").show('blind', 200);
                }
                else {
                    $("#effect").hide('blind', 200);
                }
            };

            //set effect from select menu value
            $("#ddlArrow").click(function () {
                runEffect();
                return false;
            });


            $(document).click(function (e) { if (($('#effect').is(":visible"))) { $("#effect").hide('blind', 1000); } });

            $('#effect').click(function (e) {
                e.stopPropagation();
            });
        });

        function autoCompleteEx_ItemSelected(sender, args) {
            __doPostBack(sender.get_element().name, "");
        }

        function SubmitForm() {

            var ddlYear = document.getElementById('<%=ddlYear.ClientID%>');
            var ddlMonth = document.getElementById('<%=ddlMonth.ClientID%>');

            if (ddlYear.selectedIndex == 0) {
                alert("Please select Year!!");
                ddlYear.focus();
                return false;
            }
            else if (ddlMonth.selectedIndex == 0) {
                alert("Please select Month!!");
                ddlMonth.focus();
                return false;
            }

            //document.getElementById('ctl00_MainContent_btnHdn').click();
            var clickButton = document.getElementById("<%= btnHdn.ClientID %>");

            var table = document.getElementById("<%= data.ClientID %>");
            if (table != null) {
                var rowCount = table.rows.length;
                var prodVal = '';
                var prodName = '';
                for (var i = 1; i < rowCount; i++) {
                    var row = table.rows[i];

                    var label = row.getElementsByTagName('span');
                    //alert(chkbox[0].value);
                    var txt = row.getElementsByTagName('input');
                    //alert(txt[1].value);


                    //                    if (txt[1].value == "") {
                    //                        alert("Ente Product Quantity!!");
                    //                        txt[1].focus();
                    //                        return false;
                    //                    }

                    if (prodVal == "") {

                        prodVal = txt[0].value + '|' + label[0].innerHTML + '|' + txt[1].value;
                        prodName = label[0].innerHTML + '(' + txt[1].value + ')';
                    }
                    else {
                        prodVal = prodVal + "," + txt[0].value + '|' + label[0].innerHTML + '|' + txt[1].value;
                        prodName = prodName + "," + label[0].innerHTML + '(' + txt[1].value + ')';
                    }
                    //chkbox[0].value = 0;
                    //txt[1].value = "";
                }

                //                document.getElementById("<%= hdnProdCode.ClientID %>").value = prodVal;
                //                document.getElementById("<%= hdnProdName.ClientID %>").value = prodName;
                //document.getElementById('lblProd').value = prodVal;

            }
            else {
                var table = document.getElementById("ctl00_MainContent_tbl");
                var rowCount = table.rows.length;

                for (var i = 0; i < rowCount; i++) {
                    var row = table.rows[i];
                    var chkbox = row.getElementsByTagName('select');
                    //alert(chkbox[0].value);
                    var txt = row.getElementsByTagName('input');
                    var lbl = row.getElementsByTagName('span');
                    //alert(chkbox);
                    //                    if (txt[0].checked) {
                    //                        if (txt[1].value == "") {
                    //                            alert('Enter Product Quantity');
                    //                            txt[1].focus();
                    //                            return false;
                    //                        }
                    //                    }
                }
            }

            clickButton.click();
        }

        function Validate() {
            //          
            var ddlYear = document.getElementById('<%=ddlYear.ClientID%>');
            var ddlMonth = document.getElementById('<%=ddlMonth.ClientID%>');
            var rdoProduct = document.getElementsByName('<%=rdoProduct.ClientID%>');
            //var divProducts = document.getElementById('<%=divProducts.ClientID%>');
            //var btnSave = document.getElementById('<%=btnSave.ClientID%>');
            var rdoSelected = '';

            //            if (lstFieldForce.selectedIndex == -1) {
            //                alert("select the FieldForce!!");
            //                lstFieldForce.focus();
            //                return false;
            //            }
            //            else if (lstBaseLevel.selectedIndex == -1) {
            //                alert("select the BaseLevel!!");
            //                lstBaseLevel.focus();
            //                return false;
            //            }
            if (ddlYear.selectedIndex == 0) {
                alert("select Year!!");
                ddlYear.focus();
                return false;
            }
            else if (ddlMonth.selectedIndex == 0) {
                alert("select Month!!");
                ddlMonth.focus();
                return false;
            }

            //if (divProducts.length > 0) {
            //divProducts.style.display = 'block';
            //}

            //btnSave.style.display = 'block';
            //this.GetAllProducts();
            //return false;
        }

        function GetAllProducts() {
            var list = document.getElementById("<% =rdoProduct.ClientID %>"); //Cleint ID of RadioButtonList
            var rdbtnLstValues = list.getElementsByTagName("input");

            var divProducts = document.getElementById('<%=divProducts.ClientID%>');

            //if (divProducts.length > 0) {
            divProducts.style.display = 'block';
            //}

            var Checkdvalue = '';
            for (var i = 0; i < rdbtnLstValues.length; i++) {
                if (rdbtnLstValues[i].checked) {
                    Checkdvalue = rdbtnLstValues[i].value;
                    break;
                }
            }
        }

     

        

    </script>
    <script language="javascript" type="text/javascript">
        function ValidateDelete() {
            var lstFieldForce = document.getElementById('<%=ddlFieldForce.ClientID%>');
            var lstBaseLevel = document.getElementById('<%=ddlMR.ClientID%>');
            var ddlYear = document.getElementById('<%=ddlYear.ClientID%>');
            var ddlMonth = document.getElementById('<%=ddlMonth.ClientID%>');
            var rdoSelected = '';

            if (lstFieldForce.selectedIndex == 0) {
                alert("Please select FieldForce!!");
                lstFieldForce.focus();
                return false;
            }
         
             if (ddlYear.selectedIndex == 0) {
                alert("Please select Year!!");
                ddlYear.focus();
                return false;
            }
            else if (ddlMonth.selectedIndex == 0) {
                alert("Please select Month!!");
                ddlMonth.focus();
                return false;
            }
            else {
                return confirm('Do you want to delete Sample(s)?') && confirm('Are you sure want to delete permanently?');
            }
        }
    </script>
    <center>
        <table>
            <tr>
                <td align="center" style="color: #8A2EE6; font-family: Verdana; font-weight: bold;
                    text-transform: capitalize; font-size: 14px; text-align: center;">
                    <asp:Label ID="lblHead" runat="server" Text=" Sample Despatch-Delete" Font-Underline="True"
                        Font-Bold="True" BorderStyle="None" Font-Names="Andalus" Font-Size="20px"></asp:Label>
                </td>
            </tr>
        </table>
    </center>
    <br />
    <center>
     
        <table>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblFieldForceName" runat="server" Text="FieldForce Name" 
                        SkinID="lblMand" Font-Bold="True"></asp:Label>
                </td>
                <td align="left">
                     <asp:DropDownList ID="ddlFieldForce" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlFieldForce_SelectedIndexChanged" CssClass="ddl"
                            SkinID="ddlRequired"></asp:DropDownList>
                    <asp:DropDownList ID="ddlFFType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlFFType_SelectedIndexChanged" Visible="False"
                            SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="Alphabetical"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Team" Selected="True"></asp:ListItem>
                        </asp:DropDownList>
                </td><td>
                        <asp:DropDownList ID="ddlAlpha" runat="server" AutoPostBack="true" 
                            OnSelectedIndexChanged="ddlAlpha_SelectedIndexChanged" SkinID="ddlRequired">
                        </asp:DropDownList>
                       
                        
                        <asp:DropDownList ID="ddlSF" runat="server" SkinID="ddlRequired" Visible="false">
                        </asp:DropDownList><td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td>
  
                  

                </td>
            </tr>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="Label1" runat="server" Text="Base Level" SkinID="lblMand" Visible="False"
                        Font-Bold="True"></asp:Label>
                </td>
                <td class="stylespc" style="width: 170px">
                     <asp:DropDownList ID="ddlMR" runat="server" SkinID="ddlRequired" CssClass="ddl" Visible="False"
                         >
                        </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblYear" runat="server" Text="Year" SkinID="lblMand" 
                        Font-Bold="True"></asp:Label>
                </td>
                <td align="left" class="stylespc" style="width:50px">
                    <asp:DropDownList ID="ddlYear" runat="server"  SkinID="ddlrequired"
                        CssClass="dd" Font-Bold="True" >
                        <asp:ListItem Value="0" Text="--Select----"></asp:ListItem>
                        
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblMonth" runat="server" Text="Month" SkinID="lblMand" 
                        Font-Bold="True"></asp:Label>
                </td>
                <td align="left" class="stylespc" style="width:70px">
                    <asp:DropDownList ID="ddlMonth" runat="server"  SkinID="ddlrequired"
                        CssClass="dd" Font-Bold="True">
                       <asp:ListItem Value="0" Text="--Select---"></asp:ListItem>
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
                </td>
            </tr>
            <tr>
                <td>
                    <asp:Label ID="lblProd" runat="server" Text="Product" SkinID="lblMand" 
                        Font-Bold="True"></asp:Label>
                </td>
                <td align="left" class="style2">
                <table><tr><td >  <asp:RadioButtonList ID="rdoProduct" runat="server" 
                        RepeatDirection="Horizontal" CellSpacing="2" CellPadding="2" width="230px"
                        Font-Bold="True">
                      <asp:ListItem Value="All" Text="All Product wise"  Selected="True"></asp:ListItem>
                    </asp:RadioButtonList></td></tr></table>
                  
                </td>
            </tr>
            <tr>
                <td>
                    <br />
                </td>
            </tr>
            <tr>
               
              <td align="center" class="style2" >
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; &nbsp;
                    <%--<asp:ImageButton ID="btnGo" runat="server" ImageUrl="~/Images/bt2.png"  
                        Width="65px" Height="30px"   OnClientClick="return Validate();" 
                        onclick="btnGo_Click1" />--%>
                        <asp:Button ID="btnGo" runat="server" Text="Go" CssClass="BUTTON" 
                        OnClientClick="return Validate();"  onclick="btnGo_Click1" />
                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                  <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="BUTTON" OnClick="btnDelete_Click" OnClientClick="return ValidateDelete()" />
                </td><td  class="style2" style="padding-bottom:9px;">
                    
                    <asp:LinkButton ID="LinkButton1" runat="server" Font-Bold="True" 
                        Font-Names="Aparajita" Font-Size="Medium" onclick="LinkButton1_Click" 
                        OnClientClick="valit()">Clear List</asp:LinkButton>
                    
                </td>
            </tr>
           
            <tr>
                <td colspan="4" align="center" style="padding-top:20px;">
                    <div id="divProducts" runat="server">
                       
                        <table>
                            <tr>
                                <td>
                              
                                    <%--<asp:GridView ID="gvSampleProducts" runat="server" AutoGenerateColumns="false" CssClass="mGrid"
                                        Width="100%" Visible="false">
                                        <Columns>
                                          <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="20px" HeaderStyle-ForeColor="white" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Product Name" HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="Left"
                                                HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblProducts" runat="server" Text='<%# Eval("Product_Detail_Name") %>'></asp:Label>
                                                    <asp:HiddenField ID="hdnProducts" runat="server" Value='<%# Eval("Product_Detail_Code") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Product_Sale_Unit" HeaderText="Pack" HeaderStyle-ForeColor="White"
                                                HeaderStyle-HorizontalAlign="Center" />
                                            <asp:TemplateField HeaderText="Despatch Qty" HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="Center"
                                                HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtQuantity" runat="server" Width="50px"></asp:TextBox>
                                                    <asp:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" FilterType="Numbers" TargetControlID="txtQuantity">
                                                    </asp:FilteredTextBoxExtender>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>--%>


                                    
                                </td>
                            </tr>
                        </table>
                          
                    </div>
                </td>
            </tr></table>
            <table align ="center"><tr><td style="padding-left:90px;"><asp:DataList ID="data" runat="server"  Font-Size="9pt" HeaderStyle-BackColor="#666699" Width="104%"
             RepeatDirection="Vertical" Visible="false" RepeatColumns="2"
         >
             <HeaderStyle  ForeColor="White"  BorderWidth="1px" BorderColor="black"  />
            <HeaderTemplate>
              <asp:Label ID="lblsln" Text="SL No" Font-Bold="true" Width="60px"  runat="server"></asp:Label>
                <asp:Label ID="lblDocVisit" Text="Product Name" Font-Bold="true" Width ="95px"  runat="server"></asp:Label>
                <asp:Label ID="lblunit" Text="Pack" Font-Bold="true" Width="60px"  runat="server"></asp:Label>
                <asp:Label ID="qty" runat="server" Text="Despatch Qty" Font-Bold="true" Width="67px"  ></asp:Label>
                &nbsp&nbsp&nbsp
               <%--   <asp:Label ID="lbl1" Text="SL No" Font-Bold="true" Width="60px"  runat="server" Visible="false"></asp:Label>--%>
              
            
                    <asp:Label ID="Label2" Text="SL No" Font-Bold="true" Width="60px"  runat="server"></asp:Label>
                <asp:Label ID="lbl2" Text="Product Name" Font-Bold="true" Width ="95px"  runat="server"></asp:Label>
                <asp:Label ID="lbl3" Text="Pack" Font-Bold="true"  runat="server" Width ="68px"  ></asp:Label>
                 <asp:Label ID="qty1" runat="server" Text="Despatch Qty" Font-Bold="true" Width="80px"  ></asp:Label>
                </HeaderTemplate>
            <ItemStyle BackColor="White" ForeColor="Black" BorderWidth="1px" />
            <AlternatingItemStyle  />
            <ItemStyle  />  
             <AlternatingItemStyle BackColor="Gainsboro">
</AlternatingItemStyle>      
            <ItemTemplate >


            <b></b>
            <table><tr><td> <asp:Label id="lblSLNO" runat="server" Width="50px" Text='<%# Container.ItemIndex+1 %>' ></asp:Label></td>
         
            <%--   <asp:CheckBox ID="chkCatName" onclick="ChkFn(this)" Font-Names="Calibri" Width="200px" CssClass="mycheckbox"
               runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "Product_Detail_Name")%>' />&nbsp&nbsp&nbsp&nbsp&nbsp--%>
               <b></b>
              <td><asp:Label ID="lblProducts" runat="server" Text='<%# Eval("Product_Code") %>' Width="110px"></asp:Label>&nbsp&nbsp 
               <%--<asp:HiddenField ID="HiddenField1" runat="server" Value='<%# Eval("Product_Detail_Code") %>' />--%></td>    





                                                  
             
             <b></b>
             <td>  <asp:Label ID="lblprd_sale" runat="server" Text='<%#Eval("Product_Sale_Unit")%>' width="60px" ></asp:Label>&nbsp&nbsp&nbsp
</td>
              
           
           <%-- <asp:TemplateField HeaderText="Despatch Qty" HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="Center"
                                                HeaderStyle-HorizontalAlign="Center">--%>
         
                                              
                                               <td> <%--<asp:TextBox ID="txtQuantity" runat="server" Width="40px" CssClass="ddl" Text='<%#Eval("Despatch_Qty")%>' MaxLength="4"></asp:TextBox>
                                                    <asp:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" FilterType="Numbers" TargetControlID="txtQuantity">
                                                    </asp:FilteredTextBoxExtender>--%>
                                                   <asp:Label ID="Label3" runat="server" Text='<%#Eval("Despatch_Qty")%>'  Width="40px"></asp:Label>
                                                    </td>   </tr></table>
                                                 
                                                </ItemTemplate>
                                            <%--</asp:TemplateField>--%>
          <%--   <asp:TemplateField HeaderText="Product Name" HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="Left"
                                                HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblProducts" runat="server" Text='<%# Eval("Product_Detail_Name") %>'></asp:Label>
                                                   
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Product_Sale_Unit" HeaderText="Pack" HeaderStyle-ForeColor="White"
                                                HeaderStyle-HorizontalAlign="Center" />--%>
                    <%--               
                     <FooterTemplate>
<asp:Label Visible='<%#bool.Parse((data.Items.Count==0).ToString())%>' runat="server" ID="lblNoRecord" Text="No Record Found!"></asp:Label>
</FooterTemplate>--%>


                                    </asp:DataList></td></tr> <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional" >
              <ContentTemplate>
                                    <tr><td>  <asp:Label ID="lblMessage" 
                        runat="server"   Font-Bold="True" Font-Size="20px"></asp:Label> </td></tr></ContentTemplate>
</asp:UpdatePanel></table>
            <table>
            <tr><td>&nbsp&nbsp&nbsp</td></tr>
            
            <tr>
                <td colspan="4" align="center">
                    <asp:Button ID="btnSave" runat="server" Text="Delete"     OnClientClick="return confirm('Are you sure to delete?'); " onclick="btnSave_Click2"
                        CssClass="BUTTON" Visible="false" />
                    <%--<asp:ImageButton ID="btnSave" runat="server"   Width="65px" Height="30px" 
                        Visible="false" ImageUrl="~/Images/del.png"    
                      OnClientClick="return confirm('Are you sure to delete?'); " onclick="btnSave_Click2" />--%>
                    <asp:Button ID="btnHdn" runat="server" Text="Hidden" Style="display: none;" 
                     />
                    <asp:HiddenField ID="hdnProdCode" runat="server"></asp:HiddenField>
                    <asp:HiddenField ID="hdnProdName" runat="server"></asp:HiddenField>
                    <asp:HiddenField ID="hdnProducts" runat="server"></asp:HiddenField>
                    <asp:HiddenField ID="hdnProductPack" runat="server"></asp:HiddenField>
                </td>
            </tr>
        </table>
    </center>

    <link href="../../css/multiple-select.css" rel="stylesheet" type="text/css" />
    <script src="../../JsFiles/multiple-select.js" type="text/javascript"></script>
    
    <%--<link type="text/css" href="css/multiple-select.css" rel="Stylesheet" />
    <script type="text/javascript" src="JsFiles/multiple-select.js"></script>--%>
    
    
</asp:Content>

