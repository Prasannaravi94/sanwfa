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

                 var myBlob = new Blob([pnlContents.innerHTML], { type: 'application/vnd.ms-excel' });
                 var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                 var a = document.createElement("a");
                 document.body.appendChild(a);
                 a.href = url;
                 a.download = "ExportConsolidateView.xls";
                 a.click();
                 setTimeout(function () { window.URL.revokeObjectURL(url); }, 0);
                 //------Old Code----//
                // var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                 // location.href = url
                 //------Old Code----//
                 return false
             })
         })
    </script>

    <script language="Javascript" >
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
        function popzoom(sfcode) {
            var mnth = document.getElementById('<%= hidmnth.ClientID%>').value;
            var yr = document.getElementById('<%= hidyr.ClientID%>').value;
            strOpen = "Miscellanious_Zoom.aspx?sf_code=" + sfcode + "&month=" + mnth + "&year=" + yr + "",
             window.open(strOpen, 'popWindow', 'toolbar=0,scrollbars=1,location=0,statusbar=1,menubar=0,resizable=1,width=300,height=200,left = 0,top = 0');
        }


         function popzoom1(sfcode) {
            var mnth = document.getElementById('<%= hidmnth.ClientID%>').value;
            var yr = document.getElementById('<%= hidyr.ClientID%>').value;
            var divcode = document.getElementById('<%= hiddiv.ClientID%>').value;
            strOpen = "RptAutoExpense_Zoom.aspx?sf_code=" + sfcode + "&month=" + mnth + "&year=" + yr + "&divCode=" + divcode + "&flg=Zoom",
             window.open(strOpen, 'popWindow', 'toolbar=0,scrollbars=1,location=0,statusbar=1,menubar=0,resizable=1,width=800,height=600,left = 0,top = 0');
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
                         <td>
                         <asp:HiddenField ID="hidmnth" runat="server" />
                        <asp:HiddenField ID="hidyr" runat="server" />
                       <asp:HiddenField ID="hiddiv" runat="server" /></td>
                    </tr>
                    <tr>
                        <td align="center" colspan="3">
                            <asp:GridView ID="grdExpense" runat="server" Width="100%" HorizontalAlign="Center"
                                AutoGenerateColumns="false" Font-Size="10" EmptyDataText="No Records Found" GridLines="None"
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
                                            <asp:Label ID="lblSNo" runat="server" Text='<%# (grdExpense.PageIndex * grdExpense.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField Visible="false" HeaderText="SF_Code">
                                        <ItemStyle Width="300px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="Left"></ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblSF_Code"  runat="server" Text='<%# Bind("sf_Code") %>'></asp:Label>
                                        </ItemTemplate>   
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Fieldforce Name">
                                        <ItemStyle Width="300px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" Wrap="false"
                                            HorizontalAlign="Left"></ItemStyle>
                                        <ItemTemplate>
                                            <%--<asp:Label ID="lblSF_Name" runat="server" Text='<%# Bind("sf_Name") %>'></asp:Label>--%>
                                            <asp:LinkButton ID="lblSF_Name" runat="server" CausesValidation="False" Text='<%# Bind("sf_Name") %>' Font-Bold ="true" 
                                         
                                         OnClientClick='<%# "return popzoom1(\"" + Eval("SF_Code") + "\");" %>'>
                                        </asp:LinkButton>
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
                                            <asp:Label ID="lblDesignation_Name" runat="server" Text='<%# Bind("Designation_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Head Quater" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblsfName" runat="server" Text='<%# Bind("sf_HQ") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Employee_Code" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle Width="80px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblEmployee_Code" runat="server" Text='<%# Bind("usrdfd_Username") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Submission Date" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle width="80px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblApproval" runat="server" Text='<%# Bind("submission_date") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Admin Approval Date" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle width="80px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblAdminApproval" runat="server" Text='<%# Bind("admin_approval_date") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    
                                    <asp:TemplateField HeaderText="HQ DA" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle Width="60px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                            
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblsfAll" runat="server" Text='<%# Bind("allowance") %>'></asp:Label>
                                        </ItemTemplate>
                                       <FooterTemplate>
                                       <asp:Label ID="ftlblAll" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                       </FooterTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="EX DA" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle Width="60px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                            
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblsfAllEX" runat="server" Text='<%# Bind("allowance_EX") %>'></asp:Label>
                                        </ItemTemplate>
                                       <FooterTemplate>
                                       <asp:Label ID="ftlblAllEX" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                       </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="OS DA" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle Width="60px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                            
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblsfAllOS" runat="server" Text='<%# Bind("allowance_OS") %>'></asp:Label>
                                        </ItemTemplate>
                                       <FooterTemplate>
                                       <asp:Label ID="ftlblAllOS" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                       </FooterTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="TA(EX+OS)" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle Width="60px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                            
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblsfAllw1" runat="server" Text='<%# Bind("allowance1") %>'></asp:Label>
                                        </ItemTemplate>
                                       <FooterTemplate>
                                       <asp:Label ID="ftlblAll1" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                       </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Fare" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle Width="60px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblsfFare"  runat="server" Text='<%# Bind("fare") %>'></asp:Label>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        <asp:Label ID="ftlblFare" style="color:Red;font-weight:bold"  runat="server"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Additional Expense" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle Width="60px" BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblsfAddFare"  runat="server" Text='<%# Bind("rw_amount") %>'></asp:Label>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        <asp:Label ID="ftlblAddFare" style="color:Red;font-weight:bold"  runat="server"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="Label13" Style="text-align: center; font-family: Calibri" Text='<%# Eval("Fixed_Column1")%>'
                                                runat="server"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="Label14" Style="text-align: center; font-family: Calibri" Text='<%# Eval("Fixed_Column2")%>'
                                                runat="server"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="Label15" Style="text-align: center; font-family: Calibri" Text='<%# Eval("Fixed_Column3")%>'
                                                runat="server"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="Label16" Style="text-align: center; font-family: Calibri" Text='<%# Eval("Fixed_Column4")%>'
                                                runat="server"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="Label17" Style="text-align: center; font-family: Calibri" Text='<%# Eval("Fixed_Column5")%>'
                                                runat="server"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                     <asp:TemplateField HeaderText="Hotel accommodation" Visible="true" ItemStyle-HorizontalAlign="Center">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblhotelbill" Style="text-align: center; font-family: Calibri" Text='<%# Eval("Hotel_acc")%>'
                                                runat="server"></asp:Label>
                                        </ItemTemplate>
                                         <FooterTemplate>
                                          <asp:Label ID="fthotelbill" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Miscellaneous" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid"  BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <%--<asp:Label ID="lblmisamt"  runat="server" Text='<%# Bind("mis_Amt") %>'></asp:Label>--%>
                                             <asp:LinkButton ID="lblmisamt" runat="server" CausesValidation="False" Text='<%# Bind("mis_Amt") %>' Font-Bold ="true" 
                                            OnClientClick='<%# "return popzoom(\"" + Eval("SF_Code") + "\");" %>'>
                                            </asp:LinkButton>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                          <asp:Label ID="ftlblmisamt" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Applied <br/>Amount(By MR)" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle Width="90%"></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BackColor="LightBlue" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblAppliedAmnt" runat="server" Text='<%# Bind("tot") %>'></asp:Label>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                          <asp:Label ID="ftlblAppliedAmt" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Addition" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BackColor="Yellow" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblAddDetAmnt" runat="server" Text='<%# Bind("appAmnt") %>'></asp:Label>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                          <asp:Label ID="ftlblAddDetAmnt" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Deduction" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BackColor="Yellow" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblDetAmnt" runat="server" Text='<%# Bind("deductAmnt") %>'></asp:Label>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                          <asp:Label ID="ftlblDetAmnt" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Confirmed <br/>Amount(By Admin)" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BackColor="LightGreen" BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblConfirmAmnt" runat="server" Text='<%# Bind("confirmAmnt") %>'></asp:Label>
                                        </ItemTemplate>
                                         <FooterTemplate>
                                          <asp:Label ID="ftlblConfirmAmnt" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                      <asp:TemplateField HeaderText="Remarks" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BackColor="LightGreen" BorderWidth="1px" BorderColor="Black" Wrap="false"
                                            HorizontalAlign="center"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblRmks" runat="server" Text='<%# Bind("Rmks") %>'></asp:Label>
                                        </ItemTemplate>
                                        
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
