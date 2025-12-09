<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Customized_Field.aspx.cs" Inherits="MasterFiles_Customized_Field" EnableEventValidation="false" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Customized Field - Customer category wise</title>


    <link type="text/css" rel="stylesheet" href="../css/style.css" />

    <style type="text/css">
        .modal {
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

        .loading {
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
    </style>
    <style type="text/css">
        .blink {
            animation: blink-animation 1s steps(5, start) infinite;
            -webkit-animation: blink-animation 1s steps(5, start) infinite;
        }

        @keyframes blink-animation {
            to {
                visibility: hidden;
            }
        }

        @-webkit-keyframes blink-animation {
            to {
                visibility: hidden;
            }
        }

        .auto-style2 {
            width: 131px;
        }

        .TEXTAREA {
        }

        .auto-style5 {
            width: 131px;
            height: 33px;
        }

        #ddlmode {
            width: 208px;
        }

        .auto-style7 {
            width: 106px;
            height: 33px;
        }

        .auto-style9 {
            width: 100px;
        }

        .auto-style10 {
            width: 106px;
        }
    </style>
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>

    <script type="text/javascript">


        $(document).ready(function () {

            document.getElementById('ddltab1').style.display = "none";
            document.getElementById('lblrow').style.display = "none";
            document.getElementById('txtrow').style.display = "none";

            //$('#MainDiv').hide = true;
            //$('#lbltitle').show = false;
            $.ajax({
                type: "POST",
                url: "Customized_Field.aspx/GetControlList",
                data: '{}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (r) {
                    //if (($('#ddlmode').length) == '1') {
                    //alert('gfgf');
                    //alert($('#ddlctrl').val())
                    var result = $("[id*=ddlctrl]");
                    //ddlCustomers.empty().append('<option  value="0">---Select---</option>');
                    $.each(r.d, function () {
                        result.append($("<option></option>").val(this['Value']).html(this['Text']));
                    });
                }
            });


            //function modeValChange(select) {

            $('#ddlmode').change(function () {
                //var mode_val = $('#ddlmode').text;
                $('#ddlSF').empty();
                //var sessionvaue = Session["div_code"];
                //var div_code = '<%=Session["div_code"] %>';
                //var id = div_code;
                if ($('#ddlmode').val() == '1') {
                    //if (select.value == 1) {
                    $.ajax({
                        type: "POST",
                        url: "Customized_Field.aspx/GetDoctorsCategory",
                        data: '{}',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (r) {
                            //alert('gfgf');
                            //alert($('#ddlmode').val())
                            var ddlSF = $("[id*=ddlSF]");
                            ddlSF.empty().append('<option  value="---Select---">---Select---</option>');
                            $.each(r.d, function () {
                                ddlSF.append($("<option></option>").val(this['Value']).html(this['Text']));
                            });
                        }
                    });

                    //    $("#btnGo").css("display", "block");

                }

                else if ($('#ddlmode').val() == '2') {
                    //alert('please select customer mode');
                    $.ajax({
                        type: "POST",
                        url: "Customized_Field.aspx/GetChemistsCategory",
                        data: '{}',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (r) {
                            //if (($('#ddlmode').length) == '1') {
                            //alert('gfgf');
                            //alert($('#ddlmode').val())
                            var ddlSF = $("[id*=ddlSF]");
                            ddlSF.empty().append('<option  value="---Select---">---Select---</option>');
                            $.each(r.d, function () {
                                ddlSF.append($("<option></option>").val(this['Value']).html(this['Text']));
                            });
                            //}
                            //else {
                            //    alert('please select customer mode');
                            //}
                        }
                    });

                    //    $("#btnGo").css("display", "block");
                }


                else {

                    $.ajax({
                        type: "POST",
                        url: "Customized_Field.aspx/GetHospitalCategory",
                        data: '{}',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (r) {
                            var ddlSF = $("[id*=ddlSF]");
                            ddlSF.empty().append('<option  value="---Select---">---Select---</option>');
                            $.each(r.d, function () {
                                ddlSF.append($("<option></option>").val(this['Value']).html(this['Text']));
                            });

                        }
                    });
                }

                //});

                //else if (select.value == 3) {
                //    //alert('please select customer mode');
                //    $.ajax({
                //        type: "POST",
                //        url: "Customized_Field.aspx/GetChemistsCategory",
                //        data: '{}',
                //        contentType: "application/json; charset=utf-8",
                //        dataType: "json",
                //        success: function (r) {
                //            //if (($('#ddlmode').length) == '1') {
                //            //alert('gfgf');
                //            //alert($('#ddlmode').val())
                //            var ddlCustomers = $("[id*=ddlSF]");
                //            //ddlCustomers.empty().append('<option  value="0">---Select---</option>');
                //            $.each(r.d, function () {
                //                ddlCustomers.append($("<option></option>").val(this['Value']).html(this['Text']));
                //            });
                //            //}
                //            //else {
                //            //    alert('please select customer mode');
                //            //}
                //        }
                //    });

                //    //    $("#btnGo").css("display", "block");
                //}

                //}
            });


            document.getElementById('lblMax').style.display = "none";
            document.getElementById('txtMax').style.display = "none";
            document.getElementById('chkCal').style.display = "none";
            document.getElementById('chktime').style.display = "none";
            document.getElementById('lblsingle').style.display = "none";
            document.getElementById('ddltable').style.display = "none";
            document.getElementById('lbldoll').style.display = "none";
            // document.getElementById('chkdoll').style.display = "none";
            document.getElementById('ddldoll').style.display = "none";
            document.getElementById('lbltab').style.display = "none";
            document.getElementById('ddltab').style.display = "none";
            //   $('input:text:first').focus();
            //$('input:text').bind("keydown", function (e) {
            //    var n = $("input:text").length;
            //    if (e.which == 13) { //Enter key
            //        e.preventDefault(); //to skip default behavior of the enter key
            //        var curIndex = $('input:text').index(this);
            //        if ($('input:text')[curIndex].attributes['onfocus'].value != "this.style.backgroundColor='LavenderBlush'" && ($('input:text')[curIndex].value == '')) {
            //            $('input:text')[curIndex].focus();
            //        }
            //        else {
            //            var nextIndex = $('input:text').index(this) + 1;

            //            if (nextIndex < n) {
            //                e.preventDefault();
            //                $('input:text')[nextIndex].focus();
            //            }
            //            else {
            //                $('input:text')[nextIndex - 1].blur();
            //                $('#btnSubmit').focus();
            //            }
            //        }
            //    }
            //});
            //$("input:text").on("keypress", function (e) {
            //    if (e.which === 32 && !this.value.length)
            //        e.preventDefault();
            //});


            $('#btnGo').click(function () {
                //alert('ghg');

                var mode = $('#<%=ddlmode.ClientID%> :selected').text();
                if (mode == "---Select---") { alert("Select the mode."); $('#ddlmode').focus(); return false; }
                //alert(mode);
                var field = $('#<%=ddlSF.ClientID%> :selected').text();
                if (field == "---Select---")
                { alert("Select the category."); $('#ddlSF').focus(); return false; }
                //else { alert(field); }


                if ($("#txtnamefield").val() == "") { alert("Enter name of the field."); $('#txtnamefield').focus(); return false; }

                var control = $('#<%=ddlctrl.ClientID%> :selected').text();
                if (control == "---Select---")
                { alert("Select the control."); $('#ddlctrl').focus(); return false; }
                //else { alert(field);}

                if ($("#txtmax").val() == "") { alert("Enter the max length."); $('#txtmax').focus(); return false; }


                var order = $('#<%=ddlorder.ClientID%> :selected').text();
                if (order == "---Select---")
                { alert("Select the order."); $('#ddlorder').focus(); return false; }

                if ($('#rdoman input:checked').length == 0)
                { alert('Select Mandatory'); return false; }

                var sf_Code = document.getElementById('<%=ddlmode.ClientID%>').value;
                var sf_ff = document.getElementById('<%=ddlSF.ClientID%>').value;

                var con = $('#<%=ddlctrl.ClientID%> :selected').text();
                var val = $('#<%=ddlctrl.ClientID%> :selected').val();
                var val2 = $('#<%=ddlctrl.ClientID%> :selected').index();
                var catgory = $('#<%=ddlSF.ClientID%> :selected').text();

                //var contril_value = Session["con"];
                //var userName = "Shekhar Shete";


                if (con == "---Select---") { alert("Select Control."); $('#ddlControl').focus(); return false; }

                if (val == "1" || val == "2" || val == "3") {

                    if ($("#txtMax").val() == "") { alert("Enter Max Length."); $('#txtMax').focus(); return false; }
                }
                else if (val == "8" || val == "9") {
                    var tab = $('#<%=ddltable.ClientID%> :selected').text();
                    if (tab == "---Select---") { alert("Select Master."); $('#ddltable').focus(); return false; }
                }
                else if (val == "11") {
                    var doll = $('#<%=ddldoll.ClientID%> :selected').text();
                    if (doll == "---Select---") { alert("Select Currency."); $('#ddldoll').focus(); return false; }
                }
                else if (val == "12") {
                    var custom = $('#<%=ddltab1.ClientID%> :selected').text();
                        if (custom == "---Select---") { alert("Select the Customized tables."); $('#ddltab1').focus(); return false; }
                    }
            });





        });
    </script>


    <%--<script type="text/javascript" language="javascript">

         $("#ddlMode").change(function () {
             var ddlVal = $("#ddlMode").val();

             if (ddlVal == "0") {
                 $("#ddlState").css("display", "block");
                 $("#ddlDiv").css("display", "none");
                 $("#ddlBrand").css("display", "none");
                 $("#ddlStateChk").css("display", "none");
                 $("#ddlSubDivChk").css("display", "none");
                 $("#ddlBrandChk").css("display", "none");
                 $("#lblState").css("display", "block");
                 $("#lblDiv ").css("display", "none");
                 $("#lblBrand").css("display", "none");
                 $("#lblChkState").css("display", "none");
                 $("#lblChkDiv").css("display", "none");
                 $("#lblChkBrand").css("display", "none");


                 //                     $("#btnSubmit").css("display", "block");
                 $("#btnProceed").css("display", "none");
                 $("#btnClear").css("display", "none");

             }
             else if (ddlVal == "2") {

                 $("#ddlState").css("display", "none");
                 $("#ddlDiv").css("display", "none");
                 $("#ddlBrand").css("display", "block");
                 $("#ddlStateChk").css("display", "none");
                 $("#ddlSubDivChk").css("display", "none");
                 $("#ddlBrandChk").css("display", "none");
                 $("#lblState").css("display", "none");
                 $("#lblDiv ").css("display", "none");
                 $("#lblBrand").css("display", "block");
                 $("#lblChkState").css("display", "none");
                 $("#lblChkDiv").css("display", "none");
                 $("#lblChkBrand").css("display", "none");

                 //                     document.getElementById("btnSubmit").style.visibility = "visible";
                 //                     $("#btnSubmit").css("display", "block");
                 $("#btnProceed").css("display", "none");
                 $("#btnClear").css("display", "none");
             }
             else if (ddlVal == "3") {

                 $("#ddlStateChk").css("display", "block");
                 $("#ddlState").css("display", "none");
                 $("#ddlDiv").css("display", "none");
                 $("#ddlBrand").css("display", "none");

                 $("#ddlSubDivChk").css("display", "block");
                 $("#ddlBrandChk").css("display", "block");
                 $("#lblState").css("display", "none");
                 $("#lblDiv ").css("display", "none");
                 $("#lblBrand").css("display", "none");
                 $("#lblChkState").css("display", "block");
                 $("#lblChkDiv").css("display", "block");
                 $("#lblChkBrand").css("display", "block");

                 //                     $("#btnSubmit").css("display", "none");
                 $("#btnProceed").css("display", "block");
                 $("#btnClear").css("display", "block");

             }
             else if (ddlVal == "1") {

                 $("#ddlDiv").css("display", "block");
                 $("#ddlState").css("display", "none");

                 $("#ddlBrand").css("display", "none");
                 $("#ddlStateChk").css("display", "none");
                 $("#ddlSubDivChk").css("display", "none");
                 $("#ddlBrandChk").css("display", "none");
                 $("#lblState").css("display", "none");
                 $("#lblDiv ").css("display", "block");
                 $("#lblBrand").css("display", "none");
                 $("#lblChkState").css("display", "none");
                 $("#lblChkDiv").css("display", "none");
                 $("#lblChkBrand").css("display", "none");

                 //                     document.getElementById("btnSubmit").style.visibility = "visible";
                 //                     $("#btnSubmit").css("display", "block");
                 $("#btnProceed").css("display", "none");
                 $("#btnClear").css("display", "none");

                 var TypeDel = {};
                 TypeDel.Type = ddlVal;
                 //             GetDropDownVal(TypeDel, ddlVal);

             }


         });
    </script>--%>



    <%--<script type="text/javascript">

        function modeValChange(select) {
            $('#ddlSF').empty();
            //$('#ddlmode').change(function () {
            //var mode_val = $('#ddlmode').text;

            //var sessionvaue = Session["div_code"];
            //var div_code = '<%=Session["div_code"] %>';
            //var id = div_code;
            //if ($('#ddlmode').val() == '1')
            if (select.value == 1) {
                $.ajax({
                    type: "POST",
                    url: "Customized_Field.aspx/GetDoctorsCategory",
                    data: '{}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (r) {
                        //alert('gfgf');
                        //alert($('#ddlmode').val())
                        var ddlCustomers = $("[id*=ddlSF]");
                        ddlCustomers.empty().append('<option  value="0">---Select---</option>');
                        $.each(r.d, function () {
                            ddlCustomers.append($("<option></option>").val(this['Value']).html(this['Text']));
                        });
                    }
                });

                //    $("#btnGo").css("display", "block");

            }

            else if (select.value == 2) {
                //alert('please select customer mode');
                $.ajax({
                    type: "POST",
                    url: "Customized_Field.aspx/GetChemistsCategory",
                    data: '{}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (r) {
                        //if (($('#ddlmode').length) == '1') {
                        //alert('gfgf');
                        //alert($('#ddlmode').val())
                        var ddlCustomers = $("[id*=ddlSF]");
                        ddlCustomers.empty().append('<option  value="0">---Select---</option>');
                        $.each(r.d, function () {
                            ddlCustomers.append($("<option></option>").val(this['Value']).html(this['Text']));
                        });
                        //}
                        //else {
                        //    alert('please select customer mode');
                        //}
                    }
                });

                //    $("#btnGo").css("display", "block");
            }
                //});

            else if (select.value == 3) {
                //alert('please select customer mode');
                $.ajax({
                    type: "POST",
                    url: "Customized_Field.aspx/GetChemistsCategory",
                    data: '{}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (r) {
                        //if (($('#ddlmode').length) == '1') {
                        //alert('gfgf');
                        //alert($('#ddlmode').val())
                        var ddlCustomers = $("[id*=ddlSF]");
                        //ddlCustomers.empty().append('<option  value="0">---Select---</option>');
                        $.each(r.d, function () {
                            ddlCustomers.append($("<option></option>").val(this['Value']).html(this['Text']));
                        });
                        //}
                        //else {
                        //    alert('please select customer mode');
                        //}
                    }
                });

                //    $("#btnGo").css("display", "block");
            }

        }
    </script>--%>
    <%--<script type="text/javascript">
        function showDropTable(select) {


                //if (select.value == 1) {
                $.ajax({
                    type: "POST",
                    url: "Customized_Field.aspx/GetTableCategory",
                    data: '{}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (r) {
                        //alert('gfgf');
                        //alert($('#ddlmode').val())
                        var ddlCustomers = $("[id*=ddlSF]");
                        ddlCustomers.empty().append('<option  value="0">---Select---</option>');
                        $.each(r.d, function () {
                            ddlCustomers.append($("<option></option>").val(this['Value']).html(this['Text']));
                        });
                    }
                });

                //    $("#btnGo").css("display", "block");

            }
        
    </script>--%>


    <script type="text/javascript">
        function showDrop(select) {
            if (select.value == 0) {
                document.getElementById('lblMax').style.display = "none";
                document.getElementById('txtMax').style.display = "none";
                document.getElementById('chkCal').style.display = "none";
                document.getElementById('chktime').style.display = "none";
                document.getElementById('lblsingle').style.display = "none";
                document.getElementById('ddltable').style.display = "none";
                document.getElementById('lbldoll').style.display = "none";
                // document.getElementById('chkdoll').style.display = "none";
                document.getElementById('ddldoll').style.display = "none";
                document.getElementById('lbltab').style.display = "none";
                document.getElementById('ddltab').style.display = "none";
                document.getElementById('ddltab1').style.display = "none";
                document.getElementById('lblrow').style.display = "none";
                document.getElementById('txtrow').style.display = "none";

            }
            else if (select.value == 1 || select.value == 2 || select.value == 3) {
                document.getElementById('lblMax').style.display = "block";
                document.getElementById('txtMax').style.display = "block";
                document.getElementById('chkCal').style.display = "none";
                document.getElementById('chktime').style.display = "none";
                document.getElementById('lblsingle').style.display = "none";
                document.getElementById('ddltable').style.display = "none";
                document.getElementById('lbldoll').style.display = "none";
                // document.getElementById('chkdoll').style.display = "none";
                document.getElementById('ddldoll').style.display = "none";
                document.getElementById('lbltab').style.display = "none";
                document.getElementById('ddltab').style.display = "none";
                document.getElementById('ddltab1').style.display = "none";
                document.getElementById('lblrow').style.display = "none";
                document.getElementById('txtrow').style.display = "none";
            }

            else if (select.value == 4 || select.value == 5) {
                document.getElementById('lblMax').style.display = "none";
                document.getElementById('txtMax').style.display = "none";
                document.getElementById('chkCal').style.display = "block";
                document.getElementById('chktime').style.display = "none";
                document.getElementById('lblsingle').style.display = "none";
                document.getElementById('ddltable').style.display = "none";
                document.getElementById('lbldoll').style.display = "none";
                //  document.getElementById('chkdoll').style.display = "none";
                document.getElementById('ddldoll').style.display = "none";
                document.getElementById('lbltab').style.display = "none";
                document.getElementById('ddltab').style.display = "none";
                document.getElementById('ddltab1').style.display = "none";
                document.getElementById('lblrow').style.display = "none";
                document.getElementById('txtrow').style.display = "none";

            }
            else if (select.value == 6 || select.value == 7) {
                document.getElementById('lblMax').style.display = "none";
                document.getElementById('txtMax').style.display = "none";
                document.getElementById('chkCal').style.display = "none";
                document.getElementById('chktime').style.display = "block";
                document.getElementById('lblsingle').style.display = "none";
                document.getElementById('ddltable').style.display = "none";
                document.getElementById('lbldoll').style.display = "none";
                // document.getElementById('chkdoll').style.display = "none";
                document.getElementById('ddldoll').style.display = "none";
                document.getElementById('ddltab1').style.display = "none";
                document.getElementById('lblrow').style.display = "none";
                document.getElementById('txtrow').style.display = "none";

            }
            else if (select.value == 8 || select.value == 9) {
                document.getElementById('lblMax').style.display = "none";
                document.getElementById('txtMax').style.display = "none";
                document.getElementById('chkCal').style.display = "none";
                document.getElementById('chktime').style.display = "none";
                document.getElementById('lblsingle').style.display = "block";
                document.getElementById('ddltable').style.display = "block";
                document.getElementById('lbldoll').style.display = "none";
                //  document.getElementById('chkdoll').style.display = "none";
                document.getElementById('ddldoll').style.display = "none";
                document.getElementById('lbltab').style.display = "none";
                document.getElementById('ddltab').style.display = "none";
                document.getElementById('ddltab1').style.display = "none";
                document.getElementById('lblrow').style.display = "none";
                document.getElementById('txtrow').style.display = "none";

            }
            else if (select.value == 10) {
                document.getElementById('lblMax').style.display = "none";
                document.getElementById('txtMax').style.display = "none";
                document.getElementById('chkCal').style.display = "none";
                document.getElementById('chktime').style.display = "none";
                document.getElementById('lblsingle').style.display = "none";
                document.getElementById('ddltable').style.display = "none";
                document.getElementById('lbldoll').style.display = "none";
                // document.getElementById('chkdoll').style.display = "none";
                document.getElementById('ddldoll').style.display = "none";
                document.getElementById('lbltab').style.display = "none";
                document.getElementById('ddltab').style.display = "none";
                document.getElementById('ddltab1').style.display = "none";
                document.getElementById('lblrow').style.display = "none";
                document.getElementById('txtrow').style.display = "none";

            }
            else if (select.value == 11) {
                document.getElementById('lblMax').style.display = "none";
                document.getElementById('txtMax').style.display = "none";
                document.getElementById('chkCal').style.display = "none";
                document.getElementById('chktime').style.display = "none";
                document.getElementById('lblsingle').style.display = "none";
                document.getElementById('ddltable').style.display = "none";
                document.getElementById('lbldoll').style.display = "block";
                //  document.getElementById('chkdoll').style.display = "block";
                document.getElementById('ddldoll').style.display = "block";
                document.getElementById('lbltab').style.display = "none";
                document.getElementById('ddltab').style.display = "none";
                document.getElementById('ddltab1').style.display = "none";
                document.getElementById('lblrow').style.display = "none";
                document.getElementById('txtrow').style.display = "none";

            }
            else if (select.value == 12 || select.value == 13) {
                document.getElementById('lblMax').style.display = "none";
                document.getElementById('txtMax').style.display = "none";
                document.getElementById('chkCal').style.display = "none";
                document.getElementById('chktime').style.display = "none";
                document.getElementById('lblsingle').style.display = "none";
                document.getElementById('ddltable').style.display = "none";
                document.getElementById('lbldoll').style.display = "none";
                //  document.getElementById('chkdoll').style.display = "block";
                document.getElementById('ddldoll').style.display = "none";
                document.getElementById('lbltab').style.display = "block";
                document.getElementById('ddltab').style.display = "none";
                document.getElementById('ddltab1').style.display = "block";
                document.getElementById('lblrow').style.display = "none";
                document.getElementById('txtrow').style.display = "none";

            }

            else if (select.value == 14) {
                document.getElementById('lblMax').style.display = "none";
                document.getElementById('txtMax').style.display = "none";
                document.getElementById('chkCal').style.display = "none";
                document.getElementById('chktime').style.display = "none";
                document.getElementById('lblsingle').style.display = "none";
                document.getElementById('ddltable').style.display = "none";
                document.getElementById('lbldoll').style.display = "none";
                //  document.getElementById('chkdoll').style.display = "block";
                document.getElementById('ddldoll').style.display = "none";
                document.getElementById('lbltab').style.display = "none";
                document.getElementById('ddltab').style.display = "none";
                document.getElementById('ddltab1').style.display = "none";
                document.getElementById('lblrow').style.display = "block";
                document.getElementById('txtrow').style.display = "block";

            }

            //if (select.value == 1) {

            $('#ddltab1').empty();
            $.ajax({

                type: "POST",
                url: "Customized_Field.aspx/GetTableCategory",
                data: '{}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (r) {
                    //alert('gfgf');
                    //alert($('#ddlmode').val())
                    var ddltab1 = $("[id*=ddltab1]");
                    ddltab1.empty().append('<option  value="0">---Select---</option>');
                    $.each(r.d, function () {
                        ddltab1.append($("<option></option>").val(this['Value']).html(this['Text']));
                    });
                }
            });
        }
    </script>


    <script language="javascript" type="text/javascript">
        function popUp(act_id, act_name) {
            strOpen = "Dynamic_Activity_Preview.aspx?Act_Id=" + act_id + "&Act_Name=" + act_name
            window.open(strOpen, 'popWindow', 'toolbar=0,scrollbars=1,location=0,statusbar=1,menubar=0,resizable=1,width=400,height=600,left = 0,top = 0');
        }
    </script>

