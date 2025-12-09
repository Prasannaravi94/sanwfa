<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Statewise_Stockist_Report.aspx.cs"
    Inherits="MasterFiles_Statewise_Stockist_Report" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Statewise Stockist List</title>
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

        $(document).ready(function () {

            var d = new Date(),

            n = d.getMonth(),

            y = d.getFullYear();

            $('#ddlMonth option:eq(' + n + ')').prop('selected', true);

            BindYear_DDL();

            $("#btnGo").click(function () {
                var ddlMonth = $("#ddlMonth").val();
                var ddlYear = $("#ddlYear").val();
                var StockObj = ddlMonth + "^" + ddlYear;
                StockistDetail(StockObj);

            });

        });

        /*--------------------Year DDL-------------------*/
        function BindYear_DDL() {
            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "Statewise_Stockist_Report.aspx/FillYear",
                data: "{}",
                dataType: "json",
                success: function (data) {
                    $("#ddlYear").empty();

                    var Year = data.d[0].Year;
                    var Cur_Year = new Date().getFullYear();

                    for (var i = parseInt(Year); i <= Cur_Year; i++) {
                        $("#ddlYear").append($("<option></option>").val(i).html(i));
                    }

                    $("#ddlYear option:contains('" + Cur_Year + "')").attr('selected', 'selected');
                },
                error: function ajaxError(result) {
                    createCustomAlert("Error");
                }

            });
        }
    </script>
    <script type="text/javascript">

        function StockistDetail(StockObj) {

            var Data = StockObj.split('^');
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

                        var StockistAva = 0;
                        var SS_Done = 0;
                        var SS_Not_Done = 0;

                        for (var i = 0; i < data.d.length; i++) {
                            rows += '<tr>';
                            rows += '<td>' + data.d[i].SNo + '</td>';
                            rows += '<td style="display:none;">' + data.d[i].StateCode + '</td>';
                            rows += '<td>' + data.d[i].StateName + '</td>';
                            rows += '<td>' + data.d[i].AvaStockist + '</td>';
                            rows += '<td>' + data.d[i].StockistDone + '</td>';
                            // rows += '<td>' + data.d[i].RemainStock + '</td>';
                            // rows += '<td><a id="lnkStock_' + i + '" href="#" title="RemainStock" class="LnkStockist" onclick="showModalPopUp(' + Data[0] + ',' + Data[1] + ',' + data.d[i].StateCode + ',' + data.d[i].StateName + ')">' + data.d[i].RemainStock + '</a></td>';

                            rows += '<td><a id="lnkStock_' + i + '" href="#" title="RemainStock" class="LnkStockist" onclick="showModalPopUp(' + Data[0] + ',' + Data[1] + ',' + data.d[i].StateCode + ')">' + data.d[i].RemainStock + '</a></td>';
                            Total = Total + parseInt(data.d[i].RemainStock);
                            rows += '</tr>';

                            StockistAva = StockistAva + parseInt(data.d[i].AvaStockist);
                            SS_Done = SS_Done + parseInt(data.d[i].StockistDone);
                            SS_Not_Done = SS_Not_Done + parseInt(data.d[i].RemainStock);

                        }

                        var Str = "10001";

                        rows += '<tr>';
                        // rows += '<td colSpan="4">Total</td>';
                        rows += '<td colSpan="2">Total</td>';
                        rows += '<td>' + StockistAva + '</td>';
                        rows += '<td>' + SS_Done + '</td>';
                        //rows += '<td>' + SS_Not_Done + '</td>';
                        rows += '<td><a id="Total" href="#" title="Total" onclick="showModalPopUp(' + Data[0] + ',' + Data[1] + ',' + Str + ')">' + Total + '</a></td>';
                        //rows += '<td>' + Total + '</td>';
                        rows += '</tr>';

                        $("#tblStockist").html(rows);
                    }

                },
                error: function (res) {
                }
            });
        }

    </script>

     <script type="text/javascript">
         var popUpObj;
         function showModalPopUp(Month, Year, State) {
             popUpObj = window.open("Statewise_StockistList_MR_Rpt.aspx?Month=" + Month + "&Year=" + Year + "&State=" + State,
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

             $(popUpObj.document.body).ready(function () {

                 // var ImgSrc = "https://s27.postimg.org/b3g2np6oz/loading_23_ook.gif";

                 var ImgSrc = "https://s10.postimg.org/o3zl8l0jt/loading_9_k.gif";

                 var Text = "http://s9.postimg.org/hyt713i5b/Text_Purple.gif";

                 $(popUpObj.document.body).append('<div><center><img src="' + Text + '"  alt="" /></center></div><div> <img src="' + ImgSrc + '"  style=" width:150px; height:150px;position: fixed;top: 15%;left:35%;"  alt="" /></div>');

             });
         }

         function Show(State_Name) {

             alert(State_Name);

         }

    </script>

</head>
<body>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
        <br />
        <center>
            <table>
                <tr>
                    <td align="left" class="stylespc">
                        <span id="lblMonth" class="lblText" style="width: 100px; height: 19px"><span style="color: Red">
                            *</span>Month </span>
                    </td>
                    <td align="left" class="stylespc">
                        <div class="notIE">
                            <span class="fancyArrow"></span>
                            <select id="ddlMonth">
                                <option value="0">--Select--</option>
                                <option value="1">Jan</option>
                                <option value="2">Feb</option>
                                <option value="3">Mar</option>
                                <option value="4">Apr</option>
                                <option value="5">May</option>
                                <option value="6">Jun</option>
                                <option value="7">Jul</option>
                                <option value="8">Aug</option>
                                <option value="9">Sep</option>
                                <option value="10">Oct</option>
                                <option value="11">Nov</option>
                                <option value="12">Dec</option>
                            </select>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <span id="lblYear" class="lblText" style="width: 100px; height: 19px"><span style="color: Red">
                            *</span>Year </span>
                    </td>
                    <td align="left" class="stylespc">
                        <div class="notIE">
                            <span class="fancyArrow"></span>
                            <select id="ddlYear">
                                <option value="0">--Select--</option>
                            </select>
                        </div>
                    </td>
                </tr>
            </table>
            <div>
                <input type="button" id="btnGo" value="Go" class="btn" style="width: 60px" />
            </div>
        </center>
        <br />
        <center>
        <div>
          <table id="tblStockist"  class="table table-bordered table-striped" style="width:80%">
          </table>
        </div>
        </center>
    </div>
    </form>
</body>
</html>
