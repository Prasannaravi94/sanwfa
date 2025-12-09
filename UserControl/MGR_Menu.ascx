<%@ Control Language="C#" AutoEventWireup="true" CodeFile="MGR_Menu.ascx.cs" Inherits="UserControl_MGR_Menu" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<link href='<%=ResolveClientUrl("../css/MGR.css")%>' rel="stylesheet" type="text/css" />
<!-- IE6-8 support of HTML5 elements -->
<!--[if lt IE 9]>
	<script src="//html5shim.googlecode.com/svn/trunk/html5.js"></script>
	<![endif]-->
<style type="text/css">
    .style1 {
        width: 46%;
    }

    .menu {
        margin-top: 0px;
    }

    .BUTTON {
    }

    .style3 {
        width: 99px;
    }

    .style4 {
        width: 47%;
    }

    .style5 {
        width: 45%;
    }

    .under {
        margin-top: 2px;
        text-decoration: underline;
    }

    .spc {
        padding-top: 5px;
        padding-bottom: 5px;
        padding-left: 5px;
    }

    .modal {
        position: fixed;
        top: 0;
        left: 0;
        background-color: gray;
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

    .mar_right {
        margin-right: 10px;
    }

    .modalBackgroundNew {
        background-color: Black;
        filter: alpha(opacity=60);
        opacity: 0.6;
    }

    .modalPopupNew {
        background-color: #FFFFFF;
        width: 350px;
        border: 3px solid #0DA9D0;
        padding: 0;
    }

        .modalPopupNew .header {
            background-color: #2FBDF1;
            height: 20px;
            color: White;
            line-height: 20px;
            text-align: center;
            font-weight: bold;
            font-size: 14px;
            font-family: Verdana;
        }

        .modalPopupNew .body {
            min-height: 120px;
            line-height: 30px;
            text-align: center;
            font-weight: bold;
            padding: 5px;
        }

    .modalPopup {
        background-color: #FFFFFF;
        width: 300px;
        border: 3px solid #0DA9D0;
        border-radius: 12px;
        padding: 0;
    }

        .modalPopup .header {
            background-color: #2FBDF1;
            height: 30px;
            color: White;
            line-height: 30px;
            text-align: center;
            font-weight: bold;
            border-top-left-radius: 6px;
            border-top-right-radius: 6px;
        }

        .modalPopup .body {
            padding: 10px;
            min-height: 50px;
            text-align: center;
            font-weight: bold;
        }

        .modalPopup .footer {
            padding: 6px;
        }

        .modalPopup .yes, .modalPopup .no {
            height: 23px;
            color: White;
            line-height: 23px;
            text-align: center;
            font-weight: bold;
            cursor: pointer;
            border-radius: 4px;
        }

        .modalPopup .yes {
            background-color: #2FBDF1;
            border: 1px solid #0DA9D0;
        }

        .modalPopup .no {
            background-color: #9F9F9F;
            border: 1px solid #5C5C5C;
        }
</style>
<%--<asp:LinkButton ID="lnkFake" runat="server" />
<asp:ModalPopupExtender ID="mpeTimeout" BehaviorID="mpeTimeout" runat="server" PopupControlID="pnlPopup"
    TargetControlID="lnkFake" OkControlID="btnYes" CancelControlID="btnNo" BackgroundCssClass="modalBackground"
    OnOkScript="ResetSession()" OnCancelScript="ExSession()">
</asp:ModalPopupExtender>
<asp:Panel ID="pnlPopup" runat="server" CssClass="modalPopup" Style="display: none">
    <div class="header">
        Session Expiring!
    </div>
    <div class="body">
        Your Session will expire in&nbsp;<span id="seconds"></span>&nbsp;seconds.<br />
        Do you want to Continue? <span id="secondsIdle" style="visibility: hidden"></span>
    </div>
    <div class="footer" align="right">
        <asp:Button ID="btnYes" runat="server" Text="Yes" CssClass="yes" />
        <asp:Button ID="btnNo" runat="server" Text="No" CssClass="no" />
    </div>
</asp:Panel>
<script type="text/javascript">
    function SessionExpireAlert(timeout) {
        var seconds = timeout / 1000;
        document.getElementsByName("secondsIdle").innerHTML = seconds;
        document.getElementsByName("seconds").innerHTML = seconds;
        setInterval(function () {
            seconds--;
            document.getElementById("seconds").innerHTML = seconds;
            document.getElementById("secondsIdle").innerHTML = seconds;
        }, 1000);
        setTimeout(function () {
            //Show Popup before 20 seconds of timeout.
            $find("mpeTimeout").show();
        }, timeout - 120 * 1000);
        setTimeout(function () {
            window.location.replace("http://sanwfs.info/");
        }, timeout);
    };
    function ResetSession() {
        //Redirect to refresh Session.
        window.location = window.location.href;
    }
    function ExSession() {
        window.location.replace("http://sanwfs.info/");
    }
</script>--%>
<div id="wrapper">
    <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </asp:ToolkitScriptManager>
    <asp:Panel ID="pnldiv" runat="server" CssClass="spc">
        <table width="100%" border="0">
            <tr>
                <td class="style1">
                    <asp:Label ID="LblUser" runat="server" Text="User" Style="text-transform: capitalize; font-size: 14px; text-align: left;"
                        ForeColor="DarkGreen" Font-Bold="True" Font-Names="Verdana">
                    </asp:Label>
                </td>
                <td style="margin-left: 20%">
                    <asp:Label ID="LblDiv" runat="server" Style="text-transform: capitalize; font-size: 14px; text-align: left; margin-top: 0px"
                        ForeColor="BlueViolet" Font-Bold="True" Font-Names="Verdana"></asp:Label>
                </td>
                <td align="right" style="vertical-align: top">
                    <asp:Label ID="lbllogo" runat="server" Visible="false">
                        <img id="img" runat="server" alt="" /></asp:Label>
                </td>
                <td>
                    <asp:Panel ID="pnlQueries" runat="server" HorizontalAlign="Right" CssClass="mar_right">
                        <asp:LinkButton ID="lnkQueries" runat="server" Text="Queries" ForeColor="Red" Font-Size="Medium"
                            Font-Bold="true"></asp:LinkButton>
                        <asp:ModalPopupExtender ID="ModalPopupExtender1" runat="server" CancelControlID="btnCancel"
                            PopupControlID="Panel2" TargetControlID="lnkQueries" BackgroundCssClass="modalBackgroundNew">
                        </asp:ModalPopupExtender>
                        <asp:Panel ID="Panel2" runat="server" CssClass="modalPopupNew" Style="display: none">
                            <div class="header">
                                Queries
                                <asp:ImageButton ID="imgbtnclosegift" runat="server" ImageUrl="~/Images/Close.gif"
                                    ImageAlign="Right" />
                            </div>
                            <div class="body">
                                <table>
                                    <tr>
                                        <td>
                                            <asp:Label ID="lblprob" runat="server" SkinID="lblMand" Text="Queries File"></asp:Label>
                                            <asp:DropDownList ID="ddlProb" runat="server" SkinID="ddlRequired">
                                                <asp:ListItem Text="--Select the Problem--" Value="-1"></asp:ListItem>
                                                <asp:ListItem Text="DCR" Value="0">
                                                </asp:ListItem>
                                                <asp:ListItem Text="TP" Value="1"></asp:ListItem>
                                                <asp:ListItem Text="Others" Value="2"></asp:ListItem>
                                            </asp:DropDownList>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:TextBox ID="txtQuery" runat="server" Width="330px" TextMode="MultiLine"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="right">
                                            <asp:Button ID="btnSend" runat="server" BackColor="LightBlue" Text="Send" OnClick="btnSend_Click" />&nbsp;&nbsp;
                                            <asp:Button ID="btnCancel" runat="server" BackColor="LightBlue" Text="Cancel" />
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </asp:Panel>
                    </asp:Panel>
                </td>
            </tr>
        </table>
    </asp:Panel>
    <nav id="nav">
        <ul id="menu">
            <li><a href="../../../../MGR_Home.aspx" class="first" onclick="ShowProgress();">Home</a></li>
            <li><a href="#">Information &raquo;</a>
                <ul runat="server" id="ul_MGRInf">
                    <li id="liIn1" runat="server"><a href="../../../../MasterFiles/MR/ProductRate.aspx" onclick="ShowProgress();">Product Information</a></li>
                    <%--                <li><a href="../../../../MasterFiles/MGR/Territory/Territory.aspx">Territory</a></li>
                <li><a href="../../../../MasterFiles/MGR/ListedDoctor/LstDoctorList.aspx">Listed Doctor Details</a></li>
                <li><a href="../../../../MasterFiles/MGR/Chemist/ChemistList.aspx">Chemist Details</a></li>
                <li><a href="../../../../MasterFiles/MGR/Hospital/HospitalList.aspx">Hospital Details</a></li>
                <li><a href="../../../../MasterFiles/MGR/UnListedDoctor/UnLstDoctorList.aspx">Unlisted Doctor</a></li>--%>
                    <li id="liIn2" runat="server"><a href="../../../../MasterFiles/User_List.aspx" onclick="ShowProgress();">Subordinate Detail</a></li>
                    <li id="li33cc" runat="server" visible="false"><a href="../../../../MasterFiles/MR/Hospital/Hos_CIP_Listeddr_View.aspx"
                        onclick="ShowProgress();">CIP View</a></li>
                    <li id="ulliMas" runat="server"><a href="#">Master View &raquo;</a>
                        <ul id="ululMas" runat="server">
                            <li id="liIn3" runat="server"><a href="../../../../MasterFiles/MR/ListedDoctor/LstDoctorView.aspx" onclick="ShowProgress();">Listed Doctor</a></li>

                            <%-- <li id="li21" runat="server"><a href="../../../../MasterFiles/CommDr_Pend_Mrwise.aspx"
                                onclick="ShowProgress();">Dr Approval - Pending Count</a></li>--%>

                            <li id="liIn4" runat="server"><a href="../../../../MasterFiles/MR/Chemist/Chemist_Terr_View.aspx" onclick="ShowProgress();">
                                <asp:Label ID="lblchmt" runat="server" Text="Chemist"></asp:Label></a></li>
                            <li id="liIn5" runat="server"><a href="../../../../MasterFiles/MR/Hospital/Hospital_Terr_View.aspx" onclick="ShowProgress();">Hospital</a></li>

                            <li id="liIn6" runat="server"><a href="../../../../MasterFiles/MR/UnListedDoctor/Unlisteddr_Terr_View.aspx" onclick="ShowProgress();">Unlisted Doctor</a></li>
                            

                        </ul>
                    </li>
                    <li id="ulliApp" runat="server"><a href="#">Approvals &raquo;</a>
                        <ul id="ululApp" runat="server">
                            <li id="li40" runat="server" visible="false"><a href="../../../MasterFiles/Common_Doctors/Unique_dr_app_admin.aspx" onclick="ShowProgress();">Existing/New Unique Dr Approval</a></li>
                            <li id="liIn7" runat="server"><a href="../../../../MasterFiles/MGR/ListedDR_Add_Approve.aspx" onclick="ShowProgress();">Listed Dr Addition</a></li>
                            <li id="liIn8" runat="server"><a href="../../../../MasterFiles/MGR/ListedDR_DeActivate_Approve.aspx" onclick="ShowProgress();">Listed Dr DeActivation</a></li>
                            <li id="liNewUni" runat="server" visible="false"><a href="../../../../MasterFiles/Common_Doctors/Unique_dr_app_admin.aspx" onclick="ShowProgress();">New Unique Dr Approval</a></li>
                            <li id="liIn9" runat="server" visible="false"><a href="../../../../MasterFiles/MGR/TP_Approve.aspx" onclick="ShowProgress();">TP Approval</a></li>
                            <li id="liIn10" runat="server"><a href="../../../../MasterFiles/MGR/DCR_Approval.aspx" onclick="ShowProgress();">DCR Approval</a></li>
                            <li id="liIn11" runat="server"><a href="../../../../MasterFiles/MGR/Leave_Approval.aspx" onclick="ShowProgress();">Leave Approval</a></li>
                            <li id="liIn12" runat="server"><a href="../../../../MasterFiles/MGR/SecSale_Approval.aspx" onclick="ShowProgress();">Secondary Sales Approval</a></li>
                            <li id="liIn101" runat="server"><a href="../../../../MasterFiles/MR/ListedDoctor/Doctor_Service_CRM_Approve_MGR.aspx" onclick="ShowProgress();">Doctor Service CRM Approval</a></li>
                            <li id="liIn102" runat="server"><a href="../../../../MasterFiles/MR/ListedDoctor/Doctor_Service_CRM_Status.aspx" onclick="ShowProgress();">Doctor Service CRM Status</a></li>


                        </ul>
                    </li>
                    <li id="liIn13" runat="server"><a href="../../../../MasterFiles/MR/Doctor_Spec_List.aspx" onclick="ShowProgress();">Doctor - Speciality List</a></li>
                    <li id="liIn14" runat="server"><a href="../../../../MasterFiles/MGR/HolidayList_MGR.aspx" onclick="ShowProgress();">Holiday List</a></li>
                    <li id="liIn15" runat="server"><a href="../../../../MasterFiles/MGR/Listeddr_App_Status.aspx" onclick="ShowProgress();">Listed Doctor Approval Status</a></li>
                    <li id="liIn16" runat="server"><a href="../../../../MasterFiles/MGR/Convert_Unlistto_Listeddr.aspx" onclick="ShowProgress();">Unlisted Dr Convert to Listed Dr</a></li>
                    <li id="liSFC" runat="server"><a href="../../../../MasterFiles/SFC_Distance_New.aspx" onclick="ShowProgress();">SFC Updation</a></li>
                    <li id="liSFCVw1" runat="server"><a href="../../../../MasterFiles/Reports/Distance_fixation_view.aspx" onclick="ShowProgress();">SFC View</a></li>
                    <li id="ulliMGE" runat="server"><a href="#">Manager Expense &raquo;</a>
                        <ul id="ululMGE" runat="server">
                            <li id="limMGR31" runat="server"><a href="../../../../MasterFiles/Mgr_Auto_Allowance_Fixation.aspx"
                                onclick="ShowProgress();">Allowance Fixation (Automatic)</a></li>

                        </ul>
                    </li>
                </ul>
            </li>
            <li><a href="#">Activities &raquo;</a>
                <ul runat="server" id="ul_Act">
                    <li id="ulliRo" runat="server"><a href="#">
                        <asp:Label ID="lblRoute" Text="Route Plan" runat="server"></asp:Label>
                        &raquo;</a>
                        <ul id="ululRo" runat="server">

                            <li id="liMgrAct1" runat="server"><a href="../../../../MasterFiles/Reports/rptRoutePlan.aspx" onclick="ShowProgress();">View</a></li>
                            <li id="liMgrAct2" runat="server"><a href="../../../../MasterFiles/Reports/RoutePlan_Status.aspx" onclick="ShowProgress();">Status</a></li>

                        </ul>
                    </li>

                       <li id="Li15" runat="server" class="dropdown-submenu"><a href="#">Field Force Entries </a>
                                                <ul id="ul7" runat="server" class="dropdown-menu">
                                                                                <li id="liMRIn2" runat="server"><a href="../../../../MasterFiles/MR/Territory/Territory.aspx" onclick="ShowProgress();">
                        <asp:Label ID="lblTerritory" Text="Territory" runat="server"></asp:Label></a></li>

<%--                                                    <li id="liMRIn3" runat="server"><a class="dropdown-item" href="../../../../MasterFiles/MR/ListedDoctor/LstDoctorList.aspx" onclick="ShowProgress();">Listed Doctor</a></li>--%>

                                                </ul>
                                            </li>


                    <li id="ulliTP" runat="server"><a href="#">Tour Plan &raquo;</a>
                        <ul id="ululTP" runat="server">
                            <li id="liMgrAct3" runat="server"><a href="../../../../MasterFiles/Report/TP_Consolidated_View.aspx" onclick="ShowProgress();">Consolidated View</a></li>
                            <li id="liMgrAct4" runat="server"><a href="../../../../MasterFiles/MGR/TourPlan_Calen.aspx" onclick="ShowProgress();">Entry</a></li>
                            <%--<li id="liMgrAct5" runat="server"><a href="../../../../MasterFiles/MGR/TP_Calendar_Edit.aspx" onclick="ShowProgress();">Edit</a></li>--%>
                            <li id="liMgrAct6" runat="server"><a href="../../../../MasterFiles/Report/TP_View_Report.aspx" onclick="ShowProgress();">View</a></li>
                            <li id="liMgrAct7" runat="server"><a href="../../../../MasterFiles/Report/TP_Status_Report.aspx" onclick="ShowProgress();">Status</a></li>


                            <%-- <li><a href="../../../../MasterFiles/MGR/TP_Approval.aspx">Calendar View - Approval</a></li>--%>
                        </ul>
                    </li>
                    <li id="ulliDCR" runat="server"><a href="#">DCR &raquo;</a>
                        <ul id="ululDCR" runat="server">
                            <li id="liMgrAct8" runat="server"><a href="../../../../DCR/DCR_Entry.aspx" onclick="ShowProgress();">Entry</a></li>
                            <li id="liMgrAct9" runat="server"><a href="../../../../MasterFiles/Reports/DCR_View.aspx" onclick="ShowProgress();">View</a></li>
                            <li id="liMgrAct10" runat="server"><a href="../../../../MasterFiles/Reports/DCR_Status.aspx" onclick="ShowProgress();">Status</a></li>
                            <li id="li4" runat="server"><a href="../../../../MasterFiles/Reports/DCRCount/frmDcrCount.aspx" onclick="ShowProgress();">Approval Status</a></li>
                            <li id="liARDCR10" runat="server"><a href="../../../../MasterFiles/Reports/DCR_Approve_Reject.aspx"
                            onclick="ShowProgress();">Approve/Reject</a></li>
                        </ul>
                    </li>

                    <li id="ulliEX" runat="server"><a href="#">Expense &raquo;</a>
                        <ul id="ululExpMgr" runat="server">
                            <li id="liaimil123" runat="server" visible="false"><a href="../../../../MasterFiles/MGR/RptAutoExpense_MGR.aspx" onclick="ShowProgress();">Entry</a></li>
                            <li id="liprov" runat="server" visible="false"><a href="../../../../MasterFiles/MGR/RptAutoExpense_MGR_Provet.aspx" onclick="ShowProgress();">Entry</a></li>
                            <li id="liSemiAuto" runat="server" visible="false"><a href="../../../../MasterFiles/MGR/RptAutoExpense_MGR_RM_Script.aspx" onclick="ShowProgress();">Entry</a></li>

                            <li id="liMgrAct11" runat="server" visible="false"><a href="../../../../MasterFiles/MR/RptAutoExpense_MGR_RM_Script.aspx" onclick="ShowProgress();">Entry</a></li>
                            <li id="lioths" runat="server" visible="false"><a href="../../../../MasterFiles/MGR/RptAutoExpense_MGR_old.aspx" onclick="ShowProgress();">Entry</a></li>
                            <li id="liMgrAct12" visible="true" runat="server"><a href="../../../../MasterFiles/Reports/RptAutoExpense_Approve_View.aspx" onclick="ShowProgress();">Actual Expense View</a></li>
                            <li id="liself" visible="false" runat="server"><a href="../../../../MasterFiles/Reports/RptAutoExpense_Approve_View_Week.aspx" onclick="ShowProgress();">Actual Expense View(Self)</a></li>
                            <%-- <li id="li3" runat="server"><a href="../../../../MasterFiles/Reports/RptAutoExpense_Approve_Mgr.aspx" onclick="ShowProgress();">
                           Approval</a></li>--%>
                            <%-- <li id="li3" runat="server"><a href="../../../../MasterFiles/Reports/rptAutoexpense_Approve.aspx" onclick="ShowProgress();">
                           Approval</a></li>--%>
                        </ul>
                    </li>
                                        <li id="ulliHosBus" runat="server"><a href="#">Hospital Business &raquo;</a>
                        <ul id="ululHosBus" runat="server">
                            <%--  <li><a href="../../../../MasterFiles/ActivityReports/DoctorBusinessEntry.aspx" onclick="ShowProgress();">
                                Entry</a></li>--%>
                            <li id="li23" runat="server"><a href="../../../../MasterFiles/ActivityReports/Hospital Product Wise BussinessEntry Status.aspx"
                                onclick="ShowProgress();">Status</a></li>
                            <li id="li24" runat="server"><a href="../../../../MasterFiles/ActivityReports/Hospital_Product_Wise_BussinessEntry_View.aspx"
                                onclick="ShowProgress();">View</a></li>
                        </ul>
                    </li>
                    <li id="Li65" runat="server" visible="false"><a href="#">Patient Information &raquo;</a>
                        <ul id="ul6" runat="server">
                            <li id="li66" runat="server"><a href="../../../../MasterFiles/ActivityReports/Patient_Reg_Entry.aspx"
                                onclick="ShowProgress();">Entry</a></li>
                            <li id="li67" runat="server"><a href="../../../../MasterFiles/ActivityReports/Patient_Information_View.aspx"
                                onclick="ShowProgress();">View</a></li>
                        </ul>
                    </li>

                    <li id="ulli_SampInpt_Req" runat="server"><a href="#">Sample/Input Request &raquo;</a>
                        <ul id="ul3" runat="server">
                            <li id="li_SampInpt_Req_Enty" runat="server"><a href="../../../../MasterFiles/ActivityReports/Sample_Input_Request.aspx" onclick="ShowProgress();">Entry</a></li>
                            <li id="li_SampInpt_Req_Vew" runat="server"><a href="../../../../MasterFiles/ActivityReports/Sample_Input_Request_View.aspx" onclick="ShowProgress();">View</a></li>
                        </ul>
                    </li>
                    <li id="ulliTarget" runat="server"><a href="#">Target  &raquo;</a>
                        <ul id="ululTarget" runat="server">
                            <li id="liTFV12" runat="server"><a href="../../../../MasterFiles/ActivityReports/TargetFixationValueView.aspx"
                                onclick="ShowProgress();">Valuewise View</a></li>
                            <li id="TarvsSal" runat="server"><a href="../../../../MasterFiles/ActivityReports/TargetVsSales.aspx"
                                onclick="ShowProgress();">Vs Sales</a></li>
                        </ul>
                    </li>
                    <li id="ulliSamDes" runat="server"><a href="#">Sample Despatch &raquo;</a>
                        <ul id="ululSamDes" runat="server">
                            <li id="liA13" runat="server"><a href="../../../../MIS Reports/samplestatus_New.aspx"
                                onclick="ShowProgress();">Status</a> </li>
                        </ul>
                    </li>
                    <li id="Li12" runat="server"><a href="#">Input Despatch &raquo;</a>
                        <ul id="ul2" runat="server">
                            <li id="li13" runat="server"><a href="../../../../MIS Reports/Inputstatus_New.aspx"
                                onclick="ShowProgress();">Status</a> </li>
                        </ul>
                    </li>
                    <li id="ulliact" runat="server"><a href="#">Activity&raquo;</a>
                        <ul id="ululact" runat="server">
                            <%--  <li id="li22" runat="server"><a href="../../../../MasterFiles/Activity_Screen_Creation.aspx"
                                onclick="ShowProgress();">Screen Creation</a></li>--%>
                            <%--  <li id="liact2" runat="server"><a href="../../../../MasterFiles/Activity_Master_Creation_View.aspx"
                                onclick="ShowProgress();">View</a></li>--%>
                            <li id="liact3" runat="server"><a href="../../../../MasterFiles/AnalysisReports/Activity_Master_Creation_Status.aspx"
                                onclick="ShowProgress();">Status</a></li>


                        </ul>
                    </li>
                     <li id="liprdwsecredit" runat="server" visible="false"><a href="#">Product wise Credit  &raquo;</a>
                        <ul id="ul15" runat="server">
                            
                            <li id="liprdwsecreditview" runat="server"><a class="dropdown-item" href="../../../../MasterFiles/AnalysisReports/Productwisecreditview.aspx"
                                                            onclick="ShowProgress();">Credit View </a></li>
                            </ul>
                        </li>
                       <li id="LiEntitle" runat="server" visible="false"><a href="#">Leave Entitlement &raquo;</a>
                        <ul id="ul5" runat="server">
                            <li id="liA22" runat="server"><a href="../../../../MasterFiles/ActivityReports/Leave_Entitleent_view.aspx"
                                onclick="ShowProgress();">View</a></li>
                        </ul>
                    </li>
                </ul>
            </li>
            <li><a href="#">MIS Reports &raquo;</a>
                <ul runat="server" id="ul_Mis">
                <li id="Li1sum" class="dropdown-submenu" runat="server"><a class="dropdown-item dropdown-toggle" href="#">Summary</a>
                    <ul id="ul4" class="dropdown-menu" runat="server">
                        <%-- <li id="li31" runat="server"><a class="dropdown-item" href="../../../../MasterFiles/AnalysisReports/DCR_Dump.aspx"
                            onclick="ShowProgress();">Day Wise Report</a></li>--%>
                        <li id="li38mgr" runat="server"><a class="dropdown-item" href="../../../../MasterFiles/AnalysisReports/DCR_Dump_Detail.aspx"
                            onclick="ShowProgress();">Call Report Dump</a></li>
                        <li id="li80mgr" runat="server"><a href="../../../../MasterFiles/AnalysisReports/DCR_Dump_Report_New.aspx"
                            onclick="ShowProgress();">DCR Dump</a></li>
                        <li id="li81mgr" runat="server"><a href="../../../../MasterFiles/AnalysisReports/DCR_Dump.aspx"
                            onclick="ShowProgress();">Day Wise Report</a></li>
                    </ul>
                </li>

                    <li id="ulliVisit" runat="server"><a href="#">Visit Details &raquo;</a>
                        <ul id="ululVisit" runat="server">
                            <%--  <li><a href="../../../../MIS Reports/Visit_Details_Report.aspx" onclick="ShowProgress();">
                                Listed Doctorwise</a></li>--%>
                            <li id="liMgrMis6" runat="server"><a href="../../../../MasterFiles/AnalysisReports/Visit_Details_Cat_Cls_Spclty_LstDr_Wise.aspx" onclick="ShowProgress();">Cat/Cls/Splty/LstDr Wise</a></li>
                            <li id="liMgrMis7" runat="server"><a href="../../../../MIS Reports/VisitDetail_Datewise.aspx" onclick="ShowProgress();">Datewise</a></li>
                            <li id="liMgrMis8" runat="server"><a href="../../../../MasterFiles/AnalysisReports/Listeddr_View_Period.aspx"
                                onclick="ShowProgress();">Doctorwise Periodically </a></li>

                            <li id="liMgrMis9" runat="server"><a href="../../../../MasterFiles/AnalysisReports/Callfeedback_Pobwise.aspx" onclick="ShowProgress();">Call Feedbackwise</a></li>
                            <li id="liMgrMis10" runat="server"><a href="../../../../MIS Reports/Visit_Details_Fixation.aspx" onclick="ShowProgress();">Fixationwise By Visit </a></li>
                            <li id="liMgrMis11" runat="server"><a href="../../../../MIS Reports/Visit_Details_Basedon_ModeWise.aspx" onclick="ShowProgress();">Coverage Percentage</a></li>
                            <li id="liMgrMis12" runat="server"><a href="../../../../MIS Reports/Visit_Details_At_a_Glance.aspx" onclick="ShowProgress();">at a Glance</a></li>
                            <li id="liMis_Chm_Ul" runat="server"><a href="../../../../MIS Reports/Visit_Details_Chmst_UnLstDr.aspx" onclick="ShowProgress();">
                                <asp:Label ID="lblchmdoc" runat="server" Text="Chemist"></asp:Label>
                                & UnListed Doctors</a></li>
                            <%--   <li><a href="#">Modewise</a></li>
                        <li><a href="#">Productwise</a></li>--%>
                        </ul>
                    </li>






                    <li id="ulliDoc" runat="server"><a href="#">Doctor Details &raquo;</a>
                        <ul id="ululDoc" runat="server">
                            <li id="liMgrMis1" runat="server"><a href="../../../../MasterFiles/Reports/DoctorList_Reportaspx.aspx" onclick="ShowProgress();">View</a></li>
                        </ul>
                    </li>
                    <li id="liMgrMis2" runat="server"><a href="../../../../MasterFiles/Reports/MR_Status_Report.aspx" onclick="ShowProgress();">Fieldforce Status</a></li>
                    <li id="liMgrMis3" runat="server"><a href="../../../../MasterFiles/Reports/CallAverage.aspx" onclick="ShowProgress();">Call Average View</a></li>
                    <li id="liMgrMis4" runat="server"><a href="../../../../MasterFiles/Reports/frmWorkTypeStatusView.aspx" onclick="ShowProgress();">Activity View Status </a></li>
                    <%--         <li><a href="../../../../MasterFiles/AnalysisReports/Listeddr_View_Period.aspx" 
                                onclick="ShowProgress();">Listed Doctor Visit - Periodically</a></li>--%>
                    <li id="liMgrMis5" runat="server"><a href="../../../../MasterFiles/AnalysisReports/Missed_Call.aspx" onclick="ShowProgress();">Missed Call Report</a></li>
                    <%--        <li><a href="../../../../MIS Reports/VisitDetail_Datewise.aspx" onclick="ShowProgress();">
                        Visit Detail - Datewise</a></li>--%>


                    <%--
                   <li id="ulliMgrSS" runat="server"><a href="#">Secondary Sales &raquo;</a>
                  <ul id="ululMgrSS" runat="server">
                   <li id="liMgrMis13" runat="server" visible="false"><a href="../../../../MasterFiles/Reports/SecSalesReport.aspx" onclick="ShowProgress();">View</a></li>
                     <li id="liMgrMis14" runat="server"><a href="../../../../MasterFiles/Reports/Sec_Sales_Stockiest.aspx" onclick="ShowProgress();">
                                Entry Status</a></li>
                                 <li id="limgrCon" runat="server" ><a href="../../../../MasterFiles/Reports/Sale_Analysis.aspx" onclick="ShowProgress();">
                                Consolidated View</a></li>
                            <li id="limgrSR" runat="server" ><a href="../../../../MasterFiles/AnalysisReports/SalesAnalysis.aspx" onclick="ShowProgress();">
                                Secondary Sales Report</a></li>
                  
                  </ul>                
                </li>
                    --%>
                    <li id="Li52" runat="server"><a href="#">Referrals &raquo;</a>
                        <ul id="ul9" runat="server">
                            <li id="dcrrefer" runat="server"><a href="../../../MasterFiles/AnalysisReports/DCR_Referral.aspx"
                                onclick="ShowProgress();">DCR</a></li>
                            <li id="referstatus" runat="server"><a href="../../../MasterFiles/AnalysisReports/Referral.aspx"
                                onclick="ShowProgress();">Statuswise</a></li>
                            <li id="mtd" runat="server"><a href="../../../MasterFiles/AnalysisReports/DCR_MTD.aspx"
                                onclick="ShowProgress();">DCR-MTD</a></li>
                            <li id="Li34" runat="server"><a href="../../../MasterFiles/AnalysisReports/DCR_Referral_Dump.aspx"
                                onclick="ShowProgress();">DCR Referral Dump</a></li>
                        </ul>
                    </li>
                    <li id="ulliMgrSS" runat="server"><a href="#">Secondary Sales &raquo;</a>
                        <ul id="ululSS" runat="server">
                            <li id="liMgrMis13" runat="server" visible="false"><a href="../../../../MasterFiles/Reports/SecSalesReport.aspx" onclick="ShowProgress();">View</a></li>
                            <li id="liMgrMis14" runat="server"><a href="../../../../MasterFiles/Reports/Sec_Sales_Stockiest.aspx" onclick="ShowProgress();">Entry Status</a></li>

                            <li id="limgrCon" runat="server"><a href="../../../../MasterFiles/SecSaleReport/SecSalesReport.aspx"
                                onclick="ShowProgress();">Stock & Sales Consolidated</a></li>
                            <li id="limgrSR" runat="server"><a href="../../../../MasterFiles/SecSaleReport/SalesAnalysis.aspx" onclick="ShowProgress();">Mode wise</a></li>
                            <li id="liMis19" runat="server"><a href="../../../../MasterFiles/SecSaleReport/SecSalesReport_All_MR.aspx" onclick="ShowProgress();">Excel Download</a></li>

                        </ul>
                    </li>
                    <%-- <li><a href="../../../../MasterFiles/Reports/SecSalesReport.aspx" onclick="ShowProgress();">Secondary Sales</a></li>--%>
                    <li id="ulliAnl" runat="server"><a href="#">Analysis &raquo;</a>
                        <ul id="ululAnl" runat="server">
                            <li id="liMgrMis15" runat="server"><a href="../../../../MIS Reports/DCR_Analysis.aspx" onclick="ShowProgress();">DCR</a>
                            </li>
                            <li id="liMgrMis16" runat="server"><a href="../../../../MasterFiles/AnalysisReports/Mgr_Coverage.aspx"
                                onclick="ShowProgress();">Manager - HQ - Coverage</a></li>
                            <li id="liMgrMis17" runat="server"><a href="../../../../MasterFiles/AnalysisReports/Coverage_Analysis.aspx"
                                onclick="ShowProgress();">Coverage Analysis 1</a></li>
                            <li id="liMgrMis18" runat="server"><a href="../../../../MasterFiles/AnalysisReports/Coverage_Analysis_2.aspx" onclick="ShowProgress();">Coverage Analysis 2</a></li>
                            <li id="liMgrMis19" runat="server"><a href="../../../../MasterFiles/AnalysisReports/JointWk_Analysis.aspx"
                                onclick="ShowProgress();">Joint Work</a></li>
                            <li id="liMgrMis20" runat="server"><a href="../../../../MIS Reports/Visit_Month_Vertical_Wise.aspx" onclick="ShowProgress();">Visit Analysis</a></li>
                            <li id="li18" runat="server"><a href="../../../../MasterFiles/AnalysisReports/Discipline_Coverage_Report.aspx"
                                onclick="ShowProgress();">Discipline Coverage Report</a></li>
                             <li id="liMis8" runat="server"><a href="../../../../MasterFiles/AnalysisReports/Analysis_Pob_count.aspx"
                            onclick="ShowProgress();">POB Wise</a></li>
                            <%--   <li id="liVstGlnce" runat="server"><a href="../../../../MIS Reports/Visit_Analysis_At_A_Glance.aspx" onclick="ShowProgress();">
                                Visit At A Glance</a></li>--%>
                        </ul>
                    </li>
                    <%--   <li><a href="#">Product Exposure &raquo;</a>
                  <ul>
                   <li><a href="../../../../MIS Reports/Product_Exp_Detail.aspx" onclick="ShowProgress();">Analysis</a></li>
                   <li><a href="../../../../MIS Reports/Product_Exp_specat.aspx" onclick="ShowProgress();">Speciality/Category Wise</a></li>
                  </ul>                
                </li>
                 <li><a href="#">Listeddr - Productwise Visit&raquo;</a>
                  <ul>                                     
                   <li><a href="../../../../mis reports/territory_format.aspx" onclick="showprogress();">View</a></li>
                  </ul>                
                </li>--%>

                    <li id="ulliProd" runat="server"><a href="#">Product Exposure &raquo;</a>
                        <ul id="ululProd" runat="server">
                            <li id="liMgrMis21" runat="server"><a href="../../../../MIS Reports/Product_Exp_Detail.aspx" onclick="ShowProgress();">Analysis</a></li>
                            <li id="liMgrMis22" runat="server"><a href="../../../../MIS Reports/Product_Exp_specat.aspx" onclick="ShowProgress();">Speciality/Category Wise</a></li>
                            <li id="liMgrMis23" runat="server"><a href="../../../../MIS Reports/Territory_Format.aspx" onclick="ShowProgress();">ListedDr - Productwise Visit</a></li>
                               <li id="prdunlisted" runat="server"><a href="../../../../MIS Reports/Product_Exp_Detail_Unlisted.aspx"
                            onclick="ShowProgress();">Analysis - Unlisted Doctor</a></li>
                        <li id="Li14" runat="server"><a href="../../../../MIS Reports/Product_Priority_Wise.aspx"
                            onclick="ShowProgress();">Priority Wise</a></li>
                        </ul>
                    </li>

                    <li id="ulliCamp" runat="server"><a href="#">Campaign &raquo;</a>
                        <ul id="ululCamp" runat="server">
                            <li id="liMgrMis24" runat="server"><a href="../../../../MIS Reports/ListeddrCamp_View.aspx" onclick="ShowProgress();">View</a></li>
                            <li id="liMgrMis25" runat="server"><a href="../../../../MasterFiles/Reports/Campaign_View.aspx" onclick="ShowProgress();">Status</a></li>
                        </ul>
                    </li>


                    <li id="ullitpExp" runat="server"><a href="#">Exception &raquo;</a>
                        <ul id="ulultpExp" runat="server">
                            <li id="liMgrMis26" runat="server"><a href="../../../../MIS Reports/TP_Deviation.aspx" onclick="ShowProgress();">Tour Plan -Baselevel</a>
                            </li>
                            <li id="tpmgr" runat="server"><a href="../../../../MIS Reports/TP_DeviationMGR.aspx" onclick="ShowProgress();">Tour Plan -Managers</a>
                            </li>
                        </ul>
                    </li>
                    <li id="liQuizRes" runat="server"><a href="../../../../MIS Reports/Quiz_Status.aspx" onclick="ShowProgress();">Quiz
                        Test Result</a></li>
                    <%-- <li id="Target" runat="server"><a href="#">Target Fixation &raquo;</a>
                        <ul>
               
                            <li id="liA20" runat="server"><a href="../../../../MasterFiles/ActivityReports/TargetFixationView.aspx" onclick="ShowProgress();">
                                View</a></li>
                        </ul>
                    </li>--%>
                    <li id="ulliBill" runat="server" visible="false"><a href="#">Primary Bill &raquo;</a>
                        <ul id="ululBil" runat="server">
                            <li id="lib1" runat="server"><a href="../../../MasterFiles/AnalysisReports/Primary_Stk_Bill_View.aspx"
                                onclick="ShowProgress();">
                                <asp:Label ID="lblstkview" Text="Stokiest" runat="server"></asp:Label>
                                view</a></li>
                            <li id="lib2" runat="server"><a href="../../../MasterFiles/AnalysisReports/Primary_Product_Bill_View.aspx"
                                onclick="ShowProgress();">Product View</a></li>
                        </ul>
                    </li>
                    <li id="Li59" class="dropdown-submenu" runat="server"><a class="dropdown-item dropdown-toggle" href="#">Dump II &raquo;</a>
                        <ul id="ul8" class="dropdown-menu" runat="server">
                            <li id="li9" runat="server"><a href="../../../../MasterFiles/AnalysisReports/RCPA_Dump.aspx"
                                onclick="ShowProgress();">RCPA Dump</a></li>
                        </ul>
                    </li>
                    <li id="ulliSamIn" runat="server"><a href="#">Sample / Input &raquo;</a>
                        <ul id="ululSamIn" runat="server">
                            <li id="liMis25" runat="server"><a href="../../../../MIS Reports/sampleproduct_details.aspx"
                                onclick="ShowProgress();">Sample Issued - Fieldforce Wise</a></li>
                            <li id="liMis26" runat="server"><a href="../../../../MIS Reports/SampleGift_details.aspx"
                                onclick="ShowProgress();">Input Issued - Fieldforce Wise</a></li>
                        </ul>
                    </li>
                    <li id="Li86" runat="server"><a href="#">POB &raquo;</a>
                        <ul id="ul14" runat="server">
                            <li id="li87" runat="server"><a href="../../../../MasterFiles/AnalysisReports/Dr_Chem_POB.aspx"
                                onclick="ShowProgress();">Listed Dr/Chemist(Product wise)</a> </li>
                            <li id="li88" runat="server"><a href="../../../../MasterFiles/AnalysisReports/Dr_Chem_Dump.aspx"
                                onclick="ShowProgress();">Listed Dr/Chemist(Fieldforce wise)</a> </li>
                            <li id="li89" runat="server"><a href="../../../../MasterFiles/AnalysisReports/Dr_Che_POB_daywise.aspx"
                                onclick="ShowProgress();">Listed Dr/Chemist(Day wise)</a> </li>
                            <li id="li90" runat="server"><a href="../../../../MasterFiles/AnalysisReports/Dr_Che_POB_Dump.aspx"
                                onclick="ShowProgress();">Listed Dr/Chemist Dump</a> </li>
                        </ul>
                   </li>
                </ul>
            </li>
            <li><a href="#">Options &raquo;</a>
                <ul runat="server" id="ul_Opt">
                    <li id="liMgrOpt1" runat="server"><a href="../../../../MasterFiles/Options/ChangePassword.aspx" onclick="ShowProgress();">Change Password</a></li>
                    <li id="liMgrOpt2" runat="server"><a href="../../../../MasterFiles/Mails/Mail_Head.aspx" onclick="ShowProgress();">Mail Box</a></li>
                    <li id="liMgrOpt3" runat="server"><a href="../../../../MasterFiles/MR/FileUpload_MR.aspx">Files Download</a></li>
                    <li id="liMgrOpt4" runat="server"><a href="../../../../MasterFiles/MR/UserManual_View.aspx" onclick="ShowProgress();">User Manual - View</a></li>
                    <li id="liMgrOpt5" runat="server"><a href="../../../../MasterFiles/MGR/Vacant_MR_Login.aspx">Vacant - MR Login Access</a></li>
                    <li id="ulliLeave" runat="server"><a href="#">Leave &raquo;</a>
                        <ul id="ululLeave" runat="server">
                            <li id="liMgrOpt6" runat="server"><a href="../../../../MasterFiles/MGR/Leave_Form_Mgr.aspx" onclick="ShowProgress();">Entry</a></li>
                            <li id="liMgrOpt7" runat="server"><a href="../../../../MasterFiles/MR/Leave_Status.aspx" onclick="ShowProgress();">Status</a></li>

                        </ul>

                    </li>
                    <li id="liMgrOpt8" runat="server"><a href="../../../../MasterFiles/Options/Payslip.aspx" onclick="ShowProgress();">
                        <asp:Label ID="lblpay" runat="server" Text="PaySlip View"></asp:Label>
                    </a></li>
                    <%--    
                        <li id="liOp43" runat="server"><a href="../../../../MasterFiles/Options/Delayed_Release.aspx"
                        onclick="ShowProgress();">Release - Missing Dates / Delay </a></li>   --%>
                    <li id="Li7" runat="server"><a href="../../../../MasterFiles/Statusview_Prd_Camp.aspx" onclick="ShowProgress();">Status View</a></li>
                    <li id="Li20" runat="server"><a href="../../../MasterFiles/Options/Leave_Half_Day.aspx"
                        onclick="ShowProgress();">Half Day Leave</a></li>
                    <li id="Li2" runat="server"><a href="#">Coaching Form &raquo;</a>
                        <ul id="ul1" runat="server">
                            <li id="li3" runat="server" visible="false"><a href="../../../../MasterFiles/Options/Coaching_Format_Entry_New.aspx" onclick="ShowProgress();">FLM To MR</a></li>
                            <li id="li5" runat="server" visible="false"><a href="../../../../MasterFiles/Options/Coaching_Format_View.aspx" onclick="ShowProgress();">View</a></li>
                            <li id="li6" runat="server"><a href="../../../../MasterFiles/Options/Coaching_Format_Entry_RBM_To_AM.aspx" onclick="ShowProgress();">SLM To FLM</a></li>
                            <li id="li8" runat="server"><a href="../../../../MasterFiles/Options/Coaching_Format_View_RBM_To_AM.aspx" onclick="ShowProgress();">View</a></li>
                           <li id="li10" runat="server"><a href="../../../../MasterFiles/Options/Coaching_Format_Entry_Updated.aspx" onclick="ShowProgress();">FLM To MR Updated</a></li>
                            <li id="li11" runat="server"><a href="../../../../MasterFiles/Options/Coaching_Format_Entry_Updated_View.aspx" onclick="ShowProgress();">Updated View</a></li>
                        </ul>
                    </li>
                    <li id="Li1" runat="server"><a href="../../../MasterFiles/MR/Unique_Doc_Slno.aspx"
                        onclick="ShowProgress();">Drs UNI No - Generation</a></li>
                    <li id="Li" runat="server"><a href="../../../../MasterFiles/Options/TP_Deviation_Release.aspx"
                        onclick="ShowProgress();">TP Deviation - Release</a></li>
                    <%--<li id="Lileave_prev" runat="server"><a href="../../../MasterFiles/Options/Leaventry_Prev.aspx"
                                onclick="ShowProgress();">Leave Entry (Previous Year)</a></li>--%>
                </ul>
            </li>
            <li><a href="../../../../Index.aspx" class="first" onclick="ShowProgress();">Logout</a></li>
        </ul>

        <br />

        <asp:Panel ID="pnlHeader" runat="server" Width="100%" align="center">
            <table width="95%" cellpadding="0" cellspacing="0" align="center">
                <tr>
                    <td>
                        <table id="tblpanel" runat="server" width="100%" border="1">
                            <tr>
                                <td style="width: 35%">
                                    <asp:Label ID="lblStatus" runat="server" CssClass="Statuslbl"
                                        ForeColor="Black" Style="font-size: 13px; text-align: center;"
                                        Font-Bold="True" Font-Names="Times New Roman"></asp:Label>
                                </td>
                                <td class="style5" align="center" style="width: 30%">
                                    <asp:Label ID="lblHeading" runat="server" Style="text-transform: capitalize; font-size: 15px; text-align: center;"
                                        ForeColor="DarkGreen" CssClass="under"
                                        Font-Bold="True" Font-Names="Verdana">
                                    </asp:Label>
                                </td>

                                <td align="right" class="style3" style="width: 35%">
                                    <asp:Button ID="btnBack" runat="server" CssClass="BUTTON" Height="25px" Width="70px" Text="Back"
                                        OnClick="btnBack_Click" />
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </asp:Panel>
        <%--<asp:RoundedCornersExtender ID="RoundedCornersExtender1" runat="server" BorderColor="DarkSlateGray" 
            Color="DarkSlateGray"       Radius="2" TargetControlID="pnlHeader">
        </asp:RoundedCornersExtender>--%>
    </nav>
    <div class="loading" align="center">
        Loading. Please wait.<br />
        <br />
        <img src="../Images/loader.gif" alt="" runat="server" />
    </div>
</div>
<!--end wrapper-->
