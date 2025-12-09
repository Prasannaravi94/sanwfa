<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rpt_NotLogin_Datewise.aspx.cs"
    Inherits="MasterFiles_ActivityReports_rpt_NotLogin_Datewise" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login Details</title>
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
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
    <link type="text/css" rel="stylesheet" href="../../css/repstyle.css" />
    <style type="text/css">
        .mGrid
        {
            width: 100%; /*background:url(menubg.gif) center center repeat-x;*/
            background: white;
        }
        .mGrid td
        {
            padding: 2px;
            border: solid 1px Black;
            border-color: Black;
            border-left: solid 1px Black;
            border-right: solid 1px Black;
            border-top: solid 1px Black;
            font-size: small;
            font-family: Calibri;
        }
        
        
        .mGrid th
        {
            padding: 4px 2px;
            color: white;
            background: #0097AC;
            border-color: Black;
            border-left: solid 1px Black;
            border-right: solid 1px Black;
            border-top: solid 1px Black;
            border-bottom: solid 1px Black;
            font-weight: normal;
            font-size: small;
            font-family: Calibri;
        }
        
        .mGrid .pgr
        {
            background: #A6A6D2;
        }
        .mGrid .pgr table
        {
            margin: 5px 0;
        }
        .mGrid .pgr td
        {
            border-width: 0;
            padding: 0 6px;
            text-align: left;
            border-left: solid 1px #666;
            font-weight: bold;
            color: White;
            line-height: 12px;
        }
        .mGrid .pgr th
        {
            background: #A6A6D2;
        }
        .mGrid .pgr a
        {
            color: #666;
            text-decoration: none;
        }
        .mGrid .pgr a:hover
        {
            color: #000;
            text-decoration: none;
        }
        td.stylespc
        {
            padding-bottom: 5px;
            padding-right: 5px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <div>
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
                                        OnClientClick="return PrintPanel();" Visible="false" />
                                </td>
                                <td>
                                    <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px" />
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
            <br />
            <asp:Panel ID="pnlContents" runat="server">
                <center>
                    <div align="center">
                        <asp:Label ID="lblHead" runat="server" Text="Login Details" Font-Underline="True"
                            Font-Bold="True" Font-Names="Verdana" Font-Size="11pt"></asp:Label>
                        <br />
                        <br />
                        <asp:Label ID="LblForceName" runat="server" Font-Bold="True" Font-Names="Verdana"
                            Font-Size="9pt"></asp:Label>
                    </div>
                </center>
                 <br />
                <div style="margin-left:40px">
                <asp:Label ID="lbllog" runat="server" Font-Bold="true" SkinID="lblMand" ><span style="color:Red">*</span> Yellow Color Indicates, Whoever Not Login in between Selected Dates</asp:Label>
                </div>
                <br />
                <center>
                    <asp:GridView ID="grdSalesForce" runat="server" Width="95%" HorizontalAlign="Center"
                        AutoGenerateColumns="false" EmptyDataText="No Records Found" CssClass="mGrid"
                        OnRowDataBound="RowDataBound_grdSalesForce" GridLines="None" PagerStyle-CssClass="pgr"
                        AlternatingRowStyle-CssClass="alt">
                        <HeaderStyle Font-Bold="False" BackColor="LightBlue" />
                        <PagerStyle CssClass="gridview1"></PagerStyle>
                        <SelectedRowStyle BackColor="BurlyWood" />
                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                        <Columns>
                            <asp:TemplateField HeaderText="S.No">
                                <ControlStyle Width="90%"></ControlStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text='<%# (grdSalesForce.PageIndex * grdSalesForce.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Sf_Code" Visible="false">
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblSF_Code" runat="server" Text='<%#   Bind("SF_Code") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Emp Code" HeaderStyle-Width="100px" HeaderStyle-ForeColor="white">
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblemp" runat="server" Text='<%# Bind("sf_emp_id") %>'></asp:Label></a>
                                </ItemTemplate>
                            </asp:TemplateField>
                             <asp:TemplateField  HeaderText="Joining Date" HeaderStyle-ForeColor="white">
                                            
                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                        <ItemTemplate>
                            <asp:Label ID="lbljoin" runat="server" Text='<%# Bind("sf_joining_date") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                            <asp:TemplateField HeaderText="FieldForce Name" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblsfName" runat="server" Text='<%# Bind("Sf_Name") %>'></asp:Label></a>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Designation" HeaderStyle-Width="80px" HeaderStyle-ForeColor="white">
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblDesiName" runat="server" Text='<%# Bind("sf_Designation_Short_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="HQ" HeaderStyle-ForeColor="white">
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblHQ" runat="server" Text='<%# Bind("Sf_HQ") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="First Level Manager" HeaderStyle-ForeColor="white" HeaderStyle-Width="250px" >
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblrep" runat="server" Text='<%# Bind("Reporting_Manager1") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                                <asp:TemplateField HeaderText="Second Level Manager" HeaderStyle-ForeColor="white" HeaderStyle-Width="250px" >
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblrep1" runat="server" Text='<%# Bind("Reporting_To_SF_2") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                     <asp:TemplateField  HeaderText="Last DCR Date" HeaderStyle-ForeColor="white">
                                            
                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                        <ItemTemplate>
                            <asp:Label ID="lbldcr" runat="server" Text='<%# Bind("Last_DCR_Date") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                            <asp:TemplateField HeaderText="Last Login Date" HeaderStyle-ForeColor="white" HeaderStyle-Width="150px" >
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lbldate" runat="server" Text='<%# Bind("lastdate") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                                <asp:TemplateField HeaderText="Duration of WO <br/> Login Days" HeaderStyle-ForeColor="white" HeaderStyle-Width="120px" >
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Center"></ItemStyle>
                                <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                <ItemTemplate >
                                    <asp:Label ID="lbldays"  runat="server" Text='<%# Bind("No_of_Days") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                         <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                    </asp:GridView>
                </center>
            </asp:Panel>
        </div>
    </div>
    </form>
</body>
</html>
