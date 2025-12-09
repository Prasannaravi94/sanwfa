<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.master" AutoEventWireup="true"
    CodeFile="DoctorBusinessValuewise_Entry.aspx.cs" EnableViewState="true" Inherits="DoctorBusinessEntry" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style type="text/css">
        td.stylespc
        {
            padding-bottom: 5px;
            padding-right: 5px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="Server">
    <div id="Divid" runat="server">
    </div>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript">
        $(function () {
            var $txt = $('input[id$=txtNew]');
            var $ddl = $('select[id$=ddlFieldForce]');
            var $items = $('select[id$=ddlFieldForce] option');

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
    <script type="text/javascript">
        function showLoader(loaderType) {
            if (loaderType == "Search1") {
                document.getElementById("loaderSearchddlSFCode").style.display = '';
            }
        }

        $(document).ready(function () {
            $('#<%=btnGo.ClientID%>').click(function () {
                var st1 = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (st1 == "---Select---") { alert("Select Field Force"); $('ddlFieldForce').focus(); return false; }
                var st = $('#<%=ddlMonth.ClientID%> :selected').text();
                if (st == "--Select--") { alert("Select Month"); $('ddlMonth').focus(); return false; }
            });

            $("#<%=testImg.ClientID%>").hide();
            $('#<%=linkcheck.ClientID%>').click(function () {
                window.setTimeout(function () {
                    $("#<%=testImg.ClientID%>").show();
                }, 500);
            });
        });

        var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        specialKeys.push(9); //Backspace
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1 || (keyCode == 46) && ($(this).indexOf('.') != -1));
            return ret;
        }

        function ValidateEmptyValue() {
            var gridView = document.getElementById("<%=gvDoctorBusiness.ClientID %>");
            var checkBoxes = gridView.getElementsByTagName("input");
            for (var i = 0; i < checkBoxes.length; i++) {
                if (checkBoxes[i].type == "textbox" && checkBoxes[i].value != '') {
                    args.IsValid = true;
                    return;
                }
            }
            args.IsValid = false;
        }
    </script>
    <center>
        <table>
            <tr>
                <td align="center" style="color: #8A2EE6; font-family: Verdana; font-weight: bold; text-transform: capitalize; font-size: 14px; text-align: center;">
                    <asp:Label ID="lblHead" runat="server" Text="Doctor Business Valuewise - Entry" Font-Underline="True"
                        Font-Bold="True"></asp:Label>
                </td>
            </tr>
        </table>
        <br />
    </center>
    <center>
        <table>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblFF" runat="server" Text="FieldForce Name" SkinID="lblMand"></asp:Label>
                </td>
                <td>
                    <asp:LinkButton ID="linkcheck" runat="server" OnClick="linkcheck_Click">
                            <img src="../../Images/Selective_Mgr.png" />
                    </asp:LinkButton>
                </td>
                <td>
                    <div id="testImg" runat="server">
                        <img id="Img1" alt="" src="~/Images/loading/loading19.gif" style="height: 20px;" runat="server" /><span
                            style="font-family: Verdana; color: Red; font-weight: bold;">Loading Please Wait...</span>
                    </div>
                </td>
            </tr>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblFieldForceName" runat="server" Text="FieldForce Name" Visible="false" SkinID="lblMand"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA" Visible="false"
                        ToolTip="Enter Text Here" AutoPostBack="true" OnTextChanged="txtNew_TextChanged"></asp:TextBox>
                    <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired" onchange="showLoader('Search1')"
                        OnSelectedIndexChanged="ddlFieldForce_SelectedIndexChanged" AutoPostBack="true"
                        Visible="false" Width="300px">
                    </asp:DropDownList>
                </td>
                <td>
                    <img src="../../Images/ajaxRoundLoader.gif" style="display: none;" id="loaderSearchddlSFCode" />
                </td>
            </tr>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblMonth" runat="server" Text="Month " SkinID="lblMand"></asp:Label>
                </td>
                <td align="left" class="stylespc">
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
                </td>
            </tr>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblYear" runat="server" Text="Year " SkinID="lblMand"></asp:Label>
                </td>
                <td align="left" class="stylespc">
                    <asp:DropDownList ID="ddlYear" runat="server" SkinID="ddlRequired">
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td>
                    <br />
                </td>
            </tr>
            <tr>
                <td colspan="4" align="center">
                    <asp:Button ID="btnGo" runat="server" Text="Go" Width="30px" Height="25px" CssClass="BUTTON"
                        OnClick="btnGo_Click" />&nbsp;
                    <asp:Button ID="btnClear" CssClass="BUTTON" runat="server" Width="60px"
                        Height="25px" Text="Clear" OnClick="btnClear_Click" />
                </td>
            </tr>
            <tr>
                <td>
                    <br />
                </td>
            </tr>
        </table>
        <table width="65%">
            <tr>
                <td colspan="4">
                    <asp:GridView ID="gvDoctorBusiness" runat="server" AutoGenerateColumns="false" Width="100%"
                        HorizontalAlign="Center" EmptyDataText="No Records Found" GridLines="None" CssClass="mGridImg"
                        AlternatingRowStyle-CssClass="alt" RowStyle-HorizontalAlign="Center" HeaderStyle-HorizontalAlign="Center">
                        <HeaderStyle Font-Bold="False" />
                        <SelectedRowStyle BackColor="BurlyWood" />
                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                        <Columns>
                            <asp:TemplateField HeaderText="S.No">
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text='<%# ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Doctor Name" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:Label ID="lblDoctor" runat="server" Text='<%# Eval("ListedDr_Name") %>'></asp:Label>
                                    <asp:HiddenField ID="hdnDoctor" runat="server" Value='<%# Eval("ListedDrCode") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Speciality" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:Label ID="lblSpeciality" runat="server" Text='<%# Eval("Doc_Spec_ShortName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Category" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:Label ID="lblCategory" runat="server" Text='<%# Eval("Doc_Cat_ShortName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Doctor Business Value in Rs." HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtDocBusVal" runat="server" SkinID="MandTxtBox" Width="100px"
                                        onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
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
                <td>
                    <br />
                </td>
            </tr>
            <tr>
                <td align="center" colspan="2">
                    <asp:Button ID="btnSave" runat="server" Width="120px" Text="Save" CssClass="BUTTON" OnClick="btnSave_Click"
                        OnClientClick="return ValidateEmptyValue()" Visible="false" />
                </td>
            </tr>
        </table>
    </center>
</asp:Content>
