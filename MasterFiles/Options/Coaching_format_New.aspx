<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Coaching_format_New.aspx.cs"
    Inherits="MasterFiles_Options_Coaching_format_New" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_TP_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Coaching Format</title>
    <script src="../../JsFiles/CommonValidation.js" type="text/javascript"></script>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
    <link type="text/css" rel="stylesheet" href="../../css/Grid.css" />
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <style type="text/css">
        .auto-style1
        {
            width: 365px;
        }
        
        .vertical
        {
            writing-mode: bt-lr;
            -webkit-transform: rotate(270deg);
            -moz-transform: rotate(270deg);
            -o-transform: rotate(270deg);
            -ms-transform: rotate(270deg);
            transform: rotate(270deg);
            white-space: nowrap;
            display: block;
            bottom: 0;
            width: 45px;
        }
        
        .auto-style2
        {
            width: 801px;
        }
        
        .auto-style3
        {
            height: 30px;
            width: 297px;
        }
        
        .auto-style4
        {
            width: 297px;
        }
        
        .auto-style5
        {
            height: 152px;
            width: 900px;
        }
        
        .auto-style7
        {
            width: 69px;
        }
        
        .auto-style10
        {
            height: 29px;
            width: 69px;
        }
        
        #add_family_det
        {
            height: 17px;
        }
        
        .auto-style11
        {
            width: 28px;
        }
        
        .auto-style12
        {
            width: 100px;
        }
        
        .auto-style13
        {
            width: 90px;
        }
        
        .auto-style14
        {
            width: 40px;
        }
        
        .auto-style15
        {
            width: 150px;
        }
        
        .auto-style17
        {
            width: 472px;
        }
        
        .auto-style18
        {
            width: 472px;
            height: 30px;
        }
        .auto-style6
        {
            width: 33px;
            height: 112px;
        }
    </style>
    <script src="http://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.7.js" type="text/javascript"></script>
    <script src="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/jquery-ui.js" type="text/javascript"></script>
    <link href="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/themes/humanity/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript">

        var j = jQuery.noConflict();
        j(document).ready(function () {
            j('.DOBDate').datepicker
                ({
                    changeMonth: true,
                    changeYear: true,
                    yearRange: '1930:' + new Date().getFullYear().toString(),
                    //                yearRange: "2010:2017",
                    dateFormat: 'dd/mm/yy'
                });
        });

    </script>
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
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
    <link href="../../css/stylesheet.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <script type="text/javascript">
            function rbSelectedValue() {

                var ddlRCPA1 = document.getElementById('<%=ddlRCPA1.ClientID%>').value;
                var ddlRCPA2 = document.getElementById('<%=ddlRCPA2.ClientID%>').value;
                var ddlPreCD1 = document.getElementById('<%=ddlPreCD1.ClientID%>').value;
                var ddlPreCD2 = document.getElementById('<%=ddlPreCD2.ClientID%>').value;
                var ddlPreCD3 = document.getElementById('<%=ddlPreCD3.ClientID%>').value;
                var ddlDC_1 = document.getElementById('<%=ddlDC_1.ClientID%>').value;
                var ddlDC_2 = document.getElementById('<%=ddlDC_2.ClientID%>').value;
                var ddlDC_3 = document.getElementById('<%=ddlDC_3.ClientID%>').value;
                var ddlDC_4 = document.getElementById('<%=ddlDC_4.ClientID%>').value;
                var ddlPost_Call = document.getElementById('<%=ddlPost_Call.ClientID%>').value;
                var ddlHdhealth_1 = document.getElementById('<%=ddlHdhealth_1.ClientID%>').value;
                var ddlHdhealth_2 = document.getElementById('<%=ddlHdhealth_2.ClientID%>').value;
                var ddlHdhealth_3 = document.getElementById('<%=ddlHdhealth_3.ClientID%>').value;
                var ddlBdhealth_1 = document.getElementById('<%=ddlBdhealth_1.ClientID%>').value;
                var ddlBdhealth_2 = document.getElementById('<%=ddlBdhealth_2.ClientID%>').value;
                var ddlBdhealth_3 = document.getElementById('<%=ddlBdhealth_3.ClientID%>').value;
                var ddlCus_con_1 = document.getElementById('<%=ddlCus_con_1.ClientID%>').value;
                var ddlCus_con_2 = document.getElementById('<%=ddlCus_con_2.ClientID%>').value;
                var ddlCus_con_3 = document.getElementById('<%=ddlCus_con_3.ClientID%>').value;
                var ddlDays_wrk = document.getElementById('<%=ddlDays_wrk.ClientID%>').value;
                var ddlDev_Plan_Num = document.getElementById('<%=ddlDev_Plan_Num.ClientID%>').value;


                var txtRCPA1 = document.getElementById("txtRCPA1").value;
                var txtRCPA2 = document.getElementById("txtRCPA2").value;
                var txtPreCD_1 = document.getElementById("txtPreCD_1").value;
                var txtPreCD_2 = document.getElementById("txtPreCD_2").value;
                var txtPreCD_3 = document.getElementById("txtPreCD_3").value;
                var txtDC_1 = document.getElementById("txtDC_1").value;
                var txtDC_2 = document.getElementById("txtDC_2").value;
                var txtDC_3 = document.getElementById("txtDC_3").value;
                var txtDC_4 = document.getElementById("txtDC_4").value;
                var txtPost_Call = document.getElementById("txtPost_Call").value;
                var txtHdhealth_1 = document.getElementById("txtHdhealth_1").value;
                var txtHdhealth_2 = document.getElementById("txtHdhealth_2").value;
                var txtHdhealth_3 = document.getElementById("txtHdhealth_3").value;
                var txtBdhealth_1 = document.getElementById("txtBdhealth_1").value;
                var txtBdhealth_2 = document.getElementById("txtBdhealth_2").value;
                var txtBdhealth_3 = document.getElementById("txtBdhealth_3").value;
                var txtCus_con_1 = document.getElementById("txtCus_con_1").value;
                var txtCus_con_2 = document.getElementById("txtCus_con_2").value;
                var txtCus_con_3 = document.getElementById("txtCus_con_3").value;
                var txtDays_wrk = document.getElementById("txtDays_wrk").value;
                var txtDev_Plan_1 = document.getElementById("txtDev_Plan_1").value;
                var txtDev_Plan_2 = document.getElementById("txtDev_Plan_2").value;
                var txtDev_Plan_3 = document.getElementById("txtDev_Plan_3").value;


                if (txtRCPA1.length < 30) {
                    alert("Should enter minimum 30 charaters in Customer profiling on prescription habit,brand preference");
                        //alert("test");
                    OnClientClick = "return false;"
                    $(txtRCPA1).focus();
                        return false;
                    }
                    if (txtRCPA2.length < 30) {
                        alert("Should enter minimum 30 charaters in Business potential,Superiority over competition");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtRCPA2).focus();
                        return false;
                    }
                    if (txtPreCD_1.length < 30) {
                        alert("Should enter minimum 30 charaters in RBM understands customer Profile from BE");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtPreCD_1).focus();
                        return false;
                    }
                    if (txtPreCD_2.length < 30) {
                        alert("Should enter minimum 30 charaters in Validation of information by RBM through RCPA & Competition understanding");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtPreCD_2).focus();
                        return false;
                    }
                    if (txtPreCD_3.length < 30) {
                        alert("Should enter minimum 30 charaters in .RBM understands BE's  Call objective (What,How,How Much)");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtPreCD_3).focus();
                        return false;
                    }
                    if (txtDC_1.length < 30) {
                        alert("Should enter minimum 30 charaters in Call Opening with clear objective statement for core brand /Multi brand focus,bridges with previous call");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtDC_1).focus();
                        return false;
                    }
                    if (txtDC_2.length < 30) {
                        alert("Should enter minimum 50 charaters in Customizes communication as per the identified conversion points,establishes superiority over prescribed brand.Utilizes relevant Scientific material for effectiveness");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtDC_2).focus();
                        return false;
                    }
                    if (txtDC_3.length < 30) {
                        alert("Should enter minimum 30 charaters in Demonstrates listening skills /Acknowledges & Handles objection with patient centric benefit");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtDC_3).focus();
                        return false;
                    }
                    if (txtDC_4.length < 30) {
                        alert("Should enter minimum 30 charaters in Seeks Closing commitment in alignment with business objective,highlighting indication & quantified prescription demand");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtDC_4).focus();
                        return false;
                    }
                    if (txtPost_Call.length < 30) {
                        alert("Should enter minimum 30 charaters in 1.Reinforce strength 2.Focus areas which will bring effectiveness 3.Action plan");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtPost_Call).focus();
                        return false;
                    }
                    if (txtHdhealth_1.length < 30) {
                        alert("Should enter minimum 30 charaters in PCPM progress, Growth & Achievement%");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtHdhealth_1).focus();
                        return false;
                    }
                    if (txtHdhealth_2.length < 30) {
                        alert("Should enter minimum 30 charaters in Primary versus Secondary trend");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtHdhealth_2).focus();
                        return false;
                    }
                    if (txtHdhealth_3.length < 30) {
                        alert("Should enter minimum 30 charaters in Stockist level DOC");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtHdhealth_3).focus();
                        return false;
                    }
                    if (txtBdhealth_1.length < 30) {
                        alert("Should enter minimum 30 charaters in Core brand primary versus secondary progress");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtBdhealth_1).focus();
                        return false;
                    }
                    if (txtBdhealth_2.length < 30) {
                        alert("Should enter minimum 30 charaters in Core brand DOC at Headquarter");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtBdhealth_2).focus();
                        return false;
                    }
                    if (txtBdhealth_3.length < 30) {
                        alert("Should enter minimum 30 charaters in Campaign doctor conversion status");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtBdhealth_3).focus();
                        return false;
                    }
                    if (txtCus_con_1.length < 30) {
                        alert("Should enter minimum 30 charaters in Coverage trend");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtCus_con_1).focus();
                        return false;
                    }
                    if (txtCus_con_2.length < 30) {
                        alert("Should enter minimum 30 charaters in Coverage of focused speciality");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtCus_con_2).focus();
                        return false;
                    }
                    if (txtCus_con_3.length < 30) {
                        alert("Should enter minimum 30 charaters in Missed doctors (Last three months)");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtCus_con_3).focus();
                        return false;
                    }
                    if (txtDays_wrk.length < 30) {
                        alert("Should enter minimum 30 charaters in Patchwise planning adherence");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtDays_wrk).focus();
                        return false;
                    }
                    if (txtDev_Plan_1.length < 30) {
                        alert("Should enter minimum 30 charaters in Coaching goal for the Cycle");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtDev_Plan_1).focus();
                        return false;
                    }
                    if (txtDev_Plan_2.length < 30) {
                        alert("Should enter minimum 30 charaters in Reality (current Findings)");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtDev_Plan_2).focus();
                        return false;
                    }
                    if (txtDev_Plan_3.length < 30) {
                        alert("Should enter minimum 30 charaters in Agreed action Plan & Way Forward");
                        //alert("test");
                        OnClientClick = "return false;"
                        $(txtDev_Plan_3).focus();
                        return false;
                    }
                return true;
            }
        </script>


        <script type="text/javascript">
            function gobutton() {
                var setup = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (setup == "---Select the FieldForce---") { alert("Select the FieldForce Name."); $('#ddlFieldForce').focus(); return false; }
                var month = $('#<%=ddlMonth.ClientID%> :selected').text();
                if (month == "---Select---") { alert("Select the Month."); $('#ddlMonth').focus(); return false; }
                var year = $('#<%=ddlyear.ClientID%> :selected').text();
                if (year == "--Select--") { alert("Select the Year."); $('#ddlyear').focus(); return false; }

                if ($("#txtTerritory").val() == "----Select----") { alert("Select the AreaWorked."); $('#txtTerritory').focus(); return false; }
                if ($("#txt_date").val() == "") { alert("Enter Date."); $('#txt_date').focus(); return false; }

                var txt_date = document.getElementById("txt_date").value;
                if (setup == "---Select the FieldForce---" || month == "---Select---" || year == "--Select--" || territory == "---Select---" || txt_date == " ") {
                    OnClientClick = "return false;"
                }
                else
                    OnClientClick = "return true;"
            };
        </script>

        <div id="Divid" runat="server">
        </div>
        <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
             </asp:ToolkitScriptManager>
        <br />
        <%--<table align="right"><tr><td>
            <asp:Button ID="btnback" runat="server" Text="Back" OnClick="btn_bk_click" BackColor="LightBlue"/>
        </td></tr></table>--%>
        <center>
                <table>
                    <tr>
                        <td align="left" class="stylespc" style="width: 100px">
                            <asp:Label ID="lblFilter" runat="server" Text="Filed Force Name " SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired" AutoPostBack="true" OnSelectedIndexChanged="ddl_selected_index_changed">
                                <asp:ListItem Selected="True">---Select---</asp:ListItem>
                            </asp:DropDownList>
                            <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired">
                            </asp:DropDownList>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblhq" runat="server" Text="HQ:" SkinID="lblMand"></asp:Label>
                            <asp:Label ID="lblhhq" runat="server" Text="" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:Label ID="mon" runat="server" Text="Month"></asp:Label>&nbsp;
                                    <asp:DropDownList ID="ddlMonth" runat="server" SkinID="ddlRequired" TabIndex="14">
                                        <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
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
                            <asp:Label ID="yr" runat="server" Text="Year"></asp:Label>&nbsp;
                     <asp:DropDownList ID="ddlyear" runat="server" SkinID="ddlRequired" TabIndex="15">
                     </asp:DropDownList></td>

                    </tr>
                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblTerritory" SkinID="lblMand" runat="server">Area Worked </asp:Label>
                        </td>
                        <td align="left" class="stylespc">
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
                        <td>
                            <asp:Label ID="lbl_Received_date" runat="server" SkinID="lblMand">Date:</asp:Label>
                            &nbsp;&nbsp;
                    <asp:TextBox ID="txt_date" runat="server" SkinID="TxtBxNumOnly" Width="55px" Height="22px" MaxLength="10"
                        CssClass="DOBDate" onfocus="this.style.backgroundColor='#E0EE9D'" onblur="this.style.backgroundColor='White'"
                        onkeypress="CheckNumeric(event);" TabIndex="8"></asp:TextBox>
                        </td>
                        <td>
                            <asp:Button ID="btn_go" runat="server" Text="Go" OnClick="btn_go_click" 
                                onclientclick="javascript: return gobutton();" BackColor="LightBlue" 
                                Height="22px" Width="40px" />
                        </td>

                    </tr>
                </table>
                <center>
                    <table id="tablenorec" runat="server" visible="false">
                        <tr>
                            <td>
                                <asp:Label ID="lblnorec" runat="server" Text="" ForeColor="Red" Font-Bold="true" Font-Size="20px"></asp:Label>
                            </td>
                        </tr>
                    </table>
                </center>
                <br />
                    


                    <table id="table2" runat="server" align="center" visible="false">
                        <tr>
                            <td class="auto-style5">
                                <table width="100%" border="1">
                              

