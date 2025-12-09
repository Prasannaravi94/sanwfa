<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Expense_Setup.aspx.cs" Inherits="MasterFiles_Options_Expense_Setup" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Expense Setup</title>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
    <link href="../../JScript/Bootstrap/dist/css/bootstrap.css" />
    <script src="http://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.7.js" type="text/javascript"></script>
    <script src="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/jquery-ui.js" type="text/javascript"></script>
    <link href="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/themes/humanity/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <link href="../../JScript/DateJs/AlertCSS.css" rel="stylesheet" type="text/css" />
    <script src="../../JScript/DateJs/ValidationAlertJs.js" type="text/javascript"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <style type="text/css">
        .spc
        {
            padding-left: 5%;
        }
        .spc1
        {
            padding-left: 10%;
        }
        
         .box
        {
            background: #FFFFFF;
            border: 4px solid #5f9ea0;
            border-radius: 8px;
        }
        .box1
        {
            background: #FFFFFF;
            border: 2px solid #5f9ea0;
            border-radius: 8px;
        }
        
        .tableHead
        {
            
            color: black;
            border-style: solid;
            border-width: 1px;
            border-color: #a2cd5a;
        }
        .break
        {
            height: 7px;
        }
    </style>

    <script type="text/javascript" language="javascript">
        $(document).ready(function () {
            $('#btnSubmit').click(function () {
                if ($('#rdoMgrRemarks :radio:checked').length > 0) {
                    return true;
                }
                else {
                    createCustomAlert('Select Manager Approval (Only Remarks Available)')
                    return false;
                }
            })
        })

        $(document).on('click', '#myDynamicTable tr', function (e) {
            var href = $(this).find("a").attr("href");
            window.location = href;
        });

</script>

<script type="text/javascript" language="javascript">
    $(document).ready(function () {
        $('#btnSubmit').click(function () {
            if ($('#rdoMgrRow :radio:checked').length > 0) {
                return true;
            }
            else {
                createCustomAlert('Select Manager Approval (Row Wise Changes)')
                return false;
            }
        })
    })

</script>
<script type="text/javascript" language="javascript">
    $(document).ready(function () {
        $('#btnSubmit').click(function () {
            if ($('#rdoadmin :radio:checked').length > 0) {
                return true;
            }
            else {
                createCustomAlert('Select Manager Approval (Same as Admin)')
                return false;
            }
        })
    })

</script>


<script type="text/javascript" language="javascript">
    $(document).ready(function () {
        $('#btnSubmit').click(function () {
            if ($('#rdoEx_Subm :radio:checked').length > 0) {
                return true;
            }
            else {
                createCustomAlert('Select Expense Submission')
                return false;
            }
        })
    })

</script>

<script type="text/javascript" language="javascript">
    $(document).ready(function () {
        $('#btnSubmit').click(function () {
            if ($('#rdoLast_OS :radio:checked').length > 0) {
                return true;
            }
            else {
                createCustomAlert('Select Last Day OS Work')
                return false;
            }
        })
    })

</script>
<%--<script type="text/javascript" language="javascript">
    $(document).ready(function () {
        $('#btnSubmit').click(function () {
            if ($("#ddlStart_date").val() > 0) {
                return true;
            }
            else {
                createCustomAlert('Select From Submission Range')
                return false;
            }
        })
    });

</script>
<script type="text/javascript" language="javascript">
    $(document).ready(function () {
        $('#btnSubmit').click(function () {
            if ($("#ddlEnd_date").val() > 0) {
                return true;
            }
            else {
                createCustomAlert('Select To Submission Range')
                return false;
            }
        })
    });

</script>
--%>



