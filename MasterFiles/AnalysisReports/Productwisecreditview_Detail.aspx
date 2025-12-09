
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Productwisecreditview_Detail.aspx.cs"
    Inherits="Productwisecreditview_Detail" %>

<%@ Register Src="~/UserControl/pnlMenu.ascx" TagName="Menu3" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link type="text/css" rel="stylesheet" href="../../css/repstyle.css" />
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript">
        function PrintPanel() {
            var panel = document.getElementById("pnlContents");
            var printWindow = window.open('', '', 'height=400,width=800');
            printWindow.document.write('<html><head>');
            printWindow.document.write('</head><body >');
            printWindow.document.write(panel.innerHTML);
            printWindow.document.write('</body></html>');
            printWindow.document.close();
            setTimeout(function () {
                printWindow.print();
            }, 500);
            return false;
        }
    </script>
    <script language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
    </script>
    <script type="text/javascript">
        $(function () {
            $('#btnExcel').click(function () {
                //var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                //location.href = url
                //return false
                //var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                //location.href = url
                //return false

                var myBlob = new Blob([pnlContents.innerHTML], { type: 'application/vnd.ms-excel' });
                var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                var a = document.createElement("a");
                document.body.appendChild(a);
                a.href = url;
                a.download = "Productwisecreditview_Detail.xls";
                a.click();
                setTimeout(function () { window.URL.revokeObjectURL(url); }, 0);
                return false;
            })
        })
    </script>
    <style type="text/css">
        .rptCellBorder
        {
            border: 1px solid;
            border-color: #999999;
        }
        
        .remove
        {
            text-decoration: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div id="Divid" runat="server">
        </div>
    <div>
        <asp:Panel ID="pnlbutton" runat="server">
            <table width="100%">
                <tr>
                    <td width="20%">
                    </td>
                    <td align="right">
                        <table>
                            <tr>
                                <td>
                                    <asp:Button ID="btnPrint" runat="server" Text="Print" Font-Names="Verdana" Font-Size="10px" OnClientClick="return PrintPanel();"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"/>
                                </td>
                                <td>
                                    <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px" />
                                </td>
                                <td style="display:none">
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
    </div>
    <asp:Panel ID="pnlContents" runat="server" Width="100%">
        <div>
            <div align="center">
                <%--<asp:Label ID="lblHead" Text="Product Exposure Analysis" SkinID="lblMand" Font-Underline="true"
                runat="server"></asp:Label>--%>
            </div>
            <div>
                <center>
                    <div align="center">
                        <asp:Label ID="lblHead" runat="server" Text="Product Wise Credit View" Font-Underline="True"
                            Font-Names="Calibri" Font-Bold="True" Font-Size="12pt"></asp:Label>
                    </div>
                    <br />
                    <div align="center">
                        <table style="width:100%">
                            <tr>
                                <td style="width:60%" align="center">
                                    <asp:Label ID="lblfldfrcenm" runat="server" Text="Fieldforce Name" Font-Underline="True"
                                    Font-Names="Calibri" Font-Bold="True" Font-Size="12pt"></asp:Label>
                                </td>
                                <td style="width:20%"><asp:Label ID="lblmon" runat="server" Text="Month" Font-Underline="True"
                                    Font-Names="Calibri" Font-Bold="True" Font-Size="12pt"></asp:Label></td>
                                <td style="width:20%"><asp:Label ID="lblyr" runat="server" Text="Year" Font-Underline="True"
                                    Font-Names="Calibri" Font-Bold="True" Font-Size="12pt"></asp:Label></td>
                            </tr>
                        </table>
                        </div>
                </center>
            </div>
            <br />
            <table width="100%" align="center">
                <tbody>
                    <tr>
                        <td align="center">
                            <asp:Panel ID="Panel1" runat="server">
                                <table width="95%">
                                    <caption>
                                        <asp:GridView ID="GrdFixation" runat="server" AlternatingRowStyle-CssClass="alt"
                                            AutoGenerateColumns="true" CssClass="mGrids" EmptyDataText="No Records Found"
                                            GridLines="Both" HorizontalAlign="Center" BorderWidth="1" OnRowCreated="GrdFixation_RowCreated"
                                            OnRowDataBound="GrdFixation_RowDataBound" ShowHeader="False" Width="90%" Font-Names="calibri"
                                            Font-Size="Small">
                                            <HeaderStyle Font-Bold="False" />
                                            <PagerStyle CssClass="pgr" />
                                            <SelectedRowStyle BackColor="BurlyWood" />
                                            <AlternatingRowStyle CssClass="alt" />
                                            <RowStyle HorizontalAlign="left" VerticalAlign="Middle" Font-Size="11px" Font-Names="calibri" />
                                            <Columns>
                                            </Columns>
                                            <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" BorderStyle="Solid"
                                                BorderWidth="2" Font-Bold="True" ForeColor="Black" Height="5px" HorizontalAlign="Center"
                                                VerticalAlign="Middle" />
                                        </asp:GridView>
                                    </caption>
                                </table>
                            </asp:Panel>
                            <%-- <asp:Table ID="tbl"  runat="server" Style="border-collapse: collapse;  border: solid 1px Black;
                                 font-family: Calibri" Font-Size="8pt" GridLines="Both" Width="95%">
                            </asp:Table>--%>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
    </asp:Panel><center>
        <asp:Label ID="lbldsp" runat="server" Text="" Font-Underline="True"
                                    Font-Names="Calibri" Font-Bold="True" Font-Size="12pt"></asp:Label></center>
        <script language="javascript">
            function showresult(tURL) {
                var x = screen.width;
                var y = screen.height;
                x = x - 250;
                y = y - 200;
                newsarticle = eval('window.open (tURL,"Result","location=no,memubar=no,Height=' + y + ',Width=' + x + ',resizable=no,scrollbars=yes,titlebar=no,toolbar=no,Left=0,top=0")');
                newsarticle.focus();
            }
</script>
    </form>
</body>
</html>