<tr>
                                          <td style="background-color:#808080" align="Center" >
                                            <table>
                                                <tr>
                                                    <td >
                                                       
                                                        <asp:Label ID="Label34" runat="server" Text=" " CssClass="vertical" Font-Bold="true"></asp:Label></td>
                                                </tr>
                                            </table>
                                        </td>
                                       <td class="auto-style10" style="background-color:#808080">
                                            <table border="1" width="100%">
                                                <tr style="background-color:LightBlue">
                                                       <td align="center">
                                                           <asp:Label runat="server" ID="Label35" Text="Field coaching" Width="300px"  Font-Bold="true"></asp:Label>
                                                      </td>
                                                    <td align="center">
                                                        <asp:Label runat="server" ID="Label36" Width="420px"   Text="Key parameters" Font-Bold="true"></asp:Label> </td>
                                                    <td align="center">
                                                    <asp:Label runat="server" ID="Label37" Text="Rating on a scale of 1-10" Width="93px"  SkinID="ddlRequired" Font-Bold="true"></asp:Label> 
                                                        
                                             
                                              </td>     
                                                    <td align="center">
                                                     <asp:Label runat="server" ID="Label2" Text="Findings" Width="430px"  SkinID="ddlRequired" Font-Bold="true"></asp:Label> 
                                                    
                                                    
                                                      </td>
                                                </tr>
                                            </table>
                                        </td>

                                    </tr>


                                    <tr>
                                          <td style="background-color:#e6ccff" align="Center" >
                                            <table>
                                                <tr>
                                                    <td >
                                                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                        <asp:Label ID="lblhealth" runat="server" Text="Pre Call" CssClass="vertical" Font-Bold="true"></asp:Label></td>
                                                </tr>
                                            </table>
                                        </td>
                                       <td class="auto-style10" style="background-color:#808080">
                                            <table border="1" width="100%">
                                                <tr style="background-color:#e6ccff">
                                                       <td rowspan="2" >
                                                           <asp:Label runat="server" ID="Label33" Text="RCPA" Width="300px"  Font-Bold="true"></asp:Label>
                                                      </td>
                                                    <td>
                                                        <asp:Label runat="server" ID="pa1" Width="420px"  Text="Customer profiling on prescription habit,brand preference"></asp:Label></td>
                                                    <td>
                                                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                      <asp:DropDownList ID="ddlRCPA1" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                              </td>     
                                                    <td>
                                                      <textarea id="txtRCPA1" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                                <tr style="background-color:#e6ccff">
                                                   
                                                    <td>
                                                    <asp:Label runat="server" ID="Label1" Width="420px"  Text="Business potential,Superiority over competition"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlRCPA2" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              </td>     
                                                    <td>
                                                      <textarea id="txtRCPA2" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                               
                                            </table>
                                        </td>

                                    </tr>
                                    

                                    <tr>
                                          <td style="background-color:#FFE5CC" align="Center"  rowspan="3" >
                                            <table>
                                                <tr>
                                                    <td >
                                                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                        <asp:Label ID="Label6" runat="server" Text="On the Job Coaching" CssClass="vertical" Font-Bold="true"></asp:Label></td>
                                                </tr>
                                            </table>
                                        </td>
                                       <td class="auto-style10" style="background-color:#808080">
                                            <table border="1" width="100%">
                                                <tr style="background-color:#FFE5CC">
                                                       <td rowspan="3">
                                                         <asp:Label runat="server" ID="Label32" Text="Pre call discussion" Width="300px"  Font-Bold="true"></asp:Label>
                                                       </td>
                                                    <td>
                                                        <asp:Label runat="server" ID="Label7" Width="420px"  Text="RBM understands customer Profile from BE"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlPreCD1" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                              </td>     
                                                    <td>
                                                      <textarea id="txtPreCD_1" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                                <tr style="background-color:#FFE5CC">
                                                   
                                                    <td>
                                                    <asp:Label runat="server" ID="Label8" Width="420px"  Text="Validation of information by RBM through RCPA & Competition understanding"></asp:Label></td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlPreCD2"  Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              </td>     
                                                    <td>
                                                      <textarea id="txtPreCD_2" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                                  <tr style="background-color:#FFE5CC">
                                                   
                                                    <td>
                                                    <asp:Label runat="server" ID="Label22" Width="420px"   Text="RBM understands BE's  Call objective (What,How,How Much)"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlPreCD3" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              </td>     
                                                    <td>
                                                      <textarea id="txtPreCD_3" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr> 
                                            </table>
                                        </td>

                                    </tr>
                                    <tr>
                                           
                                       <td class="auto-style10" style="background-color:#808080">
                                            <table border="1" width="100%">
                                                <tr style="background-color:#FFE5CC">
                                                       <td rowspan="4">
                                                        <asp:Label runat="server" ID="Label31" Text="During the call" Width="300px"  Font-Bold="true"></asp:Label>
                                                      </td>
                                                    <td>
                                                        <asp:Label runat="server" ID="Label10" Width="420px"   Text="Call Opening with clear objective statement for core brand /Multi brand focus,bridges with previous call"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlDC_1" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                              </td>     
                                                    <td>
                                                      <textarea id="txtDC_1" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                                <tr style="background-color:#FFE5CC">
                                                   
                                                    <td>
                                                    <asp:Label runat="server" ID="Label11" Width="420px"   Text="Customizes communication as per the identified conversion points,establishes superiority over prescribed brand.Utilizes relevant Scientific material for effectiveness"></asp:Label></td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlDC_2" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              </td>     
                                                    <td>
                                                      <textarea id="txtDC_2" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                                    <tr style="background-color:#FFE5CC">
                                                   
                                                    <td>
                                                    <asp:Label runat="server" ID="Label23" Width="420px"   Text="Demonstrates listening skills /Acknowledges & Handles objection with patient centric benefit"></asp:Label></td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlDC_3" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              </td>     
                                                    <td>
                                                      <textarea id="txtDC_3" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                                    <tr style="background-color:#FFE5CC">
                                                   
                                                    <td>
                                                    <asp:Label runat="server" ID="Label24" Width="420px"  Text="Seeks Closing commitment in alignment with business objective,highlighting indication & quantified prescription demand"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlDC_4" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              </td>     
                                                    <td>
                                                      <textarea id="txtDC_4" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                               
                                            </table>
                                        </td>

                                    </tr>
                                     <tr>
                                           
                                       <td class="auto-style10" style="background-color:#808080">
                                            <table border="1" width="100%">
                                                <tr style="background-color:#FFE5CC">
                                                       <td rowspan="1" >
                                                        <asp:Label runat="server" ID="Label30" Text="Post Call Discussion" Width="300px"  Font-Bold="true"></asp:Label>
                                                       </td>
                                                    <td>
                                                        <asp:Label runat="server" ID="Label9" Width="420px"   Text="1.Reinforce strength 2.Focus areas which will bring effectiveness 3.Action plan"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlPost_Call" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                              </td>     
                                                    <td>
                                                      <textarea id="txtPost_Call" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                               
                                            </table>
                                        </td>

                                    </tr>

