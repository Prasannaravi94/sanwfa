<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ListedDR_DetailAdd.aspx.cs"
    Inherits="MasterFiles_MR_ListedDoctor_ListedDR_DetailAdd" %>

<%@ Register Src="~/UserControl/MenuUserControl_TP.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_TP_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Listed Doctor Detail Add</title>
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
    <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />
    <style type="text/css">
        .modal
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
        
        
        .space
        {
            padding: 3px 3px;
        }
        .sp
        {
            padding-left: 11px;
        }
        
        .style6
        {
            padding: 3px 3px;
            height: 28px;
        }
        .marRight
        {
            margin-right: 35px;
        }
        .boxshadow
        {
            -moz-box-shadow: 3px 3px 5px #535353;
            -webkit-box-shadow: 3px 3px 5px #535353;
            box-shadow: 3px 3px 5px #535353;
        }
        .roundbox
        {
            -moz-border-radius: 6px 6px 6px 6px;
            -webkit-border-radius: 6px;
            border-radius: 6px 6px 6px 6px;
        }
        .grd
        {
            border: 1;
            border-color: Black;
        }
        .roundbox-top
        {
            -moz-border-radius: 6px 6px 0 0;
            -webkit-border-radius: 6px 6px 0 0;
            border-radius: 6px 6px 0 0;
        }
        .roundbox-bottom
        {
            -moz-border-radius: 0 0 6px 6px;
            -webkit-border-radius: 0 0 6px 6px;
            border-radius: 0 0 6px 6px;
        }
        .gridheader, .gridheaderbig, .gridheaderleft, .gridheaderright
        {
            padding: 6px 6px 6px 6px;
            background: #003399 url(images/vertgradient.png) repeat-x;
            text-align: center;
            font-weight: bold;
            text-decoration: none;
            color: khaki;
        }
        .gridheaderleft
        {
            text-align: left;
        }
        .gridheaderright
        {
            text-align: right;
        }
        .gridheaderbig
        {
            font-size: 135%;
        }
             .closeLoginPanel
        {
            font-family: Verdana, Helvetica, Arial, sans-serif;
            height: 14px;
            font-size: 11px;
            font-weight: bold;
            position: absolute;
            top: -2px;
            right: 1px;
        }
        
        .closeLoginPanel a
        {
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
                var qual = $('#<%=ddlQual.ClientID%> :selected').text();
                if (qual == "---Select---") { alert("Select Qualification."); $('#ddlQual').focus(); return false; }
                var spec = $('#<%=ddlSpec.ClientID%> :selected').text();
                if (spec == "---Select---") { alert("Select Speciality."); $('#ddlSpec').focus(); return false; }
                var cat = $('#<%=ddlCatg.ClientID%> :selected').text();
                if (cat == "---Select---") { alert("Select Category."); $('#ddlCatg').focus(); return false; }
                var clas = $('#<%=ddlClass.ClientID%> :selected').text();
                var area = $('#<%=ddlTerritory.ClientID%> :selected').text();
                if (area == "---Select---") { alert("Select Area Cluster Name."); $('#ddlTerritory').focus(); return false; }                
                if (clas == "---Select---") { alert("Select Class."); $('#ddlClass').focus(); return false; }
                
               // if ($("#txtMobile").val() == "") { alert("Enter Mobile."); $('#txtMobile').focus(); return false; }
               // if ($("#txtDayTime").val() == "") { alert("Enter Time of meeting."); $('#txtDayTime').focus(); return false; }

                var sessionvalue = '<%= Session["div_code"] %>';
                if (sessionvalue != "29") {
                //if ($("#txtAddress1").val() == "") { alert("Enter Line-1."); $('#txtAddress1').focus(); return false; }
                }
            //    if ($("#txtCity").val() == "") { alert("Enter City."); $('#txtCity').focus(); return false; }
              //  if ($("#txtPin").val() == "") { alert("Enter Pincode."); $('#txtPin').focus(); return false; }
                
                var st = $('#<%=ddlState.ClientID%> :selected').text();
               // if (st == "---Select---") { alert("Select State."); $('#ddlState').focus(); return false; }
                //if ($("#FilUpImage").val() == "") { alert("Please Upload Visiting Card"); $('#FilUpImage').focus(); return false; }
               
                var Rt = $('#<%=RegType.ClientID%> :selected').text();
                if ($("#txtRegNo").val() != "") {
                if (Rt == "---Select---") { alert("Select RegType."); $('#RegType').focus(); return false; }
                }
              
            });
        }); 
    </script>

    <script type="text/javascript">
        function ValidatePAN() {
          
            var regex = /([A-Z]){5}([0-9]){4}([A-Z]){1}$/;
            if (regex.test($("#txtPANCard").val().toUpperCase())) {

            } else {
                alert("Invalid Pan Number.");
                return false;
            }
//var txtPANCard = document.getElementById("txtPANCard");
//var lblPANCard = document.getElementById("lblPANCard")
//var regex = /([A-Z]){5}([0-9]){4}([A-Z]){1}$/;
//if (regex.test(txtPANCard.value.toUpperCase())) {
//lblPANCard.style.visibility = "hidden";
//return true;
//} else {
//lblPANCard.style.visibility = "visible";
//return false;
//}
}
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
            <table width="62%">
                <tr>
                    <td colspan="4" align="left" style="border: 1px solid; background-color: #7AA3CC;">
                        <asp:Label ID="lblHead" runat="server" Text="  Personal Profile" Font-Size="14px"
                            Font-Names="Verdana" ForeColor="White"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                        &nbsp;
                    </td>
                    <td>
                        &nbsp;
                    </td>
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblName" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>Name of Doctor : </asp:Label>
                        DR.
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtName" runat="server" Width="220px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onkeypress="AlphaNumeric_NoSpecialChars(event)" onblur="this.style.backgroundColor='White'">
                        </asp:TextBox>
                    </td>
                   
                    <td class="space" align="left">
                        <asp:Label ID="lblDOB" runat="server" SkinID="lblMand" Text="Date of Birth "></asp:Label>
                    </td>
                     <td class="space" align="left">
                        <asp:DropDownList ID="ddlDobDate" runat="server" SkinID="ddlRequired" Width="50">
                            <asp:ListItem Value="01" Text="DD"></asp:ListItem>
                            <asp:ListItem Value="1" Text="01"></asp:ListItem>
                            <asp:ListItem Value="2" Text="02"></asp:ListItem>
                            <asp:ListItem Value="3" Text="03"></asp:ListItem>
                            <asp:ListItem Value="4" Text="04"></asp:ListItem>
                            <asp:ListItem Value="5" Text="05"></asp:ListItem>
                            <asp:ListItem Value="6" Text="06"></asp:ListItem>
                            <asp:ListItem Value="7" Text="07"></asp:ListItem>
                            <asp:ListItem Value="8" Text="08"></asp:ListItem>
                            <asp:ListItem Value="9" Text="09"></asp:ListItem>
                            <asp:ListItem Value="10" Text="10"></asp:ListItem>
                            <asp:ListItem Value="11" Text="11"></asp:ListItem>
                            <asp:ListItem Value="12" Text="12"></asp:ListItem>
                            <asp:ListItem Value="13" Text="13"></asp:ListItem>
                            <asp:ListItem Value="14" Text="14"></asp:ListItem>
                            <asp:ListItem Value="15" Text="15"></asp:ListItem>
                            <asp:ListItem Value="16" Text="16"></asp:ListItem>
                            <asp:ListItem Value="17" Text="17"></asp:ListItem>
                            <asp:ListItem Value="18" Text="18"></asp:ListItem>
                            <asp:ListItem Value="19" Text="19"></asp:ListItem>
                            <asp:ListItem Value="20" Text="20"></asp:ListItem>
                            <asp:ListItem Value="21" Text="21"></asp:ListItem>
                            <asp:ListItem Value="22" Text="22"></asp:ListItem>
                            <asp:ListItem Value="23" Text="23"></asp:ListItem>
                            <asp:ListItem Value="24" Text="24"></asp:ListItem>
                            <asp:ListItem Value="25" Text="25"></asp:ListItem>
                            <asp:ListItem Value="26" Text="26"></asp:ListItem>
                            <asp:ListItem Value="27" Text="27"></asp:ListItem>
                            <asp:ListItem Value="28" Text="28"></asp:ListItem>
                            <asp:ListItem Value="29" Text="29"></asp:ListItem>
                            <asp:ListItem Value="30" Text="30"></asp:ListItem>
                            <asp:ListItem Value="31" Text="31"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlDobMonth" runat="server" SkinID="ddlRequired" Width="50">
                            <asp:ListItem Value="01" Text="MM"></asp:ListItem>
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
                        <asp:DropDownList ID="ddlDobYear" runat="server" SkinID="ddlRequired" Width="60">
                            <asp:ListItem Selected="True" Value="1900" Text="YYYY"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                   
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblGender" runat="server" SkinID="lblMand"><span style="Color:Red">*</span>Sex</asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:RadioButtonList ID="rdoGender" Font-Names="Verdana" Font-Size="11px" runat="server"
                            RepeatDirection="Horizontal" RepeatLayout="Flow">
                            <asp:ListItem Value="M" Text=" Male " Selected="True"></asp:ListItem>
                            <asp:ListItem Value="F" Text=" Female"></asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                    
                       <td class="space" align="left">
                        <asp:Label ID="lblDOW" runat="server" SkinID="lblMand" Text="DOA "></asp:Label>
                    </td>
                    <td class="space" align="left">
                   
                        <asp:DropDownList ID="ddlDowDate" runat="server" SkinID="ddlRequired" Width="50">
                            <asp:ListItem Value="01" Text="DD"></asp:ListItem>
                            <asp:ListItem Value="1" Text="01"></asp:ListItem>
                            <asp:ListItem Value="2" Text="02"></asp:ListItem>
                            <asp:ListItem Value="3" Text="03"></asp:ListItem>
                            <asp:ListItem Value="4" Text="04"></asp:ListItem>
                            <asp:ListItem Value="5" Text="05"></asp:ListItem>
                            <asp:ListItem Value="6" Text="06"></asp:ListItem>
                            <asp:ListItem Value="7" Text="07"></asp:ListItem>
                            <asp:ListItem Value="8" Text="08"></asp:ListItem>
                            <asp:ListItem Value="9" Text="09"></asp:ListItem>
                            <asp:ListItem Value="10" Text="10"></asp:ListItem>
                            <asp:ListItem Value="11" Text="11"></asp:ListItem>
                            <asp:ListItem Value="12" Text="12"></asp:ListItem>
                            <asp:ListItem Value="13" Text="13"></asp:ListItem>
                            <asp:ListItem Value="14" Text="14"></asp:ListItem>
                            <asp:ListItem Value="15" Text="15"></asp:ListItem>
                            <asp:ListItem Value="16" Text="16"></asp:ListItem>
                            <asp:ListItem Value="17" Text="17"></asp:ListItem>
                            <asp:ListItem Value="18" Text="18"></asp:ListItem>
                            <asp:ListItem Value="19" Text="19"></asp:ListItem>
                            <asp:ListItem Value="20" Text="20"></asp:ListItem>
                            <asp:ListItem Value="21" Text="21"></asp:ListItem>
                            <asp:ListItem Value="22" Text="22"></asp:ListItem>
                            <asp:ListItem Value="23" Text="23"></asp:ListItem>
                            <asp:ListItem Value="24" Text="24"></asp:ListItem>
                            <asp:ListItem Value="25" Text="25"></asp:ListItem>
                            <asp:ListItem Value="26" Text="26"></asp:ListItem>
                            <asp:ListItem Value="27" Text="27"></asp:ListItem>
                            <asp:ListItem Value="28" Text="28"></asp:ListItem>
                            <asp:ListItem Value="29" Text="29"></asp:ListItem>
                            <asp:ListItem Value="30" Text="30"></asp:ListItem>
                            <asp:ListItem Value="31" Text="31"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlDowMonth" runat="server" SkinID="ddlRequired" Width="50">
                            <asp:ListItem Value="01" Text="MM"></asp:ListItem>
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
                        <asp:DropDownList ID="ddlDowYear" runat="server" SkinID="ddlRequired" Width="60">
                            <asp:ListItem Selected="True" Value="1900" Text="YYYY"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                   
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblQual" runat="server" SkinID="lblMand"><span style="Color:Red">*</span>Qualification </asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:DropDownList ID="ddlQual" runat="server" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </td>
                       <td class="space" align="left">
                        <asp:Label ID="lblDWA" runat="server" SkinID="lblMand" Text="Date Of Work Anniversary"></asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:DropDownList ID="ddlDWADate" runat="server" SkinID="ddlRequired" Width="50">
                            <asp:ListItem Value="01" Text="DD"></asp:ListItem>
                            <asp:ListItem Value="1" Text="01"></asp:ListItem>
                            <asp:ListItem Value="2" Text="02"></asp:ListItem>
                            <asp:ListItem Value="3" Text="03"></asp:ListItem>
                            <asp:ListItem Value="4" Text="04"></asp:ListItem>
                            <asp:ListItem Value="5" Text="05"></asp:ListItem>
                            <asp:ListItem Value="6" Text="06"></asp:ListItem>
                            <asp:ListItem Value="7" Text="07"></asp:ListItem>
                            <asp:ListItem Value="8" Text="08"></asp:ListItem>
                            <asp:ListItem Value="9" Text="09"></asp:ListItem>
                            <asp:ListItem Value="10" Text="10"></asp:ListItem>
                            <asp:ListItem Value="11" Text="11"></asp:ListItem>
                            <asp:ListItem Value="12" Text="12"></asp:ListItem>
                            <asp:ListItem Value="13" Text="13"></asp:ListItem>
                            <asp:ListItem Value="14" Text="14"></asp:ListItem>
                            <asp:ListItem Value="15" Text="15"></asp:ListItem>
                            <asp:ListItem Value="16" Text="16"></asp:ListItem>
                            <asp:ListItem Value="17" Text="17"></asp:ListItem>
                            <asp:ListItem Value="18" Text="18"></asp:ListItem>
                            <asp:ListItem Value="19" Text="19"></asp:ListItem>
                            <asp:ListItem Value="20" Text="20"></asp:ListItem>
                            <asp:ListItem Value="21" Text="21"></asp:ListItem>
                            <asp:ListItem Value="22" Text="22"></asp:ListItem>
                            <asp:ListItem Value="23" Text="23"></asp:ListItem>
                            <asp:ListItem Value="24" Text="24"></asp:ListItem>
                            <asp:ListItem Value="25" Text="25"></asp:ListItem>
                            <asp:ListItem Value="26" Text="26"></asp:ListItem>
                            <asp:ListItem Value="27" Text="27"></asp:ListItem>
                            <asp:ListItem Value="28" Text="28"></asp:ListItem>
                            <asp:ListItem Value="29" Text="29"></asp:ListItem>
                            <asp:ListItem Value="30" Text="30"></asp:ListItem>
                            <asp:ListItem Value="31" Text="31"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlDWAMonth" runat="server" SkinID="ddlRequired" Width="50">
                            <asp:ListItem Value="01" Text="MM"></asp:ListItem>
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
                        <asp:DropDownList ID="ddlDWAYear" runat="server" SkinID="ddlRequired" Width="60">
                            <asp:ListItem Selected="True" Value="1900" Text="YYYY"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                 
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblSpec" runat="server" SkinID="lblMand"><span style="Color:Red">*</span>Speciality </asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:DropDownList ID="ddlSpec" runat="server" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </td>
                    <td class="space" align="left">
                        <asp:Label ID="lblRegNo" runat="server" SkinID="lblMand" Text="Registration No "><span style="Color:Red">*</span>Registration No</asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtRegNo" runat="server" SkinID="MandTxtBox" MaxLength="15" onblur="this.style.backgroundColor='White'"
                            onfocus="this.style.backgroundColor='LavenderBlush'"></asp:TextBox>
                    </td>
                </tr>

                 <tr>
                     <td class="space" align="left">
                        <asp:Label ID="lblPANCard" runat="server" SkinID="lblMand" Text="PAN Card No"></asp:Label>
                    </td>
                     <td class="space" align="left">
                           <asp:TextBox ID="txtPANCard" runat="server" SkinID="MandTxtBox" MaxLength="10"  onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" Width="140px" ></asp:TextBox>
                         <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtPANCard"
                    Display="Dynamic" ForeColor="Red" ErrorMessage="Please Enter Correct PAN Card Number" ValidationExpression="[A-Z]{5}\d{4}[A-Z]{1}"></asp:RegularExpressionValidator>
                   
                     </td>

                     <%-- <tr>--%>
                    <td class="space" align="left">
                        <asp:Label ID="LRegType" runat="server" SkinID="lblMand" ><span style="Color:Red">*</span>Registration Type</asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:DropDownList ID="RegType"  runat="server" SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
                            <asp:ListItem Value="State" Text="State"></asp:ListItem>
                            <asp:ListItem Value="National" Text="National"></asp:ListItem>   
                            <asp:ListItem Value="Others" Text="Others"></asp:ListItem>
         
                        </asp:DropDownList>
                    </td> 
                <%-- </tr>--%>
                </tr>

                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblCatg" runat="server" SkinID="lblMand"><span style="Color:Red">*</span>Category </asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:DropDownList ID="ddlCatg" runat="server" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </td>
                    <td class="space" align="left">
                        <asp:Label ID="lblTerritory" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>Territory </asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:DropDownList ID="ddlTerritory" runat="server" SkinID="ddlRequired">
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
                                       <div style="height: 17px; position: relative; background-color: #4682B4; text-transform: capitalize;
                                        width: 100%; float: left" align="right">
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
                        <asp:Label ID="lblCommunication" SkinID="lblMand" runat="server" Text="Communication "></asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:RadioButtonList ID="rdoCommunication" runat="server" Font-Names="Verdana" Font-Size="11px"
                            RepeatDirection="Horizontal" RepeatLayout="Flow">
                            <asp:ListItem Value="C" Text=" Clinic " Selected="True"></asp:ListItem>
                            <asp:ListItem Value="H" Text=" Hospital "></asp:ListItem>
                            <asp:ListItem Value="R" Text=" Residence"></asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                    <td class="space" align="left">
                        <asp:Label ID="lblClass" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>Class </asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:DropDownList ID="ddlClass" runat="server" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td>
                        &nbsp;
                    </td>
                    <td>
                        &nbsp;
                    </td>
                </tr>
                <tr>
                    <td colspan="4" align="left" style="border: 1px solid; background-color: #7AA3CC;">
                        <asp:Label ID="lblHeadAddress" runat="server" ForeColor="White" Text=" Address  "
                            Font-Size="14px" Font-Names="Verdana"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                        &nbsp;
                    </td>
                    <td>
                        &nbsp;
                    </td>
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblAddress1" runat="server" SkinID="lblMand">
                            <%--<span style="Color:Red">*</span>--%>
                            Line-1</asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtAddress1" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" MaxLength="100" Width="300px"></asp:TextBox>
                    </td>
                    <td class="space" align="left">
                        <asp:Label ID="lblPin" runat="server" SkinID="lblMand">
                           <%-- <span style="Color:Red">*</span>--%>
                            PIN Code</asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtPin" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" Width="100px" onkeypress="CheckNumeric(event);"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblStreet" runat="server" SkinID="lblMand" Text="Line-2 "></asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtStreet" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" MaxLength="100" Width="300px"></asp:TextBox>
                    </td>
                    <td class="space" align="left">
                       <%-- <span style="Color:Red">*</span>--%>
                        <asp:Label ID="lblMobile" runat="server" SkinID="lblMand" Text="Mobile No "></asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtMobile" runat="server" SkinID="MandTxtBox" MaxLength="10" onkeypress="CheckNumeric(event);" onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" Width="140px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblCity" runat="server" SkinID="lblMand" >
                            <%--<span style="Color:Red">*</span>--%>
                            City</asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtCity" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" MaxLength="100" Width="211px"></asp:TextBox>
                    </td>
                    <td class="space" align="left">
                        <asp:Label ID="lblTel" runat="server" SkinID="lblMand" Text="Tel No"></asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtTel" runat="server" SkinID="MandTxtBox" onkeypress="CheckNumeric(event);" onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" Width="100px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblState" runat="server" SkinID="lblMand" >
                            <%--<span style="Color:Red">*</span>--%>
                            State</asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:DropDownList ID="ddlState" runat="server" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </td>
                    <td class="space" align="left">
                        <asp:Label ID="lblEMail" runat="server" SkinID="lblMand" Text="Email ID "></asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtEMail" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" Width="100px"></asp:TextBox>
                    </td>
                </tr>
                 <%-- <tr>
                     <td class="space" align="left">
                        <asp:Label ID="lblPANCard" runat="server" SkinID="lblMand" Text="PAN Card No"></asp:Label>
                    </td>
                     <td class="space" align="left">
                           <asp:TextBox ID="txtPANCard" runat="server" SkinID="MandTxtBox" MaxLength="10"  onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" Width="140px" ></asp:TextBox>
                         <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtPANCard"
                    Display="Dynamic" ForeColor="Red" ErrorMessage="Please Enter Correct PAN Card Number" ValidationExpression="[A-Z]{5}\d{4}[A-Z]{1}"></asp:RegularExpressionValidator>
                   
                     </td>
                </tr>--%>
                <tr>
                    <td>
                        &nbsp;
                    </td>
                    <td>
                        &nbsp;
                    </td>
                </tr>
                <tr>
                    <td colspan="4" align="left" style="border: 1px solid; background-color: #7AA3CC;">
                        <asp:Label ID="lblHeadingPractice" runat="server" ForeColor="White" Text=" Practice Profile"
                            Font-Size="14px" Font-Names="Verdana"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                        &nbsp;
                    </td>
                    <td>
                        &nbsp;
                    </td>
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblwork" runat="server" SkinID="lblMand" Text="Working Place"></asp:Label>
                    </td>
                    <td colspan="6" align="left">
                        <asp:RadioButtonList ID="rdoProfile" runat="server" Font-Names="Verdana" Font-Size="11px"
                            RepeatDirection="Horizontal" Width="650px">
                            <asp:ListItem Value="1" Text=" Private Nursing Home " Selected="True"></asp:ListItem>
                            <asp:ListItem Value="2" Text=" Govt College "></asp:ListItem>
                            <asp:ListItem Value="3" Text=" Private Institution / Corporate Hospital "></asp:ListItem>
                            <asp:ListItem Value="4" Text=" Private Practice"></asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblVisit" runat="server" SkinID="lblMand" Text="Visiting Days "></asp:Label>
                    </td>
                    <td colspan="6" align="left">
                        <asp:CheckBoxList ID="chkVisit" runat="server" Font-Names="Verdana" Font-Size="11px"
                            RepeatColumns="7" RepeatDirection="Horizontal" CellPadding="5" CellSpacing="5">
                            <asp:ListItem Value="0">&nbsp;Sunday&nbsp;&nbsp;</asp:ListItem>
                            <asp:ListItem Value="1">&nbsp;Monday&nbsp;&nbsp;</asp:ListItem>
                            <asp:ListItem Value="2">&nbsp;Tuesday&nbsp;&nbsp;</asp:ListItem>
                            <asp:ListItem Value="3">&nbsp;Wednesday&nbsp;&nbsp; </asp:ListItem>
                            <asp:ListItem Value="4">&nbsp;Thursday&nbsp;&nbsp;</asp:ListItem>
                            <asp:ListItem Value="5">&nbsp;Friday&nbsp;&nbsp;</asp:ListItem>
                            <asp:ListItem Value="6">&nbsp;Saturday</asp:ListItem>
                        </asp:CheckBoxList>
                    </td>
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblIUI" runat="server" SkinID="lblMand" Text="IUI Cycle"></asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtIUICycle" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" Width="100px"></asp:TextBox>
                    </td>
                    <td class="space" align="left">
                      <%--  <span style="Color:Red">*</span>--%>
                        <asp:Label ID="lblDayTime" runat="server" SkinID="lblMand" Text="Time of meeting"></asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtDayTime" runat="server" SkinID="MandTxtBox" TextMode="Time" format="HH:mm" onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" Width="100px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblAvg" runat="server" SkinID="lblMand" Text="Average Number of Patients Per Day (Approx.) "></asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtAvg" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" Width="100px"></asp:TextBox>
                    </td>
                    <td class="space" align="left">
                        <asp:Label ID="lblHospital" runat="server" SkinID="lblMand" Text="Hospital Name"></asp:Label>
                    </td>
                    <td class="space" align="left">
                        <%--<asp:TextBox ID="txtHospital" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" Width="100px"></asp:TextBox>--%>
                        <asp:Label runat="server" ID="txtHospital"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblHosAddr" runat="server" SkinID="lblMand" Text="Hospital Address"></asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtHosAddress" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" Width="200px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblPatientClass" runat="server" SkinID="lblMand" Text="Class of Patients"></asp:Label>
                    </td>
                    <td colspan="3" class="space" align="left">
                        <asp:CheckBoxList ID="chkPatientClass" Font-Names="Verdana" Font-Size="11px" runat="server"
                            RepeatDirection="Horizontal" RepeatColumns="4" CellPadding="3" CellSpacing="3">
                            <asp:ListItem Value="1">&nbsp;Higher&nbsp;&nbsp;</asp:ListItem>
                            <asp:ListItem Value="2">&nbsp;Upper Middle&nbsp;&nbsp;</asp:ListItem>
                            <asp:ListItem Value="3">&nbsp;Middle&nbsp;&nbsp;</asp:ListItem>
                            <asp:ListItem Value="4">&nbsp;Lower&nbsp;&nbsp;</asp:ListItem>
                        </asp:CheckBoxList>
                    </td>
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblConsultation" runat="server" SkinID="lblMand" Text="Consultation Fees"></asp:Label>
                    </td>
                    <td colspan="3" class="space" align="left">
                        <asp:RadioButtonList ID="rdoFees" runat="server" Font-Names="Verdana" Font-Size="11px"
                            RepeatDirection="Horizontal" RepeatColumns="3">
                            <asp:ListItem Value="1" Text=" > Rs.500"></asp:ListItem>
                            <asp:ListItem Value="2" Text=" Rs.200 to 500"></asp:ListItem>
                            <asp:ListItem Value="3" Text=" < Rs.200"></asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="Label1" runat="server" SkinID="lblMand">Priveleged Customer</asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:RadioButtonList ID="rdocustomer" Font-Names="Verdana" Font-Size="11px" runat="server"
                            RepeatDirection="Horizontal" RepeatLayout="Flow">
                            <asp:ListItem Value="Y" Text=" Yes " ></asp:ListItem>
                            <asp:ListItem Value="N" Text=" No" Selected="True"></asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                </tr>
                 <tr>
                     <td class="space" align="left">
                         <asp:Label ID="Label3" runat="server" SkinID="lblMand">Attachement Type</asp:Label>
                     </td>
                     <td class="space" align="left">
                          <asp:DropDownList ID="AttachmentType"  runat="server" SkinID="ddlRequired">
                              <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
                              <asp:ListItem Value="visiting card" Text="visiting card"></asp:ListItem>
                              <asp:ListItem Value="Rx" Text="Rx"></asp:ListItem>   
    
         
                          </asp:DropDownList>
                     </td>
                 </tr>
                                <tr>
                   <td align="left" class="stylespc">
                          <asp:Label ID="Label30" runat="server" SkinID="lblMand">Visiting Card Upload</asp:Label>
                       </td>
                               <td align="left" class="stylespc">
                               <asp:FileUpload ID="FilUpImage" runat="server" />
                                 <div id="dvPreview" width="250px">
                                   </div>
                                     </td>
                                 </tr>
                             <tr>
                          <td align="left" class="stylespc">
                              <asp:Label ID="lblVis" runat="server" SkinID="lblMand"></asp:Label>
                                            </td>
                           <td align="left" class="stylespc">
                                     <asp:Panel runat="server" ID="pnlVis">
                                     <asp:DataList ID="dtvis" runat="server" HorizontalAlign="Center">
                                           <ItemTemplate>
                                               <div>
                                            <asp:Image ID="imgHome" ImageUrl='<%# Eval("Visiting_Card") %>' Width="200px" ImageAlign="Top"
                                                   runat="server" />
                                                </div>
                                 </ItemTemplate>
                            </asp:DataList>
                              </asp:Panel>
                        </td>
                    </tr>
                 <tr>
                    <td>
                        &nbsp;
                    </td>
                    <td>
                        &nbsp;
                    </td>
                </tr>
                <tr>
                    <td colspan="4" align="left" style="border: 1px solid; background-color: #7AA3CC;">
                        <asp:Label ID="lbladdinfo" runat="server" ForeColor="White" Text="Additional Info"
                            Font-Size="14px" Font-Names="Verdana" ></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                        &nbsp;
                    </td>
                    <td>
                        &nbsp;
                    </td>
                </tr>
                <tr>                    
                    <td class="space" align="left">
                        <asp:Label ID="lbldoctype" runat="server"  SkinID="lblMand" >
                            <%--<span style="Color:Red">*</span>--%>
                            Doctor Type</asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:DropDownList ID="ddldoctype"  runat="server" SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Supporter"></asp:ListItem>
                            <asp:ListItem Value="2" Text="Decision Maker"></asp:ListItem>                             
                        </asp:DropDownList>
                    </td>              
                    <td class="space" align="left">
                        <asp:Label ID="lbldocsubtyp" runat="server"  SkinID="lblMand" >
                            <%--<span style="Color:Red">*</span>--%>
                            Doctor Sub-Type</asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:DropDownList ID="ddldocsubtyp"  runat="server" SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Non-Member"></asp:ListItem>
                            <asp:ListItem Value="2" Text="D&TC Member"></asp:ListItem>                             
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lbldcodesig" runat="server" SkinID="lblMand" >
                        <%--    <span style="Color:Red">*</span>--%>
                            Doctor Designation</asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:DropDownList ID="ddldocdesig"  runat="server" SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Assistant"></asp:ListItem>
                            <asp:ListItem Value="2" Text="HOD"></asp:ListItem>   
                            <asp:ListItem Value="3" Text="Jr. Consultant"></asp:ListItem>
                            <asp:ListItem Value="4" Text="Sr. Consultant"></asp:ListItem>   
                            <asp:ListItem Value="5" Text="Student"></asp:ListItem>  
                        </asp:DropDownList>
                    </td> 
                    <td class="space" align="left">
                        <asp:Label ID="lblegmdpoten" runat="server" SkinID="lblMand" Text="EHMD potential"></asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtpotential" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" Width="100px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblinsname" runat="server" SkinID="lblMand" Text="Institution Name"></asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtinstname" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" Width="100px"></asp:TextBox>
                    </td>
                    <td class="space" align="left">
                        <asp:Label ID="lblUctyname" runat="server" SkinID="lblMand" Text="University Name"></asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtUctyname" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                            onblur="this.style.backgroundColor='White'" Width="100px"></asp:TextBox>
                    </td>
                </tr>
               <%-- <tr>
                    <td class="space" align="left">
                        <asp:Label ID="LRegType" runat="server" SkinID="lblMand" >Registration Type</asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:DropDownList ID="RegType"  runat="server" SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
                            <asp:ListItem Value="State" Text="State"></asp:ListItem>
                            <asp:ListItem Value="National" Text="National"></asp:ListItem>   
                            <asp:ListItem Value="Others" Text="Others"></asp:ListItem>
         
                        </asp:DropDownList>
                    </td> 
                 </tr>--%>
            </table>
            <br />
            <table>
                <tr>
                    <td>
                        <asp:Button ID="btnSave" runat="server" Width="60px" Height="25px" Text="Save" OnClick="btnSave_Click"
                            CssClass="BUTTON" />&nbsp;&nbsp;
                        <asp:Button ID="btnClear" runat="server" Width="60px" Height="25px" Text="Clear"
                            OnClick="btnClear_Click" CssClass="BUTTON" />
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
    </form>
</body>
</html>
