<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Coaching_Format_Entry_RBM_To_AM.aspx.cs" Inherits="MasterFiles_Options_Coaching_Format_Entry_RBM_To_AM"  EnableEventValidation="false" EnableViewState="true" %>
<%@ Register Src="~/UserControl/MGR_TP_Menu.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="menu1" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_TP_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Coaching Format</title>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />

    <meta name="description" content="" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link rel="shortcut icon" type="image/png" href="../../../assets/images/logo.png" />
    <link href="https://fonts.googleapis.com/css?family=Roboto:300,400,500,700,900&display=swap"
        rel="stylesheet" />
    <link rel="stylesheet" href="~/assets/css/font-awesome.min.css" />
   <%-- <link rel="stylesheet" href="~/assets/css/nice-select.css" />--%>
    <link rel="stylesheet" href="~/assets/css/bootstrap.min.css" />
    <link rel="stylesheet" href="~/assets/css/style.css" />
    <link rel="stylesheet" href="~/assets/css/responsive.css" />

    <script src="../../assets/js/jQuery.min.js"></script>
    <script src="../../assets/js/popper.min.js"></script>
    <script src="../../assets/js/bootstrap.min.js"></script>
   <%-- <script src="../../assets/js/jquery.nice-select.min.js"></script>--%>
    <script src="../../assets/js/main.js"></script>





    <script src="../../JsFiles/CommonValidation.js" type="text/javascript"></script>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
    <%--    <link type="text/css" rel="stylesheet" href="../../css/Grid.css" />--%>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
     
    <style>
         table,tr,td {
          padding-top: 10px;
         }
    </style>

    <style type="text/css">
        .auto-style1 {
            width: 365px;
        }

        .vertical {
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

        .auto-style2 {
            width: 801px;
        }

        .auto-style3 {
            height: 30px;
            width: 297px;
        }

        .auto-style4 {
            width: 297px;
        }

        .auto-style5 {
            height: 152px;
            width: 900px;
        }

        .auto-style7 {
            width: 69px;
        }

        .auto-style10 {
            height: 29px;
            width: 69px;
        }

        #add_family_det {
            height: 17px;
        }

        .auto-style11 {
            width: 28px;
        }

        .auto-style12 {
            width: 100px;
        }

        .auto-style13 {
            width: 90px;
        }

        .auto-style14 {
            width: 40px;
        }

        .auto-style15 {
            width: 150px;
        }

        .auto-style17 {
            width: 472px;
        }

        .auto-style18 {
            width: 472px;
            height: 30px;
        }

        .auto-style6 {
            width: 33px;
            height: 112px;
        }
    </style>
    <script src="https://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.7.js" type="text/javascript"></script>
    <script src="https://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/jquery-ui.js" type="text/javascript"></script>
    <link href="https://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/themes/humanity/jquery-ui.css"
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
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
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
    <%--   <link type="text/css" rel="stylesheet" href="../../css/style.css" />
    <link href="../../css/stylesheet.css" rel="stylesheet" type="text/css" />--%>

    <style>
        table,tr,td{
           padding-top: 10px;
        }
       
        .display-table .table tr:nth-child(2) td:first-child {
            background-color: white;
            color: #636d73;
        }

        .display-table .table tr:nth-child(2) td:first-child {
            background-color: #e6ccff;
            font-size: 14px;
        }

        .display-table .table tr:nth-child(4) td:first-child {
            background-color: #FFE5CC;
            font-size: 14px;
        }

        .display-table .table tr:nth-child(12) td:first-child {
            background-color: #c2c2f0;
            font-size: 14px;
        }

        .display-table .table tr td label {
            vertical-align: middle;
        }

        .display-table .table tr td:first-child {
            border-left: 1px solid #DCE2E8;
            border-top: 1px solid #DCE2E8;
            background-color: white;
            text-align: left;
        }

        .display-table {
            text-transform: none;
            vertical-align: middle;
        }

        .table .input {
            height: 100px;        
        }
       
      /*  #DPlan .input
        {
            width:70%
        }*/

        .display-table .table th, .display-table .table tr td, #DPlan tr td:nth-child(4),  #formstyle tr td {
            vertical-align: middle;
        }

        #DPlan tr td {
            vertical-align: bottom;
        }

      /* .nice-select {
            line-height: 25px;
            height: 30px;
        }
         .current {
            font-size: 8pt;
        }
        .nice-select .list {
            max-height:200px;
        }*/

        .table-responsive {
            scrollbar-width:thin;
        }
        td.stylespc {
    padding-bottom: 10px !important;
   
}
    </style>


