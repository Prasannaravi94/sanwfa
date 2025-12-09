<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptFieldForceTracking.aspx.cs"
    Inherits="MIS_Reports_rptFieldForceTracking" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="../css/bootstrap-3.3.2.min.css" rel="stylesheet" />
    <link href="../css/style.css" rel="stylesheet" />
    <style type="text/css">
        #lodimg
        {
            position: fixed;
            top: 0;
            left: 0;
            background-color: black;
            z-index: 99;
            opacity: 0.8;
            filter: alpha(opacity=80);
            -moz-opacity: 0.8;
            min-height: 30%;
            width: 30%;
        }
        td {
            padding:5px;
        }
    </style>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/moment.js/2.11.1/moment.min.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            var bDat = [];
            var sfDate = [];
            var sNum = 1;
            function loaddata() {

                if (sfDate.length > 0 ) {
                    var employeeTable = $('#FieldForce tbody');
                    $(sfDate).each(function (index, emp) {
                        var addrs = '';
                        var geocodingAPI = "https://maps.googleapis.com/maps/api/geocode/json?latlng=" + emp.Lat + "," + emp.Long + "&key=AIzaSyCyMzzgResJNYCYcShy46DlG26ZmQRvbGI";
						emp["addrs"] = '';
                        $.getJSON(geocodingAPI, function (json) {
                            if (json.status == "OK") {
                                var result = json.results[0];
                                emp["addrs"] = result.formatted_address;
                                $x = $(".place");
                                $($x[index]).text(result.formatted_address);
                            }
                            else {
                                $x = $(".place");
                                $($x[index]).text(json.status);

                            }
                        });
                        employeeTable.append('<tr><td>' + emp.ROWNUMBER + '</td><td>' + emp.DtTm + '</td><td>' + emp.Lat + '</td><td>' + emp.Long + '</td><td>' + emp.Battery + '</td><td class="place">' + '' + '</td>   </tr>');
                    });
                }
            }

            var sfCode = $('#<%=ddlFieldForce.ClientID%>').val();
            var FDt = $('#<%=ddlFDate.ClientID%>').val();
            var TDt = $('#<%=ddlTDate.ClientID%>').val();
            var left = (window.innerWidth / 4);
            var top = (window.innerHeight / 4);
            
			$('#lodimg').css({ 'display': '', top: top, left: left });
            $.ajax({
                contentType: "application/json; charset=utf-8",
                async: false,
                url: 'rptFieldForceTracking.aspx/GetEmployees',
                type: "POST",
                dataType: "json",
                data: "{'SF_Code':'" + sfCode + "', 'FDate':'" + FDt + "', 'TDate':'" + TDt + "'}",
                success: function (data) {
                    sfDate = data.d;
                    if (sfDate.length > 0) {
                        loaddata();
                        $('#lodimg').css({ 'display': 'none' });
                    }
                    else {
                        $('#FieldForce tbody ').append('<tr><td colspan="6" style="color:red">No Records Not Found..!</td></tr>');
                        $('#lodimg').css({ 'display': 'none' });
                    }
                },
                error: function (err) {
                    $('#lodimg').css({ 'display': 'none' });
                    console.log(err);
                }
            });
            $(document).on('click', "#btnExcel", function (e) {
                var a = document.createElement('a');       

				var fileName = 'Test file.xls';
				var blob = new Blob([$('div[id$=content]').html()], {
					type: "application/csv;charset=utf-8;"
				});
				document.body.appendChild(a);
				a.href = URL.createObjectURL(blob);
				a.download = 'FieldForcetracking_.xls';
				a.click();
				e.preventDefault();
            });
        });
    </script>
     <%--<style type="text/css">
        .goog-te-banner-frame, .skiptranslate {
            display: none;
        }

        .goog-te-gadget {
            display: block !important;
            color: white !important;
        }

        .goog-logo-link {
            display: none;
        }

        .goog-te-combo {
            color: black !important;
        }
    </style>


    <script type="text/javascript" src="/JsFiles/jquery.cookie.js"></script>
    <script type="text/javascript">
        // For Translate Franch
        getData = function (key) {
            var temp = window.localStorage.getItem(key);
            var ugData = (temp != null && temp.length > 0) ? JSON.parse(temp) : null;
            return ugData;
        }
        function TranslatePG() {
            trnlat = JSON.parse(getData("Language")) || [];
            lngid = window.localStorage.getItem("tLang") || "";
            if (lngid != "") {
                for (qi = 0; qi < trnlat.length; qi++) {
                    $(":contains('" + trnlat[qi]["en_ln"] + "')").contents().each(function () { if (this.nodeType === 3) { this.nodeValue = this.nodeValue.replace(trnlat[qi]["en_ln"], trnlat[qi][lngid]); } });
                    $("input[type=submit]").each(function () { if (this.nodeName === 'INPUT') { this.value = this.value.replace(trnlat[qi]["en_ln"], trnlat[qi][lngid]); } });
                    $("tspan").each(function () { this.textContent = this.textContent.replace(trnlat[qi]["en_ln"], trnlat[qi][lngid]); });
                }
                new google.translate.TranslateElement({
                    pageLanguage: 'en',
                    includedLanguages: 'en,fr',
                    layout: google.translate.TranslateElement.FloatPosition.TOP_LEFT,
                    autoDisplay: false
                }, 'google_translate_element');
                setTimeout(function () { TranslatePG(); }, 2000);
            }
        }

        function googleTranslateElementInit() {
            setTimeout(function () { TranslatePG(); }, 500);
            //new google.translate.TranslateElement({
            //    pageLanguage: 'en',
            //    includedLanguages: 'en,fr',
            //    layout: google.translate.TranslateElement.FloatPosition.TOP_LEFT,
            //    autoDisplay: false
            //}, 'google_translate_element');
        }
    </script>
    <script type="text/javascript" src="//translate.google.com/translate_a/element.js?cb=googleTranslateElementInit"></script>--%>
    <style>
    .goog-te-banner-frame, .skiptranslate {
        display: none !important;
    }

    .goog-te-gadget {
        display: block !important;
        color: white !important;
    }

    .goog-logo-link {
        display: none;
    }

    .goog-te-combo {
        color: black !important;
    }
