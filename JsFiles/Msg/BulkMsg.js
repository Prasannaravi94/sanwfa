var MSG_SfCode = "";
var MSG_SfType = "";
var MSG_DivCode = "";
var MSG_CalRate = "";
var rows = [];
var count = '';
var tableDoc = '';
var tableDocSel = '';
var MSG_View = "";
var arrSelection = [];

$(document).ready(function () {
    $(document).ajaxStart(function () {
        $('#loader').css("display", "block")
    })['ajaxStop'](function () {
        $('#loader').css("display", "none")
    });

    MSG_SfCode = $('#MSG_SfCode').val();
    MSG_SfType = $('#MSG_SfType').val();
    MSG_DivCode = $('#MSG_DivCode').val();
    MSG_CalRate = $('#MSG_CalRate').val();

    bsCustomFileInput.init()

    $('#dvMail').hide();
    $('#dvWP').hide();

    if (MSG_SfType == '2' || MSG_SfType == '3') {
        BindField_Force_DDL();
    } else {
        var usr = $('#ctl15_LblUser').text();
        usr = usr.replace('Welcome ', '');
        $('#ddlFieldForce').empty();
        $('#ddlFieldForce').append('<option value=\'0\'>---Select---</option>');
        $("#ddlFieldForce").append($("<option/>").val(MSG_SfCode).text(usr));
        $('#ddlFieldForce').val(MSG_SfCode);
        $('#ddlFieldForce').attr('disabled', true);
        $("#ddlFieldForce").selectpicker("refresh");
        $("#ddlFieldForce").trigger("change");
    };

    $("#txtEditorMSG").Editor();

    $("#txtEditorMail").Editor({
        'insert_link': false,
        'unlink': false,
        'insert_img': false,
        'block_quote': false,
        'source': false,
        'print': false,
        'insert_table': false,
        'togglescreen': false
    });

    $("#txtEditorWA").Editor();

    $('#btnSend').click(function (e) {
        $(document).ajaxStart(function () {
            $('#loader').css("display", "block")
        })['ajaxStop'](function () {
            $('#loader').css("display", "none")
        });

        if (MSG_View == "MSG") {
            if (ValidationMSG() === true) {
                SendMessage(e);
            }
        }
        if (MSG_View == "Mail") {
            if (ValidationMail() === true) {
                SendMail(e);
            }
        }
        if (MSG_View == "WA") {
            if (ValidationWA() === true) {
                SendWhatsApp(e);
            }
        }

        e.preventDefault();
    });

    $('#FileUpload').change(function () {
        var fp = $("#FileUpload");
        var lg = fp[0].files.length; // get length
        var items = fp[0].files;
        var fileSize = 0;

        if (lg > 0) {
            for (var i = 0; i < lg; i++) {
                fileSize = fileSize + items[i].size; // get file size
            }
            if (fileSize > 20971520) {
                $.alert('File size should not be more than 20 MB!', 'Alert!');
                $('#FileUpload').val('');
                $('.custom-file-label').text('Select File(s) for attachment');
                return false;
            }
        }
    });

    $('#WAFile').change(function () {
        var fp = $("#WAFile");
        var lg = fp[0].files.length; // get length
        var items = fp[0].files;
        var fileSize = 0;

        if (lg > 0) {
            for (var i = 0; i < lg; i++) {
                fileSize = fileSize + items[i].size; // get file size
            }
            if (fileSize > 20971520) {
                $.alert('File size should not be more than 20 MB!', 'Alert!');
                $('#WAFile').val('');
                $('.custom-file-label').text('Select File(s) for attachment');
                return false;
            }
        }
    });

    $('#btnMessage').click(function (e) {
        MSG_View = "MSG";
        $(this).addClass("active");
        $("#btnMail").removeClass("active");
        $("#btnWhatsApp").removeClass("active");

        if ($(this).hasClass("btn-light")) {
            $(this).addClass("btn-primary").removeClass("btn-light");
            $("#btnMail").addClass("btn-light").removeClass("btn-primary");
            $("#btnWhatsApp").addClass("btn-light").removeClass("btn-primary");
        }

        $('#dvMsg').show();
        $('#dvMail').hide();
        $('#dvWP').hide();

        e.preventDefault();
    });

    $('#btnMail').click(function (e) {
        MSG_View = "Mail";
        $(this).addClass("active");
        $("#btnMessage").removeClass("active");
        $("#btnWhatsApp").removeClass("active");

        if ($(this).hasClass("btn-light")) {
            $(this).addClass("btn-primary").removeClass("btn-light");
            $("#btnMessage").addClass("btn-light").removeClass("btn-primary");
            $("#btnWhatsApp").addClass("btn-light").removeClass("btn-primary");
        }

        $('#dvMsg').hide();
        $('#dvMail').show();
        $('#dvWP').hide();

        e.preventDefault();
    });

    $('#btnWhatsApp').click(function (e) {
        MSG_View = "WA";
        $(this).addClass("active");
        $("#btnMessage").removeClass("active");
        $("#btnMail").removeClass("active");

        if ($(this).hasClass("btn-light")) {
            $(this).addClass("btn-primary").removeClass("btn-light");
            $("#btnMessage").addClass("btn-light").removeClass("btn-primary");
            $("#btnMail").addClass("btn-light").removeClass("btn-primary");
        }

        $('#dvMsg').hide();
        $('#dvMail').hide();
        $('#dvWP').show();

        e.preventDefault();
    });

    if ($("#btnMessage").is(".btn-primary")) {
        MSG_View = "MSG";
    } else if ($("#btnMail").is(".btn-primary")) {
        MSG_View = "Mail";
    } else if ($("#btnWhatsApp").is(".btn-primary")) {
        MSG_View = "WA";
    }

    if (MSG_DivCode == "12" || MSG_DivCode == "38") {
    } else {
        $('#btnMail').click();
        $('#btnMessage').hide();
        $('#btnWhatsApp').hide();
    }
});

