<%@ Page Language="C#" AutoEventWireup="true" CodeFile="MGR_Home.aspx.cs" Inherits="MasterFiles_MGR_MGR_Home" %>

<%@ Register Src ="~/UserControl/MGR_TP_Menu.ascx" TagName ="Menu" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manager</title>
    <style type="text/css" xml:space="preserve" class="blink">
        div.blink
        {
            text-decoration: blink;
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
    <script runat="server">

    </script>
    <style type="text/css">
        table, th, td {
    border: 1px solid black;
    border-collapse: collapse;
}
    .modal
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
  
   .TextFont
        {
            text-align: center;
            margin-top: 6px;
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
    0% { opacity: 1.0; }
    50% { opacity: 0.0; }
    100% { opacity: 1.0; }
}

@-webkit-keyframes blinker {  
    0% { opacity: 1.0; }
    50% { opacity: 0.0; }
    100% { opacity: 1.0; }
}

@keyframes blinker {  
    0% { opacity: 1.0; }
    50% { opacity: 0.0; }
    100% { opacity: 1.0; }
}



.exam #lblFN  { padding: 2em 2em 0 2em; } 
#lblFN {
 width: 130px;
 height: 70px;
 background: Red;
 -moz-border-radius: 30px / 30px;
 -webkit-border-radius: 30px / 30px;
 border-radius: 30px / 30px;padding:3px;
}
.roundCorner
{
    border-radius: 25px;
    background-color: #4F81BD;

    text-align :center;
    font-family:arial, helvetica, sans-serif;
    padding: 5px 10px 10px 10px;
    font-weight:bold;
    width:100px;
    height:30px;
} 
.modalBackgroundNew
    {
        background-color: Black;
        filter: alpha(opacity=60);
        opacity: 0.6;
    }
    .modalPopupNew
    {
        background-color: #FFFFFF;
        width: 800px;
        border: 3px solid #0DA9D0;
        padding: 0;
    }
    .modalPopupNew .header
    {
        background-color: #2FBDF1;
        height: 20px;
        color: White;
        line-height: 20px;
        text-align: center;
        font-weight: bold;
        font-size: 14px;
        font-family: Verdana;
    }
    .modalPopupNew .body
    {
    
    }
      .modalPopup
    {
        background-color: #FFFFFF;
        width: 650px;
        border: 3px solid #0DA9D0;
        border-radius: 12px;
        padding: 0;
    }
    .modalPopup .header
    {
        background-color: #2FBDF1;
        height: 30px;
        color: White;
        line-height: 30px;
        text-align: center;
        font-weight: bold;
        border-top-left-radius: 6px;
        border-top-right-radius: 6px;
    }
    .modalPopup .body
    {
        padding: 10px;
        min-height: 50px;
        text-align: center;
        font-weight: bold;
    }
    .modalPopup .footer
    {
        padding: 6px;
    }
    .modalPopup .yes, .modalPopup .no
    {
        height: 23px;
        color: White;
        line-height: 23px;
        text-align: center;
        font-weight: bold;
        cursor: pointer;
        border-radius: 4px;
    }
    .modalPopup .yes
    {
        background-color: #2FBDF1;
        border: 1px solid #0DA9D0;
    }
    .modalPopup .no
    {
        background-color: #9F9F9F;
        border: 1px solid #5C5C5C;
    }
    div { padding: 20px; }
 .btn {
     background:green;
     color:#fff;
     border: 1px solid #900;
     padding: 4px 8px;
     border-radius: 4px;
     -moz-border-radius: 4px;
     -webkit-border-radius: 4px;
     margin: 20px;
     text-transform: uppercase;
     text-decoration: none;
     font: bold 12px Verdana, sans-serif;
     text-shadow: 0 0 1px #000;
     box-shadow: 0 2px 2px #aaa;
     -moz-box-shadow: 0 2px 2px #aaa;
     -webkit-box-shadow: 0 2px 2px #aaa;}
    </style>
     <script type="text/javascript" language="javascript">
        var timer;
        jQuery(function ($) {
            timer = setTimeout(blnk, 0);
        });


        function blnk() {
            $(".blink").css({ opacity: 0 }).
         animate({ opacity: 1 }, 500, "linear").
         animate({ opacity: 0 }, 300, "linear",
         function () {
             timer = setTimeout(blnk, 0);
         });
        }
        </script>
    <script type="text/javascript" language="javascript">
        window.onload = function () {
            noBack();
        }
        function noBack() {
            window.history.forward();
        }
    </script>
    <script type="text/javascript">
        jQuery(document).ready(function () {
            jQuery("marquee").hover(function () {
                this.stop();
            }, function () {
                this.start();
            });
        });
    </script>
    <script type="text/javascript">

        function OpenNewWindow() {

            window.open('DoctorBirthday_View.aspx', null, 'height=800, width=600,left=0,top=0, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no, menubar=no');

            return false;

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

        function OpenWindow() {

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
        }

    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
         <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
        </asp:ToolkitScriptManager>
        <table width="98%" style="margin-top: 0px">
            <tr>
                <td style="width: 55%" align="center">
                    <asp:Label ID="lblActivity" runat="server" Font-Size="Large" ForeColor="Green" Font-Italic="true"
                        Font-Names="Verdana">Quick View <asp:LinkButton ID="btnshow" runat="server" CssClass="btn"><span class="blink">Detail View</span></asp:LinkButton></asp:Label>
                    <br />
                    <br />
                      <asp:ModalPopupExtender ID="ModalPopupExtender1" runat="server" CancelControlID="btnCancel"
                            PopupControlID="Panel2" TargetControlID="btnshow" BackgroundCssClass="modalBackgroundNew">
                        </asp:ModalPopupExtender>
    <asp:Panel ID="Panel2" runat="server" CssClass="modalPopup" align="center" Style="display: none">
     <div class="header">
                                Calendar Detail
                                <asp:ImageButton ID="btnCancel" runat="server" ImageUrl="~/Images/Close.gif"
                                    ImageAlign="Right" />
                            </div>
                            <div class="body">
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">

            <ContentTemplate>
        <asp:Calendar ID="CalMgrDet" runat="server" Height="400px" width="600px" BorderColor="Black" BorderWidth="1px" 
                    TodayDayStyle-BackColor="#82CAFF" NextPrevFormat="ShortMonth" SelectionMode="Day" DayHeaderStyle-Height="30px" DayHeaderStyle-Width="1px"
                    TitleStyle-BackColor="#CBE3F0" TitleStyle-ForeColor="#153E7E" OtherMonthDayStyle-ForeColor="#B4CFEC" NextPrevStyle-ForeColor="#2554C7"
                      ShowGridLines="True" 
                    >

              <DayHeaderStyle BackColor="#D9D9B3" Height="30px" ForeColor="Black" BorderStyle="Solid" Font-Italic="True"
                    Font-Size="Medium" CssClass="TextFont" BorderWidth="1" BorderColor="Black"  />
                <DayStyle BackColor="#FFFFFF" Font-Names="Adobe Kaiti Std R" BorderColor="SlateGray"
                    BorderWidth="1" Font-Bold="true" ForeColor="Red" CssClass="TextFont" />
               
                <TitleStyle BackColor="#8BA083" ForeColor="White" Height="50px"  Font-Size="Large" Font-Names="Courier New Baltic"
                    BorderColor="SlateGray" BorderWidth="1" CssClass="TextFont" />
                <TodayDayStyle Font-Size="Small" ForeColor="Red"/>
        </asp:Calendar>
    
       
           </ContentTemplate>

        </asp:UpdatePanel>
        </div>
                <%-- <asp:LinkButton ID="btnCancel" runat="server" BackColor="LightBlue" Text="Close" />--%>
    </asp:Panel>
                    <asp:Calendar ID="CalMgr" runat="server" BackColor="#FFFFCC" ForeColor="White" PrevMonthText="<img src='Images/PMonth.ico' border=0 align=top>"
                        DayNameFormat="Short" Font-Names="Book Antiqua" Font-Size="Small" Width="600px"
                        NextMonthText="<img src='Images/NMonth.ico' border=0 align=top>" ShowGridLines="True"
                        Height="250px" BorderStyle="Solid">
                        <DayHeaderStyle BackColor="#D9D9B3" ForeColor="Black" BorderStyle="Solid" Font-Italic="True"
                            Font-Size="Medium" CssClass="TextFont" BorderWidth="1" BorderColor="Black" />
                        <DayStyle BackColor="#FFFFFF" Font-Names="Adobe Kaiti Std R" BorderColor="SlateGray"
                            BorderWidth="1" Font-Bold="true" ForeColor="Red" CssClass="TextFont" />
                        <NextPrevStyle Font-Italic="true" Font-Names="Arial CE" HorizontalAlign="Center"
                            Width="15%" VerticalAlign="Middle" />
                        <OtherMonthDayStyle BackColor="White" HorizontalAlign="Center" VerticalAlign="Middle" />
                        <SelectedDayStyle BackColor="LightBlue" BorderColor="SeaGreen" HorizontalAlign="Center"
                            VerticalAlign="Middle" />
                        <SelectorStyle BackColor="DarkSeaGreen" ForeColor="Snow" Font-Names="Times New Roman Greek"
                            Font-Size="Small" BorderColor="MediumSeaGreen" BorderWidth="1" HorizontalAlign="Center"
                            VerticalAlign="Middle" />
                        <TitleStyle BackColor="#8BA083" ForeColor="White" Height="35" Font-Size="Large" Font-Names="Courier New Baltic"
                            BorderColor="SlateGray" BorderWidth="1" CssClass="TextFont" />
                        <TodayDayStyle Font-Size="Small" ForeColor="Red" />
                    </asp:Calendar>
                    <%--   <asp:Table ID="Table2" runat="server" BackColor="White" BorderStyle="Solid" Width="600px"
                        Height="230px" BorderWidth="1">
                        <asp:TableRow>
                            <asp:TableCell Width="300px" BorderWidth="1" ColumnSpan="2" HorizontalAlign="Center">
                                <span style="vertical-align: bottom">
                                    <img src="Images/noticeboard.gif" alt="" width="28px" /></span>
                                <asp:LinkButton ID="LnkNotice" runat="server" Font-Bold="true" Font-Size="14px" ForeColor="Red"
                                    Font-Italic="true" Font-Names="Verdana" Text="Notice Board" OnClientClick="return OpenWindow() ;"></asp:LinkButton>
                            </asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell Width="300px" BorderWidth="1" ColumnSpan="2" HorizontalAlign="Center">
                                <span style="vertical-align: bottom">
                                    <img src="Images/cake2.gif" alt="" width="28px" /></span>
                                <asp:LinkButton ID="LnkDoctor" runat="server" Font-Bold="true" Font-Size="14px" ForeColor="Red"
                                    Font-Italic="true" Font-Names="Verdana" Text="Doctor's DOB and DOW View" OnClientClick="return OpenNewWindow() ;"></asp:LinkButton>
                            </asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell Width="300px" BorderWidth="1" ColumnSpan="2" HorizontalAlign="Center">
                                <span style="vertical-align: bottom">
                                    <img src="Images/reject.png" alt="" width="28px" /></span>
                                <asp:LinkButton ID="lnkreject" runat="server" Font-Size="14px" ForeColor="Red" Font-Bold="true"
                                    Font-Italic="false" Font-Names="Verdana" Text="Rejection / ReEntries " OnClick="lnkreject_Click"></asp:LinkButton>
                            </asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell Width="300px" BorderWidth="1" ColumnSpan="2" HorizontalAlign="Center">
                                <span style="vertical-align: bottom">
                                    <img src="Images/File.jpg" alt="" width="28px" /></span>
                                <asp:LinkButton ID="lnkfile" runat="server" Font-Size="14px" ForeColor="Red" Font-Bold="true"
                                    OnClick="lnkfile_Click" Font-Italic="false" Font-Names="Verdana" Text="File Upload "></asp:LinkButton>
                            </asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell Width="300px" BorderWidth="1" ColumnSpan="2" HorizontalAlign="Center">
                                <span style="vertical-align: bottom;">
                                    <img src="Images/del.jpg" alt="" width="26px" /></span>
                                <asp:LinkButton ID="lnkdelay" runat="server" Font-Size="14px" ForeColor="Red" Font-Bold="true"
                                    Font-Italic="false" Font-Names="Verdana" Text="Delay Details "></asp:LinkButton>
                            </asp:TableCell>
                        </asp:TableRow>
                        
                    </asp:Table>--%>
                </td>
                <td align="center">
                    <asp:Label ID="lblSC" runat="server" Font-Size="Large" ForeColor="Green" Font-Names="Verdana"
                        Font-Italic="true">Short Cut</asp:Label>
                    <br />
                    <br />
                    <asp:Table ID="Table1" runat="server" BorderStyle="Solid" Width="550px" BackColor="White"
                        BorderWidth="1">
                        <asp:TableRow>
                            <asp:TableCell Width="200px" BorderWidth="1" HorizontalAlign="Center" >
                                <asp:Button ID="btnmain" runat="server" ForeColor="White" BackColor="#164a96" CssClass="roundCorner"
                                     Width="220px" Text="Go to Main Page" OnClick="btnmain_Click" />
                            </asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="200px" HorizontalAlign="Center">
                                <asp:LinkButton ID="btn_shrtcut" CssClass="blink_me TextFont" Text="Show Chart" Font-Bold="true"
                                    ForeColor="red" runat="server" OnClick="btn_shrtcut_Click" />
                            </asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell BorderWidth="1" Width="200px" HorizontalAlign="Center">
                                <asp:Button ID="btntp" runat="server" Visible="false" BackColor="#164a96" CssClass="roundCorner"
                                    ForeColor="White" Width="150px" Text="TP Entry" OnClick="btntp_Click" /></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="200px" HorizontalAlign="Center">
                                <asp:Button ID="btnview" Width="150px" runat="server" BackColor="#164a96" CssClass="roundCorner"
                                    ForeColor="White" Text="TP View" OnClick="btnview_Click" /></asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell BorderWidth="1" Width="200px" HorizontalAlign="Center">
                                <asp:Button ID="btnDCR" runat="server"  Visible="false" BackColor="#164a96" CssClass="roundCorner"
                                    Width="150px" ForeColor="White" Text="DCR Entry" OnClick="btndcr_Click" /></asp:TableCell>
                            <asp:TableCell BorderWidth="1" Width="200px" HorizontalAlign="Center">
                                <asp:Button ID="btnDCRView" runat="server" ForeColor="White" BackColor="#164a96" CssClass="roundCorner"
                                    Width="150px" Text="DCR View" OnClick="btndcrview_Click" /></asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell BorderWidth="1" Width="200px" HorizontalAlign="Center">
                                 <asp:Button ID="btnTerr" runat="server" Visible="false" BackColor="#F5C4F2" CssClass="roundCorner"
                                    PostBackUrl="~/MasterFiles/MR/RptAutoExpense_MGR_RM_Script.aspx" Width="150px" Text="Expense Entry" />
                                     <asp:Button ID="btnTerr123" runat="server" Visible="false" ForeColor="White" BackColor="#164a96" CssClass="roundCorner"
                                    PostBackUrl="~/MasterFiles/MGR/RptAutoExpense_Mgr.aspx" Width="150px" Text="Expense Entry" />
                                 <asp:Button ID="btnmgrman" runat="server" Visible="false" ForeColor="White" BackColor="#164a96" CssClass="roundCorner"
                                    PostBackUrl="~/MasterFiles/MGR/RptAutoExpense_Mgr_old.aspx" Width="150px" Text="Expense Entry" />
                                     <asp:Button ID="btnTerr456" runat="server" Visible="false" ForeColor="White" BackColor="#164a96" CssClass="roundCorner"
                                    PostBackUrl="~/MasterFiles/MGR/RptAutoExpense_Mgr_RM_Script.aspx" Width="150px" Text="Expense Entry" />
                                    </asp:TableCell>
                                    
                            <asp:TableCell BorderWidth="1" Width="200px" HorizontalAlign="Center">
                                <asp:Button ID="btnautovw" runat="server" ForeColor="White" BackColor="#164a96" CssClass="roundCorner" Visible="false"
                                    PostBackUrl="~/MasterFiles/Reports/rptAutoexpense_Approve_View.aspx" Width="150px"
                                    Text="Expense View" />
                                <asp:Button ID="btnweekvw" runat="server" ForeColor="White" BackColor="#164a96" CssClass="roundCorner" Visible="false"
                                    PostBackUrl="~/MasterFiles/Reports/rptAutoexpense_Approve_View_Week.aspx" Width="150px"
                                    Text="Expense View" />

                            </asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell BorderWidth="1" Width="200px" HorizontalAlign="Center">
                                <asp:Button ID="btnmail" runat="server" ForeColor="White" BackColor="#164a96" CssClass="roundCorner"
                                    Width="150px" Text="Internal Mail Box" OnClick="btnmail_Click" /></asp:TableCell>
                            <asp:TableCell Width="200px" BorderWidth="1" HorizontalAlign="Center">
<br />
                            </asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell Width="300px" BorderWidth="1" HorizontalAlign="Center">
                                <span style="vertical-align: bottom">
                                    <img src="Images/noticeboard.gif" alt="" width="28px" /></span>
                                <asp:LinkButton ID="LnkNotice" runat="server" Font-Bold="true" Font-Size="14px" ForeColor="Red"
                                    Font-Italic="true" Font-Names="Verdana" Text="Notice Board" OnClientClick="return OpenWindow() ;"></asp:LinkButton>
                            </asp:TableCell>
                            <asp:TableCell Width="300px" BorderWidth="1" HorizontalAlign="Center">
                                <span style="vertical-align: bottom">
                                    <img src="Images/cake2.gif" alt="" width="28px" /></span>
                                <asp:LinkButton ID="LnkDoctor" runat="server" Font-Bold="true" Font-Size="14px" ForeColor="Red"
                                    Font-Italic="true" Font-Names="Verdana" Text="Doctor's DOB and DOW View" OnClientClick="return OpenNewWindow() ;"></asp:LinkButton>
                            </asp:TableCell>
                        </asp:TableRow>
                        <asp:TableRow>
                            <asp:TableCell Width="300px" BorderWidth="1" HorizontalAlign="Center">
                                <span style="vertical-align: bottom">
                                    <img src="Images/reject.png" alt="" width="28px" /></span>
                                <asp:LinkButton ID="lnkreject" runat="server" Font-Size="14px" ForeColor="Red" Font-Bold="true"
                                    Font-Italic="false" Font-Names="Verdana" Text="Rejection / ReEntries " OnClick="lnkreject_Click"></asp:LinkButton>
                            </asp:TableCell>
                            <asp:TableCell Width="300px" BorderWidth="1" HorizontalAlign="Center">
                                <span style="vertical-align: bottom;">
                                    <img src="Images/del.jpg" alt="" width="26px" /></span>
                                <asp:LinkButton ID="lnkdelay" runat="server" Font-Size="14px" ForeColor="Red" Font-Bold="true"
                                    Font-Italic="false" Font-Names="Verdana" Text="Delay Details "  OnClientClick="return OpenNewWindow_delay();"></asp:LinkButton>
                            </asp:TableCell>
                        </asp:TableRow>
                    </asp:Table>
                </td>
            </tr>
        </table>
        <br />
        <br />
        <%-- <marquee scrollamount="15" direction="up" behavior="alternate"><marquee scrollamount="15" direction="right" behavior="alternate"></marquee></marquee>--%>
        <center>
            <asp:Panel ID="pnlhome" runat="server" BorderWidth="1" Width="90%">
                <table width="100%" border="1">
                    <tr>
                        <td align="center" style="background-color: #8BA083; height: 20px">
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
                </table>
            </asp:Panel>
            <asp:Panel ID="Panel1" runat="server" BorderWidth="1" Width="90%">
                <table>
                    <tr>
                        <td align="left" width="5%">
                            <img src="Images/talk.gif" alt="" width="80px" />
                            <%--<a href="">
 <asp:Label ID="lblNotice" runat="server" Text="Notice Board" ForeColor="Blue" Font-Size="Medium" Font-Bold="true"  Font-Italic="true" Font-Names="Verdana"/></a>--%>
                        </td>
                        <td style="vertical-align: middle" align="left">
                            <asp:Label ID="lblsup" runat="server" ForeColor="Brown" Font-Size="14px" Font-Names="Tahoma"
                                Text='<%# Eval("TalktoUs_Text") %>'> 
                            </asp:Label>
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
    </div>
    </form>
</body>
</html>
