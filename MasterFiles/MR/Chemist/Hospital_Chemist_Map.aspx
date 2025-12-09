<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Hospital_Chemist_Map.aspx.cs" Inherits="MasterFiles_MR_Chemist_Hospital_Chemist_Map" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">


<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title>Hospital Chemists Map</title>
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
    <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
    <style type="text/css">
        .textalign
        {
            text-align: center;
            font-weight: bold;
        }

        .mycheckbox input[type="checkbox"]
        {
            margin-right: 7px;
        }
    </style>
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
            $('#btnGo').click(function () {
                var type = $('#<%=ddlHospitalName.ClientID%> :selected').text();
                if (type == "---Select---") { alert("Select Hospital."); $('#ddlHospitalName').focus(); return false; }
            });
        });

        function confirm_Save() {
            if (confirm('Do you want to Tag the Chemist?')) {
                if (confirm('Are you sure?')) {
                    ShowProgress();
                    return true;
                }
                else {
                    return false;
                }
            }
            else {
                return false;
            }
        }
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
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div id="Divid" runat="server"></div>
            <asp:Panel ID="pnlsf" runat="server" HorizontalAlign="Right" CssClass="marRight" Style="padding-right: 35px;">
                <asp:Label ID="lblTerrritory" runat="server" Visible="true" Font-Names="Tahoma"></asp:Label>
            </asp:Panel>
            <table id="Table1" runat="server" width="90%">
                <tr>
                    <td align="right" colspan="2">
                        <asp:Button ID="btnBack" CssClass="BUTTON" Text="Back" runat="server"
                            OnClick="btnBack_Click" />
                    </td>
                </tr>
            </table>
            <br />
            <center>
                <table align="center">
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblHos" runat="server" Text="Hospital Name" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left">
                            <asp:DropDownList ID="ddlHospitalName" runat="server" SkinID="ddlRequired" Height="24px">
                            </asp:DropDownList>&nbsp;
                        </td>
                        <td></td>
                        <td>
                            <asp:Button ID="btnGo" Width="40px" Height="25px" Text="GO" CssClass="BUTTON" runat="server"
                                OnClick="btnGo_Click" />&nbsp;
                        </td>
                        <td>
                            <asp:Button ID="btnclr" OnClick="btnclr_Click" runat="server" Width="60px" Height="25px" Text="Clear"
                                CssClass="BUTTON"></asp:Button>
                        </td>
                    </tr>
                </table>
                <br />
                <asp:Label ID="lblSelect" Text="Select Hospital & Press Go button" Font-Bold="true" runat="server" ForeColor="#A52A2A"
                    Font-Size="Medium" Font-Underline="true" Visible="false"></asp:Label>
                <br />
                <br />
                <table align="center" width="80%" border="1" cellpadding="1" cellspacing="1" style="border-collapse: collapse">
                    <tbody>
                        <tr>
                            <td align="center">
                                <asp:DataList ID="DataList1" Font-Size="9pt" HeaderStyle-BackColor="#666699" Width="88%"
                                    runat="server" RepeatDirection="Vertical" RepeatColumns="2">
                                    <HeaderStyle BorderWidth="1" BorderColor="Black" ForeColor="White" />
                                    <HeaderTemplate>
                                        <asp:Label ID="lblsln" Text="SL No" Font-Bold="true" Width="70px" runat="server"></asp:Label>
                                        <asp:Label ID="lblDocName" Text="Chemists Name" Font-Bold="true" Width="200px" runat="server"></asp:Label>
                                     <%--   <asp:Label ID="lblSpcl" Text="Speciality" Font-Bold="true" Width="100px" runat="server"></asp:Label>--%>
                                        <asp:Label ID="lblSubArea" Text="Sub Area" Font-Bold="true" Width="200px" runat="server"></asp:Label>

                                        <asp:Label ID="lbl1" Text="SL No" Font-Bold="true" Width="40px" runat="server"></asp:Label>
                                        <asp:Label ID="lbl2" Text="Chemists Name" Font-Bold="true" Width="200px" runat="server"></asp:Label>
                                        <%--<asp:Label ID="lbl3" Text="Speciality" Font-Bold="true" Width="100px" runat="server"></asp:Label>--%>
                                        <asp:Label ID="lbl4" Text="Sub Area" Font-Bold="true" Width="200px" runat="server"></asp:Label>
                                    </HeaderTemplate>
                                    <ItemStyle BackColor="White" ForeColor="Black" BorderWidth="1px" />
                                    <AlternatingItemStyle />
                                    <ItemStyle />
                                    <ItemTemplate>
                                        <%--<b></b>--%>
                                        <asp:Label ID="lblSLNO" runat="server" Width="40px" Text='<%# Container.ItemIndex+1 %>'></asp:Label>
                                        <asp:Label ID="lblDoctorsCode" runat="server" Text='<%#Eval("Chemists_Code")%>' Visible="false"></asp:Label>
                                        <asp:CheckBox ID="chkDocName" onclick="ChkFn(this)" Font-Names="Calibri" Width="200px" CssClass="mycheckbox"
                                            runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "Chemists_Name")%>' />
                                    <%--    <asp:Label ID="lblSpec" runat="server" Text='<%#Eval("Doc_Spec_ShortName")%>' Width="100px"></asp:Label>--%>
                                        <asp:Label ID="lblprd_sale" runat="server" Text='<%#Eval("territory_Name")%>' Width="200px"></asp:Label>
                                    </ItemTemplate>
                                </asp:DataList>
                            </td>
                        </tr>
                    </tbody>
                </table>
                <br />
                <asp:Button ID="btnSubmit" runat="server" Text="Save" CssClass="BUTTON" Width="70px" Visible="false"
                    Height="25px" OnClick="btnSubmit_Click" OnClientClick="return confirm_Save();" />
            </center>
        </div>
    </form>
</body>
</html>