$('body').on('DOMSubtreeModified', '#statusbar_txtEditorMSG', function () {
    var char = $(this).find('div').eq(1).text();
    char = char.replace('Characters : ', '');
    if (char > 159) {
        $.alert('Only 160 characters allowed!', 'Alert!');

        var cont = $('#menuBarDiv_txtEditorMSG').next().text();
        var strLength = cont.length * 2;

        $('#menuBarDiv_txtEditorMSG').next().text(cont.substring(0, 159));
        $('#menuBarDiv_txtEditorMSG').next().focus();
        $('#menuBarDiv_txtEditorMSG').next().setSelectionRange(strLength, strLength);
    }
});


function BindField_Force_DDL() {
    $['ajax']({
        type: 'POST',
        contentType: 'application/json; charset=utf-8',
        url: '../MR/webservice/Messaging.asmx/GetFieldForceName',
        data: '{}',
        dataType: 'json',
        success: function (response) {
            $('#ddlFieldForce').empty();
            //$('#ddlFieldForce').append('<option value=\'0\'>---Select---</option>');
            $.each(response.d, function () {
                $("#ddlFieldForce").append($("<option/>").val(this.Field_Sf_Code).text(this.Field_Sf_Name));
            });
            $("#ddlFieldForce").prop('selectedIndex', 0);
            $("#ddlFieldForce").trigger("change");
            $("#ddlFieldForce").selectpicker("refresh");
        },
        error: function ajaxError(response) { }
    })
}

$("#ddlFieldForce").change(function () {
    GetDoctor($('#ddlFieldForce').val());
});