<script type="text/javascript" language="javascript">
    $(document).ready(function () {
        $('#btnSubmit').click(function () {
            var rdoEx_Subm = $("input[name='<%=rdoEx_Subm.UniqueID%>']:radio:checked").val();
            if (rdoEx_Subm == 'P') {
                if ($("#ddlperiodRange").val() > 0) {
                    return true;
                }
                else {
                    createCustomAlert('Select Start date for Periodically')
                    return false;
                }
            }
        })
    });

 function _AdRowByCurrElem($x) {

        _tR = $x.parentNode.parentNode;
        _nTR = _tR.cloneNode(true);
        _tR.parentNode.appendChild(_nTR);
        //newRow.appendChild(_nTR);
        //_tR.parentNode.appendChild(newRow);
        clrNRw(_nTR)
    }


    function clrNRw($r) {
        for (var $rl = 0; $rl < $r.childNodes.length; $rl++) {
            $c = $r.childNodes[$rl];
            for (var $i = 0; $i < $c.childNodes.length; $i++) {
                $o = $c.childNodes[$i];

                if ($o.id != '' && $o.id != null) {
                    $s = $o.id.split('_');
                    $o.id = $s[0] + '_' + $r.rowIndex
                }
                if ($o.type == "checkbox") {
                    $o.checked = false;
                }
                else if ($o.tagName == 'SELECT') {
                    $o.selectedIndex = 0;
                }
                else if ($o.tagName == 'SPAN') {
                    $o.innerText = "";
                }
                else if ($o.value != null && $o.type != "button" && $o.type != "hidden") {
                    $o.value = "";

                }
                if ($o.pv != null) $o.pv = '';
                if ($o.Pval != null) $o.Pval = '';
            }
        }
    }
    function DRForOthExp($x, $r, rCnt) {
       // var $temp = $r.cells[1].childNodes[0].value.replace(/,/g, '');
        //if (isNaN($temp) || $temp == '') $temp = 0;

        var tb = $r.parentNode;
        var Ttb = tb.parentNode

        if (Ttb.rows.length - 1 > rCnt) {
            tb.removeChild($r);
        }
        else
            clrNRw($r);

     

    }
</script>


</head>
<body>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
        <br />
        <table border="1" width="80%" align="center" style="margin-left: 11%" class="box">
            <tr>
                <td width="48%" class="tableHead">
                    <table border="1" width="100%">
                        <tr>
                            <td>
                                <div id="lblMgrRemarks" runat="server" align="left" style="font-weight: bold; color: #800080;
                                    font-size: 13px; text-decoration: underline;">
                                    Manager Approval (Only Remarks Available)</div>
                            </td>
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:RadioButtonList ID="rdoMgrRemarks" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1">Yes</asp:ListItem>
                                    <asp:ListItem Value="0">No</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div id="lblMgrRow" runat="server" align="left" style="font-weight: bold; color: #800080;
                                    font-size: 13px; text-decoration: underline;">
                                    Manager Approval (Row Wise Changes)</div>
                            </td>
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:RadioButtonList ID="rdoMgrRow" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1">Yes</asp:ListItem>
                                    <asp:ListItem Value="0">No</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>
                         <tr>
                            <td class="break">
                            </td>
                        </tr>
                          <tr>
                            <td>
                                <div id="lblMgradmin" runat="server" align="left" style="font-weight: bold; color: #800080;
                                    font-size: 13px; text-decoration: underline;">
                                    Manager Approval (Same as Admin)</div>
                            </td>
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:RadioButtonList ID="rdoadmin" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1">Yes</asp:ListItem>
                                    <asp:ListItem Value="0">No</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div id="lblsubm" runat="server" align="left" style="font-weight: bold; color: #800080;
                                    font-size: 13px; text-decoration: underline;">
                                    Expense Submission Based on</div>
                            </td>
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:RadioButtonList ID="rdoEx_Subm" runat="server" RepeatDirection="Vertical" align="center"
                                    AutoPostBack="true" OnSelectedIndexChanged="rdoEx_Subm_SelectedIndexChanged">
                                    <asp:ListItem Value="M">Monthly</asp:ListItem>
                                    <asp:ListItem Value="F">Fortnight </asp:ListItem>
                                    <asp:ListItem Value="P">Periodically</asp:ListItem>
                                </asp:RadioButtonList>
                                 <asp:Label ID="lblstarfrom" runat="server" Text="Start From" Font-Bold="true" Visible="false"
                                    Font-Names="Arial" Font-Size="12px"> </asp:Label>&nbsp;&nbsp;
                                <asp:DropDownList ID="ddlperiodRange" runat="server" Visible="false">
                                    <asp:ListItem Value="0">---Select---</asp:ListItem>
                                    <asp:ListItem Value="1">1</asp:ListItem>
                                    <asp:ListItem Value="2">2</asp:ListItem>
                                    <asp:ListItem Value="3">3</asp:ListItem>
                                    <asp:ListItem Value="4">4</asp:ListItem>
                                    <asp:ListItem Value="5">5</asp:ListItem>
                                    <asp:ListItem Value="6">6</asp:ListItem>
                                    <asp:ListItem Value="7">7</asp:ListItem>
                                    <asp:ListItem Value="8">8</asp:ListItem>
                                    <asp:ListItem Value="9">9</asp:ListItem>
                                    <asp:ListItem Value="10">10</asp:ListItem>
                                    <asp:ListItem Value="11">11</asp:ListItem>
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
                            </td>
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div id="lblLastOS" runat="server" align="left" style="font-weight: bold; color: #800080;
                                    font-size: 13px; text-decoration: underline;">
                                    Last Day 'OS' Work Consider as</div>
                            </td>
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:RadioButtonList ID="rdoLast_OS" runat="server" RepeatDirection="Vertical">
                                    <asp:ListItem Value="OS">OS Allowance</asp:ListItem>
                                    <asp:ListItem Value="EX">EX Allowance</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>

                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div id="Div2" runat="server" align="left" style="font-weight: bold; color: #800080;
                                    font-size: 13px; text-decoration: underline;">
                                    Single Day 'OS' Work Consider as</div>
                            </td>
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:RadioButtonList ID="rdosingle_OS" runat="server" RepeatDirection="Vertical">
                                    <asp:ListItem Value="OS">OS Allowance</asp:ListItem>
                                    <asp:ListItem Value="EX">EX Allowance</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>

                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div id="Div1" runat="server" align="left" style="font-weight: bold; color: #800080;
                                    font-size: 13px; text-decoration: underline;">
                                    Mgr Expense Setup</div>
                            </td>
                        </tr>
                    
