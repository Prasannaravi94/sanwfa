<%@ Page Language="C#" AutoEventWireup="true" CodeFile="preview_link.aspx.cs" Inherits="preview_link" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
       
    <style type="text/css">
body
{
    
    font-size: 12pt;
}
.Grid th
{
    color: #fff;
    background-color:green;
   
}
/* CSS to change the GridLines color */
.Grid, .Grid th, .Grid td
{
    font-size: small; font-family:Calibri;
    font-weight:bold;
    border:1px solid ;
}
.GridHeader
 {
            text-align:center !important;   
 }
</style>
</head>

<body>
    <form id="form1" runat="server">
    <div>
        <center>
           <U> <asp:Label ID="lblhead" runat="server" Text="Preview Of Notification Message" Font-Bold="true"></asp:Label></U>
            </center>
        <br/>
    <center>
        <table>

            <tr>
              <td align="center" width="500px" class="stylespc" >
                            <asp:Label ID="lblyr" runat="server" Text="Select the Year"></asp:Label>&nbsp;
                        <asp:DropDownList ID="ddlYear" runat="server" Width="80px" SkinID="ddlRequired" >
                            <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                        </asp:DropDownList>&nbsp;&nbsp;
                            <asp:Button ID="btnpgo" runat="server" Text="Go" OnClick="btnlink_goclick" />
                    </td>
               </tr>        
             
            </table>
        </center>
        <br/>
        <center>
            <table width="70%">
                 <tr>
                      <td align="center">
                                        <asp:GridView ID="grdnotifymsg" runat="server" AutoGenerateColumns="False" EmptyDataRowStyle-Font-Bold="true"
                                    GridLines="None" HeaderStyle-BackColor="#ededea" HeaderStyle-CssClass="Hprint"  CssClass="Grid" 
                                    HeaderStyle-HorizontalAlign="Left" Width="100%" BackColor="White" EmptyDataText="No Records Found">
                                    <Columns>
                                        <asp:TemplateField HeaderText = "S.No" ItemStyle-Width="30px" >
                                           <ItemTemplate>
                                 <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                           </ItemTemplate>
                                        </asp:TemplateField>
                                       <asp:TemplateField HeaderText="Notification Messages" HeaderStyle-CssClass="GridHeader" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                            <asp:Label ID="lblmsg" runat="server" Text='<% #Eval("Notification_Message") %>' onkeyup="sync()"></asp:Label>    
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        </Columns>
                                             <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" BorderStyle="Solid"
                                            BorderWidth="2" Font-Bold="True" ForeColor="Black" Height="5px" HorizontalAlign="Center"
                                            VerticalAlign="Middle" />
                                            </asp:GridView>
                                    </td>
                                </tr>
                </table>
            </center>
    </div>
    </form>
</body>
</html>
