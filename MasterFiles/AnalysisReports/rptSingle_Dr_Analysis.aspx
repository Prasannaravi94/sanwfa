<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptSingle_Dr_Analysis.aspx.cs"
    Inherits="MasterFiles_AnalysisReports_rptSingle_Dr_Analysis" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script type="text/javascript">
        function PrintPanel() {
            var panel = document.getElementById("<%=pnlContents.ClientID %>");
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
    <script type="text/javascript">
        $(function () {
            $('#btnExcel').click(function () {
                var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                location.href = url
                return false
            })
        })
    </script>
    <script type="text/javascript" language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
    </script>
    <style type="text/css">
        .clp
        {
            border-collapse: collapse;
        }
    </style>
    <link type="text/css" rel="stylesheet" href="../../css/repstyle.css" />
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <table width="100%">
            <tr>
                <td width="80%">
                </td>
                <td align="right">
                    <table>
                        <tr>
                            <td>
                                <asp:Button ID="btnPrint" runat="server" Text="Print" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                    OnClientClick="return PrintPanel();" />
                            </td>
                            <td>
                                <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px" />
                            </td>
                            <td>
                                <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                    OnClientClick="RefreshParent()" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
        <asp:Panel ID="pnlContents" runat="server">
            <center>
                <div align="center">
                    <asp:Label ID="lblHead" runat="server" Text="Coverage Analysis for the month of "
                        Font-Underline="True" Font-Bold="True" Font-Names="Verdana" Font-Size="11pt"></asp:Label>
                    <br />
                    <asp:Label ID="LblForceName" runat="server" Font-Bold="True" Font-Names="Verdana"
                        Font-Size="9pt"></asp:Label>
                </div>
            </center>
            <br />
            <center>
                <asp:Panel ID="pnlCount" runat="server">
                    <asp:Table ID="Table1" runat="server" BorderStyle="Solid" Width="90%" BorderWidth="1"
                        CssClass="clp" CellSpacing="3" CellPadding="3" BackColor="White">
                        <%-- <asp:TableHeaderRow>
                            <asp:TableHeaderCell ColumnSpan="4">
                                <asp:Label ID="lbltrans" runat="server" Text="Listed Doctor Details" Font-Names="Verdana"
                                    Font-Bold="true" Font-Size="12px" ForeColor="DarkGreen"></asp:Label>
                            </asp:TableHeaderCell>
                        </asp:TableHeaderRow>--%>
                        <asp:TableRow>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblListed" runat="server" Text="Doctor Name:" Font-Size="14px" Font-Bold="true"></asp:Label></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblName" runat="server" Font-Bold="true" ForeColor="Green" Font-Size="15px" Font-Names="Verdana"></asp:Label></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblAddr" runat="server" Text="Address:" Font-Size="14px" Font-Bold="true"></asp:Label></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblAddress" runat="server"  Font-Bold="true" ForeColor="BlueViolet" Font-Names="Verdana"></asp:Label></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblmobile" runat="server" Text="Mobile:" Font-Size="14px" Font-Bold="true"></asp:Label></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblmob" runat="server" Font-Bold="true" ForeColor="BlueViolet" Font-Names="Verdana"></asp:Label></asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblemail" runat="server" Text="Email ID:" Font-Size="14px" Font-Bold="true"></asp:Label></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblEm" runat="server" Font-Bold="true" ForeColor="BlueViolet" Font-Names="Verdana"></asp:Label></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblHos" runat="server" Text="Hospital Address:" Font-Size="14px" Font-Bold="true"></asp:Label></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblHospital" runat="server" Font-Bold="true" ForeColor="BlueViolet"
                                    Font-Names="Verdana"></asp:Label></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblCate" runat="server" Text="Category:" Font-Size="14px" Font-Bold="true"></asp:Label></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblCat" runat="server" Font-Bold="true" ForeColor="BlueViolet" Font-Names="Verdana"></asp:Label></asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblSpec" runat="server" Text="Speciality:" Font-Size="14px" Font-Bold="true"></asp:Label></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblSpc" runat="server" Font-Bold="true" ForeColor="BlueViolet" Font-Names="Verdana"></asp:Label></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="Label1" runat="server" Text="Class:" Font-Size="14px" Font-Bold="true"></asp:Label></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblcls" runat="server" Font-Bold="true" ForeColor="BlueViolet" Font-Names="Verdana"></asp:Label></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="Label3" runat="server" Text="Qualification:" Font-Size="14px" Font-Bold="true"></asp:Label></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="100px" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblqua" runat="server" Font-Bold="true" ForeColor="BlueViolet" Font-Names="Verdana"></asp:Label></asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell BorderWidth="1"   HorizontalAlign="Left">
                             <asp:Label ID="Label6" runat="server" Text="Campaign Name:" Font-Size="14px" Font-Bold="true"></asp:Label></asp:TableCell>
                                                       <asp:TableCell BorderWidth="1" Width="100px" ColumnSpan="5" Height="35px" HorizontalAlign="Left">
                                <asp:Label ID="lblcampaign" runat="server" Font-Bold="true" ForeColor="BlueViolet" Font-Names="Verdana"></asp:Label></asp:TableCell>
                        </asp:TableRow>
                    </asp:Table>
                </asp:Panel>
                <br />
                      <hr style="width:90%;"/>
                <br />
                <center>
                    <asp:Label ID="lblvisit" runat="server" Text="Visit Details - Datewise" Font-Bold="true"
                        Font-Size="16px" ForeColor="BlueViolet"></asp:Label>
                </center>
                <br />
                <asp:Panel ID="Panel2" runat="server">
                    <asp:GridView ID="GrdFixation" runat="server" AlternatingRowStyle-CssClass="alt"
                        AutoGenerateColumns="true" CssClass="mGrids" EmptyDataText="No Records Found"
                        GridLines="Both" HorizontalAlign="Center" BorderWidth="1" ShowHeader="False"
                        Width="90%" Font-Names="calibri" Font-Size="Small" OnRowDataBound="GrdFixation_RowDataBound"
                        OnRowCreated="GrdFixation_RowCreated">
                        <HeaderStyle Font-Bold="False" />
                        <PagerStyle CssClass="pgr" />
                        <SelectedRowStyle BackColor="BurlyWood" />
                        <AlternatingRowStyle CssClass="alt" />
                        <RowStyle HorizontalAlign="left" VerticalAlign="Middle" Font-Size="Small" Font-Names="calibri" />
                        <Columns>
                        </Columns>
                        <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" BorderStyle="Solid"
                            BorderWidth="2" Font-Bold="True" ForeColor="Black" Height="5px" HorizontalAlign="Center"
                            VerticalAlign="Middle" />
                    </asp:GridView>
                </asp:Panel>
                   <br />

                <hr style="width:90%;" />
                <br />

                <center>
                    <asp:Label ID="Label2" runat="server" Text="Product Detailed and Sampled" Font-Bold="true"
                        Font-Size="16px" ForeColor="BlueViolet"></asp:Label>
                </center>
                <br />
                <asp:Table ID="tblProduct" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                    Width="90%">
                </asp:Table>
                    <br />

                <hr style="width:90%;"/>
                <br />
                <center>
                    <asp:Label ID="Label5" runat="server" Text="Input Given" Font-Bold="true" Font-Size="16px" ForeColor="BlueViolet"></asp:Label>
                </center>
                <br />
                <asp:Table ID="tblInput" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                    Width="90%">
                </asp:Table>
                 <br />

                <hr style="width:90%"/>
                <br />
                <center>
                    <asp:Label ID="Label4" runat="server" Text="Listed drwise Remarks / Call Feedback"
                        Font-Bold="true" Font-Size="16px" ForeColor="BlueViolet"></asp:Label>
                </center>
                <br />
                <asp:Table ID="tblFeed" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                    Width="90%">
                </asp:Table>
                  <br />

                <hr style="width:90%"/>
                <br />
                <center>
                    <asp:Label ID="lblLst" runat="server" Text="Listed Drs Visit - Productwise" Font-Bold="true"
                        Font-Size="16px" ForeColor="BlueViolet"></asp:Label>
                </center>
                <br />
                <asp:Table ID="tblLstProd" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                    Width="90%">
                </asp:Table>
                   <br />

                <hr style="width:90%"/>
                <br />
                <center>
                    <asp:Label ID="lblChemist" runat="server" Text="Supportive Chemist" Font-Bold="true"
                       Font-Size="16px" ForeColor="BlueViolet"></asp:Label>
                </center>
                <br />
                <asp:Table ID="tblChemist" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                    Width="90%">
                </asp:Table>

             <br />
                   <hr style="width:90%;"/>
                <br />
                <center>
                    <asp:Label ID="lblRcpa" runat="server" Text="RCPA Details" Font-Bold="true"
                       Font-Size="16px" ForeColor="BlueViolet"></asp:Label>
                </center>
                <br />
                <asp:Table ID="tblRCPA" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                    Width="90%">
                </asp:Table>

                 <br />
                       <hr style="width:90%;"/>
                <br />
                <center>
                    <asp:Label ID="lblcrm" runat="server" Text="CRM Details" Font-Bold="true"
                       Font-Size="16px" ForeColor="BlueViolet"></asp:Label>
                </center>
                <br />
                <asp:Table ID="tblcrm" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                    Width="90%">
                </asp:Table>
                 <br />
                       <hr style="width:90%;"/>
                <br />
                <center>
                    <asp:Label ID="lblbus" runat="server" Text="Business Details" Font-Bold="true"
                       Font-Size="16px" ForeColor="BlueViolet"></asp:Label>
                </center>
                <br />
                <asp:Table ID="tblBus" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                    Width="90%">
                </asp:Table>

            </center>
        </asp:Panel>
    </div>
    </form>
</body>
</html>
