<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptJoin_LeftDetails.aspx.cs" Inherits="MIS_Reports_rptJoin_LeftDetails" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link type="text/css" rel="Stylesheet" href="../../css/Report.css" />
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
</head>
<body>
    <form id="form1" runat="server">
    <div>
     <asp:Panel ID="pnlbutton" runat="server">
        <table width="100%">
            <tr>
                <td width="80%">
                </td>
                <td align="right">
                    <table>
                        <tr>
                            <td>
                                <asp:Button ID="btnPrint" runat="server" Text="Print" Visible="false" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                     />
                            </td>
                            <td>
                                <asp:Button ID="btnExcel" runat="server" Text="Excel" Visible="false" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                     />
                            </td>
                            <td>
                                <asp:Button ID="btnPDF" runat="server" Text="PDF" Visible="false" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                     />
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
    </asp:Panel>
    <center>
    <asp:Panel ID="pnlContents" runat="server">
    <asp:Label ID="lblJoining" SkinID="lblMand" Font-Bold="true" Font-Underline="true" runat="server"></asp:Label>
    <br />
    <br />
    <asp:GridView ID="grdJoining" runat="server" Width="100%" HorizontalAlign="Center" BorderWidth="1"
                    CellPadding="2" EmptyDataText="No Data found for View" AutoGenerateColumns="false"
                     CssClass="footable">
                    <HeaderStyle Font-Bold="False" />
                    <SelectedRowStyle BackColor="BurlyWood" />
                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                    <HeaderStyle BorderWidth="1" BackColor="#336277" ForeColor="White" />
                    <Columns>
                        <asp:TemplateField HeaderText="S.No" ItemStyle-Width="20" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblSNo" runat="server" Font-Size="9pt" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Employee Code" ItemStyle-Width="40" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblEmployee_Code" runat="server" Font-Size="9pt" Text='<%#Eval("sf_emp_id")%>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="FieldForceName" ItemStyle-Width="240px" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblFieldForceName" runat="server" Text='<%# Bind("sf_name") %>'
                                    Font-Size="9pt"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="HQ" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblHQ" runat="server" Font-Size="9pt" Text='<%# Bind("sf_hq") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Designation" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblDesignation" runat="server" Font-Size="9pt" Text='<%# Bind("sf_designation_short_name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Date of Join" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblDate_of_Join" runat="server" Text='<%# Bind("sf_joining_date") %>'
                                    Font-Size="9pt"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="DCR StartDate" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblDCR_StartDate" runat="server" Font-Size="9pt" Text='<%# Bind("sf_tp_dcr_active_dt") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="ID Created Date" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblCreated_ID" runat="server" Text='<%# Bind("Created_Date") %>'
                                    Font-Size="9pt"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>                       

                        <asp:TemplateField HeaderText="Division" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                            ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblDivision" runat="server" Font-Size="9pt" Text='<%# Bind("Division_Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                       
                    </Columns>
                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                        Width="80%" VerticalAlign="Middle" />
                </asp:GridView>
    <br />
    <br />
    <asp:Label ID="lblLeft" SkinID="lblMand" Font-Bold="true" Font-Underline="true" runat="server"></asp:Label>
    <br />
    <br />
    <asp:GridView ID="grdLeft" runat="server" Width="100%" HorizontalAlign="Center" BorderWidth="1"
                    CellPadding="2" EmptyDataText="No Data found for View" AutoGenerateColumns="false"
                     CssClass="footable">
                    <HeaderStyle Font-Bold="False" />
                    <SelectedRowStyle BackColor="BurlyWood" />
                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                    <HeaderStyle BorderWidth="1" BackColor="#336277" ForeColor="White" />
                    <Columns>
                        <asp:TemplateField HeaderText="S.No" ItemStyle-Width="20" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblSNo" runat="server" Font-Size="9pt" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Employee Code" ItemStyle-Width="40" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblEmployee_Code" runat="server" Font-Size="9pt" Text='<%#Eval("sf_emp_id")%>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="FieldForceName" ItemStyle-Width="240" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblFieldForceName" runat="server" Text='<%# Bind("sf_name") %>'
                                    Font-Size="9pt"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="HQ" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblHQ" runat="server" Font-Size="9pt" Text='<%# Bind("sf_hq") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Designation" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblDesignation" runat="server" Font-Size="9pt" Text='<%# Bind("sf_designation_short_name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Date of Left" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblDate_of_Join" runat="server" Text='<%# Bind("Left_date") %>'
                                    Font-Size="9pt"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="DCR Last Date" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblDCR_StartDate" runat="server" Font-Size="9pt" Text='<%# Bind("DCR_End_Date") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="ID Deactived Date" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblCreated_ID" runat="server" Text='<%# Bind("created_date") %>'
                                    Font-Size="9pt"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>                       

                        <asp:TemplateField HeaderText="Division" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                            ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblDivision" runat="server" Font-Size="9pt" Text='<%# Bind("Division_Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                       
                    </Columns>
                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                        Width="80%" VerticalAlign="Middle" />
                </asp:GridView>
    </asp:Panel>
    </center>
    </div>
    </form>
</body>
</html>
