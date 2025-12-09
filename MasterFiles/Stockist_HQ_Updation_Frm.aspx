<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Stockist_HQ_Updation_Frm.aspx.cs"
    Inherits="MasterFiles_Stockist_HQ_Updation_Frm" EnableEventValidation="false"  %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Stockist - HQ - Updation</title>
    <style type="text/css">
        .modal
        {
            position: fixed;
            top: 0;
            left: 0;
            background-color: black;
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
        img.likeordisklike
        {
            height: 24px;
            width: 24px;
            margin-right: 4px;
        }
        h4.liketext
        {
            color: #F00;
            display: inline;
        }
    </style>
    <style type="text/css">
        #btnSubmit
        {
            margin-right: 330px;
        }
        .div_fixed
        {
            position: fixed;
            top: 400px;
            right: 5px;
        }
    </style>
    <style type="text/css">
        #tblStockHQ
        {
            border-collapse: collapse;
            width: 50%;
            font-size: 11px;
        }
        #tblStockHQ td, #tblStockHQ th
        {
            border: 1px solid black;
            font-size: 11px;
        }
        .textbox
        {
            font-family: Verdana;
            height: 30px;
        }
        .ddlFont
        {
            font-size: 11px;
        }
    </style>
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
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
    <link href="../JScript/BootStrap/dist/css/jquerysctipttop.css" rel="stylesheet" type="text/css" />
    <link href="../JScript/BootStrap/dist/css/ServiceCSS.css" rel="stylesheet" type="text/css" />
    <link href="../JScript/DateJs/AlertCSS.css" rel="stylesheet" type="text/css" />
    <script src="../JScript/DateJs/ValidationAlertJs.js" type="text/javascript"></script>
    <style type="text/css">
    .shader {
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.60);
            top: 0;
            bottom: 0;
            right: 0;
            left: 0;
            position: fixed;
            display: none;
        }
        
           @keyframes anim {
         0% { background-position: 0 0; }
         100% { background-position: 50px 50px; }
        }    

         .bar {
          position: absolute;
         /* margin: auto;*/
        
          margin-left:45%;
          margin-top:20%;
          top: 0; bottom: 0; left: 0; right: 0;
          width:250px;
          height: 30px;
          overflow: hidden;
          background-size:100px 100px;
          background-image: linear-gradient(-45deg,
             #33c9ff 25%, #00b2f2 25%, 
             #00b2f2 50%, #33c9ff 50%,
             #33c9ff 75%, #00b2f2 75%);
          animation: anim 1s linear infinite;
          
        }
       
        .bar p {
          width: 100px;
          margin: 6px auto;
          text-align: center;
          color: white;
        }
            .btn
        {
            background: #3498db;
            background-image: -webkit-linear-gradient(top, #3498db, #2980b9);
            background-image: -moz-linear-gradient(top, #3498db, #2980b9);
            background-image: -ms-linear-gradient(top, #3498db, #2980b9);
            background-image: -o-linear-gradient(top, #3498db, #2980b9);
            background-image: linear-gradient(to bottom, #3498db, #2980b9);
            -webkit-border-radius: 28;
            -moz-border-radius: 28;
            border-radius: 28px;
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
    <style type="text/css">
        input[type="radio"]
        {
            width: 15px;
            height: 15px;
            
            vertical-align: middle;
            position: relative;
            top: -1px;
            *overflow: hidden;
        }
        
        .Formatrbtn label
        {
          margin-right:30px;
        }
        
        input[type="radio"]:checked:before
        {
            content: "";
            display: block;
            position: relative;
            top: 4px;
            left: 4px;
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: #09ad7e;
        }
        
        /* Base for label styling */
        
        [type="checkbox"]:not(:checked), [type="checkbox"]:checked
        {
            position: absolute;
            left: -9999px;
        }
        [type="checkbox"]:not(:checked) + label, [type="checkbox"]:checked + label
        {
            position: relative;
            padding-left: 20px;
            cursor: pointer;
        }
        
        /* checkbox aspect */
        [type="checkbox"]:not(:checked) + label:before, [type="checkbox"]:checked + label:before
        {
            content: '';
            position: absolute;
            left: 0;
            top: 2px;
            width: 13px;
            height: 13px;
            border: 1px solid #aaa;
            background: #f8f8f8;
            border-radius: 3px;
            box-shadow: inset 0 1px 3px rgba(0,0,0,.3);
        }
        /* checked mark aspect */
        [type="checkbox"]:not(:checked) + label:after, [type="checkbox"]:checked + label:after
        {
            content: '✔';
            position: absolute;
            top: 2px;
            left: 3px;
            font-size: 14px;
            line-height: 0.8;
            color: #09ad7e;
            transition: all .2s;
        }
        /* checked mark aspect changes */
        [type="checkbox"]:not(:checked) + label:after
        {
            opacity: 0;
            transform: scale(0);
        }
        [type="checkbox"]:checked + label:after
        {
            opacity: 1;
            transform: scale(1);
        }
        /* disabled checkbox */
        [type="checkbox"]:disabled:not(:checked) + label:before, [type="checkbox"]:disabled:checked + label:before
        {
            box-shadow: none;
            border-color: #bbb;
            background-color: #ddd;
        }
        [type="checkbox"]:disabled:checked + label:after
        {
            color: #999;
        }
        [type="checkbox"]:disabled + label
        {
            color: #aaa;
        }
        /* accessibility */
        [type="checkbox"]:checked:focus + label:before, [type="checkbox"]:not(:checked):focus + label:before
        {
            border: 1px dotted blue;
        }
        
        /* hover style just for information */
        label:hover:before
        {
            border: 1px solid #4778d9 !important;
        }
        
        #tblSec td
        {
            padding:3px;
        }
        
    </style>
    <script type="text/javascript">

        $(document).ready(function () {

            // $(".loading").hide();

            StateNameDet();

            $("#btnUpdate").hide();

            $("#btnGo").click(function () {

          

                var SfName = $("#ddlFieldForce option:selected").text();
                var SfCode = $("#ddlFieldForce").val();

                var FData = {};

                FData.Sf_Name = SfName;
                FData.Sf_Code = SfCode;

                if (SfName == "admin") {
                    FData.Sf_Type = "1";
                }
                else {
                    FData.Sf_Type = "0";
                }

                var ArrHQID = [];
                var ArrHQ_Name = [];

                var ArrState = [];
                var ArrStateName = [];

                var rows = '<tr id="trHead">';
                rows += '<th>S.No</th>';
                rows += '<th style="display:none;">Stockist Code</th>';
                rows += '<th>Stockist Name</th>';
                rows += '<th>ERP Code</th>';
                rows += '<th>State</th>';
                rows += '<th>HQ Name</th>';

                rows += '</tr>';

                var Sno = 0;
                // $(".loading").show();

                $("#shader").fadeIn();

                $.ajax({
                    type: "POST",
                    url: "Stockist_HQ_Updation_Frm.aspx/BindStockist_Data",
                    data: '{objStockist:' + JSON.stringify(FData) + '}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (data) {

                        if (data.d.length > 0) {

                            $("#btnUpdate").show();
                            $("#tblStockHQ").show();

                            for (var i = 0; i < data.d.length; i++) {

                                Sno += 1;

                                var ERPCode;

                                rows += '<tr>';
                                rows += '<td>' + Sno + '</td>';
                                rows += '<td style="display:none;">' + data.d[i].Stock_Code + '</td>';
                                rows += '<input type="hidden" id="StockCode_' + i + '" value="' + data.d[i].Stock_Code + '"/>';
                                rows += '<td>' + data.d[i].Stock_Name + '</td>';
                                rows += '<input type="hidden" id="StockName_' + i + '" value="' + data.d[i].Stock_Name + '"/>';

                                if (data.d[i].ERPCode == "") {

                                    ERPCode = "";
                                }
                                else {
                                    ERPCode = data.d[i].ERPCode;
                                }

                                HqID = "ddlHQ_" + i;
                                var State_Name = data.d[i].State;


                                // rows += '<td>' + data.d[i].ERPCode + '</td>';
                                rows += '<td><input type="textbox" id="txtERP_' + i + '" value="' + data.d[i].ERPCode + '" class="textbox" style="font-size:11px;" /></td>';
                                rows += '<td><select id="ddlState_' + i + '" class="input-sm StateCSS" style="font-size:11px;"></select></td>';

                                var State_Id = "ddlState_" + i;
                                var State = State_Id + "^" + State_Name;
                                ArrState.push(State_Id);
                                ArrStateName.push(data.d[i].State);

                                rows += '<td><select id="ddlHQ_' + i + '" class="input-sm HQCSS" style="font-size:11px;"></select></td>';
                                var Hq_Id = "ddlHQ_" + i;
                                var Hq_Name = data.d[i].HQ_Name;
                                var Hq = Hq_Id + "^" + Hq_Name;

                                ArrHQID.push(HqID);
                                ArrHQ_Name.push(Hq_Name);

                            }

                            rows += '</tr>';
                            $("#tblStockHQ").html(rows);

                            BindStateDDL(ArrState, ArrStateName);
                            Bind_Stockist_HQ(ArrHQID, ArrHQ_Name)
                        }

                        $("#shader").fadeOut();
                    },
                    error: function (res) {
                        $("#shader").fadeOut();
                    }
                });

            });

            $("#btnUpdate").click(function (e) {
                var arrayOfValues = [];

                if (Validation() === true) {

                    $('#tblStockHQ tr').not("tr#trHead").each(function (i) {

                        var StockCode = "StockCode_" + i;
                        var StockName = "StockName_" + i;
                        var ERPCode = "txtERP_" + i;
                        var State = "ddlState_" + i;
                        var HQ = "ddlHQ_" + i;

                        var HQ_Name = $("#" + HQ + " option:selected").text();
                        var State = $("#" + State + " option:selected").text();
                        var ERP_Code = $("#" + ERPCode).val();
                        var StockName = $("#" + StockName).val();
                        var StockCode = $("#" + StockCode).val();

                        var Data = StockCode + "^" + StockName + "^" + ERP_Code + "^" + State + "^" + HQ_Name;
                        arrayOfValues.push(Data);

                    }).get();

                    // alert(arrayOfValues.length);


                    $.ajax({
                        type: "POST",
                        url: "Stockist_HQ_Updation_Frm.aspx/UpdateStockistDet",
                        data: '{objStockData:' + JSON.stringify(arrayOfValues) + '}',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (data) {

                            createCustomAlert("Record Updated Successfully");
                        },
                        error: function (result) {
                            //createCustomAlert("Error");
                        }
                    });
                }

                e.preventDefault();

            });

            $("#btnStateName").click(function () {

                var StateName = $("#ddlStateName option:selected").text();

                var FData = {};

                FData.StateName = StateName;

                var ArrHQID = [];
                var ArrHQ_Name = [];

                var ArrState = [];
                var ArrStateName = [];

                var rows = '<tr id="trHead">';
                rows += '<th>S.No</th>';
                rows += '<th style="display:none;">Stockist Code</th>';
                rows += '<th>Stockist Name</th>';
                rows += '<th>ERP Code</th>';
                rows += '<th>State</th>';
                rows += '<th>HQ Name</th>';

                rows += '</tr>';

                var Sno = 0;
                // $(".loading").show();

                $("#shader").fadeIn();

                $.ajax({
                    type: "POST",
                    url: "Stockist_HQ_Updation_Frm.aspx/Bind_Stockist_Statewise",
                    data: '{objState:' + JSON.stringify(FData) + '}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (data) {

                        if (data.d.length > 0) {

                            $("#btnUpdate").show();

                            for (var i = 0; i < data.d.length; i++) {

                                Sno += 1;

                                var ERPCode;

                                rows += '<tr>';
                                rows += '<td>' + Sno + '</td>';
                                rows += '<td style="display:none;">' + data.d[i].Stock_Code + '</td>';
                                rows += '<input type="hidden" id="StockCode_' + i + '" value="' + data.d[i].Stock_Code + '"/>';
                                rows += '<td>' + data.d[i].Stock_Name + '</td>';
                                rows += '<input type="hidden" id="StockName_' + i + '" value="' + data.d[i].Stock_Name + '"/>';

                                if (data.d[i].ERPCode == "") {

                                    ERPCode = "";
                                }
                                else {
                                    ERPCode = data.d[i].ERPCode;
                                }

                                HqID = "ddlHQ_" + i;
                                var State_Name = data.d[i].State;


                                // rows += '<td>' + data.d[i].ERPCode + '</td>';
                                rows += '<td><input type="textbox" id="txtERP_' + i + '" value="' + data.d[i].ERPCode + '" class="textbox" style="font-size:11px;" /></td>';
                                rows += '<td><select id="ddlState_' + i + '" class="input-sm StateCSS" style="font-size:11px;"></select></td>';

                                var State_Id = "ddlState_" + i;
                                var State = State_Id + "^" + State_Name;
                                ArrState.push(State_Id);
                                ArrStateName.push(data.d[i].State);

                                rows += '<td><select id="ddlHQ_' + i + '" class="input-sm HQCSS" style="font-size:11px;"></select></td>';
                                var Hq_Id = "ddlHQ_" + i;
                                var Hq_Name = data.d[i].HQ_Name;
                                var Hq = Hq_Id + "^" + Hq_Name;

                                ArrHQID.push(HqID);
                                ArrHQ_Name.push(Hq_Name);

                            }

                            rows += '</tr>';
                            $("#tblStockHQ").html(rows);

                            BindStateDDL(ArrState, ArrStateName);
                            Bind_Stockist_HQ(ArrHQID, ArrHQ_Name)
                        }

                        $("#shader").fadeOut();
                    },
                    error: function (res) {
                        $("#shader").fadeOut();
                    }
                });

            });


            $("#<%=chkSelect.ClientID%> input[type=checkbox]").change(function () {

                var value = $(this).parent().attr('clientvalue');

                if (this.checked) {

                    if (value == "1") {

                        $("#Filed_Div").css("display", "block");
                        $("#State_Div").css("display", "none");
                      //  $("#tblStockHQ").hide();
                       // $("#btnUpdate").hide();
                    }
                    else if (value == "2") {


                        $("#State_Div").css("display", "block");
                        $("#Filed_Div").css("display", "none");
                      //  $("#tblStockHQ").hide();
                      //  $("#btnUpdate").hide();
                    }
                }
                else {

                  //  $("#tblStockHQ").hide();
                }

            });


        });

    </script>
    <script type="text/javascript">

        function BindStateDDL(ArrStateID, ArrStateName) {

            var StateID = [];
            StateID = ArrStateID;

            var StateName = [];
            StateName = ArrStateName;
            $.ajax({

                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "Stockist_HQ_Updation_Frm.aspx/BindState",
                data: "{}",
                dataType: "json",
                success: function (Data) {
                    for (var k = 0; k < StateID.length; k++) {

                        var S_Id = StateID[k];
                        var S_Name = StateName[k];

                        $('#' + S_Id + '').empty();

                        $.each(Data.d, function (key, value) {
                            $("#" + S_Id + "").append($("<option></option>").val(value.StateCode).html(value.StateName));
                        });

                        $("#" + S_Id + " option:contains('" + S_Name + "')").attr("selected", "selected");
                        // $("#" + S_Id + " option[text='" + S_Name + "']").find().attr("selected", "selected");                     


                    }
                },
                error: function (res) {
                }
            });

        }
        function Validation() {

            var Cnt = 0;

            $("#tblStockHQ tr:gt(0)").each(function () {
                var this_row = $(this);
                var HQName = $(this).find(".HQCSS option:selected").text();

                if (HQName == "--Select--") {
                    // createCustomAlert("Please Select HQ Name");
                    // return false;         

                    Cnt = Cnt + 1;
                }
                else {

                    // return true;
                }

            });

            if (Cnt > 0) {
                createCustomAlert("Please Select HQ Name");
                return false;
            }
            else {
                return true;
            }

            //return true;
        }
    
    </script>
    <script type="text/javascript">
        function Bind_Stockist_HQ(ArrHQID, ArrHQ_Name) {

            var Hq_ID = [];
            Hq_ID = ArrHQID;

            var Hq_Name = [];
            Hq_Name = ArrHQ_Name;

            $.ajax({

                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "Stockist_HQ_Updation_Frm.aspx/GetHQDetail",
                data: "{}",
                dataType: "json",
                success: function (Data) {
                    for (var k = 0; k < Hq_ID.length; k++) {

                        var H_Id = Hq_ID[k];
                        var H_Name = Hq_Name[k];

                        $('#' + H_Id + '').empty();

                        $.each(Data.d, function (key, value) {
                            $("#" + H_Id + "").append($("<option></option>").val(value.PoolId).html(value.Name));
                        });

                        $("#" + H_Id + " option:contains('" + H_Name + "')").attr("selected", "selected");
                        // $("#" + S_Id + " option[text='" + S_Name + "']").find().attr("selected", "selected");                     


                    }
                },
                error: function (res) {
                }
            });


        }
    </script>
    <script type="text/javascript">
        function StateNameDet() {

            $.ajax({

                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "Stockist_HQ_Updation_Frm.aspx/BindState",
                data: "{}",
                dataType: "json",
                success: function (result) {


                    $("#ddlStateName").empty();
                  //  $("#ddlStateName").append("<option value='0'>--Select--</option>");

                    $.each(result.d, function (key, value) {
                        $("#ddlStateName").append($("<option></option>").val(value.StateCode).html(value.StateName));
                        //$("#ddlStateName option[value='" + StateName + "']").attr('selected', 'selected');

                    });


                },
                error: function ajaxError(result) {

                }

            });
        }

    </script>

    <script type = "text/javascript">
        function UncheckOthers(objchkbox) {
            //Get the parent control of checkbox which is the checkbox list
            var objchkList = objchkbox.parentNode.parentNode.parentNode;
            //Get the checkbox controls in checkboxlist
            var chkboxControls = objchkList.getElementsByTagName("input");
            //Loop through each check box controls
            for (var i = 0; i < chkboxControls.length; i++) {
                //Check the current checkbox is not the one user selected
                if (chkboxControls[i] != objchkbox && objchkbox.checked) {
                    //Uncheck all other checkboxes
                    chkboxControls[i].checked = false;
                }
            }
        }
</script>
   
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
        <br />       
          <table width="100%">
            <tr>
                <td style="width: 7.4%" />
                <td>
                    <asp:Button ID="btnEdit" runat="server" Width="60px" Height="25px" CssClass="BUTTON"
                        Text="Bulk Edit" onclick="btnEdit_Click"  />
                </td>
            </tr>
        </table>
        <div style="margin-left: 40%">
            <table>
                <tr>
                    <td>
                        <div>
                            <tr>
                                <%--<td>
                                <asp:Label ID="lblSaleField" runat="server" Text="" SkinID="lblMand"></asp:Label>
                                <span style="margin-left:102px;"><b>:</b></span>
                            </td>--%>
                                <td>                           
                                    <asp:CheckBoxList ID="chkSelect" Style="margin-left: 6px;" runat="server" CssClass="Formatrbtn chkMode"
                                        RepeatDirection="Vertical" RepeatColumns="2" Font-Names="Verdana" Font-Size="10">
                                        <asp:ListItem Text="Field Forcewise" Value="1" ClientValue="1" onclick="UncheckOthers(this);"></asp:ListItem>
                                        <asp:ListItem Text="Statewise" Value="2" ClientValue="2" onclick="UncheckOthers(this);"></asp:ListItem>
                                    </asp:CheckBoxList>
                                </td>
                            </tr>
                        </div>
                    </td>
                </tr>
            </table>
        </div>
        <br />
        <div id="Filed_Div" style="margin-left:38%;display:none">
            <table>
                <tr>
                    <td>
                        <asp:Label ID="Lbldivi" runat="server" SkinID="lblMand">Field Force</asp:Label>
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired">
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </td>
                    <td>
                        <input type="button" id="btnGo" value="Go" class="BUTTON" style="width: 40px; height: 25px" />
                    </td>
                </tr>
            </table>
        </div>
        <br />
          <div id="State_Div" style="margin-left:38%;display:none">
            <table>
                <tr>
                    <td>
                        <asp:Label ID="lblStateName" runat="server" SkinID="lblMand">State Name</asp:Label>
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlStateName" runat="server" SkinID="ddlRequired">
                        </asp:DropDownList>                      
                    </td>
                    <td>
                        <input type="button" id="btnStateName" value="Go" class="BUTTON" style="width: 40px; height: 25px" />
                    </td>
                </tr>
            </table>
        </div>
        <br />
        <center>
        <div>
            <table id="tblStockHQ" class="table table-bordered table-striped" style="width:80%" >
            </table>
        </div>
        </center>
        <div>
            <center>
                <input type="button" id="btnUpdate" class="btn" value="Update"  />
            </center>
        </div>
    </div>
    <div id="shader" class="shader">
        <div id="loading" class="bar">
            <p>
                loading</p>
        </div>
    </div>
    </form>
</body>
</html>