<tr>
                                          <td style="background-color:#c2c2f0" align="Center"  rowspan="4" >
                                            <table>
                                                <tr>
                                                    <td >
                                                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                        <asp:Label ID="Label13" runat="server" Text="LEAD & LAG discussion" CssClass="vertical" Font-Bold="true"></asp:Label></td>
                                                </tr>
                                            </table>
                                        </td>
                                       <td class="auto-style10" style="background-color:#808080">
                                            <table border="1" width="100%">
                                                <tr style="background-color:#c2c2f0">
                                                       <td rowspan="3">
                                                        <asp:Label runat="server" ID="Label29" Text="Headquarter Health" Width="300px"  Font-Bold="true"></asp:Label>
                                                       </td>
                                                    <td>
                                                        <asp:Label runat="server" ID="Label14" Width="420px"   Text="PCPM progress, Growth & Achievement%"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlHdhealth_1" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                              </td>     
                                                    <td>
                                                      <textarea id="txtHdhealth_1" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                                <tr style="background-color:#c2c2f0">
                                                   
                                                    <td>
                                                    <asp:Label runat="server" ID="Label15" Width="420px"   Text="Primary versus Secondary trend"></asp:Label></td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlHdhealth_2" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              </td>     
                                                    <td>
                                                      <textarea id="txtHdhealth_2" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                               <tr style="background-color:#c2c2f0">
                                                   
                                                    <td>
                                                    <asp:Label runat="server" ID="Label12" Width="420px"   Text="Stockist level DOC"></asp:Label></td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlHdhealth_3" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              </td>     
                                                    <td>
                                                      <textarea id="txtHdhealth_3" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                            </table>
                                        </td>

                                    </tr>

