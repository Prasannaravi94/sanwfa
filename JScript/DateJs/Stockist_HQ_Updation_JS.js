

function S_HQ_Name() {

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

    window.setTimeout(function () {

        $.ajax({
            type: "POST",
            url: "Stockist_HQ_Updation.aspx/BindStockist_Data",
            data: '{objStockist:' + JSON.stringify(FData) + '}',
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            beforesend: $("#loading").show(),
            success: function (data) {

                if (data.d.length > 0) {

                    $("#tblRecord").hide();
                    $("#tblStockist").show();
                    $("#btnUpdate").show();

                    var str = "";
                    var rows = '<thead class="thead-inverse" style="background-color:#045656"><tr>';
                    rows += '<th scope="row">S.No</th>';
                    rows += '<th scope="row">Stockist Name</th>';
                    rows += '<th scope="row">ERP Code</th>';
                    rows += '<th scope="row">HQ Name</th>';
                    rows += '</tr></thead>';
                    rows += '<tbody>';

                    for (var i = 0; i < data.d.length; i++) {

                        str += data.d[i].HQ_Name + "/";

                        var SNo = i + 1;

                        var ERPCode;

                        rows += '<tr>';
                        rows += '<td>' + SNo + '</td>';
                        rows += '<td style="display:none">' + data.d[i].Stock_Code + '</td>';
                        rows += '<td>' + data.d[i].Stock_Name + '</td>';

                        if (data.d[i].ERPCode == "") {

                            ERPCode = "";
                        }
                        else {
                            ERPCode = data.d[i].ERPCode;
                        }

                        rows += '<td><input class="form-control" style="width:70%" type=text onkeypress=CheckNumeric(event); value=' + ERPCode + '></td>';
                        // rows += '<td style="width:150px">' + data.d[i].HQ_Name + '</td>';
                        rows += '<td><select id="ddlPoolName_' + i + '" class="custom-select"></select></td>';
                        var ID = "ddlPoolName_" + i;
                        Bind_Stockist_HQ(data.d[i].HQ_Name, ID);
                        //DDl_Hq(data.d[i].HQ_Name, ID);

                        rows += '</tr>';
                    }

                    rows += '</tbody>';
                    $("#tblStockist").html(rows);

                }

                else {
                    $("#tblRecord").show();
                    $("#tblStockist").hide();
                }

                //  $("#shader").fadeOut();

            },
            error: function (result) {

                alert("Error");

                //  $("#shader").fadeOut();
                $("#tblRecord").hide();
                $("#tblStockist").hide();
            }
        });
    }, 1500);

}


function HQ_Validation() {

    var ShortName = $("#txtPool_Sname").val();
    var Name = $("#txtPool_Name").val();

    if (ShortName == "") {
        var txt = "Please Enter Short Name";
        alert(txt);
        return false;
    }
    else if (Name == "") {
        var txt = "Please Enter Name";
        alert(txt);
        return false;
        //createCustomAlert(txt);
    }
    else {
        return true;
    }
}

function Clear() {
    $("#txtPool_Sname").val("");
    $("#txtPool_Name").val("");
}


function Validation() 
{
    $("#tblStockist tr:gt(0)").each(function () 
    {

        var this_row = $(this);
        var HQName = $(this).find("select option:selected").text();

        if (HQName == "--Select--") {
            createCustomAlert("Please Select HQ Name");
            return false;
        }

    });

    return true;

}


function Bind_Stockist_HQ(StrHQ, Id) {

    $.ajax({

        type: "POST",
        contentType: "application/json; charset=utf-8",
        url: "Stockist_HQ_Updation.aspx/bindHQName",
        data: "{}",
        dataType: "json",
        success: function (result) {

            $('#' + Id + '').empty();
            // $('#ddlPoolName').append("<option value='0'>--Select--</option>");
            $.each(result.d, function (key, value) {
                $("#" + Id + "").append($("<option></option>").val(value.PoolId).html(value.Name));

            });

            $("#" + Id + " option:contains(" + StrHQ + ")").attr('selected', 'selected');

            //$(".ddlHQ > [value=35]").attr("selected", "true");

        },
        error: function ajaxError(result) {
            alert("Error");
        }

    });


}


