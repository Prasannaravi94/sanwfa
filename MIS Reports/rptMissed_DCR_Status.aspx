<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptMissed_DCR_Status.aspx.cs"
    Inherits="MIS_Reports_rptMissed_DCR_Status" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Missed Status</title>
    <link id="Link1" type="text/css" runat="server" rel="stylesheet" href="../../css/Report.css" />
    <link type="text/css" rel="stylesheet" href="../../css/repstyle.css" />
    <script src="../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
    </script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/jquery-footable/0.1.0/css/footable.min.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/jquery-footable/0.1.0/js/footable.min.js"></script>
    <script type="text/javascript">
        $(function () {
            $('[id*=GrdDCRDelayed]').footable();
        });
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
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <asp:Panel ID="pnlbutton" runat="server">
            <table width="100%">
                <tr>
                    <td width="20%">
                    </td>
                    <td align="center">
                        <asp:Label ID="lblHead" runat="server" Text="Missed Status for the month of " ForeColor="#794044"
                            Font-Underline="True" Font-Size="14px" Font-Bold="True"></asp:Label>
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
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px" />
                                </td>
                                <td>
                                    <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                        OnClientClick="RefreshParent();" />
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </asp:Panel>
        <br />
        <asp:Panel ID="pnlContents" runat="server">
            <%-- <center>
                <table border="0" width="90%">
                    <tr>
                        <td align="center">
                            <asp:Label ID="lblHead" runat="server" Text="Delayed Status for the month of "
                                Font-Underline="True" Font-Size="Small" Font-Bold="True"></asp:Label>
                        </td>
                    </tr>
                </table>
            </center>--%>
            <%--<asp:Table ID="tbl" runat="server" BorderStyle="Solid" BorderWidth="1" Style="border-collapse: collapse;
                border: solid 1px Black;" GridLines="Both" Width="95%">
            </asp:Table>--%>
            <center>
                <asp:Table ID="tblworktype" runat="server" Width="95%">
                </asp:Table>
                <asp:Label ID="lblNoRecord" runat="server" Width="60%" ForeColor="Black" BackColor="AliceBlue"
                    Visible="false" Height="20px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2"
                    Font-Bold="True">No Records Found</asp:Label>
                <asp:GridView ID="GrdDCRDelayed" runat="server" Width="90%" HorizontalAlign="Center"
                    AutoGenerateColumns="false" PageSize="10" EmptyDataText="No Records Found" GridLines="Both"
                    CssClass="footable" AlternatingRowStyle-CssClass="alt" OnRowDataBound="GrdDoctor_OnRowDataBound">
                    <Columns>
                        <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Left" HeaderStyle-BackColor="#336277"
                            HeaderStyle-Font-Size="12px" HeaderStyle-Height="30px" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="10%"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblSNo" runat="server" Font-Size="10px" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="SF_Code" ItemStyle-HorizontalAlign="Left" HeaderStyle-BackColor="#336277"
                            HeaderStyle-Font-Size="12px" HeaderStyle-ForeColor="White" Visible="false">
                            <ControlStyle Width="20%"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblSfCode" runat="server" Font-Size="10px" Text='<%# Bind("Sf_Code") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Employee_Code" ItemStyle-HorizontalAlign="Left" HeaderStyle-Font-Size="12px"
                            HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="80px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblEmp_Code" runat="server" Font-Size="10px" Text='<%# Bind("UsrDfd_UserName") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="FieldForce Name" ItemStyle-HorizontalAlign="Left"
                            HeaderStyle-Font-Size="12px" HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="180px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblSf" runat="server" Font-Size="10px" Text='<%# Bind("sf_name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="HQ" ItemStyle-HorizontalAlign="Left" HeaderStyle-Font-Size="12px"
                            HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="110px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblSf_HQ" runat="server" Font-Size="10px" Text='<%# Bind("Sf_HQ") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Designation" ItemStyle-HorizontalAlign="Center" HeaderStyle-Font-Size="12px"
                            HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="50px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblDesig_color" runat="server" Font-Size="10px" Text='<%# Bind("sf_Designation_Short_Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Joining_Date" ItemStyle-HorizontalAlign="Center" HeaderStyle-Font-Size="12px"
                            HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="70px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblDOJ" runat="server" Font-Size="10px" Text='<%# Bind("sf_joining_date") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Resigned_Date" ItemStyle-HorizontalAlign="Left" HeaderStyle-Font-Size="12px"
                            HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="70px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblResigned_Date" Font-Size="10px" runat="server"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Desig_Color" ItemStyle-HorizontalAlign="Center" Visible="false"
                            HeaderStyle-Font-Size="12px" HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="40px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblDesigColor" runat="server" Text='<%# Bind("Desig_Color") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Last DCR Date" ItemStyle-HorizontalAlign="Center"
                            HeaderStyle-Font-Size="12px" HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="80px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblLDD" runat="server" Font-Size="10px" Text='<%# Bind("Last_DCR_Date") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Reporting_Manager1" ItemStyle-HorizontalAlign="Left"
                            HeaderStyle-Font-Size="12px" HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="150px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblReporting_Manager1" runat="server" Font-Size="10px" Text='<%# Bind("Reporting_Manager1") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Reporting_Manager2" ItemStyle-HorizontalAlign="Left"
                            HeaderStyle-Font-Size="12px" HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="158px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblReporting_Manager2" runat="server" Font-Size="10px" Text='<%# Bind("Reporting_Manager2") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Missed Not Released Dates" ItemStyle-HorizontalAlign="Left"
                            HeaderStyle-Font-Size="12px" HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="380px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblNSD" runat="server" Font-Size="10px" Text='<%# Bind("DCR_Missed_Dates") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Missed Release Dates" ItemStyle-HorizontalAlign="Left"
                            HeaderStyle-Font-Size="12px" HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="370px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblNSD_Rel" runat="server" Font-Size="10px" Text='<%# Bind("Missed_Dates_Release") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Submitted Dates" ItemStyle-HorizontalAlign="Left"
                            HeaderStyle-Font-Size="12px" HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="370px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblNSD_Re_entry" runat="server" Font-Size="10px" Text='<%# Bind("Missed_Dates_Release_entry") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                        VerticalAlign="Middle" />
                </asp:GridView>
            </center>
        </asp:Panel>
    </div>
    </form>
</body>
</html>