<tr>

                                       <td class="auto-style10" style="background-color:#808080">
                                            <table border="1" width="100%">
                                                <tr style="background-color:#c2c2f0">
                                                       <td rowspan="3" >
                                                        <asp:Label runat="server" ID="Label28" Text="Brand Health" Width="300px"  Font-Bold="true"></asp:Label>
                                                     </td>
                                                    <td>
                                                        <asp:Label runat="server" ID="Label17" Width="420px"   Text="Core brand primary versus secondary progress"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlBdhealth_1" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                              </td>     
                                                    <td>
                                                      <textarea id="txtBdhealth_1" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                                <tr style="background-color:#c2c2f0">
                                                   
                                                    <td>
                                                    <asp:Label runat="server" ID="Label18" Width="420px"   Text="Core brand DOC at Headquarter"></asp:Label></td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlBdhealth_2" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              </td>     
                                                    <td>
                                                      <textarea id="txtBdhealth_2" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                               <tr style="background-color:#c2c2f0">
                                                   
                                                    <td>
                                                    <asp:Label runat="server" ID="Label25" Width="420px"   Text="Campaign doctor conversion status"></asp:Label></td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlBdhealth_3" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              </td>     
                                                    <td>
                                                      <textarea id="txtBdhealth_3" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                            </table>
                                        </td>

                                    </tr>
                                    
