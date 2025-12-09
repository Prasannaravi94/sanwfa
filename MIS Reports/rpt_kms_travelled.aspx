<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rpt_kms_travelled.aspx.cs" Inherits="MIS_Reports_rpt_kms_travelled" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
table, th, td {
  border: 1px solid #a3a3a3;
  border-collapse: collapse;
  font-family:Calibri;
}
 .rainbow-link {
    text-decoration: none;
    background: linear-gradient(40deg, red, orange, yellow, green, blue, indigo, violet);
    background-size: 400%; /* Adjust to make the gradient appear to move */
    -webkit-background-clip: text;
    color: transparent;
    animation: rainbow 1s ease-in-out infinite;
  }

  .rainbow-link:hover {
    color:  #000000; /* New color on hover */
    background: none; /* Remove the background gradient */
    -webkit-background-clip: unset;
    text-decoration: underline;
  }

  @keyframes rainbow {
    0% { background-position: 0% 50%; }
    100% { background-position: 100% 50%; }
  }
</style>
</head>
<body>
     <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/exceljs/4.3.0/exceljs.min.js"></script>


    <script type="text/javascript">
        var kmsdata = [];
        document.addEventListener("DOMContentLoaded", function () {
            var namer = document.getElementById('<%= labelname.ClientID %>').value;
            $('#sfcname').html(namer);
            loaddata();                       
        });
        function loaddata() {
            $.ajax({
                type: "POST",
                url: "rpt_kms_travelled.aspx/loaddata",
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

            $('#ffkms tbody').html('');
            var str = '';
            var slno = 1;
            var kmrange = '';
            for (var i = 0; i < kmsdata.length; i++) {
                slno = 1 + i;
                if (kmsdata[i].Sf_Code != '' && kmsdata[i].mnth != 0 && kmsdata[i].yearr != 0) {
                    kmrange = "<td onclick=\"openpopup('" + kmsdata[i].Sf_Code + "','" + kmsdata[i].mnth + "','" + kmsdata[i].yearr + "','" + kmsdata[i].sf_name + " - " + kmsdata[i].desg + " - " + kmsdata[i].hq + "')\"><a href='' class='rainbow-link'>Click Here-->>></a></td>";
                } else {
                    kmrange = "<td></td>";
                }
                str += "<tr style='background-color:#" + kmsdata[i].clr + ";'><td>" + slno + "</td><td>" + kmsdata[i].sf_name + "</td><td>" + kmsdata[i].hq + "</td><td>" + kmsdata[i].desg + "</td><td>" + kmsdata[i].emp_id + "</td><td>" + kmsdata[i].DOJ + "</td>" + kmrange +"</tr>";
            }
            $('#ffkms tbody').append(str);
        }   
      
        var popUpObj;
        function openpopup(sfcode, fmon, fyr, sf_name) {    
            if (sfcode != '' && fmon != '0' && fyr != '0') {
                popUpObj = window.open("Daywise_distance_travelled.aspx?sf_code=" + sfcode + "&FMonth=" + fmon + "&Fyear=" + fyr + "&sf_name=" + sf_name,
                    "ModalPopUp",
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
                    "top=0"
                );
                popUpObj.focus();
            }          
        }
       async function exportTableToExcel() {
            const workbook = new ExcelJS.Workbook();
            const worksheet = workbook.addWorksheet('Sheet1');

            // Define border style
            const borderStyle = {
                top: { style: 'thin' },
                left: { style: 'thin' },
                bottom: { style: 'thin' },
                right: { style: 'thin' }
            };

            // Get table data
            const table = document.getElementById('ffkms');
            const rows = table.querySelectorAll('tr');

            // Iterate over rows and cells to add to Excel sheet
            rows.forEach((row, rowIndex) => {
                const cells = row.querySelectorAll('td, th');
                const excelRow = worksheet.addRow([]);

                cells.forEach((cell, cellIndex) => {
                    const newCell = excelRow.getCell(cellIndex + 1); // ExcelJS cells are 1-indexed
                    newCell.value = cell.innerText;

                    // Apply border to each cell
                    newCell.border = borderStyle;
                });
            });

            // Generate and download the Excel file
            const buffer = await workbook.xlsx.writeBuffer();
            const blob = new Blob([buffer], { type: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet' });
            const link = document.createElement('a');
            link.href = URL.createObjectURL(blob);
            link.download = 'table_with_borders.xlsx';
            link.click();
        }
    </script>


    <form id="form1" runat="server">
        <div id="container" style="width:100%">
            <asp:HiddenField ID="labelname" runat="server" />
           <h1 style="text-align:center"><label id="sfcname"></label></h1> 
            <button type="button" onclick="exportTableToExcel()" id="excel" style="float: right;margin-bottom: 25px;margin-right: 50px;"><img style="width:25px" src="../images/excelimg.png" /></button>
          
            <div>
                <table id="ffkms" style="width:100%;text-align:center">
                    <thead>
                        <th>S.No</th>
                        <th>Name</th>                       
                        <th>HQ</th>
                        <th>Designation</th>
                         <th>Employee Id</th>
                         <th>DOJ</th>
                        <th>kms</th>
                    </thead>
                    <tbody></tbody>

                </table>
            </div>
            
        </div>
    </form>
</body>
</html>
