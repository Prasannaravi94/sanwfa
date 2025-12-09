<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Hospital_DetailAdd.aspx.cs"
    Inherits="MasterFiles_MR_Hospital_Hospital_DetailAdd" %>

<%@ Register Src="~/UserControl/MenuUserControl_TP.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_TP_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hospital - Edit</title>
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
    <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />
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


        .space {
            padding: 3px 3px;
        }

        .sp {
            padding-left: 11px;
        }

        .style6 {
            padding: 3px 3px;
            height: 28px;
        }

        .marRight {
            margin-right: 35px;
        }

        .boxshadow {
            -moz-box-shadow: 3px 3px 5px #535353;
            -webkit-box-shadow: 3px 3px 5px #535353;
            box-shadow: 3px 3px 5px #535353;
        }

        .roundbox {
            -moz-border-radius: 6px 6px 6px 6px;
            -webkit-border-radius: 6px;
            border-radius: 6px 6px 6px 6px;
        }

        .grd {
            border: 1;
            border-color: Black;
        }

        .roundbox-top {
            -moz-border-radius: 6px 6px 0 0;
            -webkit-border-radius: 6px 6px 0 0;
            border-radius: 6px 6px 0 0;
        }

        .roundbox-bottom {
            -moz-border-radius: 0 0 6px 6px;
            -webkit-border-radius: 0 0 6px 6px;
            border-radius: 0 0 6px 6px;
        }

        .gridheader, .gridheaderbig, .gridheaderleft, .gridheaderright {
            padding: 6px 6px 6px 6px;
            background: #003399 url(images/vertgradient.png) repeat-x;
            text-align: center;
            font-weight: bold;
            text-decoration: none;
            color: khaki;
        }

        .gridheaderleft {
            text-align: left;
        }

        .gridheaderright {
            text-align: right;
        }

        .gridheaderbig {
            font-size: 135%;
        }

        .closeLoginPanel {
            font-family: Verdana, Helvetica, Arial, sans-serif;
            height: 14px;
            font-size: 11px;
            font-weight: bold;
            position: absolute;
            top: -2px;
            right: 1px;
        }

            .closeLoginPanel a {
                background-color: Yellow;
                cursor: pointer;
                color: Black;
                text-align: center;
                text-decoration: none;
                padding: 3px;
            }

        .blink_me {
            -webkit-animation-name: blinker;
            -webkit-animation-duration: 1s;
            -webkit-animation-timing-function: linear;
            -webkit-animation-iteration-count: infinite;
            -moz-animation-name: blinker;
            -moz-animation-duration: 1s;
            -moz-animation-timing-function: linear;
            -moz-animation-iteration-count: infinite;
            animation-name: blinker;
            animation-duration: 1s;
            animation-timing-function: linear;
            animation-iteration-count: infinite;
        }

        @-moz-keyframes blinker {
            0% {
                opacity: 1.0;
            }

            50% {
                opacity: 0.0;
            }

            100% {
                opacity: 1.0;
            }
        }

        @-webkit-keyframes blinker {
            0% {
                opacity: 1.0;
            }

            50% {
                opacity: 0.0;
            }

            100% {
                opacity: 1.0;
            }
        }

        @keyframes blinker {
            0% {
                opacity: 1.0;
            }

            50% {
                opacity: 0.0;
            }

            100% {
                opacity: 1.0;
            }
        }
    </style>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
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
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            $('input:text:first').focus();
            $('input:text').bind("keydown", function (e) {
                var n = $("input:text").length;
                if (e.which == 13) { //Enter key
                    e.preventDefault(); //to skip default behavior of the enter key
                    var curIndex = $('input:text').index(this);

                    if ($('input:text')[curIndex].attributes['onfocus'].value != "this.style.backgroundColor='LavenderBlush'" && ($('input:text')[curIndex].value == '')) {
                        $('input:text')[curIndex].focus();
                    }
                    else {
                        var nextIndex = $('input:text').index(this) + 1;

                        if (nextIndex < n) {
                            e.preventDefault();
                            $('input:text')[nextIndex].focus();
                        }
                        else {
                            $('input:text')[nextIndex - 1].blur();
                            $('#btnSave').focus();
                        }
                    }
                }
            });
            $("input:text").on("keypress", function (e) {
                if (e.which === 32 && !this.value.length)
                    e.preventDefault();
            });
            $('#btnSave').click(function () {
                if ($("#txtName").val() == "") { alert("Enter Doctor Name."); $('#txtName').focus(); return false; }

                <%-- var spec = $('#<%=ddlSpec.ClientID%> :selected').text();
                if (spec == "---Select---") { alert("Select Speciality."); $('#ddlSpec').focus(); return false; }
                var cat = $('#<%=ddlCatg.ClientID%> :selected').text();
                if (cat == "---Select---") { alert("Select Category."); $('#ddlCatg').focus(); return false; }--%>

                 
                var area = $('#<%=ddlTerritory.ClientID%> :selected').text();
                if (area == "---Select---") { alert("Select Area Cluster Name."); $('#ddlTerritory').focus(); return false; }
                <%--var clas = $('#<%=ddlClass.ClientID%> :selected').text();
                if (clas == "---Select---") { alert("Select Class."); $('#ddlClass').focus(); return false; }
                if ($("#txtAddress1").val() == "") { alert("Enter Line-1."); $('#txtAddress1').focus(); return false; }
                if ($("#txtCity").val() == "") { alert("Enter City."); $('#txtCity').focus(); return false; }
                if ($("#txtPin").val() == "") { alert("Enter Pincode."); $('#txtPin').focus(); return false; } --%>

                <%--var st = $('#<%=ddlState.ClientID%> :selected').text();
                if (st == "---Select---") { alert("Select State."); $('#ddlState').focus(); return false; }--%>
            });
        });
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div id="Divid" runat="server">
            </div>
            <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
            </asp:ToolkitScriptManager>
            <%--<ucl:Menu ID="menu1" runat="server" />--%>
            <asp:Panel ID="pnlsf" runat="server" HorizontalAlign="Right" CssClass="marRight">
                <asp:Label ID="lblTerrritory" runat="server" Visible="true" Font-Names="Tahoma"></asp:Label>
            </asp:Panel>
            <table id="Table1" runat="server" width="90%">
                <tr>
                    <td align="right" width="30%">
                        <%--   <asp:Label ID="lblTerrritory" runat="server" SkinID="lblMand" Font-Size="12px" Font-Names="Verdana"
                        Visible="true"></asp:Label>--%>
                    </td>
                </tr>
                <tr>
                    <td align="right" colspan="2">
                        <asp:Button ID="btnBack" CssClass="BUTTON" Text="Back" runat="server" OnClick="btnBack_Click" />
                    </td>
                </tr>
            </table>
            <br />
            <center>
                <span class="blink_me">
                    <asp:Label ID="lblFN" runat="server" Font-Bold="true" Font-Size="14px" ForeColor="Red">While typing, Kindly avoid Special Character like " ' " \ < > "</asp:Label></span>
            </center>
            <br />
            <center>
                <table width="69%">
                    <tr>
                        <td colspan="4" align="left" style="border: 1px solid; background-color: #7AA3CC;">
                            <asp:Label ID="lblHead" runat="server" Text="  Hospital Details Add" Font-Size="14px"
                                Font-Names="Verdana" ForeColor="White"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>&nbsp;
                        </td>
                        <td>&nbsp;
                        </td>
                    </tr>
                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblName" SkinID="lblMand" runat="server"><span style="Color:Red"></span>Hospital Name : </asp:Label>

                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtName" runat="server" Width="280px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                                onkeypress="AlphaNumeric_NoSpecialChars(event)" onblur="this.style.backgroundColor='White'" Enabled="false">
                            </asp:TextBox>
                        </td>


                        <td class="space" align="left">
                            <asp:Label ID="lbluniqueid" SkinID="lblMand" runat="server"><span style="Color:Red"></span>Unique Id : </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lbluniqueidvalue" SkinID="lblMand" runat="server" Style="FONT-SIZE: 11pt;"><span style="Color:Red"></span> </asp:Label>                         
                        </td>
                    </tr>


                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblAddress" runat="server" SkinID="lblMand"><span style="Color:Red"></span>Address</asp:Label>
                        </td>
                        <td class="space" align="left">

                            <asp:TextBox ID="txtAddress" runat="server"  Width="280px" Height="60px" TextMode="MultiLine" MaxLength="30" ></asp:TextBox>

                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lbllCity" runat="server" SkinID="lblMand" Text="City "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtCity" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                                onblur="this.style.backgroundColor='White'" MaxLength="100" Width="211px"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblpincode" runat="server" SkinID="lblMand"><span style="Color:Red"></span>PinCode </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtPin" runat="server" SkinID="MandTxtBox" MaxLength="10" onfocus="this.style.backgroundColor='LavenderBlush'"
                                onblur="this.style.backgroundColor='White'" Width="211px" onkeypress="CheckNumeric(event);"></asp:TextBox>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lblTerritory" SkinID="lblMand" runat="server"><span style="Color:Red"></span>Territory </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlTerritory" runat="server" SkinID="ddlRequired" Width="218px">
                            </asp:DropDownList>
                            <asp:UpdatePanel ID="updatepanel1" runat="server">
                                <ContentTemplate>
                                    <asp:TextBox ID="txtTerritory" runat="server" SkinID="TxtBxAllowSymb" Width="200px"></asp:TextBox>
                                    <asp:HiddenField ID="hdnTerritoryId" runat="server"></asp:HiddenField>
                                    <asp:PopupControlExtender ID="txtTerritory_PopupControlExtender" runat="server" Enabled="True"
                                        ExtenderControlID="" TargetControlID="txtTerritory" PopupControlID="Panel2" OffsetY="22">
                                    </asp:PopupControlExtender>
                                    <asp:Panel ID="Panel2" runat="server" Height="116px" Width="200px" BorderStyle="Solid"
                                        BorderWidth="2px" Direction="LeftToRight" ScrollBars="Auto" BackColor="#CCCCCC"
                                        Style="display: none">
                                        <div style="height: 17px; position: relative; background-color: #4682B4; text-transform: capitalize; width: 100%; float: left"
                                            align="right">
                                            <div class="closeLoginPanel">
                                                <a onclick="Sys.Extended.UI.PopupControlBehavior.__VisiblePopup.hidePopup();return false;"
                                                    title="Close">X</a>
                                            </div>
                                        </div>
                                        <asp:CheckBoxList ID="ChkTerritory" runat="server" Width="180px" DataTextField="Territory_Name"
                                            DataValueField="Territory_Code" AutoPostBack="True" OnSelectedIndexChanged="ChkTerritory_SelectedIndexChanged"
                                            onclick="checkAll(this);">
                                        </asp:CheckBoxList>
                                    </asp:Panel>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </td>
                    </tr>


                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblContactpersn" SkinID="lblMand" runat="server" Text="Contact Person "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtContactPers" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                                onblur="this.style.backgroundColor='White'" MaxLength="100" Width="211px"></asp:TextBox>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lblMbl" SkinID="lblMand" runat="server"><span style="Color:Red"></span>Mobile No </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtMobile" runat="server" SkinID="MandTxtBox"  onfocus="this.style.backgroundColor='LavenderBlush'"
                                onblur="this.style.backgroundColor='White'" Width="211px"></asp:TextBox>
                        </td>
                    </tr>



                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblphnNo" SkinID="lblMand" runat="server" Text="Phone No "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtPhoneNo" runat="server" SkinID="MandTxtBox"  onfocus="this.style.backgroundColor='LavenderBlush'"
                                onblur="this.style.backgroundColor='White'" Width="211px"></asp:TextBox>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lblEmail" SkinID="lblMand" runat="server" Text="Email id "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtEMail" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                                onblur="this.style.backgroundColor='White'" Width="211px"></asp:TextBox>
                        </td>
                    </tr>

                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblleadid" SkinID="lblMand" runat="server" Text="Lead ID "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtLeadId" runat="server" SkinID="MandTxtBox"  onfocus="this.style.backgroundColor='LavenderBlush'"
                                onblur="this.style.backgroundColor='White'" Width="280px"></asp:TextBox>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="Label2" SkinID="lblMand" runat="server"><span style="Color:Red"></span>Google Hospital </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtGoglHos" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                                onblur="this.style.backgroundColor='White'" MaxLength="100" Width="300px"></asp:TextBox>
                        </td>
                    </tr>

                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblGps" SkinID="lblMand" runat="server" Text="GPS Address "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtGPSAddrs" runat="server"  Width="280px" Height="60px" TextMode="MultiLine" MaxLength="30" ></asp:TextBox>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="Label3" SkinID="lblMand" runat="server"><span style="Color:Red"></span>Lat & Long </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtLat" runat="server" SkinID="MandTxtBox" onkeypress="CheckNumeric(event);" onfocus="this.style.backgroundColor='LavenderBlush'"
                                onblur="this.style.backgroundColor='White'" Width="148px"></asp:TextBox> 
                             
                            <asp:TextBox ID="txtLong" runat="server" SkinID="MandTxtBox" onkeypress="CheckNumeric(event);" onfocus="this.style.backgroundColor='LavenderBlush'"
                                onblur="this.style.backgroundColor='White'" Width="148px"></asp:TextBox>
                        </td>
                    </tr>

                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblclas" SkinID="lblMand" runat="server" Text="Hospital Class "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlClass" runat="server" SkinID="ddlRequired" Width="218px">
                            </asp:DropDownList>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lblseg" SkinID="lblMand" runat="server"><span style="Color:Red"></span>Hospital Segment </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlSegment" runat="server" SkinID="ddlRequired" Width="218px">
                            </asp:DropDownList>
                        </td>
                    </tr>

                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="Label1" SkinID="lblMand" runat="server" Text="Total Bed "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtTotbed" runat="server" SkinID="MandTxtBox" MaxLength="4" onkeypress="CheckNumeric(event);" onfocus="this.style.backgroundColor='LavenderBlush'"
                                onblur="this.style.backgroundColor='White'" Width="90px"></asp:TextBox>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lblsergry" SkinID="lblMand" runat="server"><span style="Color:Red"></span>Total Surgeries </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtTotsergery" runat="server" SkinID="MandTxtBox" MaxLength="4" onkeypress="CheckNumeric(event);" onfocus="this.style.backgroundColor='LavenderBlush'"
                                onblur="this.style.backgroundColor='White'" Width="90px"></asp:TextBox>
                        </td>
                    </tr>


                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="Label4" SkinID="lblMand" runat="server" Text="Surgery Package "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:RadioButtonList ID="rdoSurpack" Font-Names="Verdana" Font-Size="11px" runat="server"
                            RepeatDirection="Horizontal" RepeatLayout="Flow">
                            <asp:ListItem Value="Y" Text="&nbsp; Yes  &nbsp; &nbsp; &nbsp;"></asp:ListItem>
                            <asp:ListItem Value="N" Text="&nbsp; No"></asp:ListItem>
                        </asp:RadioButtonList>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="Label5" SkinID="lblMand" runat="server"><span style="Color:Red"></span>NABH Certified </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:RadioButtonList ID="rdoNABH" Font-Names="Verdana" Font-Size="11px" runat="server"
                            RepeatDirection="Horizontal" RepeatLayout="Flow">
                             <asp:ListItem Value="Y" Text="&nbsp; Yes  &nbsp; &nbsp; &nbsp;"></asp:ListItem>
                            <asp:ListItem Value="N" Text="&nbsp; No"></asp:ListItem>
                        </asp:RadioButtonList>
                        </td>
                    </tr>

                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="Label6" SkinID="lblMand" runat="server" Text="Using ERP "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:RadioButtonList ID="rdoERP" Font-Names="Verdana" Font-Size="11px" runat="server"
                            RepeatDirection="Horizontal" RepeatLayout="Flow">
                            <asp:ListItem Value="Y" Text="&nbsp; Yes  &nbsp; &nbsp; &nbsp;" ></asp:ListItem>
                            <asp:ListItem Value="N" Text="&nbsp; No"></asp:ListItem>
                        </asp:RadioButtonList>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="Label7" SkinID="lblMand" runat="server"><span style="Color:Red"></span>Insurance linked </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:RadioButtonList ID="rdoInsurance" Font-Names="Verdana" Font-Size="11px" runat="server"
                            RepeatDirection="Horizontal" RepeatLayout="Flow">
                             <asp:ListItem Value="Y" Text="&nbsp; Yes  &nbsp; &nbsp; &nbsp;"></asp:ListItem>
                            <asp:ListItem Value="N" Text="&nbsp; No"></asp:ListItem>
                        </asp:RadioButtonList>
                        </td>
                    </tr>

                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="Label8" SkinID="lblMand" runat="server" Text="Minimul Invasive <br/>Surgery Done "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:RadioButtonList ID="rdoInvasive" Font-Names="Verdana" Font-Size="11px" runat="server"
                            RepeatDirection="Horizontal" RepeatLayout="Flow">
                            <asp:ListItem Value="Y" Text="&nbsp; Yes  &nbsp; &nbsp; &nbsp;" Selected="True"></asp:ListItem>
                            <asp:ListItem Value="N" Text="&nbsp; No"></asp:ListItem>
                        </asp:RadioButtonList>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="Label9" SkinID="lblMand" runat="server"><span style="Color:Red"></span>Hospital Speciality </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <%--<asp:DropDownList ID="ddlHosSpec" runat="server" SkinID="ddlRequired" Width="218px">
                            </asp:DropDownList>--%>
                            <asp:ListBox ID="lstHosSpec" runat="server" SelectionMode="Multiple" CssClass="ddl" Width="250px"></asp:ListBox>
                        </td>
                    </tr>


                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="Label10" SkinID="lblMand" runat="server" Text="Hospital Surgeries "></asp:Label>
                        </td>
                        <td class="space" align="left">
                              <%--<asp:DropDownList ID="ddlSugery" runat="server" SkinID="ddlRequired" Width="218px">
                            </asp:DropDownList>--%>
                            <asp:ListBox ID="lstSurgery" runat="server" SelectionMode="Multiple" CssClass="ddl" Width="250px"></asp:ListBox>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="Label11" SkinID="lblMand" runat="server" Text="Stockiest "></asp:Label>                             
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlStockiest" runat="server" SkinID="ddlRequired" Width="218px">
                            </asp:DropDownList>                            
                        </td>
                    </tr>
                     <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblhostype"  SkinID="lblMand" runat="server" Text="Hospital Type"></asp:Label>
                        </td>
                        <td class="space" align="left">
                             <asp:DropDownList ID="ddlHostyp"  runat="server" SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Local Purchase (LP)"></asp:ListItem>
                            <asp:ListItem Value="2" Text="Rate Contract (RC)"></asp:ListItem>  
                            <asp:ListItem Value="3" Text="RC & LP"></asp:ListItem>  
                            <asp:ListItem Value="4" Text="Tender"></asp:ListItem>  

                        </asp:DropDownList>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lblhoscateg"  SkinID="lblMand" runat="server" Text="Hospital Category"></asp:Label>                             
                        </td>
                        <td class="space" align="left">
                             <asp:DropDownList ID="ddlhoscateg"  runat="server" SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Corporate Hospital"></asp:ListItem>
                            <asp:ListItem Value="2" Text="Govt. Inst."></asp:ListItem>  
                            <asp:ListItem Value="3" Text="Large Private Hospital"></asp:ListItem>  
                            <asp:ListItem Value="4" Text="Nursing Home"></asp:ListItem>  

                        </asp:DropDownList>                          
                        </td>
                    </tr>
                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblEMHDpotential" SkinID="lblMand" runat="server" Text="EHMD POTENTIAL (in rupee)"></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtEMHDpotential" runat="server" SkinID="MandTxtBox" MaxLength="10" onkeypress="CheckNumeric(event);" onfocus="this.style.backgroundColor='LavenderBlush'"
                                onblur="this.style.backgroundColor='White'" Width="90px"></asp:TextBox>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lblNICUBeds" SkinID="lblMand" runat="server" Text="No of NICU BEDs"></asp:Label>                             
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtNICUBeds" runat="server" SkinID="MandTxtBox" MaxLength="10" onkeypress="CheckNumeric(event);" onfocus="this.style.backgroundColor='LavenderBlush'"
                                onblur="this.style.backgroundColor='White'" Width="90px"></asp:TextBox>                       
                        </td>
                    </tr>
                    <tr>
                        <td>&nbsp;
                        </td>
                        <td>&nbsp;
                        </td>
                    </tr>
                    
                    
                </table>
                <br />
                <table>
                    <tr>
                        <td>
                            <asp:Button ID="btnSave" runat="server" Width="60px" Height="25px" Text="Update" OnClick="btnSave_Click"
                                CssClass="BUTTON" />&nbsp;&nbsp;
                        <asp:Button ID="btnClear" runat="server" Width="60px" Height="25px" Text="Clear"
                            OnClick="btnClear_Click" CssClass="BUTTON" Visible="false" />
                        </td>
                    </tr>
                </table>
                <br />

            </center>
            <div class="loading" align="center">
                Loading. Please wait.<br />
                <br />
                <img src="../../../Images/loader.gif" alt="" />
            </div>
        </div>

        
          <link type="text/css" href="../../../css/multiple-select.css" rel="Stylesheet" />

        <script type="text/javascript" src="../../../JsFiles/multiple-select_2.js"></script>
        <script type="text/javascript">


            $('[id*=lstSurgery]').multipleSelect(
                {
                    enableFiltering: true,
                    maxHeight: 250,
                    enableCaseInsensitiveFiltering: true,
                    includeSelectAllOption: true,
                    buttonWidth: '150px'
                });


            $('[id*=lstHosSpec]').multipleSelect(
                {
                    enableFiltering: true,
                    maxHeight: 250,
                    enableCaseInsensitiveFiltering: true,
                    includeSelectAllOption: true,
                    buttonWidth: '150px'
                });

        </script>

    </form>
</body>
</html>
