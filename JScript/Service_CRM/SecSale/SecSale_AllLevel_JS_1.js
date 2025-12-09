$(document)['ready'](function () {
    $('.modal')['ajaxStart'](function () {
        $(this)['show']()
    })['ajaxStop'](function () {
        $(this)['hide']()
    });
    var _0xaf53x1 = GetParameterValues('refer');
    $('#btnDraft')['hide']();
    $('#btnSubmit')['hide']();
    var _0xaf53x2 = $('#SS_SfCode')['val']();
    var _0xaf53x3 = $('#SS_SfType')['val']();
    var _0xaf53x4 = $('#SS_DivCode')['val']();
    if (_0xaf53x3 == '2' || _0xaf53x3 == '3') {
        BindField_Force_DDL()
    } else {
        if (_0xaf53x3 == '1') {
            $('#divField')['hide']();
            $('#ddlFieldForce')['hide']();
            $('#lblFieldForceName')['hide']();
            var _0xaf53x5 = $('#SS_SfCode')['val']();
            BindStockist_DDL(_0xaf53x5)
        }
    };
    $('#ddlFieldForce')['change'](function () {
        $('#btnDraft')['hide']();
        $('#btnSubmit')['hide']();
        $('#rptSecSaleHeader')['html']('');
        $('#tblSecSale')['html']('');
        var _0xaf53x5 = $('#ddlFieldForce')['val']();
        BindStockist_DDL(_0xaf53x5)
    });
    BindYear_DDL();
    if (_0xaf53x1 == '' || _0xaf53x1 == undefined) { } else {
        Mgr_OptionEdit(_0xaf53x1)
    };
    $('#btnGo')['click'](function (_0xaf53x6) {
        if (Validation() === true) {
            //$('.modal')['ajaxStart'](function () {
            //    $(this)['show']()
            //})['ajaxStop'](function () {
            //    $(this)['hide']()
            //});
            //Bind_SecSaleEntry_Status();
            //$('#btnGo')['attr']('disabled', true)
            var ddlStockiest = $('#ddlStockiest')['val']();
            var ddlMonth = $('#ddlMonth')['val']();
            var ddlYear = $('#ddlYear')['val']();
            var ddlFieldForce = $('#ddlFieldForce')['val']();
            var SSParameter = ddlMonth + '^' + ddlYear + '^' + ddlStockiest + '^' + ddlFieldForce;
            var ValidCnt;
            $['ajax']({
                type: 'POST',
                url: '../webservice/SecSaleWebService.asmx/SSUploadValidation',
                data: '{objStocKProd:' + JSON['stringify'](SSParameter) + ' }',
                contentType: 'application/json; charset=utf-8',
                dataType: 'json',
                success: function (_0xaf53x18) {
                    if (!_0xaf53x18['d']) {
                        createCustomAlert('kindly upload the statement.<br> Activities-> Secondary Sales-> Statement Upload <br>');
                    }
                    else {
                        $('.modal')['ajaxStart'](function () {
                            $(this)['show']()
                        })['ajaxStop'](function () {
                            $(this)['hide']()
                        });
                        Bind_SecSaleEntry_Status();

                        $('#btnGo')['attr']('disabled', true)
                    }
                }, error: function (_0xaf53x29) { }
            });
        };
        _0xaf53x6['preventDefault']()
    });
    $('#btnDraft')['click'](function () {
        var _0xaf53x7 = $('#btnDraft')['val']();
        var _0xaf53x8 = '';
        if (_0xaf53x7 == 'Save') {
            _0xaf53x8 = '2'
        } else {
            _0xaf53x8 = '0'
        };
        Add_SecSale_Entry(_0xaf53x8)
    });
    $('#btnSubmit')['click'](function () {
        var _0xaf53x7 = $('#btnSubmit')['val']();
        var _0xaf53x8 = '';
        if (_0xaf53x7 == 'Send to Admin') {
            _0xaf53x8 = '2'
        } else {
            if (_0xaf53x7 == 'Send to Manager') {
                _0xaf53x8 = '1'
            }
        };
        Add_SecSale_Entry(_0xaf53x8)
    });
    $('#btnClear')['click'](function () {
        $('#ddlFieldForce')['val']('0');
        $('#ddlStockiest')['val']('0');
        $('#ddlMonth')['val']('0');
        $('#btnGo')['attr']('disabled', false);
        $('#btnDraft')['hide']();
        $('#btnSubmit')['hide']();
        $('#rptSecSaleHeader')['html']('');
        $('#tblSecSale')['html']('');
        $('#ddlFieldForce')['attr']('disabled', false);
        $('#ddlStockiest')['attr']('disabled', false);
        $('#ddlMonth')['attr']('disabled', false);
        $('#ddlYear')['attr']('disabled', false);
        var _0xaf53x2 = $('#SS_SfCode')['val']();
        var _0xaf53x3 = $('#SS_SfType')['val']();
        if (_0xaf53x3 == '2' || _0xaf53x3 == '3') {
            BindStockist_DDL($('#ddlFieldForce')['val']())
        } else {
            if (_0xaf53x3 == '1') {
                var _0xaf53x5 = $('#SS_SfCode')['val']();
                BindStockist_DDL(_0xaf53x5)
            }
        };
        var _0xaf53x9 = new Date()['getFullYear']();
        $('#ddlYear option:contains(\'' + _0xaf53x9 + '\')')['attr']('selected', 'selected')
    })
});

function BindField_Force_DDL() {
    $['ajax']({
        type: 'POST',
        contentType: 'application/json; charset=utf-8',
        url: '../webservice/SecSaleWebService.asmx/GetFieldForceName',
        data: '{}',
        dataType: 'json',
        success: function (_0xaf53xb) {
            $('#ddlFieldForce')['empty']();
            $('#ddlFieldForce')['append']('<option value=\'0\'>--Select--</option>');
            $['each'](_0xaf53xb['d'], function (_0xaf53xc, _0xaf53xd) {
                $('#ddlFieldForce')['append']($('<option></option>')['val'](_0xaf53xd.Field_Sf_Code)['html'](_0xaf53xd.Field_Sf_Name))
            });
            var _0xaf53x1 = GetParameterValues('refer');
            if (_0xaf53x1 == '' || _0xaf53x1 == undefined) { } else {
                var _0xaf53xe = [];
                _0xaf53xe = _0xaf53x1['split']('-');
                var _0xaf53xf = _0xaf53xe[1];
                var _0xaf53x10 = _0xaf53xe[2];
                var _0xaf53x11 = _0xaf53xe[3];
                var _0xaf53x12 = _0xaf53xe[0];
                $('#ddlFieldForce option[value="' + _0xaf53x12 + '"]')['attr']('selected', 'selected')
            };
            $('#ddlFieldForce')['trigger']('change')
        },
        error: function _0xaf53x13(_0xaf53xb) { }
    })
}

function BindStockist_DDL(_0xaf53x15) {
    var _0xaf53x16 = _0xaf53x15;
    $['ajax']({
        type: 'POST',
        contentType: 'application/json; charset=utf-8',
        url: '../webservice/SecSaleWebService.asmx/GetStockist',
        data: '{objSfCode:' + JSON['stringify'](_0xaf53x16) + '}',
        dataType: 'json',
        success: function (_0xaf53xb) {
            $('#ddlStockiest')['empty']();
            $['each'](_0xaf53xb['d'], function (_0xaf53xc, _0xaf53xd) {
                $('#ddlStockiest')['append']($('<option></option>')['val'](_0xaf53xd.Stockist_Code)['html'](_0xaf53xd.Stockist_Name))
            });
            var _0xaf53x1 = GetParameterValues('refer');
            if (_0xaf53x1 == '' || _0xaf53x1 == undefined) { } else {
                var _0xaf53xe = [];
                _0xaf53xe = _0xaf53x1['split']('-');
                var _0xaf53xf = _0xaf53xe[1];
                var _0xaf53x10 = _0xaf53xe[2];
                var _0xaf53x11 = _0xaf53xe[3];
                var _0xaf53x12 = _0xaf53xe[0];
                $('#ddlStockiest option[value="' + _0xaf53x11 + '"]')['attr']('selected', 'selected')
            };
            $('#ddlStockiest')['trigger']('change')
        },
        error: function _0xaf53x13(_0xaf53xb) { }
    })
}

function BindYear_DDL() {
    $['ajax']({
        type: 'POST',
        contentType: 'application/json; charset=utf-8',
        url: '../webservice/SecSaleWebService.asmx/FillYear',
        data: '{}',
        dataType: 'json',
        success: function (_0xaf53x18) {
            $('#ddlYear')['empty']();
            var _0xaf53x19 = _0xaf53x18['d'][0]['Year'];
            var _0xaf53x9 = new Date()['getFullYear']();
            for (var _0xaf53x1a = parseInt(_0xaf53x19) ; _0xaf53x1a <= _0xaf53x9; _0xaf53x1a++) {
                $('#ddlYear')['append']($('<option></option>')['val'](_0xaf53x1a)['html'](_0xaf53x1a))
            };
            $('#ddlYear option:contains(\'' + _0xaf53x9 + '\')')['attr']('selected', 'selected');
            var _0xaf53x1 = GetParameterValues('refer');
            if (_0xaf53x1 == '' || _0xaf53x1 == undefined) { } else {
                var _0xaf53xe = [];
                _0xaf53xe = _0xaf53x1['split']('-');
                var _0xaf53xf = _0xaf53xe[1];
                var _0xaf53x10 = _0xaf53xe[2];
                var _0xaf53x11 = _0xaf53xe[3];
                var _0xaf53x12 = _0xaf53xe[0];
                $('#ddlYear option[value="' + _0xaf53x10 + '"]')['attr']('selected', 'selected')
            }
        },
        error: function _0xaf53x13(_0xaf53xb) { }
    })
}

function GetParameterValues(_0xaf53x1c) {
    var _0xaf53x1d = window['location']['href']['slice'](window['location']['href']['indexOf']('?') + 1)['split']('&');
    for (var _0xaf53x1a = 0; _0xaf53x1a < _0xaf53x1d['length']; _0xaf53x1a++) {
        var _0xaf53x1e = _0xaf53x1d[_0xaf53x1a]['split']('=');
        if (_0xaf53x1e[0] == _0xaf53x1c) {
            return _0xaf53x1e[1]
        }
    }
}

function OptionEdit() {
    $['ajax']({
        type: 'POST',
        url: '../webservice/SecSaleWebService.asmx/Option_Edit_SecSale',
        data: '{}',
        contentType: 'application/json; charset=utf-8',
        dataType: 'json',
        success: function (_0xaf53x18) {
            if (_0xaf53x18['d']['length'] > 0) {
                var _0xaf53xf = _0xaf53x18['d'][0]['MONTH'];
                var _0xaf53x10 = _0xaf53x18['d'][0]['YEAR'];
                var _0xaf53x11 = _0xaf53x18['d'][0]['Stockiest_Code'];
                setTimeout(function () {
                    $('#ddlStockiest option[value="' + _0xaf53x11 + '"]')['prop']('selected', true);
                    $('#ddlMonth option[value="' + _0xaf53xf + '"]')['prop']('selected', true);
                    $('#ddlYear option[value="' + _0xaf53x10 + '"]')['prop']('selected', true);
                    Get_Record_Det()
                }, 300);
                $('#ddlStockiest')['attr']('disabled', true);
                $('#ddlMonth')['attr']('disabled', true);
                $('#ddlYear')['attr']('disabled', true)
            }
        },
        error: function (_0xaf53xb) { }
    })
}

function Bind_SecSaleEntry_Status() {
    var _0xaf53x21 = $('#ddlStockiest')['val']();
    var _0xaf53x22 = $('#ddlMonth')['val']();
    var _0xaf53x23 = $('#ddlYear')['val']();
    var _0xaf53x24 = $('#ddlFieldForce')['val']();
    if ($('#ddlFieldForce')['val']() != null) {
        _0xaf53x24 = $('#ddlFieldForce')['val']()
    } else {
        _0xaf53x24 = $('#SS_SfCode')['val']()
    };
    var _0xaf53x25 = _0xaf53x22 + '^' + _0xaf53x23 + '^' + _0xaf53x21 + '^' + _0xaf53x24;
    if (_0xaf53x22 > 0 && _0xaf53x23 > 0) {
        $['ajax']({
            type: 'POST',
            url: '../webservice/SecSaleWebService.asmx/GetRecordStaus',
            data: '{objMonthDel:' + JSON['stringify'](_0xaf53x25) + '}',
            contentType: 'application/json; charset=utf-8',
            dataType: 'json',
            success: function (_0xaf53x18) {
                var _0xaf53xd = [];
                _0xaf53xd = _0xaf53x18['d']['split']('^');
                var _0xaf53x26 = _0xaf53xd[0];
                var _0xaf53x27 = _0xaf53xd[1];
                var _0xaf53x8 = _0xaf53xd[2];
                var _0xaf53x28 = _0xaf53xd[3];
                if (_0xaf53x26 == 'True') {
                    if (_0xaf53x27 == 0) {
                        if (_0xaf53x28 == '1') {
                            if (_0xaf53x8 == 1) {
                                $('#btnDraft')['hide']();
                                $('#btnSubmit')['hide']();
                                createCustomAlert('Edit Restricted as the entry for the month is already submitted. Please contact Manager')
                            } else {
                                if (_0xaf53x8 == 2) {
                                    $('#btnDraft')['hide']();
                                    $('#btnSubmit')['hide']();
                                    createCustomAlert('Edit Restricted as the entry for the month is already submitted. Please contact Admin')
                                } else {
                                    if (_0xaf53x8 == 0) {
                                        Button_Val();
                                        Get_Record_Det()
                                    } else {
                                        if (_0xaf53x8 == 4) {
                                            Button_Val();
                                            Get_Record_Det()
                                        }
                                    }
                                }
                            }
                        } else {
                            var _0xaf53x3 = $('#SS_SfType')['val']();
                            if (_0xaf53x3 == '2') {
                                if (_0xaf53x8 == 1) {
                                    Button_Val();
                                    Get_Record_Det();
                                    $('#btnDraft')['hide']()
                                } else {
                                    if (_0xaf53x8 == 2) {
                                        $('#btnDraft')['hide']();
                                        $('#btnSubmit')['hide']();
                                        createCustomAlert('Edit Restricted as the entry for the month is already submitted. Please contact Admin')
                                    }
                                }
                            } else {
                                if (_0xaf53x3 == '1') {
                                    if (_0xaf53x8 == 1) {
                                        Button_Val();
                                        Get_Record_Det();
                                        $('#btnDraft')['hide']()
                                    } else {
                                        if (_0xaf53x8 == 2) {
                                            $('#btnDraft')['hide']();
                                            $('#btnSubmit')['hide']();
                                            createCustomAlert('Edit Restricted as the entry for the month is already submitted. Please contact Admin')
                                        }
                                    }
                                } else {
                                    if (_0xaf53x3 == '3') {
                                        Button_Val();
                                        Get_Record_Det()
                                    }
                                }
                            }
                        };
                        $('#btnDraft')['hide']();
                        $('#btnSubmit')['hide']()
                    } else {
                        var _0xaf53x3 = $('#SS_SfType')['val']();
                        if (_0xaf53x3 == '2') {
                            if (_0xaf53x8 == 1) {
                                Button_Val();
                                Get_Record_Det();
                                $('#btnDraft')['hide']()
                            } else {
                                if (_0xaf53x8 == 2) {
                                    $('#btnDraft')['hide']();
                                    $('#btnSubmit')['hide']();
                                    createCustomAlert('Edit Restricted as the entry for the month is already submitted. Please contact Admin')
                                }
                            }
                        } else {
                            if (_0xaf53x3 == '1') {
                                if (_0xaf53x8 == 1) {
                                    Button_Val();
                                    Get_Record_Det();
                                    $('#btnDraft')['hide']()
                                } else {
                                    if (_0xaf53x8 == 2) {
                                        $('#btnDraft')['hide']();
                                        $('#btnSubmit')['hide']();
                                        createCustomAlert('Edit Restricted as the entry for the month is already submitted. Please contact Admin')
                                    }
                                }
                            } else {
                                if (_0xaf53x3 == '3') {
                                    Button_Val();
                                    Get_Record_Det()
                                }
                            }
                        }
                    }
                } else {
                    Button_Val();
                    Get_Record_Det()
                };
                $('#ddlStockiest')['attr']('disabled', true);
                $('#ddlMonth')['attr']('disabled', true);
                $('#ddlYear')['attr']('disabled', true)
            },
            error: function (_0xaf53x29) { }
        })
    }
}

