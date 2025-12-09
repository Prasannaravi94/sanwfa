<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HO_ID_Detail_View.aspx.cs" Inherits="MasterFiles_HO_ID_Detail_View" %>


<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>HO ID Detail View</title>
      <link type="text/css" rel="stylesheet" href="../css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
       
<div>
    <br/><br/><center>
       <table>
           <tr>
               <td>
                  <u> <asp:Label ID="head" runat="server" Text="HO ID Detail View" Font-Bold="true"></asp:Label></u>
                </td>
               </tr>
           </table>
           </center><br/><br/>
      <table align="center" style="width: 100%">
            <tbody>
              <tr>
                <td colspan="2" align="center">
                     <asp:GridView ID="grdSubHoIDdetail" runat="server" Width="85%" HorizontalAlign="Center" 
                     AutoGenerateColumns="false" EmptyDataText="No Records Found"
                     GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr"
                     AlternatingRowStyle-CssClass="alt">
                     <HeaderStyle Font-Bold="false" />
                     <PagerStyle CssClass="pgr"></PagerStyle>
                     <SelectedRowStyle BackColor="BurlyWood"/>
                     <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                     <Columns>
                       <asp:TemplateField HeaderText="S.No" HeaderStyle-ForeColor="White">
                            <ItemTemplate>
                                <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="HO ID" Visible="false">
                                <ItemTemplate>
                                    <asp:Label ID="lblHOID" runat="server" Text='<%#Eval("HO_ID")%>'></asp:Label>
                                </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField  HeaderText="sub" Visible="false">
                            <ItemTemplate>
                                <asp:Label ID="lbl_sub" runat="server" Text='<%# Bind("Sub_HO_ID") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                            <asp:TemplateField  HeaderStyle-ForeColor="white" HeaderText="Name" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lbl_Name" runat="server" Text='<%# Bind("name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                          <asp:TemplateField  HeaderStyle-ForeColor="white" HeaderText="User Name" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lbl_UsrName" runat="server" Text='<%# Bind("User_Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                          <asp:TemplateField  HeaderStyle-ForeColor="white" HeaderText="Password" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lbl_Pwd" runat="server" Text='<%# Bind("Password") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                            <asp:TemplateField  HeaderStyle-ForeColor="white" HeaderText="Created by" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lbl_createdby" runat="server" Text='<%# Bind("created_by") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                       </Columns>
                         </asp:GridView></td></tr></tbody></table>
    </div>
    </form>
</body>
</html>
