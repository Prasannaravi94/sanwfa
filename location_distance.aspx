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
            height: 100vh; /* 100% of the viewport height */
            /* width: 100vw;*/ /* 100% of the viewport width */
        }

        #detab {
            height: 100vh; /* 100% of the viewport height */
            /* width: 100vw;*/ /* 100% of the viewport width */
            overflow: scroll;
        }

        html, body {
            height: 100%;
            margin: 0;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div id="container">
            <div id="rippon" style="width: 100%; height: 35px; background-color: #06336d;">
                <button type="button" onclick="backtourl()" title="HOME">
                    <img src="../css/mappartss/home-button.svg" style="width: 25px" /></button>
                <label class="names">Fieldforce Name : </label>
                <select id="ddlff" class="js-example-basic-single"></select>


                <label class="names">Date : </label>
                <input type="date" id="seldate" style="border-radius: 10px;" />
                <input style="float: right; width: 100px;" type="text" id="totkm" readonly />
                <label style="float: right; margin-top: 6px;" class="names">Total Travelled Km:</label>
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

        <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
        <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/mapbox-polyline/1.2.1/polyline.js"></script>
        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <%--<link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />--%>
        <link href="css/select2_new.css" rel="stylesheet" />
        <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>

    </form>

    <script type="text/javascript"> 
        var fieldforce = [], mapdata = [], markers = [], nummarkers = [], bikeMarkers=[]; var polylines = '', start = '', end = '';

        var map = L.map('map').setView([13.0843, 80.2705], 10);

        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
            attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
        }).addTo(map);

        $(document).ready(function () {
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
            clearMap();
            if (date != '') { getdeta(sfco, date) }

        });
        $("#seldate").on("change", function () {
            var sfco = $('#ddlff').val();
            var date = $('#seldate').val();
            clearMarkers();
            $('#totkm').val('');
            clearMap();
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
                var imgsrc = '', type = '';
                if (mapdata[i].Track_type == 'DR-IN') {
                    type = 'Dr.Name';
                    imgsrc = '../css/mappartss/Doctor.svg';
                }
                else if (mapdata[i].Track_type == 'CH-IN') {
                    type = 'Ch.Name';
                    imgsrc = '../css/mappartss/Chemist.svg';
                }
                else if (mapdata[i].Track_type == 'S') {
                    type = 'St.Name';
                    imgsrc = '../css/mappartss/Stockiest.svg';
                }
                else if (mapdata[i].Track_type == 'UN-IN') {
                    type = 'Dr.Name';
                    imgsrc = '../css/mappartss/Unlisteddoctor.svg';
                }
                else if (mapdata[i].Track_type == 'CI-IN') {
                    type = 'CIP.Name';
                    imgsrc = '../css/mappartss/CIP.svg';
                }
                else if (mapdata[i].Track_type == 'H') {
                    type = 'CIP.Name';
                    imgsrc = '../css/mappartss/hospital.svg';
                }
                if (type != '' && imgsrc != '') {
                    str += "<div class='card' style='padding:4px;margin: 7px;BACKGROUND: cornsilk;' onclick='opendocwin(" + i + ")'>" +
                        "<table style='width:100%;'><tr><td rowspan='3'; style='padding:4px;width: 57px;'><img src='" + imgsrc + "' /></td><td style='padding:4px;'><label>" + type + "</label></td><td style='padding:4px;'><label>" + mapdata[i].Dcrcall_name + "</label></td></tr>" +
                        "<tr><td style='padding:4px;'><label>Time</label></td><td style='padding:4px;'><label>" + mapdata[i].DtTm + "</label></td></tr><tr><td style='padding:4px;'><label>Address</label></td><td style='padding:4px;'><label>" + mapdata[i].Addr + "</label></td></tr></table ></div>";

                }

            }
            $('#visitdets').html(str);
        }
        function opendocwin(index) {
            markers[index].openPopup();
            var markerElement = markers[index]._icon;
            markerElement.classList.add('bounce');
            setTimeout(function () {
                markerElement.classList.remove('bounce');
            }, 500);
        }

        function appmark(mapdata) {
            var markerBounds = [];
            mapdata.forEach(function (data, index) {

                var markerNumber = index + 1;

                var labelIcon = L.divIcon({
                    className: 'marker-label',
                    html: `<div style="background-color: white; border: 2px solid red; border-radius: 50%; width: 22px; height: 24px; display: flex; justify-content: center; align-items: center; font-weight: bold; color: red;">
                      <label style='font-size:12px;'>${markerNumber}</label>
                   </div>`,
                    iconSize: [5, 17],
                    iconAnchor: [4, 62]
                });

                var nummark = L.marker([data.Lat, data.lon], { icon: labelIcon }).addTo(map);


                var markerIcon;
                if (data.Track_type == "DR-IN") {
                    markerIcon = doctorIcon;
                } else if (data.Track_type == "CH-IN") {
                    markerIcon = chemistIcon;
                } else if (data.Track_type == "UN-IN") {
                    markerIcon = uldocIcon;
                } else if (data.Track_type == "S") {
                    markerIcon = stockiIcon;
                } else if (data.Track_type == "CI-IN") {
                    markerIcon = CIPIcon;
                } else if (data.Track_type == "C-IN") {
                    markerIcon = CINIcon;
                } else if (data.Track_type == "C-OUT") {
                    markerIcon = COUTIcon;
                } else if (data.Track_type == "DP") {
                    markerIcon = DPIcon;
                } else if (data.Track_type == "H") {
                    markerIcon = hosIcon;
                } else if (data.Track_type == "L") {
                    markerIcon = defcon;
                }
                //else {markerIcon = defcon;}

                // Add the actual marker with a popup
                var marker = L.marker([data.Lat, data.lon], { icon: markerIcon })
                    .addTo(map)
                    .bindPopup(`<div style='font-size: small;'>
                <table>
                    <tr><td colspan="2" style="padding: 4px;text-align: center;"><b>${getTrackTypeName(data.Track_type)}</b></td></tr>
                    <tr><td style='padding: 4px;'>Name</td><td style='padding: 4px;'>${data.Dcrcall_name != null ? data.Dcrcall_name : getTrackTypeName(data.Track_type)}</td></tr>
                    <tr><td style='padding: 4px;'>Time</td><td style='padding: 4px;'>${data.DtTm}</td></tr>
                    <tr><td style='padding: 4px;'>Address</td><td style='padding: 4px;'>${data.Addr}</td></tr>
                </table></div>`)
                //.openPopup();

                markers.push(marker);
                nummarkers.push(nummark);
                markerBounds.push([data.Lat, data.lon]);
            });
            if (markerBounds.length > 0) {
                var bounds = L.latLngBounds(markerBounds); // Create bounds from the marker coordinates
                map.fitBounds(bounds); // Fit the map to the bounds
            }
        }

        // Helper function to get the name based on Track_type
        function getTrackTypeName(trackType) {
            switch (trackType) {
                case "DR-IN": return "Doctor";
                case "CH-IN": return "Chemist";
                case "UN-IN": return "Unlisted Doctor";
                case "S": return "Stockist";
                case "CI-IN": return "Commercially Important Person";
                case "C-IN": return "Check In";
                case "C-OUT": return "Check Out";
                case "DP": return "Day Plan";
                case "L": return "Manual Punch";
                case "H": return "Hospital";
                //default: return "Manual Punch";
            }
        }

        // Define the icons as before
        var doctorIcon = L.icon({ iconUrl: '../css/mappartss/Doctor.svg', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        var chemistIcon = L.icon({ iconUrl: '../css/mappartss/Chemist.svg', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        var uldocIcon = L.icon({ iconUrl: '../css/mappartss/Unlisteddoctor.svg', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        var stockiIcon = L.icon({ iconUrl: '../css/mappartss/Stockiest.svg', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        var CIPIcon = L.icon({ iconUrl: '../css/mappartss/CIP.svg', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        var CINIcon = L.icon({ iconUrl: '../css/mappartss/checkin.png', iconSize: [25, 39], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        var COUTIcon = L.icon({ iconUrl: '../css/mappartss/checkout.png', iconSize: [25, 39], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        var DPIcon = L.icon({ iconUrl: '../css/mappartss/noteDp.svg', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        var hosIcon = L.icon({ iconUrl: '../css/mappartss/hospital.svg', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });
        var defcon = L.icon({ iconUrl: '../css/mappartss/pin-marker.png', iconSize: [38, 34], iconAnchor: [12, 36], popupAnchor: [0, -36] });



        function clearMarkers() {
            markers.forEach(function (marker) {
                map.removeLayer(marker);
            });
            nummarkers.forEach(function (nummark) {
                map.removeLayer(nummark);
            });
            markers = []; nummarkers = [];
            $('#visitdets').html('');
            //bikeMarkers.forEach(function (bikeMarker) {
            //    map.removeLayer(bikeMarker);
            //});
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
            $('.js-example-basic-single').select2();
        }
        const bikeIcon = L.icon({
            iconUrl: '../css/mappartss/bikemarker.svg',  // replace with your bike icon URL
            iconSize: [37, 36],
            iconAnchor: [22, 36],  // center the icon
        });

        function load(lindata) {

            //const polylines = require('@mapbox/polyline');
            const encodedPolyline = lindata;
            const decodedCoordinates = decoder(encodedPolyline);
            var latLngs = decodedCoordinates.map(function (coord) {
                return [coord[0], coord[1]];
            });
            polylines = L.polyline(latLngs, { color: 'blue' }).addTo(map);
            const starticon = L.icon({
                iconUrl: 'https://upload.wikimedia.org/wikipedia/commons/c/ce/Green_dot_25.svg',
                iconSize: [28, 39],
                iconAnchor: [12, 21],
                popupAnchor: [0, -36]
            });

            const endicon = L.icon({
                iconUrl: 'https://upload.wikimedia.org/wikipedia/commons/6/6d/Red_dot.svg',
                iconSize: [16, 39],
                iconAnchor: [10, 25],
                popupAnchor: [0, -36]
            });
            start = L.marker(latLngs[0], { icon: starticon }).addTo(map);
            start.bindPopup(`<div><label style="color: #000000; margin-top: 10px; font-size: small;">Starting Point</label></div>`);
            end = L.marker(latLngs[latLngs.length - 1], { icon: endicon }).addTo(map);
            end.bindPopup(`<div><label style="color: #000000; margin-top: 10px; font-size: small;">Ending Point</label></div>`);

            map.fitBounds(polylines.getBounds());


            //animateBikeMarker(latLngs, 5);
        }
        function animateBikeMarker(latLngs, speed = 1000) {
            let index = 0;
            let bikeMarker = L.marker(latLngs[0], { icon: bikeIcon, className: 'bike-marker' }).addTo(map);
            function moveBike() {

                if (index < latLngs.length) {
                    bikeMarker.setLatLng(latLngs[index]);
                    index++;
                    setTimeout(moveBike, speed);
                }
            }
            moveBike();
            bikeMarkers.push(bikeMarker);
        }
        function calculateBearing(startLatLng, endLatLng) {
            const startLat = startLatLng.lat * Math.PI / 180;
            const startLng = startLatLng.lng * Math.PI / 180;
            const endLat = endLatLng.lat * Math.PI / 180;
            const endLng = endLatLng.lng * Math.PI / 180;

            const dLng = endLng - startLng;
            const x = Math.sin(dLng) * Math.cos(endLat);
            const y = Math.cos(startLat) * Math.sin(endLat) - Math.sin(startLat) * Math.cos(endLat) * Math.cos(dLng);

            const bearing = Math.atan2(x, y) * 180 / Math.PI;
            return (bearing + 360) % 360;
        }

    </script>
</body>
</html>

