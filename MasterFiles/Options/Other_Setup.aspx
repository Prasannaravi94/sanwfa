<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Other_Setup.aspx.cs" Inherits="MasterFiles_Options_Other_Setup" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Other Setup</title>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
    <link href="../../JScript/Bootstrap/dist/css/bootstrap.css" />
    <script src="http://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.7.js" type="text/javascript"></script>
    <script src="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/jquery-ui.js" type="text/javascript"></script>
    <link href="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/themes/humanity/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <link href="../../JScript/DateJs/AlertCSS.css" rel="stylesheet" type="text/css" />
    <script src="../../JScript/DateJs/ValidationAlertJs.js" type="text/javascript"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <style type="text/css">
        .spc {
            padding-left: 5%;
        }

        .spc1 {
            padding-left: 10%;
        }

        .box {
            background: #FFFFFF;
            border: 4px solid #7E8D29;
            border-radius: 8px;
        }

        .box1 {
            background: #FFFFFF;
            border: 2px solid #5f9ea0;
            border-radius: 8px;
        }

        .tableHead {
            background: #FFFFFF;
            color: black;
            border-style: solid;
            border-width: 1px;
            border-color: #a2cd5a;
        }

        .break {
            height: 4px;
        }
    </style>
    <script type="text/javascript" language="javascript">
        $(document).ready(function () {
            $('#btnSubmit').click(function () {
                if ($('#rdotarfix :radio:checked').length > 0) {
                    return true;
                }
                else {
                    createCustomAlert('Select Target Fixation Based On')
                    return false;
                }
            })
        })

    </script>
    <script type="text/javascript" language="javascript">
        $(document).ready(function () {
            $('#btnSubmit').click(function () {
                if ($('#rdotarcalen :radio:checked').length > 0) {
                    return true;
                }
                else {
                    createCustomAlert('Select Target Calender Based On')
                    return false;
                }
            })
        })

    </script>
    <script type="text/javascript" language="javascript">
        $(document).ready(function () {
            $('#btnSubmit').click(function () {
                if ($('#rdodrbus :radio:checked').length > 0) {
                    return true;
                }
                else {
                    createCustomAlert('Select Dr Business Entry Calculation Based On')
                    return false;
                }
            })
        })

    </script>
    <script type="text/javascript" language="javascript">
        $(document).ready(function () {
            $('#btnSubmit').click(function () {
                if ($("#ddlresig").val() == 0) {
                    return true;
                }
                else {
                    if ($("#txtresig").val().length > 0) {
                    }
                    else {
                        alert('Enter Caption')
                        $('#txtresig').focus();
                        return false;
                    }
                }
            })
        });

    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <ucl:Menu ID="menu1" runat="server" />
            <br />
            <table border="1" width="70%" align="center" style="margin-left: 16%" class="box">
                <span runat="server" id="levelset" style="border-style:none; font-family:Verdana; font-size:14px; border-color:#E0E0E0; color :#8A2EE6"><asp:LinkButton ID="lnk" runat="server"  ForeColor="#e0f3ff" Text="*" onclick="lnk_Click" Font-Underline="false"></asp:LinkButton></span>
                <tr>
                    <td width="48%" class="tableHead">
                        <table border="1" width="100%">
                            <tr>
                                <td>
                                    <div id="titleTarget" runat="server" align="left" style="font-weight: bold; color: #6C3483; font-size: 18px; text-decoration: underline; font-family: calibri;">
                                        TARGET FIXATION
                                    </div>
                                    <br />
                                    <div id="targetfix" runat="server" align="left" style="font-weight: bold; color: #895310; font-size: 16px; text-decoration: underline; font-family: calibri;">
                                        Target Fixation Based On
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td align="left">
                                    <asp:RadioButtonList ID="rdotarfix" runat="server" RepeatDirection="Vertical">
                                        <asp:ListItem Value="1">Financial Year</asp:ListItem>
                                        <asp:ListItem Value="2">FY - Half Yearly</asp:ListItem>
                                        <asp:ListItem Value="3">FY - Quarterly</asp:ListItem>
                                        <asp:ListItem Value="4">Calender Year</asp:ListItem>
                                        <asp:ListItem Value="5">CY - Half Yearly</asp:ListItem>
                                        <asp:ListItem Value="6">CY - Quarterly</asp:ListItem>
                                        <asp:ListItem Value="7">Monthly</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td>
                                    <div id="targetcalen" runat="server" align="left" style="font-weight: bold; color: #895310; font-family: calibri; font-size: 16px; text-decoration: underline;">
                                        Target Calender Based On
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td align="left">
                                    <asp:RadioButtonList ID="rdotarcalen" runat="server" RepeatDirection="Vertical" align="left">
                                        <asp:ListItem Value="1">MRP Price</asp:ListItem>
                                        <asp:ListItem Value="2">Target Price</asp:ListItem>
                                        <asp:ListItem Value="3">Retailor Price</asp:ListItem>
                                        <asp:ListItem Value="4">NSR Price</asp:ListItem>
                                        <asp:ListItem Value="5">Distributor Price</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td>
                                    <div id="titlessnentry" runat="server" align="left" style="font-weight: bold; font-size: 18px; font-family: calibri; color: #6C3483; text-decoration: underline;">
                                        SS ENTRY SETUP
                                    </div>
                                    <br />
                                    <div id="lblssentry" runat="server" align="left" style="font-weight: bold; font-size: 16px; font-family: calibri; color: #895310; text-decoration: underline;">
                                        SS Entry Mandatory
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lbldaterange" runat="server" Text="Date Range"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:Label ID="lblfrom" runat="server" Text="From" Font-Bold="true"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:DropDownList ID="ddlStart_date" SkinID="ddlRequired" runat="server">
                                    <asp:ListItem Value="0">---Select---</asp:ListItem>
                                    <asp:ListItem Value="1">1</asp:ListItem>
                                    <asp:ListItem Value="2">2</asp:ListItem>
                                    <asp:ListItem Value="3">3</asp:ListItem>
                                    <asp:ListItem Value="4">4</asp:ListItem>
                                    <asp:ListItem Value="5">5</asp:ListItem>
                                    <asp:ListItem Value="6">6</asp:ListItem>
                                    <asp:ListItem Value="7">7</asp:ListItem>
                                    <asp:ListItem Value="8">8</asp:ListItem>
                                    <asp:ListItem Value="9">9</asp:ListItem>
                                    <asp:ListItem Value="10">10</asp:ListItem>
                                    <asp:ListItem Value="11">11</asp:ListItem>
                                    <asp:ListItem Value="12">12</asp:ListItem>
                                    <asp:ListItem Value="13">13</asp:ListItem>
                                    <asp:ListItem Value="14">14</asp:ListItem>
                                    <asp:ListItem Value="15">15</asp:ListItem>
                                </asp:DropDownList>
                                    &nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:Label ID="lblto" runat="server" Text="To" Font-Bold="true"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:DropDownList ID="ddlEnd_date" SkinID="ddlRequired" runat="server">
                                    <asp:ListItem Value="0">---Select---</asp:ListItem>
                                    <asp:ListItem Value="1">1</asp:ListItem>
                                    <asp:ListItem Value="2">2</asp:ListItem>
                                    <asp:ListItem Value="3">3</asp:ListItem>
                                    <asp:ListItem Value="4">4</asp:ListItem>
                                    <asp:ListItem Value="5">5</asp:ListItem>
                                    <asp:ListItem Value="6">6</asp:ListItem>
                                    <asp:ListItem Value="7">7</asp:ListItem>
                                    <asp:ListItem Value="8">8</asp:ListItem>
                                    <asp:ListItem Value="9">9</asp:ListItem>
                                    <asp:ListItem Value="10">10</asp:ListItem>
                                    <asp:ListItem Value="11">11</asp:ListItem>
                                    <asp:ListItem Value="12">12</asp:ListItem>
                                    <asp:ListItem Value="13">13</asp:ListItem>
                                    <asp:ListItem Value="14">14</asp:ListItem>
                                    <asp:ListItem Value="15">15</asp:ListItem>
                                </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td>
                                    <div id="Div22" runat="server" align="left" style="font-weight: bold; font-size: 16px; font-family: calibri; color: #895310; text-decoration: underline;">
                                        Secondary Sale Entry statement Attachment
                                    </div>

                                    <asp:RadioButtonList ID="rdoSSStateAttach" runat="server" RepeatDirection="Vertical" align="left">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>

                                </td>
                            </tr>
                           
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td>
                                    <div id="Div2" runat="server" style="font-weight: bold; color: #6C3483; font-size: 18px; text-decoration: underline; font-family: calibri;">
                                        HOSPITAL BUSINESS ENTRY
                                    </div>
                                    <br />
                                    <div id="Div3" runat="server" style="font-weight: bold; color: #895310; font-size: 16px; font-family: calibri; text-decoration: underline;">
                                        Calculation Based On
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td align="left">
                                    <asp:RadioButtonList ID="rdoHosbus" runat="server" RepeatDirection="Vertical" align="left">
                                        <asp:ListItem Value="M">MRP Price</asp:ListItem>
                                        <asp:ListItem Value="T">Target Price</asp:ListItem>
                                        <asp:ListItem Value="R">Retailor Price</asp:ListItem>
                                        <asp:ListItem Value="N">Rate - Enterable</asp:ListItem>
                                        <asp:ListItem Value="D">Distributor Price</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td align="left">
                                    <table id="tbl1" runat="server">
                                        <tr>

                                            <td>
                                                <div id="Div8" runat="server" style="font-weight: bold; color: #6C3483; font-size: 18px; text-decoration: underline; font-family: calibri;">
                                                    <asp:Label ID="lblchmst" runat="server" Text="CHEMIST BUSINESS ENTRY"></asp:Label>
                                                </div>
                                                <br />
                                                <div id="Div9" runat="server" style="font-weight: bold; color: #895310; font-size: 16px; font-family: calibri; text-decoration: underline;">
                                                    Calculation Based On
                                                </div>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="break"></td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:RadioButtonList ID="rdo_ListDRbus" runat="server" RepeatDirection="Vertical" align="left">
                                                    <asp:ListItem Value="M">MRP Price</asp:ListItem>
                                                    <asp:ListItem Value="T">Target Price</asp:ListItem>
                                                    <asp:ListItem Value="R">Retailor Price</asp:ListItem>
                                                    <asp:ListItem Value="N">NSR Price</asp:ListItem>
                                                    <asp:ListItem Value="D">Distributor Price</asp:ListItem>
                                                </asp:RadioButtonList>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>

                            <tr>
                                <td class="break"></td>
                            </tr>

                            <tr>
                                <td>
                                    <div id="Div11" runat="server" style="font-weight: bold; color: #6C3483; font-size: 18px; text-decoration: underline; font-family: calibri;">
                                        LEAVE ENTITLEMENT
                                    </div>
                                    <br />
                                </td>

                            </tr>
                            <tr>
                                <td>
                                    <div id="Div12" runat="server" align="left">
                                        Leave Entitlement for MR / Manager Needed
                                    </div>

                                    <asp:RadioButtonList ID="rdoentitlemr" runat="server" RepeatDirection="Vertical" align="left">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>

                                    </asp:RadioButtonList>

                                </td>

                            </tr>
                           <%-- <tr>
                                <td>
                                    <div id="Div13" runat="server" align="left">
                                        Leave Entitlement for Manager Needed
                                    </div>

                                    <asp:RadioButtonList ID="rdoentitlemgr" runat="server" RepeatDirection="Vertical" align="left">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>

                                    </asp:RadioButtonList>

                                </td>

                            </tr>--%>
                            <tr>
                                <td class="break"></td>
                            </tr>

                            <tr>
                                <td>
                                    <div id="Div17" runat="server" style="font-weight: bold; color: #6C3483; font-size: 18px; text-decoration: underline; font-family: calibri;">
                                        DIVISION SELECTION
                                    </div>
                                    <br />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblchmname" Text="Chemist Name" runat="server"></asp:Label>:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:TextBox ID="txtchmnme" Text="" runat="server"></asp:TextBox>

                                </td>

                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblchmshrtname" Text="Chemist Short Name" runat="server"></asp:Label>:
                    <asp:TextBox ID="txtchmshrtnme" Text="" runat="server"></asp:TextBox>

                                </td>

                            </tr>

                            <tr>

                                <td align="left">
                                    <div id="Divchmt" runat="server" align="left">
                                        Chemist Option Needed
                                    </div>
                                    <asp:RadioButtonList ID="rdochmst" runat="server" RepeatDirection="Vertical" align="left">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>

                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblstknme" Text="Stokiest Name" runat="server"></asp:Label>:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:TextBox ID="txtstknme" Text="" runat="server"></asp:TextBox>

                                </td>

                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblstkshrtnme" Text="Stokiest Short Name" runat="server"></asp:Label>:
                    <asp:TextBox ID="txtstkshrtname" Text="" runat="server"></asp:TextBox>
                                </td>
                            </tr>

                            <tr>

                                <td align="left">
                                    <div id="Divstknme" runat="server" align="left">
                                        Stokiest Option Needed
                                    </div>
                                    <asp:RadioButtonList ID="rdostkname" runat="server" RepeatDirection="Vertical" align="left">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>

                            </tr>

                            <tr>

                                <td align="left">
                                    <div id="Div24" runat="server" align="left">
                                        STP Needed
                                    </div>
                                    <asp:RadioButtonList ID="STPNeed" runat="server" RepeatDirection="Vertical" align="left">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>

                            </tr>




                        </table>
                    </td>
                    <td class="tableHead">
                        <table border="1" width="100%">
                            <tr>
                                <td>
                                    <div id="drbusentry" runat="server" style="font-weight: bold; color: #6C3483; font-size: 18px; text-decoration: underline; font-family: calibri;">
                                        DOCTOR BUSINESS ENTRY
                                    </div>
                                    <br />
                                    <div id="lbldrcal" runat="server" style="font-weight: bold; color: #895310; font-size: 16px; font-family: calibri; text-decoration: underline;">
                                        Calculation Based On
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td align="left">
                                    <asp:RadioButtonList ID="rdodrbus" runat="server" RepeatDirection="Vertical" align="left">
                                        <asp:ListItem Value="M">MRP Price</asp:ListItem>
                                        <asp:ListItem Value="T">Target Price</asp:ListItem>
                                        <asp:ListItem Value="R">Retailor Price</asp:ListItem>
                                        <asp:ListItem Value="N">NSR Price</asp:ListItem>
                                        <asp:ListItem Value="D">Distributor Price</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td>
                                    <div id="drCRMService" runat="server" align="left" style="font-weight: bold; font-size: 18px; font-family: calibri; color: #6C3483; text-decoration: underline;">
                                        CRM
                                    </div>
                                    <br />
                                    <div id="lblDrCRMService" runat="server" align="left" style="font-weight: bold; font-size: 16px; font-family: calibri; color: #895310; text-decoration: underline;">
                                        Who will raise the CRM
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td align="left">
                                    <asp:RadioButtonList ID="rbtCRMMgr" runat="server" RepeatDirection="Vertical" align="left">
                                        <asp:ListItem Value="N">Base Level</asp:ListItem>
                                        <asp:ListItem Value="M">Manager</asp:ListItem>
                                        <asp:ListItem Value="Y">Base Level/Manager</asp:ListItem>
                                        <asp:ListItem Value="A">Admin</asp:ListItem>
                                        <%-- <asp:ListItem Value="AB">Admin/Business Entry</asp:ListItem>--%>
                                    </asp:RadioButtonList>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td>
                                    <div id="lblDrCRMAprl" runat="server" align="left" style="font-weight: bold; font-size: 16px; font-family: calibri; color: #895310; text-decoration: underline;">
                                        Approval for CRM
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td align="left">
                                    <asp:RadioButtonList ID="rbtCRMAprl" runat="server" RepeatDirection="Vertical" align="left">
                                        <asp:ListItem Value="LM">Line Manager Only</asp:ListItem>
                                        <asp:ListItem Value="All">All Manager</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td>
                                    <div id="titleleave" runat="server" style="font-weight: bold; font-size: 18px; color: #6C3483; text-decoration: underline; font-family: calibri;">
                                        LEAVE SETUP
                                    </div>
                                    <br />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <div id="lblleave" runat="server">
                                        No.of Days <span style="font-weight: bold; color: #895310">Leave Allowed </span>
                                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:TextBox
                                            ID="txtleave" runat="server" Width="25%" MaxLength="3" onkeypress="CheckNumeric(event);"
                                            SkinID="MandTxtBox"></asp:TextBox>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td>
                                    <div id="lbldelay" runat="server">
                                        <span style="font-weight: bold; color: Red;">Delayed </span>Status Caption show
                                    in the DCR view as
                                    <asp:TextBox ID="txtdelay" runat="server" Width="25%" SkinID="MandTxtBox"></asp:TextBox>
                                        <asp:TextBox ID="txtshortname" runat="server" Width="6%" MaxLength="3" SkinID="MandTxtBox"></asp:TextBox>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td>
                                    <div id="Div1" runat="server">
                                        Whenever the Fieldforce is <span style="color: Red; font-weight: bold;">Resigned
                                        </span>,Additionaly include the Caption in the <span style="color: Red; font-weight: bold;">Fieldforce Name </span>:
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:DropDownList ID="ddlresig" runat="server" SkinID="ddlRequired">
                                        <asp:ListItem Value="0">--Select--</asp:ListItem>
                                        <asp:ListItem Value="1">Front Side of the Name</asp:ListItem>
                                        <asp:ListItem Value="2">Back Side of the Name</asp:ListItem>
                                    </asp:DropDownList>
                                    &nbsp;&nbsp;
                                <asp:TextBox ID="txtresig" MaxLength="12" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#f9dbf9'"
                                    runat="server">                          
                                </asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                </tr>
                <tr>
                    <td class="break"></td>
                </tr>
                <tr>
                    <td>
                        <div id="Div4" runat="server" align="left" style="font-weight: bold; font-size: 16px; font-family: calibri; color: #895310; text-decoration: underline;">
                            Line Manager Locking System Needed
                        </div>
                        <div id="Div7" runat="server" align="left">
                            ( Not Submitted SS Entry for Subordinates )
                        </div>
                    </td>
                </tr>
                <tr>
                    <td align="left">
                        <asp:RadioButtonList ID="rdossLock" runat="server" RepeatDirection="Vertical" align="left">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Value="N">No</asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td class="break"></td>
                </tr>

                <tr>
                    <td>
                        <div id="Div14" runat="server" align="left">
                            Locking Day &nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:DropDownList ID="ddlLockDay" runat="server" SkinID="ddlRequired" CssClass="dd">
                            <asp:ListItem Value="5" Text="5"></asp:ListItem>
                            <asp:ListItem Value="6" Text="6"></asp:ListItem>
                            <asp:ListItem Value="7" Text="7"></asp:ListItem>
                            <asp:ListItem Value="8" Text="8"></asp:ListItem>
                            <asp:ListItem Value="9" Text="9"></asp:ListItem>
                            <asp:ListItem Value="10" Text="10"></asp:ListItem>
                            <asp:ListItem Value="11" Text="11"></asp:ListItem>
                            <asp:ListItem Value="12" Text="12"></asp:ListItem>
                            <asp:ListItem Value="13" Text="13"></asp:ListItem>
                            <asp:ListItem Value="14" Text="14"></asp:ListItem>
                            <asp:ListItem Value="15" Text="15"></asp:ListItem>
                        </asp:DropDownList>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td class="break"></td>
                </tr>

                <tr>
                    <td>
                        <div id="Div6" runat="server" align="left" style="font-weight: bold; font-size: 16px; font-family: calibri; color: #895310; text-decoration: underline;">
                            Sample Inventory Effective Month/Year
                        </div>
                    </td>
                </tr>
                <tr>
                    <td class="break"></td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblMonth" runat="server" Text="Month" Font-Bold="true"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:DropDownList ID="ddl_Sample_Month" runat="server" SkinID="ddlRequired" CssClass="dd">
                                    <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                                    <asp:ListItem Value="1" Text="Jan"></asp:ListItem>
                                    <asp:ListItem Value="2" Text="Feb"></asp:ListItem>
                                    <asp:ListItem Value="3" Text="Mar"></asp:ListItem>
                                    <asp:ListItem Value="4" Text="Apr"></asp:ListItem>
                                    <asp:ListItem Value="5" Text="May"></asp:ListItem>
                                    <asp:ListItem Value="6" Text="Jun"></asp:ListItem>
                                    <asp:ListItem Value="7" Text="Jul"></asp:ListItem>
                                    <asp:ListItem Value="8" Text="Aug"></asp:ListItem>
                                    <asp:ListItem Value="9" Text="Sep"></asp:ListItem>
                                    <asp:ListItem Value="10" Text="Oct"></asp:ListItem>
                                    <asp:ListItem Value="11" Text="Nov"></asp:ListItem>
                                    <asp:ListItem Value="12" Text="Dec"></asp:ListItem>
                                </asp:DropDownList>
                        &nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:Label ID="lblYear" runat="server" Text="Year" Font-Bold="true"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:DropDownList ID="ddl_Sample_Year" SkinID="ddlRequired" runat="server">
                                </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="break"></td>
                </tr>

                <tr>
                    <td>
                        <div id="Div5" runat="server" align="left" style="font-weight: bold; font-size: 16px; font-family: calibri; color: #895310; text-decoration: underline;">
                            Input Inventory Effective Month/Year
                        </div>
                    </td>
                </tr>
                <tr>
                    <td class="break"></td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblInputM" runat="server" Text="Month" Font-Bold="true"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:DropDownList ID="ddl_Input_Month" runat="server" SkinID="ddlRequired" CssClass="dd">
                                    <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                                    <asp:ListItem Value="1" Text="Jan"></asp:ListItem>
                                    <asp:ListItem Value="2" Text="Feb"></asp:ListItem>
                                    <asp:ListItem Value="3" Text="Mar"></asp:ListItem>
                                    <asp:ListItem Value="4" Text="Apr"></asp:ListItem>
                                    <asp:ListItem Value="5" Text="May"></asp:ListItem>
                                    <asp:ListItem Value="6" Text="Jun"></asp:ListItem>
                                    <asp:ListItem Value="7" Text="Jul"></asp:ListItem>
                                    <asp:ListItem Value="8" Text="Aug"></asp:ListItem>
                                    <asp:ListItem Value="9" Text="Sep"></asp:ListItem>
                                    <asp:ListItem Value="10" Text="Oct"></asp:ListItem>
                                    <asp:ListItem Value="11" Text="Nov"></asp:ListItem>
                                    <asp:ListItem Value="12" Text="Dec"></asp:ListItem>
                                </asp:DropDownList>
                        &nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:Label ID="lblInputy" runat="server" Text="Year" Font-Bold="true"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:DropDownList ID="ddl_Input_Year" SkinID="ddlRequired" runat="server">
                                </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="break"></td>
                </tr>


                <tr>
                    <td>
                        <div id="Div10" runat="server" align="left" style="font-weight: bold; font-size: 16px; font-family: calibri; color: #895310; text-decoration: underline;">
                            DCR Approval Remarks Needed
                        </div>
                    </td>
                </tr>
                <tr>
                    <td align="left">
                        <asp:RadioButtonList ID="RbtDCRApprRemks" runat="server" RepeatDirection="Vertical" align="left">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Value="N">No</asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td class="break"></td>
                </tr>

                <tr>
                    <td>
                        <div id="Div21" runat="server" align="left" style="font-weight: bold; font-size: 16px; font-family: calibri; color: #895310; text-decoration: underline;">
                            Leave Policy Needed
                        </div>
                    </td>
                </tr>
                <tr>
                    <td align="left">
                        <asp:RadioButtonList ID="rdoLeavePolicy" runat="server" RepeatDirection="Vertical" align="left">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Value="N">No</asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td class="break"></td>
                </tr>
                <tr>
                    <td>
                        <div id="Div15" runat="server" style="font-weight: bold; color: #6C3483; font-size: 18px; text-decoration: underline; font-family: calibri;">
                            SAMPLE/INPUT ACKNOWLEDGEMENT
                        </div>
                        <br />
                    </td>

                </tr>
                <tr>
                    <td>
                        <div id="Div16" runat="server" align="left">
                            Sample Acknowledgement Needed
                        </div>
                        <asp:RadioButtonList ID="radiosample" runat="server" RepeatDirection="Vertical" align="left">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Value="N">No</asp:ListItem>

                        </asp:RadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td>
                        <div id="Div23" runat="server" align="left">
                        <asp:Label ID="lblinput" runat="server" Text="Input Acknowledgement Needed"></asp:Label>
                            </div>
                        <asp:RadioButtonList ID="radioinput" runat="server" RepeatDirection="Vertical" align="left">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Value="N">No</asp:ListItem>

                        </asp:RadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td>
                        <div id="Div18" runat="server" align="left" style="font-weight: bold; font-size: 16px; font-family: calibri; color: #895310; text-decoration: underline;">
                            Unique Doctors Option Needed
                        </div>
                    </td>
                </tr>
                <tr>
                    <td align="left">
                        <asp:RadioButtonList ID="rdoDrs" runat="server" RepeatDirection="Vertical" align="left">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Value="N">No</asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td>
                        <div id="Div19" runat="server" align="left" style="font-weight: bold; font-size: 16px; font-family: calibri; color: #895310; text-decoration: underline;">
                            Unique Chemists Option Needed
                        </div>
                    </td>
                </tr>
                <tr>
                    <td align="left">
                        <asp:RadioButtonList ID="rdochem" runat="server" RepeatDirection="Vertical" align="left">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Value="N">No</asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td>
                        <div id="Div20" runat="server" align="left" style="font-weight: bold; font-size: 16px; font-family: calibri; color: #895310; text-decoration: underline;">
                            Unique Hospitals Option Needed
                        </div>
                    </td>
                </tr>
                <tr>
                    <td align="left">
                        <asp:RadioButtonList ID="rdohsptl" runat="server" RepeatDirection="Vertical" align="left">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Value="N">No</asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                </tr>
            </table>
            </td>
            </tr>
        </table>
        </td> </tr> </table>
        <br />
            <br />
            <center>
                <asp:Button ID="btnSubmit" runat="server" CssClass="BUTTON" Width="70px" Height="25px"
                    Text="Save" OnClick="btnSubmit_Click" />
                &nbsp;&nbsp;
            <asp:Button ID="btnClear" runat="server" CssClass="BUTTON" Width="60px" Height="25px"
                Text="Clear" OnClick="btnClear_Click" />
            </center>
        </div>
    </form>
</body>
</html>