</style>
<script type="text/javascript">
    // For Translate Franch
    getData = function (key) {
        var temp = window.localStorage.getItem(key);
        var ugData = (temp != null && temp.length > 0) ? JSON.parse(temp) : null;
        return ugData;
    }
    function TranslatePG() {
        trnlat = JSON.parse(getData("Language")) || [];
        lngid = window.localStorage.getItem("tLang") || "";
        if (lngid != "") {
            trCtrls = window.localStorage.getItem("Ctrls") || ""; Ctls = trCtrls.split(',');
            for (infx = 0; infx < Ctls.length; infx++) { $(Ctls[infx]).each(function () { $s = ($(this).val()) ? $(this).val() : $(this).html().replace(/[&]nbsp;/g,''); $d = trnlat.filter(function (a) { return a["en_ln"].toLowerCase().trim() == $s.toLowerCase().trim() }); $trl = $(this).attr('tr'); if ($d.length > 0 && $trl != 'fr') { if ($(this).val()) $(this).val($d[0][lngid]); else $(this).html($d[0][lngid]); $(this).addClass('notranslate'); $(this).attr('tr', 'fr') } }); }
            new google.translate.TranslateElement({
                pageLanguage: 'en',
                includedLanguages: 'en,fr',
                layout: google.translate.TranslateElement.FloatPosition.TOP_LEFT,
                autoDisplay: false
            }, 'google_translate_element');

            // if any webservice screen then use this 
            setTimeout(function () { TranslatePG(); }, 2000);
        }
    }

    function googleTranslateElementInit() {
        setTimeout(function () { TranslatePG(); }, 500);
        
        //new google.translate.TranslateElement({
        //    pageLanguage: 'en',
        //    includedLanguages: 'en,fr',
        //    layout: google.translate.TranslateElement.FloatPosition.TOP_LEFT,
        //    autoDisplay: false
        //}, 'google_translate_element');
    }
</script>
<script type="text/javascript" src="//translate.google.com/translate_a/element.js?cb=googleTranslateElementInit"></script>

</head>
<body>
    <form id="form1" runat="server">
    <asp:HiddenField ID="ddlFieldForce" runat="server" />
    <asp:HiddenField ID="ddlFDate" runat="server" />
    <asp:HiddenField ID="ddlTDate" runat="server" />
    <asp:HiddenField ID="SubDivCode" runat="server" />
    <div class="container" style="width: 90%">
        <div class="row">
            <div class="col-md-12" style="text-align: right">
                <a name="btnExcel" id="btnPrint" type="button" style="padding: 0px 20px; display: none"
                    href="#" class="btn btnPrint"></a><a name="btnExcel" id="btnPdf" type="button" style="padding: 0px 20px;
                        display: none" href="#" class="btn btnPdf"></a><a name="btnExcel" id="btnExcel" type="button"
                            style="padding: 0px 20px;" href="#" class="btn btnExcel"></a><a name="btnClose" id="btnClose"
                                type="button" style="padding: 0px 20px;" href="javascript:window.open('','_self').close();"
                                class="btn btnClose"></a>
            </div>
            <div id="content" style="width: 100%; margin: auto;">
                <div class="col-md-12">
                    <asp:Label ID="Label1" runat="server" Text="Field Force Tracking" Style="font-weight: bold;
                        font-size: x-large;"></asp:Label>
                    <br />
                    <asp:Label ID="Label2" runat="server" Text="" Style="font-weight: bold; font-size: medium"></asp:Label>
                </div><small><small><br /></small></small>
                <table id="FieldForce" class="newStly" border="1" style="border-collapse:collapse;width:98%">
                    <thead>
                        <tr>
                            <th>
                                SlNo.
                            </th>
                            <th>
                                Date
                            </th>
                            <th>
                                Lat
                            </th>
                            <th>
                                Long
                            </th>
                            <th>
                                Battery Status %
                            </th>
                            <th>
                                Place
                            </th>
                        </tr>
                    </thead>
                    <tbody>
                    </tbody>
                </table>
                <br />
                <br />
                <br />
            </div>
        </div>
    </div>
    <img id="lodimg" src="../Images/loadingN.gif" style="display: none" alt="" />
    </form>
</body>
</html>
