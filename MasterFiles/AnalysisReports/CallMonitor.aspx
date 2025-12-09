<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CallMonitor.aspx.cs" Inherits="MasterFiles_AnalysisReports_CallMonitor" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <center>
        <asp:Panel ID="pnlContents" runat="server">
            <div align="center">
                <asp:Label ID="lblHead" runat="server" Text="Missed Doctor List for the Month of "
                    Font-Underline="True" Font-Bold="True" ForeColor="Green" Font-Size="12pt"></asp:Label>
                <br />
                <asp:Label ID="lblsubhead" runat="server" Font-Underline="True" Visible="false" Font-Bold="True"
                    Font-Size="9pt"></asp:Label>
            </div>
            <br />
            <br />
            <div>
                <asp:DataList ID="dtdoctor" runat="server" BackColor="Gray" BorderColor="#666666"
                    BorderStyle="None" BorderWidth="1px" CellPadding="3" CellSpacing="2" Font-Names="Verdana"
                    Font-Size="Small" GridLines="Both" RepeatColumns="10" RepeatDirection="Horizontal">
                    <FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />
                    <HeaderStyle BackColor="#333333" Font-Bold="True" Font-Size="Large" ForeColor="White"
                        HorizontalAlign="Center" VerticalAlign="Middle" />
                    <HeaderTemplate>
                        Visit Based</HeaderTemplate>
                    <ItemStyle BackColor="White" ForeColor="Black" Width="100px" Height="80px" HorizontalAlign="Center"
                        BorderWidth="1px" />
                    <ItemTemplate>
                        <asp:Label ID="lblDName" runat="server" Font-Size="9pt" Font-Names="Calibri" Text='<%# Eval("ListedDr_Name") %>'> </asp:Label>
                        <br />
                        <asp:Label ID="lblcat" runat="server" Font-Size="9pt" ForeColor="Red" Font-Bold="true"
                            Font-Names="Calibri" Text='<%# Eval("Doc_Cat_ShortName") %>'></asp:Label>
                        <br />
                        <asp:Label ID="lbldate" runat="server" Font-Size="9pt" ForeColor="BlueViolet" Font-Bold="true"
                            Font-Names="Calibri" Text='<%# Eval("date") %>'></asp:Label>
                    </ItemTemplate>
                </asp:DataList>
            </div>
            <br />
            <br />
        </asp:Panel>
    </center>
    <table style="margin-left: 130px">
        <tr>
            <td>
                <asp:Table ID="tbl" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both">
                </asp:Table>
            </td>
            <td>
                <br />
            </td>
            <td>
                <br />
            </td>
            <td style="vertical-align: top">
                <asp:Table ID="tblhq" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both">
                </asp:Table>
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
