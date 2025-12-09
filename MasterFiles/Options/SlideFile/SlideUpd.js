var ArPrddataValue = [];
var ArPrddataText = [];

var ArSpcdataValue = [];
var ArSpcdataText = [];

var ArTheradataValue = [];
var ArTheradataText = [];

var ArFileName = [];
var data = [];

var expanded = false;

function showCheckboxes() {
    var checkboxes = document.getElementById("checkboxes");
    if (!expanded) {
        checkboxes.style.display = "block";
        expanded = true;
    } else {
        checkboxes.style.display = "none";
        expanded = false;
    }
}

function showSpec() {
         var checkboxes = document.getElementById("DivSpec");
         if (!expanded) {
             checkboxes.style.display = "block";
             expanded = true;
         } else {
             checkboxes.style.display = "none";
             expanded = false;
         }
     }

function showThera() {
    var checkboxes = document.getElementById("divThero");
    if (!expanded) {
        checkboxes.style.display = "block";
        expanded = true;
    } else {
        checkboxes.style.display = "none";
        expanded = false;
    }
}


     $.ajax({
        type: "POST",
        url: "frmBrandWiseSlidesUpd.aspx/FillProductGroup",
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (data) {
            var checkboxes = document.getElementById("checkboxes");
            for (var i = 0; i < data.d.length; i++) {

                var node = document.createElement('div');
                $("#checkboxes").append('<label for="' + data.d[i].id_ + '"><input name="chkPrd" attPrd="' + data.d[i].name_ + '"  type="checkbox"  id="' + data.d[i].id_ + '"/>' + data.d[i].name_ + '</label>');


            }

        },
        error: function (msg) {

            alert("error" + msg);
        }

    });

     

$.ajax({
        type: "POST",
        url: "frmBrandWiseSlidesUpd.aspx/FillSpecGroup",
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (data) {
            var checkboxes = document.getElementById("DivSpec");
            for (var i = 0; i < data.d.length; i++) {

                var node = document.createElement('div');
                $("#DivSpec").append('<label for="' + data.d[i].id_ + '"><input name="chkSpec" attPrd="' + data.d[i].name_ + '"  type="checkbox"  id="' + data.d[i].id_ + '"/>' + data.d[i].name_ + '</label>');


            }

        },
        error: function (msg) {

            alert("error" + msg);
        }

});



$.ajax({
    type: "POST",
    url: "frmBrandWiseSlidesUpd.aspx/FillTheroGroup",
    contentType: "application/json; charset=utf-8",
    dataType: "json",
    success: function (data) {
        var checkboxes = document.getElementById("divThero");
        for (var i = 0; i < data.d.length; i++) {

            var node = document.createElement('div');
            $("#divThero").append('<label for="' + data.d[i].id_ + '"><input name="chkThera" attPrd="' + data.d[i].name_ + '"  type="checkbox"  id="' + data.d[i].id_ + '"/>' + data.d[i].name_ + '</label>');


        }

    },
    error: function (msg) {

        alert("error" + msg);
    }

});
$(document).ready(function () {


    var Div_Code = $('#ddlDivision :selected').val();
    ddlSubdivFilter(Div_Code)
});

    function ddlSubdivFilter(Div_Code) {
        $.ajax({
            type: "POST",
            contentType: "application/json; charset=utf-8",
            url: "frmBrandWiseSlidesUpd.aspx/SubdivFilter",
            data: '{objDDL:' + JSON.stringify(TypeDel) + '}',
            dataType: "json",
            success: function (result) {
                alert(result)
            },
            error: function ajaxError(result) {
                alert("Error");
            }
        });
    }


   
function makeAjaxCall() {
    var PrdValue;
    var PrdName;
    var VPrdData;
    var VSpecData;
    var VTheraData;
    var vFileDate;
    var filename;
    var Div_Code;
    var Sub_Div;
    var BrandValue;
    var BrandText;

    Div_Code = $('#ddlDivision :selected').val();
    Sub_Div = $('#ddlSubdivision :selected').val();
    BrandValue = $('#ddlBrand :selected').text();
    BrandText = $('#ddlBrand :selected').val();

    // Image File Move To Folder 
    var fileUpload = $("#fileUpload").get(0);
    var files = fileUpload.files;

    var data = new FormData();
    data.append("dirnm",$('#ddlDivision').find('option:selected').data('dirnm'));
    for (var i = 0; i < files.length; i++) {
        data.append(files[i].name, files[i]);
    }
    /// <reference path="FileUploadHandler.ashx" />


    $.ajax({
        type: "POST",
        url: "FileUploadHandler.ashx",            
        data: data,
        contentType: false,
        processData: false,
        success: function (result) {
            alert(result); 
        },
        error: function (err) {
            alert(err.statusText)
        }
    });

    //evt.preventDefault();

    // End 

    $.each($('#fileUpload').prop("files"), function (k, v) {
           
        filename += v['name']+',';
        vFileDate = filename.replace("undefined", '');
    });
        
    ArFileName.push(vFileDate);
            
    //$('#fileUpload').on('change', function () {
    //for (var i = 0; i < this.files.length; i++) {
    //    alert(this.files[i].name);
    //    alert(this.files.item(i).name); // alternatively
    //}
      
    var VPrdValue, VPrdText;
    PrdValue = "";
    PrdName = "";
    $('input[name=chkPrd]:checked').each(function (i) {
        var value = $(this).val();
        if (this.checked) {
            PrdValue += $(this).attr("id") + ',';
            PrdName += $(this).attr("attPrd")+',';
               
            VPrdValue = PrdValue.replace("undefined", '')
            VPrdText= PrdName.replace("undefined", '');
        }
    });

    ArPrddataValue.push(VPrdValue);
    ArPrddataText.push(VPrdText);

    var VSpecValue, VSpecText;
    PrdValue = "";
    PrdName = "";
    $('input[name=chkSpec]:checked').each(function (i) {
        var value = $(this).val();
        if (this.checked) {
            PrdValue += $(this).attr("id") + ',';
            PrdName += $(this).attr("attPrd") + ',';

            VSpecValue = PrdValue.replace("undefined", '');
            VSpecText =  PrdName.replace("undefined", '');
        }
    });
    ArSpcdataValue.push(VSpecValue);
    ArSpcdataText.push(VSpecText);

    var VTheraValue, VTheraText;
    PrdValue = "";
    PrdName = "";
    $('input[name=chkThera]:checked').each(function (i) {
        var value = $(this).val();
        if (this.checked) {
            PrdValue += $(this).attr("id") + ',';
            PrdName += $(this).attr("attPrd") + ',';

            VTheraValue = PrdValue.replace("undefined", '');
            VTheraText= PrdName.replace("undefined", '');
        }
    });

    ArTheradataValue.push(VTheraValue);
    ArTheradataText.push(VTheraText);

    PageMethods.ImgUpload(ArPrddataValue, ArPrddataText, ArSpcdataValue, ArSpcdataText, ArTheradataValue, ArTheradataText, ArFileName, Div_Code, Sub_Div, BrandValue, BrandText);
    //alert('Slide Upload Successfully');

}