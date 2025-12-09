<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SecSalesEntry_New_Receipt.aspx.cs"
    Inherits="MasterFiles_MR_SecSales_SecSalesEntry_New_Receipt" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Secondary Sales Entry</title>
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
    <link type="text/css" rel="stylesheet" href="../../../css/MR.css" />
    <%--<script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>--%>
    <link href="../../../JScript/DateJs/AlertCSS.css" rel="stylesheet" type="text/css" />
    <script src="../../../JScript/DateJs/ValidationAlertJs.js" type="text/javascript"></script>
    <%--   <link href="../../../JScript/Process_CSS.css" rel="stylesheet" type="text/css" />--%>
    <script type="text/javascript" src="../../../JScript/DateJs/AlertJSBox.js"></script>
    <link href="../../../JScript/BootStrap/dist/css/bootstrap.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript">
        function confirm_Submit() {
            if (confirm('Do you want to Submit?')) {
                return true;
            }
            else {
                return false;
            }
        }
    </script>   
    <link href="../../../css/jquery-confirm.min.css" rel="stylesheet" />
    <link href="../../../JScript/Service_CRM/Crm_Dr_Css_Ob/SecondaryCSS.css" rel="stylesheet"
        type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div>

        <input id="SS_SfCode" type="hidden" value='<%= Session["sf_code"] %>' />
        <input id="SS_SfType" type="hidden" value='<%= Session["sf_type"] %>' />
        <input id="SS_DivCode" type="hidden" value='<%= Session["div_code"] %>' />

            <div id="div1" style="font-weight: bold; font-size: 16px; text-align: center; color: Purple; text-decoration: underline;"
                runat="server">
            </div>
            <div id="Divid" runat="server">
            </div>
            <asp:Button ID="btnBack" runat="server" Text="Back"
                Style="width: 70px; float: right" class="BUTTON" onclick="btnBack_Click" />
            <br />
            <center>
            <div>
                <table>
                    <tr>
                        <td align="left" class="stylespc">
                            <span id="lblFieldForceName" class="lblText" style="width: auto; height: 19px">
                                <span style="color: Red">*</span>Field Force Name
                            </span>
                        </td>
                        <td align="left" class="stylespc">
                            <div class="notIE" id="divField">
                                <span class="fancyArrow"></span>
                                <select id="ddlFieldForce" style="width: 250px; font-size: 11px"></select>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" class="stylespc">
                            <span id="lblStockiest" class="lblText" style="width: 100px; height: 19px">
                                <span style="color: Red">*</span>Stockiest
                            </span>
                        </td>
                        <td align="left" class="stylespc">
                            <div class="notIE">
                                <span class="fancyArrow"></span>
                                <select id="ddlStockiest" style="width: 250px; font-size: 11px">
                                    <option value="0">--Select--</option>
                                </select>
                            </div>
                        </td>

                    </tr>
                    <tr>
                        <td align="left" class="stylespc">
                            <span id="lblMonth" class="lblText" style="width: 100px; height: 19px">
                                <span style="color: Red">*</span>Month
                            </span>
                        </td>
                        <td align="left" class="stylespc">
                            <div class="notIE">
                                <span class="fancyArrow"></span>
                                <select id="ddlMonth" style="font-size: 11px">
                                    <option value="0">--Select--</option>
                                    <option value="1">Jan</option>
                                    <option value="2">Feb</option>
                                    <option value="3">Mar</option>
                                    <option value="4">Apr</option>
                                    <option value="5">May</option>
                                    <option value="6">Jun</option>
                                    <option value="7">Jul</option>
                                    <option value="8">Aug</option>
                                    <option value="9">Sep</option>
                                    <option value="10">Oct</option>
                                    <option value="11">Nov</option>
                                    <option value="12">Dec</option>
                                </select>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" class="stylespc">
                            <span id="lblYear" class="lblText" style="width: 100px; height: 19px">
                                <span style="color: Red">*</span>Year
                            </span>
                        </td>
                        <td align="left" class="stylespc">
                            <div class="notIE">
                                <span class="fancyArrow"></span>
                                <select id="ddlYear" style="font-size: 11px">
                                    <option value="0">--Select--</option>
                                </select>
                            </div>
                        </td>
                    </tr>
                </table>
            </div>
            <div>
               <input type="button" id="btnGo" value="Go" style="width: 60px" class="BUTTON" />
            &nbsp;&nbsp;
            <input type="button" id="btnClear" value="Clear" style="width: 70px" class="BUTTON" />
            </div>
            </center>
            <br />
            <span id="lblStatus" style="color: Red; font-weight: bold; font-size: medium; display: none">Edit Restricted </span>

            <div>
                <center>
          <table id="tblSecSale" border="1px solid" cellpadding="5" cellspacing="5" style="border-collapse: collapse;
                    border-width: 1; padding-right: 30px; width: 80%" class="tblSecSaleCss">
                    <tr>
                        <table id="rptSecSaleHeader" style="width: 80%">
                        </table>
                    </tr>
                </table>

            <input type="hidden" id="hidClBal" />
            <input type="hidden" id="hidprdcnt" />
            <input type="hidden" id="hidCalc" />
            <input type="hidden" id="hidPlus" />
            <input type="hidden" id="hidMinus" />
            <input type="hidden" id="hidCust" />
            <input type="hidden" id="hidCust1" />
            <input type="hidden" id="hid_Calc_Rate" />
            <input type="hidden" id="hid_Calc_Field" />
            <input type="hidden" id="hid_Sec_Sale_Order" />
            <input type="hidden" id="hid_Order_Cnt" />   
            <input type="hidden" id="hid_Param_Cnt" />
            <input type="hidden" id="hid_Receipt" />

            <input type="hidden" id="hdnClsId" />
            <input type="hidden" id="hdnOptionMonth" />
            <input type="hidden" id="hidNegative" />
            <input type="hidden" id="hidDivCode" />

            <input type="hidden" id="hidPre_MonthCnt" />
            <input type="hidden" id="hdn_Tot" />
            <input type="hidden" id="hdn_txtID" />
            <input type="hidden" id="hdnPrimaryBill" />
            <input type="hidden" id="hdnBillSecSale" />
            <input type="hidden" id="hdnInvOption" />

            </center>
                <br />
                <center>
                        <br />
                     <asp:FileUpload ID="fupload" Visible="false" runat="server" />
                    <br />
                <br />
                <input type="button" id="btnDraft" value="Draft Save" class="BUTTON" style="width: 100px;
                    height: 25px;font-size: 12px" />
                <input type="button" id="btnSubmit" value="Send to Admin" class="BUTTON" style="width: 120px;
                    height: 25px;font-size: 12px" />
                <%--  <input type="button" id="btnAdd" value="Save" class="BUTTON" style="width:100px;height:25px" />--%>
            </center>
            </div>

        </div>
        <div class="modal">
            <div class="timer">
                <svg class="rotate" viewbox="0 0 250 250">
                    <path id="loader" transform="translate(125, 125)" />
                </svg>
                <div class="dots">
                    <span class="time deg0"></span><span class="time deg45"></span><span class="time deg90"></span><span class="time deg135"></span>
                </div>
            </div>
        </div>
        <div>
            <style>
                .timer {
                    width: 250px;
                    height: 250px;
                    overflow: hidden;
                    margin: 10% auto;
                    position: relative;
                }

                    .timer .rotate {
                        width: 100%;
                        height: 100%;
                        display: block;
                        position: relative;
                        z-index: 10;
                    }

                        .timer .rotate #loader {
                            fill: #ff6d69;
                        }

                    .timer .dots {
                        width: 100%;
                        height: 100%;
                        position: absolute;
                        z-index: 15;
                        top: 0;
                        left: 0;
                    }

                        .timer .dots .time {
                            height: 100%;
                            width: 6%;
                            display: block;
                            background-image: -moz-linear-gradient(#ffc8c6, #ffc8c6 16%, rgba(0, 0, 0, 0) 16%, rgba(0, 0, 0, 0) 84%, #ffc8c6 84%, #ffc8c6);
                            background-image: -webkit-linear-gradient(#ffc8c6, #ffc8c6 16%, rgba(0, 0, 0, 0) 16%, rgba(0, 0, 0, 0) 84%, #ffc8c6 84%, #ffc8c6);
                            background-image: linear-gradient(#ffc8c6, #ffc8c6 16%, rgba(0, 0, 0, 0) 16%, rgba(0, 0, 0, 0) 84%, #ffc8c6 84%, #ffc8c6);
                            margin-left: -3%;
                            left: 50%;
                            position: absolute;
                        }

                            .timer .dots .time.deg45 {
                                -moz-transform: rotate(45deg);
                                -ms-transform: rotate(45deg);
                                -webkit-transform: rotate(45deg);
                                transform: rotate(45deg);
                            }

                            .timer .dots .time.deg90 {
                                -moz-transform: rotate(90deg);
                                -ms-transform: rotate(90deg);
                                -webkit-transform: rotate(90deg);
                                transform: rotate(90deg);
                            }

                            .timer .dots .time.deg135 {
                                -moz-transform: rotate(135deg);
                                -ms-transform: rotate(135deg);
                                -webkit-transform: rotate(135deg);
                                transform: rotate(135deg);
                            }
            </style>
            <link href="//www.cssscript.com/wp-includes/css/sticky.css" rel="stylesheet"
                type="text/css">
            <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
            <script src="../../../JsFiles/jquery-confirm.min.js"></script>
            <script src="../../../JScript/Service_CRM/SecSale/SecSale_AllLevel_JS_Receipt.js" type="text/javascript"></script>
            <script>
                var seconds = 10;
                var doPlay = true;
                var loader = document.getElementById('loader')
      , α = 0
      , π = Math.PI
      , t = (seconds / 360 * 1000);

                (function draw() {
                    α++;
                    α %= 360;
                    var r = (α * π / 180)
        , x = Math.sin(r) * 125
        , y = Math.cos(r) * -125
        , mid = (α > 180) ? 1 : 0
        , anim = 'M 0 0 v -125 A 125 125 1 '
               + mid + ' 1 '
               + x + ' '
               + y + ' z';
                    //[x,y].forEach(function( d ){
                    //  d = Math.round( d * 1e3 ) / 1e3;
                    //});

                    loader.setAttribute('d', anim);

                    if (doPlay) {
                        setTimeout(draw, t); // Redraw
                    }
                })();

            </script>
        </div>
    </form>
</body>
</html>
