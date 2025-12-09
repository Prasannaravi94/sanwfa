<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ProductCategoryList.aspx.cs"
    Inherits="MasterFiles_ProductCategoryList" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Product-Category</title>
 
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
img.likeordisklike { height: 24px; width: 24px; margin-right: 4px; }
h4.liketext { color:#F00; display:inline }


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
    <script language="javascript" type="text/javascript">
        function popUp(Product_Cat_Code,Product_Cat_Name) {
            strOpen = "rptProduct_Cat.aspx?Product_Cat_Code=" + Product_Cat_Code+"&Product_Cat_Name="+Product_Cat_Name
            window.open(strOpen, 'popWindow', 'toolbar=0,scrollbars=1,location=0,statusbar=1,menubar=0,resizable=1,width=400,height=600,left = 0,top = 0');
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
        <br />
        <table width="80%">
            <tr>
                <td style="width: 9.2%" />
                <td>
                    <asp:Button ID="btnNew" runat="server" Width="60px" Height="25px" CssClass="BUTTON"
                        Text="Add" OnClick="btnNew_Click" />&nbsp;
                    <asp:Button ID="btnBulkEdit" runat="server" Width="80px" Height="25px" CssClass="BUTTON"
                        Text="Bulk Edit" OnClick="btnBulkEdit_Click" />&nbsp;
                    <asp:Button ID="btnSlNo_Gen" runat="server" Width="80px" Height="25px" CssClass="BUTTON"
                        Text="S.No Gen" OnClick="btnSlNo_Gen_Click" />&nbsp;
                    <asp:Button ID="btnReactivate" runat="server" Width="90px" Height="25px" CssClass="BUTTON"
                        Text="Reactivation" onclick="btnReactivate_Click"  />
                </td>
                <td>
                </td>
            </tr>
        </table>
        <br />
        <table align="center" style="width: 100%">
            <tbody>
                <tr>
                    <td colspan="2" align="center">
                        <asp:GridView ID="grdProCat" runat="server" Width="85%" HorizontalAlign="Center"    
                        OnRowDataBound="grdProCat_RowDataBound"                     
                            AutoGenerateColumns="false" AllowPaging="True" PageSize="10" OnRowUpdating="grdProCat_RowUpdating"
                            OnRowEditing="grdProCat_RowEditing" OnRowDeleting="grdProCat_RowDeleting" EmptyDataText="No Records Found"
                            OnPageIndexChanging="grdProCat_PageIndexChanging" OnRowCreated="grdProCat_RowCreated"
                            OnRowCancelingEdit="grdProCat_RowCancelingEdit" OnRowCommand="grdProCat_RowCommand"
                            GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt"
                            AllowSorting="True" OnSorting="grdProCat_Sorting">
                            <HeaderStyle Font-Bold="False" />
                            <PagerStyle CssClass="pgr"></PagerStyle>
                            <SelectedRowStyle BackColor="BurlyWood" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="40px">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSNo" runat="server" Text='<%# (grdProCat.PageIndex * grdProCat.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Category Code" Visible="false">
                                    <ItemTemplate>
                                        <asp:Label ID="lblProCatCode" runat="server" Text='<%#Eval("Product_Cat_Code")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField SortExpression="Product_Cat_SName" ItemStyle-Width="120px" HeaderText="Short Name"
                                    HeaderStyle-ForeColor="white" ItemStyle-HorizontalAlign="Left">
                                  
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtProduct_Cat_SName" runat="server" SkinID="TxtBxAllowSymb" Text='<%# Bind("Product_Cat_SName") %>'></asp:TextBox>
                                        
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblProduct_Cat_SName" runat="server" Text='<%# Bind("Product_Cat_SName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField SortExpression="Product_Cat_Name" HeaderStyle-Width="220px" HeaderText="Category Name" HeaderStyle-ForeColor="white"
                                    ItemStyle-HorizontalAlign="Left" >
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtProCatName" SkinID="TxtBxAllowSymb" runat="server" MaxLength="100"
                                            Text='<%# Bind("Product_Cat_Name") %>'></asp:TextBox>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblProCatName" runat="server" Text='<%# Bind("Product_Cat_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <%--    <asp:TemplateField  HeaderText="Product Count" HeaderStyle-ForeColor="white" ItemStyle-HorizontalAlign="center">
                           
                            <ItemTemplate>
                                <asp:Label ID="lblCatCount" runat="server" Text='<%# Bind("cat_count") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                                <%--<asp:HyperLinkField DataTextField="cat_count" Target="_blank" ItemStyle-HorizontalAlign="Center" DataNavigateUrlFields="cat_count" 
                     DataNavigateUrlFormatString="rptProduct_Cat.aspx?Product_Cat_Code={0}" HeaderText="Product Count" />--%>
                                <asp:TemplateField HeaderText="No of Products" ItemStyle-HorizontalAlign="Center" HeaderStyle-Width="120px">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lnkcount" runat="server" CausesValidation="False" Text='<%# Eval("cat_count") %>'
                                         OnClientClick='<%# "return popUp(\"" + Eval("Product_Cat_Code") + "\",\"" + Eval("Product_Cat_Name")  + "\");" %>' >
                                        </asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:CommandField ShowHeader="True" EditText="Inline Edit" ItemStyle-Width="130px"
                                    HeaderText="Inline Edit" HeaderStyle-HorizontalAlign="CENTER" ShowEditButton="True">
                                    <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                                    <ItemStyle ForeColor="DarkBlue" HorizontalAlign="Center" Font-Size="XX-Small" Font-Names="Verdana"
                                        Font-Bold="True"></ItemStyle>
                                </asp:CommandField>
                                <asp:HyperLinkField HeaderText="Edit" Text="Edit" ItemStyle-Width="120px" DataNavigateUrlFormatString="ProductCategory.aspx?Product_Cat_Code={0}"
                                    DataNavigateUrlFields="Product_Cat_Code">
                                    <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                    </ControlStyle>
                                    <ItemStyle ForeColor="DarkBlue" HorizontalAlign="Center" Font-Bold="False"></ItemStyle>
                                </asp:HyperLinkField>
                                <asp:TemplateField HeaderText="Deactivate" ItemStyle-Width="130px" ItemStyle-HorizontalAlign="Center">
                                    <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                    </ControlStyle>
                                    <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lnkbutDeactivate" runat="server" CommandArgument='<%# Eval("Product_Cat_Code") %>'
                                            CommandName="Deactivate" OnClientClick="return confirm('Do you want to Deactivate the Product Category');">Deactivate
                                        </asp:LinkButton>
                                    <%--    <span style="background:url(../Images/cross.png) no repeat;">--%>
                                        <asp:Label ID="lblimg" runat="server" Text="Deactivate" Visible="false" >                                        
                                      <img src="../Images/deact1.png" alt="" width="55px" title="This Category Exists in Product" />
                                        </asp:Label> 
                                        <%-- </span>--%>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <%--    <asp:TemplateField HeaderText="Delete">
                            <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                            </ControlStyle>
                            <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                            <ItemTemplate>
                                <asp:LinkButton ID="lnkbutDel" runat="server" CommandArgument='<%# Eval("Product_Cat_Code") %>'
                                    CommandName="Delete" OnClientClick="return confirm('Do you want to delete the Product Category');">Delete
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                            </Columns>
                            <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                VerticalAlign="Middle" />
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
