<%@ Page Language="C#" AutoEventWireup="true" CodeFile="location_distance.aspx.cs" Inherits="location_distance" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Distance travel view</title>
    <style>
        #ddlff {
            width: 300px;
            height: 27px;
            padding: 4px;
            margin-left: 10px;
        }
        /* Style only the bike marker */
        .bike-marker {
            transform-origin: center; /* Ensures the icon rotates around its center */
            transition: transform 0.3s ease-in-out; /* Smooth rotation transition */
        }

        .names {
            margin-left: 10px;
            color: antiquewhite;
        }

        input {
            margin-left: 10px;
            /* margin: 3px; */
            padding: 5px;
        }

        .smdiv {
            position: relative;
            min-height: 1px;
            padding-right: 0px;
            padding-left: 0px;
        }

        table, th, td {
            border: 1px solid #d5d5d5;
            border-collapse: collapse;
        }

        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% {
                transform: translateY(0);
            }

            40% {
                transform: translateY(-20px);
            }

            60% {
                transform: translateY(-10px);
            }
        }

        .bounce {
            animation: bounce 1s;
        }

        #map, #detab {
            height: 92vh; /* 100% of the viewport height */
            /* width: 100vw;*/ /* 100% of the viewport width */
        }

        #detab {
            height: 92vh; /* 100% of the viewport height */
            /* width: 100vw;*/ /* 100% of the viewport width */
            overflow: scroll;
        }

        html, body {
            height: 100vh;
            margin: 0;
            width: 100vw;
        }
        .gm-style .gm-style-iw-tc {
            left:-14px;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div id="container">
            <div id="rippon" style="width: 100%; height: 35px; background-color: #06336d;">
                <button type="button" onclick="backtourl()" title="HOME">
                    <img src="../css/mappartss1/home-button.svg" style="width: 25px" /></button>
                <label class="names">Fieldforce Name : </label>
                <select id="ddlff" class="chosen-select"></select>


                <label class="names">Date : </label>
                <input type="date" id="seldate" style="border-radius: 10px;" />
                <input style="float: right; width: 100px;" type="text" id="totkm" readonly />
                <label style="float: right; margin-top: 6px;" class="names">Total Travelled Km:</label>
                <%--<div style="background-color: white; border: 2px solid red; border-radius: 50%; width: 22px; height: 24px; display: flex; justify-content: center; align-items: center; font-weight: bold; color: red;"><label style="font-size:12px;">1</label></div>--%>
            </div>
            <div class="row">
                <div class="col-sm-9" style="padding-right: 0px; padding-left: 0px;">
                    <div id="map"></div>
                </div>
                <div class="col-sm-3" style="padding-right: 0px; padding-left: 0px;">
                    <div id="detab">
                        <div style="background-color: antiquewhite; height: 45px; text-align: center;">
                            <label style="color: #000000; margin-top: 10px; font-size: larger;">Visit Details</label>
                        </div>
                        <div id="visitdets" style="background-color: azure; overflow: scroll">
                        </div>
                    </div>
                </div>
            </div>

        </div>
        <%--<link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
        <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>--%>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/mapbox-polyline/1.2.1/polyline.js"></script>
        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <%--<link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />--%>
        <link href="css/select2_new.css" rel="stylesheet" />
        <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.10.2/jquery.min.js"></script>
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
        <script src="https://maps.googleapis.com/maps/api/js?sensor=false&key=AIzaSyAER5hPywUW-5DRlyKJZEfsqgZlaqytxoU&libraries=geometry"></script>
        <!-- Chosen CSS -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/chosen/1.8.7/chosen.min.css">

        <!-- jQuery (Ensure jQuery is loaded first) -->
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

        <!-- Chosen JS -->
        <script src="https://cdnjs.cloudflare.com/ajax/libs/chosen/1.8.7/chosen.jquery.min.js"></script>

    </form>

    <script type="text/javascript"> 
        var fieldforce = [], mapdata = [], markers = [], nummarkers = [], bikeMarkers = []; var polylines = '', start = '', end = '';
        var prvMarkers = [];
        var NavMarkers = []; var gmarkers = [];
        var lastOpenedInfoWindow;
        var lastAnimMark; var locstatmark = [];
        var infoWins = [];
        var infoWindow;

        //var map = L.map('map').setView([13.0843, 80.2705], 10);

        //L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
        //    attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
        //}).addTo(map);
        var map;

        // google.maps.event.addDomListener(window, 'load', initMap);
        function initMap() {
            let clat = 13.0575;
            let clng = 80.2822;

            var mapOptions = {
                mapTypeId: 'roadmap', zoom: 5, center: { lat: clat, lng: clng }
            };
            map = new google.maps.Map(document.getElementById("map"), mapOptions);
            $("#modal").css('display', 'block');
        }

        initMap();

        $(document).ready(function () {
            initMap();
            loadsf();

        });
        function backtourl() {
            var Divcode = '<%=Session["div_code"]%>';
            if (Divcode == '') {
                window.location.href = '../index.aspx';
            } else {
                window.location.href = '../BasicMaster.aspx';
            }
        }
        $("#ddlff").on("change", function () {
            var sfco = $('#ddlff').val();
            var date = $('#seldate').val();
            clearMarkers();
            $('#totkm').val('');
            //clearMap();
            clearLocations();
            if (date != '') { getdeta(sfco, date) }

        });
        $("#seldate").on("change", function () {
            var sfco = $('#ddlff').val();
            var date = $('#seldate').val();
            clearMarkers();
            $('#totkm').val('');
            //clearMap();
            clearLocations();
            getdeta(sfco, date)
        });
        function clearMap() {
            if (polylines != '') {
                polylines.remove();
                start.remove();
                end.remove();
            }
        }

        function getdeta(sfco, date) {

            var Divcode = '<%=Session["div_code"]%>';
            if (Divcode == '') {
                window.location.href = '../index.aspx';
            }
            $.ajax({
                type: "POST",
                url: "location_distance.aspx/getdeta",
                async: false,
                data: "{'divcode':'" + Divcode + "','sfcode':'" + sfco + "','date':'" + date + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (data) {
                    mapdata = JSON.parse(data.d) || [];
                    if (mapdata.length > 0) {
                        appmark(mapdata);
                        markdeta(mapdata);
                        var linedat = mapdata[0].Response_Data;
                        var linedatParsed = JSON.parse(linedat);
                        var geory = linedatParsed.routes[0].geometry;
                        var totkms = linedatParsed.routes[0].distance;
                        var betwenkm = linedatParsed.routes[0].legs;
                        var km = parseFloat((mapdata[0].Total_Distance) / 1000).toFixed(2);
                        $('#totkm').val(km);
                        load(geory);
                    }
                },
                error: function (response) { }
            });
        }



        function markdeta(mapdata) {
            str = '';
            for (var i = 0; i < mapdata.length; i++) {
                var imgsrc = '', type = ''; var trackn = '';var dname = '';var addre ='';
                if (mapdata[i].Track_type == 'DR-IN') {type = 'Dr.Name';imgsrc = '../css/mappartss1/Doctor.svg';}
                else if (mapdata[i].Track_type == 'D') {type = 'Dr.Name';imgsrc = '../css/mappartss1/Doctor.svg';}
                else if (mapdata[i].Track_type == 'DR-OUT') { type = 'Dr.Name'; imgsrc = '../css/mappartss1/Docout.svg';}
                else if (mapdata[i].Track_type == 'CH-IN') {type = 'Ch.Name';imgsrc = '../css/mappartss1/Chemist.svg';}
                else if (mapdata[i].Track_type == 'C') {type = 'Ch.Name';imgsrc = '../css/mappartss1/Chemist.svg';}
                else if (mapdata[i].Track_type == 'CH-OUT') { type = 'Ch.Name'; imgsrc = '../css/mappartss1/Chemout.svg';}
                else if (mapdata[i].Track_type == 'S') {type = 'St.Name';imgsrc = '../css/mappartss1/Stockiest.svg';}
                else if (mapdata[i].Track_type == 'UN-IN') {type = 'Dr.Name';imgsrc = '../css/mappartss1/Unlisteddoctor.svg';}
                else if (mapdata[i].Track_type == 'U') {type = 'Dr.Name';imgsrc = '../css/mappartss1/Unlisteddoctor.svg';}
                else if (mapdata[i].Track_type == 'UN-OUT') { type = 'Dr.Name'; imgsrc = '../css/mappartss1/Unlistout.svg';}
                else if (mapdata[i].Track_type == 'CI-IN') {type = 'CIP.Name';imgsrc = '../css/mappartss1/CIP.svg';}
                else if (mapdata[i].Track_type == 'CI') {type = 'CIP.Name';imgsrc = '../css/mappartss1/CIP.svg';}
                else if (mapdata[i].Track_type == 'CI-OUT') { type = 'CIP.Name'; imgsrc = '../css/mappartss1/CIPout.svg';}
                else if (mapdata[i].Track_type == 'H') {type = 'Hosp.Name';imgsrc = '../css/mappartss1/hospital.svg';}
                else if (mapdata[i].Track_type == 'L') { type = 'Manual Punch'; imgsrc = '../css/mappartss1/pin1.png';}
                else if (mapdata[i].Track_type == 'DP') { type = 'Dayplan'; imgsrc = '../css/mappartss1/noteDp.svg';}
                if (type != '' && imgsrc != '') {
                     trackn = getTrackTypeName(mapdata[i].Track_type);
                     dname = mapdata[i].Dcrcall_name != null ? mapdata[i].Dcrcall_name : trackn;
                     addre = mapdata[i].Addr != '' ? mapdata[i].Addr : 'NA';
                    if (mapdata[i].Track_type == 'DR-OUT' || mapdata[i].Track_type == 'CH-OUT' || mapdata[i].Track_type == 'UN-OUT' || mapdata[i].Track_type == 'CI-OUT' || mapdata[i].Track_type == 'DP' || mapdata[i].Track_type == 'L') {
                        str += "<div class='card' style='padding:4px;margin: 7px;BACKGROUND: #c1c1c1;' onclick='openRetWin(" + i + ")'>" +
                            "<table style='width:100%;'><tr><td rowspan='2'; style='padding:4px;width: 57px;'><img src='" + imgsrc + "' /></td><td style='padding:4px;'><label>" + trackn + "</label></td></tr>" +
                            "<tr><td style='padding:4px;'><label>Time :</label><label>" + mapdata[i].DtTm + "</label></td></tr></table></div>";
                    }
                    else {                   
                    str += "<div class='card' style='padding:4px;margin: 7px;BACKGROUND: cornsilk;' onclick='openRetWin(" + i + ")'>" +
                        "<table style='width:100%;'><tr><td rowspan='3'; style='padding:4px;width: 57px;'><img src='" + imgsrc + "' /></td><td style='padding:4px;'><label>" + type + "</label></td><td style='padding:4px;'><label>" + mapdata[i].Dcrcall_name + "</label></td></tr>" +
                        "<tr><td style='padding:4px;'><label>Time</label></td><td style='padding:4px;'><label>" + mapdata[i].DtTm + "</label></td></tr><tr><td style='padding:4px;'><label>Address</label></td><td style='padding:4px;'><label>" + addre + "</label></td></tr></table ></div>";
                    }
                }

            }
            $('#visitdets').html(str);

        }
        //function opendocwin(index) {
        //    markers[index].openPopup();
        //    var markerElement = markers[index]._icon;
        //    markerElement.classList.add('bounce');
        //    setTimeout(function () {
        //        markerElement.classList.remove('bounce');
        //    }, 500);
        //}


        function appmark(mapdata) {
            var markerBounds = [];
            let late = 0; let longi = 0;
            mapdata.forEach(function (data, index) {
                // Validate latitude and longitude
                if (isNaN(data.Lat) || isNaN(data.lon)) {
                    console.error('Invalid coordinates', data.Lat, data.lon);
                    return; // Skip this entry
                }
                var strhtml = '';

                var markerNumber = index + 1;

                var labelIcon = {
                    content: `<div style="background-color: white; border: 2px solid red; border-radius: 50%; width: 22px; height: 24px; display: flex; justify-content: center; align-items: center; font-weight: bold; color: red;">
                              <label style="font-size: 12px;">${markerNumber}</label></div>`,
                    size: new google.maps.Size(60, 60),
                    anchor: new google.maps.Point(0, 0)
                };
                if (late == data.Lat && longi == data.lon) {
                    late = parseFloat(data.Lat);
                    longi = parseFloat(data.lon) + 0.00001;
                } else {
                    late = parseFloat(data.Lat); longi = parseFloat(data.lon);
                }
                 

                var nummark = new google.maps.Marker({
                    position: { lat: late, lng: longi },  // Set position
                    map: map,
                    label: {
                        text: markerNumber.toString(),  
                        color: "red", 
                        fontSize: "12px", 
                        fontWeight: "bold",
                        fontFamily: "Arial", 
                    },
                    icon: {
                        path: google.maps.SymbolPath.CIRCLE, 
                        fillColor: "white",  
                        fillOpacity: 1, 
                        strokeColor: "red", 
                        strokeWeight: 2, 
                        scale: 12, 
                        size: new google.maps.Size(24, 24), 
                        anchor: new google.maps.Point(0, 4),  
                    },
                    labelOrigin: new google.maps.Point(0, 4),  
                });



                var markerIcon;
                
                switch (data.Track_type) {
                    case "DR-IN":markerIcon = doctorIcon;break;
                    case "DR-OUT":markerIcon = docoutIcon;break;
                    case "D":markerIcon = doctorIcon;break;
                    case "CH-IN":markerIcon = chemistIcon;break;
                    case "CH-OUT":markerIcon = ChemoutIcon;break;
                    case "C":markerIcon = chemistIcon;break;
                    case "UN-IN": markerIcon = uldocIcon; break;
                    case "UN-OUT":markerIcon = UnlistoutIcon;break;
                    case "U":markerIcon = uldocIcon;break;
                    case "S":markerIcon = stockiIcon;break;
                    case "CI-IN":markerIcon = CIPIcon;break;
                    case "CI-OUT":markerIcon = CIPoutIcon;break;
                    case "CI":markerIcon = CIPIcon;break;
                    case "C-IN":markerIcon = CINIcon;break;
                    case "C-OUT":markerIcon = COUTIcon;break;
                    case "DP":markerIcon = DPIcon;break;
                    case "H":markerIcon = hosIcon;break;
                    case "L":markerIcon = defcon;break;
                    //default:
                    //    console.error('Unknown Track Type:', data.Track_type);
                    //    markerIcon = defaultIcon; 
                }

                var marker = new google.maps.Marker({
                    position: { lat: late, lng: longi },
                    map: map,
                    icon: markerIcon
                });
                var trackn = getTrackTypeName(data.Track_type);
                var dname = data.Dcrcall_name != null ? data.Dcrcall_name : trackn;
                strhtml = '<div style="font-size:small;"><table><tr><td colspan="2" style="padding:4px;text-align: center;"><b>' + trackn + '</b ></td ></tr > <tr><td style="padding: 4px; ">Name</td><td style="padding: 4px; ">' + dname + '</td></tr> ' +
                    '<tr><td style="padding: 4px;">Time</td><td style="padding: 4px;">' + data.DtTm + '</td></tr><tr><td style="padding: 4px;">Address</td><td style="padding: 4px;">' + data.Addr + '</td></tr></table></div>';

                addInfoWindow(marker, strhtml);


                markers.push(marker);
                prvMarkers.push(marker);
                nummarkers.push(nummark);
                markerBounds.push(new google.maps.LatLng(late,longi));

                

            });
            var nm = mapdata.length-1;
            if (mapdata[nm].Track_type != "C-OUT") {
                var lat = mapdata[nm].Lat
                var lon = mapdata[nm].lon;

                var marker = new google.maps.Marker({
                    position: { lat: parseFloat(lat), lng: parseFloat(lon) + 0.00001 },
                    map: map,
                    icon: COUTIcon
                });            
                var strhtml = '<div style="font-size:small;"><table><tr><td colspan="2" style="padding:4px;text-align: center;"><b>Check Out</b ></td ></tr > <tr><td style="padding: 4px; ">Name</td><td style="padding: 4px; ">Check Out</td></tr> ' +
                    '<tr><td style="padding: 4px;">Time</td><td style="padding: 4px;">' + mapdata[nm].DtTm + '</td></tr><tr><td style="padding: 4px;">Address</td><td style="padding: 4px;">' + mapdata[nm].Addr + '</td></tr></table></div>';

                addInfoWindow(marker, strhtml);

                markers.push(marker);
                prvMarkers.push(marker);
               // nummarkers.push(nummark);
                markerBounds.push(new google.maps.LatLng(lat, lon));
            }

            if (markerBounds.length > 0) {
                var bounds = new google.maps.LatLngBounds();
                markerBounds.forEach(function (latlng) {
                    bounds.extend(latlng);
                });
                map.fitBounds(bounds);
            }
        }


        //function appmark(mapdata) {
        //    var markerBounds = [];
        //    mapdata.forEach(function (data, index) {

        //        var markerNumber = index + 1;

        //var labelIcon = L.divIcon({
        //    className: 'marker-label',
        //    html: `<div style="background-color: white; border: 2px solid red; border-radius: 50%; width: 22px; height: 24px; display: flex; justify-content: center; align-items: center; font-weight: bold; color: red;">
        //      <label style='font-size:12px;'>${markerNumber}</label>
        //   </div>`,
        //    iconSize: [5, 17],
        //    iconAnchor: [4, 62]
        //});

        //var nummark = L.marker([data.Lat, data.lon], { icon: labelIcon }).addTo(map);



        //        var labelIcon = {
        //            content: `
        //    <div style="background-color: white; border: 2px solid red; border-radius: 50%; width: 22px; height: 24px; display: flex; justify-content: center; align-items: center; font-weight: bold; color: red;">
        //        <label style="font-size: 12px;">${markerNumber}</label>
        //    </div>
        //`,
        //            size: new google.maps.Size(22, 24),
        //            anchor: new google.maps.Point(11, 12)
        //        };

        //        var nummark = new google.maps.Marker({
        //            position: { lat: data.Lat, lng: data.lon },
        //            map: map,
        //            icon: labelIcon
        //        });


        //        var markerIcon;
        //        if (data.Track_type == "DR-IN") {
        //            markerIcon = doctorIcon;
        //        } else if (data.Track_type == "CH-IN") {
        //            markerIcon = chemistIcon;
        //        } else if (data.Track_type == "UN-IN") {
        //            markerIcon = uldocIcon;
        //        } else if (data.Track_type == "S") {
        //            markerIcon = stockiIcon;
        //        } else if (data.Track_type == "CI-IN") {
        //            markerIcon = CIPIcon;
        //        } else if (data.Track_type == "C-IN") {
        //            markerIcon = CINIcon;
        //        } else if (data.Track_type == "C-OUT") {
        //            markerIcon = COUTIcon;
        //        } else if (data.Track_type == "DP") {
        //            markerIcon = DPIcon;
        //        } else if (data.Track_type == "H") {
        //            markerIcon = hosIcon;
        //        } else if (data.Track_type == "L") {
        //            markerIcon = defcon;
        //        }
        //        //else {markerIcon = defcon;}

        //        // Add the actual marker with a popup
        //        var marker = L.marker([data.Lat, data.lon], { icon: markerIcon })
        //            .addTo(map)
        //            .bindPopup(`<div style='font-size: small;'>
        //        <table>
        //            <tr><td colspan="2" style="padding: 4px;text-align: center;"><b>${getTrackTypeName(data.Track_type)}</b></td></tr>
        //            <tr><td style='padding: 4px;'>Name</td><td style='padding: 4px;'>${data.Dcrcall_name != null ? data.Dcrcall_name : getTrackTypeName(data.Track_type)}</td></tr>
        //            <tr><td style='padding: 4px;'>Time</td><td style='padding: 4px;'>${data.DtTm}</td></tr>
        //            <tr><td style='padding: 4px;'>Address</td><td style='padding: 4px;'>${data.Addr}</td></tr>
        //        </table></div>`)
        //        //.openPopup();

        //        markers.push(marker);
        //        nummarkers.push(nummark);
        //        markerBounds.push([data.Lat, data.lon]);
        //    });
        //    if (markerBounds.length > 0) {
        //        var bounds = L.latLngBounds(markerBounds); // Create bounds from the marker coordinates
        //        map.fitBounds(bounds); // Fit the map to the bounds
        //    }
        //}

        // Helper function to get the name based on Track_type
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

        // Define the icons as before
        //var doctorIcon = L.icon({ iconUrl: '../css/mappartss1/Doctor.svg', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        //var chemistIcon = L.icon({ iconUrl: '../css/mappartss1/Chemist.svg', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        //var uldocIcon = L.icon({ iconUrl: '../css/mappartss1/Unlisteddoctor.svg', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        //var stockiIcon = L.icon({ iconUrl: '../css/mappartss1/Stockiest.svg', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        //var CIPIcon = L.icon({ iconUrl: '../css/mappartss1/CIP.svg', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        //var CINIcon = L.icon({ iconUrl: '../css/mappartss1/checkin.png', iconSize: [25, 39], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        //var COUTIcon = L.icon({ iconUrl: '../css/mappartss1/checkout.png', iconSize: [25, 39], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        //var DPIcon = L.icon({ iconUrl: '../css/mappartss1/noteDp.svg', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        //var hosIcon = L.icon({ iconUrl: '../css/mappartss1/hospital.svg', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        //var defcon = L.icon({ iconUrl: '../css/mappartss1/pin-marker.png', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });

        var doctorIcon = { url: '../css/mappartss1/Doctor.svg', size: new google.maps.Size(60, 60), origin: new google.maps.Point(0, 0), anchor: new google.maps.Point(12, 36), popup: new google.maps.Point(0, -36) };
        var docoutIcon = { url: '../css/mappartss1/Docout.svg', size: new google.maps.Size(60, 60), origin: new google.maps.Point(0, 0), anchor: new google.maps.Point(12, 36), popup: new google.maps.Point(0, -36) };
        var chemistIcon = { url: '../css/mappartss1/Chemist.svg', size: new google.maps.Size(60, 60), origin: new google.maps.Point(0, 0), anchor: new google.maps.Point(12, 36), popup: new google.maps.Point(0, -36) };
        var ChemoutIcon = { url: '../css/mappartss1/Chemout.svg', size: new google.maps.Size(60, 60), origin: new google.maps.Point(0, 0), anchor: new google.maps.Point(12, 36), popup: new google.maps.Point(0, -36) };
        var uldocIcon = { url: '../css/mappartss1/Unlisteddoctor.svg', size: new google.maps.Size(60, 60), origin: new google.maps.Point(0, 0), anchor: new google.maps.Point(12, 36), popup: new google.maps.Point(0, -36) };
        var UnlistoutIcon = { url: '../css/mappartss1/Unlistout.svg', size: new google.maps.Size(60, 60), origin: new google.maps.Point(0, 0), anchor: new google.maps.Point(12, 36), popup: new google.maps.Point(0, -36) };
        var stockiIcon = { url: '../css/mappartss1/Stockiest.svg', size: new google.maps.Size(60, 60), origin: new google.maps.Point(0, 0), anchor: new google.maps.Point(12, 36), popup: new google.maps.Point(0, -36) };
        var CIPIcon = { url: '../css/mappartss1/CIP.svg', size: new google.maps.Size(60, 60), origin: new google.maps.Point(0, 0), anchor: new google.maps.Point(12, 36), popup: new google.maps.Point(0, -36) };
        var CIPoutIcon = { url: '../css/mappartss1/CIPout.svg', size: new google.maps.Size(60, 60), origin: new google.maps.Point(0, 0), anchor: new google.maps.Point(12, 36), popup: new google.maps.Point(0, -36) };
        var CINIcon = { url: '../css/mappartss1/checkin.png', size: new google.maps.Size(35, 35), origin: new google.maps.Point(0, 0), anchor: new google.maps.Point(12, 36), popup: new google.maps.Point(0, -36) };
        var COUTIcon = { url: '../css/mappartss1/pngegg1.png', size: new google.maps.Size(35, 35), origin: new google.maps.Point(0, 0), anchor: new google.maps.Point(12, 36), popup: new google.maps.Point(0, -36) };
        var DPIcon = { url: '../css/mappartss1/noteDp.svg', size: new google.maps.Size(60, 60), origin: new google.maps.Point(0, 0), anchor: new google.maps.Point(12, 36), popup: new google.maps.Point(0, -36) };
        var hosIcon = { url: '../css/mappartss1/hospital.svg', size: new google.maps.Size(60, 60), origin: new google.maps.Point(0, 0), anchor: new google.maps.Point(12, 36), popup: new google.maps.Point(0, -36) };
        var defcon = { url: '../css/mappartss1/pin1.png', size: new google.maps.Size(35, 35), origin: new google.maps.Point(0, 0), anchor: new google.maps.Point(12, 36), popup: new google.maps.Point(0, -36) };



        function clearMarkers() {
            //markers.forEach(function (marker) {
            //    map.removeLayer(marker);
            //});
            //nummarkers.forEach(function (nummark) {
            //    map.removeLayer(nummark);
            //});
            //markers = []; nummarkers = [];
            //$('#visitdets').html('');
            ////bikeMarkers.forEach(function (bikeMarker) {
            ////    map.removeLayer(bikeMarker);
            ////});

            nummarkers.forEach(function (nummark) {
                nummark.setMap(null);
            });
            markers.forEach(function (marker) {
                marker.setMap(null);
            });
            markers = []; nummarkers = []; prvMarkers = [];
            $('#visitdets').html('');
            infoWins = [];
        }

        function decoder(str, precision) {
            var index = 0,
                lat = 0,
                lng = 0,
                coordinates = [],
                shift = 0,
                result = 0,
                byte = null,
                latitude_change,
                longitude_change,
                factor = Math.pow(10, Number.isInteger(precision) ? precision : 5);
            while (index < str.length) {
                // Reset shift, result, and byte
                byte = null;
                shift = 1;
                result = 0;

                do {
                    byte = str.charCodeAt(index++) - 63;
                    result += (byte & 0x1f) * shift;
                    shift *= 32;
                } while (byte >= 0x20);

                latitude_change = (result & 1) ? ((-result - 1) / 2) : (result / 2);

                shift = 1;
                result = 0;

                do {
                    byte = str.charCodeAt(index++) - 63;
                    result += (byte & 0x1f) * shift;
                    shift *= 32;
                } while (byte >= 0x20);

                longitude_change = (result & 1) ? ((-result - 1) / 2) : (result / 2);

                lat += latitude_change;
                lng += longitude_change;

                coordinates.push([lat / factor, lng / factor]);
            }

            return coordinates;
        };

        function loadsf() {
            var Divcode = '<%=Session["div_code"]%>';
            if (Divcode == '') {
                window.location.href = '../index.aspx';
            }
            $.ajax({
                type: "POST",
                url: "location_distance.aspx/loadff",
                async: false,
                data: "{'divcode':'" + Divcode + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (data) {
                    fieldforce = JSON.parse(data.d) || [];
                    if (fieldforce.length > 0) {
                        var Sf_name = $("#ddlff");
                        Sf_name.empty(); // Clear existing options
                        Sf_name.append($('<option value="">--Select Field Force--</option>'));
                        for (var i = 0; i < fieldforce.length; i++) {
                            Sf_name.append($('<option value="' + fieldforce[i].Sf_Code + '">' + fieldforce[i].sf_name + '</option>'));
                        }

                        //$("#ddlff").chosen(); // First time initialization
                        //Sf_name.trigger("chosen:updated"); 
                    }
                },
                error: function (response) { }
            });
            $('#ddlff').chosen();
        }
        //const bikeIcon = L.icon({
        //    iconUrl: '../css/mappartss1/bikemarker.svg',  // replace with your bike icon URL
        //    iconSize: [37, 36],
        //    iconAnchor: [22, 36],  // center the icon
        //});

        //function load(lindata) {

        //    //const polylines = require('@mapbox/polyline');
        //    const encodedPolyline = lindata;
        //    const decodedCoordinates = decoder(encodedPolyline);
        //    var latLngs = decodedCoordinates.map(function (coord) {
        //        return [coord[0], coord[1]];
        //    });
        //    polylines = L.polyline(latLngs, { color: 'blue' }).addTo(map);
        //    const starticon = L.icon({
        //        iconUrl: 'https://upload.wikimedia.org/wikipedia/commons/c/ce/Green_dot_25.svg',
        //        iconSize: [28, 39],
        //        iconAnchor: [12, 21],
        //        popupAnchor: [0, -36]
        //    });

        //    const endicon = L.icon({
        //        iconUrl: 'https://upload.wikimedia.org/wikipedia/commons/6/6d/Red_dot.svg',
        //        iconSize: [16, 39],
        //        iconAnchor: [10, 25],
        //        popupAnchor: [0, -36]
        //    });
        //    start = L.marker(latLngs[0], { icon: starticon }).addTo(map);
        //    start.bindPopup(`<div><label style="color: #000000; margin-top: 10px; font-size: small;">Starting Point</label></div>`);
        //    end = L.marker(latLngs[latLngs.length - 1], { icon: endicon }).addTo(map);
        //    end.bindPopup(`<div><label style="color: #000000; margin-top: 10px; font-size: small;">Ending Point</label></div>`);

        //    map.fitBounds(polylines.getBounds());


        //    //animateBikeMarker(latLngs, 5);
        //}




        //function load(lindata) {
        //    // Assuming lindata is an encoded polyline string
        //    const encodedPolyline = lindata;

        //    // Decode the polyline to get coordinates using Google Maps Geometry API
        //    const decodedCoordinates = google.maps.geometry.encoding.decodePath(encodedPolyline);

        //    // Prepare the path as an array of LatLng objects
        //    var latLngs = decodedCoordinates.map(function (coord) {
        //        return { lat: coord.lat(), lng: coord.lng() }; // Convert to LatLng objects for Google Maps
        //    });

        //    // Create a polyline on the map
        //    var polyline = new google.maps.Polyline({
        //        path: latLngs,
        //        geodesic: true,
        //        strokeColor: '#0000FF',
        //        strokeOpacity: 1.0,
        //        strokeWeight: 2
        //    });

        //    polyline.setMap(map); // Add polyline to the map

        //    // Define the starting point icon
        //    const starticon = {
        //        url: 'https://upload.wikimedia.org/wikipedia/commons/c/ce/Green_dot_25.svg',
        //        size: new google.maps.Size(28, 39),
        //        anchor: new google.maps.Point(12, 21),
        //        scaledSize: new google.maps.Size(28, 39)
        //    };

        //    // Define the ending point icon
        //    const endicon = {
        //        url: 'https://upload.wikimedia.org/wikipedia/commons/6/6d/Red_dot.svg',
        //        size: new google.maps.Size(16, 39),
        //        anchor: new google.maps.Point(10, 25),
        //        scaledSize: new google.maps.Size(16, 39)
        //    };

        //    // Create markers for the starting and ending points
        //    var start = new google.maps.Marker({
        //        position: latLngs[0],
        //        map: map,
        //        icon: starticon
        //    });

        //    start.addListener('click', function () {
        //        new google.maps.InfoWindow({
        //            content: '<div><label style="color: #000000; margin-top: 10px; font-size: small;">Starting Point</label></div>'
        //        }).open(map, start);
        //    });

        //    var end = new google.maps.Marker({
        //        position: latLngs[latLngs.length - 1],
        //        map: map,
        //        icon: endicon
        //    });

        //    end.addListener('click', function () {
        //        new google.maps.InfoWindow({
        //            content: '<div><label style="color: #000000; margin-top: 10px; font-size: small;">Ending Point</label></div>'
        //        }).open(map, end);
        //    });

        //    // Fit the map bounds to the polyline's coordinates
        //    var bounds = new google.maps.LatLngBounds();
        //    latLngs.forEach(function (latLng) {
        //        bounds.extend(latLng);
        //    });
        //    map.fitBounds(bounds);
        //}







        //function initMarkers() {
        //    path = new google.maps.MVCArray();
        //    poly = new google.maps.Polyline({
        //        strokeColor: '#FF8200',
        //        strokeOpacity: 0.5,
        //        strokeWeight: 15
        //    });
        //    poly.setMap(map);

        //    infoWindow = new google.maps.InfoWindow()
        //    sStr = '<ul>';
        //    // Display multiple markers on a map
        //    CusCnt = 0; tpval = 0; tltrs = 0;
        //    moveMarker(0);
        //}

        let currentPolyline = null;
        let startMarker = null;
        let endMarker = null;
      

        function load(lindata) {
            // Clear existing polyline and markers if present
            if (currentPolyline) {
                currentPolyline.setMap(null);
            }
            if (startMarker) {
                startMarker.setMap(null);
            }
            if (endMarker) {
                endMarker.setMap(null);
            }
            

            // Decode polyline and create LatLng objects
            const decodedCoordinates = google.maps.geometry.encoding.decodePath(lindata);
            var latLngs = decodedCoordinates.map(function (coord) {
                return { lat: coord.lat(), lng: coord.lng() };
            });

            // Create and add the polyline
            currentPolyline = new google.maps.Polyline({
                path: latLngs,
                geodesic: true,
                strokeColor: '#0000FF',
                strokeOpacity: 1.0,
                strokeWeight: 2
            });
            currentPolyline.setMap(map);

            // Add starting point marker
            const starticon = {
                url: 'https://upload.wikimedia.org/wikipedia/commons/c/ce/Green_dot_25.svg',
                size: new google.maps.Size(28, 39),
                anchor: new google.maps.Point(12, 21),
                scaledSize: new google.maps.Size(28, 39)
            };

            startMarker = new google.maps.Marker({
                position: latLngs[0],
                map: map,
                icon: starticon
            });

            startMarker.addListener('click', function () {
                new google.maps.InfoWindow({
                    content: '<div><label style="color: #000000; margin-top: 10px; font-size: small;">Starting Point</label></div>'
                }).open(map, startMarker);
            });

            // Add ending point marker
            const endicon = {
                url: 'https://upload.wikimedia.org/wikipedia/commons/6/6d/Red_dot.svg',
                size: new google.maps.Size(16, 39),
                anchor: new google.maps.Point(10, 25),
                scaledSize: new google.maps.Size(16, 39)
            };

            endMarker = new google.maps.Marker({
                position: latLngs[latLngs.length - 1],
                map: map,
                icon: endicon
            });

            endMarker.addListener('click', function () {
                new google.maps.InfoWindow({
                    content: '<div><label style="color: #000000; margin-top: 10px; font-size: small;">Ending Point</label></div>'
                }).open(map, endMarker);
            });
            COUTIcon
            // Fit the map to the bounds of the polyline
            var bounds = new google.maps.LatLngBounds();
            latLngs.forEach(function (latLng) {
                bounds.extend(latLng);
            });
            map.fitBounds(bounds);
        }




        function addInfoWindow(marker, message) {
            var infoWindow = new google.maps.InfoWindow({
                content: message
            });
            infoWins.push(infoWindow);
            google.maps.event.addListener(marker, 'click', function () {
                closeLastOpenedInfoWindow();
                infoWindow.open(map, marker);
                lastOpenedInfoWindow = infoWindow;
                if (lastAnimMark != undefined) lastAnimMark.setAnimation(null);
                marker.setAnimation(google.maps.Animation.BOUNCE);
                lastAnimMark = marker;
                stopani(marker);
            });
        }
        function closeLastOpenedInfoWindow() {
            if (lastOpenedInfoWindow) {
                lastOpenedInfoWindow.close();
            }
        }
        function openRetWin(i) {
            if (lastOpenedInfoWindow != null) lastOpenedInfoWindow.close();
            infoWins[i].open(map, prvMarkers[i]);
            lastOpenedInfoWindow = infoWins[i];
            if (lastAnimMark != undefined) lastAnimMark.setAnimation(null);
            prvMarkers[i].setAnimation(google.maps.Animation.BOUNCE);
            lastAnimMark = prvMarkers[i];
            stopani(prvMarkers[i]);
            map.setZoom(18);
        }
        function stopani(prvMarkers) {
            prvMarkers.setAnimation(null);
        }
        function highlightMarker(i) {
            infoWins[i].open(map, prvMarkers[i]);

            if (markers[i].getAnimation() !== null) {
                markers[i].setAnimation(null);
            } else {

                markers[i].setAnimation(google.maps.Animation.BOUNCE);
            }
        }
        //function clearLocations() {
        //    if (prvMarkers.length > 0) {
        //        for (var i = 0; i < prvMarkers.length; i++) {
        //            prvMarkers[i].setMap(null);
        //        }

        //        prvMarkers = []; 
        //        NavMarkers = [];
        //    }
        //    if (polyline != null) {
        //        polyline.setPath([]);
        //        polyline.setMap(null);
        //    }

        //}
        function clearLocations() {
            if (currentPolyline) {
                currentPolyline.setMap(null);
                currentPolyline = null;
            }
            if (startMarker) {
                startMarker.setMap(null);
                startMarker = null;
            }
            if (endMarker) {
                endMarker.setMap(null);
                endMarker = null;
            }
        }

        //function animateBikeMarker(latLngs, speed = 1000) {
        //    let index = 0;
        //    let bikeMarker = L.marker(latLngs[0], { icon: bikeIcon, className: 'bike-marker' }).addTo(map);
        //    function moveBike() {

        //        if (index < latLngs.length) {
        //            bikeMarker.setLatLng(latLngs[index]);
        //            index++;
        //            setTimeout(moveBike, speed);
        //        }
        //    }
        //    moveBike();
        //    bikeMarkers.push(bikeMarker);
        //}
        //function calculateBearing(startLatLng, endLatLng) {
        //    const startLat = startLatLng.lat * Math.PI / 180;
        //    const startLng = startLatLng.lng * Math.PI / 180;
        //    const endLat = endLatLng.lat * Math.PI / 180;
        //    const endLng = endLatLng.lng * Math.PI / 180;

        //    const dLng = endLng - startLng;
        //    const x = Math.sin(dLng) * Math.cos(endLat);
        //    const y = Math.cos(startLat) * Math.sin(endLat) - Math.sin(startLat) * Math.cos(endLat) * Math.cos(dLng);

        //    const bearing = Math.atan2(x, y) * 180 / Math.PI;
        //    return (bearing + 360) % 360;
        //}

    </script>
</body>
</html>