<tr>

                                       <td class="auto-style10" style="background-color:#808080">
                                            <table border="1" width="100%">
                                                <tr style="background-color:#c2c2f0">
                                                       <td rowspan="3">
                                                       <asp:Label runat="server" ID="Label27" Text="Customer connect" Width="300px"  Font-Bold="true"></asp:Label>
                                                       </td>
                                                    <td>
                                                        <asp:Label runat="server" ID="Label16" Width="420px"   Text="Coverage trend"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlCus_con_1" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                              </td>     
                                                    <td>
                                                      <textarea id="txtCus_con_1" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                                <tr style="background-color:#c2c2f0">
                                                   
                                                    <td>
                                                    <asp:Label runat="server" ID="Label19" Width="420px"   Text="Coverage of focused speciality"></asp:Label></td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlCus_con_2" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              </td>     
                                                    <td>
                                                      <textarea id="txtCus_con_2" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                               <tr style="background-color:#c2c2f0">
                                                   
                                                    <td>
                                                    <asp:Label runat="server" ID="Label26" Width="420px"   Text="Missed doctors (Last three months)"></asp:Label></td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlCus_con_3" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              </td>     
                                                    <td>
                                                      <textarea id="txtCus_con_3" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                            </table>
                                        </td>

                                    </tr>
                                    