function GetDoctor(arr) {
    $['ajax']({
        type: 'POST',
        contentType: 'application/json; charset=utf-8',
        url: '../MR/webservice/Messaging.asmx/GetDoctor',
        data: '{obj_Sf_Code:' + JSON['stringify'](arr) + '}',
        dataType: 'json',
        success: function (response) {
            if ($.trim(response.d)) {

                var rep_Data = $.parseJSON(response.d);

                var col = [];
                for (var i = 0; i < rep_Data.length; i++) {
                    for (var key in rep_Data[i]) {
                        if (col.indexOf(key) === -1) {
                            col.push(key);
                        }
                    }
                }

                if (rep_Data.length > 0) {
                    var table = document.createElement("table");
                    $(table).addClass('display compact nowrap row-border cell-border order-column');
                    $(table).attr('id', 'tblMSG')
                    $(table).attr("cellspacing", 0);
                    $(table).attr("cellpadding", 0);

                    var thead = document.createElement("thead");
                    var tbody = document.createElement("tbody");
                    var trth = thead.insertRow(-1);
                    var tr;

                    for (var i = 0; i < col.length; i++) {
                        var th = document.createElement("th");
                        th.innerHTML = col[i];
                        trth.appendChild(th);
                    }

                    for (var i = 0; i < rep_Data.length; i++) {

                        tr = tbody.insertRow(-1);

                        for (var j = 0; j < col.length; j++) {
                            var tabCell = tr.insertCell(-1);
                            tabCell.innerHTML = rep_Data[i][col[j]];
                        }
                    }

                    table.appendChild(thead);
                    table.appendChild(tbody);

                    $(thead).find('th:first').text('');

                    var divContainer = document.getElementById("grdDoctors");
                    divContainer.innerHTML = "";
                    divContainer.appendChild(table);

                    //$('#tblMSG').DataTable().destroy();

                    $('#tblMSG thead tr').clone(true).appendTo('#tblMSG thead');
                    $('#tblMSG thead tr:eq(1) th').each(function (i) {
                        var title = $(this).text();
                        $(this).html('<input type="text" placeholder="Search ' + title + '" />');

                        $('input', this).on('keyup change', function () {
                            if (tableDoc.column(i).search() !== this.value) {
                                var val = '';
                                if (this.value != '') {
                                    val = '^' + this.value.replace('|', '$|^') + '$';
                                }
                                tableDoc
                                    .column(i)
                                    .search(this.value, true, false, true)
                                    .draw();
                            }
                        });
                    });

                    tableDoc = $('#tblMSG').DataTable({
                        dom: 'Bfrtip',
                        destroy: true,
                        ordering: true,
                        info: false,
                        searching: true,
                        deferRender: true,
                        orderCellsTop: true,
                        fixedHeader: true,
                        scrollY: '500',
                        scrollX: true,
                        paging: false,
                        columnDefs: [{
                            orderable: false,
                            className: 'select-checkbox',
                            targets: 0
                        }],
                        select: {
                            style: 'multi',
                            selector: 'td'
                        },
                        order: [[1, 'asc']],
                        buttons: [
                        {
                            text: 'Select all',
                            action: function () {
                                tableDoc.rows({ search: 'applied' }).select();
                            }
                        }, {
                            text: 'Select none',
                            action: function () {
                                tableDoc.rows().deselect();
                            }
                        }, {
                            text: 'Get Selected Recipient(s)',
                            action: function () {
                                var rows = tableDoc.rows({ selected: true }).data().toArray();

                                $.each(rows, function (item, val) {
                                    arrSelection.push(val)
                                });

                                arrSelection = arrSelection.unique();

                                objSel = $.map(arrSelection, function (item) {
                                    return { 'Remove': "", 'Listed Doctor Name': item[1], 'Category': item[2], 'Speciality': item[3], 'Qualification': item[4], 'Class': item[5], 'Territory': item[6], 'Email': item[7], 'Mobile': item[8] }
                                });

                                $('#spCount').text('(' + objSel.length + ')');

                                if (Number($('#spCount').text().replace('(', '').replace(')', '')) > 500) {
                                    $.alert('Recipients List should not exceed 500!', 'Alert!');
                                } 

                                Bind_Selection();

                                if ($('#btnMail').hasClass('active')) {
                                }
                                if ($('#btnWhatsApp').hasClass('active')) {
                                }
                            }
                        }],
                    });

                    tableDoc.on("click", "th.select-checkbox", function () {
                        if ($("th.select-checkbox").hasClass("selected")) {
                            tableDoc.rows().deselect();
                            $("th.select-checkbox").removeClass("selected");
                        } else {
                            tableDoc.rows().select();
                            $("th.select-checkbox").addClass("selected");
                        }
                    }).on("select deselect", function () {
                        ("Some selection or deselection going on")
                        if (tableDoc.rows({
                            selected: true
                        }).count() !== tableDoc.rows().count()) {
                            $("th.select-checkbox").removeClass("selected");
                        } else {
                            $("th.select-checkbox").addClass("selected");
                        }
                    });

                    $('#tblMSG tbody').on('click', 'tr', function () {
                        //console.log(tableDoc.row(this).data());
                        //console.log(count = tableDoc.rows('.selected').data().length)
                    });

                    $('.display thead tr:eq(1)').find('input:eq(0)').attr("style", "display: none;width:12px;");
                    tableDoc.columns.adjust().draw();
                } else {
                    $('#grdDoctors').empty();
                    $.alert('No records!', 'Alert!');
                }
            }
        },
        error: function ajaxError(response) {
            $.alert(response, 'Alert!');
        }
    })
}

