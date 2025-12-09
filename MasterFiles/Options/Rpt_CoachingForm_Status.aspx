<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Rpt_CoachingForm_Status.aspx.cs" Inherits="MasterFiles_Options_Rpt_CoachingForm_Status" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SAN eReport</title>
</head>
<style type="text/css">
    .tblCellFont {
        font-size: 9pt;
        font-family: Calibri;
    }

    #loading {
        display: block;
        position: absolute;
        top: 0;
        left: 0;
        z-index: 100;
        width: 100vw;
        height: 100vh;
        background-color: rgba(192, 192, 192, 0.5);
        background-image: url("../../Images/loader.gif");
        background-repeat: no-repeat;
        background-position: center;
    }

    #page {
        display: none;
    }
</style>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.1.0/jquery.min.js"></script>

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
     $(document).ready(function () {

         function exportTableToCSV($table, filename) {

             var $rows = $table.find('tr:has(td)'),

                 // Temporary delimiter characters unlikely to be typed by keyboard
                 // This is to avoid accidentally splitting the actual contents
                 tmpColDelim = String.fromCharCode(11), // vertical tab character
                 tmpRowDelim = String.fromCharCode(0), // null character

                 // actual delimiter characters for CSV format
                 colDelim = '","',
                 rowDelim = '"\r\n"',

                 // Grab text from table into CSV formatted string
                 csv = '"' + $rows.map(function (i, row) {
                     var $row = $(row),
                         $cols = $row.find('td');

                     return $cols.map(function (j, col) {
                         var $col = $(col),
                             text = $col.text();

                         return text.replace(/"/g, '""'); // escape double quotes

                     }).get().join(tmpColDelim);

                 }).get().join(tmpRowDelim)
                     .split(tmpRowDelim).join(rowDelim)
                     .split(tmpColDelim).join(colDelim) + '"';
                 // Data URI
             
             var isiPad = navigator.userAgent.match(/iPad/i) != null;
             var isiPhone = navigator.userAgent.match(/iPhone/i) != null;
             if (isiPad || isiPhone) {
                 var csvData = 'data:text/csv,' + encodeURIComponent(csv.replace(/\" \"/g, '\"\"'));
                 window.open(csvData, "_blank");
             }
             else {
                 var csvData = 'data:text/csv;charset=utf-8,' + encodeURIComponent(csv.replace(/\" \"/g, '\"\"'));
                 /*$(this)
                 .attr({
                     'download': filename,
                     'href': csvData,
                     'target': '_blank'
                 });*/

                 var downloadLink = document.createElement("a");
                 downloadLink.href = csvData;
                 downloadLink.download = filename;
                 document.body.appendChild(downloadLink);

                 var click_ev = document.createEvent("MouseEvents");
                 //				    // initialize the event
                 click_ev.initEvent("click", true /* bubble */, true /* cancelable */);
                 //				    // trigger the event
                 downloadLink.dispatchEvent(click_ev);
                 document.body.removeChild(downloadLink);
             }
         }
         

         $("#btnExcel").on('click', function (event) {
             // CSV
             var today = new Date();
             var y = today.getFullYear();
             // JavaScript months are 0-based.
             var m = today.getMonth() + 1;
             var d = today.getDate();
             var h = today.getHours();
             var mi = today.getMinutes();
             var s = today.getSeconds();
             var csvfilename = 'KPI_' + y + "_" + m + "_" + d + "_" + h + "_" + mi + "_" + s + ".csv";
             var args = [$('#GrdFixation'), csvfilename];

             exportTableToCSV.apply(this, args);

             // If CSV, don't do event.preventDefault() or return false
             // We actually need this to be a typical hyperlink
         });
     });


//    $(function () {
//        $('#btnExcel').click(function () {
//            var url = 'data:application/vnd.openxmlformats-officedocument.spreadsheetml.sheet,' + encodeURIComponent($('#pnlContents').html())
//            window.open(url, "_blank");
//            return false
//        })
//    })
</script>

<script type="text/javascript" language="Javascript">
    function RefreshParent() {
        var isiPad = navigator.userAgent.match(/iPad/i) != null;
        var isiPhone = navigator.userAgent.match(/iPhone/i) != null;
        if (isiPad || isiPhone) {
            closeWindow();
        } else {
            window.close();
        }
    }
    function closeWindow() {
        history.go(-1);
    }
</script>

<script language="javascript" type="text/javascript">
    function callServerButtonEvent(a, b) {
        document.getElementById('<%=lblMonthExc.ClientID%>').value = a;
        document.getElementById("LinkBtn").click();
    }
</script>
<body>
    <form id="form1" runat="server">
        <table>
            <tr>
                <td>
                    <asp:TextBox ID="lblMonthExc" runat="server" ForeColor="White" Width="1px" Height="1px"
                        BackColor="White" Visible="false"></asp:TextBox>
                    <asp:Button ID="LinkBtn" runat="server" Font-Names="Verdana" Font-Size="10px" BorderColor="Black"
                        BorderStyle="Solid" Width="1px" Height="1px" OnClick="LinkBtn_Click" Visible="false" />
                </td>
            </tr>
        </table>
        <div>
            <center>
                <table width="100%">
                    <tr>
                        <td width="80%"></td>
                        <td align="right">
                            <table>
                                <tr style="float: right; margin-right: 10px;">
                                    <td>
                                        <asp:ImageButton ID="btnPrint" ImageUrl="~/Images/printer.png" runat="server" Width="35px"
                                            Height="30px" OnClientClick="return PrintPanel();" />
                                        &nbsp;&nbsp;&nbsp;
                                    </td>
                                    <td>
                                        <img id="btnExcel" src="../../Images/Excels.png" Height="30px" Width="35px"/>
                                        <%--<asp:ImageButton ID="btnExcelnew" ImageUrl="~/Images/Excels.png" runat="server" Height="30px"
                                            Width="35px" OnClick="ExportCSV" />--%>
                                        <%--<asp:ImageButton ID="btnExcel" ImageUrl="~/Images/Excels.png" runat="server" Height="30px"
                                    Width="35px" />--%>
                                    &nbsp;&nbsp;&nbsp;
                                    </td>
                                    <td>
                                        <img src="../../Images/closebtn.png" height="30px" width="35px" onclick="RefreshParent()" />
                                        <%--<asp:ImageButton ID="btnClose" ImageUrl="~/Images/closebtn.png" runat="server" Height="30px"
                                    Width="35px" OnClientClick="RefreshParent()" />--%>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
                <center>
                    <asp:Panel ID="pnlContents" runat="server">
                        <div align="center">

                            <asp:Label ID="lblHead" runat="server" Text="Coaching Format Status " Font-Underline="True"
                                Font-Bold="True" Font-Names="Verdana" Font-Size="11pt"></asp:Label>
                            <br />
                            <br />
                            <asp:Label ID="LblForceName" runat="server" Font-Bold="True" Font-Names="Verdana"
                                Font-Size="9pt"></asp:Label>
                        </div>
                        <br />
                        <table width="100%" align="center">

                            <tr>
                                <td>
                                    <%--<asp:Table ID="tblhq" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                                    Width="95%">
                                </asp:Table>--%>
                                    <asp:GridView ID="GrdFixation" ClientIDMode="Static" runat="server" AlternatingRowStyle-CssClass="alt"
                                        AutoGenerateColumns="true" CssClass="mGrids" EmptyDataText="No Records Found"
                                        GridLines="Both" HorizontalAlign="Center" BorderWidth="1" OnRowCreated="GrdFixation_RowCreated"
                                        ShowHeader="False" Width="95%" Font-Names="calibri" OnRowDataBound="GrdFixation_RowDataBound"
                                        Font-Size="Small">
                                        <HeaderStyle Font-Bold="False" />
                                        <PagerStyle CssClass="pgr" />
                                        <SelectedRowStyle BackColor="BurlyWood" />
                                        <AlternatingRowStyle CssClass="alt" />
                                        <RowStyle HorizontalAlign="left" VerticalAlign="Middle" Font-Size="Small" Font-Names="calibri" />
                                        <Columns>
                                        </Columns>
                                        <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" BorderStyle="Solid"
                                            BorderWidth="2" Font-Bold="True" ForeColor="Black" Height="5px" HorizontalAlign="Center"
                                            VerticalAlign="Middle" />
                                    </asp:GridView>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </center>

            </center>
        </div>
    </form>
</body>
</html>
