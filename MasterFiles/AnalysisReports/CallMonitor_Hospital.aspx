<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CallMonitor_Hospital.aspx.cs" Inherits="MasterFiles_AnalysisReports_CallMonitor_Hospital" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
      <center>
        <asp:Panel ID="pnlContents" runat="server">
            <div align="center">
                <asp:Label ID="lblHead" runat="server" Text="Missed Hospital List for the Month of "
                    Font-Underline="True" Font-Bold="True" ForeColor="Green" Font-Size="12pt"></asp:Label>
                <br />
                <asp:Label ID="lblsubhead" runat="server" Font-Underline="True" Visible="false" Font-Bold="True"
                    Font-Size="9pt"></asp:Label>
            </div>
            <br />
            <br />
            <div>
                <asp:DataList ID="dtHos" runat="server" BackColor="Gray" BorderColor="#666666"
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
                        <asp:Label ID="lblHName" runat="server" Font-Size="9pt" Font-Names="Calibri" Text='<%# Eval("Hospital_Name") %>'> </asp:Label>
                        <br />
                        <asp:Label ID="lblcat" runat="server" Font-Size="9pt" ForeColor="Red" Font-Bold="true"
                            Font-Names="Calibri" Text='<%# Eval("Class") %>'></asp:Label>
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
        <table>
               <tr>
                
                  <td>
                   <asp:GridView ID="grdcallhos" runat="server" AutoGenerateColumns="false" Width="100%">
                       <Columns>
                            <asp:TemplateField  HeaderText="Summary Details"
                                    ItemStyle-HorizontalAlign="Left" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblHos" runat="server" Text='<%#Eval("Doc_ClsSName")%>'></asp:Label>
                                    </ItemTemplate>
                            </asp:TemplateField>
                           <asp:TemplateField  HeaderText="Hospital Count"
                                    ItemStyle-HorizontalAlign="Left"  HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblCIP" runat="server" Text='<%#Eval("tt")%>'></asp:Label>
                                    </ItemTemplate>
                            </asp:TemplateField>
                           </Columns>
                       </asp:GridView>
               </td>
                <td>

                </td>
                <td style="vertical-align:top">
                     <asp:GridView ID="grdvist" runat="server" AutoGenerateColumns="false" Width="100%">
                       <Columns>
                            <asp:TemplateField  HeaderText="Visit Details"
                                    ItemStyle-HorizontalAlign="Left" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblHos" runat="server" Text='<%#Eval("one")%>'></asp:Label>
                                    </ItemTemplate>
                            </asp:TemplateField>
                           <asp:TemplateField  HeaderText="Hospital Count"
                                    ItemStyle-HorizontalAlign="Left"  HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblHos" runat="server" Text='<%#Eval("repcalls1")%>'></asp:Label>
                                    </ItemTemplate>
                            </asp:TemplateField>
                           </Columns>
                       </asp:GridView>
                </td>
          
                </tr>
            </table>
    </div>
    </form>
</body>
</html>