</head>
<body>
    <form id="form1" runat="server">
        <div>
            <script type="text/javascript">
                function rbSelectedValue() {

                     var setup = $('#<%=txtskills1.ClientID%>').val();
                   if (setup == "") { alert("Write WayForward"); $('#txtskills1').focus(); return false; }
                   var setup2 = $('#<%=txtskills2.ClientID%> ').val();
                   if (setup2 == "") { alert("Write WayForward"); $('#txtskills2').focus(); return false; }
                   var setup3 = $('#<%=txtskills3.ClientID%>').val();
                   if (setup3 == "") { alert("Write WayForward"); $('#txtskills3').focus(); return false; }
                   var setup4 = $('#<%=txtskills4.ClientID%>').val();
                   if (setup4 == "") { alert("Write WayForward"); $('#txtskills4').focus(); return false; }
                   var setup5 = $('#<%=txtskills5.ClientID%>').val();
                   if (setup5 == "") { alert("Write WayForward"); $('#txtskills5').focus(); return false; }
                   var setup6 = $('#<%=txtskills6.ClientID%>').val();
                   if (setup6 == "") { alert("Write WayForward"); $('#txtskills6').focus(); return false; }
                   var setup7 = $('#<%=txtskills7.ClientID%>').val();
                   if (setup7 == "") { alert("Write WayForward"); $('#txtskills7').focus(); return false; }
                   var setup8 = $('#<%=txtskills8.ClientID%>').val();
                   if (setup8 == "") { alert("Write WayForward"); $('#txtskills8').focus(); return false; }
                   var setup9 = $('#<%=txtskills9.ClientID%>').val();
                   if (setup9 == "") { alert("Write WayForward"); $('#txtskills9').focus(); return false; }
                   var setup10 = $('#<%=txtskills10.ClientID%>').val();
                   if (setup10 == "") { alert("Write WayForward"); $('#txtskills10').focus(); return false; }
                   var setup11 = $('#<%=txtskills11.ClientID%>').val();
                   if (setup11 == "") { alert("Write WayForward"); $('#txtskills11').focus(); return false; }
                   var setup12 = $('#<%=txtskills12.ClientID%>').val();
                    if (setup12 == "") { alert("Write WayForward"); $('#txtskills12').focus(); return false; }
                    var setup13 = $('#<%=txtskills13.ClientID%>').val();
                    if (setup13 == "") { alert("Write WayForward"); $('#txtskills12').focus(); return false; }
                    var setup14 = $('#<%=txtskills14.ClientID%>').val();
                    if (setup14 == "") { alert("Write WayForward"); $('#txtskills12').focus(); return false; }
                    var setup15 = $('#<%=txtskills15.ClientID%>').val();
                   if (setup15 == "") { alert("Write WayForward"); $('#txtskills12').focus(); return false; }
                    var setup16 = $('#<%=txtskills16.ClientID%>').val();
                    if (setup16 == "") { alert("Write WayForward"); $('#txtskills12').focus(); return false; }
                    var setup17 = $('#<%=txtskills17.ClientID%>').val();
                    if (setup17 == "") { alert("Write WayForward"); $('#txtskills12').focus(); return false; }

                     var setup18 = $('#<%=txtskills21.ClientID%>').val();
                    if (setup18 == "") { alert("Write WayForward"); $('#txtskills21').focus(); return false; }
                    
                     var setup19 = $('#<%=txtskills22.ClientID%>').val();
                    if (setup19 == "") { alert("Write WayForward"); $('#txtskills22').focus(); return false; }
                    
                     var setup20 = $('#<%=txtskills23.ClientID%>').val();
                    if (setup20 == "") { alert("Write WayForward"); $('#txtskills23').focus(); return false; }
                    
                     var setup21 = $('#<%=txtskills24.ClientID%>').val();
                    if (setup21 == "") { alert("Write WayForward"); $('#txtskills24').focus(); return false; }
                    
                     var setup22 = $('#<%=txtskills25.ClientID%>').val();
                    if (setup22= "") { alert("Write WayForward"); $('#txtskills25').focus(); return false; }                  
                    
                     var setup23 = $('#<%=txtskills26.ClientID%>').val();
                    if (setup23 == "") { alert("Write WayForward"); $('#txtskills26').focus(); return false; }
                                     
                     var setup24 = $('#<%=txtskills27.ClientID%>').val();
                    if (setup24 == "") { alert("Write WayForward"); $('#txtskills27').focus(); return false; }
                    
                     var setup25 = $('#<%=txtskills28.ClientID%>').val();
                    if (setup25 == "") { alert("Write WayForward"); $('#txtskills28').focus(); return false; }
                    
                     var setup26 = $('#<%=txtskills29.ClientID%>').val();
                    if (setup26 == "") { alert("Write WayForward"); $('#txtskills29').focus(); return false; }
                    
                     var setup27 = $('#<%=txtskills30.ClientID%>').val();
                    if (setup27 == "") { alert("Write WayForward"); $('#txtskills30').focus(); return false; }
                    
                     var setup28 = $('#<%=txtskills31.ClientID%>').val();
                    if (setup28 == "") { alert("Write WayForward"); $('#txtskills31').focus(); return false; }
                    
                     var setup29 = $('#<%=txtskills32.ClientID%>').val();
                    if (setup29 == "") { alert("Write WayForward"); $('#txtskills32').focus(); return false; }
                    
                     var setup30 = $('#<%=txtskills33.ClientID%>').val();
                    if (setup30 == "") { alert("Write WayForward"); $('#txtskills33').focus(); return false; }
                    
                     var setup31 = $('#<%=txtskills34.ClientID%>').val();
                    if (setup31 == "") { alert("Write WayForward"); $('#txtskills34').focus(); return false; }
                    
                     var setup32 = $('#<%=txtskills35.ClientID%>').val();
                    if (setup32 == "") { alert("Write WayForward"); $('#txtskills35').focus(); return false; }
                    
                     var setup33 = $('#<%=txtskills36.ClientID%>').val();
                    if (setup33 == "") { alert("Write WayForward"); $('#txtskills36').focus(); return false; }
                    var setup34 = $('#<%=txtskills37.ClientID%>').val();
                   if (setup34 == "") { alert("Write WayForward"); $('#txtskills37').focus(); return false; }
 


                    var ddlskills1 = document.getElementById('<%=ddlskills1.ClientID%>').value;
                    var ddlskills2 = document.getElementById('<%=ddlskills2.ClientID%>').value;
                    var ddlskills3 = document.getElementById('<%=ddlskills3.ClientID%>').value;
                    var ddlskills4 = document.getElementById('<%=ddlskills4.ClientID%>').value;
                    var ddlskills5 = document.getElementById('<%=ddlskills5.ClientID%>').value;
                    var ddlskills6 = document.getElementById('<%=ddlskills6.ClientID%>').value;
                    var ddlskills7 = document.getElementById('<%=ddlskills7.ClientID%>').value;
                    var ddlskills8 = document.getElementById('<%=ddlskills8.ClientID%>').value;
                    var ddlskills9 = document.getElementById('<%=ddlskills9.ClientID%>').value;
                    var ddlskills10 = document.getElementById('<%=ddlskills10.ClientID%>').value;
                    var ddlskills11 = document.getElementById('<%=ddlskills11.ClientID%>').value;
                    var ddlskills12 = document.getElementById('<%=ddlskills12.ClientID%>').value;
                    var ddlskills13 = document.getElementById('<%=ddlskills13.ClientID%>').value;
                    var ddlskills14 = document.getElementById('<%=ddlskills14.ClientID%>').value;
                    var ddlskills15 = document.getElementById('<%=ddlskills15.ClientID%>').value;
                    var ddlskills16 = document.getElementById('<%=ddlskills16.ClientID%>').value;
                    var ddlskills17 = document.getElementById('<%=ddlskills17.ClientID%>').value;


            
                    var txtskills1 = document.getElementById("txtskills1").value;
                    var txtskills2 = document.getElementById("txtskills2").value;
                    var txtskills3 = document.getElementById("txtskills3").value;
                    var txtskills4 = document.getElementById("txtskills4").value;
                    var txtskills5 = document.getElementById("txtskills5").value;
                    var txtskills6 = document.getElementById("txtskills6").value;
                    var txtskills7 = document.getElementById("txtskills7").value;
                    var txtskills8 = document.getElementById("txtskills8").value;
                    var txtskills9 = document.getElementById("txtskills9").value;
                    var txtskills10 = document.getElementById("txtskills10").value;
                    var txtskills11 = document.getElementById("txtskills11").value;
                    var txtskills12 = document.getElementById("txtskills12").value;
                    var txtskills13 = document.getElementById("txtskills13").value;
                    var txtskills14 = document.getElementById("txtskills14").value;
                    var txtskills15 = document.getElementById("txtskills15").value;
                    var txtskills16 = document.getElementById("txtskills16").value;
                    var txtskills17 = document.getElementById("txtskills17").value;
                    var txtskills21 = document.getElementById("txtskills21").value;
                    var txtskills22 = document.getElementById("txtskills22").value;
                    var txtskills23 = document.getElementById("txtskills23").value;
                    var txtskills24 = document.getElementById("txtskills24").value;
                    var txtskills25 = document.getElementById("txtskills25").value;
                    var txtskills26 = document.getElementById("txtskills26").value;
                    var txtskills27 = document.getElementById("txtskills27").value;
                    var txtskills28 = document.getElementById("txtskills28").value;
                    var txtskills29 = document.getElementById("txtskills29").value;
                    var txtskills30 = document.getElementById("txtskills30").value;
                    var txtskills31 = document.getElementById("txtskills31").value;
                    var txtskills32 = document.getElementById("txtskills32").value;
                    var txtskills33 = document.getElementById("txtskills33").value;
                    var txtskills34 = document.getElementById("txtskills34").value;
                    var txtskills35 = document.getElementById("txtskills35").value;
                    var txtskills36 = document.getElementById("txtskills36").value;
                    var txtskills37 = document.getElementById("txtskills37").value;
                    return true;
                }
            </script>
   <script type="text/javascript">
                function gobutton() {

                    var setup = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                    if (setup == "---Select the FieldForce---") { alert("Select the FieldForce Name."); $('#ddlFieldForce').focus(); return false; }
                    var month = $('#<%=ddlmonth.ClientID%> :selected').text();
                    if (month == "......Select Month....") { alert("Select the Month."); $('#ddlmonth').focus(); return false; }
                    var year = $('#<%=ddlyear.ClientID%> :selected').text();
        if (year == "--Select--") { alert("Select the Year."); $('#ddlyear').focus(); return false; }

       // if ($("#txtTerritory").val() == "----Select----") { alert("Select the AreaWorked."); $('#txtTerritory').focus(); return false; }
        if ($("#txt_date").val() == "") { alert("Enter From Date."); $('#txt_date').focus(); return false; }

        var txt_date = document.getElementById("txt_date").value;
        var txt_Todate = document.getElementById("txt_date").value;
        if (setup == "---Select the FieldForce---" || month == "---Select---" || year == "--Select--" || txt_date == " ") {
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
            <center>
                <table style="padding-width: 10px;">
                    <tr class="iFrameCtrl"> 
                    <td>
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblDivision" runat="server" Visible="false" Text="Division Name " SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:DropDownList ID="ddlDivision" runat="server" SkinID="ddlRequired" Visible="false" AutoPostBack="true">  <%--OnSelectedIndexChanged="ddldivision_OnSelectedIndexChanged"--%>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblFieldForceName" runat="server" Text="FieldForce Name " SkinID="lblMand"></asp:Label>
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlFieldForce" runat="server" Width="300px" SkinID="ddlRequired">
                            </asp:DropDownList>
                            <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired">
                            </asp:DropDownList>
                        </td>
                    </tr>
                     <tr>
                         <td align="left" class="stylespc">
                             <asp:Label ID="lblmonth" runat="server" Text="Month" SkinID="lblMand"></asp:Label>
                         </td>
                         <td align="left" class="stylespc">                       
                                 <asp:DropDownList ID="ddlmonth" runat="server" SkinId="ddlRequired" AutoPostBack="true">
                                 <asp:ListItem Value='' Text="......Select Month...."></asp:ListItem>
                                 <asp:ListItem Value="1" Text="January"></asp:ListItem>
                                 <asp:ListItem Value="2" Text="February"></asp:ListItem>
                                 <asp:ListItem Value="3" Text="March"></asp:ListItem>
                                 <asp:ListItem Value="4" Text="April"></asp:ListItem>
                                 <asp:ListItem Value="5" Text="may"></asp:ListItem>
                                 <asp:ListItem Value="6" Text="June"></asp:ListItem>
                                 <asp:ListItem Value="7" Text="July"></asp:ListItem>
                                 <asp:ListItem Value="8" Text="August"></asp:ListItem>
                                 <asp:ListItem Value="9" Text="September"></asp:ListItem>
                                 <asp:ListItem Value="10" Text="October"></asp:ListItem>
                                 <asp:ListItem Value="11" Text="November"></asp:ListItem>
                                 <asp:ListItem Value="12" Text="December"></asp:ListItem>
                            </asp:DropDownList>
                             </td>
                         </tr>
                      <tr>                        
                          <td align="left" class="stylespc">
                            <asp:Label ID="Label44" runat="server" Text="Year" SkinID="lblMand"></asp:Label>
                              </td>
                                 <td align="left" class="stylespc">
                     <asp:DropDownList ID="ddlyear" runat="server"  SkinID="ddlRequired" TabIndex="15">
                     </asp:DropDownList></td>
                      </tr>    
                    <tr>
                         <td align="left" class="stylespc">
                            <asp:Label ID="lbl_to_date" runat="server" Text="Date" SkinID="lblMand"></asp:Label>
                             </td>
                            &nbsp;&nbsp;
                        <td>
                    <asp:TextBox ID="txt_date" runat="server" SkinID="TxtBxNumOnly" Width="55px" Height="22px" MaxLength="10"
                        CssClass="DOBDate" onfocus="this.style.backgroundColor='#E0EE9D'" onblur="this.style.backgroundColor='White'"
                        onkeypress="CheckNumeric(event);" TabIndex="8"></asp:TextBox>
                        </td>
                        </tr>                         
                    <td>
                            <asp:Button ID="btn_go" runat="server" Text="Go" onclick="btn_go_Click" onclientclick="javascript: return gobutton();" CssClass="savebutton" Height="22px" Width="40px" />
                    </td>
                  </tr>
                </table>
                   <center>
                    <table id="tablenorec" runat="server">
                        <tr>
                            <td>
                                <asp:Label ID="lblnorec" runat="server" Text="" ForeColor="Red" Font-Bold="true" Font-Size="20px"></asp:Label>
                            </td>
                        </tr>
                    </table>
                </center>
                <br />
                      <div class="display-table clearfix">
                                <div class="table-responsive" id="table2"  runat="server" align="center">
                       <table  class="table" style="width:90%;background-color:#808080">
                    <tr style="background-color:LightBlue" >
                        <th style="background-color:LightBlue"> <asp:Label runat="server" ID="Label35" Text="Team" Font-Bold="true"></asp:Label></th>
                         <th style="background-color:LightBlue"> <asp:Label runat="server" ID="Label36"   Text="Category" Font-Bold="true"></asp:Label></th>
                         <th style="background-color:LightBlue"><asp:Label runat="server" ID="Label37" Text="Indicative Behaviors to be observed"  SkinID="ddlRequired" Font-Bold="true"></asp:Label> </th>
                        <th style="background-color:LightBlue"><asp:Label runat="server" ID="Label2" Text="Comment"  SkinID="ddlRequired" Font-Bold="true"></asp:Label> </th>
                        <th style="background-color:LightBlue"><asp:Label runat="server" ID="Label1" Text="Objective ( Desired action points)"  SkinID="ddlRequired" Font-Bold="true"></asp:Label> </th>
                         <th style="background-color:LightBlue"><asp:Label runat="server" ID="Label3" Text="Rating /Score"  SkinID="ddlRequired" Font-Bold="true"></asp:Label> </th>
                    </tr>
                           <tr>
                               <asp:HiddenField runat="server" ID="HiddenField1"/>
                               <td rowspan="4" style="background-color:#e6ccff"><asp:Label ID="lblhealth" runat="server" Text="Manage Business and Deliver Results" CssClass="vertical" Font-Bold="true"></asp:Label></td>
                                <td style="background-color:#e6ccff">
                              <asp:Label runat="server" ID="Label33" Text="Analyses sales performance & helps design appropriate corrective actions." Font-Bold="true"></asp:Label>
                          </td>
                               <td style="background-color:#e6ccff">
                              <asp:Label runat="server" ID="Label4" Text="Analyzes Brand wise secondary trend of each territory including unit-wise,  Analyzes sales performance of each territory , Analyzes PCPM, brand progression of SEC v/s PRI v/s Inventory days .  Analysis on progression and monitoring wrt visit dates. 
Identifies and helps to design corrective actions and follows-up on same.  Drives RCPA  & updating of data in safe and smart App, 
Analyzes Safe and Smart data monthly, territory wise and shares it to FF to have a meaningful business outcome"  Font-Bold="true"></asp:Label>
                          </td>                               
                        <td style="background-color:#e6ccff"> <textarea id="txtskills1" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                        <td style="background-color:#e6ccff"> <textarea id="txtskills21" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                        <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills1" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                        </tr>
                    <tr>
                        <asp:HiddenField runat="server" ID="HiddenField2" />
                        <td style="background-color:#e6ccff">
                              <asp:Label runat="server" ID="Label5" Text="Manages application of sales plans & allocates resources in line with regional business strategy." Font-Bold="true"></asp:Label>
                          </td>
                        <td style="background-color:#e6ccff">
                            <asp:Label runat="server" ID="label6" Text="Consults stakeholders in the region before making the decision, adheres to compliance SOPs" Font-Bold="true"></asp:Label>
                        </td>
                        <td style="background-color:#e6ccff"> <textarea id="txtskills2" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                         <td style="background-color:#e6ccff"> <textarea id="txtskills22" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                         <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills2" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                    </tr>
                 <tr>
                     <asp:HiddenField runat="server" ID="HiddenField3" />
                     <td style="background-color:#e6ccff">
                              <asp:Label runat="server" ID="Label7" Text="Operationalizes the area sales strategies into SMART action plans and initiatives" Font-Bold="true"></asp:Label>
                          </td>
                     <td style="background-color:#e6ccff">
                            <asp:Label runat="server" ID="label8" Text="Identifies each FF wise sales strategy ( WHAT), facilitates the action plan to achieve the same with timelines, milestones( How), Regularly follows up on the action plan and gives inputs for improvement" Font-Bold="true"></asp:Label>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills3" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills23" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                      <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills3" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                 </tr>
                 <tr>
                     <asp:HiddenField runat="server" ID="HiddenField4" />
                     <td style="background-color:#e6ccff">
                              <asp:Label runat="server" ID="Label9" Text="Ensures application of internal policies,best practices &judicious use of budget to maximize results" Font-Bold="true"></asp:Label>
                          </td>
                     <td style="background-color:#e6ccff">
                            <asp:Label runat="server" ID="label10" Text="Understands all the internal policies, when in doubt consults the experts, educates team on various policies for adherence, creates platform to share best practices, uses budgets to get maximum results" Font-Bold="true"></asp:Label>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills4" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills24" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                      <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills4" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                 </tr>
                 <tr>
                     <asp:HiddenField runat="server" ID="HiddenField5" />
                     <td rowspan="5" style="background-color:#e6ccff"><asp:Label ID="Label11" runat="server" Text="Manage People" CssClass="vertical" Font-Bold="true"></asp:Label></td>                             
                      <td style="background-color:#e6ccff">
                      <asp:Label ID="label12" runat="server" Text="Provides feedback basis observation & facilitates to develop FF's own solutions to work problems" Font-Bold="true"></asp:Label>
                      </td>
                     <td style="background-color:#e6ccff">
                     <asp:Label ID="label13" runat="server" Text="Provides feedback post co work basis observed behaviors and updates FCR post discussion, identifies areas for development,  facilitates possible solution to overcome the challenges faced by  FF" Font-Bold="true"></asp:Label>
                     </td>
                      <td style="background-color:#e6ccff"> <textarea id="txtskills5" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills25" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                      <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills5" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                        </tr>
                       <tr>
                       <asp:HiddenField runat="server" ID="HiddenField6" />
                       <td style="background-color:#e6ccff">
                      <asp:Label ID="label14" runat="server" Text="Develops Field Force through coaching & on-the-job training to achieve territory objectives" Font-Bold="true"></asp:Label>
                      </td>
                     <td style="background-color:#e6ccff">
                     <asp:Label ID="label15" runat="server" Text="Drives Mytra adoption in team, Applies coaching principles ( GROW) during co work, facilitates performance coaching and builds action plan to achive the same" Font-Bold="true"></asp:Label>
                     </td>
                      <td style="background-color:#e6ccff"> <textarea id="txtskills6" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills26" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                      <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills6" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                        </tr>
                        <tr>
                            <asp:HiddenField runat="server" ID="HiddenField7" />
                        <td style="background-color:#e6ccff">
                      <asp:Label ID="label16" runat="server" Text="Conducts development discussions to create IDP for each FF. Follows-up & evaluates progress" Font-Bold="true"></asp:Label>
                      </td>
                     <td style="background-color:#e6ccff">
                     <asp:Label ID="label17" runat="server" Text="Facilitates individual development plan to each teammate to  excel in current role and future aspiration, delegates appropriate task,  developmental projects and monitors the progress" Font-Bold="true"></asp:Label>
                     </td>
                      <td style="background-color:#e6ccff"> <textarea id="txtskills7" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills27" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                      <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills7" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                       </tr>
                           <tr>
                               <asp:HiddenField runat="server" ID="HiddenField8" />
                      <td style="background-color:#e6ccff">
                      <asp:Label ID="label18" runat="server" Text="Develops Field Force individual improvement plan when performance does not meet the standard" Font-Bold="true"></asp:Label>
                      </td>
                     <td style="background-color:#e6ccff">
                     <asp:Label ID="label19" runat="server" Text="When the performance is below expectation, facilitates improvement plan with well defined outcomes of both What & How, periodically measures the outcome and shares feedback" Font-Bold="true"></asp:Label>
                     </td>
                      <td style="background-color:#e6ccff"> <textarea id="txtskills8" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills28" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                      <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills8" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                        </tr>
                        <tr>
                            <asp:HiddenField runat="server" ID="HiddenField9" />
                         <td style="background-color:#e6ccff">
                      <asp:Label ID="label20" runat="server" Text="To hone facilitation capabilities & deliver brand skill workshops aligned to TTT module to impact in clinic effectiveness of FF" Font-Bold="true"></asp:Label>
                      </td>
                     <td style="background-color:#e6ccff">
                     <asp:Label ID="label21" runat="server" Text="1. Needs to plan and prepare knowledge and skill workshop module for roll out.
2. Delivery of Training ensuring - Knowledge, Objective, Logical flow, listening(interactive), involving (engaging)participants, Using Flip chart/white board(Props) and summarization(take home message)
3. Follow up - On improvement of FF knowledge and in-clinic skills.(Mytra score, ASAM test, Certification scores)" Font-Bold="true"></asp:Label>
                     </td>
                      <td style="background-color:#e6ccff"> <textarea id="txtskills9" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills29" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                      <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills9" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                        </tr>
                        <tr>
                            <asp:HiddenField runat="server" ID="HiddenField10" />
                          <td rowspan="3" style="background-color:#e6ccff"><asp:Label ID="Label22" runat="server" Text="Manage Customers" CssClass="vertical" Font-Bold="true"></asp:Label></td>                             
                      <td style="background-color:#e6ccff">
                      <asp:Label ID="label23" runat="server" Text="Demonstrates business acumen in S&T of customers using all available sources of information" Font-Bold="true"></asp:Label>
                      </td>
                     <td style="background-color:#e6ccff">
                     <asp:Label ID="label24" runat="server" Text="Understands the needs of important customers of each FF, potential of each HQ, ex station & outstation of FF in detail, and accordingly takes decision for adding/deleting the docs from list." Font-Bold="true"></asp:Label>
                     </td>
                      <td style="background-color:#e6ccff"> <textarea id="txtskills10" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills30" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                      <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills10" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                        </tr>
                           <tr>
                               <asp:HiddenField runat="server" ID="HiddenField11" />
                                <td style="background-color:#e6ccff">
                      <asp:Label ID="label25" runat="server" Text="Maps high potential customers and facilitates customer engagement programs" Font-Bold="true"></asp:Label>
                      </td>
                     <td style="background-color:#e6ccff">
                     <asp:Label ID="label26" runat="server" Text="" Font-Bold="true"></asp:Label>
                     </td>
                      <td style="background-color:#e6ccff"> <textarea id="txtskills11" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills31" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                      <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills11" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                        </tr>
                        <tr>
                            <asp:HiddenField runat="server" ID="HiddenField12" />
                      <td style="background-color:#e6ccff">
                      <asp:Label ID="label27" runat="server" Text="When making decisions considers stakeholders views & seeks perspectives in line with compliance" Font-Bold="true"></asp:Label>
                      </td>
                     <td style="background-color:#e6ccff">
                     <asp:Label ID="label28" runat="server" Text="Consults stakeholders in the region before making the decision, adheres to compliance SOPs," Font-Bold="true"></asp:Label>
                     </td>
                      <td style="background-color:#e6ccff"> <textarea id="txtskills12" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills32" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                      <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills12" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                        </tr>
                        <tr>
                            <asp:HiddenField runat="server" ID="HiddenField13" />
                        <td rowspan="5" style="background-color:#e6ccff"><asp:Label ID="Label29" runat="server" Text="Digital Competencies" CssClass="vertical" Font-Bold="true"></asp:Label></td>
                          <td style="background-color:#e6ccff">
                      <asp:Label ID="label30" runat="server" Text="AM's self competencies required @New Normal" Font-Bold="true"></asp:Label>
                      </td>
                     <td style="background-color:#e6ccff">
                     <asp:Label ID="label31" runat="server" Text="Understands various platforms, Hybrid connect tools & it's utility/application while connecting with internal & external stakeholders" Font-Bold="true"></asp:Label>
                     </td>
                      <td style="background-color:#e6ccff"> <textarea id="txtskills13" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills33" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                      <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills13" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                        </tr>
                        <tr>
                            <asp:HiddenField runat="server" ID="HiddenField14" />
                       <td style="background-color:#e6ccff">
                      <asp:Label ID="label32" runat="server" Text="Facilitates the FF to prepare for Hybrid connect with HCP's" Font-Bold="true"></asp:Label>
                      </td>
                     <td style="background-color:#e6ccff">
                     <asp:Label ID="label34" runat="server" Text="AM is able to map FF ability to use various Hybrid connect tools thereby and accordingly facilitates proper preparation through training/practicing/coaching " Font-Bold="true"></asp:Label>
                     </td>
                      <td style="background-color:#e6ccff"> <textarea id="txtskills14" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills34" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                      <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills14" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                        </tr>
                        <tr>
                            <asp:HiddenField runat="server" ID="HiddenField15" />
                       <td style="background-color:#e6ccff">
                      <asp:Label ID="label38" runat="server" Text="Observes FF's Hybrid HCP connect & provides appropriate feedback through Hybrid FCR" Font-Bold="true"></asp:Label>
                      </td>
                     <td style="background-color:#e6ccff">
                     <asp:Label ID="label39" runat="server" Text="Monitors FF's behavior before & during Hybrid HCP connect to ensure adherence & execution
Provides relevant & timely feedback for course correction and defines future objectives in Hybrid FCR" Font-Bold="true"></asp:Label>
                     </td>
                      <td style="background-color:#e6ccff"> <textarea id="txtskills15" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills35" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                      <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills15" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                        </tr>
                        <tr>
                       <asp:HiddenField runat="server" ID="HiddenField16" />
                       <td style="background-color:#e6ccff">
                      <asp:Label ID="label40" runat="server" Text="Conduct digital meeting / individual touchpoints with teammates at desired frequency" Font-Bold="true"></asp:Label>
                      </td>
                     <td style="background-color:#e6ccff">
                     <asp:Label ID="label41" runat="server" Text="Plans team meetings & individual connect with proper agenda & expected outcomes 
Executes the agenda of meeting for desired outcomes" Font-Bold="true"></asp:Label>
                     </td>
                      <td style="background-color:#e6ccff"> <textarea id="txtskills16" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills36" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                      <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills16" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                        </tr>
                        <tr>
                        <asp:HiddenField runat="server" ID="HiddenField17" />
                       <td style="background-color:#e6ccff">
                      <asp:Label ID="label42" runat="server" Text="Monitor the primary & secondary progression of team to plan the business continuity" Font-Bold="true"></asp:Label>
                      </td>
                     <td style="background-color:#e6ccff">
                     <asp:Label ID="label43" runat="server" Text="Proactively tracks primary & secondary trends of each territory and facilitates customized action plan for desired business outcomes
Observes and monitor's channel management processes for required business outcomes" Font-Bold="true"></asp:Label>
                     </td>
                      <td style="background-color:#e6ccff"> <textarea id="txtskills17" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                     <td style="background-color:#e6ccff"> <textarea id="txtskills37" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                      <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills17" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        </asp:DropDownList>
                        </td>
                        </tr>
         </table>
                   <asp:Button ID="btnsubmit" runat="server" onclick="btnsubmit_Click" Text="Submit" BackColor="LightBlue"  CssClass="savebutton" onclientclick="javascript: return rbSelectedValue();" />
             </div>
           </div>
        </div>
    </form>
</body>
</html>
