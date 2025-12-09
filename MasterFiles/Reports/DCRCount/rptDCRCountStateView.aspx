<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptDCRCountStateView.aspx.cs" Inherits="MasterFiles_Reports_DCRCount_rptDCRCountStateView" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
     <div>
        <center>
            <br />
            <table width="100%">
                <tr>
                    <td width="80%">
                    </td>
                    <td align="right">
                        <table>
                            <tr>
                                <td>
                                    <%--<asp:Button ID="btnPrint" runat="server" Text="Print" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                        OnClick="btnPrint_Click" />--%>
                                </td>
                                <td>
                                   <%-- <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                         />--%>
                                </td>
                                <td>
                                    <%--<asp:Button ID="btnPDF" runat="server" Text="PDF" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                        OnClick="btnPDF_Click" />--%>
                                </td>
                                <td>
                                   <%-- <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                        OnClientClick="RefreshParent()" />--%>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
            <asp:Panel ID="pnlContents" runat="server">
                <div align="center">
                    <asp:Label ID="lblHead" runat="server" Text="DCR Count View - State Wise Report for the Period " Font-Underline="True"
                        Font-Bold="True" Font-Size="Small"></asp:Label>
                    <br />
                    <asp:Label ID="LblForceName" runat="server" Font-Underline="True" Font-Bold="True"
                        Font-Size="Small"></asp:Label>
                    <br />
                   <%-- <asp:Label ID="lblDcrCount" Style="color: red" Font-Underline="True" runat="server"
                        Font-Bold="True" Font-Size="Small"></asp:Label>--%>
                </div>
                <br />
                <asp:Table ID="tbl" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                    Width="95%">
                </asp:Table>
                <asp:GridView ID="GvDcrCount" runat="server" AutoGenerateColumns="false" CssClass="mGrid"
                OnRowDataBound="GvDcrCount_RowDataBound">
                    <HeaderStyle BorderWidth="1" Font-Names="Verdana" Font-Size="8pt" />
                    <RowStyle BorderWidth="1" Font-Names="Verdana" Font-Size="8pt" />
                    <Columns>

                        <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="40"
                            HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="90%"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="DCR Count" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="40"
                             HeaderStyle-CssClass="" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="90%"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblDCR_Count" runat="server" Text='<%# Bind("DCR_Count") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                          <asp:TemplateField HeaderText="SF_Code" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="40"
                            Visible="false" HeaderStyle-CssClass="" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="90%"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblSfcode" runat="server" Visible="false" Text='<%# Bind("sf_Code") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Field Force Name" ItemStyle-HorizontalAlign="Left"
                            ItemStyle-Width="40" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="220px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblSf_Name" runat="server" Text='<%# Bind("sf_Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                         <asp:TemplateField HeaderText="HQ" ItemStyle-HorizontalAlign="Left"
                            ItemStyle-Width="40" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="220px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblSf_Hq" runat="server" Text='<%# Bind("Sf_HQ") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Designation" ItemStyle-HorizontalAlign="Left"
                            ItemStyle-Width="40" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="220px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblDesig" runat="server" Text='<%# Bind("sf_designation_short_name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Employee Code" ItemStyle-HorizontalAlign="Left"
                            ItemStyle-Width="40" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="220px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblDesig" runat="server" Text='<%# Bind("Employee_Id") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                     
                        <asp:TemplateField HeaderText="Last DCR Date" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="40"
                            HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="90"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblLast_DCR_Date" runat="server" Text='<%# Bind("last_dcr_date") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                       
                    </Columns>
                </asp:GridView>
                <br />
                <br />
                <asp:GridView ID="gvMissingName" runat="server" AutoGenerateColumns="false" CssClass="mGrid" 
                OnRowDataBound="OnDataBinding_gvMissingName">
                    <HeaderStyle BorderWidth="1" Font-Names="Verdana" Font-Size="8pt" />
                    <RowStyle BorderWidth="1" Font-Names="Verdana" Font-Size="8pt" />
                    <Columns>

                        <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="40"
                            HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="90%"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>                        

                          <asp:TemplateField HeaderText="SF_Code" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="40"
                            Visible="false" HeaderStyle-CssClass="" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="90%"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblSfcode" runat="server" Visible="false" Text='<%# Bind("sf_Code") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Field Force Name" ItemStyle-HorizontalAlign="Left"
                            ItemStyle-Width="40" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="220px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblSf_Name" runat="server" Text='<%# Bind("sf_Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                         <asp:TemplateField HeaderText="HQ" ItemStyle-HorizontalAlign="Left"
                            ItemStyle-Width="40" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="220px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblSf_Hq" runat="server" Text='<%# Bind("Sf_HQ") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Designation" ItemStyle-HorizontalAlign="Left"
                            ItemStyle-Width="40" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="220px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblDesig" runat="server" Text='<%# Bind("sf_designation_short_name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Employee Code" ItemStyle-HorizontalAlign="Left"
                            ItemStyle-Width="40" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="220px"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblDesig1" runat="server" Text='<%# Bind("sf_emp_id") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                     
                        <asp:TemplateField HeaderText="Last DCR Date" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="40"
                            HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="90"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblLast_DCR_Date" runat="server" Text='<%# Bind("last_dcr_date") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Flag" ItemStyle-HorizontalAlign="Left" Visible="false" ItemStyle-Width="40"
                            HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="90"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblFlag" runat="server" Text='<%# Bind("sf_tp_active_flag") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                       
                    </Columns>
                </asp:GridView>
            </asp:Panel>
        </center>
       
    </div>
    </form>
</body>
</html>
