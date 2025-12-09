<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Src="~/UserControl/pnlMenu.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>E-Reporting Sales & Analysis</title>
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

        .padding {
            padding-left: 10px;
        }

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
        /*.modal
    {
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
    }*/
        /*.loading
    {
        font-family: Arial;
        font-size: 10pt;
        border: 5px solid #67CFF5;
        width: 200px;
        height: 100px;
        display: none;
        position: fixed;
        background-color: White;
        z-index: 999;
    }*/
        body {
            font-family: Arial;
            font-size: 10pt;
        }

        .modalBackground {
            background-color: Black;
            filter: alpha(opacity=60);
            opacity: 0.6;
            position: absolute;
        }

        .modalPopup {
            background-color: #FFFFFF;
            width: 350px;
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

        .spc {
            padding-top: 5px;
            padding-bottom: 5px;
            padding-left: 5px;
        }

        .modalBackground1 {
            background-color: #3399FF;
            filter: alpha(opacity=45);
            opacity: 0.5;
        }

        .popup tr {
            background-color: LightBlue;
        }

        .popup {
            background-color: #6699FF;
            position: absolute;
            top: 0px;
            border: Gray 2px inset;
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
            width: 400px;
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
                line-height: 20px;
                text-align: center;
                font-weight: bold;
                font-size: 12px;
                padding: 3px;
            }

        /*.modal
        {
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
        .loading
        {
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
        .padding
        {
            padding-left:10px;
        }*/
    </style>
    <style type="text/css">
        table, td, th {
            border: 1px solid black;
        }

            table.gridtable {
                font-family: verdana,arial,sans-serif;
                font-size: 11px;
                border-width: 1px;
                border-color: #666666;
                border-collapse: collapse;
            }

                table.gridtable th {
                    padding: 5px;
                    border-style: solid;
                    border-color: 1px #666666;
                    background-color: #A6A6D2;
                }

                table.gridtable td {
                    border-width: 1px;
                    padding: 5px;
                    border-style: solid;
                    border-color: #666666;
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



        .exam #lblFN {
            padding: 2em 2em 0 2em;
        }

        #lblFN {
            width: 130px;
            height: 70px;
            background: Red;
            -moz-border-radius: 30px / 30px;
            -webkit-border-radius: 30px / 30px;
            border-radius: 30px / 30px;
            padding: 3px;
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
    <link type="text/css" rel="stylesheet" href="http://fonts.googleapis.com/css?family=Lobster" />

    <script src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.2/jquery.js"></script>

    <script type="text/javascript">
        function openOnImageClick() {
            window.$zopim || (function (d, s) {
                var z = $zopim = function (c) {
                    z._.push(c)
                }, $ = z.s =
                    d.createElement(s), e = d.getElementsByTagName(s)[0]; z.set = function (o) {
                        z.set.
                            _.push(o)
                    }; z._ = []; z.set._ = []; $.async = !0; $.setAttribute('charset', 'utf-8');
                $.src = 'https://v2.zopim.com/?5DURYZFDFeE3izx6HWO5i5IteKcQeGaU'; z.t = +new Date; $.
                    type = 'text/javascript'; e.parentNode.insertBefore($, e)
            })(document, 'script');

        }
    </script>
    <script type="text/javascript">

        function OpenNewWindow() {

            //   window.open("DoctorBirthday_View.aspx", "List", "scrollbars=true, resizable=yes,width=700,height=500");

            window.open('DoctorBirthday_View.aspx', null, 'height=800, width=600,left=0,top=0, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no, menubar=no');
            return false;
        }

    </script>
    <script type="text/javascript">

        function OpenWindow() {

            //          //  window.open("NoticeBoard_design.aspx");
            //            window.open('NoticeBoard_design.aspx', null, 'height=800, width=700,left=0,top=0, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no, menubar=no');

            //            return false;
            var paramVal = "MRLink";
            window.open("NoticeBoard_design.aspx?id=" + paramVal,
                "ModalPopUp",
                "toolbar=no," +
                "scrollbars=yes," +
                "location=no," +
                "statusbar=no," +
                "menubar=no," +
                "addressbar=no," +
                "resizable=yes," +
                "width=700," +
                "height=800," +
                "left = 0," +
                "top=0"
            );

            return false;
            //window.open('NoticeBoard_design.aspx', null, 'height=500, width=900, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no, menubar=no');
        }

    </script>
    <script type="text/javascript">

        function OpenNewWindow_delay() {

            //   window.open("DoctorBirthday_View.aspx", "List", "scrollbars=true, resizable=yes,width=700,height=500");

            window.open('Delayed_Status_Multiple.aspx', null, 'height=800, width=600,left=0,top=0, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no, menubar=no');
            return false;
        }

    </script>
    <script type="text/javascript">
        function Openlicense() {
            window.open('MasterFiles/LicenceKey_View.aspx', null, '');
            return false;
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <ucl:Menu ID="menu" runat="server" />
            <asp:Panel ID="pnldivi" runat="server" BorderWidth="0" CssClass="padding">
                <table id="wrapper" width="99%" align="center" style="border-collapse: collapse; border: 1px solid black;">
                    <tr>
                        <td valign="top" width="20%" style="border: 1px solid black;">
                            <table id="tblDivision" style="width: 300px; border-collapse: collapse; height: 350px"
                                border="0" cellspacing="0" cellpadding="0" align="center">
                                <tr>
                                    <td align="center" style="height: 20px; width: 10%;">
                                        <asp:Label ID="Label8" runat="server" Text="Division Selection" ForeColor="#336277"
                                            Font-Size="Larger" Font-Bold="true" Width="230px">
                                        </asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="height: 100%; width: 15%;" valign="top">
                                        <asp:ListBox ID="dd1division" Width="100%" Height="100%" runat="server" Style="border: solid 1px black; border-collapse: collapse;"
                                            AutoPostBack="false" OnDataBound="ddldivision_DataBound"
                                            OnSelectedIndexChanged="ddldivision_OnSelectedIndexChanged"></asp:ListBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="width: 15%; height: 10px;" align="left" valign="top">
                                        <table>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="lblenter" runat="server" Font-Size="Small" ForeColor="Black" Style="text-align: left"
                                                        Text="Select division then click Enter" Width="220px" Font-Names="Verdana"></asp:Label>
                                                </td>
                                            </tr>
                                            <tr align="center">
                                                <td>
                                                    <asp:Button ID="btnSelect" runat="server" Text="Enter" BackColor="#336277" ForeColor="White" CssClass="BUTTON" Font-Bold="True"
                                                        OnClick="btnSelect_Click" />
                                                    <br />
                                                    <br />
                                                    <asp:Button ID="btndash" runat="server" Text="Enter W/O DashBoard"
                                                        BackColor="#336277" ForeColor="White" CssClass="BUTTON" Font-Bold="True" OnClick="btndash_Click" />
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </table>
                        </td>
                        <td width="85%" align="center" valign="top" style="height: 280px; border-collapse: collapse; vertical-align: top">
                            <table align="center" style="width: 100%; border-collapse: collapse;">
                                <tr>

                                    <td align="center" style="border-bottom: solid 1px; vertical-align: bottom">
                                        <span style="vertical-align: bottom">
                                            <asp:Label ID="lblimg" runat="server" Visible="false"><img src="Images/mail.gif" alt=""  /></asp:Label>
                                        </span>

                                        <a href="MasterFiles/Mails/Mail_Head.aspx" runat="server">
                                            <asp:Label ID="LnkNoMail" runat="server" Font-Size="14px" ForeColor="DarkRed" Font-Names="Verdana"
                                                Visible="false"> </asp:Label>
                                        </a>
                                        &nbsp;&nbsp;<asp:Label ID="lblNoMail" runat="server" Visible="false" Font-Size="14px" ForeColor="DarkRed"
                                            Font-Names="Verdana" Text="---No Mails Received---"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" style="border-bottom: solid 1px;">
                                        <span style="vertical-align: bottom">
                                            <asp:LinkButton runat="server" Font-Size="11px" ForeColor="DarkViolet" Font-Names="Verdana"
                                                Text="License Key" OnClientClick="return Openlicense();"></asp:LinkButton>
                                        </span>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="border-bottom: solid 1px">
                                        <br />
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" style="border-bottom: solid 1px;">
                                        <span style="vertical-align: bottom">
                                            <img src="Images/cake2.gif" alt="" width="26px" /></span>

                                        <asp:LinkButton ID="lnkDob" runat="server" Font-Size="14px" ForeColor="DarkViolet" Font-Names="Verdana"
                                            Text="Click here to View Doctor's DOB and DOW" OnClientClick="return OpenNewWindow() ;"></asp:LinkButton>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="border-top: solid 1px; border-bottom: solid 1px">
                                        <br />
                                    </td>
                                </tr>
                                <tr>
                                    <td style="border-bottom: solid 1px;" align="center">
                                        <span style="vertical-align: bottom;">
                                            <img src="Images/del.jpg" alt="" width="26px" /></span>


                                        <asp:LinkButton ID="lnkDelayed" runat="server" Font-Size="14px" ForeColor="DeepPink" Font-Names="Verdana"
                                            Text="Delayed Report Status" OnClientClick="return OpenNewWindow_delay();"></asp:LinkButton>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="border-width: 1; border-bottom: 1px; border-top: solid 1px;">
                                        <br />
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" style="border-width: 1; border-bottom: 1px; border-top: solid 1px;">
                                        <span style="vertical-align: bottom">
                                            <img src="Images/noticeboard.gif" alt="" width="26px" /></span>

                                        <asp:LinkButton ID="lnknotice" runat="server" Font-Size="14px" ForeColor="DarkGreen" Font-Names="Verdana"
                                            Text="Notice Board" OnClientClick="return OpenWindow();"></asp:LinkButton>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="border-width: 1; border-bottom: 1px; border-top: solid 1px;">
                                        <br />
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" style="border-bottom: solid 1px; vertical-align: bottom">
                                        <span style="vertical-align: bottom">
                                            <asp:Label ID="lblimg1" runat="server" Visible="false"><img src="Images/hand.gif" alt=""  /></asp:Label>
                                        </span>

                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" style="border-bottom: solid 1px; vertical-align: bottom">
                                        <img src="Images/live-chat1.png" width="160px" alt="" onclick="openOnImageClick()" />
                                    </td>
                                </tr>
                                <tr>
                                    <td style="border-width: 1; border-bottom: 1px; border-top: solid 1px; text-align: center;" rowspan="2" colspan="2">
                                        <div style="vertical-align: middle" id="rose" runat="Server" visible="true">
                                            <img src="Images/rose_front.gif" alt="" width="100px" />
                                        </div>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
            </asp:Panel>
            <br />
            <center>
                <asp:Panel ID="Panel1" runat="server" BorderWidth="1" Width="98%">
                    <table width="100%" border="1">
                        <tr>
                            <td align="center" style="background-color: #336277; height: 20px">
                                <span class="blink_me">
                                    <asp:Label ID="lblFN" runat="server" Text="Flash News" Font-Bold="true" Font-Size="12px"
                                        Font-Italic="true" ForeColor="white"></asp:Label></span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <marquee onmouseover="this.setAttribute('scrollamount', 0, 0);" onmouseout="this.setAttribute('scrollamount', 6, 0);">
 <%--<marquee onmouseover="this.stop();" onmouseout="this.start();" direction="left" scrolldelay="4" scrollamount="2" behavior="scroll">--%>
 <asp:Label ID="lblFlash" runat="Server"  style="margin-top:10px;" Width="100%" ForeColor="Brown" Font-Size="16px" Font-Names="Tahoma"  Text='<%# Eval("FN_Cont1") %>' /></marquee>
                            </td>

                        </tr>
                        <tr>
                            <td>
                                <br />
                            </td>
                        </tr>
                    </table>
                </asp:Panel>


                <asp:Panel ID="pnlhome" runat="server" BorderWidth="1" Width="98%">
                    <table>
                        <%--    <tr>
                    <td>
                        <marquee onmouseout="this.setAttribute('scrollamount', 6, 0);" 
                            onmouseover="this.setAttribute('scrollamount', 0, 0);">
                        <asp:Label ID="lblSupport" runat="Server" Font-Names="Tahoma" Font-Size="16px" 
                            ForeColor="Brown" style="margin-top:10px;" 
                            text="For Online Support Nos:- 9841737722, 9841316719, 9841266611, 9841633008 " 
                            Width="100%" />
                        </marquee>
                    </td>
                </tr>--%>
                        <tr>
                            <td align="left" width="5%" id="talk" runat="Server" visible="true">
                                <img src="Images/talk.gif" alt="" width="80px" />
                                <%--<a href="">
 <asp:Label ID="lblNotice" runat="server" Text="Notice Board" ForeColor="Blue" Font-Size="Medium" Font-Bold="true"  Font-Italic="true" Font-Names="Verdana"/></a>--%>
                            </td>
                            <td style="vertical-align: middle;" align="left">
                                <%--<asp:Label ID="lblsup" runat="server" ForeColor="Brown" Font-Size="14px" Font-Names="Tahoma"> ---> 9841737722 (Hindi,English,Gujarthi), 9841316719(Hindi,English,Tamil), 9841266611(Marathi,Hindi,English,Malayam,Telugu), 9841633008(Tamil,English)
                        </asp:Label>--%>

                                <%--<asp:Label ID="lblSupport" runat="Server" Font-Names="Tahoma" Font-Size="16px" 
                            ForeColor="Brown" style="margin-top:10px;" 
                            text="  ---> 9841737722 (Hindi,English,Gujarthi), 9841316719(Hindi,English,Tamil), 9841266611(Marathi,Hindi,English,Malayalam,Telugu), 9841633008(Tamil,English) " 
                            Width="100%" />
                                --%>
                                <asp:Label ID="lblSupport" runat="Server" Style="margin-top: 10px;" Width="100%" ForeColor="Brown" Font-Size="16px" Font-Names="Tahoma" Text='<%# Eval("TalktoUs_Text") %>' />
                            </td>
                        </tr>
                    </table>
                </asp:Panel>
            </center>
            <div class="loading" align="center">
                Loading. Please wait.<br />
                <br />
                <img src="Images/loader.gif" alt="" />
            </div>
            <table align="right">
                <tr>
                    <td>
                        <asp:Panel ID="pnlQueries" runat="server" HorizontalAlign="Right" CssClass="mar_right">
                            <asp:LinkButton ID="lnkQueries" runat="server" Text="" ForeColor="white" Font-Size="Medium" Font-Bold="true"></asp:LinkButton>

                            <asp:ModalPopupExtender ID="ModalPopupExtender1" runat="server" CancelControlID="btnCancel"
                                PopupControlID="Panel2" TargetControlID="lnkQueries" BackgroundCssClass="modalBackgroundNew">
                            </asp:ModalPopupExtender>
                            <asp:Panel ID="Panel2" runat="server" CssClass="modalPopupNew" Style="display: none">
                                <div class="header">
                                    Payment Reminder
           
                                </div>
                                <div class="body">
                                    <center>

                                        <asp:Label ID="lblprob" runat="server" Font-Underline="true" Font-Bold="true" Font-Size="Medium" Font-Names="tahoma" Text="Outstanding Payment"></asp:Label>
                                    </center>
                                    <table>

                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label11" runat="server" SkinID="lblMand" Text="Sir / Madam,"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="lblwish" runat="server" SkinID="lblMand" Text="Greetings!!"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr height="10px">
                                            <td></td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Lblfinalamt" runat="server" Font-Bold="true" ForeColor="Red" Text=""></asp:Label>

                                            </td>
                                        </tr>
                                        <tr height="10px">
                                            <td></td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label2" runat="server" SkinID="lblMand" Text="Billing Details are Given below:-"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <table width="100%" align="center">
                                                    <tbody>
                                                        <tr>
                                                            <td align="center">
                                                                <asp:GridView ID="GridViewosdeeclaration" runat="server" Width="100%" Font-Size="8pt"
                                                                    HeaderStyle-BackColor="white" HeaderStyle-CssClass="mainGrid" HeaderStyle-VerticalAlign="Middle" HeaderStyle-ForeColor="black" HorizontalAlign="Center"
                                                                    AutoGenerateColumns="false" EmptyDataText="No Records Found" GridLines="None"
                                                                    PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt">
                                                                    <HeaderStyle Font-Bold="true" />
                                                                    <PagerStyle CssClass="pgr"></PagerStyle>
                                                                    <SelectedRowStyle BackColor="BurlyWood" />
                                                                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                                                    <Columns>


                                                                        <asp:TemplateField HeaderText="SR.NO" ItemStyle-HorizontalAlign="Left">
                                                                            <ControlStyle></ControlStyle>
                                                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center"></ItemStyle>
                                                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                                                            <ItemTemplate>

                                                                                <asp:Label ID="lblSNo" runat="server" Text='<%# (GridViewosdeeclaration.PageIndex * GridViewosdeeclaration.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Bill No" ItemStyle-HorizontalAlign="Left">
                                                                            <ControlStyle></ControlStyle>
                                                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="left"></ItemStyle>
                                                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                                                            <ItemTemplate>
                                                                                <asp:Label runat="server" ID="lblno" Text='<%# Bind("invoiceNo")  %>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Amount" ItemStyle-HorizontalAlign="Left">
                                                                            <ControlStyle></ControlStyle>
                                                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="left"></ItemStyle>
                                                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                                                            <ItemTemplate>
                                                                                <asp:Label runat="server" ID="lblamt" Text='<%# Bind("invoiceAmount")  %>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>


                                                                    </Columns>
                                                                </asp:GridView>
                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                </table>


                                            </td>
                                        </tr>
                                        <tr height="10px">
                                            <td></td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label5" runat="server" ForeColor="Red" Text=""></asp:Label>
                                            </td>
                                        </tr>
                                        <tr height="10px">
                                            <td></td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label20" runat="server" SkinID="lblMand" Text="For avoiding the interruption, kindly contact Accounts Department. "></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label7" runat="server" SkinID="lblMand" Text="Mobile No : +91 - 9962229700"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label1" runat="server" SkinID="lblMand" Text="Mail ID : - accounts@saneforce.com"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr height="20px">
                                            <td></td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label9" runat="server" SkinID="lblMand" Text="Thank you."></asp:Label>
                                                <br />
                                                <asp:Label ID="Label6" runat="server" SkinID="lblMand" Text="Regards"></asp:Label>
                                                <br />
                                                <asp:Label ID="Label10" runat="server" SkinID="lblMand" Text="SANeforce.com."></asp:Label>

                                            </td>
                                        </tr>
                                    </table>

                                    <center>
                                        <asp:Button ID="btnCancel" runat="server" BackColor="LightBlue" Height="30px" Width="70px" Text="Cancel" />
                                    </center>
                                </div>
                            </asp:Panel>

                        </asp:Panel>
                    </td>
                    <td>

                        <asp:Panel ID="Panel4" runat="server" HorizontalAlign="Right" CssClass="mar_right">
                            <asp:LinkButton ID="lnkQueries1" runat="server" Text="" ForeColor="white" Font-Size="Medium" Font-Bold="true"></asp:LinkButton>

                            <asp:ModalPopupExtender ID="ModalPopupExtender2" runat="server"
                                PopupControlID="Panel3" TargetControlID="lnkQueries1" BackgroundCssClass="modalBackgroundNew">
                            </asp:ModalPopupExtender>
                            <asp:Panel ID="Panel3" runat="server" CssClass="modalPopupNew" Style="display: none">
                                <div class="header">
                                    Payment Reminder
           
                                </div>
                                <div class="body">
                                    <center>

                                        <asp:Label ID="Label21" runat="server" Font-Underline="true" Font-Bold="true" Font-Size="Medium" Font-Names="tahoma" Text="Outstanding Payment"></asp:Label>
                                    </center>
                                    <table>

                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label3" runat="server" SkinID="lblMand" Text="Sir / Madam,"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label4" runat="server" SkinID="lblMand" Text="Greetings!!"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr height="10px">
                                            <td></td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Lblfinalamt1" runat="server" ForeColor="Red" Text=""></asp:Label>

                                            </td>
                                        </tr>
                                        <tr height="10px">
                                            <td></td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label13" runat="server" SkinID="lblMand" Text="Billing Details are Given below:-"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <table width="100%" align="center">
                                                    <tbody>
                                                        <tr>
                                                            <td align="center">
                                                                <asp:GridView ID="GridViewblock" runat="server" Width="100%" Font-Size="8pt"
                                                                    HeaderStyle-BackColor="white" HeaderStyle-CssClass="mainGrid" HeaderStyle-VerticalAlign="Middle" HeaderStyle-ForeColor="black" HorizontalAlign="Center"
                                                                    AutoGenerateColumns="false" EmptyDataText="No Records Found" GridLines="None"
                                                                    PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt">
                                                                    <HeaderStyle Font-Bold="true" />
                                                                    <PagerStyle CssClass="pgr"></PagerStyle>
                                                                    <SelectedRowStyle BackColor="BurlyWood" />
                                                                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                                                    <Columns>


                                                                        <asp:TemplateField HeaderText="SR.NO" ItemStyle-HorizontalAlign="Left">
                                                                            <ControlStyle></ControlStyle>
                                                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center"></ItemStyle>
                                                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                                                            <ItemTemplate>

                                                                                <asp:Label ID="lblSNo" runat="server" Text='<%# (GridViewosdeeclaration.PageIndex * GridViewosdeeclaration.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Bill No" ItemStyle-HorizontalAlign="Left">
                                                                            <ControlStyle></ControlStyle>
                                                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="left"></ItemStyle>
                                                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                                                            <ItemTemplate>
                                                                                <asp:Label runat="server" ID="lblno" Text='<%# Bind("invoiceNo")  %>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Amount" ItemStyle-HorizontalAlign="Left">
                                                                            <ControlStyle></ControlStyle>
                                                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="left"></ItemStyle>
                                                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                                                            <ItemTemplate>
                                                                                <asp:Label runat="server" ID="lblamt" Text='<%# Bind("invoiceAmount")  %>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>


                                                                    </Columns>
                                                                </asp:GridView>
                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                </table>


                                            </td>
                                        </tr>
                                        <tr height="10px">
                                            <td></td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label14" runat="server" ForeColor="Red" Text=""></asp:Label>
                                            </td>
                                        </tr>
                                        <tr height="10px">
                                            <td></td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label12" runat="server" SkinID="lblMand" Text="For avoiding the interruption, kindly contact Accounts Department. "></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label15" runat="server" SkinID="lblMand" Text="Mobile No : +91 - 9962229700"></asp:Label>
                                            </td>
                                        </tr>

                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label16" runat="server" SkinID="lblMand" Text="Mail ID : - accounts@saneforce.com"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr height="20px">
                                            <td></td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label17" runat="server" SkinID="lblMand" Text="Thank you."></asp:Label>
                                                <br />
                                                <asp:Label ID="Label18" runat="server" SkinID="lblMand" Text="Regards"></asp:Label>
                                                <br />
                                                <asp:Label ID="Label19" runat="server" SkinID="lblMand" Text="SANeforce.com."></asp:Label>
                                            </td>
                                        </tr>

                                    </table>
                                </div>
                            </asp:Panel>

                        </asp:Panel>
                    </td>
                </tr>

            </table>
        </div>
    </form>
    <script src="assets/js/main.js" type="text/javascript"></script>
    <% if (Session["sf_type"].ToString() == "3")
        { %>
    <script src="https://sanebilling.info/JScript/sanbilling.js?v=<%= DateTime.Now.Ticks.ToString() %>" data-san-billing-divisions="<%= Session["division_code"].ToString() %>" data-san-billing-tenant-id="sanwfa"></script>
    <% } %>
</body>
</html>