//$('#modelSelection').on('show.bs.modal', function (event) {
//    Bind_Selection();
//});

function Bind_Selection() {

    var col = [];
    for (var i = 0; i < objSel.length; i++) {
        for (var key in objSel[i]) {
            if (col.indexOf(key) === -1) {
                col.push(key);
            }
        }
    }

    if (objSel.length > 0) {
        var table = document.createElement("table");
        $(table).addClass('display compact nowrap row-border cell-border order-column');
        $(table).attr('id', 'tblSelection')
        $(table).attr("cellspacing", 0);
        $(table).attr("cellpadding", 0);

        var thead = document.createElement("thead");
        var tbody = document.createElement("tbody");
        var trth = thead.insertRow(-1);
        var tr;

        for (var i = 0; i < col.length; i++) {
            var th = document.createElement("th");
            th.innerHTML = col[i];
            trth.appendChild(th);
        }

        for (var i = 0; i < objSel.length; i++) {

            tr = tbody.insertRow(-1);

            for (var j = 0; j < col.length; j++) {
                var tabCell = tr.insertCell(-1);
                tabCell.innerHTML = objSel[i][col[j]];
            }
        }

        table.appendChild(thead);
        table.appendChild(tbody);

        //$(thead).find('th:first').text('');

        var divContainer = document.getElementById("grdSelection");
        divContainer.innerHTML = "";
        divContainer.appendChild(table);

        tableDocSel = $('#tblSelection').DataTable({
            dom: 'Bfrtip',
            destroy: true,
            ordering: false,
            info: false,
            searching: false,
            deferRender: true,
            paging: false,
            order: [[1, 'asc']],
            buttons: [{
                text: 'Clear all',
                action: function () {
                    tableDocSel.clear().draw();
                    objSel = {};
                    $('#spCount').text('(0)');
                }
            }],
            columnDefs: [{ "targets": 0, "data": null, "className": "text-center", "defaultContent": "<a class=\'delete\' style=\'color:blue;\' id=\'btnDelete\' title=\'Delete\'><i class=\"fa fa-times\"></i></a>" }]
        });

        $('#tblSelection tbody').on('click', '.delete', function () {
            tableDocSel.row($(this).parents('tr')).remove().draw();

            var heads = [];
            $("#tblSelection thead").find("th").each(function () {
                heads.push($(this).text().trim());
            });

            var rows = [];
            $("#tblSelection tbody tr").each(function () {
                cur = {};
                $(this).find("td").each(function (i, v) {
                    cur[heads[i]] = $(this).text().trim();
                });
                rows.push(cur);
                cur = {};
            });

            objSel = rows;

            $('#spCount').text('(' + objSel.length + ')');
        });

        $('.buttons-print').hide();
    }
}

function SendMessage(e) {
    var content = $('<div>').html($('#txtEditorMSG').Editor("getText")).text().trim();
    var toList = [];

    $('#tblSelection tbody tr').each(function (index, tr) {
        var mob = $(this).find('td').eq(8).text();
        if (mob.trim() != '') {
            toList.push(mob.trim());
        }
    });

    var recipient = '';
    if (toList.length > 0) {
        recipient = toList.join(",");
    } else {
        $.alert('Selected Recipient(s) have no Mobile No!', 'Alert!');
        return false;
    }

    var message = content.substring(0, 159);
    var postData = [];
    postData.push({
        'user': "SANEFO",
        'password': "123123",
        'sender': "SANEFO",
        'PhoneNumber': recipient,
        'Text': message
    });

    //API URL
    var url = "https://cors-anywhere.herokuapp.com/http://www.smswave.in/panel/sendsms.php?";

    $.ajax({
        url: url,
        type: 'GET',
        dataType: 'json',
        data: postData[0],
        success: function (d) {
            $.confirm({
                title: 'Alert!',
                content: 'Success!',
                buttons: {
                    ok: function () {
                        $("#txtEditorMSG").Editor("setText", "");
                        $('#tblMSG tr').removeClass("selected");
                    }
                }
            });
        },
        error: function () { },
        complete: function (d) {
        }
    });

    e.preventDefault();
}

