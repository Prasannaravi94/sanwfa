<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default_MR.aspx.cs" Inherits="Default_MR" %>

<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>E-Reporting Sales & Analysis</title>
    <link href="css/bootstraps.min.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
   .bodyBgclr {
       /*background:url(https://www.highcharts.com/samples/graphics/skies.jpg) 0% 0%;*/
       background:url(Images/bgclr.jpg) 0% 0%;
       background-size:cover;
    }
    #divChrtRow1
    {
        background:url(http://www.psdgraphics.com/file/colorful-triangles-background.jpg) 0% 0%;
        background-size:cover;
    }
    #divChrtRow1
    {
        background:url(http://www.highcharts.com/images/stories/logohighcharts.png) 0% 0%;
        background-size:cover;
    }
    table, th, td {
        border: 1px solid black;
        border-collapse: collapse;
    }
    .modal
    {
        position: fixed;
        top: 0;
        left: 0;
        background-color: gray;
        z-index: 99;
        opacity: 0.8;
        filter: alpha(opacity=80);
        -moz-opacity: 0.8;
        min-height: 100%;
        width: 100%;
    }
    .loading
    {
        font-family: Arial;
        font-size: 10pt;
        border: 5px solid #67CFF5;
        width: 200px;
        height: 100px;
        display: none;
        position: fixed;
        background-color: White;
        z-index: 999;
    }
  
   .TextFont
        {
            text-align: center;
            margin-top: 6px;
            height:25px;
        }
        .blink_me {
    -webkit-animation-name: blinker;
    -webkit-animation-duration: 1s;
    -webkit-animation-timing-function: linear;
    -webkit-animation-iteration-count: infinite;
    
    -moz-animation-name: blinker;
    -moz-animation-duration: 1s;
    -moz-animation-timing-function: linear;
    -moz-animation-iteration-count: infinite;
    
    animation-name: blinker;
    animation-duration: 1s;
    animation-timing-function: linear;
    animation-iteration-count: infinite;
}

@-moz-keyframes blinker {  
    0% { opacity: 1.0; }
    50% { opacity: 0.0; }
    100% { opacity: 1.0; }
}

@-webkit-keyframes blinker {  
    0% { opacity: 1.0; }
    50% { opacity: 0.0; }
    100% { opacity: 1.0; }
}

@keyframes blinker {  
    0% { opacity: 1.0; }
    50% { opacity: 0.0; }
    100% { opacity: 1.0; }
}



.exam #lblFN  { padding: 2em 2em 0 2em; } 
#lblFN {
 width: 130px;
 height: 70px;
 background: Red;
 -moz-border-radius: 30px / 30px;
 -webkit-border-radius: 30px / 30px;
 border-radius: 30px / 30px;padding:3px;
}
.modalBackgroundNew
    {
        background-color: Black;
        filter: alpha(opacity=60);
        opacity: 0.6;
    }
    .modalPopupNew
    {
        background-color: #FFFFFF;
        width: 650px;
        border: 3px solid #0DA9D0;
        padding: 0;
    }
    .modalPopupNew .header
    {
        background-color: #2FBDF1;
        height: 20px;
        color: White;
        line-height: 20px;
        text-align: center;
        font-weight: bold;
        font-size: 14px;
        font-family: Verdana;
    }
    .modalPopupNew .body
    {
    
    }
      .modalPopup
    {
        background-color: #FFFFFF;
        width: 650px;
        border: 3px solid #0DA9D0;
        border-radius: 12px;
        padding: 0;
    }
    .modalPopup .header
    {
        background-color: #2FBDF1;
        height: 30px;
        color: White;
        line-height: 30px;
        text-align: center;
        font-weight: bold;
        border-top-left-radius: 6px;
        border-top-right-radius: 6px;
    }
    .modalPopup .body
    {
      
    }
    .modalPopup .footer
    {
        padding: 6px;
    }
    .modalPopup .yes, .modalPopup .no
    {
        height: 23px;
        color: White;
        line-height: 23px;
        text-align: center;
        font-weight: bold;
        cursor: pointer;
        border-radius: 4px;
    }
    .modalPopup .yes
    {
        background-color: #2FBDF1;
        border: 1px solid #0DA9D0;
    }
    .modalPopup .no
    {
        background-color: #9F9F9F;
        border: 1px solid #5C5C5C;
    }
    div { padding: 20px; }
 .btn {
     background:blue;
     color:#fff;
     border: 1px solid #900;
     padding: 4px 8px;
     border-radius: 4px;
     -moz-border-radius: 4px;
     -webkit-border-radius: 4px;
     margin: 20px;
     text-transform: uppercase;
     text-decoration: none;
     font: bold 12px Verdana, sans-serif;
     text-shadow: 0 0 1px #000;
     box-shadow: 0 2px 2px #aaa;
     -moz-box-shadow: 0 2px 2px #aaa;
     -webkit-box-shadow: 0 2px 2px #aaa;}
    </style>
    <style type="text/css" xml:space="preserve" class="blink">
        div.blink
        {
            text-decoration: blink;
        }
        .roundCorner
{
    border-radius: 25px;
    background-color: #4F81BD;

    text-align :center;
    font-family:arial, helvetica, sans-serif;
    padding: 5px 10px 10px 10px;
    font-weight:bold;
    width:100px;
    height:30px;
} 
        .loader{ background-color: rgba(0,0,0,0.95); height: 100%; width: 100%; position: fixed; z-index: 999; margin-top: 0px; top: 0px;}
        .loader-centered { position: absolute; left: 50%; top: 50%; height: 200px; width: 200px; margin-top: -100px; margin-left: -100px;}
        .object{ width: 50px; height: 50px; background-color: rgba(255,255,255,0); margin-right: auto; margin-left: auto; border: 4px solid #FFF; left: 73px; top: 73px; position: absolute;}

        .square-one {-webkit-animation: first_object_animate 1s infinite ease-in-out; animation: first_object_animate 1s infinite ease-in-out;} 
        .square-two {-webkit-animation: second_object 1s forwards, second_object_animate 1s infinite ease-in-out; animation: second_object 1s forwards, second_object_animate 1s infinite ease-in-out; }    
        .square-three {-webkit-animation: third_object 1s forwards, third_object_animate 1s infinite ease-in-out; animation: third_object 1s forwards, third_object_animate 1s infinite ease-in-out; }       

        @-webkit-keyframes second_object {
	        100% { width: 100px; height:100px; left: 48px; top: 48px; }
        }		
        @keyframes second_object {
	        100% { width: 100px; height:100px; left: 48px; top: 48px; }
        }
        @-webkit-keyframes third_object {
	        100% { width: 150px; height:150px; left: 23px; top: 23px;}
        }		
        @keyframes third_object {
	        100% { width: 150px; height:150px; left: 23px; top: 23px;}
        }

        @-webkit-keyframes first_object_animate {
          0% { -webkit-transform: perspective(100px); }
          50% { -webkit-transform: perspective(100px) rotateY(-180deg); }
          100% { -webkit-transform: perspective(100px) rotateY(-180deg) rotateX(-180deg); }
        }

        @keyframes first_object_animate {
	        0% { 
		        transform: perspective(100px) rotateX(0deg) rotateY(0deg);
		        -webkit-transform: perspective(100px) rotateX(0deg) rotateY(0deg); 
	        } 50% { 
		        transform: perspective(100px) rotateX(-180deg) rotateY(0deg);
		        -webkit-transform: perspective(100px) rotateX(-180deg) rotateY(0deg) ;
	        } 100% { 
		        transform: perspective(100px) rotateX(-180deg) rotateY(-180deg);
		        -webkit-transform: perspective(100px) rotateX(-180deg) rotateY(-180deg);
	        }
        }

        @-webkit-keyframes second_object_animate {
	        0% { -webkit-transform: perspective(200px); }
	        50% { -webkit-transform: perspective(200px) rotateY(180deg); }
	        100% { -webkit-transform: perspective(200px) rotateY(180deg) rotateX(180deg); }
        }	


        @keyframes second_object_animate {
	        0% { 
		        transform: perspective(200px) rotateX(0deg) rotateY(0deg);
		        -webkit-transform: perspective(200px) rotateX(0deg) rotateY(0deg); 
	        } 50% { 
		        transform: perspective(200px) rotateX(180deg) rotateY(0deg);
		        -webkit-transform: perspective(200px) rotateX(180deg) rotateY(0deg) ;
	        } 100% { 
		        transform: perspective(200px) rotateX(180deg) rotateY(180deg);
		        -webkit-transform: perspective(200px) rotateX(180deg) rotateY(180deg);
	        }
        }

        @-webkit-keyframes third_object_animate {
	        0% { -webkit-transform: perspective(300px); }
	        50% { -webkit-transform: perspective(300px) rotateY(-180deg); }
	        100% { -webkit-transform: perspective(300px) rotateY(-180deg) rotateX(-180deg); }
        }

        @keyframes third_object_animate {
	        0% { 
		        transform: perspective(300px) rotateX(0deg) rotateY(0deg);
		        -webkit-transform: perspective(300px) rotateX(0deg) rotateY(0deg); 
	        } 50% { 
		        transform: perspective(300px) rotateX(-180deg) rotateY(0deg);
		        -webkit-transform: perspective(300px) rotateX(-180deg) rotateY(0deg) ;
	        } 100% { 
		        transform: perspective(300px) rotateX(-180deg) rotateY(-180deg);
		        -webkit-transform: perspective(300px) rotateX(-180deg) rotateY(-180deg);
	        }
        }
    </style>
      <script type="text/javascript">

          function OpenNewWindow_delay() {

              //   window.open("DoctorBirthday_View.aspx", "List", "scrollbars=true, resizable=yes,width=700,height=500");

              window.open('Delayed_Status_Multiple.aspx', null, 'height=800, width=600,left=0,top=0, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no, menubar=no');
              return false;
          }

    </script>
     <script type="text/javascript">
         var timer;
         jQuery(function ($) {
             timer = setTimeout(blnk, 0);
         });


         function blnk() {
             $(".blink2").css({ opacity: 0 }).
         animate({ opacity: 1 }, 500, "linear").
         animate({ opacity: 0 }, 300, "linear",
         function () {
             timer = setTimeout(blnk, 0);
         });
         }
    </script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.9.1/jquery.min.js" type="text/javascript"></script>  
    <script type="text/javascript">
        $(window).load(function () {        
            $(".loader").delay(2000).fadeOut("slow");                      
        });
    </script>
    <script type="text/javascript">
        $(document).ready(function () {
            if ($('#btn_shrtcut').text() === 'Show Shortcut Menus') {
                var pData = [];                
                pData[0] = $("#ddlChrtMn").val();
                pData[1] = $("#ddlChrtYr").val();                

                var jsonData = JSON.stringify({ lst_Input_Mn_Yr: pData });
                var function_name = "getChartVal";
                $.ajax({
                    type: "POST",
                    url: "Default_MR.aspx/" + function_name,
                    data: jsonData,
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: OnSuccess_,
                    error: OnErrorCall_
                });

                function OnSuccess_(response) {
                    var aData = response.d;
                    var arr = [];
                    var sf_code, ttl_dr, dr_mt, dr_sn, dr_rpt, dr_rpt_sn, fw_dys, covrg, rpt_covg, call_avg, rpt_mt_covrg;

                    $.map(aData, function (item, index) {
                        sf_code = item.Sf_Code; ttl_dr = item.Total_Drs; dr_mt = item.Drs_Met; dr_sn = item.Drs_Seen; dr_rpt = item.Drs_Rpt; dr_rpt_sn = item.Drs_Rpt_sn;
                        fw_dys = item.FW_Dys; covrg = item.Coverage; rpt_covg = item.Rpt_Coverage; call_avg = item.Call_Avg; rpt_mt_covrg = item.Rpt_Mt_coverage;

                        var obj = {};
                        obj.name = 'Total Drs';
                        obj.data = [item.Total_Drs];
                        arr.push(obj);
                        var obj = {};
                        obj.name = 'Joint Days';
                        obj.data = [item.Jnt_Dys];
                        arr.push(obj);
                        var obj = {};
                        obj.name = 'Joint Met';
                        obj.data = [item.Jnt_Mt];
                        arr.push(obj);
                        var obj = {};
                        obj.name = 'Joint Seen';
                        obj.data = [item.Jnt_Sn];
                        arr.push(obj);
                        var obj = {};
                        obj.name = 'Joint Call Avg';
                        obj.data = [item.Jnt_Call_Avg];
                        arr.push(obj);
                        var obj = {};
                        obj.name = 'Joint Coverage';
                        obj.data = [item.Jnt_Coverage];
                        arr.push(obj);
                    });
                    var myJsonString = JSON.stringify(arr);
                    var jsonArray = JSON.parse(JSON.stringify(arr));

                    for (var j = 0; j < 3; j++) {
                        if (j == 1)
                            draw(jsonArray);
                        else if (j == 2)
                            product();
                        else {
                            meter(call_avg);
                            drawGaugeChart(covrg);
                            SolidGauge(ttl_dr, dr_rpt, dr_rpt_sn, rpt_mt_covrg);
                            DualGauge(ttl_dr, dr_mt);
                            chrtClock(ttl_dr, dr_mt, dr_sn, fw_dys);
                        }
                    }
                }
                function OnErrorCall_(response) {
                    alert("Error: No Data Found!");
                }
                e.preventDefault();
            }
        });
        //*
    </script>    
    <%-- --%>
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
    <script type="text/javascript" language="javascript">
        window.onload = function () {
            noBack();
        }
        function noBack() {
            window.history.forward();
        }
    </script>
    <script type="text/javascript">
        jQuery(document).ready(function () {
            jQuery("marquee").hover(function () {
                this.stop();
            }, function () {
                this.start();
            });
        });
    </script>
    <script language="C#" runat="server">

        void DayRender(Object source, DayRenderEventArgs e)
        {

            if (!e.Day.IsOtherMonth && !e.Day.IsWeekend)
                e.Cell.BackColor = System.Drawing.Color.Yellow;

        }

    </script>
    <script type="text/javascript">

        function OpenNewWindow() {

            //   window.open("DoctorBirthday_View.aspx", "List", "scrollbars=true, resizable=yes,width=700,height=500");

            window.open('DoctorBirthday_View.aspx', null, 'height=800, width=600,left=0,top=0, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no, menubar=no');
            return false;
        }

    </script>
    <script type="text/javascript">

        function OpenWindow() {

            //          //  window.open("NoticeBoard_design.aspx");
            //            window.open('NoticeBoard_design.aspx', null, 'height=800, width=700,left=0,top=0, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no, menubar=no');

            //            return false;
            var paramVal = "MRLink";
            window.open("NoticeBoard_design.aspx?id=" + paramVal,
              "ModalPopUp",
    "toolbar=no," +
    "scrollbars=yes," +
    "location=no," +
    "statusbar=no," +
    "menubar=no," +
    "addressbar=no," +
    "resizable=yes," +
    "width=700," +
    "height=800," +
    "left = 0," +
    "top=0"
    );
            return false;

            //window.open('NoticeBoard_design.aspx', null, 'height=500, width=900, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no, menubar=no');
        }

    </script>
</head>
<body class="bodyBgclr" id="bodyBg" runat="server">
    <form id="form1" runat="server">
    <div style="margin: 0px;">
        <ucl:Menu ID="menu1" runat="server" />
    </div>
    <div class="container-fluid">
        <div class="row" style="padding:5px 0 0 0;">
            <div class="col-md-4" style="margin:0 0; padding:0 0;">
                <div style=" height:35px; text-align:center;">
                    <asp:Label Text="Select Month & Year" ID="lblChrtMnth" Font-Bold="true" runat="server" />
                    <asp:DropDownList runat="server" CssClass="valign" ID="ddlChrtMn">
                    </asp:DropDownList>
                    <asp:DropDownList runat="server" CssClass="valign" ID="ddlChrtYr">
                    </asp:DropDownList>
                    <asp:Button Text="View" CssClass="btn-success" Height="25px" style="vertical-align:middle;" ID="btnViewChart" runat="server" 
                         />
                </div>
            </div>
            <div class="col-md-6" style="margin:0 0; padding:0 0;">
                <div style="height:35px; text-align:center;">
                    <asp:Label Text="DASH BOARD" ForeColor="green" ID="lblHeadTxt" CssClass="valign TextFont" Font-Size="Larger" Font-Bold="true" runat="server" />
                </div>
            </div>
            <div class="col-md-2" style="margin:0 0; padding:0 0;height:55px;">
                <div style="height:35px; text-align:center;">
                    <asp:LinkButton ID="btn_shrtcut" CssClass="blink_me TextFont" Text="Show Chart" Font-Bold="true" ForeColor="red" runat="server" 
                        onclick="btn_shrtcut_Click" />
                </div>
            </div>
        </div>
    </div>
    <script src="JsFiles/highcharts.js" type="text/javascript"></script> <%-- This for Config --%>
    <script src="JsFiles/exporting.js" type="text/javascript"></script> <%-- This for Exporting --%>
    <script src="JsFiles/drilldown.js" type="text/javascript"></script> <%-- This for Drilldown --%>
    <script src="JsFiles/highcharts-more.js" type="text/javascript"></script> <%-- This for Gauge --%>  
    <script src="JsFiles/data.js" type="text/javascript"></script> <%-- This for data --%> 
    <script src="JsFiles/solid-gauge.js" type="text/javascript"></script> <%-- This for Gauge --%> 
    <script src="JsFiles/highcharts-3d.js" type="text/javascript"></script> <%-- This for 3d --%> 
    <div>
        <div id="chrt" runat="server">
            <div class="container-fluid">                        
                <div class="row" style="background-image:url(Images/bgclr.jpg);background-size:cover;">                
                    <div id="divChrtClAvg" class="col-md-3" style="width: 300px; height: 250px; margin: 0 0 0 25px">
                    </div>
                    <div id="divChrtRptCls" class="col-md-3" style="width: 300px; height: 250px; margin: 0 auto">
                    </div>
                    <div id="divChrtSolidGg" class="col-md-3" style="width: 300px; height: 250px; margin: 0 auto">
                    </div>
                    <div id="divChrtCvg" class="col-md-3" style="width: 400px; height: 250px; margin: 0 auto">
                    </div>
                </div>
            </div>
            <div class="container-fluid">
                <div class="row" style="background-image:url(Images/bgclr.jpg);background-size:cover;">      
                    <div id="divChrtClmn" class="col-md-4" style="min-width: 400px; height: 365px; margin: 0 auto; padding-top:15px;">
                    </div>          
                    <div id="divChrtClk" class="col-md-4" style="min-width: 400px; height: 365px; margin: 0 auto; padding-top:15px;">
                    </div>
                    <div id="divChrClmn3d" class="col-md-4" style="min-width: 400px; height: 365px; margin: 0 auto; padding-top:15px;">
                    </div>                    
                </div>
            </div>
            <script type="text/javascript">
                function meter(result) {
                    var endPoint = Math.round(result + 5);
                    var chart = {
                        type: 'gauge',
                        plotBorderWidth: 1,                        
                        backgroundColor: 'rgba(0,0,0,0)',
                        height: 250,
                        plotShadow: false
                    };
                    var credits = {
                        enabled: false
                    };

                    var title = {
                        text: 'Call Average'
                    };
                    var exporting = {
                        enabled: false
                    };
                    var pane = [{
                        startAngle: -45,
                        endAngle: 45,
                        background: null,
                        center: ['50%', '115%'],
                        size: 300
                    }];

                    var yAxis = {
                        min: 0,
                        max: endPoint,
                        minorTickPosition: 'outside',
                        minorTickWidth: 1,
                        minorTickColor: '#000000',
                        tickPosition: 'outside',
                        tickWidth: 2,
                        tickLength: 15,
                        tickColor: '#000000',
                        labels: {
                            step: 1,
                            rotation: 'auto',
                            distance: 17
                        },
                        plotBands: [{
                            from: 0,
                            to: Math.round(endPoint / 3),
                            color: '#C02316',
                            innerRadius: '100%',
                            outerRadius: '105%'
                        }, {
                            from: Math.round(endPoint / 3),
                            to: Math.round(endPoint / 3) + Math.round(endPoint / 3),
                            color: '#DDDF0D',
                            innerRadius: '100%',
                            outerRadius: '105%'
                        }, {
                            from: Math.round(endPoint / 3) + Math.round(endPoint / 3),
                            to: endPoint,
                            color: '#55BF3B',
                            innerRadius: '100%',
                            outerRadius: '105%'
                        }],
                        pane: 0,
                        title: {
                            text: 'Call<br/><span style="font-size:8px">Average Detail</span>',
                            y: -40
                        }
                    };

                    var plotOptions = {
                        gauge: {
                            dataLabels: {
                                enabled: true,
                                y: -65
                            },
                            dial: {
                                radius: '100%',
                                backgroundColor: '#000000',
                                topWidth: 1,
                                baseWidth: 4,
                                rearLength: '-4%'
                            },
                            pivot: {
                                radius: 7,
                                borderWidth: 7,
                                borderColor: 'white',
                                backgroundColor: 'transparent'
                            }
                        }
                    };
                    var series = [{
                        name: 'Call Average',
                        data: [result],
                        yAxis: 0,
                        tooltip: {
                            valueSuffix: ' ',
                            y: 40
                        }
                    }];

                    var json = {};
                    json.chart = chart;
                    json.credits = credits;
                    json.title = title;
                    json.pane = pane;
                    json.yAxis = yAxis;
                    json.plotOptions = plotOptions;
                    json.series = series;
                    json.exporting = exporting;                    

                    $('#divChrtClAvg').highcharts(json); 
                }
        </script>
            <script type="text/javascript" >
                function drawGaugeChart(result) {
                    var chart = {
                        type: 'gauge',
                        backgroundColor: 'rgba(0,0,0,0)',
                        plotBorderWidth: 0,
                        plotShadow: false
                    };
                    var title = {
                        text: 'Coverage',
                        y: 20
                    };

                    var pane = {
                        startAngle: -150,
                        endAngle: 150,
                        size: 185,
                        background: [{
                            backgroundColor: {
                                linearGradient: { x1: 0, y1: 0, x2: 0, y2: 1 },
                                stops: [
                               [0, '#FFF'],
                               [1, '#333']
                            ]
                            },
                            borderWidth: 0,
                            outerRadius: '109%'
                        }, {
                            backgroundColor: {
                                linearGradient: { x1: 0, y1: 0, x2: 0, y2: 1 },
                                stops: [
                               [0, '#333'],
                               [1, '#FFF']
                            ]
                            },
                            borderWidth: 1,
                            outerRadius: '107%'
                        }, {
                        // default background
                    }, {
                        backgroundColor: '#DDD',
                        borderWidth: 0,
                        outerRadius: '105%',
                        innerRadius: '103%'
                    }]
                };

                // the value axis
                var yAxis = {
                    min: 0,
                    max: 100,

                    minorTickInterval: 'auto',
                    minorTickWidth: 1,
                    minorTickLength: 10,
                    minorTickPosition: 'inside',
                    minorTickColor: '#000000',

                    tickPixelInterval: 30,
                    tickWidth: 2,
                    tickPosition: 'inside',
                    tickLength: 15,
                    tickColor: '#000000',
                    labels: {
                        step: 2,
                        rotation: 'auto'
                    },
                    title: {
                        text: 'Coverage',
                        y: 25
                    },
                    plotBands: [{
                        from: 0,
                        to: 45,
                        color: '#DF5353' // red
                    }, {
                        from: 45,
                        to: 75,
                        color: '#DDDF0D' // yellow
                    }, {
                        from: 75,
                        to: 100,
                        color: '#55BF3B' // green
                    }]
                };
                var exporting = {
                    enabled: false
                };
                var series = [{
                    name: 'Coverage',
                    data: [result],
                    dataLabels: {
                        formatter: function () {
                            return '<span style="color:#339">' + result + ' %</span>';
                        },
                        backgroundColor: {
                            linearGradient: { x1: 0, y1: 0, x2: 0, y2: 1 },
                            stops: [
                               [0, '#DDD'],
                               [1, '#FFF']
                            ]
                        },
                        y: 18
                    },
                    tooltip: {
                        valueSuffix: ' %'
                    }
                }];

                var plotOptions = {
                    gauge: {
                        dataLabels: {
                            enabled: true,
                            y: 20
                        },
                        dial: {
                            radius: '100%',
                            backgroundColor: '#FF0000',
                            topWidth: 1,
                            baseWidth: 4
                        },
                        pivot: {
                            radius: 7,
                            borderWidth: 4,
                            borderColor: 'blue',
                            backgroundColor: 'blue'
                        }
                    }
                };

                var json = {};
                json.chart = chart;
                json.title = title;
                json.pane = pane;
                json.yAxis = yAxis;
                json.series = series;
                json.exporting = exporting;
                json.plotOptions = plotOptions;

                // Add some life
                var chartFunction = function (chart) {
                    if (!chart.renderer.forExport) {
                        setInterval(function () {
                            var point = chart.series[0].points[0],
                        newVal,
                        inc = Math.round((Math.random() - 0.5) * 20);

                            newVal = point.y + inc;
                            if (newVal < 0 || newVal > 100) {
                                newVal = point.y - inc;
                            }
                            point.update(newVal);
                        }, 3000);
                    }
                };
                $('#divChrtRptCls').highcharts(json); //, chartFunction);
            }
        </script>
            <script type="text/javascript">
                function SolidGauge(ttldr, rpt, rpt_sn, rptcvg) {
                    var iTtl = ttldr;
                    if (ttldr === 0)
                        iTtl = 100;

                    var gaugeOptions = {
                        chart: {
                            type: 'solidgauge',
                            height: 250,
                            backgroundColor: 'rgba(0,0,0,0)',
                            width: 290
                        },
                        title: {
                            text: 'Repeated Call Details',
                            y: 20
                        },
                        pane: {
                            center: ['50%', '75%'],
                            size: '140%',
                            startAngle: -90,
                            endAngle: 90,
                            background: {
                                backgroundColor: (Highcharts.theme && Highcharts.theme.background2) || '#EEE',
                                innerRadius: '60%',
                                outerRadius: '100%',
                                shape: 'arc'
                            }
                        },

                        tooltip: {
                            enabled: false
                        },

                        // the value axis
                        yAxis: {
                            stops: [
                            [0.1, '#55BF3B'], // green
                            [0.4, '#DDDF0D'], // yellow
                            [0.9, '#DF5353'] // red
                        ],
                            lineWidth: 0,
                            minorTickInterval: null,
                            //tickAmount: 2,
                            tickInterval: 20,
                            title: {
                                text: '<b><i>Calls Met</i></b>',
                                y: 0
                            },
                            labels: {
                                y: -5
                            }
                        },

                        plotOptions: {
                            solidgauge: {
                                dataLabels: {
                                    y: 5,
                                    borderWidth: 0,
                                    useHTML: true
                                }
                            }
                        }
                    };

                    // The speed gauge
                    $('#divChrtSolidGg').highcharts(Highcharts.merge(gaugeOptions, {
                        yAxis: {
                            min: 0,
                            max: iTtl
                        },
                        exporting: {
                            enabled: false
                        },
                        credits: {
                            enabled: false
                        },
                        series: [{
                            name: 'Calls',
                            data: [rpt],
                            dataLabels: {
                                formatter: function () {
                                    return '<span style="color:#339">Coverage:' + rptcvg + '%</span><br/>' +
                                    '<span style="color:#933"> Calls Met:' + rpt + '</span><br/><span style="color:#000">Calls Seen: ' + rpt_sn + '</span>';
                                },
                                backgroundColor: {
                                    linearGradient: { x1: 0, y1: 0, x2: 0, y2: 1 },
                                    stops: [
                               [0, '#DDD'],
                               [1, '#CCCCCC']
                            ]
                                },
                                y: -52
                            }
                        }]

                    }));
                }
            </script>         
            <script type="text/javascript">
                function DualGauge(ttldr, drmt) {
                    var iTtl = ttldr, iTmpTtl = ttldr;
                    if (ttldr === 0) {
                        iTtl = 1;
                        iTmpTtl = 100;
                    }
                    var drmsd = ttldr - drmt;
                    var chart = {
                        type: 'gauge',
                        backgroundColor: 'rgba(0,0,0,0)',
                        plotBorderWidth: 0,
                        plotShadow: false
                    };
                    var credits = {
                        enabled: false
                    };

                    var title = {
                        text: 'Missed Calls & Percentage'
                    };

                    var pane = {
                        startAngle: -150,
                        endAngle: 150
                    };

                    // the value axis
                    var yAxis = [{
                        min: 0,
                        max: iTmpTtl,
                        lineColor: '#339',
                        tickColor: '#339',
                        minorTickColor: '#339',
                        offset: -25,
                        lineWidth: 2,
                        labels: {
                            distance: -20,
                            rotation: 'auto'
                        },
                        tickLength: 5,
                        minorTickLength: 5,
                        endOnTick: false
                    }, {
                        min: 0,
                        max: 100,
                        tickPosition: 'outside',
                        lineColor: '#933',
                        lineWidth: 2,
                        minorTickPosition: 'outside',
                        tickColor: '#933',
                        minorTickColor: '#933',
                        tickLength: 5,
                        minorTickLength: 5,
                        labels: {
                            distance: 12,
                            rotation: 'auto'
                        },
                        offset: -20,
                        endOnTick: false
                    }];

                    var series = [{
                        name: 'Missed Calls',
                        data: [drmsd],
                        dataLabels: {
                            formatter: function () {
                                var msddr = this.y, msd_prcnt = ((msddr / iTtl) * 100).toFixed(1);
                                return '<span style="color:#933">Msd:' + msd_prcnt + '%</span><br/>' +
                                    '<span style="color:#339"> Msd:' + msddr + '</span>';
                            },
                            backgroundColor: {
                                linearGradient: { x1: 0, y1: 0, x2: 0, y2: 1 },
                                stops: [
                               [0, '#DDD'],
                               [1, '#FFF']
                            ]
                            },
                            y: -18
                        },
                        tooltip: {
                            valueSuffix: ''
                        }
                    }];
                    var exporting = {
                        enabled: false
                    };
                    var plotOptions = {
                        gauge: {
                            dataLabels: {
                                enabled: true,
                                y: -65
                            },
                            dial: {
                                radius: '78%',
                                backgroundColor: '#FFF00',
                                topWidth: 1,
                                baseWidth: 4,
                                rearLength: '10%'
                            },
                            pivot: {
                                radius: 3,
                                borderWidth: 3,
                                borderColor: 'green',
                                backgroundColor: 'transparent'
                            }
                        }
                    };
                    var json = {};
                    json.chart = chart;
                    json.credits = credits;
                    json.title = title;
                    json.pane = pane;
                    json.yAxis = yAxis;
                    json.series = series;
                    json.exporting = exporting;
                    json.plotOptions = plotOptions;
                    
                    $('#divChrtCvg').highcharts(json); 
                }
            </script>
            <script type="text/javascript">
                function chrtClock(ttldr, drmt, drsn, fwdys) {                    
                    function getNow() {
                        var now = new Date();
                        return {
                            hours: now.getHours() + now.getMinutes() / 60,
                            minutes: now.getMinutes() * 12 / 60 + now.getSeconds() * 12 / 3600,
                            seconds: now.getSeconds() * 12 / 60
                        };
                    }

                    function pad(number, length) {
                        return new Array((length || 2) + 1 - String(number).length).join(0) + number;
                    }

                    var now = getNow();

                    var chart = {
                        type: 'gauge',
                        backgroundColor: 'rgba(0,0,0,0)',
                        plotBorderWidth: 0,
                        plotShadow: false,
                        height: 350
                    };
                    var credits = {
                        enabled: false
                    };

                    var title = {
                        text: 'Call Details'
                    };

                    var exporting = {
                        enabled: false
                    };

                    var pane = {
                        background: [{
                        // default background
                    }, {
                        backgroundColor: Highcharts.svg ? {
                            radialGradient: {
                                cx: 0.5,
                                cy: -0.4,
                                r: 1.9
                            },
                            stops: [
                               [0.5, 'rgba(255, 255, 255, 0.2)'],
                               [0.5, 'rgba(200, 200, 200, 0.2)']
                            ]
                        } : null
                    }]
                };

                // the value axis
                var yAxis = {
                    labels: {
                        distance: -20
                    },
                    min: 0,
                    max: 400,
                    lineWidth: 0,
                    showFirstLabel: false,
                    minorTickInterval: 'auto',
                    minorTickWidth: 1,
                    minorTickLength: 5,
                    minorTickPosition: 'inside',
                    minorGridLineWidth: 0,
                    minorTickColor: '#666',

                    tickInterval: 50,
                    tickWidth: 2,
                    tickPosition: 'inside',
                    tickLength: 10,
                    tickColor: '#666',
                    title: {
                        text: 'Total Calls<br/>Details',
                        style: {
                            color: '#BBB',
                            fontWeight: 'normal',
                            fontSize: '10px',
                            lineHeight: '10px'
                        },
                        y: 10
                    }
                };

                var tooltip = {
                    enabled: true,
                    pointFormat: '<b>{point.y}</b><br/>'
                    //pointFormat: '{series.name}: <b>{point.y}</b><br/>'
                };
                var series = [{
                    data: [{
                        name: 'Total Drs',
                        y: ttldr,
                        dial: {
                            radius: '60%',
                            baseWidth: 6,
                            baseLength: '95%',
                            rearLength: 0,
                            backgroundColor: 'red'
                        }
                    }, {
                        name: 'Drs Met',
                        y: drmt,
                        dial: {
                            baseLength: '95%',
                            baseWidth: 3,
                            rearLength: 0,
                            backgroundColor: 'green'
                        }
                    }, {
                        name: 'Drs Seen',
                        y: drsn,
                        dial: {
                            radius: '100%',
                            baseWidth: 1,
                            rearLength: '20%',
                            backgroundColor: 'blue'
                        }
                    }],
                    animation: false,
                    dataLabels: {
                        formatter: function () {
                            return '<span style="color:red">Ttl Drs: ' + ttldr + '</span><br/>' +
                                    '<span style="color:green">Drs Met: ' + drmt + '</span><br/>' +
                                    '<span style="color:blue">Drs Seen: ' + drsn + '</span><br/>' +
                                    '<span style="color:black">FW Days: ' + fwdys + '</span>';
                        },
                        backgroundColor: {
                            linearGradient: { x1: 0, y1: 0, x2: 0, y2: 1 },
                            stops: [
                               [0, '#DDD'],
                               [1, '#FFF']
                            ]
                        },
                        y: 22
                    }
                }];

                var json = {};
                json.chart = chart;
                json.credits = credits;
                json.title = title;
                json.pane = pane;
                json.yAxis = yAxis;
                json.tooltip = tooltip;
                json.series = series;
                json.exporting = exporting;

                $('#divChrtClk').highcharts(json);                 
            }

            // Extend jQuery with some easing (copied from jQuery UI)
            $.extend($.easing, {
                easeOutElastic: function (x, t, b, c, d) {
                    var s = 1.70158; var p = 0; var a = c;
                    if (t == 0) return b;
                    if ((t /= d) == 1) return b + c;
                    if (!p) p = d * .3;
                    if (a < Math.abs(c)) { a = c; var s = p / 4; }
                    else
                        var s = p / (2 * Math.PI) * Math.asin(c / a);
                    return a * Math.pow(2, -10 * t) * Math.sin((t * d - s) * (2 * Math.PI) / p) + c + b;
                }
            });
        </script>
            <script type="text/javascript">
                function draw(datas) {
                    var chartdata = {
                        chart: {
                            renderTo: 'divChrtClmn',
                            backgroundColor: 'rgba(0,0,0,0)',
                            type: 'column'
                        },
                        title: {
                            text: 'Joint Works Details'
                        },
                        subtitle: {
                        //text: ''
                    },
                    xAxis: {
                        categories: [$("#ddlChrtMn").find("option:selected").text()]
                    },
                    yAxis: {
                        title: {
                            text: 'Values'
                        },
                        labels: {
                            formatter: function () {
                                return this.value;
                            }
                        }
                    },
                    tooltip: {
                        crosshairs: true
                    },
                    exporting: {
                        enabled: false
                    },
                    series: datas,
                    plotOptions: {
                        column: {
                            dataLabels: {
                                enabled: true,
                                style: {
                                    fontSize: '10px',
                                    fontFamily: 'Verdana, sans-serif'
                                }/*,
                                    rotation: -90
                                    y: 10*/
                            }
                        }
                    }                    
                };
                var chart = new Highcharts.Chart(chartdata);
            }            
            </script>
            <script type="text/javascript">
                function product() {
                    $(document).ready(function () {
                        var pData = [];
                        pData[0] = $("#ddlChrtMn").val();
                        pData[1] = $("#ddlChrtYr").val();

                        var jsonData = JSON.stringify({ lst_Input_Mn_Yr: pData });
                        var function_name = "getChartProduct";
                        $.ajax({
                            type: "POST",
                            url: "Default_MR.aspx/" + function_name,
                            data: jsonData,
                            contentType: "application/json; charset=utf-8",
                            dataType: "json",
                            success: OnSuccess_,
                            error: OnErrorCall_
                        });

                        var arr_prd = [], arr_ttl = [], arr_sSub = [], arr_mt = [];
                        function OnSuccess_(response) {
                            var aData = response.d;
                            var iMin = 0, iMax = 0, product, drlist, drmet, prd_id;

                            $.map(aData, function (item, index) {
                                prd_id = item.prd_Code; product = item.prd_Name; drlist = item.Ttl_Drs; drmet = item.Ttl_Mt;
                                if (iMin === 0) {
                                    iMin++;
                                }
                                iMax++;
                                var obj = {};
                                obj.data = [item.Ttl_Drs];
                                arr_ttl.push(item.Ttl_Drs);
                                var obj = {};
                                obj.data = [item.Ttl_Mt];
                                arr_mt.push(item.Ttl_Mt);
                                var obj = {};
                                obj.prd = [item.prd_Name];
                                arr_prd.push(item.prd_Name);
                                var obj = {};
                                obj.prd = [item.prd_Name];
                                obj.ttl = [item.Ttl_Drs];
                                obj.mt = [item.Ttl_Mt];
                                arr_sSub.push(obj);
                            });
                            //alert(iMin + ':' + iMax);
                            //var myJsonString = JSON.stringify(arr_main);
                            //var jsonArray = JSON.parse(JSON.stringify(arr_main));                        
                            drawchart(arr_prd, arr_ttl, arr_mt, arr_sSub);
                        }

                        function OnErrorCall_(response) {
                            //alert("Error: No Data Found!");
                        }
                        //
                        function drawchart(arr_prd, arr_ttl, arr_mt, arr_sSub) {
                            Highcharts.setOptions({
                                global: {
                                    useUTC: false
                                }
                            });
                            var arr_prd_tmp = $.extend(true, [], arr_prd);
                            arr_prd_tmp.unshift(' ');
                            $('#divChrClmn3d').highcharts({
                                chart: {
                                    type: 'spline',
                                    backgroundColor: 'rgba(0,0,0,0)',
                                    animation: Highcharts.svg, 
                                    marginRight: 10,
                                    events: {
                                        load: function () {                                       
                                            var series = this.series[0];
                                            var secondseries = this.series[1];
                                            var categories = this.xAxis[0];
                                            var inx = 0, x, y, y1, yinfo, indx = 1;
                                            var category = $.extend(true, [], arr_prd);

                                            setInterval(function () {
                                                $.map(arr_sSub, function (value, index) {
                                                    if (index === inx) {
                                                        x = indx;
                                                        y = parseInt(value.ttl);
                                                        yinfo = value.prd;
                                                        y1 = parseInt(value.mt);
                                                    }
                                                });

                                                series.addPoint({ x: x, y: y, yinfo: yinfo }, false, true);
                                                secondseries.addPoint({ x: x, y: y1, yinfo: yinfo }, true, true);
                                                inx++; indx++;
                                                if (inx > arr_prd.length) {
                                                    inx = 0;
                                                    drawchart(arr_prd, arr_ttl, arr_mt, arr_sSub);
                                                }
                                            }, 3000);
                                        }
                                    }
                                },
                                title: {
                                    text: 'Product Vs Promotion'
                                },
                                xAxis: {
                                    type: 'datetime',
                                    categories: arr_prd_tmp,
                                    tickPixelInterval: 1
                                },
                                yAxis: {
                                    title: {
                                        text: 'Listed Doctors'
                                    },
                                    plotLines: [{
                                        value: 0,
                                        width: 2,
                                        color: '#808080'
                                    }]
                                },
                                tooltip: {
                                    crosshairs: true,
                                    //shared: true,
                                    formatter: function () {
                                        return '<b>Product: ' + this.point.yinfo + '</b><br/>' +
                                            Highcharts.dateFormat(this.x) + '<br/>' + this.series.name + '<br/>' + this.y;
                                    }
                                },
                                plotOptions: {
                                    series: {
                                        marker: {
                                            enabled: true
                                        },
                                        dataLabels: { formatter: function () { return this.y; },
                                            enabled: true,
                                            align: 'top',
                                            //color: '#294469',
                                            shadow: false,
                                            x: -10,
                                            style: { "fontSize": "10px", "textShadow": "0px" }
                                        },
                                        pointPadding: 0.1,
                                        groupPadding: 0
                                    }
                                },
                                legend: {
                                    enabled: true
                                },
                                exporting: {
                                    enabled: false
                                },
                                series: [{
                                    name: 'Drs Tagged',
                                    color: 'red',
                                    data: (function () {
                                        // generate an array of random data                                
                                        var data = [], i, j = 1;
                                        for (i = 0; i < 5; i++) {
                                            data.push({
                                                x: j,
                                                y: parseInt(arr_ttl[i], 10),
                                                yinfo: arr_prd[i]
                                            });
                                            j++;
                                        }
                                        return data;
                                    })()
                                }, {
                                    name: 'Drs Promoted',
                                    color: 'green',
                                    data: (function () {
                                        // generate an array of random data                                    
                                        var data = [], i, j = 1;
                                        for (i = 0; i < 5; i++) {
                                            data.push({
                                                x: j,
                                                y: parseInt(arr_mt[i], 10),
                                                yinfo: arr_prd[i]
                                            });
                                            j++;
                                        }
                                        return data;
                                    })()
                                }]
                            });
                        }
                    });
                }
            </script>            
        </div>
        <div id="shrtct_div" runat="server">
            <table width="100%" align="center">
            <tbody>
                <tr>
                    <td colspan="2" align="center">
                        <asp:GridView ID="grdProduct" runat="server" Width="85%" HorizontalAlign="Center"
                            AutoGenerateColumns="false" GridLines="None" CssClass="mGrid" AlternatingRowStyle-CssClass="alt">
                            <HeaderStyle Font-Bold="False" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField HeaderText="S.No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Short Name">
                                    <ItemTemplate>
                                        <asp:Label ID="lblProdCode" runat="server" Text='<%#Eval("Product_Detail_Code")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Product Name">
                                    <ItemTemplate>
                                        <asp:Label ID="lblProName" runat="server" Text='<%# Bind("Product_Detail_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Product Description">
                                    <ItemTemplate>
                                        <asp:Label ID="lblProDes" runat="server" Text='<%# Bind("Product_Description") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Sale Unit">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSaleUn" runat="server" Text='<%# Bind("Product_Sale_Unit") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Sample Unit1">
                                    <ItemTemplate>
                                        <asp:Label ID="lblsam1" runat="server" Text='<%# Bind("Product_Sample_Unit_One") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Sample Unit2">
                                    <ItemTemplate>
                                        <asp:Label ID="lblsam2" runat="server" Text='<%# Bind("Product_Sample_Unit_Two") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Sample Unit3">
                                    <ItemTemplate>
                                        <asp:Label ID="lblsam3" runat="server" Text='<%# Bind("Product_Sample_Unit_Three") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Product Group">
                                    <ItemTemplate>
                                        <asp:Label ID="lblgr" runat="server" Text='<%# Bind("Product_Grp_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Product Category">
                                    <ItemTemplate>
                                        <asp:Label ID="lblcar" runat="server" Text='<%# Bind("Product_Cat_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </td>
                </tr>
            </tbody>
        </table>
            <table width="98%" style="margin-top: 0px">
            <tr>
                <td style="width: 55%" align="center">
                    <asp:Label ID="lblActivity" runat="server" Font-Size="Large" ForeColor="Blue" Font-Italic="true"
                        Font-Names="Verdana">Quick View <asp:LinkButton ID="btnshow" runat="server" CssClass="btn" ><span class="blink_me TextFont">Detail View</span></asp:LinkButton></asp:Label>
                    <br />
                    <br />
                     <asp:ModalPopupExtender ID="ModalPopupExtender1" runat="server" CancelControlID="btnCancel"
                            PopupControlID="Panel2" TargetControlID="btnshow" BackgroundCssClass="modalBackgroundNew">
                        </asp:ModalPopupExtender>
    <asp:Panel ID="Panel2" runat="server" CssClass="modalPopup" Width="650px" align="center" Style="display: none">
     <div class="header">
                                Calendar Detail
                                <asp:ImageButton ID="btnCancel" runat="server" ImageUrl="~/Images/Close.gif"
                                    ImageAlign="Right" />
                            </div>
                            <div class="body">
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">

            <ContentTemplate>
        <asp:Calendar ID="CalMgrDet" runat="server" Height="400px" width="600px" BorderColor="Black" BorderWidth="1px" 
                    TodayDayStyle-BackColor="#82CAFF" NextPrevFormat="ShortMonth" SelectionMode="Day" DayHeaderStyle-Height="30px" DayHeaderStyle-Width="1px"
                    TitleStyle-BackColor="#CBE3F0" TitleStyle-ForeColor="#153E7E" OtherMonthDayStyle-ForeColor="#B4CFEC" NextPrevStyle-ForeColor="#2554C7"
                      ShowGridLines="True" 
                    >

              <DayHeaderStyle BackColor="#D9D9B3" Height="30px" ForeColor="Black" BorderStyle="Solid" Font-Italic="True"
                    Font-Size="Medium" CssClass="TextFont" BorderWidth="1" BorderColor="Black"  />
                <DayStyle BackColor="#FFFFFF" Font-Names="Adobe Kaiti Std R" BorderColor="SlateGray"
                    BorderWidth="1" Font-Bold="true" ForeColor="Red" CssClass="TextFont" />
               
                <TitleStyle BackColor="#8BA083" ForeColor="White" Height="50px"  Font-Size="Large" Font-Names="Courier New Baltic"
                    BorderColor="SlateGray" BorderWidth="1" CssClass="TextFont" />
                <TodayDayStyle Font-Size="Small" ForeColor="Red"/>
        </asp:Calendar>
    
       
           </ContentTemplate>

        </asp:UpdatePanel>
        </div>
                <%-- <asp:LinkButton ID="btnCancel" runat="server" BackColor="LightBlue" Text="Close" />--%>
    </asp:Panel>
                   <asp:Calendar ID="Calendar1" runat="server" BackColor="Blue" ForeColor="White" PrevMonthText="<img src='images/PMonth.ICO' border=0 align=top>"
                        DayNameFormat="Short" Font-Names="Book Antiqua" Font-Size="Small" Width="600px" 
                        NextMonthText="<img src='Images/NMonth.ICO' border=0 align=top>" ShowGridLines="True"
                        Height="250px" 
                        BorderStyle="Solid">
                        <DayHeaderStyle BackColor="#e0f3ff" ForeColor="Black" BorderStyle="Solid" Font-Italic="True"
                            Font-Size="14px" CssClass="TextFont" BorderWidth="1" BorderColor="Black"  />
                        <DayStyle BackColor="#FFFFFF" Font-Names="Adobe Kaiti Std R" BorderColor="SlateGray" VerticalAlign="Top" 
                            BorderWidth="1" Font-Bold="true" ForeColor="#666666" CssClass="TextFont" />
                        <NextPrevStyle Font-Italic="true" Font-Names="Arial CE" Width="15%" />
                        <OtherMonthDayStyle BackColor="White" HorizontalAlign="Center" VerticalAlign="Top" />
                        <SelectedDayStyle BackColor="LightBlue" Font-Size="Small" BorderColor="SeaGreen"
                            HorizontalAlign="Center" VerticalAlign="Top" CssClass="TextFont" />
                        <SelectorStyle BackColor="DarkSeaGreen" ForeColor="Snow" Font-Names="Times New Roman Greek" 
                            Font-Size="Small" BorderColor="MediumSeaGreen" BorderWidth="1" HorizontalAlign="Center"
                            VerticalAlign="Middle" CssClass="TextFont" />
                        <TitleStyle BackColor="#7AA3CC" Height="20px" Font-Size="Large" Font-Names="Courier New Baltic"
                            BorderColor="SlateGray" BorderWidth="1" CssClass="TextFont" />
                        <TodayDayStyle Font-Size="Small" ForeColor="Blue" CssClass="TextFont" />
                    </asp:Calendar>
                     <%--             <asp:Table ID="Table2" runat="server" BackColor="White" BorderStyle="Solid" Width="600px" Height="220px"
                        BorderWidth="1">
                        <asp:TableRow>
                            <asp:TableCell Width="300px" BorderWidth="1" ColumnSpan="2" HorizontalAlign="Center">
                       <span style="vertical-align: bottom">
                             <img src="Images/noticeboard.gif" alt="" width="28px" /></span>
                                <asp:LinkButton ID="LnkNotice" runat="server" Font-Size="14px" ForeColor="Red" Font-Bold="true"
                                    Font-Italic="false" Font-Names="Verdana" Text="Notice Board" OnClientClick="return OpenWindow() ;"></asp:LinkButton>
                             </asp:TableCell>
                          
                        </asp:TableRow>
                        <asp:TableRow>
                           <asp:TableCell Width="300px" BorderWidth="1" ColumnSpan="2" HorizontalAlign="Center">
                       <span style="vertical-align: bottom">
                                <img src="Images/cake2.gif" alt="" width="28px" /></span>
                                <asp:LinkButton ID="LnkDoctor" runat="server" Font-Size="14px" ForeColor="Red" Font-Bold="true"
                                    Font-Italic="false" Font-Names="Verdana" Text="Doctor's DOB and DOW View" OnClientClick="return OpenNewWindow() ;"></asp:LinkButton>
                             </asp:TableCell>
                          
                        </asp:TableRow>
                        <asp:TableRow>
                          <asp:TableCell Width="300px" BorderWidth="1" ColumnSpan="2" HorizontalAlign="Center">
                                   <span style="vertical-align: bottom">
                                <img src="Images/reject.png" alt="" width="28px" /></span>
                      <asp:LinkButton ID="lnkreject" runat="server" Font-Size="14px" ForeColor="Red" Font-Bold="true"
                                    Font-Italic="false" Font-Names="Verdana" Text="Rejection / ReEntries " OnClick="lnkreject_Click" ></asp:LinkButton>
                             </asp:TableCell>
                          
                        </asp:TableRow>
                        <asp:TableRow>
                           <asp:TableCell Width="300px" BorderWidth="1" ColumnSpan="2" HorizontalAlign="Center">
                                <span style="vertical-align: bottom">
                                <img src="Images/File.jpg" alt="" width="28px" /></span>
                      <asp:LinkButton ID="lnkfile" runat="server" Font-Size="14px" ForeColor="Red" Font-Bold="true" OnClick="lnkfile_Click"
                                    Font-Italic="false" Font-Names="Verdana" Text="File Upload " ></asp:LinkButton>
                             </asp:TableCell>
                          
                        </asp:TableRow>
                        <asp:TableRow>
                             <asp:TableCell Width="300px" BorderWidth="1" ColumnSpan="2" HorizontalAlign="Center">
                               <span style="vertical-align: bottom;">
                            <img src="Images/del.jpg" alt="" width="26px" /></span>
                         <asp:LinkButton ID="lnkdelay" runat="server" Font-Size="14px" ForeColor="Red" Font-Bold="true"
                                    Font-Italic="false" Font-Names="Verdana" Text="Delay Details " ></asp:LinkButton>
                             </asp:TableCell>
                          
                        </asp:TableRow>
                        <asp:TableRow>
                         <asp:TableCell Width="200px" BorderWidth="1" ColumnSpan="2" HorizontalAlign="Center">
                     
                             </asp:TableCell>
                          
                        </asp:TableRow>
                      
                   
                    </asp:Table>--%>
                </td>
                <td align="center">
                    <asp:Label ID="lblSC" runat="server" Font-Size="Large" ForeColor="Blue" Font-Names="Verdana"
                        Font-Italic="true">Short Cut</asp:Label>
                    <br />
                    <br />
                    <asp:Table ID="Table1" runat="server" BackColor="White" BorderStyle="Solid" Width="550px" Height="200px"
                        BorderWidth="1">
                        <asp:TableRow>
                            <asp:TableCell Width="200px" BorderWidth="1" HorizontalAlign="Center">
                     
                                <asp:Button ID="btntp" runat="server" CssClass="roundCorner" BackColor="Chocolate" ForeColor="White" Width="160px"
                                    Text="TP Entry" Visible="false" OnClick="btntp_Click" /></asp:TableCell>
                            <asp:TableCell Width="200px" BorderWidth="1" HorizontalAlign="Center">
                                <asp:Button ID="btnview" Width="160px" CssClass="roundCorner" runat="server" BackColor="Chocolate" ForeColor="White"
                                    Text="TP View" OnClick="btnview_Click" /></asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell Width="200px" BorderWidth="1" HorizontalAlign="Center">
                                <asp:Button ID="btnDCR" Visible="false" runat="server" CssClass="roundCorner" BackColor="BlanchedAlmond" Width="160px" Text="DCR Entry"
                                    OnClick="btndcr_Click" />
                                    <br />
                                <asp:Button ID="btnNDCR" runat="server" CssClass="roundCorner" Visible="false" BackColor="BlanchedAlmond" Width="160px" Text="DCR Entry ( Classic )"
                                    OnClick="btnNDCR_Click" />  </asp:TableCell>
                            <asp:TableCell Width="200px" BorderWidth="1" HorizontalAlign="Center">
                                <asp:Button ID="btnDCRView" runat="server" CssClass="roundCorner" BackColor="BlanchedAlmond" Width="160px"
                                    Text="DCR View" OnClick="btndcrview_Click" /></asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell Width="200px" BorderWidth="1" HorizontalAlign="Center">
                                <asp:Button ID="btnTerr" runat="server" CssClass="roundCorner" Visible="false" BackColor="#F5C4F2" Width="160px" Text="Territory Entry"
                                    OnClick="btnTerr_Click" />
                            </asp:TableCell>
                            <asp:TableCell Width="200px" BorderWidth="1" HorizontalAlign="Center">
                                <asp:Button ID="btnlisteddr" runat="server" CssClass="roundCorner" Visible="false" BackColor="#F5C4F2" Width="160px" Text="Listed Dr Entry"
                                    OnClick="btnlisteddr_Click" /></asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell Width="200px" BorderWidth="1" HorizontalAlign="Center">
                                <asp:Button ID="btnEx_entry" runat="server" CssClass="roundCorner" BackColor="LightBlue" Width="160px" Text="Expense Entry" OnClick="btnEx_entry_Click" /></asp:TableCell>
                            <asp:TableCell Width="200px" BorderWidth="1" HorizontalAlign="Center">
                                <asp:Button ID="btnEx_view" runat="server" CssClass="roundCorner" BackColor="LightBlue" Width="160px" Text="Expense View" OnClick="btnEx_view_Click"  /></asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell Width="200px" BorderWidth="1" HorizontalAlign="Center">
                                <asp:Button ID="btnSS_entry" runat="server" CssClass="roundCorner" BackColor="#CCCCCC" Width="160px" Text="SS Entry" OnClick="btnSS_entry_Click" /></asp:TableCell>
                            <asp:TableCell Width="200px" BorderWidth="1" HorizontalAlign="Center">
                                <asp:Button ID="btnSS_view" runat="server" CssClass="roundCorner" BackColor="#CCCCCC" Width="160px" Text="SS View" OnClick="btnSS_view_Click"  /></asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell Width="200px" HorizontalAlign="Center">
                                <asp:Button ID="btnmail" runat="server" CssClass="roundCorner" BackColor="#FFCCCC" Width="160px" Text="Internal Mail Box"
                                    OnClick="btnmail_Click" /></asp:TableCell>
                            <asp:TableCell Width="200px" BorderWidth="1" HorizontalAlign="Center">
<br />
                            </asp:TableCell>
                        </asp:TableRow>
                                  <asp:TableRow>
                            <asp:TableCell Width="300px" BorderWidth="1" HorizontalAlign="Center">
                       <span style="vertical-align: bottom">
                             <img src="Images/noticeboard.gif" alt="" width="28px" /></span>
                                <asp:LinkButton ID="LnkNotice" runat="server" Font-Size="14px" ForeColor="Red" Font-Bold="true"
                                    Font-Italic="false" Font-Names="Verdana" Text="Notice Board" OnClientClick="return OpenWindow() ;"></asp:LinkButton>
                             </asp:TableCell>
                        
                           <asp:TableCell Width="300px" BorderWidth="1"  HorizontalAlign="Center">
                       <span style="vertical-align: bottom">
                                <img src="Images/cake2.gif" alt="" width="28px" /></span>
                                <asp:LinkButton ID="LnkDoctor" runat="server" Font-Size="14px" ForeColor="Red" Font-Bold="true"
                                    Font-Italic="false" Font-Names="Verdana" Text="Doctor's DOB and DOW View" OnClientClick="return OpenNewWindow() ;"></asp:LinkButton>
                             </asp:TableCell>
                          
                        </asp:TableRow>
                        <asp:TableRow>
                          <asp:TableCell Width="300px" BorderWidth="1"  HorizontalAlign="Center">
                                   <span style="vertical-align: bottom">
                                <img src="Images/reject.png" alt="" width="28px" /></span>
                      <asp:LinkButton ID="lnkreject" runat="server" Font-Size="14px" ForeColor="Red" Font-Bold="true"
                                    Font-Italic="false" Font-Names="Verdana" Text="Rejection / ReEntries " OnClick="lnkreject_Click" ></asp:LinkButton>
                             </asp:TableCell>
                       
                             <asp:TableCell Width="300px" BorderWidth="1" HorizontalAlign="Center">
                               <span style="vertical-align: bottom;">
                            <img src="Images/del.jpg" alt="" width="26px" /></span>
                         <asp:LinkButton ID="lnkdelay" runat="server" Font-Size="14px" ForeColor="Red" Font-Bold="true"
                                    Font-Italic="false" Font-Names="Verdana" Text="Delay Details " OnClientClick="return OpenNewWindow_delay();" ></asp:LinkButton>
                             </asp:TableCell>
                          
                        </asp:TableRow>
                        <asp:TableRow>
                         <asp:TableCell Width="200px" BorderWidth="1" ColumnSpan="2" HorizontalAlign="Center">
                     
                             </asp:TableCell>
                          
                        </asp:TableRow>
                 
                    </asp:Table>
                </td>
            </tr>
        </table>        
            <br />
            <%-- <marquee scrollamount="15" direction="up" behavior="alternate"><marquee scrollamount="15" direction="right" behavior="alternate"></marquee></marquee>--%>
            <center>

          <%--<asp:LinkButton ID="lnkDummy" runat="server"></asp:LinkButton>
           <asp:modalpopupextender ID="ModalPopupExtender2" BehaviorID="mpe" runat="server"
               PopupControlID="pnlPopup" TargetControlID="lnkDummy" 
            BackgroundCssClass="modalBackground" CancelControlID = "btnHide"></asp:modalpopupextender>  
                 
            <asp:Panel ID="pnlPopup" runat="server" CssClass="modalPopup" Style="display: none">
                <div class="header">
                    Expense 
                </div>
                <div class="body">
                    Kindly Submit your Aug 2016 Expense
                    <br />
                    on or before 13 th Sep 2016
                    <br />
                    <asp:Button ID="btnHide" runat="server" Text="Close" />
                </div>
                </asp:Panel>--%>
            
            <asp:Panel ID="pnlhome" runat="server" BorderWidth="1" Width="90%">
                <table width="100%" border="1" style="border-width: 1">
                    <tr>
                        <td align="center" style="background-color: #7AA3CC; height: 20px">
                            <span class="blink_me">
                                <asp:Label ID="lblFN" runat="server" Text="Flash News" Font-Bold="true" Font-Size="12px"
                                    Font-Italic="true" ForeColor="white"></asp:Label></span>
                        </td>
                    </tr>
                    <tr>
                        <td >
                          
                            <marquee onmouseover="this.setAttribute('scrollamount', 0, 0);" onmouseout="this.setAttribute('scrollamount', 6, 0);">
 <%--<marquee onmouseover="this.stop();" onmouseout="this.start();" direction="left" scrolldelay="4" scrollamount="2" behavior="scroll">--%>
 <asp:Label ID="lblFlash" runat="Server"  style="margin-top:10px;" Width="100%" ForeColor="Brown" Font-Size="16px" Font-Names="Tahoma"  Text='<%# Eval("FN_Cont1") %>' /></marquee>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <br />
                        </td>
                    </tr>
                </table>
            </asp:Panel>
            <asp:Panel ID="Panel1" runat="server" BorderWidth="1" Width="90%">
                <table>
                    <tr>
                        <td align="left" width="5%">
                            <img src="Images/talk.gif" alt="" width="80px" />
                            <%--<a href="">
 <asp:Label ID="lblNotice" runat="server" Text="Notice Board" ForeColor="Blue" Font-Size="Medium" Font-Bold="true"  Font-Italic="true" Font-Names="Verdana"/></a>--%>
                        </td>
                        <td style="vertical-align: middle;" align="left">
                            <asp:Label ID="lblsup" runat="server" ForeColor="Brown" Font-Size="14px" Font-Names="Tahoma" Text='<%# Eval("TalktoUs_Text") %>'> 
                            </asp:Label>
                        </td>
                    </tr>
                </table>
            </asp:Panel>
        </center>
        </div>
        <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="Images/loader.gif" alt="" />
        </div>
    </div>
    </form>
   <%-- <div class="loader" runat="server" id="divLoading">
	    <div class="loader-centered">
		    <div class="object square-one"></div>
		    <div class="object square-two"></div>
		    <div class="object square-three"></div>
	    </div>
    </div>--%>
</body>
</html>
