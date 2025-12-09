<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Auto_distance_process.aspx.cs" Inherits="MasterFiles_Auto_distance_process" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Auto Distance Process</title>
    <style>
        label {
            font-size: 16px;
            padding: 5px;
        }

        .left {
            text-align: right
        }

        table, th, td {
            padding: 10px;
        }
    </style>

</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1 style="text-align: center;">Auto Distance Process</h1>
            <div class="card row">
                <div class="col-lg-3 col-sm-3"></div>
                <div class="col-lg-6 col-sm-6" style="background-color: beige; border-radius: 10px; padding: 15px; margin: 15px;">
                    <table style="width: 100%" id="conten">
                        <tr>
                            <td class="left" style="padding: 10px;">
                                <label>FieldForce Name</label></td>
                            <td style="padding: 10px;">
                                <select class="chosen-select" id="ddlff"></select></td>
                        </tr>
                        <tr>
                            <td class="left" style="padding: 10px;">
                                <label>Date</label></td>
                            <td style="padding: 10px;">
                                <input type="date" style="height: 30px; width: 150px; font-size: larger;" id="datepro" /></td>
                        </tr>
                        <tr>
                            <td class="left" style="padding: 10px;">
                                <label>Reprocess Reason</label></td>
                            <td style="padding: 10px;">
                                <textarea id="reason" style="width: 428px; height: 84px;"></textarea></td>
                        </tr>
                        <tr>
                            <td class="left" style="padding: 10px;"></td>
                            <td style="padding: 10px;">
                                <button type="button" class="btn btn-success" onclick="processnow()">Process</button>
                                <button type="button" class="btn btn-primary" onclick="returnurl()" style="margin-left: 75px;">Back</button>

                            </td>
                        </tr>
                    </table>

                </div>
                <div class="col-lg-3 col-sm-3">
                    
                </div>
            </div>

        </div>
        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css" />
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <%--<link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />--%>
        <link href="../css/select2_new.css" rel="stylesheet" />
        <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/select2/4.0.3/js/select2.full.min.js" type="text/javascript"></script>
    </form>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/chosen/1.8.7/chosen.min.css"/>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/chosen/1.8.7/chosen.jquery.min.js"></script>
<%--              <link rel="stylesheet" href="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/css/bootstrap-select.min.css" />
        <link href="../../assets/css/select2.min.css" rel="stylesheet" />
        <script type="text/javascript">
            $(document).ready(function () {
                $(".custom-select2").select2();
            });
            </script>--%>
    <script type="text/javascript">

        $(document).ready(function () {
            loadsf();

        });
        document.addEventListener("DOMContentLoaded", function () {
            const dateInput = document.getElementById("datepro");

            // Get yesterday's date in YYYY-MM-DD format
            const today = new Date();
            const yesterday = new Date(today.setDate(today.getDate() - 1));
            const formattedDate = yesterday.toISOString().split('T')[0];

            // Set the max attribute to yesterday's date
            dateInput.setAttribute("max", formattedDate);
        });
        function returnurl() {
            window.location.href = '../BasicMaster.aspx';
        }
        

        function loadsf() {
            var Divcode = '<%=Session["div_code"]%>';
            if (Divcode == '') {
                window.location.href = '../index.aspx';
            }

            $.ajax({
                type: "POST",
                url: "Auto_distance_process.aspx/loadff",
                async: false,
                data: "{'divcode':'" + Divcode + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (data) {
                    var fieldforce = JSON.parse(data.d) || [];
                    if (fieldforce.length > 0) {
                        var Sf_name = $("#ddlff");
                        Sf_name.empty(); // Clear existing options
                        Sf_name.append($('<option value="">--Select Field Force--</option>'));
                        for (var i = 0; i < fieldforce.length; i++) {
                            Sf_name.append($('<option value="' + fieldforce[i].Sf_Code + '">' + fieldforce[i].Sf_Name + '</option>'));
                        }

                        //$("#ddlff").chosen(); // First time initialization
                        //Sf_name.trigger("chosen:updated"); 
                    }
                },
                error: function (response) { }
            });
            $('#ddlff').chosen();
           // $('.js-example-basic-single').select2();
        }
        function processnow() {
            var sfcode = $('#ddlff').val();
            if (sfcode == '') { alert('Select The FieldForce..'); $("#ddlff").focus(); return false; }
            var prodate = $('#datepro').val();
            if (prodate == '') { alert('Select The Date..'); $("#datepro").focus(); return false; }
            var reason = $('#reason').val();
            if (reason == '') { alert('Enter The Reason For Reprocess..'); $("#datepro").focus(); return false; }
            $.ajax({
                type: "POST",
                url: "Auto_distance_process.aspx/processit",
                async: false,
                data: "{'sfcode':'" + sfcode + "','prodate':'" + prodate + " 00:00:00.000','reason':'" + reason + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (data) {
                    var respond = JSON.parse(data.d) || [];
                    if (respond[0].Message == 'Success') {
                        alert('Reprocess Sucessfully Done...');
                        window.location.reload();
                    } else if (respond[0].Message == 'No Records') {
                        alert('No Records Found...');
                        window.location.reload();
                    }
                    else {
                        alert('error Occured' + respond[0].Message);
                        return false;
                    }
                },
                error: function (response) { }
            });
        }

    </script>
</body>
</html>