<tr>
<td class="b" align="left" style="width: 50px;padding:0px;" id="td1">

 <table border="0" id="tableId" runat="server" clientidmode="Static">
<tr style="font-weight:bold">
<td class="tblHead" align="center"><b>Designation</b></td>
<td class="tblHead" align="center"><b>Mode</b></td>
<td class="tblHead" colspan="2" align="center"><b>Add/Del</b></td></tr>
<tr>
 <td>
  <asp:DropDownList  class="desig" ID="desig" runat="server" AutoPostBack="false" SkinID="ddlRequired">
  <asp:ListItem Selected="false" Text="--Select--" Value="0"></asp:ListItem>
 </asp:DropDownList>
 </td>
<td>
<asp:DropDownList  class="dropMode" ID="dropMode" runat="server" AutoPostBack="false" SkinID="ddlRequired">
  <asp:ListItem Selected="false" Text="--Select--" Value="0"></asp:ListItem>
  <asp:ListItem Text="Automatic" Value="A"></asp:ListItem>
  <asp:ListItem Text="Semi-Automatic" Value="SA"></asp:ListItem>
  <asp:ListItem Text="Manual" Value="M"></asp:ListItem>
   </asp:DropDownList>
</td>
 <td>
<input type="button" id="btnadd" value=" + " class='btnSave' onclick="_AdRowByCurrElem(this)" />&nbsp
</td>
 <td>
