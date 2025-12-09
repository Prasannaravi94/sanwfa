<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Manager_Audit_Report.aspx.cs" Inherits="Manager_Audit_Report" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manager - Audit Report</title>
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
            /*background:url(menubg.gif) center center repeat-x;*/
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
<body style="background:white">
    <form id="form1" runat="server">
    <div>
  
         <table width="100%" id="tbl5" runat="server">
            <tr>
                <td width="80%">
                    
                </td>
                <td style="float: right;">
                    <table id="tblfm" runat="server" >
                        <tr style="float: right; margin-right: 10px;">
                            <td>
                                 <asp:ImageButton ID="btnPrint" ImageUrl="~/Images/printer.png" runat="server" Width="35px" 
                                    Height="30px" OnClientClick="return PrintPanel();" />
                            </td>
                            <td>
                                <asp:ImageButton ID="btnExcel" ImageUrl="~/Images/Excels.png" runat="server" Height="30px"
                                    Width="35px" />
                            </td>
                            <td>
                                <asp:ImageButton ID="btnClose" ImageUrl="~/Images/closebtn.png" runat="server" Height="30px"
                                    Width="35px" OnClientClick="RefreshParent()" />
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
                    <asp:Label ID="lblHead" runat="server" Text="Manager Audit Report"
                        Font-Underline="True" Font-Bold="True" Font-Names="Verdana" Font-Size="11pt" ForeColor="#FF0066"></asp:Label>
                    <br />
                    <asp:Label ID="LblForceName" runat="server" Font-Bold="True" Font-Names="Verdana"
                        Font-Size="9pt" ForeColor="#009933"></asp:Label>
                </div>
         
        </center>
        <br />
        <br />
        <center>
            <asp:GridView ID="grdReport" runat="server" Width="97%" HorizontalAlign="Center"
                AutoGenerateColumns="False" EmptyDataText="No Records Found"
                CssClass="mGrid" 
                GridLines="None"  PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt"  OnRowDataBound="grdReport_RowDataBound">
                <HeaderStyle Font-Bold="False"  BackColor="LightBlue"/>
                <PagerStyle CssClass="gridview1"></PagerStyle>
                <SelectedRowStyle BackColor="BurlyWood" />
                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                <Columns>
                  <%--  <asp:TemplateField HeaderText="S.No">
                        <ItemTemplate>
                            <asp:Label ID="lblSNo" runat="server" Text='<%# (grdReport.PageIndex * grdReport.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                        </ItemTemplate>
                        <ItemStyle Width="100px" />
                    </asp:TemplateField>--%>
                     <asp:TemplateField HeaderText="S No">
                       
                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left" Width="60px"></ItemStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblNumber" runat="server" Text='<%#   Bind("RowNumber") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Login FieldForce Name">
                       
                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left" Width="400px"></ItemStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblName" runat="server" Text='<%#   Bind("Manager_Name") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>                   
                  <asp:TemplateField HeaderText="Emp Id">
                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left" Width="60px"></ItemStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblSFid" runat="server" Text='<%#   Bind("sf_emp_id") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField> 
                      <asp:TemplateField HeaderText="Mode of Report" HeaderStyle-Width="100px"
                        HeaderStyle-ForeColor="white">                      
                     
                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left" Width="280px"></ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblMode" runat="server" Text='<%# Bind("Mode_of_Repeat") %>'></asp:Label></a>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField  HeaderText="Selected Month" HeaderStyle-ForeColor="white" HeaderStyle-Width="100px">
                                            
                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left" Width="220px"></ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                        <ItemTemplate>
                            <asp:Label ID="lbljoin" runat="server" Text='<%# Bind("MonthData") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Viewed On " HeaderStyle-Width="100px" HeaderStyle-ForeColor="white">                      
                    
                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left" Width="220px"></ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" Width="150px"></HeaderStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblsfName" runat="server" Text='<%# Bind("Login") %>'></asp:Label></a>
                        </ItemTemplate>
                    </asp:TemplateField>
                  
                    <asp:TemplateField HeaderText="Selected Fieldforce" HeaderStyle-Width="100px"
                        HeaderStyle-ForeColor="white">
                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left" Width="650px"></ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" Width="150px"></HeaderStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblDesiName" runat="server" Text='<%# Bind("To_Name") %>'></asp:Label>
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
    </form>
</body>
</html>