</head>
<body>
    <form id="form1" runat="server">
        <%--<script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>--%>

        <%--<script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>--%>
        <%--<script type="text/javascript" src="../JsFiles/ModeValidation.js"></script>--%>
        <div>
            <ucl:Menu ID="menu1" runat="server" />

            <asp:Panel ID="pnl" runat="server">

                <table width="80%">
                    <tr>
                        <td style="width: 12%" />
                        <td>

                            <asp:Button ID="btnCustomized" runat="server" CssClass="BUTTON" Text="Customized Master" Width="120px" OnClick="btnCustomized_Click"
                                Height="25px" />&nbsp;
                        </td>
                        <td></td>
                    </tr>
                </table>
            </asp:Panel>
            <span id="menu1_lblHeading" class="under" style="color: #8A2EE6; font-family: Verdana; font-weight: bold; text-transform: capitalize; font-size: large; text-align: center;">
                <br />
            </span>
            <br />

            <table cellpadding="0" cellspacing="5" style="margin-left: 377px; width: 39%">

                <%-- <tr>
                    <td colspan="4" align="left" style="border: 1px solid; background-color: #7AA3CC; width: 600px">
                        <asp:Label ID="Label1" runat="server" Text="  Customized Field - Customer category wise" Font-Size="14px"
                            Font-Names="Verdana" ForeColor="White"></asp:Label>
                    </td>
                </tr>--%>
                <tr>
                    <td class="auto-style10"></td>
                    <td></td>
                </tr>
                <tr>
                    <td class="auto-style10"></td>
                    <td></td>
                </tr>
                <tr>
                    <td align="left" style="padding-bottom: 10px; padding-right: 10px;" class="auto-style10">
                        <asp:Label ID="lblmode" runat="server" SkinID="lblMand"
                            Text="Mode"></asp:Label>
                    </td>

                    <%--     <td align="left" style="padding-bottom: 10px; padding-right: 10px;" class="auto-style2">
                            <asp:DropDownList ID="ddlmode" runat="server" SkinID="ddlRequired"
                                AutoPostBack="false" Height="24px" Width="130px" onchange="ChangeValAgainstCategory(this)">
                                <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
                                <asp:ListItem Value="1">Customers</asp:ListItem>
                                <asp:ListItem Value="2">Chemists</asp:ListItem>
                                <asp:ListItem Value="3">Hospitals(Institution)</asp:ListItem>
                            </asp:DropDownList>

                        </td> --%>
                    <td align="left" style="padding-bottom: 10px; padding-right: 270px;" class="auto-style2">
                        <asp:DropDownList ID="ddlmode" runat="server" SkinID="ddlRequired"
                            AutoPostBack="false" Height="28px" Width="180px" Font-Size="Larger">
                            <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
                            <asp:ListItem Value="1">Customers</asp:ListItem>
                            <asp:ListItem Value="2">Chemists</asp:ListItem>
                            <asp:ListItem Value="3">Hospitals(Institution)</asp:ListItem>
                        </asp:DropDownList>
                        <%-- <select id="ddlmode" name="ddlmode" runat="server" onchange="modeValChange(this)" autopostback="false">
                                <option value="---Select---"></option>
                                <option value="1">Customers</option>
                                <option value="2">Chemists</option>
                                <option value="3">Hospitals(Institution)</option>
                            </select>--%>
                    </td>
                </tr>
                <tr>
                    <td align="left" style="padding-bottom: 10px; padding-right: 10px;" class="auto-style7">
                        <asp:Label ID="lblField" runat="server" Text="Category" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" style="padding-bottom: 10px; padding-right: 10px;" class="auto-style5">
                        <%--<asp:TextBox ID="txtsearch" runat="server" CssClass="TEXTAREA" SkinID="MandTxtBox"></asp:TextBox>--%>

                        <asp:DropDownList ID="ddlSF" runat="server" ClientIDMode="Static" SkinID="ddlRequired" Height="28px" Width="180px" Font-Size="8pt">
                            <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
                        </asp:DropDownList>
                        <%--<select id="ddlSF" name="ddlSF" runat="server">
                                <option value="---Select---"></option>
                            </select>--%>
                        <img src="http://localhost:35941/Images/loading/loading19.gif" style="display: none;" id="loaderSearch" />
                        <span id="SPl"
                            style="font-family: Verdana; color: Red; font-weight: bold; display: none; width: 200px">Please Wait....</span>

                    </td>
                    <%--<td align="left" style="padding-bottom: 10px; padding-right: 10px;" class="auto-style1">
                            &nbsp;</td>--%>
                </tr>

            </table>

            <br />
            <%--  <div>
                    <asp:Label ID="lbltitle" runat="server" SkinID="lblMand" Style="font-size: large; font-weight: bold; color: blueviolet; font-size: x-large" Text="Custom Fields"></asp:Label><br />
                    <br />

                </div>--%>
            <center>
                <table cellpadding="0" cellspacing="5" width="50%">

                    <tr>
                        <td colspan="4" align="left" style="border: 1px solid; background-color: #7AA3CC;">
                            <asp:Label ID="lbltitle" runat="server" Text="  Custom Fields" Font-Size="14px"
                                Font-Names="Verdana" ForeColor="White"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style9"></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td class="auto-style9"></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td align="left" style="padding-bottom: 10px; padding-right: 10px;" class="auto-style9">
                            <asp:Label ID="lblnamefield" runat="server" SkinID="lblMand"
                                Text="Name of the field"></asp:Label></td>
                        <td>
                            <asp:TextBox ID="txtnamefield" runat="server" CssClass="TEXTAREA" SkinID="MandTxtBox" Width="474px" Height="24px"></asp:TextBox></td>
                    </tr>
                    <tr>
                        <td align="left" style="padding-bottom: 10px; padding-right: 10px;" class="auto-style9">
                            <asp:Label ID="lblctrl" runat="server" SkinID="lblMand"
                                Text="Control"></asp:Label></td>
                        <td align="left">
                            <%--<select id="ddlctrl" name="ddlctrl" runat="server" onblur="this.style.backgroundColor='White'"
                                onfocus="this.style.backgroundColor='#E0EE9D'"  tabindex="2" style="FONT-SIZE: 8pt; COLOR: black; FONT-FAMILY: Verdana; height: 21px; width: 216px;" onchange="showDrop(this)">
                                <option value="---Select---"></option>
                            </select>--%>
                            <%-- <select id="ddlctrl" name="ddlctrl" runat="server" onchange="showDrop(this)" autopostback="false">
                                <option value="---Select---"></option>
                            </select>--%>
                            <select id="ddlctrl" runat="server" onblur="this.style.backgroundColor='White'"
                                onfocus="this.style.backgroundColor='#E0EE9D'" name="form_select" tabindex="2" style="font-size: 8pt; color: black; font-family: Verdana; height: 28px" onchange="showDrop(this)">
                                <option value="---Select---"></option>
                            </select>
                            <%--<asp:DropDownList runat="server" id="ddlctrl"><asp:ListItem Value="0" Text="---Select---"></asp:ListItem></asp:DropDownList>--%>
                            <div style="float: right">
                                <asp:Label ID="lblorder" runat="server" SkinID="lblMand"
                                    Text="Order By"></asp:Label>
                                <asp:DropDownList ID="ddlorder" runat="server" onblur="this.style.backgroundColor='White'"
                                    onfocus="this.style.backgroundColor='#E0EE9D'" SkinID="ddlRequired" TabIndex="2" Height="17px" Width="87px">
                                </asp:DropDownList>
                            </div>
                        </td>

                    </tr>
                    <%-- <tr>
                        <td align="left" style="padding-bottom: 10px; padding-right: 10px;" class="auto-style9">
                            <asp:Label ID="lblorder" runat="server" SkinID="lblMand"
                                Text="Order By"></asp:Label></td>
                        <td align="left">

                            <asp:DropDownList ID="ddlorder" runat="server" onblur="this.style.backgroundColor='White'"
                                onfocus="this.style.backgroundColor='#E0EE9D'" SkinID="ddlRequired" TabIndex="2" Height="17px" Width="87px">
                            </asp:DropDownList>
                        </td>
                    </tr>--%>
                    <tr>
                        <td align="left" style="padding-bottom: 10px; padding-right: 10px;" class="auto-style9">
                            <asp:Label ID="lblman" runat="server" Text="Mandatory"
                                SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">

                            <asp:RadioButtonList ID="rdoman" runat="server" RepeatDirection="Horizontal"
                                Font-Bold="true">
                                <asp:ListItem Value="1">Yes</asp:ListItem>
                                <asp:ListItem Value="0">No</asp:ListItem>
                            </asp:RadioButtonList>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style9"></td>
                        <td>
                            <%--<asp:Button runat="server" ID="btnGo" Text="SAVE" Width="62px" CssClass="BUTTON" />--%>
                        </td>
                    </tr>

                    <tr>
                        <td align="left" class="stylespc" style="width: 100px">
                            <asp:Label ID="lblMax" runat="server" SkinID="lblMand" CssClass="none">Max Length</asp:Label>


                            <asp:Label ID="lblrow" runat="server" SkinID="lblMand" CssClass="none">No of Rows</asp:Label>

                            <asp:Label ID="lblsingle" runat="server" SkinID="lblMand" CssClass="none">Select Master</asp:Label>
                            <asp:Label ID="lbldoll" runat="server" SkinID="lblMand" CssClass="none">Currency</asp:Label>
                            <asp:Label ID="lbltab" runat="server" SkinID="lblMand" CssClass="none">Select Table</asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:TextBox ID="txtMax" runat="server" Width="50" CssClass="none" SkinID="MandTxtBox" MaxLength="6"></asp:TextBox>
                            <asp:TextBox ID="txtrow" runat="server" Width="50" CssClass="none" SkinID="MandTxtBox" MaxLength="6"></asp:TextBox>

                            <asp:Label runat="server" ID="chkCal" CssClass="none" Style="font-size: 8pt; color: black; font-family: Verdana;">
                             
                                <input type="checkbox" id="chk"  checked="checked" />Calender</asp:Label>

                            <asp:Label runat="server" ID="chktime" CssClass="none" Style="font-size: 8pt; color: black; font-family: Verdana;">
                    
                                <input type="checkbox" id="chk2"  checked="checked" />H:M</asp:Label>





                            <select id="ddltable" runat="server" onblur="this.style.backgroundColor='White'"
                                onfocus="this.style.backgroundColor='#E0EE9D'" name="form_select" tabindex="2" style="font-size: 8pt; color: black; font-family: Verdana; height: 28px; display: none">
                                <option value="0">--Select Master--</option>
                                <option value="1">Product Brand</option>
                                <option value="2">Product</option>
                                <option value="3">Customer</option>
                                <option value="4">Chemist</option>
                                <option value="5">Stockist/Distributor</option>
                                <option value="6">Input</option>
                                <option value="7">Sub Division</option>
                                <option value="8">Campaign</option>
                                <option value="9">Institution</option>

                            </select>
                            <div>

                                <%--<asp:Label runat="server" ID="chkdoll" CssClass="none" style="FONT-SIZE: 8pt;COLOR: black;FONT-FAMILY: Verdana;">
                    
                          <input type="checkbox" id="chkd"  checked="checked" /></asp:Label>--%>

                                <select id="ddldoll" runat="server" onblur="this.style.backgroundColor='White'"
                                    onfocus="this.style.backgroundColor='#E0EE9D'" name="form_select" style="font-size: 8pt; color: black; font-family: Verdana; height: 28px; display: none">
                                    <option value="0">---Select---</option>
                                    <option value="Rs">Rs</option>
                                    <option value="Dollar">Dollar</option>
                                    <option value="Euro">Euro</option>
                                    <option value="Yen">Yen</option>

                                </select>
                                <select id="ddltab" runat="server" onblur="this.style.backgroundColor='White'"
                                    onfocus="this.style.backgroundColor='#E0EE9D'" name="form_select" tabindex="2" style="font-size: 8pt; color: black; font-family: Verdana; height: 28px; display: none" onchange="showDropTable(this)">
                                    <option value="0">---Select---</option>
                                    <option value="1">test</option>
                                    <option value="2">Status</option>
                                    <option value="3">Total number of people expected</option>

                                </select>
                                <asp:DropDownList runat="server" ID="ddltab1" ClientIDMode="Static" SkinID="ddlRequired" Height="28px" Width="180px" Font-Size="8pt">
                                    <asp:ListItem Value="0">---Select---</asp:ListItem>
                                </asp:DropDownList>


                            </div>


                        </td>
                    </tr>


                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="Label1" runat="server" Text="Table Group" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">

                            <asp:DropDownList ID="ddlGroup" runat="server" onblur="this.style.backgroundColor='White'"
                                onfocus="this.style.backgroundColor='#E0EE9D'" SkinID="ddlRequired" TabIndex="2">
                            </asp:DropDownList>
                        </td>

                    </tr>



                </table>
                <div align="center">
                    <asp:Button ID="btnGo" runat="server" Text="SAVE" Width="62px" CssClass="BUTTON" OnClick="btnGo_Click" />

                    &nbsp;&nbsp;&nbsp;

                   <%-- <asp:Button ID="btntable" runat="server" CssClass="BUTTON" BackColor="LightGreen" Text="Customized Master" Width="120px"
                            Height="25px" onclick="" />--%>
                </div>

                <br />
                <asp:HiddenField ID="hidCreateID" runat="server" />


                <%--<div>
                    <asp:GridView ID="gvcustom" runat="server" AutoGenerateColumns="false">
                        <Columns>
                            <asp:BoundField DataField="Sl_no"/ HeaderText="S.No"/>
                            <asp:BoundField DataField="Type"/ HeaderText="Mode"/>
                            <asp:BoundField DataField="Type"/ HeaderText="Category"/>
                            <asp:BoundField DataField="Activity_SlNo"/ HeaderText="Fields"/>
                        </Columns>

                    </asp:GridView>
                </div>--%>



                <br />
                <div class="loading" align="center">
                    Loading. Please wait.ait.<br />
                    <br />
                    <img src="../Images/loader.gif" alt="" />
                </div>
                <br />
                <%--<asp:GridView ID="gvcustom" runat="server"  AutoGenerateColumns="False" CellPadding="4" ForeColor="#333333" GridLines="None" Height="152px" Width="451px" >
                    <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                    <Columns>
                        <asp:BoundField DataField="Sl_no" HeaderText="S.No" />
                        <asp:BoundField DataField="Type" HeaderText="Mode" />
                        <asp:BoundField DataField="Type" HeaderText="Category" />
                        <asp:BoundField DataField="Activity_SlNo" HeaderText="Fields" />
                        <asp:BoundField HeaderText="Preview" />
                        <asp:TemplateField>
                            <ItemTemplate>
                                <asp:LinkButton ID="lnkSelect" Text="Click here to view" runat="server" ></asp:LinkButton>
                            </ItemTemplate>
                        
                        </asp:TemplateField>
                    </Columns>

                   

                </asp:GridView>--%>
                <br />

                <asp:GridView ID="gvcustom" runat="server" Width="85%" HorizontalAlign="Center" GridLines="None" AutoGenerateColumns="false" CssClass="mGrid" AlternatingRowStyle-CssClass="alt" EmptyDataText="No Records Found">
                    <HeaderStyle Font-Bold="False" />
                    <SelectedRowStyle BackColor="BurlyWood" />
                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                    <Columns>

                        <asp:TemplateField HeaderText="S.No" ItemStyle-Width="5" HeaderStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <%--  <asp:TemplateField HeaderText="Act_Id" Visible="false">
                            <ItemTemplate>
                                <asp:Label ID="lblAct_Id" runat="server" Text='<%#  Bind("Sl_no")  %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                        <%-- <asp:TemplateField HeaderText="Create_Id" Visible="false">
                            <ItemTemplate>
                                <asp:Label ID="lblCreate" runat="server" Text='<%#Eval("Sl_no")%>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                        <asp:TemplateField HeaderText="Mode" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="20" HeaderStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblType" runat="server" Text='<%# Bind("Mode") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Category" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="100" HeaderStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblcatgory" runat="server" Text='<%# Bind("Cat_Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Fields" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="15" HeaderStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblMan" runat="server" Text='<%# Bind("FieldCount") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <%--  <asp:TemplateField HeaderText="Active" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="40" Visible="false">
                            <ItemTemplate>
                                <asp:Label ID="lblact" runat="server" Text='<%# Bind("Active_Flag") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>--%>


                        <asp:TemplateField HeaderText="Preview" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="20" HeaderStyle-HorizontalAlign="Center">
                            <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True"></ControlStyle>
                            <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                            <ItemTemplate>
                                <asp:LinkButton ID="lnkPrevie" runat="server" CausesValidation="False" Text='Click here to view'
                                    OnClientClick='<%# "return popUp(\"" + Eval("Cat_code") + "\",\"" + Eval("Mode")  + "\");" %>'>
                                </asp:LinkButton>
                                <%--<asp:LinkButton ID="lnkview" runat="server" CommandArgument='<%# Eval("Sl_no") %>'
                                    CommandName="View"> Click here to view
                                </asp:LinkButton>--%>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <%-- <asp:TemplateField HeaderText="Edit" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="20" HeaderStyle-HorizontalAlign="Center">
                            <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True"></ControlStyle>
                            <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                            <ItemTemplate>
                                <asp:LinkButton ID="lnkEdit" runat="server" CommandArgument='<%# Eval("Sl_no") %>'
                                    CommandName="Edit">Edit
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                        <%--    <asp:TemplateField HeaderText="Deactivate" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="15" HeaderStyle-HorizontalAlign="Center">
                            <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True"></ControlStyle>
                            <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                            <ItemTemplate>
                                <asp:LinkButton ID="lnkDeactivate" runat="server" CommandArgument='<%# Eval("Sl_no")  + ";" +Eval("Active_Flag")%>'
                                    CommandName="Deactivate">Deactivate
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                        <%-- <asp:TemplateField HeaderText="Existing Order" ItemStyle-Width="6%" ItemStyle-HorizontalAlign="Center" HeaderStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblexist" runat="server" Text='<%# Bind("Order_by") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                        <%--  <asp:TemplateField HeaderText="New Order" ItemStyle-Width="6%" ItemStyle-HorizontalAlign="Center" HeaderStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:TextBox ID="txtSlNo" runat="server" onkeypress="CheckNumeric(event);" MaxLength="3" Width="60%" SkinID="MandTxtBox"></asp:TextBox>
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                    </Columns>
                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                </asp:GridView>
            </center>
        </div>
    </form>
</body>
</html>
