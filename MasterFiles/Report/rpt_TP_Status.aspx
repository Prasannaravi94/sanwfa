<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rpt_TP_Status.aspx.cs" Inherits="MasterFiles_Report_rpt_TP_Status" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            height: 19px;
        }
    </style>
     <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
     <script type="text/javascript">
         $(function () {
             $('#btnExcel').click(function () {
                 var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                 location.href = url
                 return false
             })
         })
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
      <center>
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
                                            BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                            OnClick="btnPrint_Click" />
                                    </td>
                                    <td>
                                        <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                            BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                           OnClick="btnExcel_Click"/>
                                    </td>
                                    <td>
                                        <asp:Button ID="btnPDF" runat="server" Text="PDF" Visible="false" Font-Names="Verdana" Font-Size="10px"
                                            BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                            OnClick="btnPDF_Click" />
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
            </asp:Panel>
            <asp:Panel ID="pnlContents" runat="server" Width="100%">
                <div align="center">
                    <asp:Label ID="lblHead" runat="server" Text="TP Status" Font-Underline="True" Font-Bold="True"
                        Font-Size="Small"></asp:Label>
                </div>
                <br />
                <br />

                <table width="100%" align="center">
                    <tbody>
                        <tr>
                            <td align="center" class="auto-style1">
                                <asp:Label ID="lblFieldForce" runat="server" Font-Bold="True" Font-Size="Small"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;
                           
                                <asp:Label ID="lblMonth" runat="server" Font-Bold="True" Font-Size="Small"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;
                           
                                <asp:Label ID="lblYear" runat="server" Font-Bold="True" Font-Size="Small"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                </td>
                            </tr>
                       
                        <tr>
                            <td align="center" width="100%">
                                <asp:GridView ID="grdtpstatus" runat="server" AutoGenerateColumns="false" width="80%"
                                     EmptyDataText="No Data found for View"  OnRowDataBound="grdtpstatus_row_databound">
                                  <HeaderStyle Font-Bold="False" />
                                      <SelectedRowStyle BackColor="BurlyWood" />
                                   
                                        <HeaderStyle BorderWidth="1" />
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-BackColor="#006666" HeaderStyle-ForeColor="white" HeaderStyle-Font-Names="Calibri" HeaderStyle-Font-Size="11px">
                            <ItemTemplate>
                                <asp:Label ID="lbno" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>' Font-Names="Calibri" Font-Size="11px"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="FieldForce Name" HeaderStyle-BackColor="#006666" HeaderStyle-ForeColor="white" HeaderStyle-Font-Names="Calibri" HeaderStyle-Font-Size="11px">
                            <ItemTemplate>
                                <asp:Label ID="lblparticular1" runat="server" Text='<%#Eval("Sf_Name") %>' Font-Names="Calibri" Font-Size="11px"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                                  <asp:TemplateField HeaderText="Designation" HeaderStyle-BackColor="#006666" HeaderStyle-ForeColor="white" HeaderStyle-Font-Names="Calibri" HeaderStyle-Font-Size="11px">
                            <ItemTemplate>
                                <asp:Label ID="lblparticular2" runat="server" Text='<%#Eval("sf_Designation_Short_Name") %>' Font-Names="Calibri" Font-Size="11px"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                                         <asp:TemplateField HeaderText="Hq" HeaderStyle-BackColor="#006666" HeaderStyle-ForeColor="white" HeaderStyle-Font-Names="Calibri" HeaderStyle-Font-Size="11px">
                            <ItemTemplate>
                                <asp:Label ID="lblparticular3" runat="server" Text='<%#Eval("Sf_HQ") %>' Font-Names="Calibri" Font-Size="11px"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                                         <asp:TemplateField HeaderText="Emp_Id" HeaderStyle-BackColor="#006666" HeaderStyle-ForeColor="white" HeaderStyle-Font-Names="Calibri" HeaderStyle-Font-Size="11px">
                            <ItemTemplate>
                                <asp:Label ID="lblempid" runat="server" Text='<%#Eval("sf_emp_id") %>' Font-Names="Calibri" Font-Size="11px"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                                               
                                          <asp:TemplateField HeaderText="Tp Status" HeaderStyle-BackColor="#006666"  HeaderStyle-ForeColor="white" HeaderStyle-Font-Names="Calibri" HeaderStyle-Font-Size="11px">
                            <ItemStyle  Width="40px"></ItemStyle>
                                                <ItemTemplate>
                                <asp:Label ID="lblstatus" runat="server" Text='<%#Eval("Change_Status") %>' Font-Names="Calibri" Font-Size="11px"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                                          <asp:TemplateField HeaderText="Tp Entry_Date" HeaderStyle-BackColor="#006666" HeaderStyle-ForeColor="white" HeaderStyle-Font-Names="Calibri" HeaderStyle-Font-Size="11px">
                           <ItemStyle  Width="60px"></ItemStyle>
                                                <ItemTemplate>
                                <asp:Label ID="lblsubdte" runat="server" Text='<%#Eval("submission_date") %>' Font-Names="Calibri" Font-Size="11px"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                                       
                                          <asp:TemplateField HeaderText="Tp Approved_Date" HeaderStyle-BackColor="#006666" HeaderStyle-ForeColor="white" HeaderStyle-Font-Names="Calibri" HeaderStyle-Font-Size="11px">
                            <ItemStyle  Width="70px"></ItemStyle>
                                               <ItemTemplate>
                                <asp:Label ID="lblconformdate" runat="server" Text='<%#Eval("Confirmed_Date") %>' Font-Names="Calibri" Font-Size="11px"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
       <%--                                  <asp:TemplateField HeaderStyle-Font-Names="Calibri" HeaderStyle-Font-Size="11px">

                                             
                                             <HeaderTemplate >
                        <table border="1" style="border-collapse:collapse;background-color:#006666" width="100%">
                            <tr>
                                <td >
                                    <table align="center">
                            <tr>
                                <td align="center">
                                 <asp:Label ID="lbltour" runat="server" Text="Tour Plan" ForeColor="White" Font-Names="Calibri" Font-Size="11px"></asp:Label>
                                </td>
                            </tr> 
                             </table>
                                    </td></tr>
                            <tr>
                                <td>
                                    <table border="1" style="border-collapse:collapse" width="100%">
                                        <tr>
                                            <td>
                                    <asp:Label ID="lblstatus" runat="server" Text="Status" Width="55px" BackColor="#006666" ForeColor="white" Font-Names="Calibri" Font-Size="11px"></asp:Label></td><td><asp:Label ID="lblentrydate" runat="server" Text="Entry Date" ForeColor="white" Font-Names="Calibri" width="60px" Font-Size="11px"></asp:Label></td>
                                            <td><asp:Label ID="lblapprvedate" runat="server" Text="Approve Date" Width="60px" BackColor="#006666" ForeColor="White" Font-Names="Calibri" Font-Size="11px"></asp:Label></td>
                                </tr></table>
                            </tr>
                            </table>
                                               
                       
                    </HeaderTemplate>
                    <ItemTemplate>
                        <table border="1" style="border-collapse:collapse" width="100%">
                            <tr>
                               <td Width="55px"><asp:Label ID="lblchangestatus" runat="server" Text='<%# Eval("Change_Status") %>' Font-Names="Calibri" Font-Size="11px"></asp:Label></td>
                             <td width="60px"><asp:Label ID="lblsudte" runat="server" Text='<%# Eval("submission_date") %>' Font-Names="Calibri" Font-Size="11px"></asp:Label></td>
                               <td width="60px"><asp:Label ID="lblconformdte" runat="server" Text='<%# Eval("Confirmed_Date") %>' Font-Names="Calibri" Font-Size="11px"></asp:Label></td>
                            </tr>
                        </table>

                    </ItemTemplate>
                        </asp:TemplateField>--%>
                                         <asp:TemplateField HeaderText="desigcolor" HeaderStyle-BackColor="#006666" HeaderStyle-ForeColor="white" Visible="false">
                            <ItemTemplate>
                                <asp:Label ID="lbldesig" runat="server" Text='<%#Eval("Desig_Color") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </asp:Panel>
        </center>
    </div>
    </form>
   <%-- <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <script>
        function fnExcelReport() {
            var tab_text = "<table border='2px'><tr bgcolor='#87AFC6'>";
            var textRange; var j = 0;
            tab = document.getElementById('grdtpstatus'); // id of table

            for (j = 0; j < tab.rows.length; j++) {
                tab_text = tab_text + tab.rows[j].innerHTML + "</tr>";
            }
            tab_text = tab_text + "</table>";
            var ua = window.navigator.userAgent;
            var msie = ua.indexOf("MSIE ");

            if (msie > 0 || !!navigator.userAgent.match(/Trident.*rv\:11\./))      // If Internet Explorer
            {
                txtArea1.document.open("txt/html", "replace");
                txtArea1.document.write(tab_text);
                txtArea1.document.close();
                txtArea1.focus();
                sa = txtArea1.document.execCommand("SaveAs", true, 'rpt_TP_Status.aspx.xls');
            }
            else                 //other browser not tested on IE 11
                var element = document.createElement('a');
            element.setAttribute('href', 'data:application/vnd.ms-excel,' + encodeURIComponent(tab_text));
            element.setAttribute('download', 'rpt_TP_Status.aspx.xls');
            element.style.display = 'none';
            document.body.appendChild(element);
            element.click();
            document.body.removeChild(element);
        }
    </script>--%>
</body>
</html>
