<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Hosital_SegmentList.aspx.cs" Inherits="MasterFiles_MR_Hospital_Hospital_SegmentList" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Hospital Segment</title>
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
        .icon-invisible
        {
            visibility: hidden;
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
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
    <link href="../css/Font-Awesome-4.7.0/css/font-awesome.css" rel="stylesheet" />
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>

    <script type="text/javascript">
        function RefreshUpdatePanel() {


            //$(function () {
            var $txt = $('input[id$=txtNew]');
            var $ddl = $('select[id$=ddlSFCode]');
            var $items = $('select[id$=ddlSFCode] option');
            var item = $txt.val();

            //$txt.keyup(function () {
            //    searchDdl($txt.val());
            //});

            //function searchDdl(item) {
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
            //}

            function countItemsFound(num) {
                $("#para").empty();
                if ($txt.val().length) {
                    $("#para").html(num + " items found");
                }

            }
            //});
        }
    </script>
    <script type="text/javascript">
        function showLoader(loaderType) {
            if (loaderType == "Search1") {
                document.getElementById("loaderSearchddlSFCode").style.display = '';
            }
        }
        function checkAll(objRef) {
            var GridView = objRef.parentNode.parentNode.parentNode;
            var inputList = GridView.getElementsByTagName("input");
            for (var i = 0; i < inputList.length; i++) {

                var row = inputList[i].parentNode.parentNode;
                if (inputList[i].type == "checkbox" && objRef != inputList[i]) {
                    if (objRef.checked) {

                        inputList[i].checked = true;
                    }
                    else {

                        inputList[i].checked = false;
                    }
                }
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <asp:UpdatePanel runat="server" ID="upnlWrngCreation">
        <ContentTemplate>
            <div>
                <ucl:Menu ID="menu1" runat="server" />
                <table width="92%">
                    <tr>
                        <td align="right">
                            <asp:LinkButton ID="lnkbtnLstdrWrngCreation" runat="server" SkinID="lblMand" CommandArgument="Show"
                                OnClick="lnkbtnLstdrWrngCreation_Click"><i class="fa fa-circle icon-invisible"></i></asp:LinkButton>
                        </td>
                    </tr>
                </table>
                <br />
                <table width="80%">
                    <tr>
                        <td style="width: 9.2%" />
                        <td>
                            <asp:Button ID="btnNew" runat="server" CssClass="BUTTON" Width="60px" Height="25px"
                                Text="Add" OnClick="btnNew_Click" />&nbsp;
                            <asp:Button ID="btnBulkEdit" runat="server" CssClass="BUTTON" Width="80px" Height="25px"
                                Text="Bulk Edit" OnClick="btnBulkEdit_Click" />&nbsp;
                            <asp:Button ID="btnReactivate" runat="server" CssClass="BUTTON" Width="100px" Height="25px"
                                Text="Reactivation" OnClick="btnReactivate_Onclick" />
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
                                <asp:GridView ID="grdHos_Seg" runat="server" Width="85%" HorizontalAlign="Center"
                                    AutoGenerateColumns="false" AllowPaging="True" PageSize="10" OnRowUpdating="grdHos_Seg_RowUpdating"
                                    OnRowEditing="grdHos_Seg_RowEditing" OnRowDeleting="grdHos_Seg_RowDeleting" EmptyDataText="No Records Found"
                                    OnPageIndexChanging="grdHos_Seg_PageIndexChanging" OnRowCreated="grdHos_Seg_RowCreated"
                                    OnRowCancelingEdit="grdHos_Seg_RowCancelingEdit" OnRowCommand="grdHos_Seg_RowCommand"
                                    GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt"
                                    AllowSorting="True" OnSorting="grdHos_Seg_Sorting">
                                    <HeaderStyle Font-Bold="False" />
                                    <PagerStyle CssClass="pgr"></PagerStyle>
                                    <SelectedRowStyle BackColor="BurlyWood" />
                                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Hospital Segment Code" Visible="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblHos_Seg_Code" runat="server" Text='<%#Eval("Hos_Seg_Code")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField SortExpression="Hos_Seg_SName" HeaderStyle-Width="120px" HeaderStyle-ForeColor="white"
                                            HeaderText="Short Name" ItemStyle-HorizontalAlign="Left">
                                            <EditItemTemplate>
                                                <asp:TextBox ID="txtHos_Seg_SName" runat="server" SkinID="TxtBxAllowSymb" MaxLength="12"
                                                    Text='<%# Bind("Hos_Seg_SName") %>'></asp:TextBox>
                                            </EditItemTemplate>
                                            <ItemTemplate>
                                                <asp:Label ID="lblHos_Seg_SName" runat="server" Text='<%# Bind("Hos_Seg_SName") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField SortExpression="Hos_Seg_Name" HeaderStyle-Width="260px" HeaderStyle-ForeColor="white"
                                            HeaderText="Name" ItemStyle-HorizontalAlign="Left">
                                            <EditItemTemplate>
                                                <asp:TextBox ID="txtHos_Seg_Name" SkinID="TxtBxAllowSymb" runat="server" Width="200px"
                                                    MaxLength="100" Text='<%# Bind("Hos_Seg_Name") %>'></asp:TextBox>
                                            </EditItemTemplate>
                                            <ItemTemplate>
                                                <asp:Label ID="lblHos_SegName" runat="server" Text='<%# Bind("Hos_Seg_Name") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                 
                                     
                                        <asp:CommandField ShowHeader="True" EditText="Inline Edit" HeaderText="Inline Edit"
                                            HeaderStyle-HorizontalAlign="CENTER" ShowEditButton="True">
                                            <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                                            <ItemStyle ForeColor="DarkBlue" HorizontalAlign="Center" Font-Size="XX-Small" Font-Names="Verdana"
                                                Font-Bold="True"></ItemStyle>
                                        </asp:CommandField>
                                        <asp:HyperLinkField HeaderText="Edit" Text="Edit" ItemStyle-HorizontalAlign="Center"
                                            DataNavigateUrlFormatString="Hospital_SegmentCreation.aspx?Hos_Seg_Code={0}" DataNavigateUrlFields="Hos_Seg_Code">
                                            <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                            </ControlStyle>
                                            <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                        </asp:HyperLinkField>
                                        <asp:TemplateField HeaderText="Deactivate" ItemStyle-HorizontalAlign="Center">
                                            <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                            </ControlStyle>
                                            <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                            <ItemTemplate>
                                                <asp:LinkButton ID="lnkbutDeactivate" runat="server" CommandArgument='<%# Eval("Hos_Seg_Code") %>'
                                                    CommandName="Deactivate" OnClientClick="return confirm('Do you want to Deactivate the Segment Category');">Deactivate
                                                </asp:LinkButton>
                                                <asp:Label ID="lblimg" runat="server" Text="Deactivate" Visible="false">                                        
                                      <img src="/Images/deact1.png" alt="" width="55px" title="This Category Exists in Doctor" />
                                                </asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <%-- <asp:TemplateField HeaderText="Delete">
                            <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                            </ControlStyle>
                            <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                            <ItemTemplate>
                                <asp:LinkButton ID="lnkbutDel" runat="server" CommandArgument='<%# Eval("Doc_Cat_Code") %>'
                                    CommandName="Delete" OnClientClick="return confirm('Do you want to delete the Doctor Category');">Delete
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
            <br />
            <br />
            <div id="dvLstdrWrngCreation" runat="server" visible="false">
                <center>
                    <table width="50%" style="border: solid 1px #347C17; background-color: white; border-collapse: collapse">
                        <tr>
                            <td>
                                <label id="lblOption" style="margin-left: 10px; color: #8A2EE6; font-family: Verdana;
                                    font-weight: bold; text-transform: capitalize; font-size: 14px; text-align: center;">
                                    &nbsp;Menu List</label>
                                <br />
                                <br />
                            
                            </td>
                        </tr>
                    </table>
                    <br />
      

                </center>
            </div>
        </ContentTemplate>

    </asp:UpdatePanel>
    </form>
</body>
</html>

