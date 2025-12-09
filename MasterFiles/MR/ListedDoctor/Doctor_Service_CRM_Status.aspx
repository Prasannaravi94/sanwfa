<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Doctor_Service_CRM_Status.aspx.cs" Inherits="MasterFiles_MR_ListedDoctor_Doctor_Service_CRM_Status" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>CRM - Status</title>
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
    <script src="../../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <link href="../../../JScript/DateJs/AlertCSS.css" rel="stylesheet" type="text/css" />
    <script src="../../../JScript/DateJs/ValidationAlertJs.js" type="text/javascript"></script>
    <script src="../../../JScript/jquery-1.10.2.js" type="text/javascript"></script>
    <style type="text/css">
        .notIE {
            position: relative;
            display: inline-block;
        }

        select {
            display: inline-block;
            height: 28px;
            width: 150px;
            padding: 2px 10px 2px 2px;
            outline: none;
            color: #74646e;
            border: 1px solid #C8BFC4;
            border-radius: 4px;
            box-shadow: inset 1px 1px 2px #ddd8dc;
            background: #fff;
        }

        /* Select arrow styling */
        .notIE .fancyArrow {
            width: 23px;
            height: 28px;
            position: absolute;
            display: inline-block;
            top: 1px;
            right: 3px;
            background: url(../../Images/loading/ArrowIcon3.png) right / 90% no-repeat #fff;
            pointer-events: none;
        }
        /*target Internet Explorer 9 and Internet Explorer 10:*/
        @media screen and (min-width:0\0) {
            .notIE .fancyArrow {
                display: none;
            }
        }

        .lblText {
            display: inline-block;
            height: 19px;
            width: 100px;
            font-size: 11px;
            color: black;
            font-family: Verdana;
        }
    </style>
    <style type="text/css">
        .btn {
            background: #3498db;
            background-image: -webkit-linear-gradient(top, #3498db, #2980b9);
            background-image: -moz-linear-gradient(top, #3498db, #2980b9);
            background-image: -ms-linear-gradient(top, #3498db, #2980b9);
            background-image: -o-linear-gradient(top, #3498db, #2980b9);
            background-image: linear-gradient(to bottom, #3498db, #2980b9); /*  -webkit-border-radius: 28;
            -moz-border-radius: 28;
            border-radius: 28px;*/
            font-family: Verdana;
            color: #ffffff;
            font-size: 13px;
            padding: 3px 6px 3px 6px;
            text-decoration: none;
        }

            .btn:hover {
                background: #3cb0fd; /* background-image: -webkit-linear-gradient(top, #3cb0fd, #3498db);
            background-image: -moz-linear-gradient(top, #3cb0fd, #3498db);
            background-image: -ms-linear-gradient(top, #3cb0fd, #3498db);
            background-image: -o-linear-gradient(top, #3cb0fd, #3498db);
            background-image: linear-gradient(to bottom, #3cb0fd, #3498db);*/
                text-decoration: none;
                color: Black;
            }
    </style>

    <script src="../../../JScript/Service_CRM/Crm_Dr_JS/Doctor_Service_StatusJS.js" type="text/javascript"></script>

    <script type="text/javascript">
        var popUpObj;
        function showModalPopUp(sfcode, Sf_Name, fmon, fyr, tmon, tyr, C_Status, ModeType) {

            // alert(DrType);

            popUpObj = window.open("rptService_Doctor_Status_Detail.aspx?sfcode=" + sfcode + "&Sf_Name=" + Sf_Name + "&FMonth=" + fmon + "&FYear=" + fyr + "&TMonth=" + tmon + "&TYear=" + tyr + "&C_Status=" + C_Status + "&ModeType=" + ModeType,
                                   "ModalPopUp",
                                   "toolbar=no," +
                                   "scrollbars=yes," +
                                   "location=no," +
                                   "statusbar=no," +
                                   "menubar=no," +
                                   "addressbar=no," +
                                   "resizable=yes," +
                                   "width=800," +
                                   "height=600," +
                                   "left = 0," +
                                   "top=0"
                                   );
            popUpObj.focus();

            $(popUpObj.document.body).ready(function () {

                var ImgSrc = "https://s2.postimg.org/l99kqyrk9/loading_9_k.gif";

                //var ImgSrc = "https://s14.postimg.org/z7zlmgvn5/loading_28_ook.gif";

                // var Text = "http://s9.postimg.org/hyt713i5b/Text_Purple.gif";

                var Text = "";

                $(popUpObj.document.body).append('<div><center><img src="' + Text + '"  alt="" /></center></div><div> <img src="' + ImgSrc + '"  style=" width:150px; height:150px;position: fixed;top: 15%;left:35%;"  alt="" /></div>');

            });
        }
    </script>
    <script type="text/javascript">
        $(document).ready(function () {

            $("#btnGo").click(function () {

                var ddlFName = $("#ddlFieldForce").val();
                var FieldForce = $("#ddlFieldForce option:selected").text();
                var Year1 = $("#ddlYear").val();
                var Month1 = $("#ddlMonth").val();
                var Year2 = $("#ddlTYear").val();
                var Month2 = $("#ddlTMonth").val();
                var C_Status = 0;
                var ModeType = $("#ddlMode").val();

                if ($("#chkCRM").prop('checked')) {
                    C_Status = $("#chkCRM").val();
                }
                else {
                    C_Status = 0;
                }

                showModalPopUp(ddlFName, FieldForce, Month1, Year1, Month2, Year2, C_Status, ModeType);

            });
        });
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div id="Divid" runat="server">
            </div>

            <input id="Session_SfCode" type="hidden" value='<%= Session["sf_code"] %>' />
            <input id="Session_SfType" type="hidden" value='<%= Session["sf_type"] %>' />
            <input id="SS_DivCode" type="hidden" value='<%= Session["div_code"] %>' />

            <div>
                <%--<ucl:Menu ID="menu1" runat="server" />--%>
                <div>
                    <center>
                        <br />
                        <table border="0" cellpadding="3" cellspacing="3" align="center">
                            <tr>
                                <td align="left" class="stylespc" width="120px">
                                    <span id="lblDivCode" class="lblText" style="width: auto; height: 19px"><span
                                        style="color: Red">*</span>Division Name </span>
                                </td>
                                <td align="left">
                                    <div class="notIE">
                                        <select id="ddlDivision" style="width: auto; font-size: 11px">
                                            <option value="0">--Select--</option>
                                        </select>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td align="left" class="stylespc" width="120px">
                                    <span id="lblFieldForceName" class="lblText" style="width: auto; height: 19px"><span
                                        style="color: Red">*</span>Field Force Name </span>
                                </td>
                                <td align="left">
                                    <div class="notIE">
                                        <select id="ddlFieldForce" style="width: auto; font-size: 11px">
                                            <option value="0">--Select--</option>
                                        </select>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td align="left" class="stylespc">
                                    <span id="lblFMonth" class="lblText" style="width: 100px; height: 19px">From Month
                                    </span>
                                </td>
                                <td align="left" class="stylespc">
                                    <div class="notIE">
                                        <select id="ddlMonth" style="width: 100px; font-size: 11px">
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
                                    &nbsp; <span id="lblFYear" class="lblText" style="width: 100px; height: 19px">From Year
                                    </span>
                                    <div class="notIE">
                                        <select id="ddlYear" style="width: 100px; font-size: 11px">
                                            <option value="0">--Select--</option>
                                        </select>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td align="left" class="stylespc">
                                    <span id="lblTMonth" class="lblText" style="width: 100px; height: 19px">To Month
                                    </span>
                                </td>
                                <td align="left" class="stylespc">
                                    <select id="ddlTMonth" style="width: 100px; font-size: 11px">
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
                                    &nbsp; <span id="lblTYear" class="lblText" style="width: 100px; height: 19px">To Year
                                    </span>
                                    <div class="notIE">
                                        <select id="ddlTYear" style="width: 100px; font-size: 11px">
                                            <option value="0">--Select--</option>
                                        </select>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td align="left" class="stylespc" width="120px">
                                    <span id="lblModeType" class="lblText" style="width: auto; height: 19px"><span
                                        style="color: Red">*</span>Mode</span>
                                </td>
                                <td align="left">
                                    <div class="notIE">
                                        <select id="ddlMode" style="width: auto; font-size: 11px">
                                            <option value="1">Doctor</option>
                                            <option value="2">Chemist/Pharmacy</option>
                                        </select>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <input type="checkbox" id="chkCRM" value="1" />
                                </td>
                            </tr>
                        </table>
                        <br />
                        <div>
                            <input type="button" id="btnGo" value="Go" class="btn" style="width: 60px" />
                            &nbsp;
                <input type="button" id="btnClear" value="Clear" class="btn" style="width: 70px" />
                        </div>
                    </center>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
