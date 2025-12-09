<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Admin_Dashboard.aspx.cs"
    Inherits="Admin_Dashboard" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menumas" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css" xml:space="preserve" class="blink">
        div.blink
        {
            text-decoration: blink;
        }
        .chartCont
        {
            padding: 0px 12px;
        }
        .border-bottom
        {
            border-bottom: 1px dashed rgba(0, 117, 194, 0.2);
        }
        .border-right
        {
            border-right: 1px dashed rgba(0, 117, 194, 0.2);
        }
        #container
        {
            width: 1200px;
            margin: 0 auto;
            position: relative;
        }
        #container > div
        {
            width: 100%;
            background-color: #ffffff;
        }
        #logoContainer
        {
            float: left;
        }
        #logoContainer img
        {
            padding: 0 10px;
        }
        #logoContainer div
        {
            position: absolute;
            top: 8px;
            left: 95px;
        }
        #logoContainer div h2
        {
            color: #0075c2;
        }
        #logoContainer div h4
        {
            color: #0e948c;
        }
        #logoContainer div p
        {
            color: #719146;
            font-size: 12px;
            padding: 5px 0;
        }
        
        #userDetail
        {
            float: right;
        }
        #userDetail img
        {
            position: absolute;
            top: 16px;
            right: 130px;
        }
        #userDetail div
        {
            position: absolute;
            top: 15px;
            right: 20px;
            font-size: 14px;
            font-weight: bold;
            color: #0075c2;
        }
        #userDetail div p
        {
            margin: 0;
        }
        #userDetail div p:nth-child(2)
        {
            color: #0e948c;
        }
        #header div:nth-child(3)
        {
            clear: both;
            border-bottom: 1px solid #0075c2;
        }
        #content div
        {
            display: inline-block;
        }
        #content > div
        {
            margin: 0px 20px;
        }
        #content > div:nth-child(1) > div
        {
            margin: 20px 0 0;
        }
        #content > div:nth-child(2) > div
        {
            margin: 0 0 20px;
        }
        #footer p
        {
            margin: 0;
            font-size: 9pt;
            color: black;
            padding: 5px 0;
            text-align: center;
        }
    </style>
    <style type="text/css">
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
.modalBackgroundNew
    {
        background-color: Black;
        filter: alpha(opacity=60);
        opacity: 0.6;
    }
    .modalPopupNew
    {
        background-color: #FFFFFF;
        width: 800px;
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
        padding: 10px;
        min-height: 50px;
        text-align: center;
        font-weight: bold;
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
     background:green;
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
    <style type="text/css">
        .boxshadow
        {
            -moz-box-shadow: 3px 3px 5px #535353;
            -webkit-box-shadow: 3px 3px 5px #535353;
            box-shadow: 3px 3px 5px #535353;
        }
        .roundbox
        {
            -moz-border-radius: 6px 6px 6px 6px;
            -webkit-border-radius: 6px;
            border-radius: 6px 6px 6px 6px;
        }
        .grd
        {
            border: 1;
            border-color: Black;
        }
        .roundbox-top
        {
            -moz-border-radius: 6px 6px 0 0;
            -webkit-border-radius: 6px 6px 0 0;
            border-radius: 6px 6px 0 0;
        }
        .roundbox-bottom
        {
            -moz-border-radius: 0 0 6px 6px;
            -webkit-border-radius: 0 0 6px 6px;
            border-radius: 0 0 6px 6px;
        }
        .gridheader, .gridheaderbig, .gridheaderleft, .gridheaderright
        {
            padding: 6px 6px 6px 6px;
            background: #F7DCB4 url(images/vertgradient.png) repeat-x;
            text-align: center;
            font-weight: bold;
            text-decoration: none;
            color: Blue;
        }
        .gridheaderleft
        {
            text-align: left;
        }
        .gridheaderright
        {
            text-align: right;
        }
        .gridheaderbig
        {
            font-size: 135%;
        }
    </style>
    <style type="text/css">
        .tableStyle14
        {
            font-family: "Trebuchet MS" , Arial, Helvetica, sans-serif;
            border-collapse: collapse;
            width: 300px;
            height: 150px;
        }
        /*Style for Table Head - TH*/
        .tableStyle14 th
        {
            text-align: left;
            background-color: #9C6B98;
            color: #fff;
            text-align: left;
            padding: 20px;
            font-size: 14px;
            font-weight: bold;
        }
        /*TD and TH Style*/
        .tableStyle14 td, .tableStyle14 th
        {
            border: 1px solid #dedede; /*Border color*/
            padding: 10px;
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
    </style>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.9.1/jquery.min.js" type="text/javascript"></script>
    <script src="DashBoard/JS/jquery-1.7.2.min.js" type="text/javascript"></script>
    <%--<script type="text/javascript" src="http://static.fusioncharts.com/code/latest/fusioncharts.js"></script>
<script type="text/javascript" src="http://static.fusioncharts.com/code/latest/themes/fusioncharts.theme.fint.js?cacheBust=56"></script>--%>
    <script src="DashBoard/js1/fusioncharts.js" type="text/javascript"></script>
    <script src="DashBoard/js1/themes/fusioncharts.theme.fint.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(document).ready(function () {

            //Pie();
             var selectedValue = $('#ddlmode').val(); // get selected value of dropdown

            if (selectedValue === '1') {
                Pie();
            }
            else {
                Pie_Hospital();
            }




        });
    </script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.1/jquery.min.js"></script>
    <script type="text/javascript">

        var popUpObj;
     

        function showModalPopUp(sfcode, fmon, fyr, sf_name) {
            //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
            popUpObj = window.open("Missed_Call_Zoom.aspx?sf_code=" + sfcode + "&FMonth=" + fmon + "&Fyear=" + fyr + "&sf_name=" + sf_name,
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
            // LoadModalDiv();
            $(popUpObj.document.body).ready(function () {

                //  var ImgSrc = "../E-Report_DotNet/Images/loading/loading47.gif";

                //  var ImgSrc = "http://i.imgur.com/KUJoe.gif";

                var ImgSrc = "https://s10.postimg.org/b9kmgkw55/triangle_square_animation.gif"

                // var ImgSrc = "https://s9.postimg.org/lr9knv0of/loading_Square.gif";


                $(popUpObj.document.body).append('<div><p style="color:red;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:500px; height: 500px;position: fixed;top: 10%;left: 10%;"  alt="" /></div>');

                // $(popUpObj.document.body).append('<div><p>Loading Please Wait ....</p></div><div class="preload"> <img src="http://i.imgur.com/KUJoe.gif" style=" width: 100px; height: 100px;position: fixed;top: 50%;left: 50%;"></div>');
            });

        }
          
    </script>
     <script type="text/javascript">

         var popUpObj;


         function showModalPopUp_Hospital(sfcode, fmon, fyr, sf_name) {
             //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
             popUpObj = window.open("Missed_Call_Zoom_Hospital.aspx?sf_code=" + sfcode + "&FMonth=" + fmon + "&Fyear=" + fyr + "&sf_name=" + sf_name,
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
             // LoadModalDiv();
             $(popUpObj.document.body).ready(function () {

                 //  var ImgSrc = "../E-Report_DotNet/Images/loading/loading47.gif";

                 //  var ImgSrc = "http://i.imgur.com/KUJoe.gif";

                 var ImgSrc = "https://s10.postimg.org/b9kmgkw55/triangle_square_animation.gif"

                 // var ImgSrc = "https://s9.postimg.org/lr9knv0of/loading_Square.gif";


                 $(popUpObj.document.body).append('<div><p style="color:red;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:500px; height: 500px;position: fixed;top: 10%;left: 10%;"  alt="" /></div>');

                 // $(popUpObj.document.body).append('<div><p>Loading Please Wait ....</p></div><div class="preload"> <img src="http://i.imgur.com/KUJoe.gif" style=" width: 100px; height: 100px;position: fixed;top: 50%;left: 50%;"></div>');
             });

         }

    </script>
    <script type="text/javascript">

        function Pie() {

            var Month = $("#ddlFMonth").val();

            var Year = $("#ddlFYear").val();

            var Field = $("#ddlFieldForce").val();

            var mode = 0;
            var type = 1;
            var modeName = "";


            var SsfName = $('#<%=ddlFieldForce.ClientID%> :selected').text();

            var FMName = $('#<%=ddlFMonth.ClientID%> :selected').text();

            var Data = Month + "^" + Year + "^" + Field + "^" + SsfName + "^" + FMName;
            $.ajax({

                type: 'POST',

                url: "Admin_Dashboard.aspx/SingleFW",

                contentType: "application/json; charset=utf-8",

                dataType: "json",

                data: '{objData:' + JSON.stringify(Data) + '}',
                success: function (data) {

                    var chartData = eval("(" + data.d + ')');

                    var fusioncharts = new FusionCharts({

                        type: 'pie2d',

                        renderAt: 'chart-container',

                        dataFormat: 'json',

                        dataSource: {

                            "chart": {
                                "caption": "Field Work Days",
                                "formatnumberscale": "0",

                                "showLegend": "1",
                                "theme": "fint",
                                "showPercentValues": "0",

                                "paletteColors": "#9C6B98,#9D1309,#9DB68C,#9FB6CD,#A4DCD1,#A74CAB,#AADD00,#B8860B,#BC8F8F,#C48E48,#CC00FF,#CCFFCC,#CD7054,#D0FAEE,#E7C6A5,#EE6A50",
                                //Setting legend to appear on right side
                                // "legendPosition": "right",
                                //Caption for legend
                                // "legendCaption": "SfName: ",
                                //Customization for legend scroll bar cosmetics
                                "legendScrollBgColor": "#cccccc",
                                "legendScrollBarColor": "#999999",
                                //   "clickURL": "n-Fw_Zoom.aspx?sf_code=" + Field + "&FMonth=" + Month + "&Fyear=" + Year + "&sf_name=" + SsfName+""
                                "clickURL": "P-detailsPopUp,width=500,height=400,toolbar=no, resizable=no-Fw_Zoom.aspx?sf_code=" + Field + "&FMonth=" + Month + "&Fyear=" + Year + "&sf_name=" + SsfName + ""
                                //                                 "exportEnabled": "1",
                                //                                 "exportAtClient": "1",
                                //                                 "exportHandler": "http://export.api3.fusioncharts.com",
                                //                                 "html5ExportHandler": "http://export.api3.fusioncharts.com"
                            },


                            "data": chartData

                        }

                    }

            );

                    fusioncharts.render();

                },

                error: function (xhr, ErrorText, thrownError) {

                    //  alert("Error: No Data Found!");

                }

            });
            $.ajax({

                type: 'POST',

                url: "Admin_Dashboard.aspx/SingleCV",

                contentType: "application/json; charset=utf-8",

                dataType: "json",
                data: '{objData:' + JSON.stringify(Data) + '}',

                success: function (data) {

                    var chartData = eval("(" + data.d + ')');
                    var fusioncharts = new FusionCharts({

                        "type": "Column3d",
                        "renderAt": "chart-container2",

                        "dataFormat": "json",
                        "dataSource": {
                            "chart": {
                                "caption": "Call Average",
                                "subcaption": "",
                                "xaxisname": "Designation",
                                "yaxisname": "",
                                "placeValuesInside": "0",
                                "showLegend": "1",
                                "palette": "5",
                                //Configure scrollbar
                                "formatNumber": "0",
                                "formatNumberScale": "0",
                                "useRoundEdges": "1",
                                //  "theme": "fint",
                                "paletteColors": "#9C6B98,#9D1309,#9DB68C,#9FB6CD,#A4DCD1,#A74CAB,#AADD00,#B8860B,#BC8F8F,#C48E48,#CC00FF,#CCFFCC,#CD7054,#D0FAEE,#E7C6A5,#EE6A50",
                                "animation": "1",
                                "labelDisplay": "rotate",
                                "clickURL": "P-detailsPopUp,width=500,height=400,toolbar=no, resizable=no-CallAvg_Zoom.aspx?sf_code=" + Field + "&FMonth=" + Month + "&Fyear=" + Year + "&sf_name=" + SsfName + ""
                            },


                            "categories": [{
                                "category": chartData
                            }],
                            "dataset": [{
                                "data": chartData
                            }]


                        }

                    }

            );

                    fusioncharts.render();

                },

                error: function (xhr, ErrorText, thrownError) {

                    //  alert("Error: No Data Found!");

                }

            });
            $.ajax({

                type: 'POST',

                url: "Admin_Dashboard.aspx/Visit",

                contentType: "application/json; charset=utf-8",

                dataType: "json",
                data: '{objData:' + JSON.stringify(Data) + '}',

                success: function (data) {

                    var chartData = eval("(" + data.d + ')');
                    var fusioncharts = new FusionCharts({

                        "type": "msbar3d",
                        "renderAt": "chart-container3",
                        "dataFormat": "json",
                        "dataSource": {
                            "chart": {
                                "caption": "Call Adherence",
                                "subcaption": "",
                                "xaxisname": "Category",
                                "yaxisname": "Percentage(%)",
                                "placeValuesInside": "0",
                                "showLegend": "1",
                                "palette": "5",
                                //Configure scrollbar
                                "formatNumber": "0",
                                "formatNumberScale": "0",
                                "useRoundEdges": "1",
                                //  "theme": "fint",
                                "paletteColors": "#9C6B98,#9D1309,#9DB68C,#9FB6CD,#A4DCD1,#A74CAB,#AADD00,#B8860B,#BC8F8F,#C48E48,#CC00FF,#CCFFCC,#CD7054,#D0FAEE,#E7C6A5,#EE6A50",
                                "animation": "1",
                                "labelDisplay": "rotate",
                                "clickURL": "P-detailsPopUp,width=500,height=400,toolbar=no, resizable=no-/MIS Reports/Visit_Details_Basedon_ModeWise_Report.aspx?sfcode=" + Field + "&FMonth=" + Month + "&Fyear=" + Year + "&TMonth=" + Month + "&Tyear=" + Year + "&sf_name=" + SsfName + "&cMode=" + 1 + ""
                            },


                            "categories": [{
                                "category": chartData
                            }],
                            "dataset": [{
                                "data": chartData
                            }]


                        }

                    }

            );

                    fusioncharts.render();

                },

                error: function (xhr, ErrorText, thrownError) {

                    //     $("#chart-container3").html(xhr.responseText);
                    //  alert("Error: No Data Found!");

                }

            });
            $.ajax({

                type: 'POST',

                url: "Admin_Dashboard.aspx/Prod_Det",

                contentType: "application/json; charset=utf-8",

                dataType: "json",
                data: '{objData:' + JSON.stringify(Data) + '}',

                success: function (data) {

                    var chartData = eval("(" + data.d + ')');

                    var fusioncharts = new FusionCharts({

                        "type": "scrollline2d",
                        "renderAt": "chart-container4",

                        "dataFormat": "json",
                        "dataSource": {
                            "chart": {
                                "caption": "Product Detailed Drs ",
                                "subCaption": "",
                                "xAxisName": "Products",
                                "yAxisName": "No of Drs",
                                "showValues": "1",
                                "numberPrefix": "",
                                "showLegend": "1",
                                "theme": "fint",
                                //   "showBorder": "1",
                                // "showShadow": "1",
                                "bgColor": "#ffffff",
                                "paletteColors": "#9C6B98,#9D1309,#9DB68C,#9FB6CD,#A4DCD1,#A74CAB,#AADD00,#B8860B,#BC8F8F,#C48E48,#CC00FF,#CCFFCC,#CD7054,#D0FAEE,#E7C6A5,#EE6A50",
                                // "showCanvasBorder": "1",
                                //   "showAxisLines": "1",
                                "showAlternateHGridColor": "0",
                                //   "divlineAlpha": "100",
                                //   "divlineThickness": "1",
                                //  "divLineIsDashed": "1",
                                //   "divLineDashLen": "1",
                                //   "divLineGapLen": "1",
                                //   "lineThickness": "3",
                                "flatScrollBars": "1",
                                "scrollheight": "10",
                                "numVisiblePlot": "12",
                                "showHoverEffect": "1",

                                "showLabels": "1",
                                "showLegend": "1",
                                "showValues": "1",
                                "showPercentValues": "0",
                                "showPercentInTooltip": "0",
                                "plotTooltext": "Product : $label<br>Drs Cnt : $value",
                                "labelDisplay": "rotate",
                                "rotateValues": "1",
                                "formatNumber": "0",
                                "formatNumberScale": "0",
                                "clickURL": "P-detailsPopUp,width=500,height=400,toolbar=no, resizable=no-Product_Detail_Zoom.aspx?sf_code=" + Field + "&FMonth=" + Month + "&Fyear=" + Year + "&sf_name=" + SsfName + ""
                                //                                "exportEnabled": "1",
                                //                                "exportAtClient": "1",
                                //                                "exportHandler": "http://export.api3.fusioncharts.com",
                                //                                "html5ExportHandler": "http://export.api3.fusioncharts.com"

                            },

                            "categories": [{
                                "category": chartData
                            }],
                            "dataset": [{
                                "data": chartData
                            }]

                        }

                    }

            );

                    fusioncharts.render();

                },

                error: function (xhr, ErrorText, thrownError) {

                    //  alert("Error: No Data Found!");

                }

            });
            //            $.ajax({

            //                type: 'POST',

            //                url: "Admin_Dashboard.aspx/Mgr_Det",

            //                contentType: "application/json; charset=utf-8",

            //                dataType: "json",
            //                data: '{objData:' + JSON.stringify(Data) + '}',

            //                success: function (data) {

            //                    var chartData = eval("(" + data.d + ')');
            //                    var fusioncharts = new FusionCharts({

            //                        "type": "funnel",
            //                        "renderAt": "chart-container6",
            //                        "width": "350px",
            //                        "height": "300px",
            //                        "dataFormat": "json",
            //                        "dataSource": {
            //                            "chart": {
            //                                "caption": "Self Call Details",
            //                                "theme": "fint",
            //                                "borderAlpha": "20",
            //                                "is2D": "0",
            //                                "bgColor": "#ffffff",
            //                                "showValues": "1",
            //                                "numberPrefix": "",
            //                                "numberSuffix": "",
            //                                "plotTooltext": "$label $value",
            //                                "paletteColors": "#9C6B98,#9D1309,#9DB68C,#9FB6CD,#A4DCD1,#A74CAB,#AADD00,#B8860B,#BC8F8F,#C48E48,#CC00FF,#CCFFCC,#CD7054,#D0FAEE,#E7C6A5,#EE6A50",
            //                                "showPercentValues": "0",

            //                                "formatNumber": "0",
            //                                "formatNumberScale": "0"
            //                            },


            //                            "categories": [{
            //                                "category": chartData
            //                            }],
            //                            "dataset": [{
            //                                "data": chartData
            //                            }]


            //                        }

            //                    }

            //            );

            //                    fusioncharts.render();

            //                },

            //                error: function (xhr, ErrorText, thrownError) {

            //                    //     $("#chart-container3").html(xhr.responseText);
            //                    alert("Error: No Data Found!");

            //                }

            //            });


            $.ajax({

                type: 'POST',

                url: "Admin_Dashboard.aspx/Visit_Days",

                contentType: "application/json; charset=utf-8",

                dataType: "json",

                data: '{objData:' + JSON.stringify(Data) + '}',

                success: function (data) {

                    var chartData = eval("(" + data.d + ')');

                    var fusioncharts = new FusionCharts({

                        type: 'pyramid',

                        renderAt: 'chart-container5',
                        width: '350px',
                        height: '300px',

                        dataFormat: 'json',

                        dataSource: {

                            "chart": {
                                "theme": "fint",
                                "caption": "Visit Calls (Team)",

                                "borderAlpha": "20",
                                "is2D": "0",
                                "bgColor": "#ffffff",
                                "showValues": "1",
                                "numberPrefix": "",
                                "numberSuffix": "",
                                "plotTooltext": "$label $value",
                                "paletteColors": "#9C6B98,#9D1309,#9DB68C,#9FB6CD,#A4DCD1,#A74CAB,#AADD00,#B8860B,#BC8F8F,#C48E48,#CC00FF,#CCFFCC,#CD7054,#D0FAEE,#E7C6A5,#EE6A50",
                                "showPercentValues": "0",

                                "formatNumber": "0",
                                "formatNumberScale": "0",
                                "clickURL": "P-detailsPopUp,width=500,height=400,toolbar=no, resizable=no-Visit_Call_Zoom.aspx?sf_code=" + Field + "&FMonth=" + Month + "&Fyear=" + Year + "&sf_name=" + SsfName + ""

                            },



                            "data": chartData

                        }

                    }

            );

                    fusioncharts.render();

                },

                error: function (xhr, ErrorText, thrownError) {

                    // alert("Error: No Data Found!");

                }

            });
            //            var pData = [];


            //            pData[0] = $("#ddlFMonth").val();
            //            pData[1] = $("#ddlFYear").val();
            //            pData[2] = $("#ddlFieldForce").val();
            //            //  pData[3] = today.getDate();

            //            var jsonData = JSON.stringify({ lst_Input_Mn_Yr: pData });
            //            var function_name = "getChartVal";
            //            $.ajax({
            //                type: "POST",
            //                url: "Admin_Dashboard.aspx/" + function_name,
            //                data: jsonData,
            //                contentType: "application/json; charset=utf-8",
            //                dataType: "json",
            //                success: OnSuccess_,
            //                error: OnErrorCall_
            //            });

            //            function OnSuccess_(response) {
            //                var aData = response.d;
            //                var arr = [];
            //                var sf_code, val, met, seen;
            //                var sf_name = $("#ddlFieldForce").text();
            //                $.map(aData, function (item, index) {
            //                    sf_code = item.Sf_Code; val = item.Coverage; met = item.Met; seen = item.Seen;


            //                });
            //                var myJsonString = JSON.stringify(arr);
            //                var jsonArray = JSON.parse(JSON.stringify(arr));

            //                document.getElementById("lblMet").textContent = met
            //                document.getElementById("lblSeen").textContent = seen
            //                document.getElementById("lblcall").textContent = val
            //            }
            //            function OnErrorCall_(response) {
            //                alert("Error: No Data Found!");
            //            }
            //            e.preventDefault();
            var pData = [];


            pData[0] = $("#ddlFMonth").val();
            pData[1] = $("#ddlFYear").val();
            pData[2] = $("#ddlFieldForce").val();
            var SsfName = $('#<%=ddlFieldForce.ClientID%> :selected').text();
            //  pData[3] = today.getDate();

            var jsonData = JSON.stringify({ lst_Input_Mn_Yr: pData });
            var function_name = "getChartVal";
            $.ajax({
                type: "POST",
                url: "Admin_Dashboard.aspx/" + function_name,
                data: jsonData,
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: OnSuccess_,
                error: OnErrorCall_
            });

            function OnSuccess_(response) {
                var aData = response.d;
                var arr = [];
                var totdrs, met, miss;

                $.map(aData, function (item, index) {
                    totdrs = item.totdrs; met = item.Met; miss = item.Miss;


                });
                var myJsonString = JSON.stringify(arr);
                var jsonArray = JSON.parse(JSON.stringify(arr));

                //  meter(val);
                
                $('#chart-container6').click(function () {
                    // window.open('Missed_Call_Zoom.aspx?sf_code=' + pData[2] + '&FMonth=' + pData[0] + '&Fyear=' + pData[1] + '&sf_name=' + SsfName + ','null', 'height=500, width=400,left=0,top=0, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no, menubar=no'');
                    showModalPopUp(pData[2], pData[0], pData[1], SsfName);
                });
                chrtClock(totdrs, met, miss);
            }
            function OnErrorCall_(response) {
                //  alert("Error: No Data Found!");
            }
            e.preventDefault();

        }
    </script>
     <script type="text/javascript">

           function Pie_Hospital() {

               var Month = $("#ddlFMonth").val();

               var Year = $("#ddlFYear").val();

               var Field = $("#ddlFieldForce").val();

               var mode = 0;
               var type = 1;
               var modeName = "";


               var SsfName = $('#<%=ddlFieldForce.ClientID%> :selected').text();

            var FMName = $('#<%=ddlFMonth.ClientID%> :selected').text();

            var Data = Month + "^" + Year + "^" + Field + "^" + SsfName + "^" + FMName;
            $.ajax({

                type: 'POST',

                url: "Admin_Dashboard.aspx/SingleFW_Hospital",

                contentType: "application/json; charset=utf-8",

                dataType: "json",

                data: '{objData:' + JSON.stringify(Data) + '}',
                success: function (data) {

                    var chartData = eval("(" + data.d + ')');

                    var fusioncharts = new FusionCharts({

                        type: 'pie2d',

                        renderAt: 'chart-container',

                        dataFormat: 'json',

                        dataSource: {

                            "chart": {
                                "caption": "Field Work Days",
                                "formatnumberscale": "0",

                                "showLegend": "1",
                                "theme": "fint",
                                "showPercentValues": "0",

                                "paletteColors": "#9C6B98,#9D1309,#9DB68C,#9FB6CD,#A4DCD1,#A74CAB,#AADD00,#B8860B,#BC8F8F,#C48E48,#CC00FF,#CCFFCC,#CD7054,#D0FAEE,#E7C6A5,#EE6A50",
                                //Setting legend to appear on right side
                                // "legendPosition": "right",
                                //Caption for legend
                                // "legendCaption": "SfName: ",
                                //Customization for legend scroll bar cosmetics
                                "legendScrollBgColor": "#cccccc",
                                "legendScrollBarColor": "#999999",
                                "clickURL": "P-detailsPopUp,width=500,height=400,toolbar=no, resizable=no-Fw_Zoom_Hospital.aspx?sf_code=" + Field + "&FMonth=" + Month + "&Fyear=" + Year + "&sf_name=" + SsfName + ""
                                //   "clickURL": "n-Fw_Zoom.aspx?sf_code=" + Field + "&FMonth=" + Month + "&Fyear=" + Year + "&sf_name=" + SsfName+""
                                //"clickURL": "P-detailsPopUp,width=500,height=400,toolbar=no, resizable=no-Fw_Zoom.aspx?sf_code=" + Field + "&FMonth=" + Month + "&Fyear=" + Year + "&sf_name=" + SsfName + ""
                                //                                 "exportEnabled": "1",
                                //                                 "exportAtClient": "1",
                                //                                 "exportHandler": "http://export.api3.fusioncharts.com",
                                //                                 "html5ExportHandler": "http://export.api3.fusioncharts.com"
                            },


                            "data": chartData

                        }

                    }

                    );

                    fusioncharts.render();

                },

                error: function (xhr, ErrorText, thrownError) {

                    //  alert("Error: No Data Found!");

                }

            });
            $.ajax({

                type: 'POST',

                url: "Admin_Dashboard.aspx/SingleCV_Hospital",

                contentType: "application/json; charset=utf-8",

                dataType: "json",
                data: '{objData:' + JSON.stringify(Data) + '}',

                success: function (data) {

                    var chartData = eval("(" + data.d + ')');
                    var fusioncharts = new FusionCharts({

                        "type": "Column3d",
                        "renderAt": "chart-container2",

                        "dataFormat": "json",
                        "dataSource": {
                            "chart": {
                                "caption": "Call Average",
                                "subcaption": "",
                                "xaxisname": "Designation",
                                "yaxisname": "",
                                "placeValuesInside": "0",
                                "showLegend": "1",
                                "palette": "5",
                                //Configure scrollbar
                                "formatNumber": "0",
                                "formatNumberScale": "0",
                                "useRoundEdges": "1",
                                //  "theme": "fint",
                                "paletteColors": "#9C6B98,#9D1309,#9DB68C,#9FB6CD,#A4DCD1,#A74CAB,#AADD00,#B8860B,#BC8F8F,#C48E48,#CC00FF,#CCFFCC,#CD7054,#D0FAEE,#E7C6A5,#EE6A50",
                                "animation": "1",
                                "labelDisplay": "rotate",
                                 "clickURL": "P-detailsPopUp,width=500,height=400,toolbar=no, resizable=no-Hospital_CallAvg_Zoom.aspx?sf_code=" + Field + "&FMonth=" + Month + "&Fyear=" + Year + "&sf_name=" + SsfName + ""
                            },


                            "categories": [{
                                "category": chartData
                            }],
                            "dataset": [{
                                "data": chartData
                            }]


                        }

                    }

                    );

                    fusioncharts.render();

                },

                error: function (xhr, ErrorText, thrownError) {

                    //  alert("Error: No Data Found!");

                }

            });
            $.ajax({

                type: 'POST',

                url: "Admin_Dashboard.aspx/HospitalCoverage",

                contentType: "application/json; charset=utf-8",

                dataType: "json",
                data: '{objData:' + JSON.stringify(Data) + '}',

                success: function (data) {

                    var chartData = eval("(" + data.d + ')');
                    var fusioncharts = new FusionCharts({

                        "type": "msbar3d",
                        "renderAt": "chart-container3",
                        "dataFormat": "json",
                        "dataSource": {
                            "chart": {
                                "caption": "Coverage",
                                "subcaption": "",
                                //"xaxisname": "",
                                //"yaxisname": "",
                                "placeValuesInside": "0",
                                "showLegend": "1",
                                "palette": "5",
                                //Configure scrollbar
                                "formatNumber": "0",
                                "formatNumberScale": "0",
                                "useRoundEdges": "1",
                                //  "theme": "fint",
                                "paletteColors": "#9C6B98,#9D1309,#9DB68C,#9FB6CD,#A4DCD1,#A74CAB,#AADD00,#B8860B,#BC8F8F,#C48E48,#CC00FF,#CCFFCC,#CD7054,#D0FAEE,#E7C6A5,#EE6A50",
                                "animation": "1",
                                "labelDisplay": "rotate",
                                "clickURL": "P-detailsPopUp,width=500,height=400,toolbar=no, resizable=no-/Hospital_Coverage_Zoom.aspx?sf_code=" + Field + "&FMonth=" + Month + "&Fyear=" + Year + "&sf_name=" + SsfName + ""
                            },


                            "categories": [{
                                "category": chartData
                            }],
                            "dataset": [{
                                "data": chartData
                            }]


                        }

                    }

                    );

                    fusioncharts.render();

                },

                error: function (xhr, ErrorText, thrownError) {

                    //     $("#chart-container3").html(xhr.responseText);
                    //  alert("Error: No Data Found!");

                }

            });

            $.ajax({

                type: 'POST',

                url: "Admin_Dashboard.aspx/Visit_Days_Hospital",

                contentType: "application/json; charset=utf-8",

                dataType: "json",

                data: '{objData:' + JSON.stringify(Data) + '}',

                success: function (data) {

                    var chartData = eval("(" + data.d + ')');

                    var fusioncharts = new FusionCharts({

                        type: 'pyramid',

                        renderAt: 'chart-container5',
                        width: '350px',
                        height: '300px',

                        dataFormat: 'json',

                        dataSource: {

                            "chart": {
                                "theme": "fint",
                                "caption": "Visit Calls (Team)",

                                "borderAlpha": "20",
                                "is2D": "0",
                                "bgColor": "#ffffff",
                                "showValues": "1",
                                "numberPrefix": "",
                                "numberSuffix": "",
                                "plotTooltext": "$label $value",
                                "paletteColors": "#9C6B98,#9D1309,#9DB68C,#9FB6CD,#A4DCD1,#A74CAB,#AADD00,#B8860B,#BC8F8F,#C48E48,#CC00FF,#CCFFCC,#CD7054,#D0FAEE,#E7C6A5,#EE6A50",
                                "showPercentValues": "0",

                                "formatNumber": "0",
                                "formatNumberScale": "0",
                                "clickURL": "P-detailsPopUp,width=500,height=400,toolbar=no, resizable=no-Visit_Call_Zoom_Hospital.aspx?sf_code=" + Field + "&FMonth=" + Month + "&Fyear=" + Year + "&sf_name=" + SsfName + ""
                            },



                            "data": chartData

                        }

                    }

                    );

                    fusioncharts.render();

                },

                error: function (xhr, ErrorText, thrownError) {

                    // alert("Error: No Data Found!");

                }

            });
             
            var pData = [];


            pData[0] = $("#ddlFMonth").val();
            pData[1] = $("#ddlFYear").val();
            pData[2] = $("#ddlFieldForce").val();
            var SsfName = $('#<%=ddlFieldForce.ClientID%> :selected').text();
               //  pData[3] = today.getDate();

               var jsonData = JSON.stringify({ lst_Input_Mn_Yr: pData });
               var function_name = "getChartVal_Hospital";
               $.ajax({
                   type: "POST",
                   url: "Admin_Dashboard.aspx/" + function_name,
                   data: jsonData,
                   contentType: "application/json; charset=utf-8",
                   dataType: "json",
                   success: OnSuccess_,
                   error: OnErrorCall_
               });

               function OnSuccess_(response) {
                   var aData = response.d;
                   var arr = [];
                   var totdrs,Taghos, met, miss;

                   $.map(aData, function (item, index) {
                       totdrs = item.totdrs; Taghos = item.Taghos; met = item.Met; miss = item.Miss;


                   });
                   var myJsonString = JSON.stringify(arr);
                   var jsonArray = JSON.parse(JSON.stringify(arr));

                   //  meter(val);

                   $('#chart-container6').click(function () {
                       // window.open('Missed_Call_Zoom.aspx?sf_code=' + pData[2] + '&FMonth=' + pData[0] + '&Fyear=' + pData[1] + '&sf_name=' + SsfName + ','null', 'height=500, width=400,left=0,top=0, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no, menubar=no'');
                       showModalPopUp_Hospital(pData[2], pData[0], pData[1], SsfName);
                   });
                   chrtClock_Hospital(totdrs,Taghos, met, miss);
               }
               function OnErrorCall_(response) {
                   //  alert("Error: No Data Found!");
               }
               e.preventDefault();

           }
    </script>
    <script type="text/javascript">

        function OpenNewWindow_delay() {

            //   window.open("DoctorBirthday_View.aspx", "List", "scrollbars=true, resizable=yes,width=700,height=500");

            window.open('Delayed_Status_Multiple.aspx', null, 'height=800, width=600,left=0,top=0, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no, menubar=no');
            return false;
        }
       

    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <ucl:Menumas ID="menumas" runat="server" />
        <asp:Panel ID="pnlchart" runat="server" Style="vertical-align: top">
            <div class="roundbox boxshadow" style="height: 600px; border: solid 2px green; background: white">
                <div class="gridheaderleft">
                    <center>
                        <table>
                            <tr>
                                <td width="60%">
                                    <asp:Label ID="lblSF" runat="server" Text="FieldForce Name" SkinID="lblMand"></asp:Label>
                                    <asp:DropDownList ID="ddlFieldForce" runat="server" Width="250px" SkinID="ddlRequired">
                                    </asp:DropDownList>
                                    <asp:Label Text="Month" ID="lblChrtMnth" Font-Bold="true" runat="server" />
                                    <asp:DropDownList ID="ddlFMonth" runat="server" SkinID="ddlRequired" Width="70px">
                                        <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                                        <asp:ListItem Value="1" Text="Jan"></asp:ListItem>
                                        <asp:ListItem Value="2" Text="Feb"></asp:ListItem>
                                        <asp:ListItem Value="3" Text="Mar"></asp:ListItem>
                                        <asp:ListItem Value="4" Text="Apr"></asp:ListItem>
                                        <asp:ListItem Value="5" Text="May"></asp:ListItem>
                                        <asp:ListItem Value="6" Text="Jun"></asp:ListItem>
                                        <asp:ListItem Value="7" Text="Jul"></asp:ListItem>
                                        <asp:ListItem Value="8" Text="Aug"></asp:ListItem>
                                        <asp:ListItem Value="9" Text="Sep"></asp:ListItem>
                                        <asp:ListItem Value="10" Text="Oct"></asp:ListItem>
                                        <asp:ListItem Value="11" Text="Nov"></asp:ListItem>
                                        <asp:ListItem Value="12" Text="Dec"></asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:Label Text="Year" ID="lblyear" Font-Bold="true" runat="server" />
                                    <asp:DropDownList runat="server" CssClass="valign" ID="ddlFYear">
                                    </asp:DropDownList>
                                     <asp:Label Text="Mode" ID="Label1" Font-Bold="true" runat="server" />
                                    <asp:DropDownList  ID="ddlmode" runat="server" CssClass="valign">
                                        <asp:ListItem Value="1" Text="Doctor"></asp:ListItem>
                                        <asp:ListItem Value="2" Text="Hospital"></asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:Button Text="View" CssClass="btn-success" Height="25px" Style="vertical-align: middle;"
                                        ID="btnViewChart" runat="server" />
                                </td>
                                <td width="35%">
                                    <asp:Label Text="DASH BOARD" ForeColor="BlueViolet" CssClass="blink_me" ID="lblHeadTxt"
                                        Font-Size="16px" Font-Bold="true" Font-Italic="true" runat="server" />
                                </td>
                                <td width="10%" align="right">
                                    <asp:LinkButton ID="btn_shrtcut" CssClass="blink_me TextFont" Text="Show Shortcut Menus"
                                        Visible="false" Font-Bold="true" ForeColor="red" runat="server" OnClick="btn_shrtcut_Click" />
                                </td>
                            </tr>
                        </table>
                        <script type="text/javascript" src="https://code.highcharts.com/highcharts.js"></script>
                        <script type="text/javascript" src="https://code.highcharts.com/highcharts-more.js"></script>
                        <script type="text/javascript" src="https://code.highcharts.com/modules/solid-gauge.js"></script>
                        <div id="chrt" runat="server">
                            <div class="boxcontenttext" style="background: White;">
                                <div id="pnlPreviewSurveyData">
                                    <center>
                                        <table border="0" cellpadding="3" class="" cellspacing="3" style="border-style: none">
                                            <tr>
                                                <td>
                                                    <table>
                                                        <tr>
                                                            <td style="border: none;">
                                                                <asp:Panel ID="pnlAll" runat="server">
                                                                    <center>
                                                                        <div class='border-bottom' id='content'>
                                                                            <div class='border-bottom'>
                                                                                <%--   <asp:LinkButton ID="lnkDelayed" runat="server" Font-Size="14px" ForeColor="DeepPink" Font-Names="Verdana"
                                        Text="Detailed View" OnClientClick="return OpenNewWindow_delay();"></asp:LinkButton>                                                                          
                                                                                --%>
                                                                                <div class='chartCont border-right' id='chart-container'>
                                                                                </div>
                                                                                <div class='chartCont border-right' id='chart-container2'>
                                                                                </div>
                                                                                <div id="chart-container3" class="chartCont">
                                                                                </div>
                                                                            </div>
                                                                            <div class='border-bottom'>
                                                                                <div class='chartCont border-right' style="width: 350px;cursor: pointer;" id='chart-container6'>
                                                                                </div>
                                                                                <div class='chartCont border-right' id='chart-container4' style="vertical-align: top">
                                                                                </div>
                                                                                <div id="chart-container5" class="chartCont" style="vertical-align: top">
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </center>
                                                                </asp:Panel>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                        </table>
                                    </center>
                                </div>
                            </div>
                        </div>
                        <script type="text/javascript">
                            function chrtClock(totdrs, met, miss) {
                                function renderIcons() {

                                    // Move icon
                                    if (!this.series[0].icon) {
                                        this.series[0].icon = this.renderer.path(['M', -8, 0, 'L', 8, 0, 'M', 0, -8, 'L', 8, 0, 0, 8])
            .attr({
                'stroke': '#303030',
                'stroke-linecap': 'round',
                'stroke-linejoin': 'round',
                'stroke-width': 2,
                'zIndex': 10
            })
            .add(this.series[2].group);
                                    }
                                    this.series[0].icon.translate(
        this.chartWidth / 2 - 10,
        this.plotHeight / 2 - this.series[0].points[0].shapeArgs.innerR -
            (this.series[0].points[0].shapeArgs.r - this.series[0].points[0].shapeArgs.innerR) / 2
    );

                                    // Exercise icon
                                    if (!this.series[1].icon) {
                                        this.series[1].icon = this.renderer.path(
            ['M', -8, 0, 'L', 8, 0, 'M', 0, -8, 'L', 8, 0, 0, 8,
                'M', 8, -8, 'L', 16, 0, 8, 8]
            )
            .attr({
                'stroke': '#ffffff',
                'stroke-linecap': 'round',
                'stroke-linejoin': 'round',
                'stroke-width': 2,
                'zIndex': 10
            })
            .add(this.series[2].group);
                                    }
                                    this.series[1].icon.translate(
        this.chartWidth / 2 - 10,
        this.plotHeight / 2 - this.series[1].points[0].shapeArgs.innerR -
            (this.series[1].points[0].shapeArgs.r - this.series[1].points[0].shapeArgs.innerR) / 2
    );

                                    // Stand icon
                                    if (!this.series[2].icon) {
                                        this.series[2].icon = this.renderer.path(['M', 0, 8, 'L', 0, -8, 'M', -8, 0, 'L', 0, -8, 8, 0])
            .attr({
                'stroke': '#303030',
                'stroke-linecap': 'round',
                'stroke-linejoin': 'round',
                'stroke-width': 2,
                'zIndex': 10
            })
            .add(this.series[2].group);
                                    }

                                    this.series[2].icon.translate(
        this.chartWidth / 2 - 10,
        this.plotHeight / 2 - this.series[2].points[0].shapeArgs.innerR -
            (this.series[2].points[0].shapeArgs.r - this.series[2].points[0].shapeArgs.innerR) / 2
    );
                                }
                                Highcharts.chart('chart-container6', {
                    credits: {
                        enabled: false
                    },
                    chart: {
                        type: 'solidgauge',
                        height: '110%',
                        width: "300",
                        events: {
                            render: renderIcons
                        }
                    },
                    title: {
                        text: '',
                    },
                    tooltip: {
                        borderWidth: 0,
                        backgroundColor: 'none',
                        shadow: false,
                        style: {
                            fontSize: '14px'
                        },
                        pointFormat: '{series.name}<br><span style="font-size:0.8em; color: {point.color}; font-weight: bold">{point.y}</span>',
                        positioner: function (labelWidth) {
                            return {
                                x: (this.chart.chartWidth - labelWidth) / 2,
                                y: (this.chart.plotHeight / 2) + 15
                            };
                        }
                    },
                    pane: {
                        startAngle: 0,
                        endAngle: 360,
                        background: [{
                            outerRadius: '112%',
                            innerRadius: '88%',
                         //   backgroundColor: Highcharts.Color('#007bff').setOpacity(0.3).get(),
                            borderWidth: 0
                        },
                        {
                            outerRadius: '87%',
                            innerRadius: '63%',
                       //     backgroundColor: Highcharts.Color('#e0810d').setOpacity(0.3).get(),
                            borderWidth: 0
                        }, {
                            outerRadius: '62%',
                            innerRadius: '38%',
                         //   backgroundColor: Highcharts.Color('#49c47a').setOpacity(0.3).get(),
                            borderWidth: 0
                        }]
                    },
                    yAxis: {
                        min: 0,
                        max: 10000,
                        lineWidth: 0,
                        tickPositions: []
                    },
                    plotOptions: {
                        solidgauge: {
                            dataLabels: {
                                enabled: false
                            },
                            linecap: 'round',
                            stickyTracking: false,
                            rounded: true
                        }
                    },
                    legend: {
                        labelFormatter: function () {
                            return '<span style="text-weight:bold;color:' + this.userOptions.color + '">' + this.name + '</span>';
                        }
                    },
                    series: [{
                        name: 'Total Doctors',
                        borderColor: '#007bff',
                        color: '#007bff',
                        data: [{
                            color: '#007bff',
                            radius: '112%',
                            innerRadius: '88%',
                            y: totdrs
                        }],
                        showInLegend: true
                    }, {
                        name: 'Met',
                        borderColor: '#e0810d',
                        color: '#e0810d',
                        data: [{
                            color: '#e0810d',
                            radius: '87%',
                            innerRadius: '63%',
                            y: met
                        }],
                        showInLegend: true
                    }, {
                        name: 'Missed',
                        borderColor: '#49c47a',
                        color: '#49c47a',
                        data: [{
                            color: '#49c47a',
                            radius: '62%',
                            innerRadius: '38%',
                            y: miss
                        }],
                        showInLegend: true
                    }]
                });

//                                Highcharts.chart('chart-container6', {

//                                    credits: {
//                                        enabled: false
//                                    },
//                                    chart: {
//                                        type: 'solidgauge',
//                                        height: '90%',

//                                        events: {
//                                            render: renderIcons
//                                        }
//                                    },

//                                    title: {
//                                        text: 'Missed Call',
//                                        style: {
//                                            fontSize: '14px'
//                                        }
//                                    },

//                                    tooltip: {
//                                        borderWidth: 0,
//                                        backgroundColor: 'none',
//                                        shadow: false,
//                                        style: {
//                                            fontSize: '14px'
//                                        },
//                                        pointFormat: '{series.name}<br><span style="font-size:0.8em; color: {point.color}; font-weight: bold">{point.y}</span>',
//                                        positioner: function (labelWidth) {
//                                            return {
//                                                x: (this.chart.chartWidth - labelWidth) / 2,
//                                                y: (this.chart.plotHeight / 2) + 15
//                                            };
//                                        }
//                                    },

//                                    pane: {
//                                        startAngle: 0,
//                                        endAngle: 360,
//                                        background: [{
//                                            outerRadius: '112%',
//                                            innerRadius: '88%',
//                                            backgroundColor: Highcharts.Color('#9C6B98')
//                .setOpacity(0.3)
//                .get(),
//                                            borderWidth: 0
//                                        }, {
//                                            outerRadius: '87%',
//                                            innerRadius: '63%',
//                                            backgroundColor: Highcharts.Color('#9D1309')
//                .setOpacity(0.3)
//                .get(),
//                                            borderWidth: 0
//                                        }, {
//                                            outerRadius: '62%',
//                                            innerRadius: '38%',
//                                            backgroundColor: Highcharts.Color('#9DB68C')
//                .setOpacity(0.3)
//                .get(),
//                                            borderWidth: 0
//                                        }]
//                                    },

//                                    yAxis: {
//                                        min: 0,
//                                        max: 10000,
//                                        lineWidth: 0,
//                                        tickPositions: []
//                                    },

//                                    plotOptions: {
//                                        solidgauge: {
//                                            dataLabels: {
//                                                enabled: false
//                                            },
//                                            linecap: 'round',
//                                            stickyTracking: false,
//                                            rounded: true
//                                        }
//                                    },
//                                    legend: {
//                                        labelFormatter: function () {
//                                            return '<span style="text-weight:bold;color:' + this.userOptions.color + '">' + this.name + '</span>';
//                                        },
//                                        symbolWidth: 0
//                                    },
//                                    series: [{
////                                        cursor: 'pointer',
////                                        point: {
////                                            events: {
////                                                click: function () {

////                                                }
////                                            }
////                                        },
//                                        name: 'Tot Drs',
//                                        borderColor: '#9C6B98',
//                                        color: '#9C6B98',
//                                        data: [{
//                                            color: '#9C6B98',
//                                            radius: '112%',
//                                            innerRadius: '88%',
//                                            y: totdrs
//                                        }],
//                                        showInLegend: true
//                                    }, {
//                                        name: 'Met',
//                                        borderColor: '#9D1309',
//                                        color: '#9D1309',
//                                        data: [{
//                                            color: '#9D1309',
//                                            radius: '87%',
//                                            innerRadius: '63%',
//                                            y: met
//                                        }],
//                                        showInLegend: true
//                                    }, {
//                                        name: 'Missed',
//                                        borderColor: '#9DB68C',
//                                        color: '#9DB68C',
//                                        data: [{
//                                            color: '#9DB68C',
//                                            radius: '62%',
//                                            innerRadius: '38%',
//                                            y: miss
//                                        }],
//                                        showInLegend: true
//                                    }]
//                                });

                            }
                        </script>
                             <script type="text/javascript">
                                   function chrtClock_Hospital(totdrs, Taghos, met, miss) {
                                  Highcharts.chart('chart-container6', {
                                      credits: { enabled: false },
                                      chart: {
                                          type: 'solidgauge',
                                          height: '100%',
                                          width: 350,
                                      },
                                      title: { text: '' },
                                      tooltip: {
                                          borderWidth: 0,
                                          backgroundColor: 'none',
                                          shadow: false,
                                          style: { fontSize: '14px' },
                                          pointFormat: '{series.name}<br><span style="font-size:0.8em; color: {point.color}; font-weight: bold">{point.y}</span>',
                                          positioner: function (labelWidth) {
                                              return {
                                                  x: (this.chart.chartWidth - labelWidth) / 2,
                                                  y: (this.chart.plotHeight / 2) + 15
                                              };
                                          }
                                      },
                                      pane: {
                                          startAngle: 0,
                                          endAngle: 360,
                                          background: [
                                              { outerRadius: '137%', innerRadius: '112%', borderWidth: 0 }, // Total Hospitals
                                              { outerRadius: '111%', innerRadius: '88%', borderWidth: 0 },  // Tagged Hospitals
                                              { outerRadius: '87%', innerRadius: '63%', borderWidth: 0 },   // Covered
                                              { outerRadius: '62%', innerRadius: '38%', borderWidth: 0 }    // Missed
                                          ]
                                      },
                                      yAxis: {
                                          min: 0,
                                          max: 10000,
                                          lineWidth: 0,
                                          tickPositions: []
                                      },
                                      plotOptions: {
                                          solidgauge: {
                                              dataLabels: { enabled: false },
                                              linecap: 'round',
                                              stickyTracking: false,
                                              rounded: true
                                          }
                                      },
                                      legend: {
                                          layout: 'vertical',
                                          align: 'right',
                                          verticalAlign: 'middle',
                                          itemMarginBottom: 10,
                                          itemStyle: {
                                              fontWeight: 'normal',
                                              fontSize: '13px',
                                              color: '#333'
                                          },
                                          labelFormatter: function () {
                                              return '<span style="color:' + this.userOptions.color + '">' + this.name + '</span>';
                                          }
                                      },
                                      series: [
                                          {
                                              name: 'Total Hospitals',
                                              borderColor: '#007bff',
                                              color: '#007bff',
                                              data: [{
                                                  color: '#007bff',
                                                  radius: '137%',
                                                  innerRadius: '112%',
                                                  y: totdrs
                                              }],
                                              showInLegend: true
                                          },
                                          {
                                              name: 'Tagged Hospitals',
                                              borderColor: '#ff33dd',
                                              color: '#ff33dd',
                                              data: [{
                                                  color: '#ff33dd',
                                                  radius: '111%',
                                                  innerRadius: '88%',
                                                  y: Taghos
                                              }],
                                              showInLegend: true
                                          },
                                          {
                                              name: 'Covered',
                                              borderColor: '#e0810d',
                                              color: '#e0810d',
                                              data: [{
                                                  color: '#e0810d',
                                                  radius: '87%',
                                                  innerRadius: '63%',
                                                  y: met
                                              }],
                                              showInLegend: true
                                          },
                                          {
                                              name: 'Missed',
                                              borderColor: '#49c47a',
                                              color: '#49c47a',
                                              data: [{
                                                  color: '#49c47a',
                                                  radius: '62%',
                                                  innerRadius: '38%',
                                                  y: miss
                                              }],
                                              showInLegend: true
                                          }
                                      ]
                                  });
                              }
                              //function chrtClock_Hospital(totdrs, met, miss) {
                              //    function renderIcons() {

                              //        // Move icon
                              //        if (!this.series[0].icon) {
                              //            this.series[0].icon = this.renderer.path(['M', -8, 0, 'L', 8, 0, 'M', 0, -8, 'L', 8, 0, 0, 8])
                              //                .attr({
                              //                    'stroke': '#303030',
                              //                    'stroke-linecap': 'round',
                              //                    'stroke-linejoin': 'round',
                              //                    'stroke-width': 2,
                              //                    'zIndex': 10
                              //                })
                              //                .add(this.series[2].group);
                              //        }
                              //        this.series[0].icon.translate(
                              //            this.chartWidth / 2 - 10,
                              //            this.plotHeight / 2 - this.series[0].points[0].shapeArgs.innerR -
                              //            (this.series[0].points[0].shapeArgs.r - this.series[0].points[0].shapeArgs.innerR) / 2
                              //        );

                              //        // Exercise icon
                              //        if (!this.series[1].icon) {
                              //            this.series[1].icon = this.renderer.path(
                              //                ['M', -8, 0, 'L', 8, 0, 'M', 0, -8, 'L', 8, 0, 0, 8,
                              //                    'M', 8, -8, 'L', 16, 0, 8, 8]
                              //            )
                              //                .attr({
                              //                    'stroke': '#ffffff',
                              //                    'stroke-linecap': 'round',
                              //                    'stroke-linejoin': 'round',
                              //                    'stroke-width': 2,
                              //                    'zIndex': 10
                              //                })
                              //                .add(this.series[2].group);
                              //        }
                              //        this.series[1].icon.translate(
                              //            this.chartWidth / 2 - 10,
                              //            this.plotHeight / 2 - this.series[1].points[0].shapeArgs.innerR -
                              //            (this.series[1].points[0].shapeArgs.r - this.series[1].points[0].shapeArgs.innerR) / 2
                              //        );

                              //        // Stand icon
                              //        if (!this.series[2].icon) {
                              //            this.series[2].icon = this.renderer.path(['M', 0, 8, 'L', 0, -8, 'M', -8, 0, 'L', 0, -8, 8, 0])
                              //                .attr({
                              //                    'stroke': '#303030',
                              //                    'stroke-linecap': 'round',
                              //                    'stroke-linejoin': 'round',
                              //                    'stroke-width': 2,
                              //                    'zIndex': 10
                              //                })
                              //                .add(this.series[2].group);
                              //        }

                              //        this.series[2].icon.translate(
                              //            this.chartWidth / 2 - 10,
                              //            this.plotHeight / 2 - this.series[2].points[0].shapeArgs.innerR -
                              //            (this.series[2].points[0].shapeArgs.r - this.series[2].points[0].shapeArgs.innerR) / 2
                              //        );
                              //    }
                              //    Highcharts.chart('chart-container6', {
                              //        credits: {
                              //            enabled: false
                              //        },
                              //        chart: {
                              //            type: 'solidgauge',
                              //            height: '110%',
                              //            width: "300",
                              //            events: {
                              //                render: renderIcons
                              //            }
                              //        },
                              //        title: {
                              //            text: '',
                              //        },
                              //        tooltip: {
                              //            borderWidth: 0,
                              //            backgroundColor: 'none',
                              //            shadow: false,
                              //            style: {
                              //                fontSize: '14px'
                              //            },
                              //            pointFormat: '{series.name}<br><span style="font-size:0.8em; color: {point.color}; font-weight: bold">{point.y}</span>',
                              //            positioner: function (labelWidth) {
                              //                return {
                              //                    x: (this.chart.chartWidth - labelWidth) / 2,
                              //                    y: (this.chart.plotHeight / 2) + 15
                              //                };
                              //            }
                              //        },
                              //        pane: {
                              //            startAngle: 0,
                              //            endAngle: 360,
                              //            background: [{
                              //                outerRadius: '112%',
                              //                innerRadius: '88%',
                              //                //   backgroundColor: Highcharts.Color('#007bff').setOpacity(0.3).get(),
                              //                borderWidth: 0
                              //            },
                              //            {
                              //                outerRadius: '87%',
                              //                innerRadius: '63%',
                              //                //     backgroundColor: Highcharts.Color('#e0810d').setOpacity(0.3).get(),
                              //                borderWidth: 0
                              //            }, {
                              //                outerRadius: '62%',
                              //                innerRadius: '38%',
                              //                //   backgroundColor: Highcharts.Color('#49c47a').setOpacity(0.3).get(),
                              //                borderWidth: 0
                              //            }]
                              //        },
                              //        yAxis: {
                              //            min: 0,
                              //            max: 10000,
                              //            lineWidth: 0,
                              //            tickPositions: []
                              //        },
                              //        plotOptions: {
                              //            solidgauge: {
                              //                dataLabels: {
                              //                    enabled: false
                              //                },
                              //                linecap: 'round',
                              //                stickyTracking: false,
                              //                rounded: true
                              //            }
                              //        },
                              //        legend: {
                              //            labelFormatter: function () {
                              //                return '<span style="text-weight:bold;color:' + this.userOptions.color + '">' + this.name + '</span>';
                              //            }
                              //        },
                              //        series: [{
                              //            name: 'Total Hospitals',
                              //            borderColor: '#007bff',
                              //            color: '#007bff',
                              //            data: [{
                              //                color: '#007bff',
                              //                radius: '112%',
                              //                innerRadius: '88%',
                              //                y: totdrs
                              //            }],
                              //            showInLegend: true
                              //        }, {
                              //            name: 'Covered',
                              //            borderColor: '#e0810d',
                              //            color: '#e0810d',
                              //            data: [{
                              //                color: '#e0810d',
                              //                radius: '87%',
                              //                innerRadius: '63%',
                              //                y: met
                              //            }],
                              //            showInLegend: true
                              //        }, {
                              //            name: 'Missed',
                              //            borderColor: '#49c47a',
                              //            color: '#49c47a',
                              //            data: [{
                              //                color: '#49c47a',
                              //                radius: '62%',
                              //                innerRadius: '38%',
                              //                y: miss
                              //            }],
                              //            showInLegend: true
                              //        }]
                              //    });
                                   

                              //}
                        </script>
                    </center>
                </div>
            </div>
        </asp:Panel>
    </div>
    </form>
</body>
</html>
