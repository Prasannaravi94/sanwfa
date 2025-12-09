<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rpt_Review_Report.aspx.cs"
    Inherits="MasterFiles_AnalysisReports_rpt_Review_Report" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .tableStyle1
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle1 th
        {
            text-align: left;
            background-color: #006699;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle1 td, .tableStyle1 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle1 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle1 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle1 td:hover
        {
            background-color: #e5423f;
        }
        /* Table2 */
        .tableStyle2
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle2 th
        {
            text-align: left;
            background-color: Green;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle2 td, .tableStyle2 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle2 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle2 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle2 td:hover
        {
            background-color: #e5423f;
        }
        /* Table3 */
        .tableStyle3
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle3 th
        {
            text-align: left;
            background-color: Maroon;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle3 td, .tableStyle3 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle3 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle3 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle3 td:hover
        {
            background-color: #e5423f;
        }
        /* Table4 */
        .tableStyle4
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle4 th
        {
            text-align: left;
            background-color: Olive;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle4 td, .tableStyle4 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle4 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle4 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle4 td:hover
        {
            background-color: #e5423f;
        }
        
        /* Table5 */
        .tableStyle5
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle5 th
        {
            text-align: left;
            background-color: Purple;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle5 td, .tableStyle5 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle5 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle5 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle5 td:hover
        {
            background-color: #e5423f;
        }
          /* Table19 */
        .tableStyle19
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle19 th
        {
            text-align: left;
            background-color: crimson;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle19 td, .tableStyle19 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle19 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle19 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle19 td:hover
        {
            background-color: #e5423f;
        }
        /* Table6 */
        .tableStyle6
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle6 th
        {
            text-align: left;
            background-color: Navy;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle6 td, .tableStyle6 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle6 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle6 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle6 td:hover
        {
            background-color: #e5423f;
        }
        
        /* Table7 */
        .tableStyle7
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle7 th
        {
            text-align: left;
            background-color: #A52A2A;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle7 td, .tableStyle7 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle7 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle7 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle7 td:hover
        {
            background-color: #e5423f;
        }
        /* Table8 */
        .tableStyle8
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle8 th
        {
            text-align: left;
            background-color: Teal;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle8 td, .tableStyle8 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle8 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle8 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle8 td:hover
        {
            background-color: #e5423f;
        }
        /* Table9 */
        .tableStyle9
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle9 th
        {
            text-align: left;
            background-color: #8A2BE2;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle9 td, .tableStyle9 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle9 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle9 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle9 td:hover
        {
        }
        /* Table10 */
        .tableStyle10
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle10 th
        {
            text-align: left;
            background-color: #F08080;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle10 td, .tableStyle10 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle10 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle10 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle10 td:hover
        {
        }
        /* Table11 */
        .tableStyle11
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle11 th
        {
            text-align: left;
            background-color: #6960EC;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle11 td, .tableStyle11 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle11 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle11 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle11 td:hover
        {
          
        }
        /* Table12 */
        .tableStyle12
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle12 th
        {
            text-align: left;
            background-color: #6B8E23;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle12 td, .tableStyle12 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle12 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle12 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle12 td:hover
        {
          
        }
        
        /* Table13 */
        
        .tableStyle13
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle13 th
        {
            text-align: left;
            background-color: #A0522D;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle13 td, .tableStyle13 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle13 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle13 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle13 td:hover
        {
            background-color: #e5423f;
        }
        
        /* Table14 */
        
        .tableStyle14
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle14 th
        {
            text-align: left;
            background-color: #008B8B;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle14 td, .tableStyle14 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle14 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle14 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle14 td:hover
        {
            background-color: #e5423f;
        }
        /* Table15 */
        
        .tableStyle15
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle15 th
        {
            text-align: left;
            background-color: #CD1C34;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle15 td, .tableStyle15 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle15 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle15 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle15 td:hover
        {
            background-color: #e5423f;
        }
        
        /* Table16 */
        
        .tableStyle16
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle16 th
        {
            text-align: left;
            background-color: #17BF9D;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle16 td, .tableStyle16 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle16 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle16 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle16 td:hover
        {
          
        }
        
        /* Table17 */
        
        .tableStyle17
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
        }
        /*Style for Table Head - TH*/
        .tableStyle17 th
        {
            text-align: left;
            background-color: #2B1B17;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle17 td, .tableStyle17 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle17 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle17 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle17 td:hover
        {
             background-color: #e5423f;
        }
        
        /* Table18 */
        
        .tableStyle18
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
            vertical-align: top;
        }
        /*Style for Table Head - TH*/
        .tableStyle18 th
        {
            text-align: left;
            background-color: #FF5733;
            color: #fff;
            text-align: left;
            padding: 25px;
        }
        /*TD and TH Style*/
        .tableStyle18 td, .tableStyle18 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 15px;
        }
        /*Table Even Columns Styles*/
        .tableStyle18 td:nth-child(even)
        {
            background-color: #afafaf;
        }
        /*Table ODD Columns Styles*/
        .tableStyle18 td:nth-child(odd)
        {
            background-color: #cfcfcf;
        }
        /*Table Column(Data) HOver Style*/
        .tableStyle18 td:hover
        {
            background-color: #e5423f;
        }
    </style>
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
    <script type="text/javascript">
        $(document).live('load', function () {
            $('#GrdDoctor tr').each(function () {
                var vara = $(this).find('td').html();
                if (vara != null)
                    alert($(this).find('td').html());
            });
        });
    </script>
    <link type="text/css" rel="stylesheet" href="../../css/repstyle.css" />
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
                                        OnClientClick="return PrintPanel();" />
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
            <asp:Panel ID="pnlContents" runat="server">
                <center>
                    <div align="center">
                        <asp:Label ID="lblHead" runat="server" Text="Rep Vs Manager - Comparison" Font-Underline="True"
                            Font-Bold="True" Font-Names="Verdana" Font-Size="11pt"></asp:Label>
                        <br />
                        <br />
                        <table width="80%">
                            <tr>
                                <td align="right">
                                    <asp:Label ID="lblSF" runat="server" Font-Names="Verdana" Font-Bold="true" ForeColor="Red"
                                        Text="FieldForce Name:" Font-Size="9pt"></asp:Label>
                                </td>
                                <td align="left">
                                    <asp:Label ID="LblForceName" runat="server" Font-Bold="True" Font-Names="Verdana"
                                        Font-Size="9pt"></asp:Label>
                                </td>
                                <td align="right">
                                    <asp:Label ID="Label1" runat="server" Font-Names="Verdana" Font-Bold="true" ForeColor="Red"
                                        Text="HQ:" Font-Size="9pt"></asp:Label>
                                </td>
                                <td align="left">
                                    <asp:Label ID="lblHQ" runat="server" Font-Bold="True" Font-Names="Verdana" Font-Size="9pt"></asp:Label>
                                </td>
                                <td align="right">
                                    <asp:Label ID="Label2" runat="server" Font-Names="Verdana" Font-Bold="true" ForeColor="Red"
                                        Text="Desig:" Font-Size="9pt"></asp:Label>
                                </td>
                                <td align="left">
                                    <asp:Label ID="lblDesig" runat="server" Font-Bold="True" Font-Names="Verdana" Font-Size="9pt"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="right">
                                    <asp:Label ID="Label4" runat="server" Font-Names="Verdana" Font-Bold="true" ForeColor="Red"
                                        Text="Employee Code:" Font-Size="9pt"></asp:Label>
                                </td>
                                <td align="left">
                                    <asp:Label ID="lblEmp" runat="server" Font-Bold="True" Font-Names="Verdana" Font-Size="9pt"></asp:Label>
                                </td>
                                <td align="right">
                                    <asp:Label ID="Label5" runat="server" Font-Names="Verdana" Font-Bold="true" ForeColor="Red"
                                        Text="State:" Font-Size="9pt"></asp:Label>
                                </td>
                                <td align="left">
                                    <asp:Label ID="lblSt" runat="server" Font-Bold="True" Font-Names="Verdana" Font-Size="9pt"></asp:Label>
                                </td>
                                <td align="right">
                                    <asp:Label ID="Label6" runat="server" Font-Names="Verdana" Font-Bold="true" ForeColor="Red"
                                        Text="Division:" Font-Size="9pt"></asp:Label>
                                </td>
                                <td align="left">
                                    <asp:Label ID="lblDiv" runat="server" Font-Bold="True" Font-Names="Verdana" Font-Size="9pt"></asp:Label>
                                </td>
                            </tr>
                        </table>
                    </div>
                </center>
         
            <br />
            <center>
                <table width="70%">
                    <tr>
                        <td style="vertical-align: top">
                            <table class="tableStyle1" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th colspan="2">
                                            WORKING INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            Total Working Days
                                        </td>
                                        <td>
                                            <asp:Label ID="lblWork" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Holiday & Sunday
                                        </td>
                                        <td>
                                            <asp:Label ID="lblHol" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Leave
                                        </td>
                                        <td>
                                            <asp:Label ID="lblLeave" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Fw Days
                                        </td>
                                        <td>
                                            <asp:Label ID="lblFW" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Non Field Days
                                        </td>
                                        <td>
                                            <asp:Label ID="lblNFW" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                        <td style="vertical-align: top">
                            <table class="tableStyle2" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th colspan="2">
                                            MASTER INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            Listed drs in List
                                        </td>
                                        <td>
                                            <asp:Label ID="lbldrs" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr id="chmrow" runat="server">
                                        <td>
                                             <asp:Label ID="lblchm" runat="server" Text="Chemist in  list "></asp:Label>
                                        </td>
                                        <td>
                                            <asp:Label ID="lblChem" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Unlisted drs in the List
                                        </td>
                                        <td>
                                            <asp:Label ID="lblUnlst" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr id="stkrow" runat="server">
                                        <td>
                                            <asp:Label ID="lblCIP" runat="server" Text="CIP in the List "></asp:Label>
                                        </td>
                                        <td>
                                            <asp:Label ID="lblstk" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Hospital List
                                        </td>
                                        <td>
                                            <asp:Label ID="lblHosp" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                        <td style="vertical-align: top">
                            <table class="tableStyle3" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th colspan="2">
                                            LISTED DR INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            Listed drs Met
                                        </td>
                                        <td>
                                            <asp:Label ID="lblmet" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Listed drs Seen
                                        </td>
                                        <td>
                                            <asp:Label ID="lblSeen" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Coverage
                                        </td>
                                        <td>
                                            <asp:Label ID="lblCov" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Call Average
                                        </td>
                                        <td>
                                            <asp:Label ID="lblCallAvg" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Missed Calls
                                        </td>
                                        <td>
                                            <asp:Label ID="lblmiss" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <br />
                            <br />
                        </td>
                    </tr>
                    <tr>
                        <td style="vertical-align: top">
                            <table id="tblchem" runat="server" class="tableStyle4" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th colspan="2">
                                            CHEMIST INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            <asp:Label ID="lblchmmet" runat="server" Text="Chemist Met"></asp:Label>
                                        </td>
                                        <td>
                                            <asp:Label ID="lblCMet" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:Label ID="lblchmsn" runat="server" Text="Chemist Seen"></asp:Label>
                                        </td>
                                        <td>
                                            <asp:Label ID="lblCSeen" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Call Average
                                        </td>
                                        <td>
                                            <asp:Label ID="lblCCall" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Missed Calls
                                        </td>
                                        <td>
                                            <asp:Label ID="lblCMiss" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                        <td style="vertical-align: top">
                            <table class="tableStyle5" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th colspan="2">
                                            UNLISTED DR INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            Unlisteddr Met
                                        </td>
                                        <td>
                                            <asp:Label ID="lblUMet" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Unlisteddr Seen
                                        </td>
                                        <td>
                                            <asp:Label ID="lblUseen" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Call Average
                                        </td>
                                        <td>
                                            <asp:Label ID="lblUCall" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Missed Calls
                                        </td>
                                        <td>
                                            <asp:Label ID="lblUmiss" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>

                        <td style="vertical-align: top">
                            <table class="tableStyle19" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th colspan="2">
                                            CIP INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            CIP Met
                                        </td>
                                        <td>
                                            <asp:Label ID="lblCIPMet" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            CIP Seen
                                        </td>
                                        <td>
                                            <asp:Label ID="lblCIPseen" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Call Average
                                        </td>
                                        <td>
                                            <asp:Label ID="lblCIPCall" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Missed Calls
                                        </td>
                                        <td>
                                            <asp:Label ID="lblCIPmiss" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                      
                    </tr>
                    <tr>
                        <td>
                            <br />
                            <br />
                        </td>
                    </tr>
                    <tr>
                         <td style="vertical-align: top">
                            <table class="tableStyle6" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th colspan="2">
                                            JOINT WORK INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            Joint Working Days
                                        </td>
                                        <td>
                                            <asp:Label ID="lblJWDays" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Joint Calls Met
                                        </td>
                                        <td>
                                            <asp:Label ID="lblJWMet" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Joint Calls Seen
                                        </td>
                                        <td>
                                            <asp:Label ID="lblJWSeen" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Joint Call Avg
                                        </td>
                                        <td>
                                            <asp:Label ID="lblJWCall" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                         <td style="vertical-align: top">
                            <table class="tableStyle10" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th>
                                            DR CATEGORY INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            <asp:Table ID="tbl" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                                                Width="95%">
                                            </asp:Table>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                         <td style="vertical-align: top">
                            <table class="tableStyle7" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th colspan="2">
                                            SAMPLE INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            Sample Given Qty
                                        </td>
                                        <td>
                                            <asp:Label ID="lblSamQty" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Sample Given drs
                                        </td>
                                        <td>
                                            <asp:Label ID="lblSamDrs" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Sample Given Products
                                        </td>
                                        <td>
                                            <asp:Label ID="lblSamProd" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                       
                    </tr>
                    <tr>
                        <td>
                            <br />
                            <br />
                        </td>
                    </tr>
                    <tr style="vertical-align: top">
                         <td style="vertical-align: top">
                            <table class="tableStyle8" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th colspan="2">
                                            INPUT INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            Input Given Qty
                                        </td>
                                        <td>
                                            <asp:Label ID="lblInQty" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Input Given drs
                                        </td>
                                        <td>
                                            <asp:Label ID="lblInDrs" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Input Given Products
                                        </td>
                                        <td>
                                            <asp:Label ID="lblInProd" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                     <td style="vertical-align: top">
                            <table class="tableStyle9" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th colspan="2">
                                            PRODUCT INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            No of Detailing drs
                                        </td>
                                        <td>
                                            <asp:Label ID="lblProdDet" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            No of Rx drs
                                        </td>
                                        <td>
                                            <asp:Label ID="lblPres" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" align="center" style="color: Red; font-weight: bold">
                                            Top 5 Products
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2">
                                            <asp:Table ID="tblProddet" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                                                Width="95%">
                                            </asp:Table>
                                            <asp:Label ID="lblNO" runat="server" Width="80%" ForeColor="Black" BackColor="AliceBlue"
                                                Visible="false" Height="20px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2"
                                                Font-Bold="True">  No Records Found</asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                      
                        <td style="vertical-align: top">
                            <table class="tableStyle11" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th>
                                            DR CATEGORY VISIT INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            <asp:Table ID="tblcat" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                                                Width="95%">
                                            </asp:Table>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                       
                    </tr>
                    <tr>
                        <td>
                            <br />
                            <br />
                        </td>
                    </tr>
                    <tr>
                         <td style="vertical-align: top">
                            <table class="tableStyle12" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th>
                                            DRS CATEGORY CALL ADHERENCE
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            <asp:Table ID="tblcatVisit" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                                                Width="95%">
                                            </asp:Table>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                        <td style="vertical-align: top">
                            <table class="tableStyle13" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th colspan="2">
                                            DRS VISIT
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            1 Visit Drs
                                        </td>
                                        <td>
                                            <asp:Label ID="lbl1Vis" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            2 Visit Drs
                                        </td>
                                        <td>
                                            <asp:Label ID="lbl2Vis" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            3 Visit Drs
                                        </td>
                                        <td>
                                            <asp:Label ID="lbl3Vis" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            More than 3 Visit Drs
                                        </td>
                                        <td>
                                            <asp:Label ID="lblmore" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                        <td style="vertical-align: top">
                            <table class="tableStyle14" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th colspan="2">
                                            TARGET & SALE INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            TARGET
                                        </td>
                                        <td>
                                            <asp:Label ID="lblTarget" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            SECONDARY SALE
                                        </td>
                                        <td>
                                            <asp:Label ID="lbltotsale" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            PRIMARY SALE
                                        </td>
                                        <td>
                                            <asp:Label ID="lblPrimSale" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            ACHIEVEMENT(%)
                                        </td>
                                        <td>
                                            <asp:Label ID="lblAchievement" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                      
                    </tr>
                    <tr>
                        <td>
                            <br />
                            <br />
                        </td>
                    </tr>
                    <tr>
                          <td style="vertical-align: top">
                            <table class="tableStyle15" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th colspan="2">
                                            OTHER INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            Total Sample Spent (in Rs/-)
                                        </td>
                                        <td>
                                            <asp:Label ID="Label11" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Total Input Spent (in Rs/-)
                                        </td>
                                        <td>
                                            <asp:Label ID="Label12" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Dr Service Spent (in Rs/-)
                                        </td>
                                        <td>
                                            <asp:Label ID="lblDrservice" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Expense Spent (in Rs/-)
                                        </td>
                                        <td>
                                            <asp:Label ID="lblexpSpent" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                        <td style="vertical-align: top">
                            <table class="tableStyle16" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th>
                                            SECONDARY SALE INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td align="center" style="color: Red; font-weight: bold">
                                            Top 5 Products Sale
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:Table ID="tblSec" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                                                Width="95%">
                                            </asp:Table>
                                            <asp:Label ID="lblNoRecord" runat="server" Width="80%" ForeColor="Black" BackColor="AliceBlue"
                                                Visible="false" Height="20px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2"
                                                Font-Bold="True">  No Records Found</asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                        <td style="vertical-align: top">
                            <table class="tableStyle17" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th colspan="2">
                                            TP INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            No. of HQ Plan
                                        </td>
                                        <td>
                                            <asp:Label ID="lblTPHq" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            No. of HQ Worked
                                        </td>
                                        <td>
                                            <asp:Label ID="lblDcrHq" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            No. of EX Plan
                                        </td>
                                        <td>
                                            <asp:Label ID="lblTPEx" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            No. of EX Worked
                                        </td>
                                        <td>
                                            <asp:Label ID="lblDcrEx" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            No. of OS Plan
                                        </td>
                                        <td>
                                            <asp:Label ID="lblTPOs" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            No. of OS Worked
                                        </td>
                                        <td>
                                            <asp:Label ID="lblDcrOs" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <%-- <tr>
                                        <td>
                                          No. of TP Deviation Days
                                        </td>
                                        <td>
                                            <asp:Label ID="Label21" runat="server"></asp:Label>
                                        </td>
                                    </tr>--%>
                                </tbody>
                            </table>
                        </td>
                       
                    </tr>
                    <tr>


                         <td style="vertical-align: top">
                            <table class="tableStyle18" style="vertical-align: top">
                                <thead>
                                    <tr>
                                        <th colspan="2">
                                            EXPENSE INFO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            HQ (<asp:Label ID="lblHdays" runat="server" ForeColor="Red"></asp:Label>)
                                        </td>
                                        <td>
                                            <asp:Label ID="lblExpHQ" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            EX (<asp:Label ID="lblEdays" runat="server" ForeColor="Red"></asp:Label>)
                                        </td>
                                        <td>
                                            <asp:Label ID="lblExpEx" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            OS (<asp:Label ID="lblOdays" runat="server" ForeColor="Red"></asp:Label>)
                                        </td>
                                        <td>
                                            <asp:Label ID="lblExpOs" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Miscellaneous
                                        </td>
                                        <td>
                                            <asp:Label ID="lblmiscel" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            Total
                                        </td>
                                        <td>
                                            <asp:Label ID="lbltotalexp" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                          
                    </tr>
                </table>
                <br />
                <br />
                <br />
                <br />
            </center>
               </asp:Panel>
        </div>
    </div>
    </form>
</body>
</html>
