<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptExp_Consolidated_View.aspx.cs" Inherits="MasterFiles_Reports_rptExp_Consolidated_View" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />

    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>

     <script type="text/javascript" language="javascript">
         $(function () {
             $('#btnExcel').click(function () {
                 var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                 location.href = url
                 return false
             })
         })
    </script>

    <script language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
    </script>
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
                                <asp:Button ID="btnPrint" runat="server" Visible="false" Text="Print" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                     />
                            </td>
                            <td>
                                <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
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
   <asp:Panel ID="pnlContents" runat="server">
            <table width="100%" align="center">
                <tbody>
                    <tr>
                        <td align="center" colspan="3">
                            <asp:Label ID="lblHead" runat="server" Font-Underline="True" Font-Size="Small" Font-Bold="True"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td width="40%">
                            <asp:Label ID="lblFieldForceName" SkinID="lblMand" Font-Bold="true" runat="server"></asp:Label>
                        </td>
                        <td>
                            <asp:Label ID="lblHQ" Font-Bold="true" SkinID="lblMand" runat="server"></asp:Label>
                        </td>
                        <td>
                            <asp:Label ID="lblDesig" Font-Bold="true" SkinID="lblMand" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="center" colspan="3">
                            <asp:GridView ID="grdExpense" runat="server" Width="100%" HorizontalAlign="Center"
                                AutoGenerateColumns="false" Font-Size="10" RowStyle-Font-Size="Smaller" EmptyDataText="No Records Found" GridLines="None" RowStyle-Wrap="false"
                                CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt" ShowFooter="true" OnRowDataBound="grdExpense_RowDataBound" >
                                
                                <HeaderStyle Font-Bold="False" />
                                <PagerStyle CssClass="pgr"></PagerStyle>
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <FooterStyle Width="60px"  BorderStyle="Solid"  BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></FooterStyle>
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" Font-Size="Smaller" runat="server" Text='<%# (grdExpense.PageIndex * grdExpense.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField Visible="false" HeaderText="SF_Code">
                                        <ItemStyle Width="300px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="Left"></ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblSF_Code" Font-Size="Smaller" runat="server" Text='<%# Bind("sf_Code") %>'></asp:Label>
                                        </ItemTemplate>   
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Fieldforce Name">
                                        <ItemStyle Width="300px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="Left"></ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblSF_Name" Font-Size="Smaller" runat="server" Text='<%# Bind("sf_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        <asp:Label ID="lblTotal" style="color:Red;font-weight:bold" runat="server" Text="Total"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Designation" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblDesignation_Name" Font-Size="Smaller" runat="server" Text='<%# Bind("Designation_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Head Quater" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblsfName" Font-Size="Smaller" runat="server" Text='<%# Bind("sf_HQ") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Employee_Code" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle Width="80px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblEmployee_Code" Font-Size="Smaller" runat="server" Text='<%# Bind("usrdfd_Username") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%--<asp:TemplateField HeaderText="Mgr.App.Dt" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle width="80px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblApproval" runat="server" Text='<%# Bind("Approval_date2") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                    <asp:TemplateField HeaderText="DA" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle Width="60px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                            
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblsfAll" Font-Size="Smaller" runat="server" Text='<%# Bind("allowance") %>'></asp:Label>
                                        </ItemTemplate>
                                       <FooterTemplate>
                                       <asp:Label ID="ftlblAll" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                       </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Fare" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle Width="60px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblsfFare" Font-Size="Smaller"  runat="server" Text='<%# Bind("fare") %>'></asp:Label>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        <asp:Label ID="ftlblFare" style="color:Red;font-weight:bold"  runat="server"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="Label13" Font-Size="Smaller" Style="text-align: center; font-family: Calibri" Text='<%# Eval("Fixed_Column1")%>'
                                                runat="server"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="Label14" Font-Size="Smaller"  Style="text-align: center; font-family: Calibri" Text='<%# Eval("Fixed_Column2")%>'
                                                runat="server"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="Label15" Font-Size="Smaller" Style="text-align: center; font-family: Calibri" Text='<%# Eval("Fixed_Column3")%>'
                                                runat="server"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="Label16" Font-Size="Smaller" Style="text-align: center; font-family: Calibri" Text='<%# Eval("Fixed_Column4")%>'
                                                runat="server"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="Label17" Font-Size="Smaller" Style="text-align: center; font-family: Calibri" Text='<%# Eval("Fixed_Column5")%>'
                                                runat="server"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="Label25" Font-Size="Smaller" Style="text-align: center; font-family: Calibri" Text='<%# Eval("Fixed_Column6")%>'
                                                runat="server"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Miscellaneous" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid"  BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblmisamt" Font-Size="Smaller" runat="server" Text='<%# Bind("mis_Amt") %>'></asp:Label>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                          <asp:Label ID="ftlblmisamt" Font-Size="Smaller" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
									<asp:TemplateField HeaderText="Additional Expenses" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid"  BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lbladdamt" Font-Size="Smaller"  runat="server" Text='<%# Bind("rw_amt") %>'></asp:Label>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                          <asp:Label ID="ftlbladdamt" Font-Size="Smaller" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Applied <br/>Amount(By MR)" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle Width="90%"></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BackColor="LightBlue" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblAppliedAmnt" Font-Size="Smaller" runat="server" Text='<%# Bind("tot") %>'></asp:Label>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                          <asp:Label ID="ftlblAppliedAmt" Font-Size="Smaller" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Addition & Detection" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BackColor="Yellow" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblAddDetAmnt" Font-Size="Smaller" runat="server" Text='<%# Bind("appAmnt") %>'></asp:Label>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                          <asp:Label ID="ftlblAddDetAmnt" Font-Size="Smaller" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Confirmed <br/>Amount(By Admin)" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BackColor="LightGreen" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblConfirmAmnt" Font-Size="Smaller" runat="server" Text='<%# Bind("confirmAmnt") %>'></asp:Label>
                                        </ItemTemplate>
                                         <FooterTemplate>
                                          <asp:Label ID="ftlblConfirmAmnt" Font-Size="Smaller" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>
                </tbody>
            </table>
        </asp:Panel>
    </div>
    </form>
</body>
</html>