<tr>

                                       <td class="auto-style10" style="background-color:#808080">
                                            <table border="1" width="100%">
                                                <tr style="background-color:#c2c2f0">

                                                       <td rowspan="1" >
                                                       <asp:Label runat="server" ID="Label21" Text="Planning of day's Work" Width="300px"  Font-Bold="true"></asp:Label></td>
                                                    <td>
                                                        <asp:Label runat="server" ID="Label20" Width="420px"   Text="Patchwise planning adherence."></asp:Label></td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlDays_wrk" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                              </td>     
                                                    <td>
                                                      <textarea id="txtDays_wrk" runat="server"  cols="50"  rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>
                                               
                                            </table>
                                        </td>
                                    </tr>


<tr>
                                          <td style="background-color:#808080" align="Center" >
                                            <table>
                                                <tr>
                                                    <td >
                                                       
                                                        <asp:Label ID="Label39" runat="server" Text=" " CssClass="vertical" Font-Bold="true"></asp:Label></td>
                                                </tr>
                                            </table>
                                        </td>
                                       <td class="auto-style10" style="background-color:#808080">
                                            <table border="1" width="100%">
                                                <tr style="background-color:LightBlue">
                                                       <td align="center">
                                                           <asp:Label runat="server" ID="Label40" Text="Coaching goal for the Cycle" Width="300px"  Font-Bold="true"></asp:Label>
                                                      </td>
                                                    <td align="center">
                                                        <asp:Label runat="server" ID="Label41" Width="420px"   Text="Reality (current Findings)" Font-Bold="true"></asp:Label> </td>
                                                    <td align="center">
                                                    <asp:Label runat="server" ID="Label42" Text=" " Width="93px"  SkinID="ddlRequired" Font-Bold="true"></asp:Label> 
                                                        
                                             
                                              </td>     
                                                    <td align="center">
                                                     <asp:Label runat="server" ID="Label43" Text="Agreed action Plan & Way Forward" Width="430px"  SkinID="ddlRequired" Font-Bold="true"></asp:Label> 
                                                    
                                                    
                                                      </td>
                                                </tr>
                                            </table>
                                        </td>

                                    </tr>