function SendMail(e) {
    var fileUpload = $("#FileUpload").get(0);
    var files = fileUpload.files;

    var data = new FormData($('form')[0]);
    for (var i = 0; i < fileUpload.length; i++) {
        data.append(fileUpload[i].name, fileUpload[i]);
    }

    var subject = $('#txtSubject').val();
    var content = $('#txtEditorMail').Editor("getText");
    data.append("subjectData", subject);
    data.append("contentData", content);
    var toList = [];

    $('#tblSelection tbody tr').each(function (index, tr) {
        var email = $(this).find('td').eq(7).text();
        if (email.trim() != '') {
            toList.push(email.trim());
        }
    });

//    var recipient = '';
//    if (toList.length > 0) {
        recipient = toList.join("^");
//    } else {
//        $.alert('Selected Recipient(s) have no Email-ID!', 'Alert!');
//        return false;
//    }

    data.append("recipientData", recipient);

    $['ajax']({
        xhr: function () {
            var xhr = new window.XMLHttpRequest();
            xhr.upload.addEventListener("progress", function (evt) {
                if (evt.lengthComputable) {
                    var percentComplete = evt.loaded / evt.total;
                }
            }, false);

            xhr.addEventListener("progress", function (evt) {
                if (evt.lengthComputable) {
                    var percentComplete = evt.loaded / evt.total;
                }
            }, false);

            return xhr;
        },
        async: true,
        url: 'Bulk_Messaging.ashx',
        type: 'POST',
        data: data,
        cache: false,
        processData: false,
        contentType: false,
        success: function (response) {
        }, error: function ajaxError(response) { },
        complete: function (response) {
            $.confirm({
                title: 'Alert!',
                content: 'Success!',
                buttons: {
                    ok: function () {
                        $('#txtSubject').val('');
                        $("#txtEditorMail").Editor("setText", "");
                        $('#FileUpload').val('');
                        $('.custom-file-label').text('Select File(s) for attachment');
                        $('#tblMSG tr').removeClass("selected");
                    }
                }
            });
        }
    })

    e.preventDefault();
}

