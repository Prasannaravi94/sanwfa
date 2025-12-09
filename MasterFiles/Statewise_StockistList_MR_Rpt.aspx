<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Statewise_StockistList_MR_Rpt.aspx.cs"
    Inherits="MasterFiles_Statewise_StockistList_MR_Rpt" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Statewise - Status</title>
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
    <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>
    <link href="../JScript/BootStrap/dist/css/jquerysctipttop.css" rel="stylesheet" type="text/css" />
    <link href="../JScript/BootStrap/dist/css/ServiceCSS.css" rel="stylesheet" type="text/css" />
    <link href="../JScript/DateJs/AlertCSS.css" rel="stylesheet" type="text/css" />
    <script src="../JScript/DateJs/ValidationAlertJs.js" type="text/javascript"></script>
    <script src="http://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.7.js" type="text/javascript"></script>
    <script src="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/jquery-ui.js" type="text/javascript"></script>
    <link href="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/themes/humanity/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <link href="../JScript/DateJs/dist/jquery-clockpicker.min.css" rel="stylesheet" type="text/css" />
    <link href="../JScript/DateJs/assets/css/github.min.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript">
        function ShowProgress() {
            setTimeout(function () {
                var modal = $('<div />');
                modal.addClass("modal");
                $('body').append(modal);
                var loading = $(".loading");
                loading.show();
                var top = Math.max($(window).height() / 2 - loading[0].offsetHeight / 2, 0);
                var left = Math.max($(window).width() / 2 - loading[0].offsetWidth / 2, 0);
                loading.css({ top: top, left: left });
            }, 200);
        }
        $('form').live("submit", function () {
            ShowProgress();
        });
    </script>
    <style type="text/css">
        .notIE
        {
            position: relative;
            display: inline-block;
        }
        
        select
        {
            display: inline-block;
            height: 30px;
            width: 150px;
            padding: 2px 10px 2px 2px;
            outline: none;
            color: #74646e;
            border: 1px solid #C8BFC4;
            border-radius: 4px;
            box-shadow: inset 1px 1px 2px #ddd8dc;
            background: #fff;
        }
        
        /* Select arrow styling */
        .notIE .fancyArrow
        {
            width: 23px;
            height: 28px;
            position: absolute;
            display: inline-block;
            top: 1px;
            right: 3px;
            background: url(../../../Images/loading/ArrowIcon3.png) right / 90% no-repeat #fff;
            pointer-events: none;
        }
        /*target Internet Explorer 9 and Internet Explorer 10:*/
        @media screen and (min-width:0\0)
        {
            .notIE .fancyArrow
            {
                display: none;
            }
        }
        
        .lblText
        {
            display: inline-block;
            height: 19px;
            width: 100px;
            font-size: 12px;
            color: black;
            font-family: Verdana;
        }
        
        #tblStockist
        {
            border-collapse: collapse;
            width: 50%;
        }
        #tblStockist td, #tblStockist th
        {
            border: 1px solid black;
        }
    </style>
    <style type="text/css">
        .btn
        {
            background: #3498db;
            background-image: -webkit-linear-gradient(top, #3498db, #2980b9);
            background-image: -moz-linear-gradient(top, #3498db, #2980b9);
            background-image: -ms-linear-gradient(top, #3498db, #2980b9);
            background-image: -o-linear-gradient(top, #3498db, #2980b9);
            background-image: linear-gradient(to bottom, #3498db, #2980b9); /*  -webkit-border-radius: 28;
            -moz-border-radius: 28;
            border-radius: 28px;*/
            font-family: Verdana;
            color: #ffffff;
            font-size: 15px;
            padding: 5px 10px 5px 10px;
            text-decoration: none;
        }
        
        .btn:hover
        {
            background: #3cb0fd; /* background-image: -webkit-linear-gradient(top, #3cb0fd, #3498db);
            background-image: -moz-linear-gradient(top, #3cb0fd, #3498db);
            background-image: -ms-linear-gradient(top, #3cb0fd, #3498db);
            background-image: -o-linear-gradient(top, #3cb0fd, #3498db);
            background-image: linear-gradient(to bottom, #3cb0fd, #3498db);*/
            text-decoration: none;
            color: Black;
        }
    </style>
    <script type="text/javascript">

        function StockistDetail(StockObj) {

            var rows = '<tr>';
            rows += '<th>S.No</th>';
            rows += '<th style="display:none;">State Code</th>';
            rows += '<th>State Name</th>';
            rows += '<th>No of Stockist Available</th>';
            rows += '<th>Stockist Done</th>';
            rows += '<th>No of Remain Stock</th>';
            rows += '</tr>';

            $.ajax({

                type: "POST",
                url: "Statewise_Stockist_Report.aspx/GetStockist_List",
                data: '{objStock:' + JSON.stringify(StockObj) + '}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (data) {
                    if (data.d.length > 0) {

                        var Total = 0;

                        for (var i = 0; i < data.d.length; i++) {
                            rows += '<tr>';
                            rows += '<td>' + data.d[i].SNo + '</td>';
                            rows += '<td style="display:none;">' + data.d[i].StateCode + '</td>';
                            rows += '<td>' + data.d[i].StateName + '</td>';
                            rows += '<td>' + data.d[i].AvaStockist + '</td>';
                            rows += '<td>' + data.d[i].StockistDone + '</td>';
                            // rows += '<td>' + data.d[i].RemainStock + '</td>';
                            rows += '<td><a id="lnkStock_' + i + '" href="#"  title="RemainStock">' + data.d[i].RemainStock + '</a></td>';

                            Total = Total + parseInt(data.d[i].RemainStock);

                            rows += '</tr>';
                        }


                        rows += '<tr>';
                        rows += '<td colSpan="4">Total</td>';
                        rows += '<td><a id="Total" href="#" title="Total">' + Total + '</a></td>';
                        //rows += '<td>' + Total + '</td>';
                        rows += '</tr>';

                        $("#tblStockList").html(rows);
                    }

                },
                error: function (res) {
                }
            });
        }

    </script>
    <style type="text/css">
        #tblStockList
        {
            padding: 4px;
            line-height: 0.6;
            vertical-align: top;
            border-top: 1px solid #ddd;
            font-family: Verdana;
            font-size: 8px;
            white-space: pre;
        }
        #tblStockList th
        {
            background-color: #2980b9;
        }
        #tblStockList > thead > tr > th, #tblStockList > tbody > tr > th, #tblStockList > tfoot > tr > th, #tblStockList > thead > tr > td, #tblStockList > tbody > tr > td, #tblStockList > tfoot > tr > td
        {
            padding: 4px;
            line-height: 1.42857143;
            vertical-align: top;
            border-top: 1px solid #ddd;
            font-family: Verdana;
            font-size: 9px;
        }
    </style>
    <script type="text/javascript">
        $(document).ready(function () {

            var Month = GetParameterValues('Month');
            var Year = GetParameterValues('Year');
            var State = GetParameterValues('State');
            //var StateName = GetParameterValues('StateName');

            $("#hdnState").val(State);

            var StockObj = Month + "^" + Year + "^" + State;
            StockistDetail(StockObj);

        });
    </script>
    <script type="text/javascript">

        function StockistDetail(StockObj) {

            var Data = StockObj.split('^');
            var rows = '<tr>';
            rows += '<th>S.No</th>';
            rows += '<th>Stockist Name</th>';
            rows += '<th>HQ Name</th>';
            rows += '<th>MR Name</th>';
            rows += '</tr>';

            $.ajax({

                type: "POST",
                url: "Statewise_StockistList_MR_Rpt.aspx/Get_Statewise_Stockist_MRDet",
                data: '{objStock:' + JSON.stringify(StockObj) + '}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (data) {
                    if (data.d.length > 0) {

                        var StateName;

                        var Cnt = 0;
                        for (var i = 0; i < data.d.length; i++) {

                            StateName = data.d[i].StateName;

                            Cnt = Cnt + 1;
                            rows += '<tr>';
                            rows += '<td>' + Cnt + '</td>';
                            rows += '<td>' + data.d[i].StockName + '</td>';
                            rows += '<td>' + data.d[i].HqName + '</td>';
                            rows += '<td>' + data.d[i].SfCode + '</td>';
                            rows += '</tr>';
                        }

                        if ($("#hdnState").val() == "10001") {

                            $("#lblStateName").html("-- All State --");
                        }
                        else {
                            $("#lblStateName").html(StateName);
                        }


                        $("#tblStockList").html(rows);
                    }

                },
                error: function (res) {
                }
            });
        }

    </script>
    <script type="text/javascript">
        function GetParameterValues(param) {
            var url = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
            for (var i = 0; i < url.length; i++) {
                var urlparam = url[i].split('=');
                if (urlparam[0] == param) {
                    return urlparam[1];
                }
            }
        }

    </script>

     <script type="text/javascript" language="javascript">
         $(function () {
             $('#btnExcel').click(function () {
                 var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                 location.href = url
                 return false
             });
         });
    </script>

</head>
<body>
    <form id="form1" runat="server">
    <div>
    <input type="hidden" id="hdnState" />
       <table width="100%" >
                    <tr>
                        <td width="80%">
                        </td>
                        <td align="right">
                            <table>
                                <tr>
                                    
                                    <td>
                                      
                                    <input type="button" id="btnExcel" value="Excel" style="font-family:Verdana;font-size:10px;
                                    border-color:#168fa2;border-style:solid;color:White;background:#168fa2;border-width:1px;height:25px;width:60px" />
                                    </td>                                    
                                    <td>
                                  <%--      <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                            BorderColor="#168fa2" ForeColor="White" BackColor="#168fa2" BorderStyle="Solid"
                                            BorderWidth="1" Height="25px" Width="60px" OnClientClick="RefreshParent();" />--%>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
        <center>
    <div>
    <span id="lblStateName" style="font-family:Verdana;font-weight:bold;font-size:16px;color:Blue"></span>
    </div>
    <br />
     <div ID="pnlContents" style="width: 1200px; margin: 30px auto;">
          <table id="tblStockList"  class="table table-bordered table-striped" style="width:100%">
          </table>
      </div>
      </center>
    </div>
    </form>
</body>
</html>
