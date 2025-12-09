<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CallMonitor_CIP.aspx.cs" Inherits="MasterFiles_AnalysisReports_CallMonitor_CIP" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
     <center>
        <asp:Panel ID="pnlContents" runat="server">
            <div align="center">
                <asp:Label ID="lblHead" runat="server" Text="Missed CIP List for the Month of "
                    Font-Underline="True" Font-Bold="True" ForeColor="Green" Font-Size="12pt"></asp:Label>
                <br />
                <asp:Label ID="lblsubhead" runat="server" Font-Underline="True" Visible="false" Font-Bold="True"
                    Font-Size="9pt"></asp:Label>
            </div>
            <br />
            <br />
            <div>
                <asp:DataList ID="dtcip" runat="server" BackColor="Gray" BorderColor="#666666"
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
                        <asp:Label ID="lblCName" runat="server" Font-Size="9pt" Font-Names="Calibri" Text='<%# Eval("name") %>'> </asp:Label>
                        <br />
                        <asp:Label ID="lblclst" runat="server" Font-Size="9pt" ForeColor="Red" Font-Bold="true"
                            Font-Names="Calibri" Text='<%# Eval("Type") %>'></asp:Label>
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
        <br/>
        <table width="50%" >
            <tr>
                <td>
                 <%--   <table Width="100%" border="1">
                          <tr>
                <td align="center">
                    <asp:Label ID="lblsummary" runat="server" Text="Summary" Font-Size="14" Font-Bold="true" ForeColor="White" BackColor="#0097AC" Width="100%" ></asp:Label>
                </td>
            </tr>
                   </table>--%>
                </td>
                </tr>
<%--           <tr>
                <td>
                    <table width="100%" border="1">
                        <tr>
                            <td>
<asp:Label ID="lbl1" runat="server" Text="No.of Listed Drs in List" Width="50%"></asp:Label>
                </td>
                <td>
<asp:Label ID="lblcnt" runat="server" Text="" Width="50%"></asp:Label>
               </td>
            </tr>
                             <tr>
                            <td>
<asp:Label ID="lbl2" runat="server" Text="Total No.of Calls Met" Width="50%"></asp:Label>
                </td>
                <td>
<asp:Label ID="lblcnt1" runat="server" Text="" Width="50%"></asp:Label>
               </td>
            </tr>
                        <tr>
                            <td>
<asp:Label ID="lbl3" runat="server" Text="Total No.of Calls Seen" Width="50%"></asp:Label>
                </td>
                <td>
<asp:Label ID="lblcnt2" runat="server" Text="" Width="50%"></asp:Label>
               </td>
            </tr>
                        <tr>
                            <td>
<asp:Label ID="Label1" runat="server" Text="Total No.of CIP Missed" Width="50%"></asp:Label>
                </td>
                <td>
<asp:Label ID="Label2" runat="server" Text="" Width="50%"></asp:Label>
               </td>
            </tr>
                        </table>
            </td>
             
        
            </tr>--%>
            <tr>
                
                  <td>
                   <asp:GridView ID="grdcallcip" runat="server" AutoGenerateColumns="false" Width="100%">
                       <Columns>
                            <asp:TemplateField  HeaderText="Summary Details"
                                    ItemStyle-HorizontalAlign="Left" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblCIP" runat="server" Text='<%#Eval("Doc_ClsSName")%>'></asp:Label>
                                    </ItemTemplate>
                            </asp:TemplateField>
                           <asp:TemplateField  HeaderText="CIP Count"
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
                                        <asp:Label ID="lblCIP" runat="server" Text='<%#Eval("one")%>'></asp:Label>
                                    </ItemTemplate>
                            </asp:TemplateField>
                           <asp:TemplateField  HeaderText="CIP Count"
                                    ItemStyle-HorizontalAlign="Left"  HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblCIP" runat="server" Text='<%#Eval("repcalls1")%>'></asp:Label>
                                    </ItemTemplate>
                            </asp:TemplateField>
                           </Columns>
                       </asp:GridView>
                </td>
          
                </tr>
        </table>
       
                       
    </form>
</body>
</html>
