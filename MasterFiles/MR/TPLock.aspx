<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TPLock.aspx.cs" Inherits="MasterFiles_MR_TPLock" %>



<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title></title>
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
    <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />
    <link type="text/css" rel="stylesheet" href="../../css/MR.css" />
    <link href="../../css/stylesheet.css" rel="stylesheet" type="text/css" />
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <link href="../../JScript/DateJs/AlertCSS.css" rel="stylesheet" type="text/css" />
    <script src="../../JScript/DateJs/ValidationAlertJs.js" type="text/javascript"></script>
    <script src="https://code.jquery.com/jquery-2.2.3.min.js"></script>
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.9.1/jquery.min.js"></script>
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
    <script type="text/javascript">
        $(window).load(function () {
            // Animate loader off screen
            googleTranslateElementInit();
            document.getElementById('lbltoLang').innerHTML = $('#hdnwrktype').val();


        });
    </script>
    <style type="text/css">
        .Color {
            background: yellow;
        }


        .modalPopupNew {
            background-color: #FFFFFF;
            width: 350px;
            border: 3px solid #0DA9D0;
            padding: 0;
        }

        .modalBackgroundNew {
            background-color: Black;
            filter: alpha(opacity=60);
            opacity: 0.6;
        }

        .modalBackground {
            background-color: Black;
            width: 200px;
            height: 500px;
        }

        .modalPopup {
            background-color: #FFFFFF;
            width: 200px;
            height: 500px;
            border: 3px solid #0DA9D0;
            border-radius: 12px;
            padding: 0;
        }

        .ques {
            width: 100%;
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

        .blink {
            animation: blink-animation 1s steps(5, start) infinite;
            -webkit-animation: blink-animation 1s steps(5, start) infinite;
        }

        @keyframes blink-animation {
            to {
                visibility: hidden;
            }
        }

        @-webkit-keyframes blink-animation {
            to {
                visibility: hidden;
            }
        }
    </style>

    <script type="text/javascript">
        function Draftsave() {


            var confirm_value = document.createElement("INPUT");
            confirm_value.type = "hidden";
            confirm_value.name = "confirm_value";
            if (confirm("Do you want to Save as a Draft ?")) {
                confirm_value.value = "Yes";
            }
            else {
                confirm_value.value = "No";
                return false;
            }

        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Panel runat="server" ID="tpmsglock">
                <br />
                <asp:Button runat="server" ID="btnbck" CssClass="BUTTON" Width="85px" Height="26px" Text="BACK" Style="float: right" OnClick="btnbck_Click" />
                <div align="center">
                    <br />
                    <table id="Table1" runat="server" align="center">
                        <tr>
                            <td>
                                <asp:Label ID="lbltour" runat="server" Text="Tour Plan for the Month of " Font-Size="Medium"
                                    ForeColor="Green" Font-Names="Verdana"></asp:Label>
                            </td>
                        </tr>
                    </table>
                    <br />
                    <table width="65%" align="center" runat="server" id="Table2">
                        <tr>
                            <td align="left">
                                <asp:Label ID="lblf" Text="Filed Force Name :" runat="server" SkinID="lblMand"></asp:Label>
                                <asp:Label ID="lblf1" runat="server" Font-Names="Verdana" ForeColor="#A0522D"
                                    Font-Bold="true"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:Label ID="lble" Text="Employee Id :" runat="server" SkinID="lblMand"></asp:Label>
                                <asp:Label ID="lble1" runat="server" SkinID="lblMand" Font-Bold="true"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:Label ID="lbld" Text="DOJ :" runat="server" SkinID="lblMand"></asp:Label>
                                <asp:Label ID="lbld1" runat="server" SkinID="lblMand" Font-Bold="true"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:Label ID="lblr" Text="Reporting To :" runat="server" SkinID="lblMand"></asp:Label>
                                <asp:Label ID="lblr1" runat="server" SkinID="lblMand" Font-Bold="true"></asp:Label>
                            </td>
                        </tr>
                    </table>
                    <br />
                    <br />
                    <asp:Label ID="lblmsg" runat="server" Text="TP should be approve from App only... " Font-Size="Medium" Visible="false"
                        ForeColor="Red" Font-Names="Verdana"></asp:Label>
                    <asp:Button runat="server" CssClass="BUTTON" Width="175px" Height="26px" ID="btnAppRej" Text="Click Here to Approve/reject" OnClick="btnAppRej_Click" />
                    <br />
                    <div runat="server" id="tpdiv" visible="false">
                        <center>
                            <table   align="center" runat="server">
                                <tr>
                                    <td>
                                        <div class="designation-reactivation-table-area clearfix" style="width: 950px">
                                            <div class="display-table clearfix">
                                                <div class="table-responsive ">
                                                    <%-- gridheight--%>
                                                    <%-- <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                                    <ContentTemplate>--%>
                                                    <asp:GridView ID="grdTPview" runat="server" Width="100%" HorizontalAlign="Center" AutoGenerateColumns="false"
                                                        GridLines="None" CssClass="mGridImg" AlternatingRowStyle-CssClass="alt">
                                                        <HeaderStyle Font-Bold="False" />
                                                        <PagerStyle CssClass="pgr"></PagerStyle>
                                                        <SelectedRowStyle BackColor="BurlyWood" />
                                                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                                        <Columns>

                                                            <asp:TemplateField HeaderText="#">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>

                                                            <asp:TemplateField HeaderText="Date" HeaderStyle-HorizontalAlign="Center">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lblDate" runat="server" Text='<%#  Eval("TP_Date") %>' Width="50px"></asp:Label>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>

                                                            <asp:TemplateField HeaderText="Day" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lblDay" runat="server" Text='<%#  Eval("TP_Day") %>' Width="60px"></asp:Label>
                                                                </ItemTemplate>
                                                                <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                                            </asp:TemplateField>

                                                            <asp:TemplateField HeaderText="Work Type" HeaderStyle-HorizontalAlign="Center">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lblWork" runat="server" Text='<%#  Eval("Work") %>' Width="60px"></asp:Label>
                                                                </ItemTemplate>
                                                                <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                                            </asp:TemplateField>

                                                            <asp:TemplateField HeaderText="Route Plan 1" HeaderStyle-HorizontalAlign="Center">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lblTerr" runat="server" Text='<%#  Eval("Territory") %>' Width="60px"></asp:Label>
                                                                </ItemTemplate>
                                                                <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                                            </asp:TemplateField>

                                                            <asp:TemplateField HeaderText="Dr Name" HeaderStyle-HorizontalAlign="Center">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lbldr_name" runat="server" Text='<%#  Eval("dr_name") %>' Width="60px"></asp:Label>
                                                                </ItemTemplate>
                                                                <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                                            </asp:TemplateField>

                                                            <asp:TemplateField HeaderText="Objective" HeaderStyle-HorizontalAlign="Center">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lblObjective" runat="server" Text='<%#  Eval("Objective") %>' Width="60px"></asp:Label>
                                                                </ItemTemplate>
                                                                <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                                            </asp:TemplateField>

                                                        </Columns>
                                                    </asp:GridView>
                                                    <%-- </ContentTemplate>
                                                                </asp:UpdatePanel>--%>
                                                </div>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                                <tr><td></td></tr> 
                                <tr><td><br /></td></tr> 
                                <tr>
                                    <td align="center">


                                        <asp:Button ID="btnApprove"  CssClass="BUTTON" Width="80px" Height="26px"  runat="server" Text="Approve" OnClick="btnApprove_Click" />
                                        &nbsp; 
                        <asp:Button ID="btnReject"   CssClass="BUTTON" Width="80px" Height="26px"   runat="server" Text="Reject" OnClick="btnReject_Click" />


                                    </td>
                                </tr>
                                <tr>
                                    <td align="center">
                                        <asp:Label ID="lblReject" Text="Rejection reason :" runat="server" SkinID="lblMand" Visible="false"></asp:Label>
                                        &nbsp;&nbsp;
                                                     <asp:TextBox ID="txtReason" Width="400" Height="45" Visible="false" TextMode="MultiLine"
                                                         runat="server"></asp:TextBox>
                                        <asp:Button ID="btnSendBack"  CssClass="BUTTON" Height="26px"  Width="140px" runat="server" Visible="false"
                                            Text="Send for ReEntry" OnClick="btnSendBack_Click" />
                                    </td>
                                </tr>
                            </table>
                        </center>
                    </div>

                </div>
            </asp:Panel>
        </div>
    </form>
</body>
</html>
