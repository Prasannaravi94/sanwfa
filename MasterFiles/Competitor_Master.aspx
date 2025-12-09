<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Competitor_Master.aspx.cs"
    Inherits="MasterFiles_Competitor_Master" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Competitor Master</title>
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
        .auto-style1 {
            width: 934px;
        }
    </style>
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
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
  <link type="text/css" rel="stylesheet" href="https://code.jquery.com/ui/1.10.3/themes/smoothness/jquery-ui.css" />
<script type="text/javascript" src="https://code.jquery.com/jquery-1.8.2.js"></script>
<script type="text/javascript" src="https://code.jquery.com/ui/1.10.3/jquery-ui.js"></script>
    <script type="text/javascript">
        $(function () {
            $('#<%=btnview.ClientID%>').click(function () {

               popUpObj = window.open("Competitor_View.aspx",
     "_blank",
    "ModalPopUp," +
    "toolbar=no," +
    "scrollbars=yes," +
    "location=no," +
    "statusbar=no," +
    "menubar=no," +
    "addressbar=no," +
    "resizable=yes," +
    "width=700," +
    "height=500," +
    "left = 0," +
    "top=0"
    );
            });
        })
    </script>
      <script type="text/javascript">
             $(function () {
                 $('#<%=btnOur_prd_view.ClientID%>').click(function () {

                     popUpObj = window.open("Competitor_Ourprd_View.aspx",
     "_blank",
    "ModalPopUp," +
    "toolbar=no," +
    "scrollbars=yes," +
    "location=no," +
    "statusbar=no," +
    "menubar=no," +
    "addressbar=no," +
    "resizable=yes," +
    "width=700," +
    "height=500," +
    "left = 0," +
    "top=0"
    );

                     return false;
                 });
             })
    </script>

    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript">

        $(document).ready(function () {
            //  $('input:text:first').focus();
            $('input:text').bind("keydown", function (e) {
                var n = $("input:text").length;
                if (e.which == 13) { //Enter key
                    e.preventDefault(); //to skip default behavior of the enter key
                    var curIndex = $('input:text').index(this);

                    if ($('input:text')[curIndex].value == '') {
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
            $('#btnSubmit').click(function () {
                if ($("#txtCompetitorName").val() == "") { alert("Enter Name."); $('#txtCompetitorName').focus(); return false; }

            });
        });
    </script>
 <script type="text/javascript">
     $(function () {
         var $txt = $('input[id$=txtNew]');
         var $ddl = $('select[id$=ddlcompe]');
         var $items = $('select[id$=ddlcompe] option');

         $txt.keyup(function () {
             searchDdl($txt.val());
         });

         function searchDdl(item) {
             $ddl.empty();
             var exp = new RegExp(item, "i");
             var arr = $.grep($items,
                    function (n) {
                        return exp.test($(n).text());
                    });

             if (arr.length > 0) {
                 countItemsFound(arr.length);
                 $.each(arr, function () {
                     $ddl.append(this);
                     $ddl.get(0).selectedIndex = 0;
                 }
                    );
             }
             else {
                 countItemsFound(arr.length);
                 $ddl.append("<option>No Items Found</option>");
             }
         }

         function countItemsFound(num) {
             $("#para").empty();
             if ($txt.val().length) {
                 $("#para").html(num + " items found");
             }

         }
     });
    </script>
    <style type="text/css">
    .wrap { white-space: normal; width: 80px; }
</style>

</head>
<body>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
        <br />
        <table width="100%">
            <tr>
              <%--  <td style="width: 22.2%" />--%>
                 <td style="width:12%" />
                <td class="auto-style1">
                
                    <asp:Button ID="btnComp" runat="server" CssClass="BUTTON" Width="95px" Height="25px"
                        Text="Add Competitor" OnClick="btnComp_Click" />&nbsp;
                    <asp:Button ID="btnPrd" runat="server" CssClass="BUTTON" Width="150px" Height="25px"
                        Text="Add Competitor-Products" OnClick="btnPrd_Click" />&nbsp;
                    <asp:Button ID="btnComVsPrd" runat="server" CssClass="BUTTON" Width="155px" Height="25px"
                        Text="Competitor vs Product Tag" OnClick="btnComVsPrd_Click" />&nbsp;
                    <asp:Button ID="btnAddOurprb" runat="server" CssClass="BUTTON" Width="220px" Height="25px"
                        Text="Our Product-Competitor Product Map" OnClick="btnAddOurprb_Click" />&nbsp;
                   <asp:Button ID="btnOur_prd_view" runat="server" CssClass="BUTTON" Width="220px" Height="25px"
                        Text="Our Product-Competitor Product View" 
                        onclick="btnOur_prd_view_Click" />&nbsp;
                    <asp:Button ID="btnview" runat="server" CssClass="BUTTON" Width="50px" Height="25px"
                        Text="View" />&nbsp;
                </td>
                <td>
                </td>
            </tr>
        </table>
        <br />
        <center>
            <table>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblname" runat="server" SkinID="lblMand" Visible="false" Height="18px">Competitor Name</asp:Label>
                    </td>
                    <td class="stylespc" align="left">
                    <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA" Visible="false"
            ToolTip="Enter Text Here"></asp:TextBox>
                        <asp:DropDownList ID="ddlcompe" runat="server" onblur="this.style.backgroundColor='White'" Width="200px"
                            Visible="false" onfocus="this.style.backgroundColor='#E0EE9D'" SkinID="ddlRequired"
                            AutoPostBack="true" TabIndex="7" OnSelectedIndexChanged="ddlcompe_SelectedIndexChanged">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblprd" runat="server" SkinID="lblMand" Visible="false" Height="18px">Product Name</asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:UpdatePanel ID="updatepanel1" runat="server">
                            <ContentTemplate>
                                <asp:TextBox ID="txtprd" ReadOnly="true" SkinID="TxtBoxStyle" Width="300px" runat="server"
                                    Visible="false"></asp:TextBox>
                                <asp:PopupControlExtender ID="txtprd_PopupControlExtender" runat="server" DynamicServicePath=""
                                    Enabled="True" ExtenderControlID="" TargetControlID="txtprd" PopupControlID="Panel1"
                                    OffsetY="22">
                                </asp:PopupControlExtender>
                                <asp:Panel ID="Panel1" runat="server" Height="290px" Width="305px" BorderStyle="Solid"
                                    BorderWidth="2px" Direction="LeftToRight" ScrollBars="Auto" BackColor="#CCCCCC"
                                    Style="display: none">
                                    <asp:CheckBoxList ID="Chkprd" runat="server" AutoPostBack="True" OnSelectedIndexChanged="Chkprd_SelectedIndexChanged">
                                    </asp:CheckBoxList>
                                </asp:Panel>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblcomp" runat="server" SkinID="lblMand" Visible="false" Height="18px">Competitor Name</asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:TextBox ID="txtCompetitorName" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            Visible="false" onblur="this.style.backgroundColor='White'" TabIndex="2" runat="server"
                            Width="200px" MaxLength="120" onkeypress="AlphaNumeric_NoSpecialChars(event);">
                        </asp:TextBox>
                    </td>
                    <td>
                        <asp:Button ID="btnSubmit" Visible="false" runat="server" Width="60px" Height="25px"
                            CssClass="BUTTON" Text="Add" OnClick="btnSubmit_Click" />
                    </td>
                </tr>
            </table>
        </center>
        <br />
        <table align="center" style="width: 100%">
            <tbody>
                <tr>
                    <td colspan="2" align="center">
                        <asp:GridView ID="grdCampet" runat="server" Width="65%" HorizontalAlign="Center"
                            OnRowCommand="grdCampet_RowCommand" AutoGenerateColumns="false" AllowPaging="True"
                            PageSize="10" EmptyDataText="No Records Found" OnRowCreated="grdCampet_RowCreated"
                            OnPageIndexChanging="grdCampet_PageIndexChanging" GridLines="None" CssClass="mGrid"
                            PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt" AllowSorting="True" >
                            <HeaderStyle Font-Bold="False" />
                            <PagerStyle CssClass="gridview1"></PagerStyle>
                            <SelectedRowStyle BackColor="BurlyWood" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Left" HeaderStyle-Width="60px">
                                    <ItemTemplate>
                                        
                                         <asp:Label ID="lblSNo" runat="server" Text='<%# (grdCampet.PageIndex * grdCampet.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Campetitor Code" Visible="false">
                                    <ItemTemplate>
                                        <asp:Label ID="lblComp_Sl_No" runat="server" Text='<%#Eval("Comp_Sl_No")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderStyle-Width="120px" HeaderStyle-ForeColor="white" HeaderText="Competitor Name"
                                    ItemStyle-HorizontalAlign="Left">
                                    <ItemTemplate>
                                        <asp:Label ID="lblComp_Name" runat="server" Text='<%# Bind("Comp_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:HyperLinkField HeaderText="Edit" Text="Edit" HeaderStyle-Width="120px" ItemStyle-HorizontalAlign="Center"
                                    DataNavigateUrlFormatString="Competitor_Master.aspx?Comp_Sl_No={0}&amp;Comp_Name={1}&amp;type=1"
                                    DataNavigateUrlFields="Comp_Sl_No,Comp_Name,Comp_Sl_No">
                                    <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                    </ControlStyle>
                                    <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                </asp:HyperLinkField>
                                <asp:TemplateField HeaderText="Deactivate" HeaderStyle-Width="150px" ItemStyle-HorizontalAlign="Center">
                                    <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                    </ControlStyle>
                                    <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lnkbutDeactivate" runat="server" CommandArgument='<%# Eval("Comp_Sl_No") %>'
                                            CommandName="Deactivate" OnClientClick="return confirm('Do you want to Deactivate Competitor');">Deactivate
                                        </asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                VerticalAlign="Middle" />
                        </asp:GridView>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <asp:GridView ID="grdprd" runat="server" Width="65%" HorizontalAlign="Center" AutoGenerateColumns="false"
                            OnRowCommand="grdprd_RowCommand" AllowPaging="True" PageSize="10" EmptyDataText="No Records Found"
                            OnRowCreated="grdprd_RowCreated" OnPageIndexChanging="grdprd_PageIndexChanging"
                            GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt"
                            AllowSorting="True">
                            <HeaderStyle Font-Bold="False" />
                            <PagerStyle CssClass="gridview1"></PagerStyle>
                            <SelectedRowStyle BackColor="BurlyWood" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Left" HeaderStyle-Width="60px">
                                    <ItemTemplate>
                                       
                                         <asp:Label ID="lblSNo2" runat="server" Text='<%# (grdprd.PageIndex * grdprd.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Comp_Prd_Sl_No Code" Visible="false">
                                    <ItemTemplate>
                                        <asp:Label ID="lblComp_Prd_Sl_No" runat="server" Text='<%#Eval("Comp_Prd_Sl_No")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderStyle-Width="120px" HeaderStyle-ForeColor="white" HeaderText="Competitor-Product Name"
                                    ItemStyle-HorizontalAlign="Left">
                                    <ItemTemplate>
                                        <asp:Label ID="lblComp_Prd_Name" runat="server" Text='<%# Bind("Comp_Prd_Name")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:HyperLinkField HeaderText="Edit" Text="Edit" HeaderStyle-Width="120px" ItemStyle-HorizontalAlign="Center"
                                    DataNavigateUrlFormatString="Competitor_Master.aspx?Comp_Prd_Sl_No={0}&amp;Comp_Prd_Name={1}&amp;type=2"
                                    DataNavigateUrlFields="Comp_Prd_Sl_No,Comp_Prd_Name,Comp_Prd_Sl_No">
                                    <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                    </ControlStyle>
                                    <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                </asp:HyperLinkField>
                                <asp:TemplateField HeaderText="Deactivate" HeaderStyle-Width="150px" ItemStyle-HorizontalAlign="Center">
                                    <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                    </ControlStyle>
                                    <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lnkbutDeactivate" runat="server" CommandArgument='<%# Eval("Comp_Prd_Sl_No") %>'
                                            CommandName="Deactivate" OnClientClick="return confirm('Do you want to Deactivate Product');">Deactivate
                                        </asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                VerticalAlign="Middle" />
                        </asp:GridView>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <asp:GridView ID="grdComVsprd" runat="server" Width="65%" HorizontalAlign="Center"
                            AutoGenerateColumns="false" OnRowCommand="grdComVsprd_RowCommand" AllowPaging="True"
                            PageSize="10" EmptyDataText="No Records Found" OnRowCreated="grdComVsprd_RowCreated"
                            OnPageIndexChanging="grdComVsprd_PageIndexChanging" GridLines="None" CssClass="mGrid"
                            PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt" AllowSorting="True">
                            <HeaderStyle Font-Bold="False" />
                            <PagerStyle CssClass="gridview1"></PagerStyle>
                            <SelectedRowStyle BackColor="BurlyWood" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Left" HeaderStyle-Width="60px">
                                    <ItemTemplate>
                                        
                                        <asp:Label ID="lblSNo3" runat="server" Text='<%# (grdComVsprd.PageIndex * grdComVsprd.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Sl_No" Visible="false">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSl_No" runat="server" Text='<%#Eval("Sl_No")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderStyle-Width="120px" HeaderStyle-ForeColor="white" HeaderText="Competitor Name"
                                    ItemStyle-HorizontalAlign="Left">
                                    <ItemTemplate>
                                        <asp:Label ID="lblComp_Name" runat="server" Text='<%# Bind("Comp_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderStyle-Width="120px" HeaderStyle-ForeColor="white" HeaderText="Product Tagged"
                                    ItemStyle-HorizontalAlign="Left">
                                    <ItemTemplate>
                                        <asp:Label ID="lblprd_tagged" runat="server" Text='<%# Bind("Comp_Prd_name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:HyperLinkField HeaderText="Edit" Text="Edit" HeaderStyle-Width="120px" ItemStyle-HorizontalAlign="Center"
                                    DataNavigateUrlFormatString="Competitor_Master.aspx?Sl_No={0}&amp;Comp_Prd_name_Mapp={1}&amp;Comp_Name_Mapp_id={2}&amp;type=3"
                                    DataNavigateUrlFields="Sl_No,Comp_Prd_name,Comp_Sl_No,Sl_No">
                                    <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                    </ControlStyle>
                                    <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                </asp:HyperLinkField>
                                <asp:TemplateField HeaderText="Deactivate" HeaderStyle-Width="150px" ItemStyle-HorizontalAlign="Center">
                                    <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                    </ControlStyle>
                                    <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lnkbutDeactivate" runat="server" CommandArgument='<%# Eval("Sl_No") %>'
                                            CommandName="Deactivate" OnClientClick="return confirm('Do you want to Deactivate');">Deactivate
                                        </asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>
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
