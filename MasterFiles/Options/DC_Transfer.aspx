<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DC_Transfer.aspx.cs" Inherits="MasterFiles_Options_DC_Transfer" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Transfer Doctors and Chemists Details</title>
    <style type="text/css">
        table.gridtable
        {
            font-family: verdana,arial,sans-serif;
            font-size: 11px;
            color: #333333;
            border-width: 1px;
            border-color: #666666;
            border-collapse: collapse;
        }
        table.gridtable th
        {
            padding: 5px;
        }
        table.gridtable td
        {
            border-width: 1px;
            padding: 5px;
            border-style: solid;
            border-color: #666666;
        }
    </style>
    <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript">
        function checkAll(objRef) {
            var GridView = objRef.parentNode.parentNode.parentNode;
            var inputList = GridView.getElementsByTagName("input");
            for (var i = 0; i < inputList.length; i++) {
                var row = inputList[i].parentNode.parentNode;
                if (inputList[i].type == "checkbox" && objRef != inputList[i]) {
                    if (objRef.checked) {

                        inputList[i].checked = true;
                    }
                    else {

                        inputList[i].checked = false;

                    }
                }
            }
        }
    </script>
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
        .TEXTAREA
        {}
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
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
     <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>

    <script type="text/javascript">
        $(function () {
            var $txt = $('input[id$=txtFrom]');
            var $ddl = $('select[id$=ddlFromFieldForce]');
            var $items = $('select[id$=ddlFromFieldForce] option');

            $txt.keyup(function () {
                searchDdl($txt.val());
            });

            function searchDdl(item) {
                $ddl.empty();
                var exp = new RegExp(item, "i");
                var arr = $.grep($items,
                    function (n) {
                        return exp.test($(n).text());
                    });

                if (arr.length > 0) {
                    countItemsFound(arr.length);
                    $.each(arr, function () {
                        $ddl.append(this);
                        $ddl.get(0).selectedIndex = 0;
                    }
                    );
                }
                else {
                    countItemsFound(arr.length);
                    $ddl.append("<option>No Items Found</option>");
                }
            }

            function countItemsFound(num) {
                $("#para").empty();
                if ($txt.val().length) {
                    $("#para").html(num + " items found");
                }

            }
        });
    </script>

    <script type="text/javascript">
        $(function () {
            var $txt = $('input[id$=txtTo]');
            var $ddl = $('select[id$=ddlToFieldForce]');
            var $items = $('select[id$=ddlToFieldForce] option');

            $txt.keyup(function () {
                searchDdl($txt.val());
            });

            function searchDdl(item) {
                $ddl.empty();
                var exp = new RegExp(item, "i");
                var arr = $.grep($items,
                    function (n) {
                        return exp.test($(n).text());
                    });

                if (arr.length > 0) {
                    countItemsFound(arr.length);
                    $.each(arr, function () {
                        $ddl.append(this);
                        $ddl.get(0).selectedIndex = 0;
                    }
                    );
                }
                else {
                    countItemsFound(arr.length);
                    $ddl.append("<option>No Items Found</option>");
                }
            }

            function countItemsFound(num) {
                $("#para").empty();
                if ($txt.val().length) {
                    $("#para").html(num + " items found");
                }

            }
        });
    </script>
       <script type="text/javascript">
           $(document).ready(function () {
               $('#btnFrom').click(function () {
                   var From = $('#<%=ddlFromFieldForce.ClientID%> :selected').text();
                   if (From == "---Select the FieldForce---") { alert("Select From FieldForce."); $('#ddlFromFieldForce').focus(); return false; }
               });
               $('#btnTo').click(function () {
                   var To = $('#<%=ddlToFieldForce.ClientID%> :selected').text();
                if (To == "---Select the FieldForce---") { alert("Select To FieldForce."); $('#ddlToFieldForce').focus(); return false; }
            });
           });
        </script>
     <script type="text/javascript" language="javascript">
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
                         //$o.innerText = "";
                     }
                     else if ($o.value != null && $o.type != "button" && $o.type != "hidden") {
                         $o.value = "";

                     }
                     if ($o.pv != null) $o.pv = '';
                     if ($o.Pval != null) $o.Pval = '';
                     //document.getElementById('lblterrFrom').style.display = "block";
                     //document.getElementById('lblterrTo').style.display = "block";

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


             //document.getElementById('lblterrFrom').style.display = "block";
             //document.getElementById('lblterrTo').style.display = "block";
         }
    </script>

    <script type="text/javascript">
        function saveOtherExp() {

            var otherExp = document.getElementsByClassName("FromTerr");
            var otherExp1 = document.getElementsByClassName("ToTerr");

            var desig = "";
            var dropMode = "";

            var val = 0;
            for (var i = 0; i < otherExp.length; i++) {
                var value = otherExp[i].options[otherExp[i].selectedIndex].value;
                var text = otherExp[i].options[otherExp[i].selectedIndex].text;
                var value1 = otherExp1[i].options[otherExp1[i].selectedIndex].value;
                var text1 = otherExp1[i].options[otherExp1[i].selectedIndex].text;



                //alert(otherExpRmk[i].value + "::" + otherExpVal[i].value + "::" + otherExp[i].value);
                if (i == 0) {

                    desig = value + "=" + text;
                    dropMode = value1 + "=" + text1;
                    //val = otherExp2[i].value;
                }
                else {

                    desig = desig + "," + value + "=" + text;
                    dropMode = dropMode + "," + value1 + "=" + text1;
                    //val = val + "," + otherExp2[i].value;

                }

            }
            //alert(desig + "~" + dropMode);
            document.getElementById("otherExpValues").value = desig + "~" + dropMode;// + "~" + val;

        }
    </script>
    
    <script type="text/javascript">
        function validate() {

            var fsf = $('#<%=ddlFromFieldForce.ClientID%> :selected').text();
            if (fsf == "---Select the FieldForce---") { alert("Select from field force name for transfer."); $('#ddlFromFieldForce').focus(); return false; }
            var fc = $('#<%=ddlFromTerr.ClientID%> :selected').text();
            if (fc == "---Select---") { alert("Select from cluster name for transfer."); $('#ddlFromTerr').focus(); return false; }
            var tsf = $('#<%=ddlToFieldForce.ClientID%> :selected').text();
            if (tsf == "---Select the FieldForce---") { alert("Select to field force name for transfer."); $('#ddlToFieldForce').focus(); return false; }
            var tc = $('#<%=ddlToTerr.ClientID%> :selected').text();
            if (tc == "---Select---") { alert("Select to cluster name for transfer."); $('#ddlToTerr').focus(); return false; }

            if (confirm('Do you want to transfer from this cluster?')) {
                if (confirm('Are you sure to transfer?')) {
                    return true;
                }
                else {
                    return false;
                }
            }
            else {
                return false;
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
        <br />
    </div>
    <center>
        <asp:Panel ID="pnlTrans" runat="server" BorderWidth="1" Width="90%" BackColor="White">
            <table style="border-bottom: none" width="100%">
                <tr style="border: none">
                    <th align="right" style="border: none;" width="30%">
                        <asp:RadioButtonList ID="rdotransfer" BorderStyle="None" AutoPostBack="true" runat="server"
                            RepeatDirection="Horizontal" OnSelectedIndexChanged="rdotransfer_SelectedIndexChanged">
                            <asp:ListItem Selected="True" Value="0">Listed Doctor/Chemist &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </asp:ListItem>
                            <%--<asp:ListItem Text="Chemist" Value="1"></asp:ListItem>--%>
                        </asp:RadioButtonList>
                    </th>
                    <th align="right" width="20%">
                        <asp:Button ID="btnTran" runat="server" Text="Transfer" ForeColor="White" BackColor="#A6A6D2" Visible="false"
                            OnClick="btnTransfer_Click" />
                        <asp:Button ID="btnClr" runat="server" Text="Clear All" BackColor="#A6A6D2" ForeColor="White" Visible="false"
                            OnClick="btnClear_Click"  />
                    </th>
                </tr>
            </table>
        </asp:Panel>
        <table class="gridtable" width="90%" style="background-color: White">
            <tr>
                <td style="width: 45%">
                    <table>
                        <tr>
                            <td style="border: none;" align="left">
                                <asp:Label ID="Label1" Width="160px" runat="server" SkinID="lblMand" Text="Transfer From"></asp:Label>
                            </td>
                            <td style="border: none" align="left">
                                <%--<asp:DropDownList ID="ddlAlpha" runat="server" AutoPostBack="true" 
                            OnSelectedIndexChanged="ddlAlpha_SelectedIndexChanged" SkinID="ddlRequired">
                        </asp:DropDownList>--%>
                        <asp:TextBox ID="txtFrom" runat="server" SkinID="MandTxtBox" Width="80px" CssClass="TEXTAREA"
                           ToolTip="Enter Text Here" ></asp:TextBox>
                                <asp:DropDownList ID="ddlFromFieldForce" Width="179px" runat="server" AutoPostBack="false" SkinID="ddlRequired"
                                   OnSelectedIndexChanged="ddlFromFieldForce_SelectedIndexChanged" Height="22px" >
                                    <asp:ListItem Selected="True" Text="---Select---"></asp:ListItem>
                                </asp:DropDownList>
                                <asp:Button ID="btnFrom" runat="server" BackColor="LightBlue" Text="Go" 
                                    Width="30px" onclick="btnFrom_Click" />
                                <asp:Button ID="btnFrom0" runat="server" BackColor="LightBlue" Text="Clear" 
                                    Width="40px" onclick="btnClear1_Click" />
                            </td>
                            <td style="border: none" align="left">
                                <asp:Label ID="lbltoFF" Width="200px" runat="server" SkinID="lblMand" Text="Transfer To"></asp:Label>
                            </td>
                            <td style="border: none" align="left">
                             <asp:TextBox ID="txtTo" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA"
                           ToolTip="Enter Text Here"></asp:TextBox>
                                <asp:DropDownList ID="ddlToFieldForce" runat="server" Width="164px"  SkinID="ddlRequired"
                                   OnSelectedIndexChanged="ddlToFieldForce_SelectedIndexChanged" AutoPostBack="false" Height="25px"  >
                                    <asp:ListItem Selected="True" Text="---Select---"></asp:ListItem>
                                </asp:DropDownList>
                                 <asp:Button ID="btnTo" runat="server" BackColor="LightBlue" Text="Go" 
                                    Width="30px" onclick="btnTo_Click"  />
                                 <asp:Button ID="btnTo0" runat="server" BackColor="LightBlue" Text="Clear" 
                                    Width="40px" onclick="btnClear2_Click"  />
                            </td>
                        </tr>
                        <tr>
                              <td style="border: none" align="left">
                                <asp:Label ID="lblterrFrom" Width="200px" runat="server" SkinID="lblMand" Text="Transfer From Territory"></asp:Label>
                            </td>
                            <td style="border: none" align="left">

                                <asp:DropDownList class="FromTerr" ID="ddlFromTerr" runat="server" AutoPostBack="false" SkinID="ddlRequired"
                                    OnSelectedIndexChanged="ddlFromTerr_SelectedIndexChanged" Height="25px" Width="270px">
                                    <asp:ListItem Selected="True" Text="---Select---"></asp:ListItem>
                                </asp:DropDownList>
                            </td>
                            <td style="border: none" align="left">
                                <asp:Label ID="lblterrTo" Width="200px" runat="server" SkinID="lblMand" Text="Transfer To Territory"></asp:Label>
                            </td>
                            <td style="border: none" align="left">
                                <asp:DropDownList class="ToTerr" ID="ddlToTerr" runat="server" AutoPostBack="false" SkinID="ddlRequired"
                                    OnSelectedIndexChanged="ddlToTerr_SelectedIndexChanged" Height="22px" Width="275px">
                                    <asp:ListItem Selected="True" Text="---Select---"></asp:ListItem>
                                </asp:DropDownList> 
                                <input id="btnadd" class="btnSave" onclick="_AdRowByCurrElem(this)" type="button" value=" + " style="background-color:LightBlue;width:30px;"/>
                                <input id="btndel" class="btnSave" onclick="DRForOthExp(this, this.parentNode.parentNode, 1)" type="button" value=" - " style="background-color:LightBlue;width:30px;"/>
                            </td>
                        </tr>
                       <%-- <tr>
                           
                            <td style="border: none" align="left">
                                <asp:Label ID="lblCount" runat="server" SkinID="lblMand"></asp:Label>
                            </td>
                            <td style="border: none" align="left">
                                &nbsp;</td>
                        </tr>--%>
                      
                    </table>
                        <asp:HiddenField ID="otherExpValues" runat="server" Value="" />
                </td>
            </tr>
        </table>

        
       <%-- <br />--%>
     <%--   <asp:Label ID="lblSelect" Text="Please Select the Transfer From" runat="server" ForeColor="Red"
            Font-Size="Large" Visible="false"></asp:Label>
        <asp:Label ID="lblTerr1" Text="Please Select the Transfer From Territory" runat="server"
            ForeColor="Red" Font-Size="Large" Visible="false"></asp:Label>--%>
        <br />
        <asp:Button ID="btnTransfer" runat="server" Text="Transfer Doctors/Chemists"  CssClass="BUTTON"
            OnClick="btnTransfer_Click" Height="26px" Width="176px" OnClientClick="saveOtherExp();return validate();" />
        &nbsp;&nbsp;
        <asp:Button ID="btnClear" runat="server" Text="Clear All" CssClass="BUTTON" Visible="false"
            OnClick="btnClear_Click" />
    </center>
    <div class="loading" align="center">
        Loading. Please wait.<br />
        <br />
        <img src="../../Images/loader.gif" alt="" />
    </div>
    </form>
</body>
</html>
