<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Coaching_Format_Entry_New.aspx.cs" Inherits="MasterFiles_Options_Coaching_Format_Entry_New"  EnableEventValidation="false" EnableViewState="true" %>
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
    </style>


</head>
<body>
    <form id="form2" runat="server">
        <div>
           <script type="text/javascript">
               function rbSelectedValue() {
                   
                  


                  <%-- var setup = $('#<%=txtskills1.ClientID%>').val();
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
                   if (setup12 == "") { alert("Write WayForward"); $('#txtskills12').focus(); return false; }--%>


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

                    <%--var ddlRCPA2 = document.getElementById('<%=ddlRCPA2.ClientID%>').value;
                    var ddlPreCD1 = document.getElementById('<%=ddlPreCD1.ClientID%>').value;
                    var ddlPreCD2 = document.getElementById('<%=ddlPreCD2.ClientID%>').value;
                    var ddlPreCD3 = document.getElementById('<%=ddlPreCD3.ClientID%>').value;
                    var ddlDC_1 = document.getElementById('<%=ddlDC_1.ClientID%>').value;
                    var ddlDC_2 = document.getElementById('<%=ddlDC_2.ClientID%>').value;
                    var ddlDC_3 = document.getElementById('<%=ddlDC_3.ClientID%>').value;
                    var ddlDC_4 = document.getElementById('<%=ddlDC_4.ClientID%>').value;
                    var ddlPost_Call = document.getElementById('<%=ddlPost_Call.ClientID%>').value;--%>
               
 


                    //var txtskills1 = document.getElementById("txtskills1").value;
                    //var txtskills2 = document.getElementById("txtskills2").value;
                    //var txtskills3 = document.getElementById("txtskills3").value;
                    //var txtskills4 = document.getElementById("txtskills4").value;
                    //var txtskills5 = document.getElementById("txtskills5").value;
                    //var txtskills6 = document.getElementById("txtskills6").value;
                    //var txtskills7 = document.getElementById("txtskills7").value;
                    //var txtskills8 = document.getElementById("txtskills8").value;
                    //var txtskills9 = document.getElementById("txtskills9").value;
                    //var txtskills10 = document.getElementById("txtskills10").value;
                    //var txtskills11 = document.getElementById("txtskills11").value;
                    //var txtskills12 = document.getElementById("txtskills12").value;
                    //var txtPreCD_1 = document.getElementById("txtPreCD_1").value;
                    //var txtPreCD_2 = document.getElementById("txtPreCD_2").value;
                    //var txtPreCD_3 = document.getElementById("txtPreCD_3").value;
                    //var txtDC_1 = document.getElementById("txtDC_1").value;
                    //var txtDC_2 = document.getElementById("txtDC_2").value;
                    //var txtDC_3 = document.getElementById("txtDC_3").value;
                    //var txtDC_4 = document.getElementById("txtDC_4").value;
                    //var txtPost_Call = document.getElementById("txtPost_Call").value; freezed 3-11-21
                    //var txtHdhealth_1 = document.getElementById("txtHdhealth_1").value;
                    //var txtHdhealth_2 = document.getElementById("txtHdhealth_2").value;
                    //var txtHdhealth_3 = document.getElementById("txtHdhealth_3").value;
                    //var txtBdhealth_1 = document.getElementById("txtBdhealth_1").value;
                    //var txtBdhealth_2 = document.getElementById("txtBdhealth_2").value;
                    //var txtBdhealth_3 = document.getElementById("txtBdhealth_3").value;
                    //var txtCus_con_1 = document.getElementById("txtCus_con_1").value;
                    //var txtCus_con_2 = document.getElementById("txtCus_con_2").value;
                    //var txtCus_con_3 = document.getElementById("txtCus_con_3").value;
                    //var txtDays_wrk = document.getElementById("txtDays_wrk").value;

                    //var txtDev_Plan_1 = document.getElementById("txtDev_Plan_1").value; freezed 3-11-21
                    //var txtDev_Plan_2 = document.getElementById("txtDev_Plan_2").value;
                    //var txtDev_Plan_3 = document.getElementById("txtDev_Plan_3").value;


           
                    return true;
                }
            </script>
   <script type="text/javascript">
                function gobutton() {

                    var setup = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                    if (setup == "---Select the FieldForce---") { alert("Select the FieldForce Name."); $('#ddlFieldForce').focus(); return false; }
                    var month = $('#<%=ddlmonth.ClientID%> :selected').text();
                    if (month == "......Select Month....") { alert("Select the Month."); $('#ddlMonth').focus(); return false; }
                    var year = $('#<%=ddlyear.ClientID%> :selected').text();
        if (year == "--Select--") { alert("Select the Year."); $('#ddlyear').focus(); return false; }

       // if ($("#txtTerritory").val() == "----Select----") { alert("Select the AreaWorked."); $('#txtTerritory').focus(); return false; }
        if ($("#txt_date").val() == "") { alert("Enter From Date."); $('#txt_date').focus(); return false; }
        if ($("#txt_Todate").val() == "") { alert("Enter To Date."); $('#txt_Todate').focus(); return false; }

        var txt_date = document.getElementById("txt_date").value;
        var txt_Todate = document.getElementById("txt_date").value;
        if (setup == "---Select the FieldForce---" || month == "---Select---" || year == "--Select--" || txt_date == " " || txt_Todate == " ") {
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
            <br />
            <center>           
             <table>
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
                                 <asp:DropDownList ID="ddlmonth" runat="server" SkinId="ddlRequired" TabIndex="14">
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
                     <td align="left" class="stylespc">
                            <asp:Label ID="lblyear" runat="server" Text="Year" SkinID="lblMand"></asp:Label>
                              </td>
                                 <td align="left" class="stylespc">
                     <asp:DropDownList ID="ddlyear" runat="server"  SkinID="ddlRequired" TabIndex="15">
                     </asp:DropDownList></td>
                    <tr>
                         <td align="left" class="stylespc">
                            <asp:Label ID="lbl_to_date" runat="server" Text="Date" SkinID="lblMand"></asp:Label>
                             </td>
                            &nbsp;&nbsp;
                     <td>
                    <asp:TextBox ID="txt_date" runat="server" SkinID="TxtBxNumOnly" Width="65px" Height="22px" MaxLength="10"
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
                    <table id="tablenorec" runat="server" visible="false">
                        <tr>
                            <td>
                                <asp:Label ID="lblnorec" runat="server" Text="" ForeColor="Red" Font-Bold="true" Font-Size="20px"></asp:Label>
                            </td>
                        </tr>
                    </table>
                </center>
                <br />
                    

                 <div class="display-table clearfix">
                                <div class="table-responsive" id="table2" visible="false" runat="server" align="center">
                                                                        
                <table  class="table" style="width:90%;background-color:#808080">
                    <tr style="background-color:LightBlue" >
                        <th style="background-color:LightBlue"> <asp:Label runat="server" ID="Label35" Text="Skills"   Font-Bold="true"></asp:Label></th>
                         <th style="background-color:LightBlue"> <asp:Label runat="server" ID="Label36"   Text="Anchors&Explaination" Font-Bold="true"></asp:Label></th>
                         <th style="background-color:lightblue"><asp:Label runat="server" ID="label24" Text="Score= -1" Font-Bold="true"></asp:Label></th>
                        <th style="background-color:lightblue"><asp:Label runat="server" ID="label25" Text="Score= 0" Font-Bold="true"></asp:Label></th>
                        <th style="background-color:lightblue"><asp:Label runat="server" ID="label26" Text="Score= 1" Font-Bold="true"></asp:Label></th>
                        <th style="background-color:lightblue"><asp:Label runat="server" ID="label27" Text="Score= 2" Font-Bold="true"></asp:Label></th>
                        <th style="background-color:lightblue"><asp:Label runat="server" ID="label28" Text="Score= 3" Font-Bold="true"></asp:Label></th>
                         <th style="background-color:LightBlue"><asp:Label runat="server" ID="Label37" Text="Observation/Score"  SkinID="ddlRequired" Font-Bold="true"></asp:Label> </th>
                        <th style="background-color:LightBlue"><asp:Label runat="server" ID="Label2" Text="Way Forward"  SkinID="ddlRequired" Font-Bold="true"></asp:Label> </th>
                        
                    </tr>
                    <asp:HiddenField runat="server" ID="HiddenField1" />
                        <td style="background-color:#e6ccff">
                              <asp:Label runat="server" ID="Label33" Text="HCP Digital Preference"   Font-Bold="true"></asp:Label>
                            </td>
                        <td style="background-color:#e6ccff">
                            <asp:Label runat="server" ID="pa1"   Text="HCP wise channel preference mapping & updation -  Mapping the channel preference of each HCP in a standard template and updating the same at defined intervals"></asp:Label>
                         </td> 
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="pa2" Text="Not Applicable / Not Assessed"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label29" Text="Doesn't map HCP's channel preference Doesn't map HCP's channel preference"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label30" Text="Maps HCP's channel preference however missed out on understanding, updation & sharing of channel preference of HCP"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label31" Text="Maps all HCP's channel preference, made efforts to understand the changes in channel preference of HCP, however missed out on updation & sharing on monthly basis"></asp:Label>
                    </td>
                     <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label32" Text="Maps all HCP's channel preference, made efforts to understand the changes in channel preference of HCP, updated and shared the same on monthly basis"></asp:Label>
                    </td>
                         <td style="background-color:#e6ccff">                       
                       <asp:DropDownList ID="ddlskills1" Width="60px" runat="server" SkinID="ddlRequired">
                        <asp:ListItem Value="-1" Text="-1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                           </asp:DropDownList>
                            </td> 
                            <td style="background-color:#e6ccff">
                            <textarea id="txtskills1" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);" class="input"></textarea>
                         </td>
                    <tr>
                         <td style="background-color:#e6ccff" >
                              <asp:Label runat="server" ID="Label3" Text="Pre Call Preparation Face To Face" Font-Bold="true"></asp:Label>
                            </td>
                        <td style="background-color:#e6ccff"> 
                        <asp:Label runat="server" ID="Label1"   Text="Preparation of Face To Face call - Connects with the previous call, reviews CU/PU to set  call objective, plans relevant  marketing inputs for communication and practice"></asp:Label>
                        </td>
                         <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label34" Text="Not Applicable / Not Assessed"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label38" Text="Found it difficult to set call objective, or  review the current usage  before making the call"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label39" Text="During Preparation, connected with the previous call  and communicated the marketing messages"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label40" Text="During preparation, connected with the previous call,  set  call objective, planned relevant  marketing inputs for communication however,  failed to review current usage"></asp:Label>
                    </td>
                     <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label41" Text="Prepared to connect with the previous call, reviewed CU/PU to set  call objective, planned relevant  marketing inputs for communication"></asp:Label>
                    </td>
                        <td style="background-color:#e6ccff">
                         <asp:DropDownList ID="ddlskills2" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="-1" Text="-1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                        </td>
                        <td style="background-color:#e6ccff"> <textarea id="txtskills2" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                    </tr>
                        <asp:HiddenField runat="server" ID="HiddenField2" />
                     <tr>
                         <td style="background-color:#e6ccff" >
                              <asp:Label runat="server" ID="Label4" Text="Pre Call Preparation Zoom/virtual call" Font-Bold="true"></asp:Label>
                            </td>
                        <td style="background-color:#e6ccff"> 
                        <asp:Label runat="server" ID="Label5"   Text="Preparation of Zoom/Virtual call - Connects with the previous call, reviews CU/PU to set  call objective, plans relevant  marketing inputs for communication, practices, ensures prerequisite for a digital call like Internet connectivity, silent place, background, headphone etc."></asp:Label>
                        </td>
                         <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label42" Text="Not Applicable / Not Assessed"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label43" Text="Found it difficult to set call objective, or  review the current usage  before making the call"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label44" Text="During Preparation, connected with the previous call  and communicated the marketing messages"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label45" Text="During preparation, connected with the previous call,  set  call objective, planned relevant  marketing inputs for communication however,  failed to review current usage"></asp:Label>
                    </td>
                     <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label46" Text="Prepared to connect with the previous call, reviewed CU/PU to set call objective, planned relevant  marketing inputs for communication, prepared for using all functionalities for Zoom/virtual calls"></asp:Label>
                    </td>
                        <td style="background-color:#e6ccff">
                         <asp:DropDownList ID="ddlskills3" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="-1" Text="-1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                        </td>
                        <td style="background-color:#e6ccff"> <textarea id="txtskills3" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                    </tr>
                        <asp:HiddenField runat="server" ID="HiddenField3" />
                     <tr>
                         <td style="background-color:#e6ccff" >
                            <asp:Label runat="server" ID="Label6" Text="Pre Call Preparation Tele call" Font-Bold="true"></asp:Label>
                            </td>
                        <td style="background-color:#e6ccff"> 
                        <asp:Label runat="server" ID="Label7"   Text="Preparation of Tele call - Connects with the previous call, reviews CU/PU to set  call objective, plans relevant  marketing inputs for communication, practices, ensures prerequisite for a tele call like connectivity, silent place, background, headphone etc."></asp:Label>
                        </td>
                         <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label47" Text="Not Applicable / Not Assessed"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label48" Text="Found it difficult to set call objective, or  review the current usage  before making the call"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label49" Text="During Preparation, connected with the previous call  and communicated the marketing messages"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label50" Text="During preparation, connected with the previous call,  set  call objective, planned relevant  marketing inputs for communication however,  failed to review current usage"></asp:Label>
                    </td>
                     <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label51" Text="Prepared to connect with the previous call, reviewed CU/PU to set call objective, planned relevant  marketing inputs for communication, prepared for using all functionalities for tele calls"></asp:Label>
                    </td>
                        <td style="background-color:#e6ccff">
                         <asp:DropDownList ID="ddlskills4" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="-1" Text="-1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                        </td>
                        <td style="background-color:#e6ccff"> <textarea id="txtskills4" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                    </tr>
                        <asp:HiddenField runat="server" ID="HiddenField4" />
                    <tr>
                         <td style="background-color:#e6ccff" >
                            <asp:Label runat="server" ID="Label8" Text="Business Continuity" Font-Bold="true"></asp:Label>
                            </td>
                        <td style="background-color:#e6ccff"> 
                        <asp:Label runat="server" ID="Label9"   Text="Business continuity & UNS Brand prescribing HCPs digital connect - Current & potential usage mapping, safeguarding prescription and connect with prescribers through Zoom, virtual & eRTM where F2F is not possible"></asp:Label>
                        </td>
                        <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label52" Text="Not Applicable / Not Assessed"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label53" Text="Found it difficult to use  digital channel, Gaps observed in tracking the current usage "></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label54" Text="Connected with HCPs through telecalls only, did not use zoom, Gaps observed in tracking the current usage "></asp:Label>
                    </td>
                      <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label55" Text="Connected with HCPs through telecalls often,  limited use of Zoom and eRTM . Gaps observed in tracking the current usage "></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label56" Text="For digital calls, mapped UNS brand prescribers current usage through identified retailers/distributors, ensured connect through Zoom, eRTM with identified HCPs."></asp:Label>
                    </td>
                        <td style="background-color:#e6ccff">
                         <asp:DropDownList ID="ddlskills5" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="-1" Text="-1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                        </td>
                        <td style="background-color:#e6ccff"> <textarea id="txtskills5" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                    </tr>
                        <asp:HiddenField runat="server" ID="HiddenField5" />
                    <tr>
                         <td style="background-color:#e6ccff" >
                            <asp:Label runat="server" ID="Label10" Text="Zoom Call/Virtual Call demonstration" Font-Bold="true"></asp:Label>
                            </td>
                        <td style="background-color:#e6ccff"> 
                        <asp:Label runat="server" ID="Label11"   Text="Delivery of Zoom / Skype/ Virtual call (1 to 1/ 1 to many)- Delivery of the call as per objective using proper technical &  soft skills- Invite, log, screen share, annotate, Sync of CLM pages/ scientific content with speech, voice modulation, pause, pitch, fluency, Listens to  HCP and creates opportunity for a dialogue"></asp:Label>
                        </td>
                         <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label57" Text="Not Applicable / Not Assessed"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label58" Text="Found it difficult to plan and deliver  call"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label59" Text="Delivered zoom call with difficulty either in  technical or  soft skills"></asp:Label>
                    </td>
                      <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label60" Text="Delivered the zoom call as per call objective using proper technical &  soft skills- without creating opportunity for a dialogue"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label61" Text="Delivered the zoom call as per call objective using proper technical &  soft skills- created opportunity for a dialogue"></asp:Label>
                    </td>
                        <td style="background-color:#e6ccff">
                         <asp:DropDownList ID="ddlskills6" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="-1" Text="-1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                        </td>
                        <td style="background-color:#e6ccff"> <textarea id="txtskills6" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                    </tr>
                        <asp:HiddenField runat="server" ID="HiddenField6" />
                    <tr>
                         <td style="background-color:#e6ccff" >
                            <asp:Label runat="server" ID="Label12" Text="Telecall demonstration" Font-Bold="true"></asp:Label>
                            </td>
                        <td style="background-color:#e6ccff"> 
                        <asp:Label runat="server" ID="Label13"   Text="Delivery of tele call - Delivery of the tele call as per objective using proper soft skills-  voice modulation, pause, pitch, fluency, Listens to  HCP and creates opportunity for a dialogue"></asp:Label>
                        </td>
                         <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label62" Text="Not Applicable / Not Assessed"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label63" Text="Found it difficult to deliver tele call applying expected soft skills"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label64" Text="Delivered the tele call as per objective, applied soft skills with difficulty and limited effectiveness"></asp:Label>
                    </td>
                      <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label65" Text="Delivered the tele call as per objective using proper soft skills, however  mostly calls were monologue"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label66" Text="Delivered the tele call as per objective using proper soft skills - listened to HCP and created opportunity for a dialogue"></asp:Label>
                    </td>
                        <td style="background-color:#e6ccff">
                         <asp:DropDownList ID="ddlskills7" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="-1" Text="-1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                        </td>
                        <td style="background-color:#e6ccff"> <textarea id="txtskills7" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                    </tr>
                        <asp:HiddenField runat="server" ID="HiddenField7" />
                     <tr>
                         <td style="background-color:#e6ccff" >
                            <asp:Label runat="server" ID="Label14" Text="Call Opening" Font-Bold="true"></asp:Label>
                            </td>
                        <td style="background-color:#e6ccff"> 
                        <asp:Label runat="server" ID="Label15"   Text="Opening- Opened using Intersting fact, Patient Type and connected with the previous call"></asp:Label>
                        </td>
                          <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label67" Text="Not Applicable / Not Assessed"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label68" Text="Found it difficult to open the call"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label69" Text="Opened the call but missed out on any two of the three behaviors :  interesting fact  patient type and connected with last call "></asp:Label>
                    </td>
                      <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label70" Text="Opened the call but missed out on any one of the three behaviors :  interesting fact  patient type and connected with last call "></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label71" Text="Opened with Interesting fact, Patient Type and connected with the previous call"></asp:Label>
                    </td>
                        <td style="background-color:#e6ccff">
                         <asp:DropDownList ID="ddlskills8" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="-1" Text="-1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                        </td>
                        <td style="background-color:#e6ccff"> <textarea id="txtskills8" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                    </tr>
                        <asp:HiddenField runat="server" ID="HiddenField8" />
                    <tr>
                         <td style="background-color:#e6ccff" >
                            <asp:Label runat="server" ID="Label16" Text="Probing" Font-Bold="true"></asp:Label>
                            </td>
                        <td style="background-color:#e6ccff"> 
                        <asp:Label runat="server" ID="Label17"   Text="Probing- Used Probing questions in line with Call Objective, Personality style and uncovered the reasons for less prescriptions or not prescribing in targeted indication"></asp:Label>
                        </td>
                         <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label72" Text="Not Applicable / Not Assessed"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label73" Text="Unable to probe"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label74" Text="Attempted to probe,  questions were not aligned  with call objective, or with personality style of the Dr and the targeted indication"></asp:Label>
                    </td>
                      <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label75" Text="Asked questions in line with call objective and Drs personality style, but unable to identify the reason for less or not prescribing in targeted indication/s."></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label76" Text="Asked questions in line with Drs personality style and uncovered the reason for less prescriptions or not prescribing  in targeted indication/s"></asp:Label>
                    </td>
                        <td style="background-color:#e6ccff">
                         <asp:DropDownList ID="ddlskills9" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="-1" Text="-1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                        </td>
                        <td style="background-color:#e6ccff"> <textarea id="txtskills9" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                    </tr>
                        <asp:HiddenField runat="server" ID="HiddenField9" />
                    <tr>
                         <td style="background-color:#e6ccff" >
                            <asp:Label runat="server" ID="Label18" Text="Objection handling" Font-Bold="true"></asp:Label>
                            </td>
                        <td style="background-color:#e6ccff"> 
                        <asp:Label runat="server" ID="Label19"   Text="Objection handling- Identify  the objections and handle the objection effectively using 5 elements- EncourageAcknowledge, Clarify, Appreciate, Provide and Commit."></asp:Label>
                        </td>
                         <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label77" Text="Not Applicable / Not Assessed"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label78" Text="Found it difficullt to identify the Objection/s"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label79" Text="Identified the objections, but unable to handle the identified objection"></asp:Label>
                    </td>
                      <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label80" Text="Identified the objections and attempted to handle the objection using 4 elements - EncourageAcknowledge, Clarify  Appreciate and Provide but missed to Obtain Commitment"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label81" Text="Identified the objections and handled the objection effectively using all 5 elements- EncourageAcknowledge, Clarify, Appreciate, Provide and gained Commitment."></asp:Label>
                    </td>
                        <td style="background-color:#e6ccff">
                         <asp:DropDownList ID="ddlskills10" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="-1" Text="-1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                        </td>
                        <td style="background-color:#e6ccff"> <textarea id="txtskills10" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                            <asp:HiddenField runat="server" ID="HiddenField10" />
                    </tr>
                    <tr>
                         <td style="background-color:#e6ccff" >
                            <asp:Label runat="server" ID="Label20" Text="Face To Face Demonstration" Font-Bold="true"></asp:Label>
                            </td>
                        <td style="background-color:#e6ccff"> 
                        <asp:Label runat="server" ID="Label21"   Text="Demonstration- Delivery of key messages to differentiate our Brands prioritizing feature & patient benefit using appropriate evidences for support"></asp:Label>
                        </td>
                         <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label82" Text="Not Applicable / Not Assessed"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label83" Text="Found it difficult to demonstrate"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label84" Text="Delivered key messages but coudnt differentiate either Brands feature or patient benefit as per message priority."></asp:Label>
                    </td>
                      <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label85" Text="Delivered key messages to differentiate our brand's feature with patient benefit but didn’t use appropriate evidence."></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label86" Text="Delivered key messages to differentiate our brand's feature with patient benefit using appropriate evidences for support"></asp:Label>
                    </td>
                        <td style="background-color:#e6ccff">
                         <asp:DropDownList ID="ddlskills11" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="-1" Text="-1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                        </td>
                        <td style="background-color:#e6ccff"> <textarea id="txtskills11" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                    </tr>
                        <asp:HiddenField runat="server" ID="HiddenField11" />
                     <tr>
                         <td style="background-color:#e6ccff" >
                            <asp:Label runat="server" ID="Label22" Text="Call Closing" Font-Bold="true"></asp:Label>
                            </td>
                        <td style="background-color:#e6ccff"> 
                        <asp:Label runat="server" ID="Label23"   Text="Call Closing- Closing the call to obtain commitment in line with call objective"></asp:Label>
                        </td>
                          <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label87" Text="Not Applicable / Not Assessed"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label88" Text="Does not close the call as per call objective"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label89" Text="Missed out either on Closing the call or obtaining the commitment  as per call objective"></asp:Label>
                    </td>
                      <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label90" Text="Closed the call and obtains commitment"></asp:Label>
                    </td>
                    <td style="background-color:#e6ccff">
                        <asp:Label runat="server" ID="Label91" Text="Closed the call and Obtains commitment to try in next eligiible patients aligned to call objective"></asp:Label>
                    </td>
                        <td style="background-color:#e6ccff">
                        <asp:DropDownList ID="ddlskills12" Width="60px" runat="server" SkinID="ddlRequired" >                                   
                        <asp:ListItem Value="-1" Text="-1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="0" Text="0&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                    </asp:DropDownList>
                        </td>
                        <td style="background-color:#e6ccff"> <textarea id="txtskills12" class="input" runat="server" cols="50" rows="5" onkeypress="AlphaNumeric_NoSpecialChars(event);"></textarea>
                        </td>
                    </tr>
                    <asp:HiddenField runat="server" ID="HiddenField12" />
            </table>
             <asp:Button ID="btnsubmit" runat="server" Text="Submit" BackColor="LightBlue"  onclick="btnsubmit_Click" CssClass="savebutton" onclientclick="javascript: return rbSelectedValue();" />        
        </div>    
    </form>
</body>
</html>