<input type="button" value=" - " class='btnSave' onclick="DRForOthExp(this,this.parentNode.parentNode,1)"/>
</td>
 </tr></table>
                  <asp:HiddenField ID="otherExpValues" runat="server" Value="" /></td>
            
            </tr>
                    </table>
                </td>

                 <td class="tableHead">
                  
                      <table border="1" >
                       <tr>
                            <td>
                                <div id="lblExpSubm" runat="server" align="left" style="font-weight: bold; color: #800080;
                                    font-size: 13px; text-decoration: underline;">
                                    Expense Submission Range</div>
                            </td>
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                       
                            <td align="left">
                             <asp:Label ID="lblfrom" runat="server" Text="From" Font-Bold="true"
                                    Font-Names="Arial" Font-Size="12px"> </asp:Label>&nbsp;&nbsp;
                                <asp:DropDownList ID="ddlStart_date" runat="server">
                                    <asp:ListItem Value="0">---Select---</asp:ListItem>
                                    <asp:ListItem Value="1">1</asp:ListItem>
                                    <asp:ListItem Value="2">2</asp:ListItem>
                                    <asp:ListItem Value="3">3</asp:ListItem>
                                    <asp:ListItem Value="4">4</asp:ListItem>
                                    <asp:ListItem Value="5">5</asp:ListItem>
                                    <asp:ListItem Value="6">6</asp:ListItem>
                                    <asp:ListItem Value="7">7</asp:ListItem>
                                    <asp:ListItem Value="8">8</asp:ListItem>
                                    <asp:ListItem Value="9">9</asp:ListItem>
                                    <asp:ListItem Value="10">10</asp:ListItem>
                                    <asp:ListItem Value="11">11</asp:ListItem>
                                    <asp:ListItem Value="12">12</asp:ListItem>
                                    <asp:ListItem Value="13">13</asp:ListItem>
                                    <asp:ListItem Value="14">14</asp:ListItem>
                                    <asp:ListItem Value="15">15</asp:ListItem>
                                </asp:DropDownList>&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:Label ID="lblto" runat="server" Text="To" Font-Bold="true"
                                    Font-Names="Arial" Font-Size="12px"> </asp:Label>&nbsp;&nbsp;
                                <asp:DropDownList ID="ddlEnd_date" runat="server">
                                    <asp:ListItem Value="0">---Select---</asp:ListItem>
                                    <asp:ListItem Value="1">1</asp:ListItem>
                                    <asp:ListItem Value="2">2</asp:ListItem>
                                    <asp:ListItem Value="3">3</asp:ListItem>
                                    <asp:ListItem Value="4">4</asp:ListItem>
                                    <asp:ListItem Value="5">5</asp:ListItem>
                                    <asp:ListItem Value="6">6</asp:ListItem>
                                    <asp:ListItem Value="7">7</asp:ListItem>
                                    <asp:ListItem Value="8">8</asp:ListItem>
                                    <asp:ListItem Value="9">9</asp:ListItem>
                                    <asp:ListItem Value="10">10</asp:ListItem>
                                    <asp:ListItem Value="11">11</asp:ListItem>
                                    <asp:ListItem Value="12">12</asp:ListItem>
                                    <asp:ListItem Value="13">13</asp:ListItem>
                                    <asp:ListItem Value="14">14</asp:ListItem>
                                     <asp:ListItem Value="15">15</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div id="lblfieldforce" runat="server" align="left" style="font-weight: bold; color: #800080;
                                    font-size: 13px; text-decoration: underline;">
                                    If Fieldforce Covers HQ & EX on the Same Day,Can We take the Allowance & Fare as Below:</div>
                            </td>
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td align="left">

                         &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;  <asp:Label ID="lblhq" runat="server" Text ="I." Font-Bold="true" Font-Size="13px"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp; 
                            <asp:RadioButton ID="rdofieldforceHQ"  runat="server" Text="HQ (No Fare)" 
                                    GroupName="HQ" />

                                  

                               <%-- <asp:RadioButtonList ID="rdofieldforce" runat="server" RepeatDirection="Vertical">
                                    <asp:ListItem Value="HQ">HQ (No Fare)</asp:ListItem>
                                    <asp:ListItem Value="EX">EX & Actual Fare</asp:ListItem>
                                </asp:RadioButtonList>--%>
                            </td>
                        </tr>
                        <tr>
                        <td align="left">
                         &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <asp:Label ID="Label1" runat="server" Text ="II." Font-Bold="true" Font-Size="13px"></asp:Label>&nbsp;&nbsp;&nbsp; 
                            <asp:RadioButton ID="rdofieldforceEX"  runat="server" Text="EX & Actual Fare"  
                                    GroupName="HQ" />
                        </td>
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td>
                            
                                <div id="lblmax_calls" runat="server" align="left" style="font-weight: bold; color: black;
                                    font-size: 13px;"> &nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp; &nbsp;&nbsp;
                                   III. Maximum Calls</div>
                            </td>
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td align="left">

                         &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;   <asp:RadioButton ID="rdoMax_callsMHQ"  runat="server" Text="HQ Allowance / No Fare" 
                                    GroupName="HQ" />
                                <%--<asp:RadioButtonList ID="rdoMax_calls" runat="server" RepeatDirection="Vertical">
                                    <asp:ListItem Value="MHQ">HQ Allowance / No Fare</asp:ListItem>
                                    <asp:ListItem Value="MHQF">HQ Allowance / With Fare</asp:ListItem>
                                    <asp:ListItem Value="MEXF">EX Allowance / With Fare</asp:ListItem>
                                </asp:RadioButtonList>--%>
                            </td>
                        </tr>
                         <tr>
                            <td align="left">

                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;     <asp:RadioButton ID="rdoMax_callsMHQF"  runat="server" Text="HQ Allowance / With Fare" 
                                    GroupName="HQ" />
                                     </td>
                
                        </tr>
                         <tr>
                            <td align="left">

                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;     <asp:RadioButton ID="rdoMax_callsMEXF"  runat="server" Text="EX Allowance / With Fare" 
                                    GroupName="HQ" />
                                     </td>
                
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td>
                             <%--   <div id="lblEx_minimum" runat="server" align="left" style="font-weight: bold; color: #800080;
                                    font-size: 13px; text-decoration: underline;">
                                    Ex Calls will have Minimum</div>--%>
                                    &nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <asp:Label ID="Label2" runat="server" Text ="IV." Font-Bold="true" Font-Size="13px"></asp:Label> &nbsp;
                                     <asp:RadioButton ID="rdomaxcalls"  runat="server" Text="Ex Calls will have Minimum" AutoPostBack="true" 
                                    GroupName="HQ" oncheckedchanged="rdomaxcalls_CheckedChanged" /> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                     <asp:TextBox ID="txtminimum" runat="server" SkinID="MandTxtBox" Width="40" Visible="false"></asp:TextBox>
                            </td>   
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                         <tr>
                            <td>
                                <div id="Divos" runat="server" align="left" style="font-weight: bold; color: #800080;
                                    font-size: 13px; text-decoration: underline;">
                                    'OS' Work Consider as</div>
                            </td>
                        </tr>
                        <tr>
                            <td class="break">
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:RadioButtonList ID="RdoPackage" runat="server" RepeatDirection="Vertical" >
                                    <asp:ListItem Value="P">Package Calculation(OS Only)</asp:ListItem>
                                    <asp:ListItem Value="R">Row Wise Calculation(OS Only)</asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>
                         <tr>
                            <td class="break">
                            </td>
                        </tr>
                       <tr>
                            <td>
                             <div id="rowwise" runat="server" style="font-weight:bold;" >Row wise Additional Expense <span style="color:#800080;"> 'Text box'</span></div>
                              <asp:RadioButtonList ID="rdoRow_wise" runat="server" RepeatDirection="Horizontal" align="center">
                                    <asp:ListItem Value="Y">Needed</asp:ListItem>
                                    <asp:ListItem Value="N">Not Needed </asp:ListItem>                                   
                                </asp:RadioButtonList>
                             


                            </td>
                        </tr>
                           <td class="break"></td>
                           <tr>
                            <td>
                             <a id="mode_link" href="~/MasterFiles/ModeofTravel_Setup.aspx" runat="server" style="font-weight:bold;" ><span style="color:#800080;">Mode Of Travel Setup</span></a>
                             <%-- <asp:RadioButtonList ID="RadioButtonList1" runat="server" RepeatDirection="Horizontal" align="center">
                                    <asp:ListItem Value="Y">Needed</asp:ListItem>
                                    <asp:ListItem Value="N">Not Needed </asp:ListItem>                                   
                                </asp:RadioButtonList>--%>
                             


                            </td>
                        </tr>
                      </table>
                    </td>
            </tr>
        </table>
        <br />
        <br />
        <center>
            <asp:Button ID="btnSubmit" runat="server" CssClass="BUTTON" Width="70px" Height="25px"
                Text="Save" OnClientClick="saveOtherExp()" OnClick="btnSubmit_Click" />
            &nbsp;&nbsp;
            <asp:Button ID="btnClear" runat="server" CssClass="BUTTON" Width="60px" Height="25px"
                Text="Clear" OnClick="btnClear_Click" />
        </center>
    </div>
    </form>
</body>
<script type="text/javascript">


             function saveOtherExp() {

        var otherExp = document.getElementsByClassName("desig");
        var otherExp1 = document.getElementsByClassName("dropMode");
        var desig = "";
        var dropMode = "";
        for (var i = 0; i < otherExp.length; i++) {
            var value = otherExp[i].options[otherExp[i].selectedIndex].value;
            var text = otherExp[i].options[otherExp[i].selectedIndex].text;
            var value1 = otherExp1[i].options[otherExp1[i].selectedIndex].value;
            var text1 = otherExp1[i].options[otherExp1[i].selectedIndex].text;

            //alert(otherExpRmk[i].value + "::" + otherExpVal[i].value + "::" + otherExp[i].value);
            if (i == 0) {

                desig = value + "=" + text;
                dropMode = value1 + "=" + text1;
            }
            else {

                desig = desig + "," + value + "=" + text;
                dropMode = dropMode + "," + value1 + "=" + text1;

            }

        }
        alert(desig + "~" + dropMode);
        document.getElementById("otherExpValues").value = desig + "~" + dropMode;

    }
    </script>
    </html>