function SendWhatsApp() {
    var fileUpload = $("#WAFile").get(0);
    var files = fileUpload.files;

    var content = $('<div>').html($('#txtEditorWA').Editor("getText")).text().trim();
    var toList = [];

    $('#tblSelection tbody tr').each(function (index, tr) {
        var mob = $(this).find('td').eq(8).text();
        if (mob.trim() != '') {
            if (mob.indexOf('+') != -1) {
                mob = mob.replace('+', '');
            }
            if (mob.trim().length == 10) {
                var ctyCode = "91" + mob.trim();
                toList.push(ctyCode);
            }
        }
    });

    var count = toList.length;
    if (toList.length > 0) {
        toList.forEach(function (value, i) {
            if ($('<div>').html($('#txtEditorWA').Editor("getText")).text().trim() != "") {
                var message = content;
                var postMSG = [];
                postMSG.push({
                    'token': "a01_923bbc39ad64eb46a070b2e5398c1722ec97a9726511c66aa8",
                    'phone': value,
                    'message': message
                });

                var url = "https://cors-anywhere.herokuapp.com/http://twapp.smswave.in/api/sendText?";

                $.ajax({
                    url: url,
                    type: 'GET',
                    dataType: 'json',
                    data: postMSG[0],
                    success: function (response) { },
                    error: function (response) { },
                    complete: function (response) {
                    }
                });
            }

            var fp = $("#WAFile");
            var items = fp[0].files;
            var lg = fp[0].files.length;

            if (lg > 0) {
                for (var i = 0; i < lg; i++) {
                    var data = new FormData();
                    data.append('file', items[i]);

                    $.ajax({
                        xhr: function () {
                            var xhr = new window.XMLHttpRequest()
                            //Upload progress
                            xhr.upload.addEventListener("progress", function (evt) {
                                if (evt.lengthComputable) {
                                    var percentComplete = evt.loaded / evt.total
                                    //$('#fileProgress').val(percentComplete)
                                }
                            }, false)
                            //Download progress
                            xhr.addEventListener("progress", function (evt) {
                                if (evt.lengthComputable) {
                                    var percentComplete = evt.loaded / evt.total
                                }
                            }, false)
                            return xhr
                        },
                        url: "https://file.io",
                        data: data,
                        cache: false,
                        contentType: false,
                        processData: false,
                        method: 'POST',
                        type: 'POST',
                        success: function (d) {
                            var link = d.link;
                            var url = "https://cors-anywhere.herokuapp.com/http://twapp.smswave.in/api/sendFiles?";
                            var postMSG = [];
                            postMSG.push({
                                'token': "a01_923bbc39ad64eb46a070b2e5398c1722ec97a9726511c66aa8",
                                'phone': value,
                                'link': link
                            });

                            $.ajax({
                                url: url,
                                type: 'GET',
                                dataType: 'json',
                                data: postMSG[0],
                                success: function () { },
                                error: function () { },
                                complete: function (response) {
                                }
                            });
                        }
                    });
                }
            }
            if (i + 1 === count) {
                $.confirm({
                    title: 'Alert!',
                    content: 'Success!',
                    buttons: {
                        ok: function () {
                            $("#txtEditorWA").Editor("setText", "");
                            $('#WAFile').val('');
                            $('.custom-file-label').text('Select File(s) for attachment');
                            $('#tblMSG tr').removeClass("selected");
                        }
                    }
                });
            }
        });


    } else {
        $.alert('Selected Recipient(s) have no Mobile No!', 'Alert!');
        return false;
    }
}

Array.prototype.contains = function (v) {
    for (var i = 0; i < this.length; i++) {
        if (this[i] === v) return true;
    }
    return false;
};

Array.prototype.unique = function () {
    var arr = [];
    for (var i = 0; i < this.length; i++) {
        if (!arr.contains(this[i])) {
            arr.push(this[i]);
        }
    }
    return arr;
}


// ----------------------------Validation----------------------------
function ValidationMSG() {
    if ($('<div>').html($('#txtEditorMSG').Editor("getText")).text().trim() == "") {
        $.alert('Enter Message Content!', 'Alert!');
        return false;
    }
    //if ($('#tblMSG tbody tr.selected').length == 0) {
    //    $.alert('Select atleast one Recipient!', 'Alert!');
    //    return false;
    //} else {
    if ($('#spCount').text().replace('(', '').replace(')', '') == "0") {
        $.alert('Select atleast one Recipient!', 'Alert!');
        return false;
    } else {
        if (Number($('#spCount').text().replace('(', '').replace(')', '')) > 500) {
            $.alert('Recipients List should not exceed 500!', 'Alert!');
            return false;
        } else {
            return true;
        }
    }
}

function ValidationMail() {
    if ($('#txtEditorMail').Editor("getText").trim() == "") {
        $.alert('Enter Mail Content!', 'Alert!');
        return false;
    }
    if ($('#spCount').text().replace('(', '').replace(')', '') == "0") {
        $.alert('Select atleast one Recipient!', 'Alert!');
        return false;
    } else {
        if (Number($('#spCount').text().replace('(', '').replace(')', '')) > 500) {
            $.alert('Recipients List should not exceed 500!', 'Alert!');
            return false;
        } else {
            return true;
        }
    }
}

function ValidationWA() {
    if ($('#txtEditorWA').Editor("getText").trim() == "") {
        //$.alert('Enter Message Content!', 'Alert!');
        //return false;
    }
    if ($('#spCount').text().replace('(', '').replace(')', '') == "0") {
        $.alert('Select atleast one Recipient!', 'Alert!');
        return false;
    } else {
        if (Number($('#spCount').text().replace('(', '').replace(')', '')) > 500) {
            $.alert('   !', 'Alert!');
            return false;
        } else {
            return true;
        }
    }
}