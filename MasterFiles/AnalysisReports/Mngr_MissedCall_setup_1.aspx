<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Mngr_MissedCall_setup_1.aspx.cs" Inherits="MIS_Reports_Mngr_MissedCall_setup_1" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>
<html xmlns="http://www.w3.org/1999/xhtml">
<style type="text/css">
    .gridview1 {
        background-color: #666699;
        border-style: none;
        padding: 2px;
        margin: 2% auto;
    }

        .gridview1 a {
            margin: auto 1%;
            border-style: none;
            border-radius: 50%;
            background-color: #444;
            padding: 5px 7px 5px 7px;
            color: #fff;
            text-decoration: none;
            -o-box-shadow: 1px 1px 1px #111;
            -moz-box-shadow: 1px 1px 1px #111;
            -webkit-box-shadow: 1px 1px 1px #111;
            box-shadow: 1px 1px 1px #111;
        }

            .gridview1 a:hover {
                background-color: #1e8d12;
                color: #fff;
            }

        .gridview1 td {
            border-style: none;
        }

        .gridview1 span {
            background-color: #ae2676;
            color: #fff;
            -o-box-shadow: 1px 1px 1px #111;
            -moz-box-shadow: 1px 1px 1px #111;
            -webkit-box-shadow: 1px 1px 1px #111;
            box-shadow: 1px 1px 1px #111;
            border-radius: 50%;
            padding: 5px 7px 5px 7px;
        }
</style>
<head id="Head1" runat="server">
    <title>Missed Call Setup</title>
    <link type="text/css" rel="stylesheet" href="../css/style.css" />

    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>


</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div id="Divid" runat="server"></div>
            <div>

                <br />

                <center>
      <table>
    <tr>
    <td align="left" class="stylespc">
     <%--<h2 class="text-center" style="border-bottom: none">Missed Call - Setup</h2>--%>
            </tr>
    </table>
    </center>
                <br />
                <table width="100%" align="center">
                    <tbody>
                        <tr>
                            <td  align="center">
                                <asp:GridView ID="grdTP_Calander" runat="server" AutoGenerateColumns="False" CssClass="mGrid" EmptyDataText="No Records Found" HeaderStyle-BackColor="#0097AC"
                                    Font-Size="9pt" HorizontalAlign="Center" AllowSorting="True"
                                    Width="85%">
                                    <%--<asp:GridView ID="grdTP_Calander" runat="server" AlternatingRowStyle-CssClass="alt" 
                                AutoGenerateColumns="False" CssClass="mGrid" EmptyDataText="No Records Found" 
                                GridLines="Both" HorizontalAlign="Left"  BorderWidth="1"
                              Width="90%" Font-Names="Tahoma" Font-Size="Smaller">--%>
                                    <HeaderStyle ForeColor="White" BorderWidth="1" Height="30px" />
                                    <RowStyle BorderWidth="1" />

                                    <Columns>

                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-BackColor="#0097AC" ItemStyle-HorizontalAlign="Center">
                                            <ControlStyle Width="40%" />
                                            <HeaderTemplate></HeaderTemplate>
                                            <ItemTemplate>
                                                <asp:Label ID="lblSNo" runat="server" Text="<%#  ((GridViewRow)Container).RowIndex + 1 %>"></asp:Label>
                                            </ItemTemplate>
                                            <HeaderStyle BackColor="#0097AC"></HeaderStyle>
                                            <ItemStyle HorizontalAlign="Center"></ItemStyle>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Manager Name" HeaderStyle-BackColor="#0097AC"
                                            ItemStyle-HorizontalAlign="Left" Visible="true">
                                            <ControlStyle Width="80%" />
                                            <ItemTemplate>
                                                <asp:Label ID="lblSF_Name" HeaderStyle-BackColor="#0097AC" runat="server" Text='<%# Bind("sf_name") %>'></asp:Label>
                                            </ItemTemplate>
                                            <HeaderStyle BackColor="#0097AC"></HeaderStyle>
                                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderStyle-BackColor="#0097AC"
                                            HeaderText="HQ" ItemStyle-HorizontalAlign="Left" Visible="true">
                                            <ControlStyle Width="70%" />
                                            <ItemTemplate>
                                                <asp:Label ID="lblSF_HQ" runat="server" Text='<%# Bind("Sf_HQ") %>'></asp:Label>
                                            </ItemTemplate>
                                            <HeaderStyle BackColor="#0097AC"></HeaderStyle>
                                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderStyle-BackColor="#0097AC"
                                            HeaderText="Designation" ItemStyle-HorizontalAlign="Left" Visible="true">
                                            <ControlStyle Width="80%" />
                                            <ItemTemplate>
                                                <asp:Label ID="lblDG" runat="server" Text='<%# Bind("sf_Designation_Short_Name") %>'></asp:Label>
                                            </ItemTemplate>
                                            <HeaderStyle BackColor="#0097AC"></HeaderStyle>
                                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderStyle-BackColor="#0097AC" HeaderText="Base Level Tagging"
                                            ItemStyle-HorizontalAlign="Center">
                                            <ControlStyle Width="95%" />
                                            <ItemTemplate>
                                                <asp:DropDownList ID="sf_code" runat="server" DataSource="<%# Filltagging() %>"
                                                    DataTextField="sf_name" DataValueField="sf_code" CssClass="nice-select">
                                                </asp:DropDownList>
                                            </ItemTemplate>
                                            <HeaderStyle BackColor="#0097AC"></HeaderStyle>
                                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderStyle-BackColor="#0097AC" HeaderText="sf_code" Visible="false"
                                            ItemStyle-HorizontalAlign="Left">
                                            <ControlStyle Width="70%" />
                                            <ItemTemplate>
                                                <asp:Label ID="lblsf_code" runat="server" Text='<%# Bind("sf_code") %>'></asp:Label>
                                            </ItemTemplate>
                                            <HeaderStyle BackColor="#0097AC"></HeaderStyle>
                                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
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
                <center>
      <table>
    <tr>
    <td align="left" class="stylespc">
    <asp:Button ID="btnsave" CssClass="savebutton" runat="server"
                        Text="Save" OnClick="btnSave_Click" BackColor="#E1CFFF" />
            </tr>
    </table>
    </center>
                <div class="loading" align="center">
                    Loading. Please wait.<br />
                    <br />
                    <img src="../Images/loader.gif" alt="" />
                </div>
            </div>
        </div>
    </form>
</body>
</html>