<tr>
                                          <td style="background-color:#d9d9f2" align="Center" >
                                            <table>
                                                <tr>
                                                    <td >
                                                      
                                                        <asp:Label ID="Label3" runat="server" Text="Development Plan" CssClass="vertical" Font-Bold="true"></asp:Label></td>
                                                </tr>
                                            </table>
                                        </td>
                                       <td class="auto-style10" style="background-color:#808080">
                                            <table border="1" width="100%">
                                                <tr style="background-color:#d9d9f2">
                                                       <td Width="300px">
                                                       <textarea id="txtDev_Plan_1" runat="server"  cols="33" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                                                         
                                                      </td>
                                                    <td  Width="420px">
                                                         <textarea id="txtDev_Plan_2" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                    <td>
                                                      <asp:DropDownList ID="ddlDev_Plan_Num" Width="60px" runat="server" SkinID="ddlRequired" 
                                                               >
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="5" Text="5&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="6" Text="6&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="7" Text="7&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="8" Text="8&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="9" Text="9&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="10" Text="10&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                                              &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                              </td>     
                                                    <td>
                                                      <textarea id="txtDev_Plan_3" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea></td>
                                                </tr>

                                            </table>
                                        </td>

                                    </tr>
                    </table>
                </td>
            </tr>




                <tr>
                    <td>
                        <table align="left">
            <tr>
                <td style="width: 600px"></td>
                <td>
                   <asp:Button ID="btnsubmit" runat="server" Text="Submit" BackColor="LightBlue" OnClick="btnsubmit_Click" onclientclick="javascript: return rbSelectedValue();" Visible="false" />
                </td>
            </tr>

        </table>

                        </td>
                    </tr>
                </table>

            
        <br />


            </center>
        <%-- <table>
            <tr><td>
                <label id="txtdecline" runat="server" cols="55" rows="5" visible="false"></label>
                </td></tr>
            </table>--%>
        <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../../Images/loader.gif" alt="" />
        </div>
    </div>
    </form>
</body>
</html>
