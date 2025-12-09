<%@ Page Language="C#" AutoEventWireup="true" CodeFile="RCPA_Report.aspx.cs" Inherits="MasterFiles_RCPA_Report" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>RCPA Report</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.13.18/css/bootstrap-select.min.css" integrity="sha512-ARJR74swou2y0Q2V9k0GbzQ/5vJ2RBSoCWokg4zkfM29Fb3vZEQyv0iWBMW/yvKgyHSR/7D64pFMmU8nYmbRkg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <style type="text/css">
        @media (min-width: 1400px){
            .container, .container-lg, .container-md, .container-sm, .container-xl, .container-xxl {
                max-width: 1320px !important;
            }
        }
        
        body{
            font-size:14px !important;
        }
        table tbody{
            font-weight:normal !important;
        }

        .table tr:first-child td {
            border-top:1px solid #dee2e6 !important;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menumas" runat="server" /> 
        <div class="container">
            <div class="row">
                <input type="hidden"  value="" id="DivisionCode" runat="server" />
                <input type="hidden"  value="0" id="RcpaId" />
                <div class="col-md-6 mx-auto">
                    <div class="form-group row">
                        <label class="col-sm-2 col-form-label">Field Force</label>
                        <div class="col-sm-10">
                            <asp:DropDownList ID="SalesForceList" runat="server" CssClass=""></asp:DropDownList>
                        </div>
                    </div>
                </div>
                <div class="col-md-12">
                    <div class="card">
                        <div class="card-body">
                            <h5 id="RcpaFormTitle">Add record</h5>
                            <div class="">
                                <table class="table table-bordered">
                                    <thead>
                                        <tr>
                                            <td>Doctor</td>
                                            <td>Our Product</td>
                                            <td>Qty</td>
                                            <td>Competitor Product/Qty</td>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>
                                                <select class="form-control selectpicker ignore-nice-select" id="listedDoctors" data-live-search="true"></select>
                                            </td>
                                            <td>
                                                <select class="form-control selectpicker ignore-nice-select" id="productsList" data-live-search="true"></select>
                                            </td>
                                            <td>
                                                <input type="number" class="form-control"  id="productQty" min="0" value="0" />
                                            </td>
                                            <td>
                                                <div class="competitor-products-contanier"></div>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                            <div class="text-right">
                                <button class="btn btn-secondary" id="CancelRCPA" style="display:none">Cancel</button>
                                <button class="btn btn-primary" id="SaveRCPA">Save</button>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-12 mt-4">
                    <div class="card">
                        <div class="card-body">
                            <h5>Records</h5>
                            <div class="table-responsive">
                                <table class="table table-bordered" id="RCPATable">
                                    <thead>
                                        <tr>
                                            <td>Doctor name</td>
                                            <td>Town name</td>
                                            <td>Product name</td>
                                            <td>Our Product Qty	</td>
                                            <td>Our Product Value</td>
                                            <td>Competitor Product Qty</td>
                                            <td>Competitor Product Value</td>
                                            <td>Action</td>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </form>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.13.18/js/bootstrap-select.min.js" integrity="sha512-yDlE7vpGDP7o2eftkCiPZ+yuUyEcaBwoJoIhdXv71KZWugFqEphIS3PU60lEkFaz8RxaVsMpSvQxMBaKVwA5xg==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
    <script type="text/javascript">

        function Loading(status) {
            var loading = $('.loading')
            if (status == 'show') {
                loading.show();
                var top = Math.max($(window).height() / 2 - loading[0].offsetHeight / 2, 0);
                var left = Math.max($(window).width() / 2 - loading[0].offsetWidth / 2, 0);
                loading.css({ top: top, left: left });
            } else {
                loading.hide();
            }
            
        }

        function resetRCPAForm() {
            $("#productQty").val(0);
            $(".competitor_product").val(0);
            $(".competitor_product").attr('data-id',0);
            $("#RcpaId").val(0);
            $('#RcpaFormTitle').html("Add Record");
        }
        function loadListedDoctors() {
            var postData = {
                sf_code: $('#SalesForceList').val()
            }
            $.ajax({
                type: "POST",
                contentType: 'application/json; charset=utf-8',
                url: "./webservice/RCPAReportWebservice.asmx/GetListedDoctorList",
                dataType: 'json',
                data: JSON.stringify(postData),
                success: function (data) {
                    var doctors = data.d;
                    var doctorsSelect = $('#listedDoctors');
                    doctorsSelect.empty();
                    for (var doctorindex = 0; doctorindex < doctors.length; doctorindex++) {
                        var doctor = doctors[doctorindex];
                        doctorsSelect.append($('<option>', {
                            value: doctor.Id,
                            text: doctor.Name
                        }));
                    }
                    doctorsSelect.selectpicker('refresh');
                }
            });
        }

        function loadProducts() {
            $.ajax({
                type: "POST",
                contentType: 'application/json; charset=utf-8',
                url: "./webservice/RCPAReportWebservice.asmx/GetProductsList",
                dataType: 'json',
                success: function (data) {
                    var products = data.d;
                    var productSelect = $('#productsList');
                    productSelect.empty();
                    for (var productindex = 0; productindex < products.length; productindex++) {
                        var product = products[productindex];
                        productSelect.append($('<option>', {
                            value: product.Id,
                            text: product.Name
                        }));
                    }
                    productSelect.selectpicker('refresh');
                }
            });
        }

        function loadCompetitorProducts() {
            productElement = $('#productsList');
            var postData = {
                OurProductCode: productElement.val()
            }
            $.ajax({
                type: "POST",
                contentType: 'application/json; charset=utf-8',
                url: "./webservice/RCPAReportWebservice.asmx/GetProductCompetitorProducts",
                dataType: 'json',
                data: JSON.stringify(postData),
                async: false,
                success: function (data) {
                    var competitorProducts = data.d;
                    var competitorProductsContainer = $('.competitor-products-contanier');
                    competitorProductsContainer.html('');

                    data.d.forEach(function(item, index) {
                        var ids = item.Id.split('/');
                        var names = item.Name.split('/');
                        for (var productindex = 0; productindex < ids.length; productindex++) {
                            var id = ids[productindex].trim();
                            var name = names[productindex].trim();
                            if (id == '') {
                                //bcoz ids having `/` to the end
                                continue;
                            }
                            var html = `
                                <div class="form-group">
                                    <label>${name}</label>
                                    <input type="number" class="form-control form-control-sm competitor_product" data-name="${name}" data-product-code="${id}" data-id="0"  min="0" value="0" />
                                </div>
                            `;
                            competitorProductsContainer.append(html);
                        }
                    });
                }
            });
        }

        function loadRCPARecords() {
            Loading('show');
            var postData = {
                SFCode:$('#SalesForceList').val(),
                DivisionCode:parseInt($('#DivisionCode').val())
            }
            $.ajax({
                type: "POST",
                contentType: 'application/json; charset=utf-8',
                url: "./webservice/RCPAReportWebservice.asmx/GetRCPARecords",
                dataType: 'json',
                data: JSON.stringify(postData),
                success: function (data) {
                    
                    let records = data.d;
                    let tablebody = $('#RCPATable tbody');
                    tablebody.empty();
                    var previousDocorCode = 0;
                    var doctorRecordCounter = 0;
                    for (var recordindex = 0; recordindex < records.length; recordindex++) {
                        var record = records[recordindex];
                        doctorRecordCounter++;
                        var row = `<tr>`;
                        if (previousDocorCode != record.DoctorCode) {
                            row += `<td rowspan="" data-doctor-code ="${record.DoctorCode}">${record.DoctorName}</td>`;
                            row += `<td rowspan="" data-doctor-code ="${record.DoctorCode}">${record.TerritoryName}</td>`;
                            if (doctorRecordCounter != 1) {
                                $(`td[data-doctor-code="${previousDocorCode}"]`).attr('rowspan', doctorRecordCounter - 1);
                                doctorRecordCounter = 1;
                            }
                            previousDocorCode = record.DoctorCode;
                        }
                            
                           row +=`
                            <td>${record.ProductName}</td>
                            <td>${record.ProductQty}</td>
                            <td>${record.ProductQty*record.Price}</td>
                            <td>${record.ComProductQty}</td>
                            <td>${record.ComProductQty*record.Price}</td>
                            <td><a href="javascript:void(0)" class="edit-rcpa" data-id="${record.Id}">Edit</a> | <a href="javascript:void(0)" class="delete-rcpa text-danger" data-id="${record.Id}">Delete</a></td>
                        </tr>`;

                        tablebody.append(row);
                    }

                    $(`td[data-doctor-code="${previousDocorCode}"]`).attr('rowspan', doctorRecordCounter);
                    Loading('hide');
                }
            });
        }
        $(document).ready(function () {
            loadListedDoctors();
            loadProducts();
            $('select#productsList').trigger('change');
            loadRCPARecords();
            $(document).on('change','select#productsList', function () {
                loadCompetitorProducts();
            })

            $('#SalesForceList').change(function () {
                loadListedDoctors();
                loadProducts();
                $('select#productsList').trigger('change');
                loadRCPARecords();
                
            });

            $('#SaveRCPA').on('click', function (e) {
                e.preventDefault();
                var hasComProduct = false;
                var formData = {
                    Id: $('#RcpaId').val(),
                    SfCode: $('#SalesForceList').val(),
                    DoctorCode:parseInt($('#listedDoctors').val()),
                    ChemistCode: 0,
                    DivisionCode:parseInt($('#DivisionCode').val()),
                    ProductCode: parseInt($('#productsList').val()),
                    ProductQty: ($('#productQty').val() === '') ? 0 : parseFloat($('#productQty').val()),
                    CompetitorProducts:[]
                }
                $(".competitor_product").each(function(index, element) {
                    let product = $(element);
                    var productVal = product.val();
                    if (productVal > 0) {
                        hasComProduct = true;
                    } else {
                        productVal = 0;
                    }
                    formData.CompetitorProducts.push({
                        ProductCode: parseInt(product.data('product-code')),
                        Id:product.data('id'),
                        ProductName:product.data('name'),
                        ProductQty:parseInt(productVal),
                    })
                });
                if (formData.ProductQty > 0 || hasComProduct ==true) {
                    $.ajax({
                        type: "POST",
                        contentType: 'application/json; charset=utf-8',
                        url: "./webservice/RCPAReportWebservice.asmx/SaveRCPA",
                        dataType: 'json',
                        data: JSON.stringify({ FormData: formData }),
                        success: function (data) {
                            if (data.d == 0) {
                                alert('Selected product already exists!');
                            } else {
                                resetRCPAForm();
                                loadRCPARecords();
                                alert('Record saved successfully');
                            }
                            
                        }
                    });
                } else {
                    alert('Either our product or competitor product quantity should be entered');
                }

            })

            $(document).on('click', '.edit-rcpa', function () {
                var RcpaId = $(this).data('id');
                
                 $.ajax({
                    type: "POST",
                    contentType: 'application/json; charset=utf-8',
                    url: "./webservice/RCPAReportWebservice.asmx/GetRCPARecord",
                    dataType: 'json',
                    data: JSON.stringify({ Id: RcpaId }),
                    success: function (data) {
                        record = data.d;
                        $("#listedDoctors").val(record.DoctorCode).selectpicker('refresh');
                        $("#productsList").val(record.ProductCode).selectpicker('refresh').trigger('change');
                        $("#productQty").val(record.ProductQty);

                        if (record.CompetitorProducts) {
                            for (var productIndex = 0; productIndex < record.CompetitorProducts.length; productIndex++) {
                                var product = record.CompetitorProducts[productIndex];
                                $(`.competitor_product[data-product-code="${product.ProductCode}"]`).val(product.ProductQty).attr('data-id',product.Id);
                            }
                        }
                        

                        $('#RcpaId').val(RcpaId);
                        $('#CancelRCPA').show();
                        $('#RcpaFormTitle').html("Edit Record");
                        $('#productQty').focus();
                    }
                });

            });

            $('#CancelRCPA').on('click', function (e) {
                e.preventDefault();
                $('#CancelRCPA').hide();
                resetRCPAForm();
            })

            $(document).on('click', '.delete-rcpa', function () {
                var confirmation = window.confirm("Are you sure you want to delete this record?");
                if (confirmation) {
                    var postData = { Id: $(this).data('id') };
                    $.ajax({
                        type: "POST",
                        contentType: 'application/json; charset=utf-8',
                        url: "./webservice/RCPAReportWebservice.asmx/DeleteRCPA",
                        dataType: 'json',
                        data: JSON.stringify(postData),
                        success: function (data) {
                            loadRCPARecords();
                            alert("Record deleted successfully!");
                        }
                    });
                    
                }
            })
            $('.selectpicker').selectpicker();
        });
    </script>
</body>
</html>

