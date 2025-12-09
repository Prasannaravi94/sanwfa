<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ProductList.aspx.cs" Inherits="MasterFiles_ProductList" %>
<%@ Register Src ="~/UserControl/MenuUserControl.ascx" TagName ="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title>Product Detail</title>

    <link type="text/css" rel="stylesheet" href="../css/style.css" />
     <style type="text/css">
            .modal
    {
        position: fixed;
        top: 0;
        left: 0;
        background-color: black;
        z-index: 99;
        opacity: 0.8;
        filter: alpha(opacity=80);
        -moz-opacity: 0.8;
        min-height: 100%;
        width: 100%;
    }
    .loading
    {
        font-family: Arial;
        font-size: 10pt;
        border: 5px solid #67CFF5;
        width: 200px;
        height: 100px;
        display: none;
        position: fixed;
        background-color: White;
        z-index: 999;
    }
   
   </style>
     <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
<script type="text/javascript">
    function ShowProgress() {
        setTimeout(function () {
            var modal = $('<div />');
            modal.addClass("modal");
            $('body').append(modal);
            var loading = $(".loading");
            loading.show();
            var top = Math.max($(window).height() / 2 - loading[0].offsetHeight / 2, 0);
            var left = Math.max($(window).width() / 2 - loading[0].offsetWidth / 2, 0);
            loading.css({ top: top, left: left });
        }, 200);
    }
    $('form').live("submit", function () {
        ShowProgress();
    });
