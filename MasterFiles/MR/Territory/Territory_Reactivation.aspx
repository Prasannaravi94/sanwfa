<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Territory_Reactivation.aspx.cs" Inherits="MasterFiles_MR_Territory_Territory_Reactivation" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Reactivation</title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
       <div id="Divid" runat="server">
        </div>
           <asp:Panel ID="pnlsf" runat="server" HorizontalAlign="Right" CssClass="marRight">
          <asp:Label ID="lblTerrritory" runat="server" Visible="true" Font-Names="Tahoma"></asp:Label>
        </asp:Panel>
        <table width="90%">
      
        <tr> 
          <td align="right" width="30%">
                 <%--   <asp:Label ID="lblTerrritory" runat="server" Font-Size="12px" Font-Names="Verdana" SkinID="lblMand" Visible="true"></asp:Label>--%>
                </td>
                </tr>
                <tr>
                <td align="right">
                    <asp:Button ID="btnBack" CssClass="BUTTON" Text="Back" runat="server" 
                    onclick="btnBack_Click" />
                    </td>                    
     </tr>
     </table>
  
    <center>
        <asp:GridView ID="grdTerr" runat="server" Width="50%" HorizontalAlign="Center" AutoGenerateColumns="false" EmptyDataText="No Records Found"
                            GridLines="None" CssClass="mGridImg" AlternatingRowStyle-CssClass="alt" OnRowCommand="grdTerr_RowCommand" >
                            <HeaderStyle Font-Bold="False" />
                            <SelectedRowStyle BackColor="BurlyWood" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>                              
                                  <asp:TemplateField HeaderText="Territory Code" Visible="false">
                                <ItemTemplate>
                                    <asp:Label ID="lblTerritory_Code" runat="server" Text='<%#Eval("Territory_Code")%>'></asp:Label>
                                </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="Territory_Name" ShowHeader="true" ItemStyle-HorizontalAlign="Left" SortExpression="Territory_Name" 
                                    HeaderText="Name"  HeaderStyle-ForeColor="White" />
                                <asp:BoundField DataField="Territory_Cat" ItemStyle-HorizontalAlign="Left" ShowHeader="true" HeaderText="Type" ItemStyle-Width="15%" />
                                 <asp:TemplateField HeaderText ="Reactivate" HeaderStyle-ForeColor ="White" ItemStyle-HorizontalAlign="Center">
                          <ControlStyle ForeColor ="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="true" />
                          <ItemStyle ForeColor ="DarkBlue" Font-Bold ="false" />
                          <ItemTemplate >
                              <asp:LinkButton ID="lnkbutDeactivate" runat ="server" CommandArgument='<%# Eval("Territory_Code") %>' 
                              CommandName ="Reactivate" OnClientClick ="return confirm('Do you want to Reactivate');">Reactivate 
                              </asp:LinkButton>
                          </ItemTemplate>
                        
                        </asp:TemplateField>
                            </Columns>
                            <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" Width="80%"
                                BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                VerticalAlign="Middle" />                        
                        </asp:GridView>
    </center>
    </div>
    </form>
</body>
</html>