function Get_Record_Det() {
    var _0xaf53x21 = $('#ddlStockiest')['val']();
    var _0xaf53x22 = $('#ddlMonth')['val']();
    var _0xaf53x23 = $('#ddlYear')['val']();
    var _0xaf53x24 = '';
    if ($('#ddlFieldForce')['val']() != null) {
        _0xaf53x24 = $('#ddlFieldForce')['val']()
    } else {
        _0xaf53x24 = $('#SS_SfCode')['val']()
    };
    var _0xaf53x25 = _0xaf53x22 + '^' + _0xaf53x23 + '^' + _0xaf53x21 + '^' + _0xaf53x24;
    $('#rptSecSaleHeader')['show']();
    var _0xaf53x2b = '';
    var _0xaf53x2c = [];
    var _0xaf53x2d = [];
    $['ajax']({
        type: 'POST',
        url: '../webservice/SecSaleWebService.asmx/GetParameter',
        data: '{}',
        contentType: 'application/json; charset=utf-8',
        dataType: 'json',
        beforeSend: function () { },
        success: function (_0xaf53x2e) {
            if (_0xaf53x2e['d']['length'] > 0) {
                var _0xaf53x2f = '<tr id="trHead" class="tHeadCss">';
                _0xaf53x2f += '<td id="tdSNo" rowSpan="2" style="background-color: #1d8681; color: white; border: 1px solid black;text-align: center;" width="45px">';
                _0xaf53x2f += 'S.No';
                _0xaf53x2f += '</td>';
                _0xaf53x2f += '<td id="tdPName" rowSpan="2" style="background-color: #1d8681; color: white; border: 1px solid black;text-align: center;" width="150px">';
                _0xaf53x2f += 'Product Name';
                _0xaf53x2f += '</td>';
                _0xaf53x2f += '<td id="tdPack" rowSpan="2" style="background-color: #1d8681; color: white; border: 1px solid black;text-align: center;" width="50px">';
                _0xaf53x2f += 'Pack';
                _0xaf53x2f += '</td>';
                _0xaf53x2f += '<td id="tdRate" rowSpan="2" style="background-color: #1d8681; color: white; border: 1px solid black;text-align: center;" width="60px">';
                _0xaf53x2f += 'Rate';
                _0xaf53x2f += '</td>';
                _0xaf53x2b = _0xaf53x2e['d']['length'];
                $('#hid_Param_Cnt')['val'](_0xaf53x2b);
                for (var _0xaf53x1a = 0; _0xaf53x1a < _0xaf53x2e['d']['length']; _0xaf53x1a++) {
                    var _0xaf53x30 = '';
                    _0xaf53x30 = _0xaf53x2e['d'][_0xaf53x1a]['Der_Formula'];
                    $('#hidDivCode')['val'](_0xaf53x2e['d'][_0xaf53x1a].DivCode);
                    _0xaf53x2c['push'](_0xaf53x2e['d'][_0xaf53x1a].Sec_Sale_Code);
                    if (_0xaf53x2e['d'][_0xaf53x1a]['value_needed'] == '1' && _0xaf53x2e['d'][_0xaf53x1a]['Sub_Needed'] != '1') {
                        _0xaf53x2f += '<td id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_tdMainHdrSecVal" colSpan="2" align="center" style="width:120px;background-color: #1d8681; color: white; border: 1px solid black;">' + _0xaf53x2e['d'][_0xaf53x1a]['Sec_Sale_Name'];
                        _0xaf53x2f += '<input type="hidden" id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_hidMainHdrSecSaleCode" value=' + _0xaf53x2e['d'][_0xaf53x1a]['Sec_Sale_Code'] + '/>';
                        _0xaf53x2f += '<input type="hidden" id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_hidFormula" value=' + _0xaf53x30 + '/>';
                        _0xaf53x2f += '</td>'
                    };
                    if (_0xaf53x2e['d'][_0xaf53x1a]['Sub_Needed'] == '1') {
                        if (_0xaf53x2e['d'][_0xaf53x1a]['value_needed'] == '1') {
                            if (_0xaf53x2e['d'][_0xaf53x1a]['Sub_Label'] != '' && _0xaf53x2e['d'][_0xaf53x1a]['Sub_Label_1'] != '') {
                                _0xaf53x2f += '<td id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_tdMainHdrSecSub" colSpan="3" align="center" style="width:120px;background-color: #1d8681; color: white; border: 1px solid black;">' + _0xaf53x2e['d'][_0xaf53x1a]['Sec_Sale_Name'];
                                _0xaf53x2f += '<input type="hidden" id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_hidMainHdrSecSaleCode_Sub" value=' + _0xaf53x2e['d'][_0xaf53x1a]['Sec_Sale_Code'] + '/>';
                                _0xaf53x2f += '<input type="hidden" id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_hidFormula_Sub" value=' + _0xaf53x30 + '/>';
                                _0xaf53x2f += '</td>'
                            } else {
                                _0xaf53x2f += '<td id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_tdMainHdrSecSub" rowSpan="3" align="center" style="width:120px;background-color: #1d8681; color: white; border: 1px solid black;">' + _0xaf53x2e['d'][_0xaf53x1a]['Sec_Sale_Name'];
                                _0xaf53x2f += '<input type="hidden" id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_hidMainHdrSecSaleCode_Sub" value=' + _0xaf53x2e['d'][_0xaf53x1a]['Sec_Sale_Code'] + '/>';
                                _0xaf53x2f += '<input type="hidden" id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_hidFormula_Sub" value=' + _0xaf53x30 + '/>';
                                _0xaf53x2f += '</td>'
                            }
                        } else {
                            if (_0xaf53x2e['d'][_0xaf53x1a]['Sub_Label'] != '' && _0xaf53x2e['d'][_0xaf53x1a]['Sub_Label_1'] != '') {
                                _0xaf53x2f += '<td id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_tdMainHdrSecSub" colSpan="2" align="center" style="width:120px;background-color: #1d8681; color: white; border: 1px solid black;">' + _0xaf53x2e['d'][_0xaf53x1a]['Sec_Sale_Name'];
                                _0xaf53x2f += '<input type="hidden" id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_hidMainHdrSecSaleCode_Sub" value=' + _0xaf53x2e['d'][_0xaf53x1a]['Sec_Sale_Code'] + '/>';
                                _0xaf53x2f += '<input type="hidden" id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_hidFormula_Sub" value=' + _0xaf53x30 + '/>';
                                _0xaf53x2f += '</td>'
                            } else {
                                _0xaf53x2f += '<td id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_tdMainHdrSecSub" rowSpan="2" align="center" style="width:120px;background-color: #1d8681; color: white; border: 1px solid black;">' + _0xaf53x2e['d'][_0xaf53x1a]['Sec_Sale_Name'];
                                _0xaf53x2f += '<input type="hidden" id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_hidMainHdrSecSaleCode_Sub" value=' + _0xaf53x2e['d'][_0xaf53x1a]['Sec_Sale_Code'] + '/>';
                                _0xaf53x2f += '<input type="hidden" id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_hidFormula_Sub" value=' + _0xaf53x30 + '/>';
                                _0xaf53x2f += '</td>'
                            }
                        }
                    } else {
                        if (_0xaf53x2e['d'][_0xaf53x1a]['value_needed'] == '0' && _0xaf53x2e['d'][_0xaf53x1a]['Sub_Needed'] == '0') {
                            _0xaf53x2f += '<td id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_tdMainHdrSecSub" rowSpan="2" align="center" style="width:120px;background-color: #1d8681; color: white; border: 1px solid black;">' + _0xaf53x2e['d'][_0xaf53x1a]['Sec_Sale_Name'];
                            _0xaf53x2f += '<input type="hidden" id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_hidMainHdrSecSaleCode_Sub" value=' + _0xaf53x2e['d'][_0xaf53x1a]['Sec_Sale_Code'] + '/>';
                            _0xaf53x2f += '<input type="hidden" id="rptSecSaleHeader_ctl0' + _0xaf53x1a + '_hidFormula_Sub" value=' + _0xaf53x30 + '/>';
                            _0xaf53x2f += '</td>'
                        }
                    }
                };
                _0xaf53x2f += '<tr id="trHead" class="tHeadCss">';
                for (var _0xaf53x1a = 0; _0xaf53x1a < _0xaf53x2e['d']['length']; _0xaf53x1a++) {
                    if (_0xaf53x2e['d'][_0xaf53x1a]['value_needed'] == '1' && _0xaf53x2e['d'][_0xaf53x1a]['Sub_Needed'] != '1') {
                        _0xaf53x2f += '<td id="" align="center"  style="width:120px;background-color: #1d8681; color: white; border: 1px solid black;">Qty</td>';
                        _0xaf53x2f += '<td id="rptSecSaleHdrVal_ctl0' + _0xaf53x1a + '_tdHdrSecVal" align="center" style="width:120px;background-color: #1d8681; color: white; border: 1px solid black;">';
                        _0xaf53x2f += 'Value';
                        _0xaf53x2f += '<input type="hidden" id="rptSecSaleHdrVal_ctl0' + _0xaf53x1a + '_hidHdrSecSaleVal" value=' + _0xaf53x2e['d'][_0xaf53x1a]['value_needed'] + '/>';
                        _0xaf53x2f += '<input type="hidden" id="rptSecSaleHdrVal_ctl0' + _0xaf53x1a + '_hidHdrSecSaleCode" value=' + _0xaf53x2e['d'][_0xaf53x1a]['Sec_Sale_Code'] + '/>';
                        _0xaf53x2f += '<input type="hidden" id="rptSecSaleHdrVal_ctl0' + _0xaf53x1a + '_hidHdrcalc" value=' + _0xaf53x2e['d'][_0xaf53x1a]['calc_needed'] + '/>';
                        _0xaf53x2f += '</td>'
                    };
                    if (_0xaf53x2e['d'][_0xaf53x1a]['Sub_Needed'] == '1') {
                        if (_0xaf53x2e['d'][_0xaf53x1a]['value_needed'] == '1') {
                            _0xaf53x2f += '<td id="" align="center"  style="width:120px;background-color: #1d8681; color: white; border: 1px solid black;">' + _0xaf53x2e['d'][_0xaf53x1a]['Sub_Label'] + '</td>';
                            _0xaf53x2f += '<td id="rptSecSaleHdrVal_ctl0' + _0xaf53x1a + '_tdHdrSecSubVal" align="center" style="width:120px;background-color: #1d8681; color: white; border: 1px solid black;">';
                            _0xaf53x2f += 'Value';
                            _0xaf53x2f += '<td id="rptSecSaleHdrVal_ctl0' + _0xaf53x1a + '_tdHdrSecSub" align="center" style="width:120px;background-color: #1d8681; color: white; border: 1px solid black;">';
                            _0xaf53x2f += _0xaf53x2e['d'][_0xaf53x1a]['Sub_Label_1'];
                            _0xaf53x2f += '<input type="hidden" id="rptSecSaleHdrVal_ctl0' + _0xaf53x1a + '_hidHdrSecSaleSub" value=' + _0xaf53x2e['d'][_0xaf53x1a]['value_needed'] + '/>';
                            _0xaf53x2f += '<input type="hidden" id="rptSecSaleHdrVal_ctl0' + _0xaf53x1a + '_hidHdrSecSaleCodeSub" value=' + _0xaf53x2e['d'][_0xaf53x1a]['Sec_Sale_Code'] + '/>';
                            _0xaf53x2f += '<input type="hidden" id="rptSecSaleHdrVal_ctl0' + _0xaf53x1a + '_hidHdrcalcSub" value=' + _0xaf53x2e['d'][_0xaf53x1a]['calc_needed'] + '/>';
                            _0xaf53x2f += '</td>'
                        } else {
                            _0xaf53x2f += '<td id="" align="center"  style="width:120px;background-color: #1d8681; color: white; border: 1px solid black;">' + _0xaf53x2e['d'][_0xaf53x1a]['Sub_Label'] + '</td>';
                            _0xaf53x2f += '<td id="rptSecSaleHdrVal_ctl0' + _0xaf53x1a + '_tdHdrSecSub" align="center" style="width:120px;background-color: #1d8681; color: white; border: 1px solid black;">';
                            _0xaf53x2f += _0xaf53x2e['d'][_0xaf53x1a]['Sub_Label_1'];
                            _0xaf53x2f += '<input type="hidden" id="rptSecSaleHdrVal_ctl0' + _0xaf53x1a + '_hidHdrSecSaleSub" value=' + _0xaf53x2e['d'][_0xaf53x1a]['value_needed'] + '/>';
                            _0xaf53x2f += '<input type="hidden" id="rptSecSaleHdrVal_ctl0' + _0xaf53x1a + '_hidHdrSecSaleCodeSub" value=' + _0xaf53x2e['d'][_0xaf53x1a]['Sec_Sale_Code'] + '/>';
                            _0xaf53x2f += '<input type="hidden" id="rptSecSaleHdrVal_ctl0' + _0xaf53x1a + '_hidHdrcalcSub" value=' + _0xaf53x2e['d'][_0xaf53x1a]['calc_needed'] + '/>';
                            _0xaf53x2f += '</td>'
                        }
                    }
                }
            };
            _0xaf53x2f += '</tr>';
            _0xaf53x2f += '</tr>';
            $('#rptSecSaleHeader')['append'](_0xaf53x2f);
            var _0xaf53x31 = '';
            $['ajax']({
                type: 'POST',
                url: '../webservice/SecSaleWebService.asmx/GetProductDetail',
                data: '{objPrd_SfCode:' + JSON['stringify'](_0xaf53x24) + '}',
                contentType: 'application/json; charset=utf-8',
                dataType: 'json',
                success: function (_0xaf53x32) {
                    if (_0xaf53x32['d']['length'] > 0) {
                        var _0xaf53x31;
                        var _0xaf53x33 = 0;
                        var _0xaf53x34 = null;
                        var _0xaf53x35 = null;
                        var _0xaf53x36 = null;
                        var _0xaf53x37 = null;
                        var _0xaf53x38 = null;
                        var _0xaf53x35 = null;
                        var _0xaf53x39 = null;
                        var _0xaf53x3a = '';
                        var _0xaf53x3b = 0;
                        var _0xaf53x3c = 0;
                        var _0xaf53x3d = 0.00;
                        var _0xaf53x3e = 0.00;
                        var _0xaf53x3f = 0;
                        var _0xaf53x40 = 0.00;
                        $('#hidprdcnt')['val'](_0xaf53x32['d']['length']);
                        var _0xaf53x41 = [];
                        for (var _0xaf53x1a = 0; _0xaf53x1a < _0xaf53x32['d']['length']; _0xaf53x1a++) {
                            var _0xaf53x42 = _0xaf53x32['d'][_0xaf53x1a]['Product_Detail_Code'];
                            var _0xaf53x43 = _0xaf53x32['d'][_0xaf53x1a]['Product_Description'];
                            var _0xaf53x44 = _0xaf53x32['d'][_0xaf53x1a]['Product_Detail_Name'];
                            var _0xaf53x45 = _0xaf53x32['d'][_0xaf53x1a]['Product_Sale_Unit'];
                            var _0xaf53x46 = _0xaf53x32['d'][_0xaf53x1a]['Prd_grp'];
                            var _0xaf53x47 = _0xaf53x32['d'][_0xaf53x1a]['Calc_Rate'];
                            var _0xaf53x48 = '';
                            if (_0xaf53x47 == 'R') {
                                _0xaf53x48 = _0xaf53x32['d'][_0xaf53x1a]['Retailor_Price']
                            } else {
                                if (_0xaf53x47 == 'M') {
                                    _0xaf53x48 = _0xaf53x32['d'][_0xaf53x1a]['MRP_Price']
                                } else {
                                    if (_0xaf53x47 == 'D') {
                                        _0xaf53x48 = _0xaf53x32['d'][_0xaf53x1a]['Distributor_Price']
                                    } else {
                                        if (_0xaf53x47 == 'N') {
                                            _0xaf53x48 = _0xaf53x32['d'][_0xaf53x1a]['NSR_Price']
                                        } else {
                                            if (_0xaf53x47 == 'T') {
                                                _0xaf53x48 = _0xaf53x32['d'][_0xaf53x1a]['Target_Price']
                                            }
                                        }
                                    }
                                }
                            };
                            var _0xaf53x49 = [];
                            var _0xaf53x4a = [];
                            $('#hid_Calc_Rate')['val'](_0xaf53x47);
                            _0xaf53x31 += '<tr id="trPRod" class="rpttr">';
                            if (_0xaf53x32['d'][_0xaf53x1a]['Product_Detail_Name'] == 'Total') {
                                _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_tdpcode" colSpan="4" align="center" style="border: 1px solid black;background-color:Cyan">';
                                _0xaf53x31 += '<div style="font-size: 12px; font-family: Calibri">';
                                _0xaf53x31 += '<span id="rptProduct_ctl0' + _0xaf53x1a + '_litsno">Total</span>';
                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_hidPCode" value="' + _0xaf53x42 + '"/>';
                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_hidPDesc" value="' + _0xaf53x43 + '"/>';
                                _0xaf53x31 += '</div>';
                                _0xaf53x31 += '</td>';
                                for (var _0xaf53x4b = 0; _0xaf53x4b < _0xaf53x2e['d']['length']; _0xaf53x4b++) {
                                    if (_0xaf53x2e['d'][_0xaf53x4b]['value_needed'] == '1' && _0xaf53x2e['d'][_0xaf53x4b]['Sub_Needed'] != '1') {
                                        _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_tdSecQty" style="border: 1px solid black; height: 30;" align="center" valign="middle" class="DetSecSale">';
                                        _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCode" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Code'] + '"/>';
                                        _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleName" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Name'] + '"/>';
                                        _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleVal" value="' + _0xaf53x2e['d'][_0xaf53x4b]['value_needed'] + '"/>';
                                        _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSalecalc" value="' + _0xaf53x2e['d'][_0xaf53x4b]['calc_needed'] + '"/>';
                                        _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOpr" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sel_Sale_Operator'] + '"/>';
                                        _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Sub_Name'] + '"/>';
                                        _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOB" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Needed'] + '"/>';
                                        _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCB" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Field'] + '"/>';
                                        _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSSFormula" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Der_Formula'] + '"/>';
                                        _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CalculationMode" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalculationMode'] + '"/>';
                                        _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CF_Other" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalcF_Field'] + '"/>';
                                        _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSale_OrderBy" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Order_by'] + '"/>';
                                        _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_TimeStamp"/>';
                                        _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidPTimeSt" />';
                                        _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidDetSl_No" />';
                                        _0xaf53x31 += '</td>';
                                        _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_tdSecVal" style="border: 1px solid black;">';
                                        _0xaf53x31 += '<input type="text" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtval" style="border:none;background-color:Transparent;width:80px;"  maxlength="5" class="rptmar" onkeydown="Allow_Numbers_Valid(event);" readonly="true"/>';
                                        _0xaf53x31 += '<span id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_lblSecSale"></span>';
                                        _0xaf53x31 += '</td>'
                                    } else {
                                        if (_0xaf53x2e['d'][_0xaf53x4b]['value_needed'] == '0' && _0xaf53x2e['d'][_0xaf53x4b]['Sub_Needed'] == '0') {
                                            _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_tdSecQty" style="border: 1px solid black; height: 30;" align="center" valign="middle" class="DetSecSale">';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCode" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Code'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleName" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Name'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleVal" value="' + _0xaf53x2e['d'][_0xaf53x4b]['value_needed'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSalecalc" value="' + _0xaf53x2e['d'][_0xaf53x4b]['calc_needed'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOpr" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sel_Sale_Operator'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Sub_Name'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOB" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Needed'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCB" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Field'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSSFormula" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Der_Formula'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CalculationMode" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalculationMode'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CF_Other" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalcF_Field'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSale_OrderBy" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Order_by'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_TimeStamp"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidPTimeSt" />';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidDetSl_No" />';
                                            _0xaf53x31 += '</td>'
                                        } else {
                                            if (_0xaf53x2e['d'][_0xaf53x4b]['Sub_Needed'] == '1') {
                                                _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_tdSecSub" style="border: 1px solid black; height: 30;" align="center" valign="middle" class="DetSecSale">';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCodeSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Code'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleNameSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Name'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleValSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['value_needed'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSalecalcSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['calc_needed'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOprSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sel_Sale_Operator'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSubSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Sub_Name'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSubNeededSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sub_Needed'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOBSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Needed'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCBSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Field'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSSFormulaSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Der_Formula'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CalculationModeSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalculationMode'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CF_OtherSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalcF_Field'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSale_OrderBySub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Order_by'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hid_CF_Rep_Sub" "/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_TimeStampSub"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidPTimeStSub" />';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidDetSl_NoSub" />';
                                                _0xaf53x31 += '</td>';
                                                if (_0xaf53x2e['d'][_0xaf53x4b]['value_needed'] == '1') {
                                                    _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_tdSecVal" style="border: 1px solid black;">';
                                                    _0xaf53x31 += '<span id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_lblSecSale"></span>';
                                                    _0xaf53x31 += '<input type="text" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtval" style="border:none;background-color:Transparent;width:80px;" maxlength="5"  class="rptmar" onkeydown="Allow_Numbers_Valid(event);" readonly="true"/>';
                                                    _0xaf53x31 += '</td>'
                                                };
                                                _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_tdSecFree" style="border: 1px solid black;">';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCodeFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Code'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleNameFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Name'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleValFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['value_needed'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSalecalcFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['calc_needed'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOprFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sel_Sale_Operator'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSubFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Sub_Name'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSubNeededFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sub_Needed'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOBFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Needed'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCBFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Field'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSSFormulaFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Der_Formula'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CalculationModeFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalculationMode'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CF_OtherFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalcF_Field'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSale_OrderByFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Order_by'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hid_CF_Rep_Free" "/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_TimeStampFree"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidPTimeStFree" />';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidDetSl_NoFree" />';
                                                _0xaf53x31 += '</td>'
                                            }
                                        }
                                    }
                                }
                            } else {
                                if ((_0xaf53x43 == 'Catg_Code') || (_0xaf53x43 == 'Grp_Code')) {
                                    _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_tdpcode" colSpan="4"  style="border: 1px solid black;background-color:LightGrey">';
                                    _0xaf53x31 += '<div style="font-size: 12px; font-family: Calibri">';
                                    _0xaf53x31 += '<span id="rptProduct_ctl0' + _0xaf53x1a + '_litsno">' + _0xaf53x44 + '</span>';
                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_hidPCode" value="' + _0xaf53x42 + '"/>';
                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_hidPDesc" value="' + _0xaf53x43 + '"/>';
                                    _0xaf53x31 += '</div>';
                                    _0xaf53x31 += '</td>';
                                    for (var _0xaf53x4c = 0; _0xaf53x4c < _0xaf53x2e['d']['length']; _0xaf53x4c++) {
                                        var _0xaf53x4d = '';
                                        if (_0xaf53x4c == _0xaf53x2e['d']['length'] - 1) {
                                            _0xaf53x4d = 'background-color:LightGrey;border-right:1px solid black'
                                        } else {
                                            _0xaf53x4d = 'background-color:LightGrey;'
                                        };
                                        if (_0xaf53x2e['d'][_0xaf53x4c]['value_needed'] == '1' && _0xaf53x2e['d'][_0xaf53x4c]['Sub_Needed'] != '1') {
                                            _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x4c + '_tdSecQty" style=' + _0xaf53x4d + ' >';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSaleCode" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Sec_Sale_Code'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSaleName" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Sec_Sale_Name'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSaleVal" value="' + _0xaf53x2e['d'][_0xaf53x4c]['value_needed'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSalecalc" value="' + _0xaf53x2e['d'][_0xaf53x4c]['calc_needed'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSaleOpr" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Sel_Sale_Operator'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSaleSub" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Sec_Sale_Sub_Name'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSaleOB" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Carry_Fwd_Needed'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSaleCB" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Carry_Fwd_Field'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSSFormula" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Der_Formula'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSS_CalculationMode" value="' + _0xaf53x2e['d'][_0xaf53x4c]['CalculationMode'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSS_CF_Other" value="' + _0xaf53x2e['d'][_0xaf53x4c]['CalcF_Field'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSale_OrderBy" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Order_by'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSS_TimeStamp"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidPTimeSt" />';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidDetSl_No" />';
                                            _0xaf53x31 += '</td>';
                                            _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x4c + '_tdSecVal" style=' + _0xaf53x4d + '>';
                                            _0xaf53x31 += '<input type="text" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_txtval" style="border:none;background-color:Transparent;width:80px;"  maxlength="5"  onkeydown="Allow_Numbers_Valid(event);" class="rptmar" readonly="true"/>';
                                            _0xaf53x31 += '<span id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_lblSecSale"></span>';
                                            _0xaf53x31 += '</td>'
                                        } else {
                                            if (_0xaf53x2e['d'][_0xaf53x4c]['value_needed'] == '0' && _0xaf53x2e['d'][_0xaf53x4c]['Sub_Needed'] == '0') {
                                                _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x4c + '_tdSecQty" style=' + _0xaf53x4d + '>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSaleCode" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Sec_Sale_Code'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSaleName" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Sec_Sale_Name'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSaleVal" value="' + _0xaf53x2e['d'][_0xaf53x4c]['value_needed'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSalecalc" value="' + _0xaf53x2e['d'][_0xaf53x4c]['calc_needed'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSaleOpr" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Sel_Sale_Operator'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSaleSub" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Sec_Sale_Sub_Name'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSaleOB" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Carry_Fwd_Needed'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSaleCB" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Carry_Fwd_Field'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSSFormula" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Der_Formula'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSS_CalculationMode" value="' + _0xaf53x2e['d'][_0xaf53x4c]['CalculationMode'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSS_CF_Other" value="' + _0xaf53x2e['d'][_0xaf53x4c]['CalcF_Field'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSecSale_OrderBy" value="' + _0xaf53x2e['d'][_0xaf53x4c]['Order_by'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidSS_TimeStamp"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidPTimeSt" />';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_hidDetSl_No" />';
                                                _0xaf53x31 += '</td>'
                                            } else {
                                                if (_0xaf53x2e['d'][_0xaf53x4c]['Sub_Needed'] == '1') {
                                                    _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x4c + '_tdSecSub" style=' + _0xaf53x4d + '>';
                                                    _0xaf53x31 += '<span id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_lblSecSaleSub">Val</span>';
                                                    _0xaf53x31 += '<input type="text" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4c + '_txtSub" onchange="subchange(this)" maxlength="5"  onkeydown="Allow_Numbers_Valid(event);" style="border:none;background-color:Transparent;width:40px"  class="rptmar"/>';
                                                    _0xaf53x31 += '</td>'
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    _0xaf53x33 += 1;
                                    _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_tdpcode" align="left" style="border: 1px solid black;background-color: white">';
                                    _0xaf53x31 += '<div style="font-size: 12px; font-family: Calibri">';
                                    _0xaf53x31 += '<span id="rptProduct_ctl0' + _0xaf53x1a + '_litsno">' + _0xaf53x33 + '</span>';
                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_hidPCode" value="' + _0xaf53x42 + '"/>';
                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_hidPDesc" value="' + _0xaf53x43 + '"/>';
                                    _0xaf53x31 += '</div>';
                                    _0xaf53x31 += '</td>';
                                    _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_tdpname" align="left" style="border: 1px solid black;background-color: white">';
                                    _0xaf53x31 += '<div style="font-size: 12px; font-family: Calibri">';
                                    _0xaf53x31 += _0xaf53x44;
                                    _0xaf53x31 += '</div>';
                                    _0xaf53x31 += '</td>';
                                    _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_tdpunit" align="left" style="border: 1px solid black;background-color: white">';
                                    _0xaf53x31 += '<div style="font-size: 12px; font-family: Calibri">';
                                    _0xaf53x31 += _0xaf53x45;
                                    _0xaf53x31 += '</div>';
                                    _0xaf53x31 += '</td>';
                                    _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_tdprate" align="left" style="border: 1px solid black;background-color: white">';
                                    _0xaf53x31 += '<div style="font-size: 12px; font-family: Calibri">';
                                    _0xaf53x31 += _0xaf53x48;
                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_hidRate" value="' + _0xaf53x32['d'][_0xaf53x1a]['Retailor_Price'] + '"/>';
                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_hidMRPRate" value="' + _0xaf53x32['d'][_0xaf53x1a]['MRP_Price'] + '"/>';
                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_hidDistRate" value="' + _0xaf53x32['d'][_0xaf53x1a]['Distributor_Price'] + '"/>';
                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_hidNSRRate" value="' + _0xaf53x32['d'][_0xaf53x1a]['NSR_Price'] + '"/>';
                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_hidTargRate" value="' + _0xaf53x32['d'][_0xaf53x1a]['Target_Price'] + '"/>';
                                    _0xaf53x31 += '</div>';
                                    _0xaf53x31 += '</td>';
                                    var _0xaf53x4e = null;
                                    var _0xaf53x4f = false;
                                    for (var _0xaf53x4b = 0; _0xaf53x4b < _0xaf53x2e['d']['length']; _0xaf53x4b++) {
                                        if (_0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Needed'] == '1') {
                                            if (_0xaf53x34 == null) {
                                                _0xaf53x34 = 0;
                                                _0xaf53x34 = parseInt(_0xaf53x34) + 1
                                            }
                                        };
                                        if (_0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Name'] == 'Closing Balance') {
                                            if (_0xaf53x2e['d'][_0xaf53x4b]['Calc_Disable'] == '1') {
                                                _0xaf53x35 = 1
                                            }
                                        };
                                        if (_0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Sub_Name'] == 'Tot+') {
                                            if (_0xaf53x4e != null) {
                                                if (_0xaf53x4f == false) {
                                                    $('#hidPlus')['val'](_0xaf53x4e);
                                                    disable_control();
                                                    _0xaf53x4f = true
                                                }
                                            }
                                        } else {
                                            if (_0xaf53x4f == false) {
                                                if (_0xaf53x2e['d'][_0xaf53x4b]['Sel_Sale_Operator'] == '+') {
                                                    if (_0xaf53x4e == null) {
                                                        _0xaf53x4e = 1
                                                    } else {
                                                        _0xaf53x4e = parseInt(_0xaf53x4e + 1)
                                                    }
                                                }
                                            }
                                        };
                                        if (_0xaf53x36 != null) {
                                            if (_0xaf53x36 == '1') {
                                                $('#hidClBal')['val'](_0xaf53x37);
                                                var _0xaf53x50 = $('#hidClBal')['val']();
                                                if (_0xaf53x50 > 0) {
                                                    if (_0xaf53x38 == null) {
                                                        if (_0xaf53x35 != null) {
                                                            if (_0xaf53x35 == '1') {
                                                                _0xaf53x38 = 1;
                                                                disable_control()
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        } else {
                                            if (_0xaf53x37 == null) {
                                                _0xaf53x37 = 0
                                            } else {
                                                _0xaf53x37 = parseInt(_0xaf53x37) + 1;
                                                if (_0xaf53x2e['d'][_0xaf53x4b]['Sel_Sale_Operator'] == 'C') {
                                                    _0xaf53x36 = '1'
                                                }
                                            }
                                        };
                                        if (_0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Sub_Name'] == 'cust_col') {
                                            var _0xaf53x51 = _0xaf53x2e['d'][_0xaf53x4b]['Order_by'];
                                            $('#hid_Sec_Sale_Order')['val'](_0xaf53x51)
                                        };
                                        if (_0xaf53x39 == null) {
                                            hide_total_row();
                                            _0xaf53x39 = 1
                                        };
                                        var _0xaf53x52 = '';
                                        if (_0xaf53x32['d']['length'] > 0) {
                                            iprodcnt = _0xaf53x32['d']['length'];
                                            if (_0xaf53x34 != null) {
                                                var _0xaf53x53 = parseInt(_0xaf53x34);
                                                if (_0xaf53x53 == iprodcnt * 2) {
                                                    var _0xaf53x54 = 'Cyan';
                                                    var _0xaf53x55 = 'Cyan'
                                                } else {
                                                    var _0xaf53x55 = '#FFF0E5'
                                                }
                                            }
                                        };
                                        _0xaf53x3a = 'style=\'width: 50px;\'';
                                        if (_0xaf53x2e['d'][_0xaf53x4b]['value_needed'] == '1' && _0xaf53x2e['d'][_0xaf53x4b]['Sub_Needed'] != '1') {
                                            _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_tdSecQty" style="border: 1px solid black; height: 30;" align="center" valign="middle" class="DetSecSale">';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCode" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Code'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleName" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Name'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleVal" value="' + _0xaf53x2e['d'][_0xaf53x4b]['value_needed'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSalecalc" value="' + _0xaf53x2e['d'][_0xaf53x4b]['calc_needed'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOpr" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sel_Sale_Operator'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSubNeeded" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sub_Needed'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Sub_Name'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOB" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Needed'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCB" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Field'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSSFormula" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Der_Formula'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CalculationMode" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalculationMode'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CF_Other" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalcF_Field'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSale_OrderBy" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Order_by'] + '"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_TimeStamp"/>';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidPTimeSt" />';
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidDetSl_No" />';
                                            if (_0xaf53x2e['d'][_0xaf53x4b]['Primary_Bill'] != '') {
                                                _0xaf53x31 += '<input type="text" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSale" ' + _0xaf53x3a + '   class="rptmar"   onkeyup="SubQ_Change(this);" maxlength="5"   onkeydown="Allow_Numbers_Valid(event);"  />';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidInvNo" />';
                                                $('#hdnBillSecSale')['val'](_0xaf53x2e['d'][_0xaf53x4b].Sec_Sale_Code)
                                            } else {
                                                _0xaf53x31 += '<input type="text" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSale" ' + _0xaf53x3a + '   class="rptmar"  onkeyup="SubQ_Change(this);" maxlength="5"  onkeydown="Allow_Numbers_Valid(event);"  />'
                                            };
                                            _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hid_CF_Rep_Val" "/>';
                                            _0xaf53x31 += '</td>';
                                            _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_tdSecVal" style="border: 1px solid black;">';
                                            _0xaf53x31 += '<span id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_lblSecSale"></span>';
                                            _0xaf53x31 += '<input type="text" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtval" style="border:none;background-color:Transparent;width:80px;"  class="rptmar"  maxlength="5" onkeydown="Allow_Numbers_Valid(event);" readonly="true"/>';
                                            _0xaf53x31 += '</td>'
                                        } else {
                                            if (_0xaf53x2e['d'][_0xaf53x4b]['value_needed'] == '0' && _0xaf53x2e['d'][_0xaf53x4b]['Sub_Needed'] == '0') {
                                                _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_tdSecQty" style="border: 1px solid black; height: 30;" align="center" valign="middle" class="DetSecSale">';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCode" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Code'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleName" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Name'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleVal" value="' + _0xaf53x2e['d'][_0xaf53x4b]['value_needed'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSalecalc" value="' + _0xaf53x2e['d'][_0xaf53x4b]['calc_needed'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOpr" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sel_Sale_Operator'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Sub_Name'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSubNeeded" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sub_Needed'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOB" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Needed'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCB" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Field'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSSFormula" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Der_Formula'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CalculationMode" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalculationMode'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CF_Other" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalcF_Field'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSale_OrderBy" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Order_by'] + '"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_TimeStamp"/>';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidPTimeSt" />';
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidDetSl_No" />';
                                                if (_0xaf53x2e['d'][_0xaf53x4b]['Primary_Bill'] != '') {
                                                    _0xaf53x31 += '<input type="text" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSale" ' + _0xaf53x3a + '  class="rptmar"  maxlength="5"  onkeydown="Allow_Numbers_Valid(event);"  onkeyup="SubQ_Change(this);" />';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidInvNo" />';
                                                    $('#hdnBillSecSale')['val'](_0xaf53x2e['d'][_0xaf53x4b].Sec_Sale_Code)
                                                } else {
                                                    _0xaf53x31 += '<input type="text" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSale" ' + _0xaf53x3a + '  class="rptmar" maxlength="5"  onkeydown="Allow_Numbers_Valid(event);"  onkeyup="SubQ_Change(this);" />'
                                                };
                                                _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hid_CF_Rep_Val" "/>';
                                                _0xaf53x31 += '</td>'
                                            } else {
                                                if (_0xaf53x2e['d'][_0xaf53x4b]['Sub_Needed'] == '1') {
                                                    _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_tdSecSub" style="border: 1px solid black; height: 30;" align="center" valign="middle" class="DetSecSale">';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCodeSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Code'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleNameSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Name'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleValSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['value_needed'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSalecalcSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['calc_needed'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOprSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sel_Sale_Operator'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSubSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Sub_Name'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSubNeededSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sub_Needed'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOBSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Needed'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCBSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Field'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSSFormulaSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Der_Formula'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CalculationModeSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalculationMode'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CF_OtherSub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalcF_Field'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSale_OrderBySub" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Order_by'] + '"/>';
                                                    _0xaf53x31 += '<input type="text" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSaleSub" ' + _0xaf53x3a + '   class="rptmar"  onkeyup="SubQ_Change(this,' + _0xaf53x2e['d'][_0xaf53x4b]['Sub_Needed'] + ');" maxlength="5"   onkeydown="Allow_Numbers_Valid(event);"  />';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hid_CF_Rep_Sub" "/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_TimeStampSub"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidPTimeStSub" />';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidDetSl_NoSub" />';
                                                    _0xaf53x31 += '</td>';
                                                    if (_0xaf53x2e['d'][_0xaf53x4b]['value_needed'] == '1') {
                                                        _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_tdSecVal" style="border: 1px solid black;">';
                                                        _0xaf53x31 += '<span id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_lblSecSale"></span>';
                                                        _0xaf53x31 += '<input type="text" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtval" style="border:none;background-color:Transparent;width:80px;"  class="rptmar"  maxlength="5"  onkeydown="Allow_Numbers_Valid(event);" readonly="true"/>';
                                                        _0xaf53x31 += '</td>'
                                                    };
                                                    _0xaf53x31 += '<td id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_tdSecFree" style="border: 1px solid black;">';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCodeFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Code'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleNameFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Name'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleValFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['value_needed'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSalecalcFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['calc_needed'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOprFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sel_Sale_Operator'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSubFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sec_Sale_Sub_Name'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSubNeededFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Sub_Needed'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOBFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Needed'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCBFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Carry_Fwd_Field'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSSFormulaFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Der_Formula'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CalculationModeFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalculationMode'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_CF_OtherFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['CalcF_Field'] + '"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSale_OrderByFree" value="' + _0xaf53x2e['d'][_0xaf53x4b]['Order_by'] + '"/>';
                                                    _0xaf53x31 += '<input type="text" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSaleFree" ' + _0xaf53x3a + '   class="rptmar"  onkeyup="Free_Qty_Change(this);"  maxlength="5"  onkeydown="Allow_Numbers_Valid(event);"  />';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hid_CF_Rep_Free" "/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_TimeStampFree"/>';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidPTimeStFree" />';
                                                    _0xaf53x31 += '<input type="hidden" id="rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidDetSl_NoFree" />';
                                                    _0xaf53x31 += '</td>'
                                                }
                                            }
                                        };
                                        var _0xaf53x56 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSale';
                                        _0xaf53x49['push'](_0xaf53x56);
                                        var _0xaf53x57 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtval';
                                        _0xaf53x4a['push'](_0xaf53x57)
                                    }
                                }
                            };
                            var _0xaf53x58 = _0xaf53x42 + '#' + _0xaf53x49 + '#' + _0xaf53x4a;
                            _0xaf53x41['push'](_0xaf53x58)
                        };
                        $('#rptSecSaleHeader')['append'](_0xaf53x31);
                        GetSecSaleTransVal(_0xaf53x25)
                    }
                },
                error: function (_0xaf53x29) { },
                complete: function () { }
            });
            $('#rptSecSaleHeader')['append'](_0xaf53x31)
        },
        error: function (_0xaf53xb) { }
    })
}

function Mgr_OptionEdit(_0xaf53x5a) {
    var _0xaf53xe = [];
    _0xaf53xe = _0xaf53x5a['split']('-');
    var _0xaf53xf = _0xaf53xe[1];
    var _0xaf53x10 = _0xaf53xe[2];
    var _0xaf53x11 = _0xaf53xe[3];
    var _0xaf53x12 = _0xaf53xe[0];
    $('#ddlFieldForce option[value="' + _0xaf53x12 + '"]')['attr']('selected', 'selected');
    BindStockist_DDL(_0xaf53x12);
    $('#ddlStockiest option[value="' + _0xaf53x11 + '"]')['prop']('selected', true);
    $('#ddlMonth option[value="' + _0xaf53xf + '"]')['prop']('selected', true);
    $('#ddlYear option[value="' + _0xaf53x10 + '"]')['prop']('selected', true);
    $('#ddlFieldForce')['attr']('disabled', true);
    $('#ddlStockiest')['attr']('disabled', true);
    $('#ddlMonth')['attr']('disabled', true);
    $('#ddlYear')['attr']('disabled', true)
}

function Validation() {
    if ($('#ddlStockiest')['val']() == -1) {
        createCustomAlert('Please Select Stockist Name');
        return false
    };
    if ($('#ddlMonth')['val']() == 0) {
        createCustomAlert('Please Select Month');
        return false
    };
    if ($('#ddlYear')['val']() == 0) {
        createCustomAlert('Please Select Year');
        return false
    } else {
        return true
    }
}

function GetSecSaleTransVal(_0xaf53x25) {
    $['ajax']({
        type: 'POST',
        url: '../webservice/SecSaleWebService.asmx/Get_Trans',
        data: '{objStocKProd:' + JSON['stringify'](_0xaf53x25) + ' }',
        contentType: 'application/json; charset=utf-8',
        dataType: 'json',
        success: function (_0xaf53x18) {
            var _0xaf53x5d = _0xaf53x18['d'];
            if (_0xaf53x5d == '0') {
                $('#hdnOptionMonth')['val']('Current')
            } else {
                GetTransCount()
            };
            CheckPrimaryField()
        },
        error: function (_0xaf53x29) { }
    })
}

function GetPreMonth_Count(_0xaf53x25) {
    $('#hidPre_MonthCnt')['val']('');
    $['ajax']({
        type: 'POST',
        url: '../webservice/SecSaleWebService.asmx/Get_Previous_Month_Cnt',
        data: '{objStocKProd:' + JSON['stringify'](_0xaf53x25) + ' }',
        contentType: 'application/json; charset=utf-8',
        dataType: 'json',
        success: function (_0xaf53x18) {
            var _0xaf53x5d = _0xaf53x18['d'];
            if (_0xaf53x5d == '1') {
                $('#hidPre_MonthCnt')['val'](_0xaf53x5d)
            } else {
                $('#hidPre_MonthCnt')['val'](_0xaf53x5d)
            }
        },
        error: function (_0xaf53x29) { }
    })
}

function CheckPrimaryField() {
    $['ajax']({
        type: 'POST',
        url: '../webservice/SecSaleWebService.asmx/GetPrimaryField',
        data: '{}',
        contentType: 'application/json; charset=utf-8',
        dataType: 'json',
        success: function (_0xaf53x18) {
            if (_0xaf53x18['d']) {
                Primary_Field_Value()
            }
        },
        error: function (_0xaf53x29) { }
    })
}

function Primary_Field_Value() {
    var _0xaf53x61 = $('#ddlStockiest')['val']();
    var _0xaf53xf = $('#ddlMonth')['val']();
    var _0xaf53x10 = $('#ddlYear')['val']();
    var _0xaf53x24 = '';
    if ($('#ddlFieldForce')['val']() != null) {
        _0xaf53x24 = $('#ddlFieldForce')['val']()
    } else {
        _0xaf53x24 = $('#SS_SfCode')['val']()
    };
    var _0xaf53x62 = _0xaf53xf + '^' + _0xaf53x10 + '^' + _0xaf53x61 + '^' + _0xaf53x24;
    $['ajax']({
        type: 'POST',
        url: '../webservice/SecSaleWebService.asmx/BindPrimaryField',
        data: '{objPrimary:' + JSON['stringify'](_0xaf53x62) + ' }',
        contentType: 'application/json; charset=utf-8',
        dataType: 'json',
        success: function (_0xaf53x18) {
            if (_0xaf53x18['d']['length'] > 0) {
                var _0xaf53x63 = [];
                $('#rptSecSaleHeader tr[id^="trPRod"]')['not']('.tHeadCss')['each'](function (_0xaf53x1a) {
                    var _0xaf53x64 = 'rptProduct_ctl0' + _0xaf53x1a + '_hidPCode';
                    if ($('#' + _0xaf53x64)['val']() != 'Tot_Prod') {
                        for (var _0xaf53x4c = 0; _0xaf53x4c < _0xaf53x18['d']['length']; _0xaf53x4c++) {
                            var _0xaf53x65 = _0xaf53x18['d'][_0xaf53x4c]['Product_ERP_Code'];
                            if ($('#' + _0xaf53x64)['val']() == _0xaf53x65) {
                                $(this)['find']('td')['each'](function (_0xaf53x4b) {
                                    var _0xaf53x66 = $('#hid_Param_Cnt')['val']();
                                    if (_0xaf53x66 > _0xaf53x4b) {
                                        var _0xaf53x67 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCode';
                                        var _0xaf53x68 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSale ';
                                        var _0xaf53x69 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtval';
                                        var _0xaf53x6a = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSub';
                                        if ($('#' + _0xaf53x67)['val']() == _0xaf53x18['d'][_0xaf53x4c]['Sec_Sale_Code']) {
                                            $('#' + _0xaf53x68)['val'](_0xaf53x18['d'][_0xaf53x4c].Sale_Qty);
                                            _0xaf53x63['push'](_0xaf53x18['d'][_0xaf53x4c]['Sale_Qty'] + '^' + _0xaf53x18['d'][_0xaf53x4c]['Sec_Sale_Code'] + '^' + _0xaf53x68 + '^' + _0xaf53x1a);
                                            if ($('#' + _0xaf53x68)['val']() == '0') {
                                                $('#' + _0xaf53x68)['removeAttr']('disabled');
                                                $('#' + _0xaf53x68)['val']('')
                                            } else {
                                                $('#' + _0xaf53x68)['attr']('disabled', 'disabled')
                                            }
                                        }
                                    }
                                })
                            }
                        }
                    }
                });
                if ($('#hdnOptionMonth')['val']() == 'Previous') {
                    CalulateClosing_Recipt_1(_0xaf53x63)
                }
            }
        },
        error: function (_0xaf53x29) { }
    })
}

function CalulateClosing_Recipt_1(_0xaf53x63) {
    var _0xaf53x4b = $('#hdnClsId')['val']();
    for (var _0xaf53x1a = 0; _0xaf53x1a < _0xaf53x63['length']; _0xaf53x1a++) {
        var _0xaf53x6c = _0xaf53x63[_0xaf53x1a];
        var _0xaf53xe = [];
        _0xaf53xe = _0xaf53x6c['split']('^');
        var _0xaf53x67 = 'rptProduct_ctl0' + _0xaf53xe[3] + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCode';
        var _0xaf53x68 = 'rptProduct_ctl0' + _0xaf53xe[3] + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSale ';
        var _0xaf53x69 = 'rptProduct_ctl0' + _0xaf53xe[3] + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtval';
        var _0xaf53x6a = 'rptProduct_ctl0' + _0xaf53xe[3] + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSub';
        var _0xaf53x5 = _0xaf53xe[0];
        var _0xaf53x6d = $('#' + _0xaf53x68)['val']();
        if ($('#' + _0xaf53x68)['val']() == '') {
            _0xaf53x6d = 0
        };
        var _0xaf53x6e = parseInt(_0xaf53x5) + parseInt(_0xaf53x6d);
        $('#' + _0xaf53x68)['val'](_0xaf53x6e)
    }
}

function GetTransCount() {
    var _0xaf53x70 = $('#rptSecSaleHeader tr[id^="trPRod"] ')['not']('.tHeadCss')['length'];
    var _0xaf53x61 = $('#ddlStockiest')['val']();
    var _0xaf53xf = $('#ddlMonth')['val']();
    var _0xaf53x10 = $('#ddlYear')['val']();
    var _0xaf53x24 = '';
    if ($('#ddlFieldForce')['val']() != null) {
        _0xaf53x24 = $('#ddlFieldForce')['val']()
    } else {
        _0xaf53x24 = $('#SS_SfCode')['val']()
    };
    var _0xaf53x62 = _0xaf53xf + '^' + _0xaf53x10 + '^' + _0xaf53x61 + '^' + _0xaf53x24;
    $['ajax']({
        type: 'POST',
        url: '../webservice/SecSaleWebService.asmx/Get_Trans_Head_Cnt',
        data: '{objCnt:' + JSON['stringify'](_0xaf53x62) + ' }',
        contentType: 'application/json; charset=utf-8',
        dataType: 'json',
        success: function (_0xaf53x18) {
            var _0xaf53x5 = _0xaf53x18['d'];
            if (_0xaf53x5 == '1') {
                var _0xaf53x25 = _0xaf53xf + '^' + _0xaf53x10 + '^' + _0xaf53x61 + '^' + _0xaf53x24;
                GetPreMonth_Count(_0xaf53x25);
                GetCurrentMonthQty();
                $('#hdnOptionMonth')['val']('Current')
            } else {
                Get_PreviousMothQty();
                $('#hdnOptionMonth')['val']('Previous')
            }
        },
        error: function (_0xaf53x71) { }
    })
}

function Get_PreviousMothQty() {
    var _0xaf53x70 = $('#rptSecSaleHeader tr[id^="trPRod"] ')['not']('.tHeadCss')['length'];
    var _0xaf53x61 = $('#ddlStockiest')['val']();
    var _0xaf53xf = $('#ddlMonth')['val']();
    var _0xaf53x10 = $('#ddlYear')['val']();
    var _0xaf53x24 = '';
    if ($('#ddlFieldForce')['val']() != null) {
        _0xaf53x24 = $('#ddlFieldForce')['val']()
    } else {
        _0xaf53x24 = $('#SS_SfCode')['val']()
    };
    var _0xaf53x62 = _0xaf53xf + '^' + _0xaf53x10 + '^' + _0xaf53x61 + '^' + _0xaf53x24;
    $['ajax']({
        type: 'POST',
        url: '../webservice/SecSaleWebService.asmx/GetPreviousMonthOpeing',
        data: '{objPrevious:' + JSON['stringify'](_0xaf53x62) + ' }',
        contentType: 'application/json; charset=utf-8',
        dataType: 'json',
        success: function (_0xaf53x18) {
            if (_0xaf53x18['d']['length'] > 0) {
                $('#rptSecSaleHeader tr[id^="trPRod"]')['not']('.tHeadCss')['each'](function (_0xaf53x1a) {
                    var _0xaf53x64 = 'rptProduct_ctl0' + _0xaf53x1a + '_hidPCode';
                    for (var _0xaf53x4c = 0; _0xaf53x4c < _0xaf53x18['d']['length']; _0xaf53x4c++) {
                        var _0xaf53x65 = _0xaf53x18['d'][_0xaf53x4c]['Product_Detail_Code'];
                        if ($('#' + _0xaf53x64)['val']() == _0xaf53x65) {
                            $(this)['find']('td')['each'](function (_0xaf53x4b) {
                                var _0xaf53x66 = $('#hid_Param_Cnt')['val']();
                                if (_0xaf53x66 > _0xaf53x4b) {
                                    var _0xaf53x73 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSubNeededSub';
                                    if ($('#' + _0xaf53x73)['val']() == '1') {
                                        var _0xaf53x6a = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSaleSub';
                                        var _0xaf53x74 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSaleFree';
                                        var _0xaf53x75 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCodeSub';
                                        var _0xaf53x76 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCodeFree';
                                        var _0xaf53x4 = $('#SS_DivCode')['val']();
                                        if (_0xaf53x18['d'][_0xaf53x4c]['CalcF_Field'] != null) {
                                            if ($('#' + _0xaf53x75)['val']() == _0xaf53x18['d'][_0xaf53x4c]['CalcF_Field']) {
                                                $('#' + _0xaf53x74)['val'](_0xaf53x18['d'][_0xaf53x4c].Sec_Sale_Free);
                                                if (_0xaf53x18['d'][_0xaf53x4c]['Sub_Needed'] == '1') {
                                                    $('#' + _0xaf53x6a)['val'](_0xaf53x18['d'][_0xaf53x4c].Sec_Sale_Sub)
                                                } else {
                                                    $('#' + _0xaf53x6a)['val'](_0xaf53x18['d'][_0xaf53x4c].Sec_Sale_Qty)
                                                };
                                                if ($('#' + _0xaf53x6a)['val']() == '0') {
                                                    $('#' + _0xaf53x6a)['val']('');
                                                    $('#' + _0xaf53x6a)['attr']('disabled', 'disabled')
                                                };
                                                if ($('#' + _0xaf53x74)['val']() == '0') {
                                                    $('#' + _0xaf53x74)['val']('');
                                                    $('#' + _0xaf53x74)['attr']('disabled', 'disabled')
                                                };
                                                if ($('#' + _0xaf53x6a)['val']() > 0 || $('#' + _0xaf53x74)['val']() > 0) {
                                                    $('#' + _0xaf53x6a)['attr']('disabled', 'disabled');
                                                    $('#' + _0xaf53x74)['attr']('disabled', 'disabled')
                                                }
                                            };
                                            if ($('#' + _0xaf53x75)['val']() == _0xaf53x18['d'][_0xaf53x4c]['Carry_Field_Code']) {
                                                $('#' + _0xaf53x74)['val'](_0xaf53x18['d'][_0xaf53x4c].Sec_Sale_Free);
                                                if (_0xaf53x18['d'][_0xaf53x4c]['Sub_Needed'] == '1') {
                                                    $('#' + _0xaf53x6a)['val'](_0xaf53x18['d'][_0xaf53x4c].Sec_Sale_Sub)
                                                } else {
                                                    $('#' + _0xaf53x6a)['val'](_0xaf53x18['d'][_0xaf53x4c].Sec_Sale_Qty)
                                                };
                                                $('#hdnClsId')['val'](_0xaf53x4b);
                                                if ($('#' + _0xaf53x6a)['val']() == '0') {
                                                    $('#' + _0xaf53x6a)['val']('')
                                                };
                                                if ($('#' + _0xaf53x74)['val']() == '0') {
                                                    $('#' + _0xaf53x74)['val']('')
                                                } else { }
                                            }
                                        };
                                        if ($('#' + _0xaf53x6a)['val']() == '0') {
                                            $('#' + _0xaf53x6a)['val']('')
                                        };
                                        if ($('#' + _0xaf53x74)['val']() == '0') {
                                            $('#' + _0xaf53x74)['val']('')
                                        }
                                    } else {
                                        var _0xaf53x67 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCode';
                                        var _0xaf53x68 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSale ';
                                        var _0xaf53x69 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtval';
                                        var _0xaf53x6a = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSub';
                                        var _0xaf53x4 = $('#SS_DivCode')['val']();
                                        if (_0xaf53x18['d'][_0xaf53x4c]['CalcF_Field'] != null) {
                                            if ($('#' + _0xaf53x67)['val']() == _0xaf53x18['d'][_0xaf53x4c]['CalcF_Field']) {
                                                if (_0xaf53x18['d'][_0xaf53x4c]['Sub_Needed'] == '1') {
                                                    $('#' + _0xaf53x68)['val'](_0xaf53x18['d'][_0xaf53x4c].Sec_Sale_Sub)
                                                } else {
                                                    $('#' + _0xaf53x68)['val'](_0xaf53x18['d'][_0xaf53x4c].Sec_Sale_Qty)
                                                };
                                                if ($('#' + _0xaf53x68)['val']() == '0') {
                                                    $('#' + _0xaf53x68)['val']('');
                                                    $('#' + _0xaf53x68)['attr']('disabled', 'disabled')
                                                } else {
                                                    $('#' + _0xaf53x68)['attr']('disabled', 'disabled')
                                                }
                                            };
                                            if ($('#' + _0xaf53x67)['val']() == _0xaf53x18['d'][_0xaf53x4c]['Carry_Field_Code']) {
                                                if (_0xaf53x18['d'][_0xaf53x4c]['Sub_Needed'] == '1') {
                                                    $('#' + _0xaf53x68)['val'](_0xaf53x18['d'][_0xaf53x4c].Sec_Sale_Sub)
                                                } else {
                                                    $('#' + _0xaf53x68)['val'](_0xaf53x18['d'][_0xaf53x4c].Sec_Sale_Qty)
                                                };
                                                $('#hdnClsId')['val'](_0xaf53x4b);
                                                if ($('#' + _0xaf53x68)['val']() == '0') {
                                                    $('#' + _0xaf53x68)['removeAttr']('disabled');
                                                    $('#' + _0xaf53x68)['val']('')
                                                } else { };
                                                if ($('#' + _0xaf53x68)['val']() > 0) {
                                                    $('#' + _0xaf53x68)['trigger']('keyup')
                                                }
                                            }
                                        };
                                        if ($('#' + _0xaf53x68)['val']() == '0') {
                                            $('#' + _0xaf53x68)['val']('')
                                        };
                                        if ($('#' + _0xaf53x69)['val']() == '0.00') {
                                            $('#' + _0xaf53x69)['val']('')
                                        }
                                    }
                                }
                            })
                        }
                    }
                })
            }
        },
        error: function (_0xaf53x71) { }
    })
}

function GetCurrentMonthQty() {
    var _0xaf53x70 = $('#rptSecSaleHeader tr[id^="trPRod"] ')['not']('.tHeadCss')['length'];
    var _0xaf53x5d = $('#hidPre_MonthCnt')['val']();
    var _0xaf53x61 = $('#ddlStockiest')['val']();
    var _0xaf53xf = $('#ddlMonth')['val']();
    var _0xaf53x10 = $('#ddlYear')['val']();
    var _0xaf53x65 = [];
    var _0xaf53x56 = [];
    var _0xaf53x78 = [];
    var _0xaf53x79 = [];
    var _0xaf53x24 = '';
    if ($('#ddlFieldForce')['val']() != null) {
        _0xaf53x24 = $('#ddlFieldForce')['val']()
    } else {
        _0xaf53x24 = $('#SS_SfCode')['val']()
    };
    var _0xaf53x7a = '';
    var _0xaf53x62 = _0xaf53xf + '^' + _0xaf53x10 + '^' + _0xaf53x61 + '^' + _0xaf53x24;
    var _0xaf53x7b = [];
    var _0xaf53x7c = [];
    var _0xaf53x7d = [];
    $['ajax']({
        type: 'POST',
        url: '../webservice/SecSaleWebService.asmx/GetCurrentMonth',
        data: '{objCurrent:' + JSON['stringify'](_0xaf53x62) + '}',
        contentType: 'application/json; charset=utf-8',
        dataType: 'json',
        success: function (_0xaf53x18) {
            if (_0xaf53x18['d']['length'] > 0) {
                $('#rptSecSaleHeader tr[id^="trPRod"]')['not']('.tHeadCss')['each'](function (_0xaf53x1a) {
                    var _0xaf53x7e = [];
                    var _0xaf53x64 = 'rptProduct_ctl0' + _0xaf53x1a + '_hidPCode';
                    _0xaf53x65['push']($('#' + _0xaf53x64)['val']());
                    for (var _0xaf53x4c = 0; _0xaf53x4c < _0xaf53x18['d']['length']; _0xaf53x4c++) {
                        if ($('#' + _0xaf53x64)['val']() == _0xaf53x18['d'][_0xaf53x4c]['Product_Detail_Code']) {
                            var _0xaf53x7f = _0xaf53x18['d'][_0xaf53x4c]['Product_Detail_Code'];
                            var _0xaf53x80 = _0xaf53x18['d'][_0xaf53x4c]['ArrSec_Sale_Code'];
                            var _0xaf53x81 = _0xaf53x18['d'][_0xaf53x4c]['ArrSec_Sale_Qty'];
                            var _0xaf53x82 = _0xaf53x18['d'][_0xaf53x4c]['ArrSec_Sale_Value'];
                            var _0xaf53x83 = _0xaf53x18['d'][_0xaf53x4c]['ArrSec_Sale_Sub'];
                            var _0xaf53x84 = _0xaf53x18['d'][_0xaf53x4c]['ArrSec_Sale_Free'];
                            var _0xaf53x85 = _0xaf53x18['d'][_0xaf53x4c]['ArrTimeStamp_Head'];
                            var _0xaf53x86 = _0xaf53x18['d'][_0xaf53x4c]['ArrTimeStamp_Prd'];
                            var _0xaf53x87 = _0xaf53x18['d'][_0xaf53x4c]['ArrTimeStamp_Value'];
                            var _0xaf53x66 = $('#hid_Param_Cnt')['val']();
                            for (var _0xaf53x4b = 0; _0xaf53x4b < _0xaf53x66; _0xaf53x4b++) {
                                var _0xaf53x88 = $['trim'](_0xaf53x80[_0xaf53x4b]);
                                var _0xaf53x89 = $['trim'](_0xaf53x81[_0xaf53x4b]);
                                var _0xaf53x8a = $['trim'](_0xaf53x82[_0xaf53x4b]);
                                var _0xaf53x8b = $['trim'](_0xaf53x83[_0xaf53x4b]);
                                var _0xaf53x8c = $['trim'](_0xaf53x84[_0xaf53x4b]);
                                var _0xaf53x8d = $['trim'](_0xaf53x85[_0xaf53x4b]);
                                var _0xaf53x8e = $['trim'](_0xaf53x86[_0xaf53x4b]);
                                var _0xaf53x8f = $['trim'](_0xaf53x87[_0xaf53x4b]);
                                var _0xaf53x73 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSubNeededSub';
                                var _0xaf53x4 = $('#SS_DivCode')['val']();
                                if ($('#' + _0xaf53x73)['val']() == '1') {
                                    var _0xaf53x6a = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSaleSub';
                                    var _0xaf53x74 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSaleFree';
                                    var _0xaf53x75 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCodeSub';
                                    var _0xaf53x76 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCodeFree';
                                    var _0xaf53x90 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOBSub';
                                    var _0xaf53x91 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidDetSl_NoSub';
                                    var _0xaf53x92 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidPTimeStSub';
                                    var _0xaf53x93 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_TimeStampSub';
                                    var _0xaf53x94 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidPTimeStFree';
                                    var _0xaf53x95 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_TimeStampFree';
                                    var _0xaf53x96 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtval';
                                    if ($('#' + _0xaf53x90)['val']() == '1') {
                                        _0xaf53x7a = $('#' + _0xaf53x75)['val']()
                                    };
                                    var _0xaf53x97 = _0xaf53x7a;
                                    if ($('#hidPre_MonthCnt')['val']() == '1') {
                                        if ($('#' + _0xaf53x90)['val']() == '1') {
                                            _0xaf53x7a = $('#' + _0xaf53x75)['val']();
                                            if ($['trim'](_0xaf53x88) == $['trim'](_0xaf53x7a)) {
                                                $('#' + _0xaf53x6a)['attr']('disabled', 'disabled');
                                                $('#' + _0xaf53x74)['attr']('disabled', 'disabled')
                                            } else { }
                                        }
                                    } else { };
                                    if ($['trim'](_0xaf53x88) == $['trim']($('#' + _0xaf53x75)['val']())) {
                                        $('#' + _0xaf53x6a)['val'](_0xaf53x8b);
                                        $('#' + _0xaf53x74)['val'](_0xaf53x8c);
                                        $('#' + _0xaf53x91)['val'](_0xaf53x18['d'][_0xaf53x4c].SS_Det_Sl_No);
                                        $('#' + _0xaf53x92)['val'](_0xaf53x8e);
                                        $('#' + _0xaf53x93)['val'](_0xaf53x8f);
                                        $('#' + _0xaf53x94)['val'](_0xaf53x8e);
                                        $('#' + _0xaf53x95)['val'](_0xaf53x8f);
                                        $('#' + _0xaf53x96)['val'](_0xaf53x8a);
                                        var _0xaf53x98 = $('#' + _0xaf53x6a)['val']();
                                        if (_0xaf53x98 == '0') {
                                            $('#' + _0xaf53x6a)['val']('')
                                        } else { };
                                        var _0xaf53x99 = $('#' + _0xaf53x74)['val']();
                                        if (_0xaf53x99 == '0') {
                                            $('#' + _0xaf53x74)['val']('')
                                        } else { }
                                    };
                                    if ($('#' + _0xaf53x96)['val']() == '0') {
                                        $('#' + _0xaf53x96)['val']('')
                                    };
                                    if ($('#' + _0xaf53x6a)['val']() == '0') {
                                        $('#' + _0xaf53x6a)['val']('')
                                    } else {
                                        if ($('#' + _0xaf53x74)['val']() == '0') {
                                            $('#' + _0xaf53x74)['val']('')
                                        }
                                    }
                                } else {
                                    var _0xaf53x67 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCode';
                                    var _0xaf53x68 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSale ';
                                    var _0xaf53x69 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtval';
                                    var _0xaf53x6a = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSub';
                                    var _0xaf53x91 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidDetSl_No';
                                    var _0xaf53x9a = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidPTimeSt';
                                    var _0xaf53x9b = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_TimeStamp';
                                    var _0xaf53x90 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleOB';
                                    if ($('#' + _0xaf53x90)['val']() == '1') {
                                        _0xaf53x7a = $('#' + _0xaf53x67)['val']()
                                    };
                                    _0xaf53x56['push']($('#' + _0xaf53x67)['val']());
                                    _0xaf53x7c['push'](_0xaf53x9a);
                                    _0xaf53x7d['push'](_0xaf53x9b);
                                    _0xaf53x78['push'](_0xaf53x68);
                                    _0xaf53x79['push'](_0xaf53x69);
                                    var _0xaf53x9c = $('#' + _0xaf53x67)['val']();
                                    var _0xaf53x88 = $['trim'](_0xaf53x80[_0xaf53x4b]);
                                    var _0xaf53x9d = _0xaf53x8e;
                                    var _0xaf53x9e = _0xaf53x7d[_0xaf53x4b];
                                    var _0xaf53x97 = _0xaf53x7a;
                                    if ($('#hidPre_MonthCnt')['val']() == '1') {
                                        if ($['trim'](_0xaf53x88) == $['trim'](_0xaf53x97)) {
                                            $('#' + _0xaf53x68)['attr']('disabled', 'disabled')
                                        }
                                    } else { };
                                    if ($['trim'](_0xaf53x88) == $['trim'](_0xaf53x9c)) {
                                        $('#' + _0xaf53x68)['val'](_0xaf53x89);
                                        $('#' + _0xaf53x69)['val'](_0xaf53x8a);
                                        $('#' + _0xaf53x9a)['val'](_0xaf53x8e);
                                        $('#' + _0xaf53x9b)['val'](_0xaf53x8f);
                                        $('#' + _0xaf53x91)['val'](_0xaf53x18['d'][_0xaf53x4c].SS_Det_Sl_No);
                                        var _0xaf53x98 = $('#' + _0xaf53x68)['val']();
                                        if (_0xaf53x98 == '0') {
                                            $('#' + _0xaf53x68)['val']('')
                                        } else { };
                                        var _0xaf53x99 = $('#' + _0xaf53x69)['val']();
                                        if (_0xaf53x99 == '0.00' || _0xaf53x99 == '0') {
                                            $('#' + _0xaf53x69)['val']('')
                                        }
                                    };
                                    if ($('#' + _0xaf53x68)['val']() == '0') {
                                        $('#' + _0xaf53x68)['val']('')
                                    } else {
                                        if ($('#' + _0xaf53x69)['val']() == '0.00') {
                                            $('#' + _0xaf53x69)['val']('')
                                        }
                                    };
                                    if ($('#' + _0xaf53x68)['val']() > 0) {
                                        $('#' + _0xaf53x68)['trigger']('keyup')
                                    }
                                }
                            }
                        }
                    }
                })
            }
        },
        error: function (_0xaf53x71) { }
    })
}

function GetSecSaleQty(_0xaf53x41) {
    var _0xaf53x61 = $('#ddlStockiest')['val']();
    var _0xaf53xf = $('#ddlMonth')['val']();
    var _0xaf53x10 = $('#ddlYear')['val']();
    var _0xaf53x24 = '';
    if ($('#ddlFieldForce')['val']() != null) {
        _0xaf53x24 = $('#ddlFieldForce')['val']()
    } else {
        _0xaf53x24 = $('#SS_SfCode')['val']()
    };
    for (var _0xaf53x1a = 0; _0xaf53x1a < _0xaf53x41['length']; _0xaf53x1a++) {
        var _0xaf53xa0 = _0xaf53x41[_0xaf53x1a];
        var _0xaf53xe = [];
        _0xaf53xe = _0xaf53xa0['split']('#');
        var _0xaf53xa1 = _0xaf53xe[0];
        var _0xaf53xa2 = _0xaf53xe[1];
        var _0xaf53xa3 = [];
        _0xaf53xa3 = _0xaf53xa2['split'](',');
        var _0xaf53x7e = [];
        var _0xaf53x62 = _0xaf53xf + '^' + _0xaf53x10 + '^' + _0xaf53x61 + '^' + _0xaf53xa1 + '^' + _0xaf53x24;
        _0xaf53x7e['push'](_0xaf53x62);
        $['ajax']({
            type: 'POST',
            url: '../webservice/SecSaleWebService.asmx/GetTransSSQty',
            data: '{objTransDel:' + JSON['stringify'](_0xaf53x62) + ' }',
            contentType: 'application/json; charset=utf-8',
            dataType: 'json',
            success: function (_0xaf53x18) {
                if (_0xaf53x18['d']['length'] > 0) {
                    for (var _0xaf53x4c = 0; _0xaf53x4c < _0xaf53xa3['length']; _0xaf53x4c++) {
                        var _0xaf53xa4 = _0xaf53xa3[_0xaf53x4c];
                        $('#' + _0xaf53xa4)['val'](_0xaf53x18['d'][_0xaf53x4c].Sec_Sale_Qty);
                        var _0xaf53x98 = $('#' + _0xaf53xa4)['val']();
                        if (_0xaf53x98 == '0') {
                            $('#' + _0xaf53xa4)['val']('')
                        }
                    }
                }
            },
            error: function (_0xaf53x71) { }
        })
    }
}

function qtyChange(_0xaf53x6) {
    var _0xaf53xa6 = _0xaf53x6['id'];
    var _0xaf53xa7 = _0xaf53x6['value'];
    var _0xaf53xa8 = _0xaf53x6['id'];
    var _0xaf53xa9 = 0;
    _0xaf53xa6 = _0xaf53xa6['substring'](0, _0xaf53xa6['indexOf']('txtSecSale'));
    var _0xaf53xaa = _0xaf53xa6['substring'](0, _0xaf53xa6['indexOf']('rptDetSecSale'));
    var _0xaf53xab;
    var _0xaf53xac;
    var _0xaf53xad;
    var _0xaf53x47 = $('#hid_Calc_Rate')['val']();
    if (_0xaf53x47 == 'R') {
        _0xaf53xab = _0xaf53xaa + 'hidRate';
        _0xaf53xac = document['getElementById'](_0xaf53xab);
        _0xaf53xad = _0xaf53xac['value']
    } else {
        if (_0xaf53x47 == 'M') {
            _0xaf53xab = _0xaf53xaa + 'hidMRPRate';
            _0xaf53xac = document['getElementById'](_0xaf53xab);
            _0xaf53xad = _0xaf53xac['value']
        } else {
            if (_0xaf53x47 == 'D') {
                _0xaf53xab = _0xaf53xaa + 'hidDistRate';
                _0xaf53xac = document['getElementById'](_0xaf53xab);
                _0xaf53xad = _0xaf53xac['value']
            } else {
                if (_0xaf53x47 == 'N') {
                    _0xaf53xab = _0xaf53xaa + 'hidNSRRate';
                    _0xaf53xac = document['getElementById'](_0xaf53xab);
                    _0xaf53xad = _0xaf53xac['value']
                } else {
                    if (_0xaf53x47 == 'T') {
                        _0xaf53xab = _0xaf53xaa + 'hidTargRate';
                        _0xaf53xac = document['getElementById'](_0xaf53xab);
                        _0xaf53xad = _0xaf53xac['value']
                    }
                }
            }
        }
    };
    if ((_0xaf53xa7 != '') && (_0xaf53xad != '')) {
        _0xaf53xa9 = parseFloat(_0xaf53xa7) * parseFloat(_0xaf53xad)
    };
    var _0xaf53xae = _0xaf53xa6 + 'txtval';
    var _0xaf53xaf = document['getElementById'](_0xaf53xae);
    if (_0xaf53xaf != null) {
        var _0xaf53xb0 = _0xaf53xaf['id'];
        if (_0xaf53xb0 != null) {
            _0xaf53xaf['value'] = _0xaf53xa9;
            _0xaf53xaf['value'] = parseFloat(_0xaf53xaf['value'])['toFixed'](2);
            var _0xaf53xb1 = _0xaf53xaf['value'];
            if (_0xaf53xb1 == '0.00') {
                $('#' + _0xaf53xae)['val']('')
            } else {
                if (_0xaf53xb1 < 0) {
                    $('#' + _0xaf53xae)['val']('')
                }
            }
        }
    };
    var _0xaf53xb2 = _0xaf53x6['id'];
    _0xaf53xb2 = _0xaf53xb2['substring'](0, _0xaf53xb2['indexOf']('txtSecSale'));
    _0xaf53xb2 = _0xaf53xb2['substring'](0, _0xaf53xb2['length'] - 2);
    var _0xaf53xb3 = _0xaf53xb2;
    var _0xaf53xb4 = $('#hidPlus')['attr']('id');
    var _0xaf53xb5 = $('#hidPlus')['val']();
    var _0xaf53xb6 = _0xaf53xb3 + _0xaf53xb5 + '_txtSecSale';
    var _0xaf53xb7 = _0xaf53xb5;
    var _0xaf53xb8 = $('#' + _0xaf53xb6)['attr']('id');
    var _0xaf53xb9;
    var _0xaf53xba;
    var _0xaf53xbb;
    var _0xaf53xbc;
    var _0xaf53xbd;
    var _0xaf53xbe;
    var _0xaf53xbf = _0xaf53xb3 + _0xaf53xb5 + '_txtval';
    var _0xaf53xc0 = $('#' + _0xaf53xbf)['attr']('id');
    var _0xaf53xc1 = _0xaf53xb5;
    var _0xaf53xc2 = 0;
    if (_0xaf53xb8 != null) {
        for (i = 0; i < parseInt(_0xaf53xb7) ; i++) {
            _0xaf53xb9 = _0xaf53xb3 + i + '_txtSecSale';
            _0xaf53xba = $('#' + _0xaf53xb9)['val']();
            hid_plus_opr_cntrl_id = _0xaf53xb3 + i + '_hidSecSaleOpr';
            hid_plus_cur_opr_cntrl_id = $('#' + hid_plus_opr_cntrl_id)['val']();
            if (parseInt(_0xaf53xba) > 0 || parseInt(_0xaf53xba) < 0) {
                if (hid_plus_cur_opr_cntrl_id == '+') {
                    _0xaf53xc2 = parseInt(_0xaf53xc2) + parseInt(_0xaf53xba)
                }
            }
        };
        if (_0xaf53xc2 == '0') {
            $('#' + _0xaf53xb8)['val']('')
        } else {
            $('#' + _0xaf53xb8)['val'](_0xaf53xc2)
        };
        if (_0xaf53xc0 != null) {
            var _0xaf53xc3 = (_0xaf53xc2 * _0xaf53xad)['toFixed'](2);
            if (_0xaf53xc3 == '0.00' || _0xaf53xc3 == '0') {
                $('#' + _0xaf53xc0)['val']('')
            } else {
                $('#' + _0xaf53xc0)['val'](_0xaf53xc3)
            }
        }
    };
    var _0xaf53xc4 = $('#hidClBal')['attr']('id');
    var _0xaf53xc5 = $('#hidClBal')['val']();
    var _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSale';
    var _0xaf53xc7 = _0xaf53xc5;
    var _0xaf53xc8 = $('#' + _0xaf53xc6)['attr']('id');
    var _0xaf53xc9;
    var _0xaf53xca;
    var _0xaf53xcb;
    var _0xaf53xcc;
    var _0xaf53xcd;
    var _0xaf53xce;
    var _0xaf53xcf;
    var _0xaf53xd0;
    var _0xaf53xd1;
    var _0xaf53xd2;
    var _0xaf53xd3;
    var _0xaf53xd4;
    var _0xaf53xd5;
    var _0xaf53xd6;
    var _0xaf53xd7 = _0xaf53xb2 + _0xaf53xc5 + '_txtval';
    var _0xaf53xd8 = $('#' + _0xaf53xd7)['attr']('id');
    var _0xaf53xd9;
    var _0xaf53xda;
    var _0xaf53xdb;
    var _0xaf53xdc;
    var _0xaf53xdd;
    var _0xaf53xde;
    var _0xaf53xdf;
    var _0xaf53xe0;
    var _0xaf53xe1 = 0;
    var _0xaf53xe2;
    if (_0xaf53xc8 != null) {
        var _0xaf53xe3 = 0;
        var _0xaf53xe4 = 0;
        var _0xaf53xe5 = [];
        var _0xaf53xe6 = [];
        for (i = 0; i < parseInt(_0xaf53xc7) ; i++) {
            _0xaf53xc9 = $('#' + _0xaf53xb2 + i + '_txtSecSale')['attr']('id');
            _0xaf53xca = $('#' + _0xaf53xc9)['val']();
            _0xaf53xcb = $('#' + _0xaf53xb2 + i + '_hidSecSalecalc')['attr']('id');
            _0xaf53xcc = $('#' + _0xaf53xcb)['val']();
            _0xaf53xcd = $('#' + _0xaf53xb2 + i + '_hidSecSaleOpr')['attr']('id');
            _0xaf53xce = $('#' + _0xaf53xcd)['val']();
            _0xaf53xcf = $('#' + _0xaf53xb2 + i + '_hidSSFormula')['attr']('id');
            _0xaf53xd0 = $['trim']($('#' + _0xaf53xcf)['val']());
            _0xaf53xd1 = $('#' + _0xaf53xb2 + i + '_hidSecSaleCode')['attr']('id');
            _0xaf53xd2 = $('#' + _0xaf53xd1)['val']();
            _0xaf53xd3 = $('#' + _0xaf53xb2 + i + '_hidSS_CF_Other')['attr']('id');
            _0xaf53xd4 = $('#' + _0xaf53xd3)['val']();
            var _0xaf53xe7 = $('#' + _0xaf53xd3)['val']();
            if (_0xaf53xce == 'D') {
                hid_CalculationMode = $('#' + _0xaf53xb2 + i + '_hidSS_CalculationMode')['attr']('id');
                hid_CalculationMode_Val = $('#' + hid_CalculationMode)['val']();
                if ($['trim'](hid_CalculationMode_Val) == 'D(+)') {
                    $('#' + _0xaf53xcd)['val']('+')
                } else {
                    if ($['trim'](hid_CalculationMode_Val) == 'D(-)') {
                        $('#' + _0xaf53xcd)['val']('-')
                    } else {
                        if (hid_CalculationMode_Val == 'N') { }
                    }
                }
            };
            if (_0xaf53xe7 != '') {
                CF_Field = _0xaf53xe7;
                _0xaf53xd9 = $('#' + _0xaf53xb2 + i + '_hid_CF_Rep_Val')['attr']('id');
                var _0xaf53xe8 = parseInt($('#' + _0xaf53xd9)['val']());
                if (_0xaf53xd0 != '') {
                    _0xaf53xdc = 0;
                    _0xaf53xdb = _0xaf53xd0['split'](' ');
                    for (var _0xaf53x4b = 0; _0xaf53x4b < _0xaf53xdb['length']; _0xaf53x4b++) {
                        if (_0xaf53xdb[_0xaf53x4b]['length'] > 0) {
                            if ((_0xaf53xdb[_0xaf53x4b]['trim']() == '+') || (_0xaf53xdb[_0xaf53x4b]['trim']() == '-')) {
                                if (_0xaf53xdb[_0xaf53x4b]['trim']() == '+') {
                                    _0xaf53xdd = '+'
                                } else {
                                    if (_0xaf53xdb[_0xaf53x4b]['trim']() == '-') {
                                        _0xaf53xdd = '-'
                                    } else {
                                        if (_0xaf53xdb[_0xaf53x4b]['trim']() == '+') {
                                            _0xaf53xdd = '+'
                                        } else {
                                            if (_0xaf53xdb[_0xaf53x4b]['trim']() == '-') {
                                                _0xaf53xdd = '-'
                                            }
                                        }
                                    }
                                }
                            } else {
                                for (clbal_i = 0; clbal_i <= parseInt(_0xaf53xc7) ; clbal_i++) {
                                    _0xaf53xde = $('#' + _0xaf53xb2 + clbal_i + '_hidSecSaleCode')['attr']('id');
                                    _0xaf53xd5 = $('#' + _0xaf53xb2 + clbal_i + '_txtSecSale')['attr']('id');
                                    _0xaf53xdf = $('#' + _0xaf53xde)['val']();
                                    _0xaf53xd6 = $('#' + _0xaf53xd5)['val']();
                                    if (_0xaf53xdf['trim']() == _0xaf53xdb[_0xaf53x4b]['trim']()) {
                                        if (parseInt(_0xaf53xd6) > 0) {
                                            if (_0xaf53xdc != '') {
                                                if (_0xaf53xdd == '+') {
                                                    _0xaf53xdc = _0xaf53xdc + parseInt(_0xaf53xd6)
                                                } else {
                                                    if (_0xaf53xdd == '-') {
                                                        _0xaf53xdc = _0xaf53xdc - parseInt(_0xaf53xd6)
                                                    }
                                                }
                                            } else {
                                                var _0xaf53xe9 = _0xaf53xe8;
                                                if (_0xaf53xe9 > 0) {
                                                    _0xaf53xdc = parseInt(_0xaf53xe9) + parseInt(_0xaf53xd6)
                                                } else {
                                                    _0xaf53xdc = parseInt(_0xaf53xd6)
                                                }
                                            }
                                        }
                                    }
                                };
                                $('#' + _0xaf53xc9)['val'](_0xaf53xdc)
                            }
                        }
                    }
                }
            } else {
                if (_0xaf53xd0 != '') {
                    _0xaf53xdc = 0;
                    _0xaf53xdb = _0xaf53xd0['split'](' ');
                    for (var _0xaf53x4b = 0; _0xaf53x4b < _0xaf53xdb['length']; _0xaf53x4b++) {
                        if (_0xaf53xdb[_0xaf53x4b]['length'] > 0) {
                            if ((_0xaf53xdb[_0xaf53x4b]['trim']() == '+') || (_0xaf53xdb[_0xaf53x4b]['trim']() == '-')) {
                                if (_0xaf53xdb[_0xaf53x4b]['trim']() == '+') {
                                    _0xaf53xdd = '+'
                                } else {
                                    if (_0xaf53xdb[_0xaf53x4b]['trim']() == '-') {
                                        _0xaf53xdd = '-'
                                    }
                                }
                            } else {
                                for (clbal_i = 0; clbal_i <= parseInt(_0xaf53xc7) ; clbal_i++) {
                                    _0xaf53xde = $('#' + _0xaf53xb2 + clbal_i + '_hidSecSaleCode')['attr']('id');
                                    _0xaf53xd5 = $('#' + _0xaf53xb2 + clbal_i + '_txtSecSale')['attr']('id');
                                    _0xaf53xdf = $('#' + _0xaf53xde)['val']();
                                    _0xaf53xd6 = $('#' + _0xaf53xd5)['val']();
                                    if (_0xaf53xdf['trim']() == _0xaf53xdb[_0xaf53x4b]['trim']()) {
                                        if (parseInt(_0xaf53xd6) > 0) {
                                            if (_0xaf53xdc != '') {
                                                if (_0xaf53xdd == '+') {
                                                    _0xaf53xdc = _0xaf53xdc + parseInt(_0xaf53xd6)
                                                } else {
                                                    if (_0xaf53xdd == '-') {
                                                        _0xaf53xdc = _0xaf53xdc - parseInt(_0xaf53xd6)
                                                    }
                                                }
                                            } else {
                                                _0xaf53xdc = parseInt(_0xaf53xd6)
                                            }
                                        }
                                    }
                                };
                                $('#' + _0xaf53xc9)['val'](_0xaf53xdc)
                            }
                        }
                    }
                }
            };
            var _0xaf53xca = $('#' + _0xaf53xc9)['val']();
            _0xaf53xe4 = _0xaf53xca;
            if (_0xaf53xca == '') {
                _0xaf53xca = 0
            };
            _0xaf53xe5['push'](_0xaf53xca);
            _0xaf53xe6['push'](_0xaf53xce);
            if (parseInt(_0xaf53xca) > 0 || parseInt(_0xaf53xca) < 0) {
                if (parseInt(_0xaf53xcc) == 1) {
                    if (_0xaf53xce == '+') {
                        _0xaf53xe3 = parseInt(_0xaf53xe3) + parseInt(_0xaf53xca)
                    } else {
                        if (_0xaf53xce == '-') {
                            _0xaf53xe3 = parseInt(_0xaf53xe3) - parseInt(_0xaf53xca);
                            var _0xaf53xea = $('#' + _0xaf53xb2 + i + '_hidSecSaleCB')['attr']('id');
                            var _0xaf53x40 = $('#' + _0xaf53xea)['val']();
                            if (_0xaf53x40 == '1') {
                                _0xaf53xe1 = _0xaf53xca;
                                _0xaf53xe2 = $('#' + _0xaf53xb2 + i + '_txtSecSale')['attr']('id');
                                if (_0xaf53xe6[i - 1] == '-') {
                                    if (_0xaf53xc2 == _0xaf53xca) {
                                        var _0xaf53xeb = parseInt(_0xaf53xc2) - parseInt(_0xaf53xe5[i - 1]);
                                        $('#' + _0xaf53xc9)['val'](_0xaf53xeb)
                                    } else {
                                        if ($('#' + _0xaf53xc8)['val']() == 0) {
                                            if (_0xaf53xc2 != _0xaf53xca) {
                                                var _0xaf53xeb = parseInt(_0xaf53xc2) - parseInt(_0xaf53xe5[i - 1]);
                                                $('#' + _0xaf53xc9)['val'](_0xaf53xeb)
                                            }
                                        }
                                    }
                                }
                            };
                            if (_0xaf53xe3 < 0) {
                                $('#' + _0xaf53xc9)['val']('');
                                $('#' + _0xaf53xae)['val']('')
                            }
                        }
                    }
                }
            }
        };
        if (_0xaf53xc2 != null) {
            var _0xaf53xec = parseInt(_0xaf53xe3) - parseInt(_0xaf53xc2);
            if (_0xaf53xec == '0') {
                $('#' + _0xaf53xc8)['val']('')
            } else {
                if (_0xaf53xec < 0) {
                    $('#' + _0xaf53xc8)['val']('0')
                } else {
                    $('#' + _0xaf53xc8)['val'](_0xaf53xec)
                }
            };
            var _0xaf53xed = $('#hidDivCode')['val']();
            if (_0xaf53xed == '36' || _0xaf53xed == '28') { } else {
                if ($('#' + _0xaf53xc8)['val']() < 0) {
                    createCustomAlert('Negative Stock found');
                    $('#' + _0xaf53xc8)['val'](_0xaf53xc2);
                    $('#' + _0xaf53xd8)['val']((_0xaf53xc2) * _0xaf53xad);
                    $('#' + _0xaf53xd8)['val']((parseFloat($('#' + _0xaf53xd8)['val']())['toFixed'](2)));
                    $('#' + _0xaf53xc9)['val']('');
                    $('#' + _0xaf53xae)['val']('');
                    return false
                } else {
                    $('#hidNegative')['val']('');
                    if ($('#' + _0xaf53xc8)['val']() == '0') {
                        $('#' + _0xaf53xc8)['val']('')
                    }
                }
            }
        } else {
            $('#' + _0xaf53xc8)['val'](_0xaf53xe3);
            createCustomAlert('plusbalqty null: ' + $('#' + _0xaf53xc8)['val']())
        };
        if (_0xaf53xc2 != null) {
            if (_0xaf53xd8 != null) {
                var _0xaf53xee = (_0xaf53xe3 - _0xaf53xc2) * _0xaf53xad;
                if (_0xaf53xee < 0) {
                    $('#' + _0xaf53xd8)['val']((_0xaf53xe3) * _0xaf53xad);
                    $('#' + _0xaf53xd8)['val']((parseFloat($('#' + _0xaf53xd8)['val']())['toFixed'](2)))
                } else {
                    $('#' + _0xaf53xd8)['val']((_0xaf53xe3 - _0xaf53xc2) * _0xaf53xad);
                    $('#' + _0xaf53xd8)['val']((parseFloat($('#' + _0xaf53xd8)['val']())['toFixed'](2)))
                };
                var _0xaf53xef = $('#' + _0xaf53xd8)['val']();
                if (_0xaf53xef == '0.00' || _0xaf53xef < 0 || _0xaf53xef == '0') {
                    $('#' + _0xaf53xd8)['val']('')
                }
            }
        };
        var _0xaf53xf0 = $('#hidDivCode')['val']();
        if (_0xaf53xf0 == '36' || _0xaf53xf0 != '28') { } else {
            if (_0xaf53xd8 != null) {
                if ($('#' + _0xaf53xd8)['val']() < 0) { } else {
                    $('#' + _0xaf53xd8)['val']('')
                }
            }
        }
    };
    var _0xaf53xf1 = $('#hid_Sec_Sale_Order')['attr']('id');
    var _0xaf53xf2 = $('#hid_Sec_Sale_Order')['val']();
    var _0xaf53xf3 = parseInt(_0xaf53xf2) - 1;
    var _0xaf53xf4 = _0xaf53xb2 + _0xaf53xf3 + '_txtSecSale';
    var _0xaf53xf5 = _0xaf53xf2;
    var _0xaf53xf6 = _0xaf53xf2;
    var _0xaf53xf7 = $('#' + _0xaf53xf4)['attr']('id');
    var _0xaf53xf8;
    var _0xaf53xf9;
    var _0xaf53xfa;
    var _0xaf53xfb;
    var _0xaf53xcd;
    var _0xaf53xce;
    var _0xaf53xcf;
    var _0xaf53xd0;
    var _0xaf53xd1;
    var _0xaf53xd2;
    var _0xaf53xd5;
    var _0xaf53xd6;
    var _0xaf53xfc = _0xaf53xb2 + _0xaf53xf2 + '_txtval';
    var _0xaf53xfd = document['getElementById'](_0xaf53xfc);
    var _0xaf53xd9;
    var _0xaf53xda;
    var _0xaf53xdb;
    var _0xaf53xdc;
    var _0xaf53xdd;
    var _0xaf53xde;
    var _0xaf53xdf;
    if (parseInt(_0xaf53xf6) > parseInt(_0xaf53xc7)) {
        if (_0xaf53xf2 != '') {
            var _0xaf53xfe = 0;
            for (i = 0; i < parseInt(_0xaf53xf6) ; i++) {
                _0xaf53xf8 = $('#' + _0xaf53xb2 + i + '_txtSecSale')['attr']('id');
                _0xaf53xf9 = $('#' + _0xaf53xf8)['val']();
                _0xaf53xfa = $('#' + _0xaf53xb2 + i + '_hidSecSalecalc')['attr']('id');
                _0xaf53xfb = $('#' + _0xaf53xfa)['val']();
                _0xaf53xcd = $('#' + _0xaf53xb2 + i + '_hidSecSaleOpr')['attr']('id');
                _0xaf53xce = $('#' + _0xaf53xcd)['val']();
                _0xaf53xcf = $('#' + _0xaf53xb2 + i + '_hidSSFormula')['attr']('id');
                _0xaf53xd0 = $['trim']($('#' + _0xaf53xcf)['val']());
                _0xaf53xd1 = $('#' + _0xaf53xb2 + i + '_hidSecSaleCode')['attr']('id');
                _0xaf53xd2 = $('#' + _0xaf53xd1)['val']();
                _0xaf53xd3 = $('#' + _0xaf53xb2 + i + '_hidSS_CF_Other')['attr']('id');
                _0xaf53xd4 = $('#' + _0xaf53xd3)['val']();
                var _0xaf53xe7 = $('#' + _0xaf53xd3)['val']();
                if (_0xaf53xd0 != '') {
                    _0xaf53xdc = 0;
                    _0xaf53xdb = _0xaf53xd0['split'](' ');
                    for (var _0xaf53x4b = 0; _0xaf53x4b < _0xaf53xdb['length']; _0xaf53x4b++) {
                        if (_0xaf53xdb[_0xaf53x4b]['length'] > 0) {
                            if ((_0xaf53xdb[_0xaf53x4b]['trim']() == '+') || (_0xaf53xdb[_0xaf53x4b]['trim']() == '-')) {
                                if (_0xaf53xdb[_0xaf53x4b]['trim']() == '+') {
                                    _0xaf53xdd = '+'
                                } else {
                                    if (_0xaf53xdb[_0xaf53x4b]['trim']() == '-') {
                                        _0xaf53xdd = '-'
                                    }
                                }
                            } else {
                                for (clb = 0; clb <= parseInt(_0xaf53xf3) ; clb++) {
                                    _0xaf53xde = $('#' + _0xaf53xb2 + clb + '_hidSecSaleCode')['attr']('id');
                                    _0xaf53xd5 = $('#' + _0xaf53xb2 + clb + '_txtSecSale')['attr']('id');
                                    _0xaf53xdf = $('#' + _0xaf53xde)['val']();
                                    _0xaf53xd6 = $('#' + _0xaf53xd5)['val']();
                                    if (_0xaf53xdf['trim']() == _0xaf53xdb[_0xaf53x4b]['trim']()) {
                                        if (parseInt(_0xaf53xd6) > 0) {
                                            if (_0xaf53xdc != '') {
                                                if (_0xaf53xdd == '+') {
                                                    _0xaf53xdc = _0xaf53xdc + parseInt(_0xaf53xd6)
                                                } else {
                                                    if (_0xaf53xdd == '-') {
                                                        _0xaf53xdc = _0xaf53xdc - parseInt(_0xaf53xd6)
                                                    }
                                                }
                                            } else {
                                                _0xaf53xdc = parseInt(_0xaf53xd6)
                                            }
                                        }
                                    }
                                };
                                $('#' + _0xaf53xf9)['val'](_0xaf53xdc)
                            }
                        }
                    }
                }
            };
            $('#' + _0xaf53xf7)['val'](_0xaf53xdc)
        }
    };
    var _0xaf53xff = $('#hidprdcnt')['attr']('id');
    var _0xaf53x100 = $('#hidprdcnt')['val']();
    var _0xaf53x101;
    var _0xaf53x102;
    var _0xaf53x103;
    var _0xaf53x104;
    var _0xaf53x105;
    var _0xaf53x106;
    var _0xaf53x107 = $('#hid_Param_Cnt')['val']();
    for (clbal_i = 0; clbal_i <= parseInt(_0xaf53x107) ; clbal_i++) {
        _0xaf53x101 = 0;
        for (cind = 0; cind < parseInt(_0xaf53x100) - 1; cind++) {
            _0xaf53x103 = 'rptProduct_ctl0' + cind + '_rptDetSecSale_ctl0' + clbal_i + '_txtval';
            _0xaf53x104 = $('#' + _0xaf53x103)['attr']('id');
            var _0xaf53x108 = $('#' + _0xaf53x103)['val']();
            if (_0xaf53x104 != null) {
                if (_0xaf53x108 != '') {
                    _0xaf53x101 = parseFloat(_0xaf53x101) + parseFloat(_0xaf53x108)
                }
            }
        };
        _0xaf53x105 = 'rptProduct_ctl0' + cind + '_rptDetSecSale_ctl0' + clbal_i + '_txtval';
        _0xaf53x106 = $('#' + _0xaf53x105)['attr']('id');
        if (_0xaf53x106 != null) {
            $('#' + _0xaf53x106)['val'](_0xaf53x101);
            $('#' + _0xaf53x106)['val']((parseFloat($('#' + _0xaf53x106)['val']())['toFixed'](2)))
        }
    }
}

function hide_catg_row() {
    var _0xaf53xff = $('#hidprdcnt')['attr']('id');
    var _0xaf53xc4 = $('#hidClBal')['attr']('id');
    var _0xaf53xc7 = $('#' + _0xaf53xc4)['val']();
    var _0xaf53x100 = $('#' + _0xaf53xff)['val']();
    var _0xaf53x103;
    var _0xaf53x104;
    var _0xaf53x105;
    var _0xaf53x106;
    var _0xaf53x10a;
    var _0xaf53x10b;
    var _0xaf53x10c;
    var _0xaf53x10d;
    var _0xaf53x10e;
    var _0xaf53x10f;
    var _0xaf53x110;
    var _0xaf53x111;
    for (cind = 0; cind < parseInt(_0xaf53x100) - 1; cind++) {
        _0xaf53x10a = 'rptProduct_ctl0' + cind + '_hidPDesc';
        _0xaf53x10b = $('#' + _0xaf53x10a)['val']();
        for (clbal_i = 0; clbal_i <= parseInt(_0xaf53xc7) ; clbal_i++) {
            _0xaf53x103 = 'rptProduct_ctl0' + cind + '_rptDetSecSale_ctl0' + clbal_i + '_txtSecSale';
            _0xaf53x10c = 'rptProduct_ctl0' + cind + '_rptDetSecSale_ctl0' + clbal_i + '_tdSecQty';
            _0xaf53x10e = 'rptProduct_ctl0' + cind + '_rptDetSecSale_ctl0' + clbal_i + '_tdSecVal';
            _0xaf53x110 = 'rptProduct_ctl0' + cind + '_rptDetSecSale_ctl0' + clbal_i + '_txtval';
            _0xaf53x104 = $('#' + _0xaf53x103)['attr']('id');
            _0xaf53x10d = $('#' + _0xaf53x10c)['attr']('id');
            _0xaf53x10f = $('#' + _0xaf53x10e)['attr']('id');
            _0xaf53x111 = $('#' + _0xaf53x110)['attr']('id');
            if (_0xaf53x104 != null) {
                if (_0xaf53x10b != null) {
                    if ((_0xaf53x10b == 'Catg_Code') || (_0xaf53x10b == 'Grp_Code')) {
                        _0xaf53x104['style']['display'] = 'none';
                        _0xaf53x10d['style']['backgroundColor'] = 'LightGrey';
                        _0xaf53x10d['style']['borderLeftStyle'] = 'none';
                        _0xaf53x10d['style']['borderBottomStyle'] = 'solid';
                        _0xaf53x10d['style']['borderRightStyle'] = 'none';
                        _0xaf53x10d['style']['borderTopStyle'] = 'solid';
                        if (_0xaf53x10f != null) {
                            _0xaf53x10f['style']['backgroundColor'] = 'LightGrey';
                            _0xaf53x10f['style']['borderLeftStyle'] = 'none';
                            _0xaf53x10f['style']['borderBottomStyle'] = 'solid';
                            _0xaf53x10f['style']['borderRightStyle'] = 'none';
                            _0xaf53x10f['style']['borderTopStyle'] = 'solid';
                            if (clbal_i == parseInt(_0xaf53xc7)) {
                                _0xaf53x10f['style']['borderRightStyle'] = 'solid';
                                _0xaf53x111['value'] = ''
                            }
                        }
                    }
                }
            }
        }
    }
}

function hide_total_row() {
    var _0xaf53xff = $('#hidprdcnt')['attr']('id');
    var _0xaf53xc4 = $('#hidClBal')['attr']('id');
    var _0xaf53xc7 = $('#' + _0xaf53xc4)['val']();
    var _0xaf53x100 = $('#' + _0xaf53xff)['val']();
    var _0xaf53x103;
    var _0xaf53x104;
    var _0xaf53x105;
    var _0xaf53x106;
    for (clbal_i = 0; clbal_i <= parseInt(_0xaf53xc7) ; clbal_i++) {
        for (cind = 0; cind < parseInt(_0xaf53x100) - 1; cind++) {
            _0xaf53x103 = 'rptProduct_ctl0' + cind + '_rptDetSecSale_ctl0' + clbal_i + '_txtSecSale';
            _0xaf53x104 = $('#' + _0xaf53x103)['val']();
            if (_0xaf53x104 != '') { }
        };
        _0xaf53x105 = 'rptProduct_ctl0' + cind + '_rptDetSecSale_ctl0' + clbal_i + '_txtSecSale';
        _0xaf53x106 = $('#' + _0xaf53x105)['attr']('id');
        if (_0xaf53x106 != null) {
            _0xaf53x106['style']['display'] = 'none'
        }
    }
}

function subchange(_0xaf53x6) {
    var _0xaf53xa6 = _0xaf53x6['id'];
    var _0xaf53xa7 = _0xaf53x6['value'];
    var _0xaf53xa9;
    _0xaf53xa6 = _0xaf53xa6['substring'](0, _0xaf53xa6['indexOf']('txtSub'));
    var _0xaf53xb2 = _0xaf53x6['id'];
    _0xaf53xb2 = _0xaf53xb2['substring'](0, _0xaf53xb2['indexOf']('txtSub'));
    _0xaf53xb2 = _0xaf53xb2['substring'](0, _0xaf53xb2['length'] - 2);
    var _0xaf53xc4 = $('#hidPlus')['attr']('id');
    var _0xaf53xc5 = $('#hidPlus')['val']();
    var _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSub';
    var _0xaf53xc7 = _0xaf53xc5;
    var _0xaf53xc8 = $('#' + _0xaf53xc6)['attr']('id');
    var _0xaf53xc9;
    var _0xaf53xca;
    var _0xaf53xcb;
    var _0xaf53xcc;
    var _0xaf53xcd;
    var _0xaf53xce;
    if (_0xaf53xc8 != null) {
        var _0xaf53xe3 = 0;
        for (i = 0; i < parseInt(_0xaf53xc7) ; i++) {
            _0xaf53xc9 = $('#' + _0xaf53xb2 + i + '_txtSub')['attr']('id');
            _0xaf53xca = $('#' + _0xaf53xc9)['val']();
            _0xaf53xcd = $('#' + _0xaf53xb2 + i + '_hidSecSaleOpr')['attr']('id');
            _0xaf53xce = $('#' + _0xaf53xcd)['val']();
            if (parseInt(_0xaf53xca) > 0) {
                if (_0xaf53xce == '+') {
                    _0xaf53xe3 = parseInt(_0xaf53xe3) + parseInt(_0xaf53xca)
                } else {
                    if (_0xaf53xce == '-') {
                        _0xaf53xe3 = parseInt(_0xaf53xe3) - parseInt(_0xaf53xca)
                    }
                }
            }
        };
        $('#' + _0xaf53xc8)['val'](_0xaf53xe3)
    }
}

function disable_control() {
    var _0xaf53x115 = $('#hidClBal')['attr']('id');
    var _0xaf53xff = $('#hidprdcnt')['attr']('id');
    var _0xaf53x116 = $('#hidPlus')['attr']('id');
    var _0xaf53x117 = $('#hidCust')['attr']('id');
    var _0xaf53x118 = $('#hidCust1')['attr']('id');
    var _0xaf53x119 = '';
    var _0xaf53x11a;
    var _0xaf53x11b;
    var _0xaf53x11c;
    var _0xaf53x11d;
    var _0xaf53x11e;
    var _0xaf53x11f;
    var _0xaf53x120;
    var _0xaf53x100 = $('#' + _0xaf53xff)['val']();
    var _0xaf53x121;
    var _0xaf53x122 = $('#' + _0xaf53x115)['val']();
    var _0xaf53x123 = $('#' + _0xaf53x116)['val']();
    if (_0xaf53x122 != '') {
        for (_0xaf53x121 = 0; _0xaf53x121 < parseInt(_0xaf53x100) ; _0xaf53x121++) {
            _0xaf53x119 = 'rptProduct_ctl0' + _0xaf53x121 + '_rptDetSecSale_ctl0' + _0xaf53x122 + '_txtSecSale';
            _0xaf53x11a = $(_0xaf53x119)['attr']('id')
        }
    }
}

function unique(_0xaf53x125) {
    var _0xaf53xb = [];
    for (i = 0; i < _0xaf53x125['length']; i++) {
        if (_0xaf53xb['indexOf'](_0xaf53x125[i]) == -1) {
            _0xaf53xb['push'](_0xaf53x125[i])
        }
    };
    return _0xaf53xb
}

function SubQ_Change(_0xaf53x6, _0xaf53x127) {
    var _0xaf53xa6 = _0xaf53x6['id'];
    var _0xaf53x128 = _0xaf53x127;
    var _0xaf53xa7 = _0xaf53x6['value'];
    var _0xaf53xa9 = 0;
    var _0xaf53xaa;
    var _0xaf53x129 = _0xaf53x6['id'];
    var _0xaf53xb2;
    var _0xaf53xc6;
    var _0xaf53xc4 = $('#hidClBal')['attr']('id');
    var _0xaf53xc5 = $('#hidClBal')['val']();
    var _0xaf53xb3;
    var _0xaf53xb4 = $('#hidPlus')['attr']('id');
    var _0xaf53xb5 = $('#hidPlus')['val']();
    var _0xaf53xb6;
    var _0xaf53xb7 = _0xaf53xb5;
    var _0xaf53xb8;
    var _0xaf53xbf = _0xaf53xb3 + _0xaf53xb5 + '_txtval';
    var _0xaf53x12a;
    var _0xaf53x12b;
    var _0xaf53x12c;
    var _0xaf53x12d;
    var _0xaf53x12e;
    var _0xaf53x12f;
    var _0xaf53x127;
    var _0xaf53x130;
    var _0xaf53x131;
    var _0xaf53x132;
    if (_0xaf53x128 == '1') {
        _0xaf53xa6 = _0xaf53xa6['substring'](0, _0xaf53xa6['indexOf']('txtSecSaleSub'));
        _0xaf53xaa = _0xaf53xa6['substring'](0, _0xaf53xa6['indexOf']('rptDetSecSale'));
        _0xaf53x129 = _0xaf53x129['substring'](0, _0xaf53x129['indexOf']('txtSecSaleSub'));
        _0xaf53xa6 = _0xaf53xa6['substring'](0, _0xaf53xa6['length'] - 2);
        for (i = 0; i <= parseInt(_0xaf53xc5) ; i++) {
            _0xaf53x135 = $('#' + _0xaf53xa6 + i + '_hidSecSaleSubNeededSub')['attr']('id');
            _0xaf53x136 = $('#' + _0xaf53x135)['val']();
            if (_0xaf53x136 == '1') {
                _0xaf53xb2 = _0xaf53x6['id'];
                _0xaf53xb2 = _0xaf53xb2['substring'](0, _0xaf53xb2['indexOf']('txtSecSaleSub'));
                _0xaf53xb2 = _0xaf53xb2['substring'](0, _0xaf53xb2['length'] - 2);
                _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSaleSub'
            } else {
                _0xaf53xb2 = _0xaf53x6['id'];
                _0xaf53xb2 = _0xaf53xb2['substring'](0, _0xaf53xb2['indexOf']('txtSecSaleSub'));
                _0xaf53xb2 = _0xaf53xb2['substring'](0, _0xaf53xb2['length'] - 2);
                _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSale'
            }
        };
        _0xaf53xb3 = _0xaf53xb2;
        for (i = 0; i <= parseInt(_0xaf53xb7) ; i++) {
            _0xaf53x135 = $('#' + _0xaf53xa6 + i + '_hidSecSaleSubNeededSub')['attr']('id');
            _0xaf53x136 = $('#' + _0xaf53x135)['val']();
            if (_0xaf53x136 == '1') {
                _0xaf53xb6 = _0xaf53xb2 + _0xaf53xb5 + '_txtSecSaleSub';
                _0xaf53xb7 = _0xaf53xb5;
                _0xaf53xb8 = $('#' + _0xaf53xb6)['attr']('id');
                _0xaf53xbf = _0xaf53xb3 + _0xaf53xb5 + '_txtval'
            } else {
                _0xaf53xb6 = _0xaf53xb2 + _0xaf53xb5 + '_txtSecSale';
                _0xaf53xb7 = _0xaf53xb5;
                _0xaf53xb8 = $('#' + _0xaf53xb6)['attr']('id');
                _0xaf53xbf = _0xaf53xb3 + _0xaf53xb5 + '_txtval'
            }
        };
        _0xaf53x12a = '_txtSecSaleSub';
        _0xaf53x12b = '_hidSecSalecalcSub';
        _0xaf53x12c = '_hidSecSaleOprSub';
        _0xaf53x12d = '_hidSSFormulaSub';
        _0xaf53x12e = '_hidSecSaleCodeSub';
        _0xaf53x12f = '_hidSS_CF_OtherSub';
        _0xaf53x127 = '_hidSecSaleSubNeededSub';
        _0xaf53x131 = '_hidSS_CalculationModeSub';
        _0xaf53x132 = '_hid_CF_Rep_Sub'
    } else {
        _0xaf53xa6 = _0xaf53xa6['substring'](0, _0xaf53xa6['indexOf']('txtSecSale'));
        _0xaf53xaa = _0xaf53xa6['substring'](0, _0xaf53xa6['indexOf']('rptDetSecSale'));
        _0xaf53xb2 = _0xaf53x6['id'];
        _0xaf53xb2 = _0xaf53xb2['substring'](0, _0xaf53xb2['indexOf']('txtSecSale'));
        _0xaf53xb2 = _0xaf53xb2['substring'](0, _0xaf53xb2['length'] - 2);
        var _0xaf53x133 = _0xaf53xb2 + _0xaf53xc5 + '_hidSecSaleSubNeededSub';
        var _0xaf53x134 = $('#' + _0xaf53x133)['val']();
        if (_0xaf53x134 == '1') {
            _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSaleSub'
        } else {
            _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSale'
        };
        _0xaf53xb3 = _0xaf53xb2;
        for (i = 0; i <= parseInt(_0xaf53xb7) ; i++) {
            _0xaf53x135 = $('#' + _0xaf53xb2 + i + '_hidSecSaleSubNeededSub')['attr']('id');
            _0xaf53x136 = $('#' + _0xaf53x135)['val']();
            if (_0xaf53x136 == '1') {
                _0xaf53xb6 = _0xaf53xb2 + _0xaf53xb5 + '_txtSecSaleSub';
                _0xaf53xb7 = _0xaf53xb5;
                _0xaf53xb8 = $('#' + _0xaf53xb6)['attr']('id');
                _0xaf53xbf = _0xaf53xb3 + _0xaf53xb5 + '_txtval'
            } else {
                _0xaf53xb6 = _0xaf53xb2 + _0xaf53xb5 + '_txtSecSale';
                _0xaf53xb7 = _0xaf53xb5;
                _0xaf53xb8 = $('#' + _0xaf53xb6)['attr']('id');
                _0xaf53xbf = _0xaf53xb3 + _0xaf53xb5 + '_txtval'
            }
        };
        _0xaf53x12a = '_txtSecSale';
        _0xaf53x12b = '_hidSecSalecalc';
        _0xaf53x12c = '_hidSecSaleOpr';
        _0xaf53x12d = '_hidSSFormula';
        _0xaf53x12e = '_hidSecSaleCode';
        _0xaf53x12f = '_hidSS_CF_Other';
        _0xaf53x127 = '_hidSecSaleSubNeeded';
        _0xaf53x131 = '_hidSS_CalculationMode';
        _0xaf53x132 = '_hid_CF_Rep_Val'
    };
    var _0xaf53xab;
    var _0xaf53xac;
    var _0xaf53xad;
    var _0xaf53x47 = $('#hid_Calc_Rate')['val']();
    if (_0xaf53x47 == 'R') {
        _0xaf53xab = _0xaf53xaa + 'hidRate';
        _0xaf53xac = document['getElementById'](_0xaf53xab);
        _0xaf53xad = _0xaf53xac['value']
    } else {
        if (_0xaf53x47 == 'M') {
            _0xaf53xab = _0xaf53xaa + 'hidMRPRate';
            _0xaf53xac = document['getElementById'](_0xaf53xab);
            _0xaf53xad = _0xaf53xac['value']
        } else {
            if (_0xaf53x47 == 'D') {
                _0xaf53xab = _0xaf53xaa + 'hidDistRate';
                _0xaf53xac = document['getElementById'](_0xaf53xab);
                _0xaf53xad = _0xaf53xac['value']
            } else {
                if (_0xaf53x47 == 'N') {
                    _0xaf53xab = _0xaf53xaa + 'hidNSRRate';
                    _0xaf53xac = document['getElementById'](_0xaf53xab);
                    _0xaf53xad = _0xaf53xac['value']
                } else {
                    if (_0xaf53x47 == 'T') {
                        _0xaf53xab = _0xaf53xaa + 'hidTargRate';
                        _0xaf53xac = document['getElementById'](_0xaf53xab);
                        _0xaf53xad = _0xaf53xac['value']
                    }
                }
            }
        }
    };
    if ((_0xaf53xa7 != '') && (_0xaf53xad != '')) {
        _0xaf53xa9 = parseFloat(_0xaf53xa7) * parseFloat(_0xaf53xad)
    };
    if ((_0xaf53xa7 > 0) && (_0xaf53xad > 0)) {
        _0xaf53xa9 = parseFloat(_0xaf53xa7) * parseFloat(_0xaf53xad)
    };
    if (_0xaf53x128 == '1') {
        var _0xaf53xae = _0xaf53x129 + 'txtval'
    } else {
        var _0xaf53xae = _0xaf53xa6 + 'txtval'
    };
    var _0xaf53xaf = document['getElementById'](_0xaf53xae);
    if (_0xaf53xaf != null) {
        var _0xaf53xb0 = _0xaf53xaf['id'];
        if (_0xaf53xb0 != null) {
            _0xaf53xaf['value'] = _0xaf53xa9;
            _0xaf53xaf['value'] = parseFloat(_0xaf53xaf['value'])['toFixed'](2);
            var _0xaf53xb1 = _0xaf53xaf['value'];
            if (_0xaf53xb1 == '0.00') {
                $('#' + _0xaf53xae)['val']('')
            } else {
                if (_0xaf53xb1 < 0) {
                    $('#' + _0xaf53xae)['val']('')
                }
            }
        }
    };
    var _0xaf53xb9;
    var _0xaf53xba;
    var _0xaf53xbb;
    var _0xaf53xbc;
    var _0xaf53xbd;
    var _0xaf53xbe;
    var _0xaf53xc0 = $('#' + _0xaf53xbf)['attr']('id');
    var _0xaf53xc1 = _0xaf53xb5;
    var _0xaf53xc2 = 0;
    if (_0xaf53xb8 != null) {
        for (i = 0; i < parseInt(_0xaf53xb7) ; i++) {
            _0xaf53x135 = $('#' + _0xaf53xb3 + i + '_hidSecSaleSubNeededSub')['attr']('id');
            _0xaf53x136 = $('#' + _0xaf53x135)['val']();
            if (_0xaf53x136 == '1') {
                _0xaf53x12a = '_txtSecSaleSub';
                _0xaf53x12b = '_hidSecSalecalcSub';
                _0xaf53x12c = '_hidSecSaleOprSub';
                _0xaf53x12d = '_hidSSFormulaSub';
                _0xaf53x12e = '_hidSecSaleCodeSub';
                _0xaf53x12f = '_hidSS_CF_OtherSub';
                _0xaf53x127 = '_hidSecSaleSubNeededSub';
                _0xaf53x131 = '_hidSS_CalculationModeSub';
                _0xaf53x132 = '_hid_CF_Rep_Sub'
            } else {
                _0xaf53x12a = '_txtSecSale';
                _0xaf53x12b = '_hidSecSalecalc';
                _0xaf53x12c = '_hidSecSaleOpr';
                _0xaf53x12d = '_hidSSFormula';
                _0xaf53x12e = '_hidSecSaleCode';
                _0xaf53x12f = '_hidSS_CF_Other';
                _0xaf53x131 = '_hidSS_CalculationMode';
                _0xaf53x132 = '_hid_CF_Rep_Val'
            };
            _0xaf53xb9 = _0xaf53xb3 + i + _0xaf53x12a;
            _0xaf53xba = $('#' + _0xaf53xb9)['val']();
            hid_plus_opr_cntrl_id = _0xaf53xb3 + i + _0xaf53x12c;
            hid_plus_cur_opr_cntrl_id = $('#' + hid_plus_opr_cntrl_id)['val']();
            if (parseInt(_0xaf53xba) > 0 || parseInt(_0xaf53xba) < 0) {
                if (hid_plus_cur_opr_cntrl_id == '+') {
                    _0xaf53xc2 = parseInt(_0xaf53xc2) + parseInt(_0xaf53xba)
                }
            }
        };
        if (_0xaf53xc2 == '0') {
            $('#' + _0xaf53xb8)['val']('')
        } else {
            $('#' + _0xaf53xb8)['val'](_0xaf53xc2)
        };
        if (_0xaf53xc0 != null) {
            var _0xaf53xc3 = (_0xaf53xc2 * _0xaf53xad)['toFixed'](2);
            if (_0xaf53xc3 == '0.00' || _0xaf53xc3 == '0') {
                $('#' + _0xaf53xc0)['val']('')
            } else {
                $('#' + _0xaf53xc0)['val'](_0xaf53xc3)
            }
        }
    };
    var _0xaf53xc7 = _0xaf53xc5;
    var _0xaf53xc8 = $('#' + _0xaf53xc6)['attr']('id');
    var _0xaf53xc9;
    var _0xaf53xca;
    var _0xaf53xcb;
    var _0xaf53xcc;
    var _0xaf53xcd;
    var _0xaf53xce;
    var _0xaf53xcf;
    var _0xaf53xd0;
    var _0xaf53xd1;
    var _0xaf53xd2;
    var _0xaf53xd3;
    var _0xaf53xd4;
    var _0xaf53xd5;
    var _0xaf53xd6;
    var _0xaf53x135;
    var _0xaf53x136;
    var _0xaf53xd7 = _0xaf53xb2 + _0xaf53xc5 + '_txtval';
    var _0xaf53xd8 = $('#' + _0xaf53xd7)['attr']('id');
    var _0xaf53xd9;
    var _0xaf53xda;
    var _0xaf53xdb;
    var _0xaf53xdc;
    var _0xaf53xdd;
    var _0xaf53xde;
    var _0xaf53xdf;
    var _0xaf53xe0;
    if (_0xaf53xc8 != null) {
        var _0xaf53xe3 = 0;
        for (i = 0; i < parseInt(_0xaf53xc7) ; i++) {
            _0xaf53x135 = $('#' + _0xaf53xb2 + i + '_hidSecSaleSubNeededSub')['attr']('id');
            _0xaf53x136 = $('#' + _0xaf53x135)['val']();
            if (_0xaf53x136 == '1') {
                _0xaf53x12a = '_txtSecSaleSub';
                _0xaf53x12b = '_hidSecSalecalcSub';
                _0xaf53x12c = '_hidSecSaleOprSub';
                _0xaf53x12d = '_hidSSFormulaSub';
                _0xaf53x12e = '_hidSecSaleCodeSub';
                _0xaf53x12f = '_hidSS_CF_OtherSub';
                _0xaf53x127 = '_hidSecSaleSubNeededSub';
                _0xaf53x131 = '_hidSS_CalculationModeSub';
                _0xaf53x132 = '_hid_CF_Rep_Sub'
            } else {
                _0xaf53x12a = '_txtSecSale';
                _0xaf53x12b = '_hidSecSalecalc';
                _0xaf53x12c = '_hidSecSaleOpr';
                _0xaf53x12d = '_hidSSFormula';
                _0xaf53x12e = '_hidSecSaleCode';
                _0xaf53x12f = '_hidSS_CF_Other';
                _0xaf53x131 = '_hidSS_CalculationMode';
                _0xaf53x132 = '_hid_CF_Rep_Val'
            };
            var _0xaf53x137 = _0xaf53xb2 + _0xaf53xc5 + '_hidSecSaleSubNeededSub';
            var _0xaf53x138 = $('#' + _0xaf53x137)['val']();
            if (_0xaf53x138 == '1') {
                _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSaleSub';
                _0xaf53xd7 = _0xaf53xb2 + _0xaf53xc5 + '_txtval';
                _0xaf53xd8 = $('#' + _0xaf53xd7)['attr']('id')
            } else {
                _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSale';
                _0xaf53xd7 = _0xaf53xb2 + _0xaf53xc5 + '_txtval';
                _0xaf53xd8 = $('#' + _0xaf53xd7)['attr']('id')
            };
            _0xaf53xc9 = $('#' + _0xaf53xb2 + i + _0xaf53x12a)['attr']('id');
            _0xaf53xca = $('#' + _0xaf53xc9)['val']();
            _0xaf53xcb = $('#' + _0xaf53xb2 + i + _0xaf53x12b)['attr']('id');
            _0xaf53xcc = $('#' + _0xaf53xcb)['val']();
            _0xaf53xcd = $('#' + _0xaf53xb2 + i + _0xaf53x12c)['attr']('id');
            _0xaf53xce = $('#' + _0xaf53xcd)['val']();
            _0xaf53xcf = $('#' + _0xaf53xb2 + i + _0xaf53x12d)['attr']('id');
            _0xaf53xd0 = $['trim']($('#' + _0xaf53xcf)['val']());
            _0xaf53xd1 = $('#' + _0xaf53xb2 + i + _0xaf53x12e)['attr']('id');
            _0xaf53xd2 = $('#' + _0xaf53xd1)['val']();
            _0xaf53xd3 = $('#' + _0xaf53xb2 + i + _0xaf53x12f)['attr']('id');
            _0xaf53xd4 = $('#' + _0xaf53xd3)['val']();
            var _0xaf53xe7 = $('#' + _0xaf53xd3)['val']();
            if (_0xaf53xce == 'D') {
                hid_CalculationMode = $('#' + _0xaf53xb2 + i + _0xaf53x131)['attr']('id');
                hid_CalculationMode_Val = $('#' + hid_CalculationMode)['val']();
                if ($['trim'](hid_CalculationMode_Val) == 'D(+)') {
                    $('#' + _0xaf53xcd)['val']('+')
                } else {
                    if ($['trim'](hid_CalculationMode_Val) == 'D(-)') {
                        $('#' + _0xaf53xcd)['val']('-')
                    } else {
                        if (hid_CalculationMode_Val == 'N') { }
                    }
                }
            };
            if (_0xaf53xe7 != '') {
                CF_Field = _0xaf53xe7;
                _0xaf53xd9 = $('#' + _0xaf53xb2 + i + _0xaf53x132)['attr']('id');
                var _0xaf53xe8 = parseInt($('#' + _0xaf53xd9)['val']());
                if (_0xaf53xd0 != '') {
                    _0xaf53xdc = 0;
                    _0xaf53xdb = _0xaf53xd0['split'](' ');
                    for (var _0xaf53x4b = 0; _0xaf53x4b < _0xaf53xdb['length']; _0xaf53x4b++) {
                        if (_0xaf53xdb[_0xaf53x4b]['length'] > 0) {
                            if ((_0xaf53xdb[_0xaf53x4b]['trim']() == '+') || (_0xaf53xdb[_0xaf53x4b]['trim']() == '-')) {
                                if (_0xaf53xdb[_0xaf53x4b]['trim']() == '+') {
                                    _0xaf53xdd = '+'
                                } else {
                                    if (_0xaf53xdb[_0xaf53x4b]['trim']() == '-') {
                                        _0xaf53xdd = '-'
                                    } else {
                                        if (_0xaf53xdb[_0xaf53x4b]['trim']() == '+') {
                                            _0xaf53xdd = '+'
                                        } else {
                                            if (_0xaf53xdb[_0xaf53x4b]['trim']() == '-') {
                                                _0xaf53xdd = '-'
                                            }
                                        }
                                    }
                                }
                            } else {
                                for (clbal_i = 0; clbal_i <= parseInt(_0xaf53xc7) ; clbal_i++) {
                                    _0xaf53x135 = $('#' + _0xaf53xb2 + clbal_i + '_hidSecSaleSubNeededSub')['attr']('id');
                                    _0xaf53x136 = $('#' + _0xaf53x135)['val']();
                                    if (_0xaf53x136 == '1') {
                                        _0xaf53x12a = '_txtSecSaleSub';
                                        _0xaf53x12b = '_hidSecSalecalcSub';
                                        _0xaf53x12c = '_hidSecSaleOprSub';
                                        _0xaf53x12d = '_hidSSFormulaSub';
                                        _0xaf53x12e = '_hidSecSaleCodeSub';
                                        _0xaf53x12f = '_hidSS_CF_OtherSub';
                                        _0xaf53x127 = '_hidSecSaleSubNeededSub';
                                        _0xaf53x131 = '_hidSS_CalculationModeSub';
                                        _0xaf53x132 = '_hid_CF_Rep_Sub'
                                    } else {
                                        _0xaf53x12a = '_txtSecSale';
                                        _0xaf53x12b = '_hidSecSalecalc';
                                        _0xaf53x12c = '_hidSecSaleOpr';
                                        _0xaf53x12d = '_hidSSFormula';
                                        _0xaf53x12e = '_hidSecSaleCode';
                                        _0xaf53x12f = '_hidSS_CF_Other';
                                        _0xaf53x131 = '_hidSS_CalculationMode';
                                        _0xaf53x132 = '_hid_CF_Rep_Val'
                                    };
                                    var _0xaf53x137 = _0xaf53xb2 + _0xaf53xc5 + '_hidSecSaleSubNeededSub';
                                    var _0xaf53x138 = $('#' + _0xaf53x137)['val']();
                                    if (_0xaf53x138 == '1') {
                                        _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSaleSub'
                                    } else {
                                        _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSale'
                                    };
                                    _0xaf53xde = $('#' + _0xaf53xb2 + clbal_i + _0xaf53x12e)['attr']('id');
                                    _0xaf53xd5 = $('#' + _0xaf53xb2 + clbal_i + _0xaf53x12a)['attr']('id');
                                    _0xaf53xdf = $('#' + _0xaf53xde)['val']();
                                    _0xaf53xd6 = $('#' + _0xaf53xd5)['val']();
                                    if (_0xaf53xdf['trim']() == _0xaf53xdb[_0xaf53x4b]['trim']()) {
                                        if (parseInt(_0xaf53xd6) > 0) {
                                            if (_0xaf53xdc != '') {
                                                if (_0xaf53xdd == '+') {
                                                    _0xaf53xdc = _0xaf53xdc + parseInt(_0xaf53xd6)
                                                } else {
                                                    if (_0xaf53xdd == '-') {
                                                        _0xaf53xdc = _0xaf53xdc - parseInt(_0xaf53xd6)
                                                    }
                                                }
                                            } else {
                                                var _0xaf53xe9 = _0xaf53xe8;
                                                if (_0xaf53xe9 > 0) {
                                                    _0xaf53xdc = parseInt(_0xaf53xe9) + parseInt(_0xaf53xd6)
                                                } else {
                                                    _0xaf53xdc = parseInt(_0xaf53xd6)
                                                }
                                            }
                                        }
                                    }
                                };
                                $('#' + _0xaf53xc9)['val'](_0xaf53xdc)
                            }
                        }
                    }
                }
            } else {
                if (_0xaf53xd0 != '') {
                    _0xaf53xdc = 0;
                    _0xaf53xdb = _0xaf53xd0['split'](' ');
                    for (var _0xaf53x4b = 0; _0xaf53x4b < _0xaf53xdb['length']; _0xaf53x4b++) {
                        if (_0xaf53xdb[_0xaf53x4b]['length'] > 0) {
                            if ((_0xaf53xdb[_0xaf53x4b]['trim']() == '+') || (_0xaf53xdb[_0xaf53x4b]['trim']() == '-')) {
                                if (_0xaf53xdb[_0xaf53x4b]['trim']() == '+') {
                                    _0xaf53xdd = '+'
                                } else {
                                    if (_0xaf53xdb[_0xaf53x4b]['trim']() == '-') {
                                        _0xaf53xdd = '-'
                                    }
                                }
                            } else {
                                for (clbal_i = 0; clbal_i <= parseInt(_0xaf53xc7) ; clbal_i++) {
                                    _0xaf53x135 = $('#' + _0xaf53xb2 + clbal_i + '_hidSecSaleSubNeededSub')['attr']('id');
                                    _0xaf53x136 = $('#' + _0xaf53x135)['val']();
                                    if (_0xaf53x136 == '1') {
                                        _0xaf53x12a = '_txtSecSaleSub';
                                        _0xaf53x12b = '_hidSecSalecalcSub';
                                        _0xaf53x12c = '_hidSecSaleOprSub';
                                        _0xaf53x12d = '_hidSSFormulaSub';
                                        _0xaf53x12e = '_hidSecSaleCodeSub';
                                        _0xaf53x12f = '_hidSS_CF_OtherSub';
                                        _0xaf53x127 = '_hidSecSaleSubNeededSub';
                                        _0xaf53x131 = '_hidSS_CalculationModeSub';
                                        _0xaf53x132 = '_hid_CF_Rep_Sub'
                                    } else {
                                        _0xaf53x12a = '_txtSecSale';
                                        _0xaf53x12b = '_hidSecSalecalc';
                                        _0xaf53x12c = '_hidSecSaleOpr';
                                        _0xaf53x12d = '_hidSSFormula';
                                        _0xaf53x12e = '_hidSecSaleCode';
                                        _0xaf53x12f = '_hidSS_CF_Other';
                                        _0xaf53x131 = '_hidSS_CalculationMode';
                                        _0xaf53x132 = '_hid_CF_Rep_Val'
                                    };
                                    var _0xaf53x137 = _0xaf53xb2 + _0xaf53xc5 + '_hidSecSaleSubNeededSub';
                                    var _0xaf53x138 = $('#' + _0xaf53x137)['val']();
                                    if (_0xaf53x138 == '1') {
                                        _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSaleSub'
                                    } else {
                                        _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSale'
                                    };
                                    _0xaf53xde = $('#' + _0xaf53xb2 + clbal_i + _0xaf53x12e)['attr']('id');
                                    _0xaf53xd5 = $('#' + _0xaf53xb2 + clbal_i + _0xaf53x12a)['attr']('id');
                                    _0xaf53xdf = $('#' + _0xaf53xde)['val']();
                                    _0xaf53xd6 = $('#' + _0xaf53xd5)['val']();
                                    if (_0xaf53xdf['trim']() == _0xaf53xdb[_0xaf53x4b]['trim']()) {
                                        if (parseInt(_0xaf53xd6) > 0) {
                                            if (_0xaf53xdc != '') {
                                                if (_0xaf53xdd == '+') {
                                                    _0xaf53xdc = _0xaf53xdc + parseInt(_0xaf53xd6)
                                                } else {
                                                    if (_0xaf53xdd == '-') {
                                                        _0xaf53xdc = _0xaf53xdc - parseInt(_0xaf53xd6)
                                                    }
                                                }
                                            } else {
                                                _0xaf53xdc = parseInt(_0xaf53xd6)
                                            }
                                        }
                                    }
                                };
                                $('#' + _0xaf53xc9)['val'](_0xaf53xdc)
                            }
                        }
                    }
                }
            };
            var _0xaf53xca = $('#' + _0xaf53xc9)['val']();
            if (parseInt(_0xaf53xca) > 0 || parseInt(_0xaf53xca) < 0) {
                if (parseInt(_0xaf53xcc) == 1) {
                    if (_0xaf53xce == '+') {
                        _0xaf53xe3 = parseInt(_0xaf53xe3) + parseInt(_0xaf53xca)
                    } else {
                        if (_0xaf53xce == '-') {
                            _0xaf53xe3 = parseInt(_0xaf53xe3) - parseInt(_0xaf53xca)
                        }
                    }
                }
            }
        };
        if (_0xaf53xc2 != null) {
            $('#' + _0xaf53xc8)['val'](_0xaf53xe3 - _0xaf53xc2);
            if ($('#' + _0xaf53xc8)['val']() < 0) {
                createCustomAlert('Negative Stock found');
                var _0xaf53x139 = _0xaf53x6['id'];
                var _0xaf53x13a = _0xaf53xa6 + 'txtval';
                $('#' + _0xaf53xc8)['css']('background-color', 'yellow');
                $('#' + _0xaf53xd8)['css']('background-color', 'yellow');
                $('#' + _0xaf53xc8)['css']('font-weight', 'bold');
                $('#' + _0xaf53xd8)['css']('font-weight', 'bold');
                $('#' + _0xaf53xd8)['val']((_0xaf53xc2) * _0xaf53xad);
                $('#' + _0xaf53xd8)['val']((parseFloat($('#' + _0xaf53xd8)['val']())['toFixed'](2)));
                return false
            } else {
                $('#hidNegative')['val']('');
                if ($('#' + _0xaf53xc8)['val']() == '0') {
                    $('#' + _0xaf53xc8)['val']('')
                };
                $('#' + _0xaf53xc8)['css']('background-color', 'white');
                $('#' + _0xaf53xd8)['css']('background-color', 'white');
                $('#' + _0xaf53xc8)['css']('font-weight', 'normal');
                $('#' + _0xaf53xd8)['css']('font-weight', 'normal')
            }
        } else {
            $('#' + _0xaf53xc8)['val'](_0xaf53xe3);
            createCustomAlert('plusbalqty null: ' + $('#' + _0xaf53xc8)['val']())
        };
        if (_0xaf53xc2 != null) {
            if (_0xaf53xd8 != null) {
                $('#' + _0xaf53xd8)['val']((_0xaf53xe3 - _0xaf53xc2) * _0xaf53xad);
                $('#' + _0xaf53xd8)['val']((parseFloat($('#' + _0xaf53xd8)['val']())['toFixed'](2)))
            }
        };
        if (_0xaf53xd8 != null) {
            if ($('#' + _0xaf53xd8)['val']() < 0) {
                createCustomAlert('Negative Stock found')
            } else { }
        }
    };
    var _0xaf53xf1 = $('#hid_Sec_Sale_Order')['attr']('id');
    var _0xaf53xf2 = $('#hid_Sec_Sale_Order')['val']();
    var _0xaf53xf3 = parseInt(_0xaf53xf2) - 1;
    var _0xaf53xf4 = _0xaf53xb2 + _0xaf53xf3 + _0xaf53x12a;
    var _0xaf53xf5 = _0xaf53xf2;
    var _0xaf53xf6 = _0xaf53xf2;
    var _0xaf53xf7 = $('#' + _0xaf53xf4)['attr']('id');
    var _0xaf53xf8;
    var _0xaf53xf9;
    var _0xaf53xfa;
    var _0xaf53xfb;
    var _0xaf53xcd;
    var _0xaf53xce;
    var _0xaf53xcf;
    var _0xaf53xd0;
    var _0xaf53xd1;
    var _0xaf53xd2;
    var _0xaf53xd5;
    var _0xaf53xd6;
    var _0xaf53xfc = _0xaf53xb2 + _0xaf53xf2 + '_txtval';
    var _0xaf53xfd = document['getElementById'](_0xaf53xfc);
    var _0xaf53xd9;
    var _0xaf53xda;
    var _0xaf53xdb;
    var _0xaf53xdc;
    var _0xaf53xdd;
    var _0xaf53xde;
    var _0xaf53xdf;
    if (parseInt(_0xaf53xf6) > parseInt(_0xaf53xc7)) {
        if (_0xaf53xf2 != '') {
            var _0xaf53xfe = 0;
            for (i = 0; i < parseInt(_0xaf53xf6) ; i++) {
                _0xaf53x135 = $('#' + _0xaf53xb2 + i + '_hidSecSaleSubNeededSub')['attr']('id');
                _0xaf53x136 = $('#' + _0xaf53x135)['val']();
                if (_0xaf53x136 == '1') {
                    _0xaf53x12a = '_txtSecSaleSub';
                    _0xaf53x12b = '_hidSecSalecalcSub';
                    _0xaf53x12c = '_hidSecSaleOprSub';
                    _0xaf53x12d = '_hidSSFormulaSub';
                    _0xaf53x12e = '_hidSecSaleCodeSub';
                    _0xaf53x12f = '_hidSS_CF_OtherSub';
                    _0xaf53x127 = '_hidSecSaleSubNeededSub';
                    _0xaf53x131 = '_hidSS_CalculationModeSub';
                    _0xaf53x132 = '_hid_CF_Rep_Sub'
                } else {
                    _0xaf53x12a = '_txtSecSale';
                    _0xaf53x12b = '_hidSecSalecalc';
                    _0xaf53x12c = '_hidSecSaleOpr';
                    _0xaf53x12d = '_hidSSFormula';
                    _0xaf53x12e = '_hidSecSaleCode';
                    _0xaf53x12f = '_hidSS_CF_Other';
                    _0xaf53x131 = '_hidSS_CalculationMode';
                    _0xaf53x132 = '_hid_CF_Rep_Val'
                };
                var _0xaf53x137 = _0xaf53xb2 + _0xaf53xc5 + '_hidSecSaleSubNeededSub';
                var _0xaf53x138 = $('#' + _0xaf53x137)['val']();
                if (_0xaf53x138 == '1') {
                    _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSaleSub'
                } else {
                    _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSale'
                };
                _0xaf53xf8 = $('#' + _0xaf53xb2 + i + _0xaf53x12a)['attr']('id');
                _0xaf53xf9 = $('#' + _0xaf53xf8)['val']();
                _0xaf53xfa = $('#' + _0xaf53xb2 + i + _0xaf53x12b)['attr']('id');
                _0xaf53xfb = $('#' + _0xaf53xfa)['val']();
                _0xaf53xcd = $('#' + _0xaf53xb2 + i + _0xaf53x12c)['attr']('id');
                _0xaf53xce = $('#' + _0xaf53xcd)['val']();
                _0xaf53xcf = $('#' + _0xaf53xb2 + i + _0xaf53x12d)['attr']('id');
                _0xaf53xd0 = $['trim']($('#' + _0xaf53xcf)['val']());
                _0xaf53xd1 = $('#' + _0xaf53xb2 + i + _0xaf53x12e)['attr']('id');
                _0xaf53xd2 = $('#' + _0xaf53xd1)['val']();
                _0xaf53xd3 = $('#' + _0xaf53xb2 + i + _0xaf53x12f)['attr']('id');
                _0xaf53xd4 = $('#' + _0xaf53xd3)['val']();
                var _0xaf53xe7 = $('#' + _0xaf53xd3)['val']();
                if (_0xaf53xd0 != '') {
                    _0xaf53xdc = 0;
                    _0xaf53xdb = _0xaf53xd0['split'](' ');
                    for (var _0xaf53x4b = 0; _0xaf53x4b < _0xaf53xdb['length']; _0xaf53x4b++) {
                        if (_0xaf53xdb[_0xaf53x4b]['length'] > 0) {
                            if ((_0xaf53xdb[_0xaf53x4b]['trim']() == '+') || (_0xaf53xdb[_0xaf53x4b]['trim']() == '-')) {
                                if (_0xaf53xdb[_0xaf53x4b]['trim']() == '+') {
                                    _0xaf53xdd = '+'
                                } else {
                                    if (_0xaf53xdb[_0xaf53x4b]['trim']() == '-') {
                                        _0xaf53xdd = '-'
                                    }
                                }
                            } else {
                                for (clb = 0; clb <= parseInt(_0xaf53xf3) ; clb++) {
                                    _0xaf53x135 = $('#' + _0xaf53xb2 + i + '_hidSecSaleSubNeededSub')['attr']('id');
                                    _0xaf53x136 = $('#' + _0xaf53x135)['val']();
                                    if (_0xaf53x136 == '1') {
                                        _0xaf53x12a = '_txtSecSaleSub';
                                        _0xaf53x12b = '_hidSecSalecalcSub';
                                        _0xaf53x12c = '_hidSecSaleOprSub';
                                        _0xaf53x12d = '_hidSSFormulaSub';
                                        _0xaf53x12e = '_hidSecSaleCodeSub';
                                        _0xaf53x12f = '_hidSS_CF_OtherSub';
                                        _0xaf53x127 = '_hidSecSaleSubNeededSub';
                                        _0xaf53x131 = '_hidSS_CalculationModeSub';
                                        _0xaf53x132 = '_hid_CF_Rep_Sub'
                                    } else {
                                        _0xaf53x12a = '_txtSecSale';
                                        _0xaf53x12b = '_hidSecSalecalc';
                                        _0xaf53x12c = '_hidSecSaleOpr';
                                        _0xaf53x12d = '_hidSSFormula';
                                        _0xaf53x12e = '_hidSecSaleCode';
                                        _0xaf53x12f = '_hidSS_CF_Other';
                                        _0xaf53x131 = '_hidSS_CalculationMode';
                                        _0xaf53x132 = '_hid_CF_Rep_Val'
                                    };
                                    var _0xaf53x137 = _0xaf53xb2 + _0xaf53xc5 + '_hidSecSaleSubNeededSub';
                                    var _0xaf53x138 = $('#' + _0xaf53x137)['val']();
                                    if (_0xaf53x138 == '1') {
                                        _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSaleSub'
                                    } else {
                                        _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSale'
                                    };
                                    _0xaf53xde = $('#' + _0xaf53xb2 + clb + _0xaf53x12e)['attr']('id');
                                    _0xaf53xd5 = $('#' + _0xaf53xb2 + clb + _0xaf53x12a)['attr']('id');
                                    _0xaf53xdf = $('#' + _0xaf53xde)['val']();
                                    _0xaf53xd6 = $('#' + _0xaf53xd5)['val']();
                                    if (_0xaf53xdf['trim']() == _0xaf53xdb[_0xaf53x4b]['trim']()) {
                                        if (parseInt(_0xaf53xd6) > 0) {
                                            if (_0xaf53xdc != '') {
                                                if (_0xaf53xdd == '+') {
                                                    _0xaf53xdc = _0xaf53xdc + parseInt(_0xaf53xd6)
                                                } else {
                                                    if (_0xaf53xdd == '-') {
                                                        _0xaf53xdc = _0xaf53xdc - parseInt(_0xaf53xd6)
                                                    }
                                                }
                                            } else {
                                                _0xaf53xdc = parseInt(_0xaf53xd6)
                                            }
                                        }
                                    }
                                };
                                $('#' + _0xaf53xf8)['val'](_0xaf53xdc)
                            }
                        }
                    }
                }
            };
            $('#' + _0xaf53xf7)['val'](_0xaf53xdc)
        }
    };
    var _0xaf53xff = $('#hidprdcnt')['attr']('id');
    var _0xaf53x100 = $('#hidprdcnt')['val']();
    var _0xaf53x101;
    var _0xaf53x102;
    var _0xaf53x103;
    var _0xaf53x104;
    var _0xaf53x105;
    var _0xaf53x106;
    var _0xaf53x107 = $('#hid_Param_Cnt')['val']();
    for (clbal_i = 0; clbal_i <= parseInt(_0xaf53x107) ; clbal_i++) {
        _0xaf53x101 = 0;
        for (cind = 0; cind < parseInt(_0xaf53x100) - 1; cind++) {
            _0xaf53x103 = 'rptProduct_ctl0' + cind + '_rptDetSecSale_ctl0' + clbal_i + '_txtval';
            _0xaf53x104 = $('#' + _0xaf53x103)['attr']('id');
            var _0xaf53x108 = $('#' + _0xaf53x103)['val']();
            if (_0xaf53x104 != null) {
                if (_0xaf53x108 != '') {
                    _0xaf53x101 = parseFloat(_0xaf53x101) + parseFloat(_0xaf53x108)
                }
            }
        };
        _0xaf53x105 = 'rptProduct_ctl0' + cind + '_rptDetSecSale_ctl0' + clbal_i + '_txtval';
        _0xaf53x106 = $('#' + _0xaf53x105)['attr']('id');
        if (_0xaf53x106 != null) {
            $('#' + _0xaf53x106)['val'](_0xaf53x101);
            $('#' + _0xaf53x106)['val']((parseFloat($('#' + _0xaf53x106)['val']())['toFixed'](2)))
        }
    }
}

function Free_Qty_Change(_0xaf53x6) {
    var _0xaf53xa6 = _0xaf53x6['id'];
    var _0xaf53xa7 = _0xaf53x6['value'];
    var _0xaf53xe = [];
    _0xaf53xe = _0xaf53xa6['split']('_');
    var _0xaf53xa0 = _0xaf53xe[4];
    var _0xaf53xa9 = 0;
    var _0xaf53xaa;
    var _0xaf53xb2;
    var _0xaf53xc6;
    var _0xaf53xc4 = $('#hidClBal')['attr']('id');
    var _0xaf53xc5 = $('#hidClBal')['val']();
    var _0xaf53x12a;
    var _0xaf53x12b;
    var _0xaf53x12c;
    var _0xaf53x12d;
    var _0xaf53x12e;
    var _0xaf53x12f;
    var _0xaf53x127;
    var _0xaf53x130;
    var _0xaf53x131;
    var _0xaf53x132;
    if (_0xaf53xa0 == 'txtSecSaleFree') {
        _0xaf53xa6 = _0xaf53xa6['substring'](0, _0xaf53xa6['indexOf']('txtSecSaleFree'));
        _0xaf53xaa = _0xaf53xa6['substring'](0, _0xaf53xa6['indexOf']('rptDetSecSale'));
        _0xaf53xb2 = _0xaf53x6['id'];
        _0xaf53xb2 = _0xaf53xb2['substring'](0, _0xaf53xb2['indexOf']('txtSecSaleFree'));
        _0xaf53xb2 = _0xaf53xb2['substring'](0, _0xaf53xb2['length'] - 2);
        _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSaleFree';
        _0xaf53x12a = '_txtSecSaleFree';
        _0xaf53x12b = '_hidSecSalecalcFree';
        _0xaf53x12c = '_hidSecSaleOprFree';
        _0xaf53x12d = '_hidSSFormulaFree';
        _0xaf53x12e = '_hidSecSaleCodeFree';
        _0xaf53x12f = '_hidSS_CF_OtherFree';
        _0xaf53x127 = '_hidSecSaleSubNeededFree';
        _0xaf53x131 = '_hidSS_CalculationModeFree';
        _0xaf53x132 = '_hid_CF_Rep_Free'
    };
    var _0xaf53xab;
    var _0xaf53xac;
    var _0xaf53xad;
    var _0xaf53x47 = $('#hid_Calc_Rate')['val']();
    if (_0xaf53x47 == 'R') {
        _0xaf53xab = _0xaf53xaa + 'hidRate';
        _0xaf53xac = document['getElementById'](_0xaf53xab);
        _0xaf53xad = _0xaf53xac['value']
    } else {
        if (_0xaf53x47 == 'M') {
            _0xaf53xab = _0xaf53xaa + 'hidMRPRate';
            _0xaf53xac = document['getElementById'](_0xaf53xab);
            _0xaf53xad = _0xaf53xac['value']
        } else {
            if (_0xaf53x47 == 'D') {
                _0xaf53xab = _0xaf53xaa + 'hidDistRate';
                _0xaf53xac = document['getElementById'](_0xaf53xab);
                _0xaf53xad = _0xaf53xac['value']
            } else {
                if (_0xaf53x47 == 'N') {
                    _0xaf53xab = _0xaf53xaa + 'hidNSRRate';
                    _0xaf53xac = document['getElementById'](_0xaf53xab);
                    _0xaf53xad = _0xaf53xac['value']
                } else {
                    if (_0xaf53x47 == 'T') {
                        _0xaf53xab = _0xaf53xaa + 'hidTargRate';
                        _0xaf53xac = document['getElementById'](_0xaf53xab);
                        _0xaf53xad = _0xaf53xac['value']
                    }
                }
            }
        }
    };
    if ((_0xaf53xa7 != '') && (_0xaf53xad != '')) {
        _0xaf53xa9 = parseFloat(_0xaf53xa7) * parseFloat(_0xaf53xad)
    };
    if ((_0xaf53xa7 > 0) && (_0xaf53xad > 0)) {
        _0xaf53xa9 = parseFloat(_0xaf53xa7) * parseFloat(_0xaf53xad)
    };
    var _0xaf53xb3 = _0xaf53xb2;
    var _0xaf53xb4 = $('#hidPlus')['attr']('id');
    var _0xaf53xb5 = $('#hidPlus')['val']();
    var _0xaf53xb6 = _0xaf53xb3 + _0xaf53xb5 + _0xaf53x12a;
    var _0xaf53xb7 = _0xaf53xb5;
    var _0xaf53xb8 = $('#' + _0xaf53xb6)['attr']('id');
    var _0xaf53xb9;
    var _0xaf53xba;
    var _0xaf53xbb;
    var _0xaf53xbc;
    var _0xaf53xbd;
    var _0xaf53xbe;
    var _0xaf53xbf = _0xaf53xb3 + _0xaf53xb5 + '_txtval';
    var _0xaf53x13c = _0xaf53xb3 + _0xaf53xb5 + '_txtSecSaleSub';
    var _0xaf53xc0 = $('#' + _0xaf53xbf)['attr']('id');
    var _0xaf53x13d = $('#' + _0xaf53x13c)['val']();
    var _0xaf53xc1 = _0xaf53xb5;
    var _0xaf53xc2 = 0;
    var _0xaf53xc1 = _0xaf53xb5;
    var _0xaf53xc2 = 0;
    if (_0xaf53xb8 != null) {
        for (i = 0; i < parseInt(_0xaf53xb7) ; i++) {
            _0xaf53x135 = $('#' + _0xaf53xb3 + i + '_hidSecSaleSubNeededSub')['attr']('id');
            _0xaf53x136 = $('#' + _0xaf53x135)['val']();
            _0xaf53xb9 = _0xaf53xb3 + i + _0xaf53x12a;
            _0xaf53xba = $('#' + _0xaf53xb9)['val']();
            hid_plus_opr_cntrl_id = _0xaf53xb3 + i + _0xaf53x12c;
            hid_plus_cur_opr_cntrl_id = $('#' + hid_plus_opr_cntrl_id)['val']();
            if (parseInt(_0xaf53xba) > 0 || parseInt(_0xaf53xba) < 0) {
                if (hid_plus_cur_opr_cntrl_id == '+') {
                    _0xaf53xc2 = parseInt(_0xaf53xc2) + parseInt(_0xaf53xba)
                }
            }
        };
        if (_0xaf53xc2 == '0') {
            $('#' + _0xaf53xb8)['val']('')
        } else {
            $('#' + _0xaf53xb8)['val'](_0xaf53xc2)
        };
        if (_0xaf53xc0 != null) {
            var _0xaf53xc3 = (_0xaf53x13d * _0xaf53xad)['toFixed'](2);
            if (_0xaf53xc3 == '0.00' || _0xaf53xc3 == '0') {
                $('#' + _0xaf53xc0)['val']('')
            } else {
                $('#' + _0xaf53xc0)['val'](_0xaf53xc3)
            }
        }
    };
    var _0xaf53xc7 = _0xaf53xc5;
    var _0xaf53xc8 = $('#' + _0xaf53xc6)['attr']('id');
    var _0xaf53xc9;
    var _0xaf53xca;
    var _0xaf53xcb;
    var _0xaf53xcc;
    var _0xaf53xcd;
    var _0xaf53xce;
    var _0xaf53xcf;
    var _0xaf53xd0;
    var _0xaf53xd1;
    var _0xaf53xd2;
    var _0xaf53xd3;
    var _0xaf53xd4;
    var _0xaf53xd5;
    var _0xaf53xd6;
    var _0xaf53x135;
    var _0xaf53x136;
    var _0xaf53xd9;
    var _0xaf53xda;
    var _0xaf53xdb;
    var _0xaf53xdc;
    var _0xaf53xdd;
    var _0xaf53xde;
    var _0xaf53xdf;
    var _0xaf53xe0;
    if (_0xaf53xc8 != null) {
        var _0xaf53xe3 = 0;
        for (i = 0; i < parseInt(_0xaf53xc7) ; i++) {
            _0xaf53x135 = $('#' + _0xaf53xb2 + i + _0xaf53x127)['attr']('id');
            _0xaf53x136 = $('#' + _0xaf53x135)['val']();
            if (_0xaf53x136 == '1') {
                _0xaf53xa6 = _0xaf53xa6['substring'](0, _0xaf53xa6['indexOf']('txtSecSaleFree'));
                _0xaf53xaa = _0xaf53xa6['substring'](0, _0xaf53xa6['indexOf']('rptDetSecSale'));
                _0xaf53xb2 = _0xaf53x6['id'];
                _0xaf53xb2 = _0xaf53xb2['substring'](0, _0xaf53xb2['indexOf']('txtSecSaleFree'));
                _0xaf53xb2 = _0xaf53xb2['substring'](0, _0xaf53xb2['length'] - 2);
                _0xaf53xc6 = _0xaf53xb2 + _0xaf53xc5 + '_txtSecSaleFree';
                _0xaf53x12a = '_txtSecSaleFree';
                _0xaf53x12b = '_hidSecSalecalcFree';
                _0xaf53x12c = '_hidSecSaleOprFree';
                _0xaf53x12d = '_hidSSFormulaFree';
                _0xaf53x12e = '_hidSecSaleCodeFree';
                _0xaf53x12f = '_hidSS_CF_OtherFree';
                _0xaf53x127 = '_hidSecSaleSubNeededFree';
                _0xaf53x131 = '_hidSS_CalculationModeFree';
                _0xaf53x132 = '_hid_CF_Rep_Free';
                _0xaf53xc9 = $('#' + _0xaf53xb2 + i + _0xaf53x12a)['attr']('id');
                _0xaf53xca = $('#' + _0xaf53xc9)['val']();
                _0xaf53xcb = $('#' + _0xaf53xb2 + i + _0xaf53x12b)['attr']('id');
                _0xaf53xcc = $('#' + _0xaf53xcb)['val']();
                _0xaf53xcd = $('#' + _0xaf53xb2 + i + _0xaf53x12c)['attr']('id');
                _0xaf53xce = $('#' + _0xaf53xcd)['val']();
                _0xaf53xcf = $('#' + _0xaf53xb2 + i + _0xaf53x12d)['attr']('id');
                _0xaf53xd0 = $['trim']($('#' + _0xaf53xcf)['val']());
                _0xaf53xd1 = $('#' + _0xaf53xb2 + i + _0xaf53x12e)['attr']('id');
                _0xaf53xd2 = $('#' + _0xaf53xd1)['val']();
                _0xaf53xd3 = $('#' + _0xaf53xb2 + i + _0xaf53x12f)['attr']('id');
                _0xaf53xd4 = $('#' + _0xaf53xd3)['val']();
                var _0xaf53xe7 = $('#' + _0xaf53xd3)['val']();
                if (_0xaf53xce == 'D') {
                    hid_CalculationMode = $('#' + _0xaf53xb2 + i + _0xaf53x131)['attr']('id');
                    hid_CalculationMode_Val = $('#' + hid_CalculationMode)['val']();
                    if ($['trim'](hid_CalculationMode_Val) == 'D(+)') {
                        $('#' + _0xaf53xcd)['val']('+')
                    } else {
                        if ($['trim'](hid_CalculationMode_Val) == 'D(-)') {
                            $('#' + _0xaf53xcd)['val']('-')
                        } else {
                            if (hid_CalculationMode_Val == 'N') { }
                        }
                    }
                };
                if (_0xaf53xe7 != '') {
                    CF_Field = _0xaf53xe7;
                    _0xaf53xd9 = $('#' + _0xaf53xb2 + i + _0xaf53x132)['attr']('id');
                    var _0xaf53xe8 = parseInt($('#' + _0xaf53xd9)['val']());
                    if (_0xaf53xd0 != '') {
                        _0xaf53xdc = 0;
                        _0xaf53xdb = _0xaf53xd0['split'](' ');
                        for (var _0xaf53x4b = 0; _0xaf53x4b < _0xaf53xdb['length']; _0xaf53x4b++) {
                            if (_0xaf53xdb[_0xaf53x4b]['length'] > 0) {
                                if ((_0xaf53xdb[_0xaf53x4b]['trim']() == '+') || (_0xaf53xdb[_0xaf53x4b]['trim']() == '-')) {
                                    if (_0xaf53xdb[_0xaf53x4b]['trim']() == '+') {
                                        _0xaf53xdd = '+'
                                    } else {
                                        if (_0xaf53xdb[_0xaf53x4b]['trim']() == '-') {
                                            _0xaf53xdd = '-'
                                        } else {
                                            if (_0xaf53xdb[_0xaf53x4b]['trim']() == '+') {
                                                _0xaf53xdd = '+'
                                            } else {
                                                if (_0xaf53xdb[_0xaf53x4b]['trim']() == '-') {
                                                    _0xaf53xdd = '-'
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    for (clbal_i = 0; clbal_i <= parseInt(_0xaf53xc7) ; clbal_i++) {
                                        _0xaf53xde = $('#' + _0xaf53xb2 + clbal_i + _0xaf53x12e)['attr']('id');
                                        _0xaf53xd5 = $('#' + _0xaf53xb2 + clbal_i + _0xaf53x12a)['attr']('id');
                                        _0xaf53xdf = $('#' + _0xaf53xde)['val']();
                                        _0xaf53xd6 = $('#' + _0xaf53xd5)['val']();
                                        if (_0xaf53xdf['trim']() == _0xaf53xdb[_0xaf53x4b]['trim']()) {
                                            if (parseInt(_0xaf53xd6) > 0) {
                                                if (_0xaf53xdc != '') {
                                                    if (_0xaf53xdd == '+') {
                                                        _0xaf53xdc = _0xaf53xdc + parseInt(_0xaf53xd6)
                                                    } else {
                                                        if (_0xaf53xdd == '-') {
                                                            _0xaf53xdc = _0xaf53xdc - parseInt(_0xaf53xd6)
                                                        }
                                                    }
                                                } else {
                                                    var _0xaf53xe9 = _0xaf53xe8;
                                                    if (_0xaf53xe9 > 0) {
                                                        _0xaf53xdc = parseInt(_0xaf53xe9) + parseInt(_0xaf53xd6)
                                                    } else {
                                                        _0xaf53xdc = parseInt(_0xaf53xd6)
                                                    }
                                                }
                                            }
                                        }
                                    };
                                    $('#' + _0xaf53xc9)['val'](_0xaf53xdc)
                                }
                            }
                        }
                    }
                } else {
                    if (_0xaf53xd0 != '') {
                        _0xaf53xdc = 0;
                        _0xaf53xdb = _0xaf53xd0['split'](' ');
                        for (var _0xaf53x4b = 0; _0xaf53x4b < _0xaf53xdb['length']; _0xaf53x4b++) {
                            if (_0xaf53xdb[_0xaf53x4b]['length'] > 0) {
                                if ((_0xaf53xdb[_0xaf53x4b]['trim']() == '+') || (_0xaf53xdb[_0xaf53x4b]['trim']() == '-')) {
                                    if (_0xaf53xdb[_0xaf53x4b]['trim']() == '+') {
                                        _0xaf53xdd = '+'
                                    } else {
                                        if (_0xaf53xdb[_0xaf53x4b]['trim']() == '-') {
                                            _0xaf53xdd = '-'
                                        }
                                    }
                                } else {
                                    for (clbal_i = 0; clbal_i <= parseInt(_0xaf53xc7) ; clbal_i++) {
                                        _0xaf53xde = $('#' + _0xaf53xb2 + clbal_i + _0xaf53x12e)['attr']('id');
                                        _0xaf53xd5 = $('#' + _0xaf53xb2 + clbal_i + _0xaf53x12a)['attr']('id');
                                        _0xaf53xdf = $('#' + _0xaf53xde)['val']();
                                        _0xaf53xd6 = $('#' + _0xaf53xd5)['val']();
                                        if (_0xaf53xdf['trim']() == _0xaf53xdb[_0xaf53x4b]['trim']()) {
                                            if (parseInt(_0xaf53xd6) > 0) {
                                                if (_0xaf53xdc != '') {
                                                    if (_0xaf53xdd == '+') {
                                                        _0xaf53xdc = _0xaf53xdc + parseInt(_0xaf53xd6)
                                                    } else {
                                                        if (_0xaf53xdd == '-') {
                                                            _0xaf53xdc = _0xaf53xdc - parseInt(_0xaf53xd6)
                                                        }
                                                    }
                                                } else {
                                                    _0xaf53xdc = parseInt(_0xaf53xd6)
                                                }
                                            }
                                        }
                                    };
                                    $('#' + _0xaf53xc9)['val'](_0xaf53xdc)
                                }
                            }
                        }
                    }
                };
                var _0xaf53xca = $('#' + _0xaf53xc9)['val']();
                if (parseInt(_0xaf53xca) > 0 || parseInt(_0xaf53xca) < 0) {
                    if (parseInt(_0xaf53xcc) == 1) {
                        if (_0xaf53xce == '+') {
                            _0xaf53xe3 = parseInt(_0xaf53xe3) + parseInt(_0xaf53xca)
                        } else {
                            if (_0xaf53xce == '-') {
                                _0xaf53xe3 = parseInt(_0xaf53xe3) - parseInt(_0xaf53xca)
                            }
                        }
                    }
                }
            }
        };
        if (_0xaf53xc2 != null) {
            $('#' + _0xaf53xc8)['val'](_0xaf53xe3 - _0xaf53xc2);
            if ($('#' + _0xaf53xc8)['val']() < 0) {
                createCustomAlert('Negative Stock found');
                $('#' + _0xaf53xc8)['val']('0');
                $('#' + val_clsbal)['val']('0');
                return false
            } else {
                $('#hidNegative')['val']('');
                if ($('#' + _0xaf53xc8)['val']() == '0') {
                    $('#' + _0xaf53xc8)['val']('')
                }
            }
        } else {
            $('#' + _0xaf53xc8)['val'](_0xaf53xe3);
            createCustomAlert('plusbalqty null: ' + $('#' + _0xaf53xc8)['val']())
        }
    }
}

function GetParameterValues(_0xaf53x1c) {
    var _0xaf53x1d = window['location']['href']['slice'](window['location']['href']['indexOf']('?') + 1)['split']('&');
    for (var _0xaf53x1a = 0; _0xaf53x1a < _0xaf53x1d['length']; _0xaf53x1a++) {
        var _0xaf53x1e = _0xaf53x1d[_0xaf53x1a]['split']('=');
        if (_0xaf53x1e[0] == _0xaf53x1c) {
            return _0xaf53x1e[1]
        }
    }
}

function Button_Val() {
    $['ajax']({
        type: 'POST',
        url: '../webservice/SecSaleWebService.asmx/ButtonVal',
        data: '{}',
        contentType: 'application/json; charset=utf-8',
        dataType: 'json',
        success: function (_0xaf53x18) {
            var _0xaf53x13f = [];
            _0xaf53x13f = _0xaf53x18['d']['split']('^');
            var _0xaf53x3 = $('#SS_SfType')['val']();
            if (_0xaf53x3 == '2') {
                $('#btnSubmit')['val']('Send to Admin');
                $('#btnSubmit')['show']()
            } else {
                if (_0xaf53x3 == '1') {
                    $('#btnSubmit')['val'](_0xaf53x13f[0]);
                    $('#btnSubmit')['show']();
                    $('#btnDraft')['show']()
                } else {
                    if (_0xaf53x3 == '3') {
                        $('#btnDraft')['val']('Save');
                        $('#btnDraft')['show']()
                    }
                }
            }
        },
        error: function (_0xaf53x29) { }
    })
}

function Add_SecSale_Entry(_0xaf53x141) {
    var _0xaf53x142 = 0;
    $('#rptSecSaleHeader')['find']('input[type=text]')['each'](function () {
        if ($(this)['val']() != '') {
            _0xaf53x142 += 1
        }
    });
    if (_0xaf53x142) {
        if (confirm('Are you sure you want to Save this?')) {
            var _0xaf53x143 = _0xaf53x141;
            var _0xaf53x61 = $('#ddlStockiest')['val']();
            var _0xaf53xf = $('#ddlMonth')['val']();
            var _0xaf53x10 = $('#ddlYear')['val']();
            var _0xaf53x8 = _0xaf53x143;
            var _0xaf53x144 = $('#rptSecSaleHeader tr')['not']('tr#trHead')['length'];
            var _0xaf53x2f = $('#rptSecSaleHeader tr')['not']('tr#trHead');
            var _0xaf53x145;
            var _0xaf53x24 = '';
            if ($('#ddlFieldForce')['val']() != null) {
                _0xaf53x24 = $('#ddlFieldForce')['val']()
            } else {
                _0xaf53x24 = $('#SS_SfCode')['val']()
            };
            var _0xaf53x146 = [];
            var _0xaf53x147 = [];
            var _0xaf53x148 = [];
            $('#rptSecSaleHeader tr')['not']('tr#trHead')['each'](function (_0xaf53x1a) {
                var _0xaf53x149 = 'rptProduct_ctl0' + _0xaf53x1a + '_hidPDesc';
                var _0xaf53x14a = $['trim']($('#' + _0xaf53x149)['val']());
                if (_0xaf53x14a != 'Grp_Code') {
                    var _0xaf53x14b = 'rptProduct_ctl0' + _0xaf53x1a + '_hidPCode';
                    var _0xaf53x14c = 'rptProduct_ctl0' + _0xaf53x1a + '_hidRate';
                    var _0xaf53x14d = 'rptProduct_ctl0' + _0xaf53x1a + '_hidMRPRate';
                    var _0xaf53x14e = 'rptProduct_ctl0' + _0xaf53x1a + '_hidDistRate';
                    var _0xaf53x14f = 'rptProduct_ctl0' + _0xaf53x1a + '_hidNSRRate';
                    var _0xaf53x150 = 'rptProduct_ctl0' + _0xaf53x1a + '_hidTargRate';
                    _0xaf53x147 = [];
                    _0xaf53x148 = [];
                    var _0xaf53x151;
                    var _0xaf53x152;
                    var _0xaf53x153 = '';
                    $(this)['find']('td')['each'](function (_0xaf53x4b) {
                        var _0xaf53x66 = $('#hid_Param_Cnt')['val']();
                        if (_0xaf53x66 > _0xaf53x4b) {
                            var _0xaf53x67 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCode';
                            var _0xaf53x68 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSale ';
                            var _0xaf53x69 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtval';
                            var _0xaf53x154 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCB';
                            var _0xaf53x155 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidDetSl_No';
                            var _0xaf53x91 = $('#' + _0xaf53x155)['val']();
                            var _0xaf53x156 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidPTimeSt';
                            var _0xaf53x9b = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_TimeStamp';
                            var _0xaf53x157 = $('#' + _0xaf53x156)['val']();
                            var _0xaf53x158 = $('#' + _0xaf53x9b)['val']();
                            var _0xaf53x159 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleSubNeededSub';
                            var _0xaf53x6a;
                            var _0xaf53x74;
                            if ($('#' + _0xaf53x159)['val']() == '1') {
                                _0xaf53x6a = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSaleSub';
                                _0xaf53x74 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_txtSecSaleFree';
                                var _0xaf53x92 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidPTimeStSub';
                                var _0xaf53x93 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_TimeStampSub';
                                var _0xaf53x94 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidPTimeStFree';
                                var _0xaf53x95 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSS_TimeStampFree';
                                _0xaf53x67 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidSecSaleCodeSub';
                                _0xaf53x155 = 'rptProduct_ctl0' + _0xaf53x1a + '_rptDetSecSale_ctl0' + _0xaf53x4b + '_hidDetSl_NoSub';
                                _0xaf53x91 = $('#' + _0xaf53x155)['val']();
                                _0xaf53x157 = $('#' + _0xaf53x92)['val']();
                                _0xaf53x158 = $('#' + _0xaf53x93)['val']()
                            };
                            _0xaf53x153 = _0xaf53x157;
                            _0xaf53x151 = $('#' + _0xaf53x154)['val']();
                            _0xaf53x152 = $('#' + _0xaf53x68)['val']();
                            if (_0xaf53x152 < 0) {
                                $('#hidNegative')['val'](_0xaf53x152)
                            };
                            var _0xaf53x15a;
                            var _0xaf53x15b;
                            var _0xaf53x15c;
                            var _0xaf53x15d;
                            var _0xaf53x15e;
                            _0xaf53x15a = $('#' + _0xaf53x67)['val']();
                            _0xaf53x15b = $('#' + _0xaf53x68)['val']();
                            _0xaf53x15c = $('#' + _0xaf53x69)['val']();
                            _0xaf53x15d = $('#' + _0xaf53x6a)['val']();
                            _0xaf53x15e = $('#' + _0xaf53x74)['val']();
                            if (_0xaf53x15b == undefined) {
                                _0xaf53x15b = ''
                            } else {
                                if (_0xaf53x15c == undefined) {
                                    _0xaf53x15c = ''
                                } else {
                                    if (_0xaf53x15d == undefined || _0xaf53x6a == undefined) {
                                        _0xaf53x15d = ''
                                    } else {
                                        if (_0xaf53x15e == undefined || _0xaf53x74 == undefined) {
                                            _0xaf53x15e = ''
                                        }
                                    }
                                }
                            };
                            if ($('#' + _0xaf53x14b)['val']() == 'Tot_Prod') {
                                if (_0xaf53x15a == undefined) {
                                    _0xaf53x15a = ''
                                } else {
                                    if (_0xaf53x15b == undefined) {
                                        _0xaf53x15b = ''
                                    } else {
                                        if (_0xaf53x15c == undefined) {
                                            _0xaf53x15c = ''
                                        } else {
                                            if (_0xaf53x15d == undefined) {
                                                _0xaf53x15d = ''
                                            } else {
                                                if (_0xaf53x15e == undefined || _0xaf53x74 == undefined) {
                                                    _0xaf53x15e = ''
                                                }
                                            }
                                        }
                                    }
                                };
                                if ($('#' + _0xaf53x159)['val']() == '1') {
                                    var _0xaf53x15f = _0xaf53x15a + '/' + _0xaf53x15d + '/' + _0xaf53x15c + '/' + _0xaf53x15d + '/' + _0xaf53x158 + '/' + _0xaf53x91 + '/' + _0xaf53x15e
                                } else {
                                    var _0xaf53x15f = _0xaf53x15a + '/' + _0xaf53x15b + '/' + _0xaf53x15c + '/' + _0xaf53x15d + '/' + _0xaf53x158 + '/' + _0xaf53x91 + '/' + _0xaf53x15e
                                }
                            } else {
                                if ($('#' + _0xaf53x159)['val']() == '1') {
                                    var _0xaf53x15f = _0xaf53x15a + '/' + _0xaf53x15d + '/' + _0xaf53x15c + '/' + _0xaf53x15d + '/' + _0xaf53x158 + '/' + _0xaf53x91 + '/' + _0xaf53x15e
                                } else {
                                    var _0xaf53x15f = _0xaf53x15a + '/' + _0xaf53x15b + '/' + _0xaf53x15c + '/' + _0xaf53x15d + '/' + _0xaf53x158 + '/' + _0xaf53x91 + '/' + _0xaf53x15e
                                }
                            };
                            _0xaf53x147['push'](_0xaf53x15f)
                        }
                    });
                    if ($('#' + _0xaf53x14b)['val']() == 'Tot_Prod') {
                        var _0xaf53x160 = $('#hid_Param_Cnt')['val']() + '^' + $('#' + _0xaf53x14b)['val']() + '^' + '0' + '^' + '0' + '^' + '0' + '^' + '0' + '^' + '0' + '^' + _0xaf53x153 + '^' + _0xaf53x147
                    } else {
                        var _0xaf53x160 = $['trim']($('#hid_Param_Cnt')['val']()) + '^' + $['trim']($('#' + _0xaf53x14b)['val']()) + '^' + $['trim']($('#' + _0xaf53x14c)['val']()) + '^' + $['trim']($('#' + _0xaf53x14d)['val']()) + '^' + $['trim']($('#' + _0xaf53x14e)['val']()) + '^' + $['trim']($('#' + _0xaf53x14f)['val']()) + '^' + $['trim']($('#' + _0xaf53x150)['val']()) + '^' + _0xaf53x153 + '^' + _0xaf53x147
                    };
                    _0xaf53x146['push'](_0xaf53x160)
                }
            })['get']();
            var _0xaf53x161 = {};
            _0xaf53x161['Stockist_Code'] = _0xaf53x61;
            _0xaf53x161['Month'] = _0xaf53xf;
            _0xaf53x161['Year'] = _0xaf53x10;
            _0xaf53x161['Status'] = _0xaf53x8;
            _0xaf53x161['SfCode'] = _0xaf53x24;
            var _0xaf53xed = $('#hidDivCode')['val']();
            if ($('#hidNegative')['val']() < 0) {
                createCustomAlert('Negative Stock found');
                return false
            } else {
                $['ajax']({
                    type: 'POST',
                    url: '../webservice/SecSaleWebService.asmx/Add_Secondary_Sale_Detail_Test',
                    data: '{objProdData:' + JSON['stringify'](_0xaf53x146) + ',objParam:' + JSON['stringify'](_0xaf53x161) + ' }',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'json',
                    success: function (_0xaf53x18) {
                        if (_0xaf53x18['d'] == 1) {
                            createCustomAlert('Record Saved Successfully !!!');
                            $('#ddlFieldForce')['val']('0');
                            $('#ddlStockiest')['val']('0');
                            $('#ddlMonth')['val']('0');
                            $('#btnDraft')['hide']();
                            $('#btnSubmit')['hide']();
                            $('#rptSecSaleHeader')['html']('');
                            $('#tblSecSale')['html']('');
                            $('#btnGo')['attr']('disabled', false);
                            $('#ddlFieldForce')['attr']('disabled', false);
                            $('#ddlStockiest')['attr']('disabled', false);
                            $('#ddlMonth')['attr']('disabled', false);
                            $('#ddlYear')['attr']('disabled', false);
                            var _0xaf53x9 = new Date()['getFullYear']();
                            $('#ddlYear option:contains(\'' + _0xaf53x9 + '\')')['attr']('selected', 'selected')
                        } else {
                            createCustomAlert('Please Resubmit')
                        }
                    },
                    error: function (_0xaf53xb) { }
                })
            }
        } else {
            return false
        };
        return true
    } else {
        createCustomAlert('Error: you must fill in at least one field');
        return false
    }
}

function Allow_Numbers_Valid(_0xaf53x6) {
    if (_0xaf53x6['shiftKey']) {
        _0xaf53x6['preventDefault']()
    } else {
        var _0xaf53x163 = _0xaf53x6['keyCode'];
        if (_0xaf53x163 == 8 || _0xaf53x163 == 9) {
            return
        };
        if (_0xaf53x163 < 95) {
            if (_0xaf53x163 < 48 || _0xaf53x163 > 57) {
                _0xaf53x6['preventDefault']()
            }
        } else {
            if (_0xaf53x163 < 96 || _0xaf53x163 > 105) {
                _0xaf53x6['preventDefault']()
            }
        }
    }
}