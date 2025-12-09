<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rpt_SecSalesUploadView.aspx.cs" Inherits="MasterFiles_MR_SecSales_rpt_SecSalesUploadView" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
       <title>Stockist Analysis</title>
     <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script type="text/javascript">
        function PrintPanel() {
            var panel = document.getElementById("<%=pnlContents.ClientID %>");
            var printWindow = window.open('', '', 'height=400,width=800');
            printWindow.document.write('<html><head>');
            printWindow.document.write('</head><body >');
            printWindow.document.write(panel.innerHTML);
            printWindow.document.write('</body></html>');
            printWindow.document.close();
            setTimeout(function () {
                printWindow.print();
            }, 500);
            return false;
        }
    </script>
    <script type="text/javascript">
        $(function () {
            $('#btnExcel').click(function () {
                var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                location.href = url
                return false
            })
        })
    </script>
    <script type="text/javascript" language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
        </script>

</head>
<body>
    <form id="form1" runat="server">
      <div>
    <center>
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
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                         />
                                </td>
                              
                                <td>
                                    <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                        OnClientClick="RefreshParent();" />
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
            <center>
                <asp:Panel ID="pnlContents" runat="server">
                    <div align="center">
                        <asp:Label ID="lblHead" runat="server" Text="Secondary Sale Analysis from " Font-Underline="True"
                            Font-Bold="True" Font-Names="Verdana" Font-Size="11pt"></asp:Label>
                        <br />
                      <br />
                        <asp:Label ID="LblForceName" runat="server" Font-Bold="True" Font-Names="Verdana"
                            Font-Size="9pt"></asp:Label>
                             <br />
                           
                        <asp:Label ID="lblstock" runat="server" Font-Bold="True" Font-Names="Verdana"
                            Font-Size="9pt"></asp:Label>
                    </div>
                    <br />
                   
                    <center>
                        <asp:Panel ID="Panel1" runat="server">
                            <table width="95%">
                                <caption>
                                    <asp:GridView ID="GrdFixation" runat="server" AlternatingRowStyle-CssClass="alt"
                                        AutoGenerateColumns="false" CssClass="mGrids" EmptyDataText="No Records Found"
                                        GridLines="Both" HorizontalAlign="Center" BorderWidth="1" OnRowCreated="GrdFixation_RowCreated"
                                         ShowHeader="False" Width="90%" Font-Names="calibri" OnRowDataBound="GrdFixation_RowDataBound" 
                                        Font-Size="Small">
                                        <HeaderStyle Font-Bold="False" />
                                        <PagerStyle CssClass="pgr" />
                                        <SelectedRowStyle BackColor="BurlyWood" />
                                        <AlternatingRowStyle CssClass="alt" />
                                        <RowStyle HorizontalAlign="left" VerticalAlign="Middle" Font-Size="Small" Font-Names="calibri" />
                                           <Columns>
                                                <asp:TemplateField HeaderText="Field force Name">
                                                    <ItemTemplate>
                                                        <asp:label ID="lblsf_name" runat="server" Text='<%# Eval("sf_name") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                               <asp:TemplateField HeaderText="Emp Code">
                                                    <ItemTemplate>
                                                        <asp:label ID="lblsf_Emp_Id" runat="server" Text='<%# Eval("sf_Emp_Id") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                               <asp:TemplateField HeaderText="Designation">
                                                    <ItemTemplate>
                                                        <asp:label ID="lblDesignation" runat="server" Text='<%# Eval("sf_Designation_Short_Name") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="HQ">
                                                    <ItemTemplate>
                                                        <asp:label ID="lblHQ" runat="server" Text='<%# Eval("Sf_HQ") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                               <asp:TemplateField HeaderText="Stockist Name">
                                                    <ItemTemplate>
                                                        <asp:label ID="lblStockist_Name" runat="server" Text='<%# Eval("Stockist_Name") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Stockist Designation">
                                                    <ItemTemplate>
                                                        <asp:label ID="lblStockist_Designation" runat="server" Text='<%# Eval("Stockist_Designation") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                               <asp:TemplateField HeaderText="Stockist HQ">
                                                    <ItemTemplate>
                                                        <asp:label ID="lblStockist_HQ" runat="server" Text='<%# Eval("Territory") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Stockist State">
                                                    <ItemTemplate>
                                                        <asp:label ID="lblStockist_State" runat="server" Text='<%# Eval("State") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Submitted Date">
                                                    <ItemTemplate>
                                                        <asp:label ID="lblSubmittedDate" runat="server" Text='<%# Eval("SubmittedDate") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                               <asp:TemplateField HeaderText="Status">
                                                    <ItemTemplate>
                                                        <asp:label ID="lblStatus" runat="server" Text='<%# Eval("Status") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField>
                                                    <ItemTemplate>
                                                        <asp:linkbutton Text="Download" runat="server" CommandName="Download" CommandArgument='<%# Eval("UploadPath") %>' OnClick="DownloadFile"/>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" BorderStyle="Solid"
                                            BorderWidth="2" Font-Bold="True" ForeColor="Black" Height="5px" HorizontalAlign="Center"
                                            VerticalAlign="Middle" />
                                    </asp:GridView>
                                </caption>
                            </table>
                        </asp:Panel>
                    </center>
                </asp:Panel>
            </center>
        </center>
    </div>
    </form>
</body>
</html>


