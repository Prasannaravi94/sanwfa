<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TerritoryWiseDrList.aspx.cs" Inherits="MasterFiles_Report_TerritoryWiseDrList" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link type="text/css" rel="Stylesheet" href="../../css/Report.css" />
    <title></title>
     <script language="Javascript">
         function RefreshParent() {
             window.opener.document.getElementById('form1').click();
             window.close();
         }
    </script>
</head>
<body>
    <form id="form1" runat="server">
     <asp:Panel ID="pnlbutton" runat="server">
        <table width="100%">
            <tr>
                <td width="80%">
                </td>
                <td align="right">
                    <table>
                        <tr>
                            <td>
                                <asp:Button ID="btnPrint" runat="server" Text="Print" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" Visible="false" BorderWidth="1" Height="25px" Width="60px"
                                     />
                            </td>
                            <td>
                                <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" Visible="false" BorderWidth="1" Height="25px" Width="60px"
                                     />
                            </td>
                            <td>
                                <asp:Button ID="btnPDF" runat="server" Text="PDF" Visible="false" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid"  BorderWidth="1" Height="25px" Width="60px"
                                     />
                            </td>
                            <td>
                                <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" Visible="false" BorderWidth="1" Height="25px" Width="60px"
                                    OnClientClick="RefreshParent()" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
    </asp:Panel>
    <asp:Panel ID="pnlContents" runat="server" Width="100%">
        <center>
            <div align="center">
                <asp:Label ID="lblHead" runat="server" Text="TP-Drs View for"
                    Font-Underline="True" Style="font-family: Verdana; font-size: 9pt" Font-Bold="True"></asp:Label>
                </div>
            <br />
            <br />
            <div>
                <table>
                    <tr>
                        <td width="10%" align="left">
                             <asp:Label ID="lblFieldForce" runat="server" Font-Size="9pt" Text="FieldForce Name"></asp:Label>
                        </td>
                        <td width="15%" align="left">
                             <asp:Label ID="lblFieldForcename" runat="server" Font-Size="9pt" Text=""></asp:Label>
                        </td>
                         <td width="5%" align="left">
                             <asp:Label ID="lblhq" runat="server" Font-Size="9pt" Text="HQ"></asp:Label>
                        </td>
                           <td width="10%" align="left">
                             <asp:Label ID="lblhq1" runat="server" Font-Size="9pt" Text=""></asp:Label>
                        </td>
                            <td width="10%" align="left">
                             <asp:Label ID="ldldesig" runat="server" Font-Size="9pt" Text="Designation"></asp:Label>
                        </td>
                           <td width="10%" align="left">
                             <asp:Label ID="lbldesignation" runat="server" Font-Size="9pt" Text=""></asp:Label>
                        </td>
                   </tr>
                    <tr>
                        <td align="left">
                             <asp:Label ID="lblterr" runat="server" Font-Size="9pt" Text="Territory Name"></asp:Label>
                        </td>
                        <td align="left">
                             <asp:Label ID="lblterritoryname" runat="server" Font-Size="9pt" Text=""></asp:Label>
                        </td>
                        <td width="5%" align="left">
                             <asp:Label ID="lbltype" runat="server" Font-Size="9pt" Text="Type"></asp:Label>
                        </td>
                        <td width="10%" align="left">
                             <asp:Label ID="lbltypename" runat="server" Font-Size="9pt" Text=""></asp:Label>
                        </td>
                         <td width="10%" align="left">
                             <asp:Label ID="lbldte" runat="server" Font-Size="9pt" Text="Date"></asp:Label>
                        </td>
                        <td width="10%" align="left">
                             <asp:Label ID="lbldate" runat="server" Font-Size="9pt" Text=""></asp:Label>
                        </td>
                    </tr>
                    </table>
                </div>
            <%--<div><asp:Label ID="lblFieldForce" runat="server" Font-Underline="True" Font-Size="9pt" Font-Bold="True"></asp:Label></div>--%>
            <div align="center" width="100%">
                <asp:GridView ID="grdTP" runat="server" Width="100%" HorizontalAlign="Center" BorderWidth="1"
                    CellPadding="2" EmptyDataText="No Data found for View" AutoGenerateColumns="false"
                    CssClass="mGrid">
                    <HeaderStyle Font-Bold="False" />
                    <SelectedRowStyle BackColor="BurlyWood" />
                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                    <HeaderStyle BorderWidth="1" />
                    <Columns>
                        <asp:TemplateField HeaderText="S.No" ItemStyle-Width="50" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblSNo" runat="server" Font-Size="9pt" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>                                            

                        <asp:TemplateField HeaderText="Doctor Name" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblLstDoc" runat="server" Font-Size="9pt" Text='<%# Bind("ListedDr_Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                         <asp:TemplateField HeaderText="Qualification" ItemStyle-Width="100" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblQualification" runat="server" Text='<%# Bind("Doc_Qua_Name") %>'
                                    Font-Size="9pt"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField> 

                        <asp:TemplateField HeaderText="Category Name" ItemStyle-Width="100" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblCate" runat="server" Text='<%# Bind("Doc_Cat_ShortName") %>'
                                    Font-Size="9pt"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField> 

                        <asp:TemplateField HeaderText="Speciality Name" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblSpeciality" runat="server" Font-Size="9pt" Text='<%# Bind("Doc_Spec_ShortName") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>                      
                    </Columns>
                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                        Width="80%" VerticalAlign="Middle" />
                </asp:GridView>
                
            </div>
        </center>
    </asp:Panel>
    </form>
</body>
</html>
