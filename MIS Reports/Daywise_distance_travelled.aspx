<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Daywise_distance_travelled.aspx.cs" Inherits="MIS_Reports_Daywise_distance_travelled" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title> 
    <style>
        table, th, td {
            border: 1px solid #a3a3a3;
            border-collapse: collapse;
            text-align:center;
        }
        
    </style>
</head>
<body>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/exceljs/4.3.0/exceljs.min.js"></script>

     
    <script type="text/javascript">
        var kmsdata = [];
        $(document).ready(function () {
            var namer = document.getElementById('<%= labelname.ClientID %>').value;
            $('#sfcname').html(namer);
            loaddata();
        });
        function loaddata() {
            $.ajax({
                type: "POST",
                url: "Daywise_distance_travelled.aspx/loaddata",
                async: false,
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (data) {
                    kmsdata = JSON.parse(data.d) || [];
                    if (kmsdata.length > 0) {
                        reloadtable();
                    }
                },
                error: function (response) { }
            });
        }
        function reloadtable() {

            $('#kmsdate tbody').html('');
            $('#kmsdate tfoot').html('');
            var str = '';
            var tstr = '';
            var slno = 1;
            var totkms = 0;
            for (var i = 0; i < kmsdata.length; i++) {
                slno = 1 + i;
                str += "<tr ><td>" + slno + "</td><td onclick=\"openpopup('" + kmsdata[i].Sf_Code + "','" + kmsdata[i].Activity_date + "')\"><a href=''>" + kmsdata[i].Activity_date + "</a></td><td>" + kmsdata[i].Total_Distance + "</td></tr>";
                totkms += parseFloat(kmsdata[i].Total_Distance);

            }
            tstr = "<tr><td colspan='2'>Total</td><td> " + totkms.toFixed(2) +" </td></tr>";
            $('#kmsdate tbody').append(str);
            $('#kmsdate tfoot').append(tstr);
        }   
        var popUpObjs;
        function openpopup(sfcode, fdate) {
            if (sfcode != '' && fdate != '') {
                popUpObjs = window.open("Daywisecallrepo.aspx?sf_code=" + sfcode + "&Date=" + fdate ,
                    "ModalPopUp1",
                    "toolbar=no," +
                    "scrollbars=yes," +
                    "location=no," +
                    "statusbar=no," +
                    "menubar=no," +
                    "addressbar=no," +
                    "resizable=yes," +
                    "width=800," +
                    "height=600," +
                    "left = 0," +
                    "top=0,target=_blank"
                );
                popUpObjs.focus();
            }
        }
        async function exportExcel() {
            const workbook = new ExcelJS.Workbook();
            const worksheet = workbook.addWorksheet('Daywise Distance');

            // Add title
            worksheet.mergeCells('A1', 'C1');
            worksheet.getCell('A1').value = 'Daywise Distance Travelled';
            worksheet.getCell('A1').alignment = { horizontal: 'center' };
            worksheet.getCell('A1').font = { bold: true, size: 14 };

            // Add subtitle
            worksheet.mergeCells('A2', 'C2');
            var fieldforceName = document.getElementById('sfcname').textContent;
            worksheet.getCell('A2').value = `FieldForce Name: ${fieldforceName}`;
            worksheet.getCell('A2').alignment = { horizontal: 'center' };
            worksheet.getCell('A2').font = { bold: true, color: { argb: 'FF4169E1' } };

            // Add table headers
            worksheet.addRow(['S.No', 'Date', 'Distance travelled']);

            // Add table data
            for (var i = 0; i < kmsdata.length; i++) {
                worksheet.addRow([i + 1, kmsdata[i].Activity_date, kmsdata[i].Total_Distance]);
            }

            // Add total row
            worksheet.addRow(['', 'Total', kmsdata.reduce((acc, curr) => acc + parseInt(curr.Total_Distance), 0)]);

            // Apply border and formatting to cells
            worksheet.eachRow({ includeEmpty: false }, function (row, rowNumber) {
                row.eachCell({ includeEmpty: false }, function (cell, colNumber) {
                    cell.border = {
                        top: { style: 'thin' },
                        left: { style: 'thin' },
                        bottom: { style: 'thin' },
                        right: { style: 'thin' }
                    };
                    cell.alignment = { horizontal: 'center', vertical: 'middle' };
                });
            });

            // Generate Excel file and trigger download
            const buffer = await workbook.xlsx.writeBuffer();
            const blob = new Blob([buffer], { type: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet' });
            const link = document.createElement('a');
            link.href = URL.createObjectURL(blob);
            link.download = 'Daywise_Distance_Travelled.xlsx';
            link.click();
        }

    </script>
    <form id="form1" runat="server">
        <asp:HiddenField ID="labelname" runat="server" />
        <div id="container">
            <asp:Panel ID="pnlContents" runat="server">
            <div>
                <h1 style="text-align:center">
                   Daywise Distance Travelled
                </h1>
                 <h3 style="text-align: center;color: cornflowerblue;">FieldForce Name : <label id="sfcname"></label></h3>
            </div>
            <button type="button" onclick="exportExcel()" id="btnExcel" style="float: right;margin-top:-50px;"><img style="width:25px" src="../images/excelimg.png" /></button>
            <div style="display: flex;justify-content: center;">
                <table id="kmsdate" style="width: 600px;background-color: beige;">
                    <thead>
                        <th>S.No</th>
                        <th>Date</th>
                        <th>Distance travelled</th>
                    </thead>
                    <tbody></tbody>
                    <tfoot></tfoot>
                </table>
            </div>
                </asp:Panel>
        </div>
    </form>
</body>
</html>
