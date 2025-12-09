<%@ Page Language="C#" AutoEventWireup="true" CodeFile="MissedHos_List.aspx.cs" Inherits="MasterFiles_AnalysisReports_MissedHos_List" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
   <div>
        <br />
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
            <br />
            <asp:Panel ID="pnlContents" runat="server">
                <div align="center">
                    <asp:Label ID="lblHead" runat="server" Text="Missed Hospital List for the Month of "
                        Font-Underline="True" Font-Bold="True" ForeColor="Green" Font-Size="12pt"></asp:Label>
                    <br />
                    <asp:Label ID="lblsubhead" runat="server" Font-Underline="True" Visible="false" Font-Bold="True"
                        Font-Size="9pt"></asp:Label>
                </div>
                <br />
                <center>
                <table width="100%" style="text-align:center">
                    <tr>
                        <td style="width: 3.6%" />
                        <td>
                            <asp:Label ID="lblType" runat="server" SkinID="lblMand" Text="Search By"></asp:Label>
                            <asp:DropDownList ID="ddlSrch" runat="server" SkinID="ddlRequired" AutoPostBack="true"
                                TabIndex="1" OnSelectedIndexChanged="ddlSrch_SelectedIndexChanged">
                                <asp:ListItem Text="ALL" Value="1" Selected="True"></asp:ListItem>
                                <asp:ListItem Text="Hospital Name" Value="2"></asp:ListItem>
                                <asp:ListItem Text="Territory" Value="3"></asp:ListItem>
                            </asp:DropDownList>
                            <asp:TextBox ID="txtsearch" runat="server" SkinID="MandTxtBox" CssClass="TEXTAREA"
                                Visible="false"></asp:TextBox>
                            <asp:DropDownList ID="ddlSrc2" runat="server" Visible="false" SkinID="ddlRequired"
                                TabIndex="4">
                            </asp:DropDownList>
                             <asp:Button ID="Btnsrc" runat="server" CssClass="BUTTON" Width="30px" Height="25px"
                              Text="Go" OnClick="Btnsrc_Click" Visible="false" />
                        </td>
                    </tr>
                </table>
                </center>
                <br />
                <center>
                <asp:Label ID="lblmiss" Text="Missed Hospital" runat="server" Font-Size="Large" ForeColor="Red"></asp:Label>
                    <asp:Label ID="lblmisCnt" runat="server" Font-Size="Large" ForeColor="BlueViolet"></asp:Label>
                </center>
                <div>
                    <asp:GridView ID="grdHos" runat="server" AutoGenerateColumns="false" CssClass="mGrid" EmptyDataText="No Records Found" 
                        OnRowDataBound="grdHos_RowDataBound" BorderWidth="1" HeaderStyle-BackColor="#0097AC"
                        Font-Size="8pt" HorizontalAlign="Center" 
                        Width="85%">
                        <HeaderStyle BackColor="#0097AC" ForeColor="White" BorderWidth="1" />
                        <RowStyle BorderWidth="1" />
                        
                        <Columns>
                        
                            <asp:TemplateField HeaderText="S.No" HeaderStyle-BackColor="#0097AC" ItemStyle-HorizontalAlign="Center">
                                <ControlStyle Width="40%" />
                                <HeaderTemplate></HeaderTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text="<%#  ((GridViewRow)Container).RowIndex + 1 %>"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Hospital Code" HeaderStyle-BackColor="#0097AC"
                                ItemStyle-HorizontalAlign="Left" Visible="false">
                                <ControlStyle Width="90%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblhosCode" HeaderStyle-BackColor="#0097AC" runat="server" Text='<%# Bind("Hospital_Code") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" 
                                HeaderText="Hospital Name" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="90%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblhosName" runat="server" Text='<%# Bind("Hospital_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                                <asp:TemplateField HeaderStyle-BackColor="#0097AC" 
                                HeaderText="Hospital Address" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="90%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblhosadd" runat="server" Text='<%# Bind("Hospital_Address1") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                              <asp:TemplateField HeaderStyle-BackColor="#0097AC" 
                                HeaderText="Previous Visit" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="90%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblVisit" runat="server" ForeColor="Red"  ></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                           
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" 
                                HeaderText="Class" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDOB" runat="server" Text='<%# Bind("class") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                        
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" 
                                HeaderText="Territory" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="70%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblterr" runat="server" Text='<%# Bind("territory_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                         <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                        VerticalAlign="Middle" />
                    </asp:GridView>
                </div>
            </asp:Panel>
        </center>
        <br />
            
    </div>
    </form>
</body>
</html>
