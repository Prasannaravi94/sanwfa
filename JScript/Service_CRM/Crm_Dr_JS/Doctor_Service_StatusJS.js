$(document)['ready'](function () {
    $('#lblDivCode')['hide']();
    $('#ddlDivision')['hide']();
    var _0x4fecx1 = $('#Session_SfCode')['val']();
    var _0x4fecx2 = $('#Session_SfType')['val']();
    var _0x4fecx3 = $('#SS_DivCode')['val']();
    if (_0x4fecx2 == '2') {
        BindDivision_DDL(_0x4fecx1, _0x4fecx2)
    };
    if (_0x4fecx2 == '3' || _0x4fecx2 == '1') {
        BindField_Force_DDL(_0x4fecx3)
    };
    $('#ddlDivision')['change'](function () {
        var _0x4fecx4 = $('#ddlDivision')['val']();
        BindField_Force_DDL(_0x4fecx4)
    });
    BindYear_DDL();
    var _0x4fecx5 = new Date();
    n = _0x4fecx5['getMonth']() + 1;
    $('#ddlMonth option:eq(' + n + ')')['prop']('selected', true);
    $('#ddlTMonth option:eq(' + n + ')')['prop']('selected', true)
});

function BindDivision_DDL(_0x4fecx1, _0x4fecx2) {
    $['ajax']({
        type: 'POST',
        contentType: 'application/json; charset=utf-8',
        url: '../webservice/DrService_Analysis_WebService.asmx/GetDivision_DDL',
        data: '{SS_SCode:' + JSON['stringify'](_0x4fecx1) + ',SS_Stype:' + JSON['stringify'](_0x4fecx2) + '}',
        dataType: 'json',
        success: function (_0x4fecx7) {
            if (_0x4fecx7['d']['length'] > 0) {
                $('#lblDivCode')['show']();
                $('#ddlDivision')['show']();
                $('#ddlDivision')['empty']();
                $['each'](_0x4fecx7['d'], function (_0x4fecx8, _0x4fecx9) {
                    $('#ddlDivision')['append']($('<option></option>')['val'](_0x4fecx9.Division_Code)['html'](_0x4fecx9.Division_Name))
                });
                $('#ddlDivision option:eq(1)')['prop']('selected', true);
                BindField_Force_DDL($('#ddlDivision')['val']())
            } else {
                $('#lblDivCode')['hide']();
                $('#ddlDivision')['hide']();
                BindField_Force_DDL($('#SS_DivCode')['val']())
            }
        },
        error: function _0x4fecxa(_0x4fecx7) { }
    })
}

function BindField_Force_DDL_Admin() {
    $('#divLoad')['css']('display', 'block');
    $['ajax']({
        type: 'POST',
        contentType: 'application/json; charset=utf-8',
        url: '../webservice/DrService_Analysis_WebService.asmx/GetFieldForceName',
        data: '{SS_DivCode:' + JSON['stringify'](Div_Code) + '}',
        dataType: 'json',
        success: function (_0x4fecx7) {
            $('#ddlFieldForce')['empty']();
            $['each'](_0x4fecx7['d'], function (_0x4fecx8, _0x4fecx9) {
                $('#ddlFieldForce')['append']($('<option></option>')['val'](_0x4fecx9.Field_Sf_Code)['html'](_0x4fecx9.Field_Sf_Name))
            });
            $('#ddlFieldForce')['trigger']('change');
            $('#divLoad')['css']('display', 'none')
        },
        error: function _0x4fecxa(_0x4fecx7) {
            createCustomAlert('Error');
            $('#divLoad')['css']('display', 'none')
        }
    })
}

function BindField_Force_DDL(_0x4fecx4) {
    $('#divLoad')['css']('display', 'block');
    $['ajax']({
        type: 'POST',
        contentType: 'application/json; charset=utf-8',
        url: '../webservice/DrService_Analysis_WebService.asmx/GetFieldForceName',
        data: '{SS_DivCode:' + JSON['stringify'](_0x4fecx4) + '}',
        dataType: 'json',
        success: function (_0x4fecx7) {
            $('#ddlFieldForce')['empty']();
            $['each'](_0x4fecx7['d'], function (_0x4fecx8, _0x4fecx9) {
                $('#ddlFieldForce')['append']($('<option></option>')['val'](_0x4fecx9.Field_Sf_Code)['html'](_0x4fecx9.Field_Sf_Name))
            });
            $('#ddlFieldForce')['trigger']('change');
            $('#divLoad')['css']('display', 'none')
        },
        error: function _0x4fecxa(_0x4fecx7) {
            createCustomAlert('Error');
            $('#divLoad')['css']('display', 'none')
        }
    })
}

function BindYear_DDL() {
    $['ajax']({
        type: 'POST',
        contentType: 'application/json; charset=utf-8',
        url: '../webservice/DrService_Analysis_WebService.asmx/FillYear',
        data: '{}',
        dataType: 'json',
        success: function (_0x4fecxe) {
            $('#ddlYear')['empty']();
            var _0x4fecxf = _0x4fecxe['d'][0]['Year'];
            var _0x4fecx10 = new Date()['getFullYear']();
            for (var _0x4fecx11 = parseInt(_0x4fecxf); _0x4fecx11 <= _0x4fecx10; _0x4fecx11++) {
                $('#ddlYear')['append']($('<option></option>')['val'](_0x4fecx11)['html'](_0x4fecx11));
                $('#ddlTYear')['append']($('<option></option>')['val'](_0x4fecx11)['html'](_0x4fecx11))
            };
            $('#ddlYear option:contains(\'' + _0x4fecx10 + '\')')['attr']('selected', 'selected');
            $('#ddlTYear option:contains(\'' + _0x4fecx10 + '\')')['attr']('selected', 'selected')
        },
        error: function _0x4fecxa(_0x4fecx7) {
            createCustomAlert('Error')
        }
    })
}