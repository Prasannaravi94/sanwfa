<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Rpt_DCR_View.aspx.cs" Inherits="Reports_Rpt_DCR_View" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DCR View Report</title>
    <link type="text/css" rel="stylesheet" href="../../css/repstyle.css" />
    <script type="text/javascript" src="//ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <link href="//cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/3.0.3/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="//cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/3.0.3/js/bootstrap.min.js"></script>
    <link href="//cdn.rawgit.com/davidstutz/bootstrap-multiselect/master/dist/css/bootstrap-multiselect.css" rel="stylesheet" type="text/css" />
    <script src="//cdn.rawgit.com/davidstutz/bootstrap-multiselect/master/dist/js/bootstrap-multiselect.js" type="text/javascript"></script>
    <%--  <script type="text/javascript" src="../../JsFiles/common.js"></script>
     <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>--%>
    <script type="text/javascript">
        function PrintGridData() {
            // alert('test');
            var prtGrid = document.getElementById('<%=pnlContents.ClientID %>');
            prtGrid.border = 1;
            var prtwin = window.open('', 'PrintGridViewData', 'left=0,top=0,width=800,height=500,tollbar=0,scrollbars=1,status=0,resizable=yes');
            prtwin.document.write(prtGrid.outerHTML);
            prtwin.document.close();
            prtwin.focus();
            prtwin.print();
            prtwin.close();
        }

    </script>
    <script type="text/javascript">
        $(function () {
            $('[id*=ddlDate]').multiselect({
                includeSelectAllOption: true
            });
        });
    </script>

    <style type="text/css">
        .ddl {
            border: 1px solid #1E90FF;
            border-radius: 4px;
            margin: 2px;
            font-size: 11px;
            font-family: Calibri;
            -webkit-appearance: none;
            width: 300px;
            background-image: url('css/download%20(2).png');
            background-position: 88px;
            background-position: 88px;
            background-repeat: no-repeat;
            text-indent: 0.01px; /*In Firefox*/
        }

        .dd {
            border: 1px solid #1E90FF;
            border-radius: 4px;
            margin: 2px;
            width: 70px;
            background-image: url('css/download%20(2).png');
            background-position: 88px;
            background-repeat: no-repeat;
            text-indent: 0.01px; /*In Firefox*/
        }

        .ddl1 {
            border: 1px solid #1E90FF;
            border-radius: 5px;
            -webkit-appearance: none;
            width: 190px;
            height: 21px;
            font-weight: bold;
            background-image: url('Images/arrow_sort_d.gif');
            background-repeat: no-repeat;
            text-indent: 0.01px; /*In Firefox*/
        }

        #effect {
            width: 180px;
            height: 160px;
            padding: 0.4em;
            position: relative;
            overflow: auto;
        }

        .textbox {
            width: 185px;
            height: 14px;
        }

        .tr_det_head {
            font-family: Verdana;
            color: White;
            font-size: 9pt;
            height: 22px;
            font-weight: bold;
            font-family: Calibri;
            background: #0097AC;
            border-color: Black;
        }
        .tr_NF_head
        {
            font-family: Verdana;
            color: White;
            font-size: 9pt;
            height: 22px;
            font-weight: bold;
            font-family: Calibri;
            background: #0097AC;
        }
        .tr_NF_empty
        { 
            font-size: 9pt;
            height: 22px;
            font-weight: bold;
            font-family: Calibri; 
        }
        .tblNF_Data
        {
            height: 18px;
            border:none;
        }
        .tbldetail_main {
            font-family: Verdana;
            font-size: 7.8pt;
            height: 17px;
            border: 1px solid;
            border-color: #999999;
        }

        .tbldetail_Data {
            height: 18px;
        }

        .Holiday {
            color: Red;
            font-size: 9pt;
            font-family: Calibri;
        }

        .NoRecord {
            font-size: 10pt;
            font-weight: bold;
            color: Red;
            background-color: AliceBlue;
        }
    </style>


    <script type="text/javascript" src="//ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
      <script type="text/javascript">
        function PrintPanel() {
            var panel = document.getElementById("form1");
            var printWindow = window.open('', '', 'height=400,width=800');
            printWindow.document.write('<html><head>');
            printWindow.document.write('</head><body >');
            printWindow.document.write(panel.innerHTML);
            printWindow.document.write('</body></html>');
            printWindow.document.close();
            //setTimeout(function () {
                printWindow.print();
            //}, 500);
            return false;
        }
    </script>
    <script type="text/javascript">
        //$(function () {
        //    $('#btnExcel').click(function () {
        //        var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#ExportDiv').html())
        //        location.href = url
        //        return false
        //    })
        //})
        //function btnExcelFun() {
        //    var htmltable = document.getElementById('form1');
        //    var html = htmltable.outerHTML;
        //    window.open('data:application/vnd.ms-excel,' + encodeURIComponent(html));
        //}
        $(function () {
            $('#btnExcel').click(function () {
                var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#ExportDiv').html())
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
            <center>

                <div id="pnlbutton" runat="server">
                    <table width="100%">
                        <tr>
                            <td width="80%"></td>
                            <td align="right">
                                <table>
                                    <tr>
                                        <td>
                                            <asp:Button ID="btnPrint" runat="server" Text="Print" Font-Names="Verdana" Font-Size="10px"
                                                BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                                OnClientClick="PrintGridData()" />
                                        </td>
                                        <td>
                                            <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                                BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px" 
                                                />
                                        </td>
                                        <td>
                                            <asp:Button ID="btnPDF" runat="server" Text="PDF" Font-Names="Verdana" Font-Size="10px"
                                                BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                                OnClientClick="PrintPanel()" />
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
                </div>

                <asp:Panel ID="pnlContents" runat="server" Width="100%">
                    <table border="0" width="90%">
                        <tr align="center">
                            <td>
                                <asp:Label ID="lblTitle" runat="server" Font-Size="Small" Font-Bold="True" Font-Underline="true"></asp:Label>
                                <span style="color: Red"></span>
                            </td>
                        </tr>
                        <tr>
                            <td align="center">
                                <asp:Label ID="lblHead" runat="server" Text="Daily Call Report for " Font-Underline="True"
                                    Font-Size="Small" Font-Bold="True"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="center">
                                <%--<span style="font-family: Verdana">Field Force Name :</span>--%>
                                <asp:Label ID="lblFieldForceName" Font-Bold="true" Visible="false" Font-Names="Verdana" runat="server"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 20px"></td>
                        </tr>
                        <tr>
                            <td align="center">
                                <table>
                                    <tr>
                                        <td>
                                            <asp:Label ID="lblDate" SkinID="lblMand" Text=" Select the Date to View: " runat="server"></asp:Label>
                                        </td>
                                        <td style="width: 280px">
                                            <%-- <asp:DropDownList ID="ddlDate" runat="server" 
                                            SkinID="ddlRequired">
                                        </asp:DropDownList>--%>
                                            <asp:ListBox ID="ddlDate" runat="server" SelectionMode="Multiple"></asp:ListBox>
                                        </td>
                                        <td>
                                            <asp:Button ID="btnSubmit" runat="server" Width="30px" Height="25px" Text="Go"
                                                CssClass="BUTTON" OnClick="btnSubmit_Click" />
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 20px"></td>
                        </tr>
                        <tr>
                            <td align="center">
                                <asp:Label ID="lblView" Text="Select the Date and Click the Go Button" Style="color: Red; font-family: Verdana;" Font-Bold="true" runat="server"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <asp:GridView ID="gvMyDayPlan" runat="server" Width="100%" HorizontalAlign="Center"
                                    BorderWidth="1" CellPadding="2" EmptyDataText="No Data found for View" AutoGenerateColumns="false"
                                    CssClass="mGrid">
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No" ItemStyle-Width="50" HeaderStyle-BorderWidth="1"
                                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSNo" runat="server" Font-Size="9pt" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Activity_Date" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="Pln_Date" runat="server" Font-Size="9pt" Text='<%#Eval("Pln_Date")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Time" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="Pln_Time" runat="server" Font-Size="9pt" Text='<%#Eval("Pln_Time")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Cluster name" ItemStyle-Width="120" HeaderStyle-BorderWidth="1"
                                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="txtClustername" runat="server" Font-Size="9pt" Text='<%#Eval("ClstrName")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="WorkType Name" ItemStyle-Width="120" HeaderStyle-BorderWidth="1"
                                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="txtWorkTypeName" runat="server" Font-Size="9pt" Text='<%#Eval("Worktype_Name_B")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Remarks" HeaderStyle-BorderWidth="1" HeaderStyle-Font-Size="8pt"
                                            ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="txtremarks" runat="server" Font-Size="9pt" Text='<%#Eval("remarks")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                        VerticalAlign="Middle" />
                                </asp:GridView>
                            </td>
                        </tr>
                        <tr>
                            <td align="center">
                                <asp:GridView ID="gv" runat="server" Width="50%"
                                    CellPadding="2" RowStyle-HorizontalAlign="Center" EmptyDataText="No Data found for View"
                                    CssClass="mGrid" AutoGenerateColumns="false">
                                    <HeaderStyle HorizontalAlign="Center" />
                                    <Columns>
                                        <asp:TemplateField HeaderText="Capture View" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Image ID="Image2" runat="server" Width="200" Height="200" ImageUrl='<%#Eval("imgurl")%>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                        VerticalAlign="Middle" />
                                </asp:GridView>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <asp:Panel runat="server" ID="pnlRCPA">
                                </asp:Panel>
                            </td>
                        </tr>
                    </table>

                    <div id="ExportDiv" runat="server">
                    </div>
                </asp:Panel>

                <br />
            </center>
        </div>

    </form>

</body>
</html>