</script>
<script type="text/javascript">
    $(document).ready(function () {
        //   $('input:text:first').focus();
        $('input:text').bind("keydown", function (e) {
            var n = $("input:text").length;
            if (e.which == 13) { //Enter key
                e.preventDefault(); //to skip default behavior of the enter key
                var curIndex = $('input:text').index(this);
                if ($('input:text')[curIndex].attributes['onfocus'].value != "this.style.backgroundColor='LavenderBlush'" && ($('input:text')[curIndex].value == '')) {
                    $('input:text')[curIndex].focus();
                }
                else {
                    var nextIndex = $('input:text').index(this) + 1;

                    if (nextIndex < n) {
                        e.preventDefault();
                        $('input:text')[nextIndex].focus();
                    }
                    else {
                        $('input:text')[nextIndex - 1].blur();
                        $('#btnSubmit').focus();
                    }
                }
            }
        });
        $("input:text").on("keypress", function (e) {
            if (e.which === 32 && !this.value.length)
                e.preventDefault();
        });
        $('#Btnsrc').click(function () {

            var divi = $('#<%=ddlSrch.ClientID%> :selected').text();
            var divi1 = $('#<%=ddlProCatGrp.ClientID%> :selected').text();
            if (divi1 == "---Select---") { alert(divi + "."); $('#ddlProCatGrp').focus(); return false; }

            if ($("#TxtSrch").val() == "") { alert("Product Name."); $('#TxtSrch').focus(); return false; }


        });
    }); 
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <ucl:Menu ID="menu1" runat="server" /> 
        <br />
    <table width="100%">
        <tr>
            <td style="width:7.2%" />
            <td >
                <asp:Button ID="btnNew" runat="server" CssClass="BUTTON" Width="110px" Height="25px" Text="Add Product" onClick="btnNew_Click" />&nbsp;
                <asp:Button ID="btnCreate" runat="server" CssClass="BUTTON" Width="80px" Height="25px" Text="Quick Add" onClick="btnCreate_Click" />&nbsp;
                <asp:Button ID="btnBulk" runat="server" CssClass="BUTTON" Width="110px" Height="25px" Text="Edit All Products" onClick="btnBulk_Click" />&nbsp;
               <asp:Button ID="btnSno" runat="server" CssClass="BUTTON" Width="80px" Height="25px"
                    Text="S.No Gen" onclick="btnSno_Click"  />&nbsp;
                <asp:Button ID="btnView" runat="server" CssClass="BUTTON" Width="110px" Height="25px"
                    Text="Product List" onclick="btnView_Click" />&nbsp;
                        <asp:Button ID="btnStateWiseProduct" runat="server" CssClass="BUTTON" Text="Statewise ProductMap"
                        Width="150px" Height="25px" onclick="btnStateWiseProduct_Click" />&nbsp;
                        <asp:Button ID="btnSubDivProductMap" runat="server" CssClass="BUTTON" Text="Subdivisionwise ProductMap"
                        Width="180px" Height="25px" onclick="btnSubDivProductMap_Click"/>&nbsp;
                <asp:Button ID="btnReactivate" runat="server" CssClass="BUTTON" Width="110px" Height="25px" Text="Reactivation" OnClick="btnReactivate_Click" />
                      &nbsp; <asp:Button ID="btnProdCodeChg" runat="server" CssClass="BUTTON" 
                    Width="110px" Height="25px" Text="Code Change" onclick="btnProdCodeChg_Click" />
                <%--<asp:Button ID="btnCatMap" runat="server" CssClass="BUTTON" 
                    Text="Product Cat Map" onclick="btnCatMap_Click" />--%>
               
               
            </td>            
        </tr>
      </table>
   <br />
        <table width ="50%">
         <tr >
             <td style ="width :15%" ></td>
              <td >
              
                <asp:Label ID ="lblGiftType" runat ="server" Text ="Search By"></asp:Label>
                <asp:DropDownList ID ="ddlSrch" runat ="server" SkinID ="ddlRequired" AutoPostBack ="true" 
                TabIndex ="1" OnSelectedIndexChanged ="ddlSrch_SelectedIndexChanged">
                <asp:ListItem Text ="All" Value ="1" Selected ="True" ></asp:ListItem>
                <asp:ListItem Text ="Product Name" Value ="2" ></asp:ListItem>
                <asp:ListItem Text ="Product Category" Value ="3"></asp:ListItem>
                <asp:ListItem Text ="Product Group" Value ="4" ></asp:ListItem>
                <asp:ListItem Text ="Product Brand" Value ="5"></asp:ListItem>
                <asp:ListItem Text ="Sub Division" Value ="6"></asp:ListItem>
                 <asp:ListItem Text ="State" Value ="7"></asp:ListItem>
                 

                </asp:DropDownList>
                <asp:TextBox ID ="TxtSrch" runat ="server" SkinID ="MandTxtBox" Width ="150px" CssClass ="TEXTAREA" Visible="false" ></asp:TextBox>
                <asp:DropDownList ID ="ddlProCatGrp" runat ="server" AutoPostBack ="false" OnSelectedIndexChanged ="ddlProCatGrp_SelectedIndexChanged" 
                SkinID ="ddlRequired" TabIndex ="4" Visible ="false" ></asp:DropDownList> 
              <asp:Button ID="Btnsrc" runat="server" CssClass="BUTTON" Width="30px" Height="25px"
                        Text="Go" OnClick="Btnsrc_Click" Visible="false" />
                        </td>
            </tr>
      
      </table>
   
          <table width="70%">  
         <tr>
         <td style="width:50%" />
               <td colspan="2" align="center">  
               <asp:DataList ID="dlAlpha" RepeatDirection="Horizontal" OnItemCommand="dlAlpha_ItemCommand" runat="server" Width="70%" HorizontalAlign="center">
                        <SeparatorTemplate></SeparatorTemplate>
                        <ItemTemplate>
                            <asp:LinkButton ID="lnkbtnAlpha" Font-Names="Calibri" Font-Size="14px" ForeColor="#8A2EE6" runat="server" CommandArgument = '<%#bind("Product_Detail_Name") %>' text = '<%#bind("Product_Detail_Name") %>'>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:DataList>
                </td>
            </tr>   
            </table>     
            <table width="100%" align="center">
        <tbody>    
            <tr>
                <td colspan="2" align="center">
                    <asp:GridView ID="grdProduct" runat="server" Width="85%" HorizontalAlign="Center" 
                        AutoGenerateColumns="false" AllowPaging="True" PageSize="10" EmptyDataText="No Records Found"  
                        onrowupdating="grdProduct_RowUpdating" onrowediting="grdProduct_RowEditing" 
                        onpageindexchanging="grdProduct_PageIndexChanging" OnRowCreated="grdProduct_RowCreated"
                        onrowcancelingedit="grdProduct_RowCancelingEdit" onrowcommand="grdProduct_RowCommand"           
                        GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" 
                        AlternatingRowStyle-CssClass="alt" AllowSorting="True" OnSorting="grdProduct_Sorting">
                        <HeaderStyle Font-Bold="False" />
                        <PagerStyle CssClass="gridview1"></PagerStyle>
                        <SelectedRowStyle BackColor="BurlyWood"/>
                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                        <Columns>                
                            <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Left" HeaderStyle-Width="40px">
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text='<%# (grdProduct.PageIndex * grdProduct.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                               
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Product Code" SortExpression="Product_Detail_Code" HeaderStyle-ForeColor="white" HeaderStyle-Width="100px" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblProdCode" runat="server" Text='<%#Eval("Product_Detail_Code")%>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField SortExpression="Product_Detail_Name" HeaderStyle-ForeColor="white"  HeaderStyle-Width="200px" HeaderText="Product Name" ItemStyle-HorizontalAlign="Left">
                                <EditItemTemplate> 
                                    <asp:TextBox ID="txtProName" runat="server" SkinID="TxtBxAllowSymb" MaxLength="150" Text='<%# Bind("Product_Detail_Name") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblProName" runat="server" Text='<%# Bind("Product_Detail_Name") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Left"></ItemStyle>
                            </asp:TemplateField>
                           <asp:TemplateField HeaderText="Description" ItemStyle-HorizontalAlign="Left"  HeaderStyle-Width="250px">
                                <EditItemTemplate> 
                                    <asp:TextBox ID="txtProDesc" runat="server" Width="230px" SkinID="TxtBxAllowSymb" MaxLength="250" Text='<%# Bind("Product_Description") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblProDesc" runat="server" Text='<%# Bind("Product_Description") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Left"></ItemStyle>
                            </asp:TemplateField>
                           
                            <asp:TemplateField HeaderText="Sale Unit" ItemStyle-HorizontalAlign="Left"  HeaderStyle-Width="100px">
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtSaleUn"  SkinID="TxtBxAllowSymb" Width="80px" runat="server" MaxLength="15" Text='<%# Bind("Product_Sale_Unit") %>'  onkeypress="AlphaNumeric_NoSpecialChars(event);"></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblSaleUn" runat="server" Text='<%# Bind("Product_Sale_Unit") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                              <asp:TemplateField HeaderText="No of Slides" ItemStyle-HorizontalAlign="Left">
                                                  <ItemTemplate>
                                                    <asp:Label ID="lblslide" runat="server" Text='<%# Bind("slide_count") %>'></asp:Label>
                                                </ItemTemplate>
                                                </asp:TemplateField>
                            <asp:CommandField ShowHeader="True" EditText="Inline Edit" HeaderText="Inline Edit"  HeaderStyle-Width="100px" HeaderStyle-HorizontalAlign="CENTER" 
                                    ShowEditButton="True">
                                <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                                <ItemStyle ForeColor="DarkBlue" 
                                    HorizontalAlign="Center" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                </ItemStyle>
                            </asp:CommandField>
                            <asp:HyperLinkField HeaderText="Edit" Text="Edit" ItemStyle-HorizontalAlign="Center"  HeaderStyle-Width="70px" DataNavigateUrlFormatString="ProductDetail.aspx?Product_Detail_Code={0}"
                                DataNavigateUrlFields="Product_Detail_Code">
                                <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                </ControlStyle>
                                <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                            </asp:HyperLinkField>            
                            <asp:TemplateField HeaderText="Deactivate"  HeaderStyle-Width="100px" ItemStyle-HorizontalAlign="Center">
                                <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                </ControlStyle>
                                <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                <ItemTemplate>
                                    <asp:LinkButton ID="lnkbutDeactivate" runat="server" CommandArgument='<%# Eval("Product_Detail_Code") %>'
                                        CommandName="Deactivate" OnClientClick="return confirm('Do you want to Deactivate the Product');">Deactivate
                                    </asp:LinkButton>
                                      <asp:Label ID="lblimg" runat="server" Text="Deactivate" Visible="false" >                                        
                                      <img src="../Images/deact1.png" alt="" width="55px" title="This Speciality Exists in Doctor" />
                                        </asp:Label> 
                                </ItemTemplate>
                            </asp:TemplateField>                            
                        </Columns>
                           <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                    </asp:GridView>
                </td> 
            </tr> 
        </tbody>
    </table>
         <div class="loading" align="center">
    Loading. Please wait.<br />
    <br />
    <img src="../Images/loader.gif" alt="" />
</div>
    </div>
    </form>
</body>
</html>
