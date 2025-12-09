<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Daywisecallrepo.aspx.cs" Inherits="MIS_Reports_Daywisecallrepo" %>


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
            var Divcode = '<%=Session["div_code"]%>';
            var sfco = '<%=sf_code%>'
            var date = '<%=date%>'
            $.ajax({
                type: "POST",
                url: "Daywisecallrepo.aspx/getdeta",
                async: false,
                data: "{'divcode':'" + Divcode + "','sfcode':'" + sfco + "','date':'" + date + "'}",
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
            var str = '';
            var tstr = '';
            var slno = 1;
            var totkms = 0;
            
            for (var i = 0; i < kmsdata.length; i++) {
                var type = getTrackTypeName(kmsdata[i].Track_type);
                slno = 1 + i;
                str += "<tr ><td>" + slno + "</td><td>" + kmsdata[i].DtTm.replace(' ', 'T') + "</td><td>" + type + "</td><td>" + kmsdata[i].Dcrcall_name + "</td><td>" + kmsdata[i].Addr + "</td><td>" + kmsdata[i].Lat + "</td><td>" + kmsdata[i].lon + "</td></tr>";
               

            }            
            $('#kmsdate tbody').append(str);
        }   
        function getTrackTypeName(trackType) {
            switch (trackType) {
                case "DR-IN": return "Doctor Check In";
                case "DR-OUT": return "Doctor Check Out";
                case "D": return "Doctor";
                case "CH-IN": return "Chemist Check In";
                case "CH-OUT": return "Chemist Check Out";
                case "C": return "Chemist";
                case "UN-IN": return "Unlisted Doctor Check In";
                case "UN-OUT": return "Unlisted Doctor Check Out";
                case "U": return "Unlisted Doctor";
                case "S": return "Stockist";
                case "CI-IN": return "Commercially Important Person Check In";
                case "CI-OUT": return "Commercially Important Person Check Out";
                case "CI": return "Commercially Important Person";
                case "C-IN": return "Check In";
                case "C-OUT": return "Check Out";
                case "DP": return "Day Plan";
                case "L": return "Manual Punch";
                case "H": return "Hospital";
                //default: return "Manual Punch";
            }
        }

    </script>
    <form id="form1" runat="server">
        <asp:HiddenField ID="labelname" runat="server" />
        <div id="container">
            <asp:Panel ID="pnlContents" runat="server">
            <div>
                <h1 style="text-align:center">
                   Timewise call placed
                </h1>
                 <h3 style="text-align: center;color: cornflowerblue;">Date : <label id="sfcname"></label></h3>
            </div>
            <%--<button type="button" onclick="exportExcel()" id="btnExcel" style="float: right;margin-top:-50px;"><img style="width:25px" src="../images/excelimg.png" /></button>--%>
            <div style="display: flex;justify-content: center;">
                <table id="kmsdate"  style="background-color: beige;">
                    <thead>
                        <th>S.No</th>
                        <th>Time</th>
                        <th>Visitor Type</th>
                        <th>Visitor Name</th>
                        <th>Address</th>
                        <th>Latitude</th>
                        <th>Longtitude</th>
                    </thead>
                    <tbody></tbody>
                </table>
            </div>
                </asp:Panel>
        </div>
    </form>
</body>
</html>

