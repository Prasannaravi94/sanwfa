<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AdminSetup.aspx.cs" Inherits="MasterFiles_AdminSetup" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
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
            border: 5px solid #5f9ea0;
            border-radius: 8px;
        }

        .box1 {
            background: #FFFFFF;
            border: 2px solid #5f9ea0;
            border-radius: 8px;
        }

        .tableHead {
            background: #e0f3ff;
            color: black;
            border-style: solid;
            border-width: 1px;
            border-color: #a2cd5a;
        }

        .break {
            height: 10px;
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
        function validate() {
            var flag = true;
            var dropdowns = new Array(); //Create array to hold all the dropdown lists.
            var gridview = document.getElementById('<%=grdtp_setup.ClientID %>'); //GridView1 is the id of ur gridview.
            dropdowns = gridview.getElementsByTagName('select'); //Get all dropdown lists contained in GridView1.
            var RB1 = document.getElementById("<%=rdoDCRTP.ClientID%>");

            if (!RB1.checked) {
            }
            else {
                for (var i = 0; i < dropdowns.length; i++) {
                    if (dropdowns.item(i).value == '-1') //If dropdown has no selected value
                    {
                        flag = false;
                        break; //break the loop as there is no need to check further.
                    }
                }
                if (!flag) {
                    alert('Select Tour Plan between days');
                }
                return flag;
            }
        }
    </script>

    <script type="text/javascript">
        function HidePopup1() {

            var mpu = $find('txtDesig_PopupControlExtender');
            mpu.hide();
        }
    </script>
    <script type="text/javascript">
        function HidePopup1() {

            var mpu = $find('txtDesig_v_PopupControlExtender');
            mpu.hide();
        }
    </script>


    <script type="text/javascript">
        $(function () {
            $("[id*=btnSubmit]").click(function () {
                var checked_radio = $("[id*=rdoprd_priority] input:checked");
                var value = checked_radio.val();
                if (value == '1') {
                    if ($("#txtprdrange").val() == '') {
                        createCustomAlert('Enter No. of Priorities ');
                        $('#txtprdrange').focus();
                        return false;
                    }

                }
            });
        });
    </script>

</head>
<body>
    <form id="form1" runat="server">
        <div>
            <ucl:Menu ID="menu1" runat="server" />

            <center>
                <table align="center">
                    <tr align="center">
                        <td align="center">
                            <span runat="server" id="levelset" style="font-weight: bold; text-decoration: underline; border-style: none; font-family: Verdana; font-size: 14px; border-color: #E0E0E0; color: #8A2EE6">Base Level S<asp:LinkButton ID="lnk" ForeColor="#8A2EE6" runat="server" Text="e" OnClick="lnk_Click"></asp:LinkButton>tup</span>
                        </td>
                    </tr>
                </table>
            </center>
            <br />
            <br />
            <%--     <asp:UpdatePanel ID="updateP" runat="server">
                <ContentTemplate>--%>
            <table border="1" width="90%" align="center" style="margin-left: 7%" class="box">
                <tr>
                    <td width="48%" class="tableHead">
                        <br />
                        <table border="1" width="100%">
                            <tr>
                                <td>
                                    <asp:Label ID="Label1" runat="server" Text="PLAN SETUP" Font-Underline="True" Width="48%" BackColor="skyblue" ForeColor="Red"
                                        Font-Bold="True" Font-Names="Arial" Font-Size="14px"> </asp:Label>
                                </td>
                            </tr>
                            <tr class="spc">
                                <td class="spc">
                                    <asp:Label ID="Label2" runat="server" Text="Doctor with Multiple Plan(s) Allowed "
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdoMultiDRYes" runat="server" Enabled="false" Text="Yes" Font-Bold="true" GroupName="MultiDR" />
                                    <asp:RadioButton ID="rdoMultiDRNo" runat="server" Text="No" Enabled="false" Font-Bold="true" GroupName="MultiDR" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="lblWorkAreaName" runat="server" Text="Working Area Name" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddlWorkingAreaList" SkinID="ddlRequired" runat="server">
                                        <%--      <asp:ListItem Value="0">---Select---</asp:ListItem>
                                <asp:ListItem Value="1">Std. Daywise Plan</asp:ListItem>
                                <asp:ListItem Value="2">Std. Work Plan</asp:ListItem>
                                <asp:ListItem Value="3">Route Plan</asp:ListItem>
                                <asp:ListItem Value="4">Patches</asp:ListItem>
                                <asp:ListItem Value="5">Territory</asp:ListItem>
                                <asp:ListItem Value="6">Clusters</asp:ListItem>
                                <asp:ListItem Value="7">Sub Area</asp:ListItem>
                                <asp:ListItem Value="8">Permanent Journey Plan</asp:ListItem>--%>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="lblNoofTourPlan" runat="server" Text="No.of Tour Plan view" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtNoofTourPlan" runat="server" MaxLength="3" Width="40"
                                        SkinID="MandTxtBox"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td></td>
                            </tr>
                            <tr>
                                <td>
                                    <span runat="server" id="Span1" style="font-weight: bold; border-color: #FF0000; color: Red">
                                        <asp:Label ID="Label3" runat="server" Text="DCR SETUP" Font-Underline="True" Font-Bold="True" Width="48%" BackColor="SkyBlue"
                                            Font-Names="Arial" Font-Size="14px"> </asp:Label>
                                    </span>
                                </td>
                            </tr>
                            <%--          <tr>
                            <td class="spc">
                                <asp:RadioButton ID="rdoDCRTP" runat="server" Text="Tour Plan Based DCR" AutoPostBack="true" GroupName="TP" />
                            </td>
                        </tr>

                        <tr>
                            <td colspan="2" align="center">
                                <asp:UpdatePanel ID="updpnlDesign" runat="server">
                                    <ContentTemplate>
                                        <asp:GridView ID="gvDesignation" runat="server" AutoGenerateColumns="False" Width="55%"
                                            CellPadding="2" CellSpacing="2" GridLines="None" Font-Names="Arial">
                                            <Columns>
                                            <asp:TemplateField >
                                                 <ItemTemplate >
                                                    <asp:Label ID="appr" runat ="server" text ="Approval Needed for"  Font-Names="Arial" ></asp:Label>
                                                 </ItemTemplate>
                                            </asp:TemplateField>
                                                <asp:TemplateField>
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblDesignation" runat="server" Font-Bold="true" ForeColor ="#8B0000"  Text='<% #Eval("Designation_Short_Name") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderStyle-Width="1%" ItemStyle-HorizontalAlign="center">
                                                    <ItemTemplate>
                                                        <asp:CheckBox ID="chkId" Text="  Yes"  Font-Bold="true"  Width="40px" runat="server" Style="margin-left: 40px"
                                                            AutoPostBack="true" OnCheckedChanged="chkId_OnCheckedChanged" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField ItemStyle-Width="20px">
                                                    <ItemTemplate>
                                                        <asp:CheckBox ID="chkNo" Text="  No"  Font-Bold="true"  Width="40px" runat="server" AutoPostBack="true"
                                                            OnCheckedChanged="chkNo_OnCheckedChanged" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </td>
                        </tr>
                        <tr>
                            <td class="spc">
                                <asp:RadioButton ID="rdoDCRWTP" runat="server" AutoPostBack="true" Text="Without Tour Plan Based DCR"
                                    GroupName="TP" />
                            </td>
                        </tr>--%>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label4" runat="server" Text="No.of Listed Doctors Allowed For DCR Entry"
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtDRAllow" runat="server" MaxLength="3" Width="40" SkinID="MandTxtBox"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label5" runat="server" Text="No.of "
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                    <asp:Label ID="lblchm" runat="server" Text=""
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                    <asp:Label ID="Label48" runat="server" Text=" Allowed For DCR Entry"
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtChemAllow" runat="server" MaxLength="3" Width="40" SkinID="MandTxtBox"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label24" runat="server" Text="No.of "
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                    <asp:Label ID="lblstk" runat="server" Text=""
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                    <asp:Label ID="Label49" runat="server" Text=" Allowed For DCR Entry"
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtStkAllow" runat="server" MaxLength="3" Width="40" SkinID="MandTxtBox"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label6" runat="server" Text="No.of UnListed Doctors Allowed For DCR Entry"
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtUNLAllow" runat="server" MaxLength="3" Width="40" SkinID="MandTxtBox"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label15" runat="server" Text="No.of Hospitals Allowed For DCR Entry"
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtHosAllow" runat="server" MaxLength="3" Width="40" SkinID="MandTxtBox"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label7" runat="server" Text="Doctors listing display in DCR Entry"
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td></td>
                                <td>
                                    <asp:RadioButton ID="rdoDCRNone" runat="server" Text="None" GroupName="DCREntry"
                                        Checked="true" />
                                </td>
                            </tr>
                            <tr>
                                <td></td>
                                <td>
                                    <asp:RadioButton ID="rdoDCRSVLNo" runat="server" Text="SVL No" GroupName="DCREntry" />
                                </td>
                            </tr>
                            <tr>
                                <td></td>
                                <td>
                                    <asp:RadioButton ID="rdoDCRSpeciality" runat="server" Text="Speciality" GroupName="DCREntry" />
                                </td>
                            </tr>
                            <tr>
                                <td></td>
                                <td>
                                    <asp:RadioButton ID="rdoDCRCategory" runat="server" Text="Category" GroupName="DCREntry" />
                                </td>
                            </tr>
                            <tr>
                                <td></td>
                                <td>
                                    <asp:RadioButton ID="rdoClass" runat="server" Text="Class" GroupName="DCREntry" />
                                </td>
                            </tr>
                            <tr>
                                <td></td>
                                <td>
                                    <asp:RadioButton ID="rdoCampaign" runat="server" Visible="false" Text="Campaign"
                                        GroupName="DCREntry" />
                                </td>
                            </tr>

                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblDrpatches" runat="server" Text="Display Patchwise Doctors in DCR"
                                        Font-Names="Arial" Font-Size="12px"></asp:Label>
                                </td>
                                <td align="left">

                                    <asp:RadioButtonList ID="rdoDrPatch" runat="server" RepeatDirection="Horizontal"
                                        Font-Bold="true">
                                        <asp:ListItem Value="1">Yes</asp:ListItem>
                                        <asp:ListItem Value="0">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>
                            </tr>

                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label39" runat="server" Text="Selection in DCR - Listed Doctor as Mandatory" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td align="left">
                                    <asp:RadioButtonList ID="rdodcrDr" runat="server" RepeatDirection="Horizontal"
                                        Font-Bold="true">
                                        <asp:ListItem Value="1">Yes</asp:ListItem>
                                        <asp:ListItem Value="0">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>

                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>

                            <tr>
                                <td>
                                    <span runat="server" id="Span2" style="font-weight: bold; border-color: #FF0000; color: Red">
                                        <asp:Label ID="Label33" runat="server" Text="DCR Approval System" Font-Underline="True"
                                            Font-Bold="True" Font-Names="Arial" Font-Size="12px" Width="48%" BackColor="skyblue"> </asp:Label>
                                    </span>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:RadioButton ID="rdoAprYes" runat="server" Text="Needed" GroupName="APRVL" />
                                    <asp:RadioButton ID="rdoAprNo" runat="server" Text="Not Needed" GroupName="APRVL" />
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <%--<td>
                                 <span runat="server" id="Span3" style="font-weight:bold;  border-color:#FF0000; color :Red">
                                <asp:Label ID="Label27" runat="server" Text="DCR Delayed System" Font-Underline="True"
                                    Font-Bold="True" Font-Names="Arial" Font-Size="12px" Width ="48%" BackColor="skyblue"> </asp:Label>
                                </span>
                            </td>--%>

                                <td>
                                    <span runat="server" id="Span3" style="font-weight: bold; text-decoration: underline; background-color: skyblue; border-style: none; font-family: Arial; font-size: 12px; border-color: #E0E0E0; color: red">DCR Del<asp:LinkButton ID="LinkButton1" ForeColor="red" runat="server" Text="a" OnClick="LinkButton1_Click"></asp:LinkButton>yed System</span>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:RadioButton ID="rdoDlyYes" runat="server" Text="Needed" GroupName="DLY" />
                                    <asp:RadioButton ID="rdoDlyNo" runat="server" Text="Not Needed" GroupName="DLY" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label29" runat="server" Text="Week Off / Holiday Calculated in Delayed" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdoDlyHoliday" runat="server" Font-Bold="true" Text="Yes" GroupName="DLYHLD" />
                                    <asp:RadioButton ID="rdoDlyHolidayNo" runat="server" Font-Bold="true" Text="No" GroupName="DLYHLD" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label28" runat="server" Text="No.of Days Allowed For Delay" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtNoDaysDly" runat="server" MaxLength="3" Width="40" SkinID="MandTxtBox"></asp:TextBox>
                                </td>
                            </tr>


                            <tr>
                                <td>
                                    <span runat="server" id="Span10" style="font-weight: bold; border-color: #FF0000; color: Red">
                                        <asp:Label ID="Label38" runat="server" Text="Total Lock System Needed" Font-Underline="True" Visible="false"
                                            Font-Bold="True" Font-Names="Arial" Font-Size="12px" Width="48%" BackColor="skyblue"> </asp:Label>
                                    </span>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:RadioButton ID="rdolock_yes" runat="server" Text="Yes" Visible="false" GroupName="DLYT" />
                                    <asp:RadioButton ID="rdolock_no" runat="server" Text="No" Visible="false" GroupName="DLYT" />
                                </td>
                            </tr>

                            <%-- <tr>
                            <td class="spc">
                                <asp:Label ID="Label39" runat="server" Text="For MR" Visible="false"  Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:TextBox ID="TextBox1" runat="server" MaxLength="3" Visible="false"  Width="40" SkinID="MandTxtBox"></asp:TextBox>
                            </td>
                        </tr>--%>

                            <%--  <tr>
                            <td class="spc">
                                <asp:Label ID="Label40" runat="server" Text="Week Off / Holiday Calculated in Delayed" Visible="false"  Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:TextBox ID="TextBox2" runat="server" MaxLength="3" Width="40" Visible="false"  SkinID="MandTxtBox"></asp:TextBox>
                            </td>
                        </tr>--%>

                            <tr>
                                <td class="spc">
                                    <asp:Label ID="lbllock_timelimit" runat="server" Text="Days Limit for Submitting their DCR Entry" Font-Names="Arial" Visible="false"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtlock_timelimit" runat="server" MaxLength="3" Width="40" onkeypress="CheckNumeric(event);" Visible="false" SkinID="MandTxtBox"></asp:TextBox>
                                    <asp:Button ID="btnlockdays" runat="server" Text="Save" CssClass="BUTTON" Width="50px" Height="25px" OnClick="btnlockdays_Click" Visible="false" />
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td>
                                    <span runat="server" id="Span4" style="font-weight: bold; border-color: #FF0000; color: Red">
                                        <asp:Label ID="Label30" runat="server" Text="DCR Auto Post" Font-Underline="True" Font-Bold="True"
                                            Font-Names="Arial" Font-Size="12px" Width="48%" BackColor="skyblue"> </asp:Label>
                                    </span>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label31" runat="server" Text="Holiday" Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdoAutoHldYes" runat="server" Font-Bold="true" Text="Yes" GroupName="APHLD" />
                                    <asp:RadioButton ID="rdoAutoHldNo" runat="server" Font-Bold="true" Text="No" GroupName="APHLD" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label32" runat="server" Text="Week Off" Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdoAutoSunYes" runat="server" Font-Bold="true" Text="Yes" GroupName="APSun" />
                                    <asp:RadioButton ID="rdoAutoSunNo" runat="server" Font-Bold="true" Text="No" GroupName="APSun" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <span runat="server" id="Span11" style="font-weight: bold; border-color: #FF0000; color: Red">
                                        <asp:Label ID="Label42" runat="server" Text="DCR Based on TP" Font-Underline="True"
                                            Font-Bold="True" Font-Names="Arial" Font-Size="12px" Width="48%" BackColor="skyblue"> </asp:Label>
                                    </span>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc" align="left">
                                    <asp:Label ID="lbltpbas" runat="server" Text="TP Based DCR" Font-Names="Arial" Font-Size="12px"></asp:Label>
                                </td>
                                <td align="left">
                                    <asp:RadioButtonList ID="rdoTpBas" runat="server" RepeatDirection="Horizontal" Font-Bold="true">
                                        <asp:ListItem Value="1">Yes</asp:ListItem>
                                        <asp:ListItem Value="0">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label44" runat="server" Text="TP Based DCR with Deviation Reason"
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td align="left">
                                    <asp:RadioButtonList ID="rdoTPdevia" runat="server" RepeatDirection="Horizontal"
                                        Font-Bold="true">
                                        <asp:ListItem Value="1">Yes</asp:ListItem>
                                        <asp:ListItem Value="0">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label43" runat="server" Text="TP Based DCR with Manager Approval Needed"
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td align="left">
                                    <asp:RadioButtonList ID="rdotpdcr_appr" runat="server" RepeatDirection="Horizontal"
                                        Font-Bold="true">
                                        <asp:ListItem Value="1">Yes</asp:ListItem>
                                        <asp:ListItem Value="0">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>
                            </tr>
                        </table>
                    </td>
                    <td class="tableHead">
                        <br />
                        <table border="1" width="80%">
                            <tr>
                                <td>
                                    <span runat="server" id="Span5" style="font-weight: bold; border-color: #FF0000; color: Red">
                                        <asp:Label ID="Label8" runat="server" Text="DCR - ENTRY SETUP" Font-Bold="true"
                                            Font-Underline="True" Font-Names="Arial" Font-Size="14px" Width="60%" BackColor="skyblue"> </asp:Label>
                                    </span>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label9" runat="server" Text="No.of Characters Allowed For Remarks"
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtFFRemarks" runat="server" SkinID="MandTxtBox" Width="40"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label10" runat="server" Text="Maximum Product Selection Allowed For DCR Entry"
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtFFProd" runat="server" SkinID="MandTxtBox" Width="40"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label26" runat="server" Text="No. of Products Selection Mandatory For DCR Entry" Width="300px"
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtMaxProd" runat="server" SkinID="MandTxtBox" Width="40"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label11" runat="server" Text="Remove Session in DCR Entry" Font-Names="Arial" Visible="false"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdoFFDCRYes" runat="server" Font-Bold="true" Text="Yes" Visible="false" GroupName="DCREntryFF" />
                                    <asp:RadioButton ID="rdoFFDCRNo" runat="server" Font-Bold="true" Text="No" Visible="false" GroupName="DCREntryFF" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label12" runat="server" Text="Remove Time in DCR Entry" Visible="false" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdoFFDCRTimeYes" runat="server" Font-Bold="true" Visible="false" Text="Yes" GroupName="DCREntryFFTime" />
                                    <asp:RadioButton ID="rdoFFDCRTimeNo" runat="server" Font-Bold="true" Visible="false" Text="No" GroupName="DCREntryFFTime" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label17" runat="server" Text="Is Session Mandatory in DCR Entry" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdoSessMYes" runat="server" Font-Bold="true" Text="Yes" GroupName="DCREntrySessM" />
                                    <asp:RadioButton ID="rdoSessMNo" runat="server" Font-Bold="true" Text="No" GroupName="DCREntrySessM" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label25" runat="server" Text="Is Time Mandatory in DCR Entry" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdoTimeMYes" runat="server" Font-Bold="true" Text="Yes" GroupName="DCREntryTimeM" />
                                    <asp:RadioButton ID="rdoTimeMNo" runat="server" Font-Bold="true" Text="No" GroupName="DCREntryTimeM" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label13" runat="server" Text="After Product Selection Qty Value 0"
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdoFFDCRQtyYes" runat="server" Font-Bold="true" Text="Yes" GroupName="DCREntryFFQty" />
                                    <asp:RadioButton ID="rdoFFDCRQtyNo" runat="server" Font-Bold="true" Text="No" GroupName="DCREntryFFQty" />
                                </td>
                            </tr>

                            <tr>
                                <td class="spc">
                                    <asp:Label ID="lblprdfeed" runat="server" Text="Productwise Feedback Selection in DCR Entry Needed" Font-Names="Arial" Font-Size="12px"></asp:Label>
                                </td>
                                <td>
                                    <%--  <asp:RadioButton ID="rdoprdfeedYes" runat="server" Font-Bold="true" Text ="Yes" GroupName="DCREntryPrdfeed" />
                          <asp:RadioButton ID="rdoprdfeedNo" runat="server" Font-Bold="true" Text ="No" GroupName ="DCREntryPrdfeed" />--%>

                                    <asp:RadioButtonList ID="rdoprdfeedYes_No" runat="server" AutoPostBack="true" RepeatDirection="Horizontal" Font-Bold="true"
                                        OnSelectedIndexChanged="rdoprdfeedYes_No_SelectedIndexChanged">
                                        <asp:ListItem Value="1">Yes</asp:ListItem>
                                        <asp:ListItem Value="0">No</asp:ListItem>

                                    </asp:RadioButtonList>
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddlprdfeed" runat="server" SkinID="ddlRequired" Visible="false"></asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="lblRxqnty" runat="server" Text="Productwise Updation" Font-Names="Arial" Font-Size="12px"></asp:Label>
                                </td>
                                <td>
                                    <%--                            <asp:RadioButton ID="rdoRxqntyYes" runat="server" Font-Bold="true" Text="Yes" GroupName="DCREntryRxqnty" />
                            <asp:RadioButton ID="rdoRxqntyNo" runat="server" Font-Bold ="true" Text ="No" GroupName="DCREntryRxqnty" />--%>
                                    <asp:RadioButtonList ID="rdoRxqntyYes_No" runat="server" RepeatDirection="Horizontal" Font-Bold="true" Width="150px">
                                        <asp:ListItem Value="1">Rx</asp:ListItem>
                                        <asp:ListItem Value="2">POB</asp:ListItem>
                                        <asp:ListItem Value="0">None</asp:ListItem>
                                    </asp:RadioButtonList>

                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label14" runat="server" Text="UnListed Doctor Entry Needed" Font-Names="Arial" Visible="false"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdoFFUNLYes" runat="server" Text="Yes" Font-Bold="true" Visible="false" GroupName="DCREntryFFUNL" />
                                    <asp:RadioButton ID="rdoFFUNLNo" runat="server" Text="No" Font-Bold="true" Visible="false" GroupName="DCREntryFFUNL" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="lblpboLst" runat="server" Text="Listed Doctorwise POB Updation is Mandatory in DCR" Font-Names="Arial" Font-Size="12px"></asp:Label>
                                </td>
                                <td>
                                    <%--   <asp:RadioButton ID="rdopobLstYes" runat="server" Text="Yes" Font-Bold="true" GroupName ="DCREntrypobLst" />
                            <asp:RadioButton ID="rdopobLstNo" runat="server" Text="No" Font-Bold="true" GroupName="DCREntrypobLst" />--%>

                                    <asp:RadioButtonList ID="rdopobLstYes_No" runat="server" RepeatDirection="Horizontal" Font-Bold="true">
                                        <asp:ListItem Value="1">Yes</asp:ListItem>
                                        <asp:ListItem Value="0">No</asp:ListItem>

                                    </asp:RadioButtonList>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="lblpboChem" runat="server" Text="Chemistwise POB Updation is Mandatory in DCR" Font-Names="Arial" Font-Size="12px"></asp:Label>
                                </td>
                                <td>
                                    <%--   <asp:RadioButton ID="rdopobChemYes" runat="server" Text ="Yes" Font-Bold="true" GroupName="DCREntrypobChem" />
                            <asp:RadioButton ID="rdopobChemNo" runat="server" Text ="No" Font-Bold="true" GroupName="DCREntrypobChem" />--%>

                                    <asp:RadioButtonList ID="rdopobChemYes_No" runat="server" RepeatDirection="Horizontal" Font-Bold="true">
                                        <asp:ListItem Value="1">Yes</asp:ListItem>
                                        <asp:ListItem Value="0">No</asp:ListItem>

                                    </asp:RadioButtonList>
                                </td>
                            </tr>

                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label34" runat="server" Text="Is Doctor-wise Remarks Mandatory" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdoDRYes" runat="server" Text="Yes" Font-Bold="true" GroupName="DCREntryDRYes" />
                                    <asp:RadioButton ID="rdoDRNo" runat="server" Text="No" Font-Bold="true" GroupName="DCREntryDRYes" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label35" runat="server" Text="Allow to Enter New " Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                    <asp:Label ID="lblchmdcr" runat="server" Text="Chemist in DCR Entry" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                    <asp:Label ID="Label47" runat="server" Text="in DCR Entry" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdoCheYes" runat="server" Text="Yes" Font-Bold="true" GroupName="DCREntryCheYes" />
                                    <asp:RadioButton ID="rdoCheNo" runat="server" Text="No" Font-Bold="true" GroupName="DCREntryCheYes" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label36" runat="server" Text="Allow to Enter New Un-Listed Dr in DCR Entry" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdoUnYes" runat="server" Text="Yes" Font-Bold="true" GroupName="DCREntryUnYes" />
                                    <asp:RadioButton ID="rdoUnNo" runat="server" Text="No" Font-Bold="true" GroupName="DCREntryUnYes" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label151" runat="server" Text=" Productwise POB Entry Needed" Font-Names="Arial" Visible="false"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdoFFPOBYes" runat="server" Font-Bold="true" Text="Yes" Visible="false" GroupName="DCREntryFFPOB" />
                                    <asp:RadioButton ID="rdoFFPOBNo" runat="server" Font-Bold="true" Text="No" Visible="false" GroupName="DCREntryFFPOB" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc1">
                                    <asp:RadioButton ID="rdopobprod" runat="server" Text="Productwise  POB" Visible="false" GroupName="grpPOB" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc1">
                                    <asp:RadioButton ID="rdopobdoc" runat="server" Text="Doctorwise  POB" Visible="false" GroupName="grpPOB" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc1">
                                    <asp:RadioButton ID="rdopobdocrx" runat="server" Text="Productwise  Rx" Visible="false" GroupName="grpPOB" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label16" runat="server" Text="Half day Work Entry Needed" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButtonList ID="rdoFFDayYes_No" runat="server" RepeatDirection="Horizontal"
                                        Font-Bold="true">
                                        <asp:ListItem Value="1">Yes</asp:ListItem>
                                        <asp:ListItem Value="0">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                    <%--               <asp:RadioButton ID="rdoFFDayYes" runat="server" Text="Yes" Font-Bold ="true" GroupName="DCREntryFFDay" />
                                <asp:RadioButton ID="rdoFFDayNo" runat="server" Text="No" Font-Bold ="true" GroupName="DCREntryFFDay" />--%>
                                </td>
                            </tr>

                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label50" runat="server" Text="Product Sample Qty Validation Needed" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButtonList ID="rdoProductSample" runat="server" RepeatDirection="Horizontal"
                                        Font-Bold="true">
                                        <asp:ListItem Value="1">Yes</asp:ListItem>
                                        <asp:ListItem Value="0">No</asp:ListItem>
                                    </asp:RadioButtonList>

                                </td>
                            </tr>

                              <tr>
                                <td class="spc">
                                    <asp:Label ID="Label51" runat="server" Text="Input Qty Validation Needed" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButtonList ID="rdoInputSample" runat="server" RepeatDirection="Horizontal"
                                        Font-Bold="true">
                                        <asp:ListItem Value="1">Yes</asp:ListItem>
                                        <asp:ListItem Value="0">No</asp:ListItem>
                                    </asp:RadioButtonList>

                                </td>
                            </tr>










                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <%-- <tr>
                            <td>
                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:Label ID="Label17" runat="server" Text="Others Entry Needed" Font-Names="Arial" Font-Size="12px">
                                </asp:Label>
                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:RadioButton ID="rdoFFOtherYes" runat="server" Text="Yes" GroupName="DCREntryFFOther" />
                                <asp:RadioButton ID="rdoFFOtherNo" runat="server" Text="No" GroupName="DCREntryFFOther" />
                            </td>
                        </tr>
                            --%>
                            <tr>
                                <td>
                                    <span runat="server" id="Span6" style="font-weight: bold; border-color: #FF0000; color: Red">
                                        <asp:Label ID="Label18" runat="server" Text="DOCTOR SETUP" Font-Underline="True"
                                            Font-Bold="True" Font-Names="Arial" Font-Size="14px" Width="60%" BackColor="skyblue"> </asp:Label></span>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label19" runat="server" Text="No.of Listed Doctors Allowed For Entry in Master"
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtDRAllowed" runat="server" SkinID="MandTxtBox" Width="40"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="lblunlist" runat="server" Text="No.of Unlisted Doctors Allowed For Entry in Master"
                                        Font-Names="Arial" Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtUnDRAllowed" runat="server" onkeypress="CheckNumeric(event);" SkinID="MandTxtBox" Width="40"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label37" runat="server" Text="Listed Doctor Approval Needed" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdodocYes" runat="server" Font-Bold="true" Text="Yes" GroupName="DocApp" />
                                    <asp:RadioButton ID="rdodocNo" runat="server" Font-Bold="true" Text="No" GroupName="DocApp" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="lbldeact" runat="server" Text="Listed Doctor Deactivation Approval Needed"
                                        Font-Names="Arial" Font-Size="12px"></asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdodeactYes" runat="server" Text="Yes" Font-Bold="true" GroupName="DocDeactApp" />
                                    <asp:RadioButton ID="rdodeactNo" runat="server" Text="No" Font-Bold="true" GroupName="DocDeactApp" />
                                </td>
                            </tr>

                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label45" runat="server" Text="CIP Approval Needed" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="radiocipYes" runat="server" Font-Bold="true" Text="Yes" GroupName="CipApp" />
                                    <asp:RadioButton ID="radiocipno" runat="server" Font-Bold="true" Text="No" GroupName="CipApp" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label46" runat="server" Text="CIP Deactivation Approval Needed"
                                        Font-Names="Arial" Font-Size="12px"></asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdodeactcipYes" runat="server" Text="Yes" Font-Bold="true" GroupName="CipDeactApp" />
                                    <asp:RadioButton ID="rdodeactcipNo" runat="server" Text="No" Font-Bold="true" GroupName="CipDeactApp" />
                                </td>
                            </tr>

                            <tr>
                                <td class="spc">
                                    <asp:Label ID="lbladddeact" runat="server" Text="Listed Doctor Add against Deact Approval Needed"
                                        Font-Names="Arial" Font-Size="12px"></asp:Label>
                                </td>
                                <td>
                                    <asp:RadioButton ID="rdoadddeaYes" runat="server" Text="Yes" Font-Bold="true" GroupName="DocAddDeact" />
                                    <asp:RadioButton ID="rdoadddeaNo" runat="server" Text="No" Font-Bold="true" GroupName="DocAddDeact" />
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="lblprdprio" runat="server" Text="Listed Doctor Product Tag-Prioritywise Needed" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td align="left">
                                    <asp:RadioButtonList ID="rdoprd_priority" runat="server" RepeatDirection="Horizontal"
                                        OnSelectedIndexChanged="rdoprd_priority_SelectedIndexChanged" AutoPostBack="true"
                                        Font-Bold="true">
                                        <asp:ListItem Value="1">Yes</asp:ListItem>
                                        <asp:ListItem Value="0">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>
                                <td align="left">

                                    <div style="float: left; width: 700%;">
                                        <asp:Label ID="Label27" runat="server" Text="No.of Priorities" ForeColor="Magenta" Font-Bold="true" Font-Names="Arial" Visible="false" CssClass="blink_me"
                                            Font-Size="12px"></asp:Label>
                                        <asp:TextBox ID="txtprdrange" runat="server" Visible="false" onfocus="this.style.backgroundColor='#f9dbf9'" onkeypress="CheckNumeric(event);" SkinID="MandTxtBox" Width="30"></asp:TextBox>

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
                                    <span runat="server" id="Span7" style="font-weight: bold; border-color: #FF0000; color: Red">
                                        <asp:Label ID="Label20" runat="server" Text="CHEMISTS SETUP" Font-Underline="True"
                                            Font-Bold="True" Font-Names="Arial" Font-Size="14px" Width="60%" BackColor="skyblue"> </asp:Label>
                                    </span>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label21" runat="server" Text="No.of Chemists Allowed For Entry" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtChemAllowed" runat="server" SkinID="MandTxtBox" Width="40"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <tr>
                                <td>
                                    <span runat="server" id="Span8" style="font-weight: bold; border-color: #FF0000; color: Red">
                                        <asp:Label ID="Label22" runat="server" Text="STOCKISTS SETUP" Font-Underline="True"
                                            Font-Bold="True" Font-Names="Arial" Font-Size="14px" Width="60%" BackColor="skyblue"> </asp:Label>
                                    </span>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:Label ID="Label23" runat="server" Text="No.of Stockists Allowed For Entry" Font-Names="Arial"
                                        Font-Size="12px"> </asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtStkAllowed" runat="server" SkinID="MandTxtBox" Width="40"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="break"></td>
                            </tr>
                            <%--  <tr>
                            <td>
                            <span runat="server" id="Span10" style="font-weight:bold;  border-color:#FF0000; color :Red">
                                <asp:Label ID="Label42" runat="server" Text="TP APPROVAL SYSTEM" Font-Underline="True"
                                    Font-Bold="True" Font-Names="Arial" Font-Size="14px" Width ="60%" BackColor="skyblue"> </asp:Label>
                                </span>
                                
                            </td>
                        </tr>--%>
                        </table>
                    </td>
                </tr>
            </table>
            <%--     </ContentTemplate>
          </asp:UpdatePanel>--%>

            <br />
            <center>
                <table align="center">
                    <tr align="center">
                        <td align="center">
                            <span runat="server" id="Span12" style="font-weight: bold; text-decoration: underline; border-style: none; font-family: Verdana; font-size: 14px; border-color: #E0E0E0; color: #d2691e">Tour Plan Setup</span>
                        </td>
                    </tr>
                </table>
            </center>
            <br />

            <table border="1" width="90%" align="center" style="margin-left: 7%" class="box1">
                <tr>
                    <td width="48%" class="tableHead" align="center">
                        <br />
                        <asp:Label ID="Label40" runat="server" Text="TP has to be submitted in between days" Font-Underline="True"
                            Font-Names="Arial" ForeColor="Red" Font-Bold="true"></asp:Label>
                        <br />
                        <br />
                        <table border="1" width="100%">
                            <tr>
                                <td colspan="2" align="center">
                                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                        <ContentTemplate>
                                            <asp:GridView ID="grdtp_setup" runat="server" AutoGenerateColumns="False" Width="85%" CssClass="mGrid"
                                                GridLines="None" PagerStyle-CssClass="pgr" Font-Names="Arial">
                                                <Columns>
                                                    <asp:TemplateField HeaderText="S.No">
                                                        <ControlStyle Width="90%"></ControlStyle>

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblSNo" runat="server" Text='<%# (grdtp_setup.PageIndex * grdtp_setup.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField Visible="false">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblDesignation" runat="server" Font-Bold="true" ForeColor="#8B0000"
                                                                Text='<% #Eval("Designation_Code") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Designation">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblDesignation_shortname" runat="server" Font-Bold="true" ForeColor="#8B0000"
                                                                Text='<% #Eval("Designation_Short_Name") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderStyle-Width="1%" ItemStyle-HorizontalAlign="center" HeaderText="Tp Start Date">
                                                        <ItemTemplate>

                                                            <asp:DropDownList ID="ddlstart_date" runat="server">
                                                                <asp:ListItem Value="-1">---Select---</asp:ListItem>
                                                                <asp:ListItem Value="0">0</asp:ListItem>
                                                                <%-- <asp:ListItem Value ="1">1</asp:ListItem>
                                                    <asp:ListItem Value ="2">2</asp:ListItem>
                                                    <asp:ListItem Value ="3">3</asp:ListItem>
                                                    <asp:ListItem Value ="4">4</asp:ListItem>
                                                    <asp:ListItem Value ="5">5</asp:ListItem>
                                                    <asp:ListItem Value ="6">6</asp:ListItem>
                                                    <asp:ListItem Value ="7">7</asp:ListItem>
                                                    <asp:ListItem Value ="8">8</asp:ListItem>
                                                    <asp:ListItem Value ="9">9</asp:ListItem>
                                                    <asp:ListItem Value ="10">10</asp:ListItem>
                                                    <asp:ListItem Value ="11">11</asp:ListItem>--%>
                                                                <asp:ListItem Value="12">12</asp:ListItem>
                                                                <asp:ListItem Value="13">13</asp:ListItem>
                                                                <asp:ListItem Value="14">14</asp:ListItem>
                                                                <asp:ListItem Value="15">15</asp:ListItem>
                                                                <asp:ListItem Value="16">16</asp:ListItem>
                                                                <asp:ListItem Value="17">17</asp:ListItem>
                                                                <asp:ListItem Value="18">18</asp:ListItem>
                                                                <asp:ListItem Value="19">19</asp:ListItem>
                                                                <asp:ListItem Value="20">20</asp:ListItem>
                                                                <asp:ListItem Value="21">21</asp:ListItem>
                                                                <asp:ListItem Value="22">22</asp:ListItem>
                                                                <asp:ListItem Value="23">23</asp:ListItem>
                                                                <asp:ListItem Value="24">24</asp:ListItem>
                                                                <asp:ListItem Value="25">25</asp:ListItem>
                                                                <asp:ListItem Value="26">26</asp:ListItem>
                                                                <asp:ListItem Value="27">27</asp:ListItem>
                                                                <asp:ListItem Value="28">28</asp:ListItem>
                                                                <asp:ListItem Value="29">29</asp:ListItem>
                                                                <asp:ListItem Value="30">30</asp:ListItem>
                                                                <asp:ListItem Value="31">31</asp:ListItem>

                                                            </asp:DropDownList>
                                                            <%-- <asp:TextBox ID="txtstart_date" runat="server" Height="25px" onblur="this.style.backgroundColor='White'" CssClass="DOBDate"
                                    onfocus="this.style.backgroundColor='#E0EE9D'" onkeypress="Calendar_enterBa(event);"
                                    SkinID="MandTxtBox" TabIndex="9" Width="118px"></asp:TextBox>--%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="20px" HeaderText="Tp End Date">
                                                        <ItemTemplate>

                                                            <asp:DropDownList ID="ddlend_date" runat="server">
                                                                <asp:ListItem Value="-1">---Select---</asp:ListItem>
                                                                <asp:ListItem Value="0">0</asp:ListItem>
                                                                <%--  <asp:ListItem Value ="1">1</asp:ListItem>
                                                    <asp:ListItem Value ="2">2</asp:ListItem>
                                                    <asp:ListItem Value ="3">3</asp:ListItem>
                                                    <asp:ListItem Value ="4">4</asp:ListItem>
                                                    <asp:ListItem Value ="5">5</asp:ListItem>
                                                    <asp:ListItem Value ="6">6</asp:ListItem>
                                                    <asp:ListItem Value ="7">7</asp:ListItem>
                                                    <asp:ListItem Value ="8">8</asp:ListItem>
                                                    <asp:ListItem Value ="9">9</asp:ListItem>
                                                    <asp:ListItem Value ="10">10</asp:ListItem>
                                                    <asp:ListItem Value ="11">11</asp:ListItem>--%>
                                                                <asp:ListItem Value="12">12</asp:ListItem>
                                                                <asp:ListItem Value="13">13</asp:ListItem>
                                                                <asp:ListItem Value="14">14</asp:ListItem>
                                                                <asp:ListItem Value="15">15</asp:ListItem>
                                                                <asp:ListItem Value="16">16</asp:ListItem>
                                                                <asp:ListItem Value="17">17</asp:ListItem>
                                                                <asp:ListItem Value="18">18</asp:ListItem>
                                                                <asp:ListItem Value="19">19</asp:ListItem>
                                                                <asp:ListItem Value="20">20</asp:ListItem>
                                                                <asp:ListItem Value="21">21</asp:ListItem>
                                                                <asp:ListItem Value="22">22</asp:ListItem>
                                                                <asp:ListItem Value="23">23</asp:ListItem>
                                                                <asp:ListItem Value="24">24</asp:ListItem>
                                                                <asp:ListItem Value="25">25</asp:ListItem>
                                                                <asp:ListItem Value="26">26</asp:ListItem>
                                                                <asp:ListItem Value="27">27</asp:ListItem>
                                                                <asp:ListItem Value="28">28</asp:ListItem>
                                                                <asp:ListItem Value="29">29</asp:ListItem>
                                                                <asp:ListItem Value="30">30</asp:ListItem>
                                                                <asp:ListItem Value="31">31</asp:ListItem>
                                                            </asp:DropDownList>
                                                            <%--             <asp:TextBox ID="txtend_date" runat="server" Height="25px" onblur="this.style.backgroundColor='White'" CssClass="DOBDate"
                                    onfocus="this.style.backgroundColor='#E0EE9D'" onkeypress="Calendar_enterBa(event);"
                                    SkinID="MandTxtBox" TabIndex="9" Width="118px"></asp:TextBox>--%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </td>
                            </tr>
                        </table>
                        <br />
                    </td>
                    <td class="tableHead" align="center">
                        <br />
                        <asp:Label ID="Label41" runat="server" Text="Tour Plan" Font-Underline="True"
                            ForeColor="Red" Font-Names="Arial" Font-Bold="true"></asp:Label>
                        <br />
                        <br />
                        <table border="1" width="100%">
                            <tr>
                                <td class="spc">
                                    <asp:RadioButton ID="rdoDCRTP" runat="server" Text="Tour Plan Based System( Approval Mandatory)" AutoPostBack="true"
                                        GroupName="TP" />
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2" align="center">
                                    <asp:UpdatePanel ID="updpnlDesign" runat="server">
                                        <ContentTemplate>
                                            <asp:GridView ID="gvDesignation" runat="server" AutoGenerateColumns="False" Width="55%"
                                                CellPadding="2" CellSpacing="2" GridLines="None" Font-Names="Arial">
                                                <Columns>
                                                    <asp:TemplateField>
                                                        <ItemTemplate>
                                                            <asp:Label ID="appr" runat="server" Text="Approval Needed for" Font-Names="Arial"></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField>
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblDesignation" runat="server" Font-Bold="true" ForeColor="#8B0000"
                                                                Text='<% #Eval("Designation_Short_Name") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderStyle-Width="1%" ItemStyle-HorizontalAlign="center">
                                                        <ItemTemplate>
                                                            <asp:CheckBox ID="chkId" Text="  No" Font-Bold="true" Width="40px" runat="server"
                                                                Style="margin-left: 40px" AutoPostBack="true" OnCheckedChanged="chkId_OnCheckedChanged" />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField ItemStyle-Width="20px">
                                                        <ItemTemplate>
                                                            <asp:CheckBox ID="chkNo" Text="  Yes" Font-Bold="true" Width="40px" runat="server"
                                                                AutoPostBack="true" OnCheckedChanged="chkNo_OnCheckedChanged" />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </td>
                            </tr>
                            <tr>
                                <td class="spc">
                                    <asp:RadioButton ID="rdoDCRWTP" runat="server" AutoPostBack="true" Text="Without Tour Plan Based System"
                                        GroupName="TP" />
                                </td>
                            </tr>

                            <tr>
                                <td class="break"></td>
                            </tr>


                            <tr>

                                <td>

                                    <%--   <table width="50%">
                    <tr>
                                 
                        <td class="spc" align="left">
                                <asp:Label ID="lbltpbas" runat="server" Text="TP Based DCR"
                                    Font-Names="Arial" Font-Size="12px"></asp:Label> 
                                     
                                     
                            </td>
                            <td align="left">
                        
                             <asp:RadioButtonList ID="rdoTpBas" runat="server" RepeatDirection="Horizontal"
                                    Font-Bold="true">
                                    <asp:ListItem Value="1">Yes</asp:ListItem>
                                    <asp:ListItem Value="0">No</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                              </tr>
                               </table>--%>
                                </td>
                            </tr>
                        </table>
                        <br />
                    </td>
                </tr>
            </table>
            <br />

            <center>
                <table align="center">
                    <tr align="center">
                        <td align="center">
                            <span runat="server" id="Span9" style="font-weight: bold; text-decoration: underline; border-style: none; font-family: Verdana; font-size: 14px; border-color: #E0E0E0; color: #d2691e">Additional Setup (Baselevel & Managers)</span>
                        </td>
                    </tr>
                </table>
            </center>
            <br />
            <table border="1" width="90%" align="center" style="margin-left: 7%" class="box1">
                <tr>
                    <td width="48%" class="tableHead" align="center">
                        <br />
                        <asp:Label ID="lbladdi_entry" runat="server" Text="DCR SETUP - Entry Mode" Font-Underline="True" Font-Names="Arial" ForeColor="Red" Font-Bold="true"></asp:Label>
                        <br />
                        <br />
                        <table border="1" width="100%">
                            <tr>
                                <td colspan="2" align="center">
                                    <asp:UpdatePanel ID="updatepnl" runat="server">
                                        <ContentTemplate>
                                            <asp:GridView ID="grdentrymode" runat="server" Width="65%" GridLines="None"
                                                Font-Names="Arial" CssClass="mGrid" PagerStyle-CssClass="pgr" AutoGenerateColumns="false" OnRowDataBound="grdentrymode_RowDataBound"
                                                EmptyDataText="No Records Found">
                                                <Columns>

                                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Mode" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblmode" runat="server" Visible="false" ForeColor="#660033" Font-Bold="true" Text='<%# Bind("typ") %>'></asp:Label>
                                                            <asp:Label ID="lblmode2" runat="server" Visible="false" ForeColor="#660033" Font-Bold="true" Text='<%# Bind("typ") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Listed Doctor" ItemStyle-HorizontalAlign="center">
                                                        <ItemTemplate>
                                                            <asp:CheckBox ID="chklisteddr" runat="server" />
                                                            <%-- <asp:Label ID="lbllisteddr" runat="server" Text='<%# Bind("Msl") %>'></asp:Label>--%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Chemist" ItemStyle-HorizontalAlign="center">
                                                        <ItemTemplate>
                                                            <asp:CheckBox ID="chkchemis" runat="server" />
                                                            <%-- <asp:Label ID="lblchemis" runat="server" Text='<%# Bind("Chm") %>'></asp:Label>--%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Stockist" ItemStyle-HorizontalAlign="center">
                                                        <ItemTemplate>
                                                            <asp:CheckBox ID="chkstockist" runat="server" />
                                                            <%-- <asp:Label ID="lblstockist" runat="server" Text='<%# Bind("Stk") %>'></asp:Label>--%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Unlisted Doctor" ItemStyle-HorizontalAlign="center">
                                                        <ItemTemplate>
                                                            <asp:CheckBox ID="chkunlisted" runat="server" />
                                                            <%--                                <asp:Label ID="lblunlisted" runat="server" Text='<%# Bind("Unl") %>'></asp:Label>--%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Hospital" ItemStyle-HorizontalAlign="center">
                                                        <ItemTemplate>
                                                            <asp:CheckBox ID="chkhospi" runat="server" />
                                                            <%--        <asp:Label ID="lblhospi" runat="server" Text='<%# Bind("Hos") %>'></asp:Label>--%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Designation" HeaderStyle-HorizontalAlign="Center">
                                                        <ItemTemplate>
                                                            <asp:UpdatePanel ID="updatepanel3" runat="server">
                                                                <ContentTemplate>
                                                                    <asp:TextBox ID="txtDesig" runat="server" Text="ALL" SkinID="TxtBxAllowSymb" Width="190px"></asp:TextBox>
                                                                    <asp:HiddenField ID="hdnDesigId" runat="server"></asp:HiddenField>
                                                                    <asp:PopupControlExtender ID="txtDesig_PopupControlExtender" runat="server" Enabled="True"
                                                                        ExtenderControlID="" TargetControlID="txtDesig" PopupControlID="Panel3" OffsetY="22">
                                                                    </asp:PopupControlExtender>
                                                                    <asp:Panel ID="Panel3" runat="server" Height="230px" Width="200px" BorderStyle="Solid"
                                                                        BorderWidth="1px" CssClass="collp" Direction="LeftToRight" ScrollBars="Auto" BackColor="#CCCCCC"
                                                                        Style="display: none">
                                                                        <div style="height: 15px; position: relative; background-color: #4682B4; text-transform: capitalize; width: 100%; float: left"
                                                                            align="right">
                                                                        </div>
                                                                        <asp:CheckBoxList ID="ChkDesig" runat="server" Width="180px" BorderStyle="None" CssClass="collp"
                                                                            DataTextField="Designation_Short_Name" DataValueField="Designation_Code" AutoPostBack="True"
                                                                            OnSelectedIndexChanged="ChkDesig_SelectedIndexChanged" onclick="checkAll(this);">
                                                                        </asp:CheckBoxList>
                                                                        <%--<asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:Ereportcon %>"
                                                        SelectCommand="SELECT [State_Code],[StateName] FROM [Mas_State]"></asp:SqlDataSource>--%>
                                                                    </asp:Panel>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                                            </asp:GridView>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </td>
                            </tr>
                        </table>
                        <br />

                    </td>
                    <td class="tableHead" align="center">
                        <br />
                        <asp:Label ID="lbldisplay" runat="server" Text="DCR SETUP - Display Mode" Font-Underline="True" ForeColor="Red" Font-Names="Arial" Font-Bold="true"></asp:Label>
                        <br />
                        <br />

                        <table border="1" width="100%">
                            <tr>
                                <td colspan="2" align="center">
                                    <asp:UpdatePanel ID="updatepnl2" runat="server">
                                        <ContentTemplate>
                                            <asp:GridView ID="grddisplaymode" runat="server" Width="60%" GridLines="None"
                                                Font-Names="Arial" CssClass="mGrid" PagerStyle-CssClass="pgr" AutoGenerateColumns="false" OnRowDataBound="grddisplaymode_RowDataBound"
                                                EmptyDataText="No Records Found">
                                                <Columns>

                                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Mode" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblmode_v" runat="server" Visible="false" ForeColor="#660033" Font-Bold="true" Text='<%# Bind("typ") %>'></asp:Label>
                                                            <asp:Label ID="lblmode_v2" runat="server" Visible="false" ForeColor="#660033" Font-Bold="true" Text='<%# Bind("typ") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Listed Doctor" ItemStyle-HorizontalAlign="center">
                                                        <ItemTemplate>
                                                            <asp:CheckBox ID="chklisteddr_v" runat="server" />

                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Chemist" ItemStyle-HorizontalAlign="center">
                                                        <ItemTemplate>
                                                            <asp:CheckBox ID="chkchemis_v" runat="server" />

                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Stockist" ItemStyle-HorizontalAlign="center">
                                                        <ItemTemplate>
                                                            <asp:CheckBox ID="chkstockist_v" runat="server" />

                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Unlisted Doctor" ItemStyle-HorizontalAlign="center">
                                                        <ItemTemplate>
                                                            <asp:CheckBox ID="chkunlisted_v" runat="server" />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Hospital" ItemStyle-HorizontalAlign="center">
                                                        <ItemTemplate>
                                                            <asp:CheckBox ID="chkhospi_v" runat="server" />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Designation" HeaderStyle-HorizontalAlign="Center">
                                                        <ItemTemplate>
                                                            <asp:UpdatePanel ID="updatepanel4" runat="server">
                                                                <ContentTemplate>
                                                                    <asp:TextBox ID="txtDesig_v" runat="server" Text="ALL" SkinID="TxtBxAllowSymb" Width="190px"></asp:TextBox>
                                                                    <asp:HiddenField ID="hdnDesigId_v" runat="server"></asp:HiddenField>
                                                                    <asp:PopupControlExtender ID="txtDesig_v_PopupControlExtender" runat="server" Enabled="True"
                                                                        ExtenderControlID="" TargetControlID="txtDesig_v" PopupControlID="Panel4" OffsetY="22">
                                                                    </asp:PopupControlExtender>
                                                                    <asp:Panel ID="Panel4" runat="server" Height="230px" Width="200px" BorderStyle="Solid"
                                                                        BorderWidth="1px" CssClass="collp" Direction="LeftToRight" ScrollBars="Auto" BackColor="#CCCCCC"
                                                                        Style="display: none">
                                                                        <div style="height: 15px; position: relative; background-color: #4682B4; text-transform: capitalize; width: 100%; float: left"
                                                                            align="right">
                                                                        </div>
                                                                        <asp:CheckBoxList ID="ChkDesig_v" runat="server" Width="180px" BorderStyle="None" CssClass="collp"
                                                                            DataTextField="Designation_Short_Name" DataValueField="Designation_Code" AutoPostBack="True"
                                                                            OnSelectedIndexChanged="ChkDesig_v_SelectedIndexChanged" onclick="checkAll(this);">
                                                                        </asp:CheckBoxList>
                                                                        <%--<asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:Ereportcon %>"
                                                        SelectCommand="SELECT [State_Code],[StateName] FROM [Mas_State]"></asp:SqlDataSource>--%>
                                                                    </asp:Panel>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                                            </asp:GridView>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </td>
                            </tr>
                        </table>
                        <br />
                    </td>
                </tr>
            </table>
            <br />
            <br />
            <center>
                <asp:Button ID="btnSubmit" runat="server" CssClass="BUTTON" Width="70px" Height="25px" OnClientClick="return validate()"
                    Text="Save" OnClick="btnSubmit_Click" />
                &nbsp;&nbsp;
            <asp:Button ID="btnClear" runat="server" CssClass="BUTTON" Width="60px" Height="25px"
                Text="Clear" />
            </center>
            <div class="loading" align="center">
                Loading. Please wait.<br />
                <br />
                <img src="../../Images/loader.gif" alt="" />
            </div>
        </div>
    </form>
</body>
</html>
