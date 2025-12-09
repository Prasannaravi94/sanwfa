<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rpDoctorProductBusinessView1.aspx.cs" Inherits="MIS_Reports_dcview1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Doctor_Business_Valuewise_Entry_View</title>
    <link type="text/css" rel="stylesheet" href="../../css/repstyle.css" />
    <script language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
    </script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript" src="http://malsup.github.io/jquery.blockUI.js"></script>
    <script type="text/javascript">
        function blockUI() {
            $('#tbl').block({
                message: '<h1>Please Wait...</h1>',
                css: {
                    border: '3px solid #a00',
                    padding: '10px',
                    fontWeight: 'bold'
                }
            });
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="scrptMGR" runat="server"></asp:ScriptManager>
        <asp:UpdatePanel ID="upnl" runat="server">
            <ContentTemplate>
                <asp:Panel ID="pnlbutton" runat="server">
                    <table width="100%">
                        <tr>
                            <td width="20%"></td>
                            <td></td>
                            <td width="80%" align="center">
                                <asp:Label ID="lblProd" runat="server" Text="Listed Doctor Business Entry View"
                                    Font-Bold="True" Font-Underline="True" ForeColor="#CC33FF" SkinID="lblMand"></asp:Label>
                            </td>
                            <td align="right">
                                <table>
                                    <tr>
                                        <td>
                                            <asp:Button ID="btnPrint" runat="server" Text="Print" Font-Names="Verdana" Font-Size="10px"
                                                BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                                OnClick="btnPrint_Click" />
                                        </td>
                                        <td>
                                            <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                                BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                                OnClick="btnExcel_Click" />
                                        </td>
                                        <td>
                                            <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                                BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                                OnClientClick="RefreshParent();" OnClick="btnClose_Click" />
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                    </table>
                </asp:Panel>
                <div>
                    <center>
                        <br />
                        <br />
                    </center>
                    <center>
                        <asp:Panel ID="pnlContents" runat="server" Width="100%">
                            <div>
                                <div align="center">
                                </div>
                                <div>
                                    <table width="80%">
                                        <tbody>
                                            <tr>
                                                <td align="center">
                                                    <asp:Label ID="lblfieldname" runat="server" Font-Size="14px" Text="Fieldforce Name:" Font-Bold="true"></asp:Label>
                                                    <asp:Label ID="lblname" runat="server" SkinID="lblMand"></asp:Label>
                                                    <br />
                                                    <br />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="center">
                                                    <asp:Label ID="lblReport" runat="server" Font-Size="14px" Text="Report Based On:" Font-Bold="true"></asp:Label>
                                                    <asp:RadioButtonList ID="rbtnBased" RepeatDirection="Horizontal" runat="server" AutoPostBack="true"
                                                        OnSelectedIndexChanged="rbtnBased_SelectedIndexChanged" Onclick="blockUI();">
                                                        <asp:ListItem Value="1" Selected="True" Text=" LISTED DOCTOR BUISNESS VALUE&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                                                        <asp:ListItem Value="2" Text=" PRODUCTWISE LISTED DOCTORS&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                                                        <asp:ListItem Value="3" Text=" LISTED DOCTORWISE PRODUCTS"></asp:ListItem>
                                                    </asp:RadioButtonList>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                                <br />
                                <table width="100%" align="center">
                                    <tbody>
                                        <tr>
                                            <td align="center">
                                                <asp:Table ID="tbl" runat="server" Style="border-collapse: collapse; border: solid 1px Black; font-family: Calibri"
                                                    Font-Size="8pt" GridLines="Both" Width="70%">
                                                </asp:Table>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </asp:Panel>
                    </center>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
    </form>
</body>
</html>