$(document).ready(function () {

    $("#btnUpdate").hide();

    $("#tblRecord").hide();

    $("#shader").fadeOut();

    $("#ddlFieldForce").change(function () {

        // $("#tblStockist").html("");

        $("#shader").fadeIn();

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

        window.setTimeout(function () {

            $.ajax({
                type: "POST",
                url: "Stockist_HQ_Updation.aspx/BindStockist_Data",
                data: '{objStockist:' + JSON.stringify(FData) + '}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforesend: $("#loading").show(),
                success: function (data) {

                    if (data.d.length > 0) {

                        $("#tblRecord").hide();
                        $("#tblStockist").show();
                        $("#btnUpdate").show();

                        var str = "";
                        var rows = '<thead class="thead-inverse" style="background-color:#045656"><tr>';
                        rows += '<th scope="row">S.No</th>';
                        rows += '<th scope="row">Stockist Name</th>';
                        rows += '<th scope="row">ERP Code</th>';
                        rows += '<th scope="row">HQ Name</th>';
                        rows += '</tr></thead>';
                        rows += '<tbody>';

                        for (var i = 0; i < data.d.length; i++) {

                            str += data.d[i].HQ_Name + "/";

                            var SNo = i + 1;

                            var ERPCode;

                            rows += '<tr>';
                            rows += '<td>' + SNo + '</td>';
                            rows += '<td style="display:none">' + data.d[i].Stock_Code + '</td>';
                            rows += '<td>' + data.d[i].Stock_Name + '</td>';

                            if (data.d[i].ERPCode == "") {

                                ERPCode = "";
                            }
                            else {
                                ERPCode = data.d[i].ERPCode;
                            }

                            rows += '<td><input class="form-control" style="width:70%" type=text onkeypress=CheckNumeric(event); value=' + ERPCode + '></td>';
                            // rows += '<td style="width:150px">' + data.d[i].HQ_Name + '</td>';
                            rows += '<td><select id="ddlPoolName_' + i + '" class="custom-select"></select></td>';
                            var ID = "ddlPoolName_" + i;
                            Bind_Stockist_HQ(data.d[i].HQ_Name, ID);
                            //DDl_Hq(data.d[i].HQ_Name, ID);

                            rows += '</tr>';
                        }

                        rows += '</tbody>';
                        $("#tblStockist").html(rows);

                    }

                    else {
                        $("#tblRecord").show();
                        $("#tblStockist").hide();
                    }

                    $("#shader").fadeOut();

                },
                error: function (result) {

                    alert("Error");

                    $("#shader").fadeOut();
                    $("#tblRecord").hide();
                    $("#tblStockist").hide();
                }
            });
        }, 1500);

    });
    
    $("#btnUpdate").click(function (e) 
    {

        var arrayOfValues = [];

        if (Validation() === true) {

            $("#tblStockist tr:gt(0)").each(function () {

                var this_row = $(this);
                var StockCode = $.trim(this_row.find('td:eq(1)').html());
                var StockName = $.trim(this_row.find('td:eq(2)').html());
                var ERPCode = $(this).find("input:text").val();
                var HQName = $(this).find("select option:selected").text();
                var UserData = StockCode + "," + StockName + "," + ERPCode + "," + HQName;

                arrayOfValues.push(UserData);

            }).get();

            $.ajax({

                type: "POST",
                url: "Stockist_HQ_Updation.aspx/Update_Stockist",
                data: '{objStock:' + JSON.stringify(arrayOfValues) + '}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (data) {
                    createCustomAlert("Stockist Updated Successfully");
                },
                error: function (result) {
                    createCustomAlert(" Error");
                }

            });

        }

        e.preventDefault();

    });


    Clear();

    $("#btnOk").click(function (e) {

        if (HQ_Validation() === true) {

            var ShortName = $("#txtPool_Sname").val();
            var Name = $("#txtPool_Name").val();

            var StockistData = {};

            StockistData.Sname = ShortName;
            StockistData.Name = Name;

            $.ajax({

                type: "POST",
                url: "Stockist_HQ_Updation.aspx/AddStockistData",
                data: '{SData:' + JSON.stringify(StockistData) + '}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (data) {

                    var PoolID = data.d;

                    if (PoolID == 1) {
                        var txt = "Stockist HQ added successfully";
                        alert(txt);
                    }
                    else if (PoolID == -2) {

                        var txt = "Stockist Name Already Exists";
                        alert(txt);

                    }
                    else if (PoolID == -3) {
                        var txt = "Stockist Short Name Already Exists";
                        alert(txt);
                    }

                    Clear();
                    // Bind_HQ_Name();

                    S_HQ_Name();

                },
                error: function (result) {

                    var txt = "Error";
                    alert(txt);
                }

            });
        }

        e.preventDefault();

    });


 });