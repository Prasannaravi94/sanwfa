<%@ Page Language="C#" AutoEventWireup="true" CodeFile="LeavePolicy_Setup.aspx.cs" Inherits="MasterFiles_Options_LeavePolicy_Setup" %>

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

        .hover {
            cursor: text;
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
            animation-iteration
                count: infinite;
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
        function Validate() {
            var radio = document.getElementById('<%=rdoHSInbetween.ClientID %>');
        var listItemArray = radio.getElementsByTagName('input');
        var isValid = false;
        for (var i = 0; i < listItemArray.length; i++) {
            if (listItemArray[i].checked) {
                isValid = true;
                break;
            }
        }
        if (isValid == false) {
            alert("select Inbetween Holidays/Sunday will be considered as Leave");
            return false;
        }



        var radio1 = document.getElementById('<%=rdoStartHoliday.ClientID %>');
           var listItemArray1 = radio1.getElementsByTagName('input');
           var isValid1 = false;
           for (var i = 0; i < listItemArray1.length; i++) {
               if (listItemArray1[i].checked) {
                   isValid1 = true;
                   break;
               }
           }
           if (isValid1 == false) {
               alert("select Leave Starts with Holiday to be allowed");
               return false;
           }

           var radio2 = document.getElementById('<%=rdoEndHoliday.ClientID %>');
            var listItemArray2 = radio2.getElementsByTagName('input');
            var isValid2 = false;
            for (var i = 0; i < listItemArray2.length; i++) {
                if (listItemArray2[i].checked) {
                    isValid2 = true;
                    break;
                }
            }
            if (isValid2 == false) {
                alert("select Leave Ends with Holiday to be allowed");
                return false;
            }

            var radio3 = document.getElementById('<%=rdoStartSunday.ClientID %>');
            var listItemArray3 = radio3.getElementsByTagName('input');
            var isValid3 = false;
            for (var i = 0; i < listItemArray3.length; i++) {
                if (listItemArray3[i].checked) {
                    isValid3 = true;
                    break;
                }
            }
            if (isValid3 == false) {
                alert("select Leave Starts with Sunday to be allowed");
                return false;
            }


            var radio4 = document.getElementById('<%=rdoEndSunday.ClientID %>');
            var listItemArray4 = radio4.getElementsByTagName('input');
            var isValid4 = false;
            for (var i = 0; i < listItemArray4.length; i++) {
                if (listItemArray4[i].checked) {
                    isValid4 = true;
                    break;
                }
            }
            if (isValid4 == false) {
                alert("select Leave Ends with Sunday to be allowed");
                return false;
            }
              var radio5 = document.getElementById('<%=rdoLeaveExConti.ClientID %>');
            var listItemArray5 = radio5.getElementsByTagName('input');
            var isValid5 = false;
            for (var i = 0; i < listItemArray5.length; i++) {
                if (listItemArray5[i].checked) {
                    isValid5 = true;
                    break;
                }
            }
            if (isValid5 == false) {
                alert("select Inbetween Holiday/Weekoff Consider Continuity");
                return false;
            }

            var radio6 = document.getElementById('<%=rdoNationalHoliday.ClientID %>');
            var listItemArray6 = radio6.getElementsByTagName('input');
            var isValid6 = false;
            for (var i = 0; i < listItemArray6.length; i++) {
                if (listItemArray6[i].checked) {
                    isValid6 = true;
                    break;
                }
            }
            if (isValid6 == false) {
                alert("select Inbetween National Holiday will be Consider as Leave");
                return false;
            }
        }
    </script>
     <script type="text/javascript">

        function gridValidate() {
            var grid = document.getElementById("<%=grdLeave.ClientID %>");
            var inputs = grid.getElementsByTagName("INPUT");

            var isValid = true;
            for (var i = 0; i < inputs.length; i++) {

                if (inputs[i].type == "text") {
                    var label = inputs[i].parentNode.getElementsByTagName("SPAN")[0];
                    if (inputs[i].value == "") {
                        alert('Enter all Values');
                        isValid = false;
                        break;
                    } else {

                        if (inputs[i].value > inputs.length) {
                            alert('Serial No Should not more than ' + inputs.length);
                            isValid = false;
                            break;
                        }
                        else {
                           
                            for (var j = 0; j < inputs.length; j++) {
                                if (i != j) {
                                    if (inputs[i].value == inputs[j].value) {
                                        alert('Duplicate Serial No Exist!');
                                        isValid = false;
                                      
                                    }
                                    else {
                                       
                                    }
                                }
                                if (isValid == false) {
                                    break;
                                }
                            }
                        }
                    }
                }

                if (isValid == false) {
                    break;
                }
            }

            return isValid;
        }
    </script>
     <script type="text/javascript" language="javascript">
        function hideDiv() {
            
            if ($('#<%=rdoCalenderYear.ClientID %> input[type=radio]:checked').val() =="F") {

                var lblMonth = document.getElementById('lblMonth');
                //lblMonth.style.display = "none";
                lblMonth.style.visibility = "hidden";
                var ddlFromMonth = document.getElementById('ddlFromMonth');
                //ddlFromMonth.style.display = "none";
                ddlFromMonth.style.visibility = "hidden";
                var ddlToMonth = document.getElementById('ddlToMonth');
                //ddlToMonth.style.display = "none";
                ddlToMonth.style.visibility = "hidden";

                var btnProcess = document.getElementById('btnProcess');
                //btnProcess.style.display = "none";
                btnProcess.style.visibility = "hidden";
            }

            if ($('#<%=rdoCalenderYear.ClientID %> input[type=radio]:checked').val() == "H") {


                var lblMonth = document.getElementById('lblMonth');
                //lblMonth.style.display = "block";
                lblMonth.style.visibility = "visible";
                var ddlFromMonth = document.getElementById('ddlFromMonth');
                //ddlFromMonth.style.display = "block";
                ddlFromMonth.style.visibility = "visible";
                var ddlToMonth = document.getElementById('ddlToMonth');
                //ddlToMonth.style.display = "block";
                ddlToMonth.style.visibility = "visible";
                var btnProcess = document.getElementById('btnProcess');
                //btnProcess.style.display = "block";
                btnProcess.style.visibility = "visible";
            }
        }

    

    </script>

    <script type="text/javascript">
        $(document).ready(function () {
            $('#btnProcess').click(function () {
                var FromMonth = $('#<%=ddlFromMonth.ClientID%> :selected').text();
                if (FromMonth == "--Select--")
                {
                    alert("Select From Month.");
                    $('#ddlFromMonth').focus();
                    return false;
                }
                 var ToMonth = $('#<%=ddlToMonth.ClientID%> :selected').text();
                if (ToMonth == "--Select--") {
                    alert("Select To Month.");
                    $('#ToMonth').focus();
                    return false;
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
                <table align="center" width="30%">
                    <tr align="center">
                        <td align="center" colspan="2">
                            <span runat="server" id="levelset" style="font-weight: bold; text-decoration: underline; border-style: none; font-family: Verdana; font-size: 14px; border-color: #E0E0E0; color: #8A2EE6">Leave Policy Setup</span>
                        </td>
                    </tr>
                    <tr align="center">
                        <td style="padding-top: 30px">
                            <asp:Label ID="lblLeaveType" runat="server" Text="Leave Type  " Font-Names="Arial"
                                Font-Size="12px"> </asp:Label>
                            <asp:DropDownList ID="ddlLeaveType" runat="server" SkinID="ddlRequired" OnSelectedIndexChanged="ddlLeaveType_SelectedIndexChanged" AutoPostBack="true" Width="200px"></asp:DropDownList>
                        </td>
                        <td>
                            <asp:Button ID="btnGo" runat="server" Text="Go" OnClick="btnGo_Click" CssClass="BUTTON" Width="50px" Height="25px" /></td>
                    </tr>
                </table>
            </center>
            <br />
            <br />
            <asp:Panel ID="Pnltable" runat="server" Visible="false">
                <center>
                    <table border="1" width="50%" align="center" class="box">
                        <tr>
                            <td class="spc">
                                <asp:Label ID="Label1" runat="server" Text="Maximum Continuous days" Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:TextBox ID="txtMaxContdays" runat="server"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td class="spc">
                                <asp:Label ID="Label2" runat="server" Text="Maximum days per Month" Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:TextBox ID="txtMaxdaysMonth" runat="server"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td class="spc">
                                <asp:Label ID="Label3" runat="server" Text="No of Minimum days" Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:TextBox ID="txtMinDays" runat="server"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td class="spc">
                                <asp:Label ID="Label4" runat="server" Text="Inbetween Holidays/Sunday will be considered as Leave" Font-Names="Arial"
                                    Font-Size="12px" > </asp:Label>
                            </td>
                            <td>
                                <asp:RadioButtonList ID="rdoHSInbetween" runat="server" RepeatDirection="Horizontal" OnSelectedIndexChanged="rdoHSInbetween_SelectedIndexChanged" AutoPostBack="true"
                                    Font-Bold="true">
                                    <asp:ListItem Value="1">Yes</asp:ListItem>
                                    <asp:ListItem Value="0">No</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>
                          <tr>
                            <td class="spc">
                                <asp:Label ID="Label13" runat="server" Text="Inbetween National Holidays will be considered as Leave" Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:RadioButtonList ID="rdoNationalHoliday" runat="server" RepeatDirection="Horizontal"
                                    Font-Bold="true">
                                    <asp:ListItem Value="1">Yes</asp:ListItem>
                                    <asp:ListItem Value="0">No</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>

                        <tr>
                            <td class="spc">
                                <asp:Label ID="Label5" runat="server" Text="Leave Starts with Holiday to be allowed" Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:RadioButtonList ID="rdoStartHoliday" runat="server" RepeatDirection="Horizontal"
                                    Font-Bold="true">
                                    <asp:ListItem Value="1">Yes</asp:ListItem>
                                    <asp:ListItem Value="0">No</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>
                        <tr>
                            <td class="spc">
                                <asp:Label ID="Label8" runat="server" Text="Leave Ends with Holiday to be allowed" Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:RadioButtonList ID="rdoEndHoliday" runat="server" RepeatDirection="Horizontal"
                                    Font-Bold="true">
                                    <asp:ListItem Value="1">Yes</asp:ListItem>
                                    <asp:ListItem Value="0">No</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>
                        <tr>
                            <td class="spc">
                                <asp:Label ID="Label9" runat="server" Text="Leave Starts with Sunday to be allowed" Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:RadioButtonList ID="rdoStartSunday" runat="server" RepeatDirection="Horizontal"
                                    Font-Bold="true">
                                    <asp:ListItem Value="1">Yes</asp:ListItem>
                                    <asp:ListItem Value="0">No</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>
                        <tr>
                            <td class="spc">
                                <asp:Label ID="Label10" runat="server" Text="Leave Ends with Sunday to be allowed" Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:RadioButtonList ID="rdoEndSunday" runat="server" RepeatDirection="Horizontal"
                                    Font-Bold="true">
                                    <asp:ListItem Value="1">Yes</asp:ListItem>
                                    <asp:ListItem Value="0">No</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>

                        <tr>

                            <td class="spc">
                                <asp:Label ID="Label7" runat="server" Text=" " Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:CheckBoxList ID="chkboxLeave" runat="server" DataTextField="Leave_Name" DataValueField="Leave_Code"
                                    Font-Names="Verdana" Font-Size="11px" RepeatColumns="4" RepeatDirection="vertical"
                                    TabIndex="7">
                                </asp:CheckBoxList>

                            </td>
                        </tr>
                        <tr>
                            <td></td>
                            <td>

                                <asp:Label ID="Label12" runat="server" Text="(Inbetween Holiday/Weekoff Consider Continuity)" Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                                <asp:RadioButtonList ID="rdoLeaveExConti" runat="server" RepeatDirection="Horizontal"
                                    Font-Bold="true">
                                    <asp:ListItem Value="1">Yes</asp:ListItem>
                                    <asp:ListItem Value="0">No</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>
                        <tr>
                            <td class="spc">
                                <asp:Label ID="Label6" runat="server" Text="Leave Taken Before days" Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:TextBox ID="txtTakenBefore" runat="server"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td class="spc">
                                <asp:Label ID="Label11" runat="server" Text="Maximum Continuous days for Attachment" Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:TextBox ID="txtAttachment" runat="server"></asp:TextBox>
                            </td>
                        </tr>
                    </table>
                </center>
            </asp:Panel>
            <br />
            <br />
            <center>
                <asp:Button ID="btnSubmit" runat="server" Text="Save" CssClass="BUTTON" Width="70px" Height="25px" Visible="false" OnClick="btnSubmit_Click" OnClientClick="return Validate()" />
            </center>

                 <asp:Panel ID="Panel1" runat="server" Visible="false">
                <center>
                    <table border="1" width="40%" align="center" class="box">
                        <tr>
                            <td class="spc">
                                <asp:Label ID="Label14" runat="server" Text="Calender Year" Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:RadioButtonList ID="rdoCalenderYear" runat="server" RepeatDirection="Horizontal"
                                    Font-Bold="true">
                                    <asp:ListItem Value="F">Full Year</asp:ListItem>
                                    <asp:ListItem Value="H">Half Year</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>
                         <tr>
                            <td class="spc">
                                <asp:Label ID="lblMonth" runat="server" Text="Half Month" Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:DropDownList ID="ddlFromMonth" runat="server" SkinID="ddlRequired">
                                    <asp:ListItem Value="" Text="--Select--"></asp:ListItem>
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
                                 <asp:DropDownList ID="ddlToMonth" runat="server" SkinID="ddlRequired">
                                    <asp:ListItem Value="" Text="--Select--"></asp:ListItem>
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
                            </td>
                 
                            <td>
                                <asp:Button ID="btnProcess" runat="server" Text="Process" CssClass="BUTTON" Width="70px" Height="25px"   OnClick="btnProcess_Click" />
                            </td>
                        </tr>
                        <tr>
                            <td class="spc">
                                <asp:Label ID="Label17" runat="server" Text="Leave Balance Sequencial deduction Method Automatic" Font-Names="Arial"
                                    Font-Size="12px"> </asp:Label>
                            </td>
                            <td>
                                <asp:RadioButtonList ID="rdodeduction" runat="server" RepeatDirection="Horizontal"
                                    Font-Bold="true">
                                    <asp:ListItem Value="Y">Yes</asp:ListItem>
                                    <asp:ListItem Value="N">No</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" align="center" style="padding: 20px">


                                <asp:GridView ID="grdLeave" runat="server" Width="50%" HorizontalAlign="Center"
                                    EmptyDataText="No Records Found" AllowSorting="True" AutoGenerateColumns="false"
                                    GridLines="None" CssClass="mGrid">
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-ForeColor="white" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSNumber" runat="server" Text='<%#  (grdLeave.PageIndex * grdLeave.PageSize) +((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Leave Code" Visible="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblLeaveCode" runat="server" Text='<%#Bind("Leave_code")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Leave Name" HeaderStyle-ForeColor="white"
                                            ItemStyle-HorizontalAlign="Left">
                                   
                                            <ItemTemplate>
                                                <asp:Label ID="lblLeaveName" runat="server" Text='<%# Bind("Leave_SName") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="New S.No" ItemStyle-Width="50%" HeaderStyle-ForeColor="white"
                                            ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:TextBox ID="txtSlNo" onkeypress="CheckNumeric(event);" runat="server" MaxLength="3" Text='<%# Bind("Leave_Sl_No") %>'
                                                    Width="50%" SkinID="MandTxtBox"></asp:TextBox>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                        VerticalAlign="Middle" />
                                </asp:GridView>

                            </td>
                        </tr>

                    </table>
                    <br />
                    <br />
                    <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="BUTTON" Width="70px" Height="25px" OnClick="btnSave_Click" OnClientClick="return gridValidate()" />

                </center>
            </asp:Panel>
            <div class="loading" align="center">
                Loading. Please wait.<br />
                <br />
                <img src="../../Images/loader.gif" alt="" />
            </div>
        </div>
    </form>
</body>
</html>
