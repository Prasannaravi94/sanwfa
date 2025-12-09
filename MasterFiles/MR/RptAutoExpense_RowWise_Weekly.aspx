<%@ Page Language="C#" AutoEventWireup="true" CodeFile="RptAutoExpense_RowWise_Weekly.aspx.cs" Inherits="MasterFiles_MR_RptAutoExpense" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Expense Statement</title>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
    <link type="text/css" rel="stylesheet" href="../../css/MR.css" />
     <style type="text/css">
             table {
    border-collapse: collapse;
}
.mainDiv
{
}
.removeMainDiv
{
    background-color:White;
}sf
.tdHead
{
background: #FFEFD5; /* Old browsers */


}
.subtblHead
{
background: #D8EAEB;
}
.tblHead
{
background: #FFEFD5;
}
.mainGrid
{
background: #FFEFD5; /* Old browsers */

}

</style>
<script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="" language="javascript">
        function TerritoryView(sfCode, divCode) {
            window.open("Territory_View.aspx?sfCode=" + sfCode + "&divCode=" + divCode, 'TerritoryView', 'left=0,top=0,width=800,height=500,tollbar=0,scrollbars=1,status=0,resizable=yes');
        }
        function sfcView(sfCode, divCode) {
            // alert("sss");
            window.open("/../masterfiles/Reports/Distance_fixation_view.aspx?sfCode=" + sfCode + "&divCode=" + divCode, 'sfcView', 'left=0,top=0,width=800,height=500,tollbar=0,scrollbars=1,status=0,resizable=yes');
        }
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
        function DRForOthExp($x, $r, rCnt, type) {
           
            if ("MT" == type) {
                var $temp = $r.cells[3].childNodes[0].value.replace(/,/g, '');
                mtCalc($r.cells[3].childNodes[0], $temp);
            }
            if ("LB" == type) {
                var $temp = $r.cells[1].childNodes[0].value.replace(/,/g, '');
                lbCalc($r.cells[1].childNodes[0], $temp);
            }
            if ("ME" == type) {
                var $temp = $r.cells[1].childNodes[0].value.replace(/,/g, '');
                meCalc($r.cells[1].childNodes[0], $temp);
            }
            if (isNaN($temp) || $temp == '') $temp = 0;

            var tb = $r.parentNode;
            var Ttb = tb.parentNode

            if (Ttb.rows.length - 1 > rCnt) {
                tb.removeChild($r);
            }
            else
                clrNRw($r); ;



        }
    

        
        function meChage($element) {
            //alert("me change");

            var $R = $element.parentNode.parentNode.parentNode;
            var $RR = $R.parentNode.parentNode.parentNode;
            var $Tot = 0;
            var $temp = 0;
            var sv = "";
            for (var $rl = 1; $rl < $R.children.length; $rl++) {
                $temp = $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '');
                if (isNaN($temp) || $temp == '') $temp = 0;
                $Tot = parseFloat($Tot) + parseFloat($temp);
                if (sv == "")
                    sv = $R.children[$rl].cells[0].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '');
                else
                    sv = sv + "$" + $R.children[$rl].cells[0].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '');

            }
            //alert(sv);
            $R.children[1].cells[4].childNodes[1].value = sv;
            $RR.cells[10].children[4].value = sv;
        }

        function lbChage($element) {
            //alert("lb chage");

            var $R = $element.parentNode.parentNode.parentNode;
            var $RR = $R.parentNode.parentNode.parentNode;
            var $Tot = 0;
            var $temp = 0;
            var sv = "";
            for (var $rl = 1; $rl < $R.children.length; $rl++) {
                $temp = $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '');
                if (isNaN($temp) || $temp == '') $temp = 0;
                $Tot = parseFloat($Tot) + parseFloat($temp);

                if (sv == "")
                    sv = $R.children[$rl].cells[0].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[2].childNodes[0].value.replace(/,/g, '');
                else
                    sv = sv + "$" + $R.children[$rl].cells[0].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[2].childNodes[0].value.replace(/,/g, '');

            }
            $R.children[1].cells[5].childNodes[1].value = sv;
            $RR.cells[10].children[3].value = sv;
            //alert(sv);
        }
        function mtChage($element) {
            //alert("mt change");

            var $R = $element.parentNode.parentNode.parentNode;
            var $RR = $R.parentNode.parentNode.parentNode;
            var $Tot = 0;
            var $temp = 0;
            var sv = "";
            for (var $rl = 1; $rl < $R.children.length; $rl++) {
                $temp = $R.children[$rl].cells[3].childNodes[0].value.replace(/,/g, '');
                if (isNaN($temp) || $temp == '') $temp = 0;
                $Tot = parseFloat($Tot) + parseFloat($temp);

                if (sv == "")
                    sv = $R.children[$rl].cells[0].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[2].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[3].childNodes[0].value.replace(/,/g, '');
                else
                    sv = sv + "$" + $R.children[$rl].cells[0].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[2].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[3].childNodes[0].value.replace(/,/g, '');
            }
            $R.children[1].cells[6].childNodes[1].value = sv;
            $RR.cells[10].children[2].value = sv;
            //alert(sv);

        }
        function meCalcvalidate($element, delValue) {
            //alert("test1");

            var $R = $element.parentNode.parentNode.parentNode;
            var $RR = $R.parentNode.parentNode.parentNode;
            var $Tot = 0;
            var $temp = 0;
            var sv = "";
            for (var $rl = 1; $rl < $R.children.length; $rl++) {
                if ($R.children[$rl].cells[0].childNodes[0].value == "") {
                    $R.children[$rl].cells[1].childNodes[0].value = "";
                    alert("Please Enter Description");
                    return;
                }
            }
        }
        function meCalc($element, delValue) {
            //alert("test1");

            var $R = $element.parentNode.parentNode.parentNode;
            var $RR = $R.parentNode.parentNode.parentNode;
            var $Tot = 0;
            var $temp = 0;
            var sv = "";
            for (var $rl = 1; $rl < $R.children.length; $rl++) {
                //                if ($R.children[$rl].cells[0].childNodes[0].value == "") {
                //                    $R.children[$rl].cells[1].childNodes[0].value = "";
                //                    alert("Please Enter Description");
                //                    return;
                //                }
                $temp = $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '');
                if (isNaN($temp) || $temp == '') $temp = 0;
                $Tot = parseFloat($Tot) + parseFloat($temp);
                if (sv == "")
                    sv = $R.children[$rl].cells[0].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '');
                else
                    sv = sv + "$" + $R.children[$rl].cells[0].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '');

            }
            if (isNaN(delValue) || delValue == '') delValue = 0;
            $Tot = $Tot - delValue;
            //alert($Tot);
            oldTot = $R.children[1].cells[4].childNodes[0].value;
            $R.children[1].cells[4].childNodes[0].value = $Tot;
            $R.children[1].cells[4].childNodes[1].value = sv;
            $RR.cells[10].children[4].value = sv;
            $RR.cells[10].children[7].value = $Tot;
            var rTot = $RR.cells[10].children[0].innerText;
            //alert(oldTot);
            var $gtot = $RR.parentNode.children[$RR.parentNode.children.length - 1].cells[10].children[0];
            var oldgTot = parseFloat($gtot.innerHTML.replace(/,/g, ''));
            //alert(oldgTot);
            $RR.parentNode.children[$RR.parentNode.children.length - 1].cells[10].children[0].innerHTML = oldgTot - oldTot + $Tot;
            $RR.parentNode.children[$RR.parentNode.children.length - 1].cells[10].children[1].value = oldgTot - oldTot + $Tot;
            //alert(rTot);
            // $RR.cells[10].children[0].innerText = rTot + $Tot;
            totalcalc($Tot, oldTot, $RR.cells[10].children[0], $RR.cells[10].children[1]);
            //$RR.cells[10].children[1].value = parseFloat(rTot) - parseFloat(oldTot) + $Tot;
            var nTot = $RR.cells[10].children[0].innerText;

            //alert(othExpVal);
            grandtotalcalc(parseFloat(nTot), parseFloat(rTot));

        }
        function lbCalcvalidate($element, delValue) {
            //alert("test1");

            var $R = $element.parentNode.parentNode.parentNode;
            var $RR = $R.parentNode.parentNode.parentNode;
            var $Tot = 0;
            var $temp = 0;
            var sv = "";
            for (var $rl = 1; $rl < $R.children.length; $rl++) {
                if ($R.children[$rl].cells[0].childNodes[0].value == "0") {
                    $R.children[$rl].cells[1].childNodes[0].value = "";
                    alert("Please select the Menu");
                    return;
                }
            }
        }
        function lbCalc($element, delValue) {
            //alert("test1");

            var $R = $element.parentNode.parentNode.parentNode;
            var $RR = $R.parentNode.parentNode.parentNode;
            var $Tot = 0;
            var $temp = 0;
            var sv = "";
            for (var $rl = 1; $rl < $R.children.length; $rl++) {
                //                if ($R.children[$rl].cells[0].childNodes[0].value == "0") {
                //                    $R.children[$rl].cells[1].childNodes[0].value = "";
                //                    alert("Please select the Menu");
                //                    return;
                //                }
                $temp = $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '');
                if (isNaN($temp) || $temp == '') $temp = 0;
                $Tot = parseFloat($Tot) + parseFloat($temp);

                if (sv == "")
                    sv = $R.children[$rl].cells[0].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[2].childNodes[0].value.replace(/,/g, '');
                else
                    sv = sv + "$" + $R.children[$rl].cells[0].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[2].childNodes[0].value.replace(/,/g, '');

            }
            if (isNaN(delValue) || delValue == '') delValue = 0;
            $Tot = $Tot - delValue;
            //alert($Tot);
            oldTot = $R.children[1].cells[5].childNodes[0].value;
            $R.children[1].cells[5].childNodes[0].value = $Tot;
            $R.children[1].cells[5].childNodes[1].value = sv;
            $RR.cells[10].children[3].value = sv;
            $RR.cells[10].children[6].value = $Tot;
            var rTot = $RR.cells[10].children[0].innerText;
            //alert(oldTot);
            var $gtot = $RR.parentNode.children[$RR.parentNode.children.length - 1].cells[10].children[0];
            var oldgTot = parseFloat($gtot.innerHTML.replace(/,/g, ''));
            //alert(oldgTot);
            $RR.parentNode.children[$RR.parentNode.children.length - 1].cells[10].children[0].innerHTML = oldgTot - oldTot + $Tot;
            $RR.parentNode.children[$RR.parentNode.children.length - 1].cells[10].children[1].value = oldgTot - oldTot + $Tot;
            //alert(rTot);
            // $RR.cells[10].children[0].innerText = rTot + $Tot;
            totalcalc($Tot, oldTot, $RR.cells[10].children[0], $RR.cells[10].children[1]);
            var nTot = $RR.cells[10].children[0].innerText;

            //alert(othExpVal);
            grandtotalcalc(parseFloat(nTot), parseFloat(rTot));

        }
        function mtCalcvalidate($element, delValue) {
            //alert("test");
            //$OthExpTotValEle = document.getElementById("Othtotal");
            //var othExpVal = parseFloat($OthExpTotValEle.value);
            //alert(othExpVal);

            //var $maxLimit = parseFloat(getMaxMisLmtVal($element));
            //var amt = parseFloat($element.parentNode.parentNode.cells[1].children[0].value);
            //alert($maxLimit+" ff "+amt);
            //alert(amt>=$maxLimit);
            /*if ($maxLimit > 0 && amt > $maxLimit) {
            alert("Amount should be less than equal to " + $maxLimit);
            $element.parentNode.parentNode.cells[1].children[0].value = 0;
            //othExpVal=0;
            }*/

            var $R = $element.parentNode.parentNode.parentNode;
            var $RR = $R.parentNode.parentNode.parentNode;
            var $Tot = 0;
            var $temp = 0;
            var sv = "";
            for (var $rl = 1; $rl < $R.children.length; $rl++) {
                if ($R.children[$rl].cells[0].childNodes[0].value == "" || $R.children[$rl].cells[1].childNodes[0].value == "" || $R.children[$rl].cells[2].childNodes[0].value == "0") {
                    $R.children[$rl].cells[3].childNodes[0].value = "";
                    alert("Please enter the from and to place OR select mode of travel");
                    return;
                }
            }
        }
        function mtCalc($element, delValue) {
            //alert("test");
            //$OthExpTotValEle = document.getElementById("Othtotal");
            //var othExpVal = parseFloat($OthExpTotValEle.value);
            //alert(othExpVal);

            //var $maxLimit = parseFloat(getMaxMisLmtVal($element));
            //var amt = parseFloat($element.parentNode.parentNode.cells[1].children[0].value);
            //alert($maxLimit+" ff "+amt);
            //alert(amt>=$maxLimit);
            /*if ($maxLimit > 0 && amt > $maxLimit) {
            alert("Amount should be less than equal to " + $maxLimit);
            $element.parentNode.parentNode.cells[1].children[0].value = 0;
            //othExpVal=0;
            }*/

            var $R = $element.parentNode.parentNode.parentNode;
            var $RR = $R.parentNode.parentNode.parentNode;
            var $Tot = 0;
            var $temp = 0;
            var sv = "";
            for (var $rl = 1; $rl < $R.children.length; $rl++) {
                //                if ($R.children[$rl].cells[0].childNodes[0].value == "" || $R.children[$rl].cells[1].childNodes[0].value == "" || $R.children[$rl].cells[2].childNodes[0].value == "0") {
                //                    $R.children[$rl].cells[3].childNodes[0].value = "";
                //                    alert("Please enter the from and to place OR select mode of travel");
                //                    return;
                //                }

                $temp = $R.children[$rl].cells[3].childNodes[0].value.replace(/,/g, '');
                if (isNaN($temp) || $temp == '') $temp = 0;
                $Tot = parseFloat($Tot) + parseFloat($temp);
                //otherExp[i].options[otherExp[i].selectedIndex].value
                //alert($R.children[$rl].cells[2].childNodes[0].options[$R.children[$rl].cells[2].childNodes[0].selectedIndex].value)

                if (sv == "")
                    sv = $R.children[$rl].cells[0].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[2].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[3].childNodes[0].value.replace(/,/g, '');
                else
                    sv = sv + "$" + $R.children[$rl].cells[0].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[1].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[2].childNodes[0].value.replace(/,/g, '') + "~" + $R.children[$rl].cells[3].childNodes[0].value.replace(/,/g, '');
                //alert(sv);
            }
            if (isNaN(delValue) || delValue == '') delValue = 0;
            $Tot = $Tot - delValue;
            oldTot = $R.children[1].cells[6].childNodes[0].value;
            $R.children[1].cells[6].childNodes[0].value = $Tot;
            $R.children[1].cells[6].childNodes[1].value = sv;
            $RR.cells[10].children[2].value = sv;
            $RR.cells[10].children[5].value = $Tot;
            //$OthExpTotValEle.value = $Tot;
            //alert($Tot);
            var rTot = $RR.cells[10].children[0].innerText;

            //alert($RR.cells[10].children[0].innerText);

            var $gtot = $RR.parentNode.children[$RR.parentNode.children.length - 1].cells[10].children[0];
            var oldgTot = parseFloat($gtot.innerHTML.replace(/,/g, ''));
            //alert(oldgTot);
            $RR.parentNode.children[$RR.parentNode.children.length - 1].cells[10].children[0].innerHTML = oldgTot - oldTot + $Tot;
            $RR.parentNode.children[$RR.parentNode.children.length - 1].cells[10].children[1].value = oldgTot - oldTot + $Tot;
            //$gtot.innerHTML = oldgTot - oldTot + $Totw;

            totalcalc($Tot, oldTot, $RR.cells[10].children[0], $RR.cells[10].children[1]);
            var nTot = $RR.cells[10].children[0].innerText;
            //alert(othExpVal);
            grandtotalcalc(parseFloat(nTot), parseFloat(rTot));

        }
        function totalAllowCalc(newvalue, oldvalue) {
            var $tot = document.getElementById("AllowTotal");
            var totval = parseFloat($tot.innerHTML.replace(/,/g, ''));
            $tot.innerHTML = totval - oldvalue + newvalue;
        }

        function totalDistCalc(newvalue, oldvalue) {
            var $tot = document.getElementById("DistTotal");
            var totval = parseFloat($tot.innerHTML.replace(/,/g, ''));
            $tot.innerHTML = totval - oldvalue + newvalue;
        }

        function totalFareCalc(newvalue, oldvalue) {
            var $tot = document.getElementById("FareTotal");
            var totval = parseFloat($tot.innerHTML.replace(/,/g, ''));
            $tot.innerHTML = totval - oldvalue + newvalue;
        }

        function totalcalc(newvalue, oldvalue, $tot) {
            //$tot = document.getElementById("TotalVal");
            var totval = parseFloat($tot.innerHTML.replace(/,/g, ''));
            $tot.innerHTML = totval - oldvalue + newvalue;
        }
        function grandtotalcalc(newvalue, oldvalue) {
            $grndTot = document.getElementById("grandTotalName");
            var grndVal = parseFloat($grndTot.innerHTML.replace(/,/g, ''));
            $grndTot.innerHTML = grndVal - oldvalue + newvalue;
        }

        $(document).ready(function () {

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
                            $('#btnSubmit').focus();
                        }
                    }
                }
            });
            $("input:text").on("keypress", function (e) {
                if (e.which === 32 && !this.value.length)
                    e.preventDefault();
            });

            $('#btnSubmit').click(function () {
                //alert('hi');
                var FMonth = $('#<%=monthId.ClientID%> :selected').val();
                //alert(FMonth);
                if (FMonth == "0") { alert("Select Month"); $('#monthId').focus(); return false; }
                 var wk = $('#<%=WeekId.ClientID%> :selected').val();
                if (wk == "0") { alert("Select week"); $('#WeekId').focus(); return false; }
                var FYear = $('#<%=yearID.ClientID%> :selected').val();
                if (FYear == "0") { alert("Select Year"); $('#yearID').focus(); return false; }




            });
        });
        function chknumeric_withspecial(event) {
            var regex = new RegExp("^[0-9?=.*!@#$%^&*]$");
            var key = String.fromCharCode(event.charCode ? event.which : event.charCode);
            if (!regex.test(key)) {
                event.preventDefault();
                return false;
            }

        }
        function validateQty(e) {
            var charCode;
            if (e.keyCode > 0) {
                charCode = e.which || e.keyCode;
            }
            else if (typeof (e.charCode) != "undefined") {
                charCode = e.which || e.keyCode;
            }
            if (charCode == 46 || charCode == 37)
                return true
            if (charCode > 31 && (charCode < 48 || charCode > 57))
                return false;
            return true;
        }

    </script>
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
</head>
<body class="bodycss">
    <form id="form1" runat="server" autocomplete="off">
    <div class="mainDiv" id="mainDiv" runat="server" >
    <div id="menuId" runat="server">
    <ucl:Menu ID="menu1" runat="server" /></div>
      <div id="monthyearDiv" runat="server" >
    <center>
    <table>
    <tr><td><u><font color="#800000" size=4>Expense Statement</font></u><br/><br/></td></tr>
     </table>
                   
                    <table width="30%" align="center">
     
        <tr>
        <td><asp:dropdownlist ID="monthId" runat="server"></asp:dropdownlist></td> 
         <td>
                            <asp:DropDownList ID="WeekId" runat="server">
                            <asp:ListItem Selected="false" Text="Select Week" Value="0"></asp:ListItem>
                            <asp:ListItem Selected="false" Text="1st Week" Value="1"></asp:ListItem>
                            <asp:ListItem Selected="false" Text="2nd Week" Value="2"></asp:ListItem>
                            <asp:ListItem Selected="false" Text="3rd Week" Value="3"></asp:ListItem>
                            <asp:ListItem Selected="false" Text="4th Week" Value="4"></asp:ListItem>
                            
                            </asp:DropDownList>
                        </td>
   <td><asp:DropDownList ID="yearID" runat="server"></asp:DropDownList></td>
        <td><asp:Button ID="btnSubmit" runat ="server" Text ="Go" CssClass="BUTTON" OnClientClick="return validate();" 
            onclick="btnSubmit_Click" /></td></tr>
  </table></center></div>
  <br />
  <div id="heading" runat="server" visible="false">
  <asp:HiddenField ID="sfCode" runat="server" Value="" /><asp:HiddenField ID="divCode" runat="server" Value="" />
   <table align="center" width="100%">
<tr>
<td align="left" width="25%"><asp:label Font-Bold="true" ForeColor="red" runat="server" Visible="false" id="messageId" Text=""></asp:label></td>
<td align="center" style="font-weight:bold" width="50%" ><font size="3"  face="Verdana, Arial, Helvetica, sans-serif" color="maroon"><b><u>Expense Statement For The month of <span style="background-color:yellow;color:red" id="mnthtxtId" runat="server"></span>-<span style="background-color:yellow;color:red" id="yrtxtId" runat="server"></span></u></b></font></td>
<td align="right" width="25%">&nbsp;
<font class="print" style="color:blue;cursor:pointer;font-weight:bold"><a onclick="TerritoryView(sfCode.value,divCode.value)"><b>Territory View</b></a></font>&nbsp;&nbsp;&nbsp;
<font class="print" style="color:blue;cursor:pointer;font-weight:bold"><a onclick="sfcView(sfCode.value,divCode.value)"><b>SFC View</b></a></font>&nbsp;&nbsp;&nbsp;
<asp:Button ID="btnBack" runat="server" CssClass="BUTTON" Height="25px" Width="60px" Text="Back" onClick="btnBack_Click" /></td>
</tr>
</table>
<br/>
 <table align="center" width="100%">
<tr>
<td align="left"  style="font-weight:bold;font-size:small;" id="fieldforceId" runat="server"></td>
<td align="center" style="font-weight:bold;font-size:small;" id="doj" runat="server"></td>
<td align="right" style="font-weight:bold;font-size:small;" id="empId" runat="server"></td>
</tr>
<tr>
<td align="left"  style="font-weight:bold;font-size:small;" id="DivId" runat="server"></td>
<td align="center" style="font-weight:bold;font-size:small;" id="StsId" runat="server"></td>
<td align="right" style="font-weight:bold;font-size:small;" id="Confirmdt" runat="server"></td>
</tr>
</table></div>
     <table  width="100%">
                <tbody>
                    <tr>
                        <td align="left">
                            <asp:GridView ID="grdExpMain" runat="server" Width="100%" Font-Size="8pt" 
                            HeaderStyle-BackColor="#3D717C" HeaderStyle-CssClass="mainGrid" HeaderStyle-VerticalAlign="Middle" HeaderStyle-ForeColor="black"  HorizontalAlign="Center"
                                AutoGenerateColumns="false" EmptyDataText="No Records Found" GridLines="None"
                                PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt" cellpadding="10" cellspacing="5">
                                <HeaderStyle Font-Bold="true" />
                                <PagerStyle CssClass="pgr"></PagerStyle>
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="2%">
                                        <ItemStyle BorderStyle="Solid" Width="0px" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="left">
                                        </ItemStyle>
                                         <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        <ItemTemplate>

                                            <asp:Label ID="lblSNo" SkinID="lblMand" runat="server" Text='<%# ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Date&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center">
                                        </ItemStyle>
                                         <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lbl_ADate" runat="server" Text='<%# Bind("Adate") %>'></asp:Label>
                                            <asp:HiddenField ID="adateHidden" runat="server" Value='<%# Bind("Adate1") %>' />
                                             <asp:HiddenField ID="placehdn" runat="server" Value='<%#Bind("place_of_travel") %>' />
                                            <asp:HiddenField ID="blhdn" runat="server" Value='<%#Bind("Boding_Lodging") %>' />
                                            <asp:HiddenField ID="mshdn" runat="server" Value='<%#Bind("Miscellaneous_expense") %>' />
                                            
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Day" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblDayName" runat="server" Text='<%# Bind("theDayName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Work Type" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblWorkType" runat="server" Text='<%#Eval("Worktype_Name_B")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Place of Work" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" Width="200px" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="left">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblTerrName" runat="server" Text='<%# Bind("Territory_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Allowance Type" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        <ItemTemplate><asp:Label ID="lblCat" runat="server" Text='<%# Bind("Territory_Cat") %>'></asp:Label><asp:DropDownList  onchange="onAllowTypeChange(this,'false','')" class="from" ID="AllowType" Visible="false" runat="server" AutoPostBack="false" SkinID="ddlRequired">
                                                <asp:ListItem Selected="false" Text="---Select---" Value=""></asp:ListItem>
                                                <asp:ListItem Selected="false" Text="HQ" Value="HQ"></asp:ListItem>
                                                <asp:ListItem Selected="false" Text="EX" Value="EX"></asp:ListItem>
                                                <asp:ListItem Selected="false" Text="OS" Value="OS"></asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:HiddenField ID="allowTypeHidden" runat="server" Value='<%# Bind("Territory_Cat") %>' />
                                            <asp:HiddenField ID="allowTypeHidden1" runat="server" Value='<%# Bind("catTemp") %>' />
                                            <asp:HiddenField ID="allowTypeHidden2" runat="server" Value='<%# Bind("temtyp") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    
                                     <asp:TemplateField HeaderText="Allowance (in Rs/-)" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        <ItemTemplate><asp:Label ID="lblAllw" runat="server" Text='<%# Bind("Allowance") %>'></asp:Label><asp:TextBox ID="txtAllow" width="50" visible="false" runat="server" Text='<%# Bind("Allowance") %>' onkeyup="onAllowChange(this)"></asp:TextBox><asp:HiddenField ID="allowHidden" runat="server" Value='<%# Bind("Allowance") %>' /></ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Place of Travel" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        
                                        <ItemTemplate>
                                        
                                         <table border="0" id="MT_table"  runat="server" valign="top">
<tr style="font-weight:bold">
<td class="subtblHead" align="center"><b>From</b></td>
<td class="subtblHead" align="center"><b>To</b></td>
<td class="subtblHead" align="center" nowrap="nowrap" ><b>Mode of Travel</b></td>
<td class="subtblHead" align="center"><b>fare</b></td>
<td class="subtblHead" colspan="2" align="center"><b>Add/Del</b></td></tr>
<tr>

<td><input type='text' class='textbox' name="txtfrm" id="txtfrm" onkeyup="mtChage(this)" onkeypress="AlphaNumeric_NoSpecialChars(event);" value="" size='15'/></td>
<td><input type='text' class='textbox' name="txtto" id="txtto" onkeyup="mtChage(this)" onkeypress="AlphaNumeric_NoSpecialChars(event);" value="" size='15'/></td>
 <td><asp:DropDownList  class="otherExp" ID="otherExp" onchange="mtChage(this)" runat="server" AutoPostBack="false" SkinID="ddlRequired">
  <asp:ListItem Selected="false" Text="--Select--" Value="0"></asp:ListItem>
  <asp:ListItem Text="Auto" Value="Auto"></asp:ListItem>
  <asp:ListItem Text="Train" Value="Train"></asp:ListItem>
  <asp:ListItem Text="Flight" Value="Flight"></asp:ListItem>
  <asp:ListItem Text="Cab" Value="Cab"></asp:ListItem>
  <asp:ListItem Text="Bus" Value="Bus"></asp:ListItem>
 </asp:DropDownList>
 </td>
 <td><input type='text' class='textbox' name="stxtfare" id="stxtfare" value="" onkeyup="mtCalc(this,0);mtCalcvalidate(this,0)" onkeypress="return validateQty(event);" size='1'/></td>
 
 <td>
<input type="button" id="btnadd" value=" + " class='btnSave' onclick="_AdRowByCurrElem(this)" />&nbsp
</td>
 <td>
<input type="button" value=" - " class='btnSave' onclick="DRForOthExp(this,this.parentNode.parentNode,1,'MT')"/>
</td>
<td><asp:HiddenField ID="mtHidden" runat="server" Value="0" /><asp:HiddenField ID="mtHidden1" runat="server" Value="test" /></td>
 </tr>
            </table>
                                        </ItemTemplate>
                                        
                                    </asp:TemplateField>

                                     <asp:TemplateField HeaderText="Lodging & Boarding" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        
                                        <ItemTemplate>

                                         <table border="0" id="tableId2" runat="server" clientidmode="Static" valign="top">
<tr style="font-weight:bold">
<td class="subtblHead" align="center"><b>Menu</b></td>
<td class="subtblHead" align="center"><b>Amount</b></td>
<td class="subtblHead" align="center"><b>Comments</b></td>
<td class="subtblHead" colspan="2" align="center"><b>Add/Del</b></td></tr>
<tr>
 <td><asp:DropDownList  class="otherExp1" ID="otherExp1" onchange="lbChage(this)" runat="server" AutoPostBack="false" SkinID="ddlRequired">
  <asp:ListItem Selected="false" Text="--Select--" Value="0"></asp:ListItem>
  <asp:ListItem Text="Hotel - Room Rent" Value="Hotel - Room Rent"></asp:ListItem>
  <asp:ListItem Text="Hotel - Laundry" Value="Hotel - Laundry"></asp:ListItem>
  <asp:ListItem Text="Meals - Break fast" Value="Meals - Break fast"></asp:ListItem>
  <asp:ListItem Text="Meals - Lunch" Value="Meals - Lunch"></asp:ListItem>
  <asp:ListItem Text="Meals - Snacks" Value="Meals - Snacks"></asp:ListItem>
  <asp:ListItem Text="Meals - Dinner" Value="Meals - Dinner"></asp:ListItem>
 </asp:DropDownList>
 </td>
 <td><input type='text' class='textbox' name="stxtAmt" id="stxtAmt" value="" onkeyup="lbCalc(this,0);lbCalcvalidate(this,0)" onkeypress="return validateQty(event);" size='1'/></td>
 <td><input type='text' class='textbox' name="Stxtcmts" id="Stxtcmts" onkeypress="AlphaNumeric_NoSpecialChars(event);" onkeyup="lbChage(this)" value="" size='15'/></td>
 
 <td>
<input type="button" id="btnadd" value=" + " class='btnSave' onclick="_AdRowByCurrElem(this)" />&nbsp
</td>
 <td>
<input type="button" value=" - " class='btnSave' onclick="DRForOthExp(this,this.parentNode.parentNode,1,'LB')"/>
</td>
<td><asp:HiddenField ID="lbHidden" runat="server" Value="0" /><asp:HiddenField ID="mtHidden2" runat="server" Value="test1" /></td>
 </tr>
            </table>
                                        </ItemTemplate>
                                        
                                    </asp:TemplateField>

                                     <asp:TemplateField HeaderText="Miscellaneous Expenses" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        
                                        <ItemTemplate>

                                         <table border="0" id="tableId3" runat="server" clientidmode="Static" valign="top">
<tr style="font-weight:bold">
<td class="subtblHead" align="center"><b>Description</b></td>
<td class="subtblHead" align="center"><b>Amount</b></td>
<td class="subtblHead" colspan="2" align="center"><b>Add/Del</b></td></tr>
<tr>
 <td><input type='text' class='textbox' name="stxtdes" id="Text1" onkeyup="meChage(this)" onkeypress="AlphaNumeric_NoSpecialChars(event);" value="" size='6'/></td>
  
 <td><input type='text' class='textbox' name="stxtDesamt" id="stxtAmt" value="" onkeyup="meCalc(this,0);meCalcvalidate(this,0);" onkeypress="return validateQty(event);" size='1'/></td>
 
 <td>
<input type="button" id="btnadd" value=" + " class='btnSave' onclick="_AdRowByCurrElem(this)" />&nbsp
</td>
 <td>
<input type="button" value=" - " class='btnSave' onclick="DRForOthExp(this,this.parentNode.parentNode,1,'ME')"/>
</td>
<td><asp:HiddenField ID="meHidden" runat="server" Value="0" /><asp:HiddenField ID="mtHidden3" runat="server" Value="test2" /></td>
 </tr>
            </table>
                                        </ItemTemplate>
                                        
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Total Amt</br>(in Rs/-)" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        <ItemTemplate><asp:Label ID="lblTotal" runat="server" Text='<%# Bind("Total") %>'></asp:Label>
                                            <asp:HiddenField ID="totHidden" runat="server" Value='<%# Bind("Total") %>' />
                                            <asp:HiddenField ID="mtHiddenCon" runat="server" Value="mtVal" />
                                            <asp:HiddenField ID="lbHiddenCon" runat="server" Value="lbVal" /><asp:HiddenField ID="meHiddenCon" runat="server" Value="meVal" />
                                            <asp:HiddenField ID="mtHiddenField" runat="server" Value="0" />
                                            <asp:HiddenField ID="lbHiddenField" runat="server" Value="0" />
                                            <asp:HiddenField ID="meHiddenField" runat="server" Value="0" />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                </Columns>
                                <EmptyDataRowStyle ForeColor="#9AA3A9" Height="5px" BorderColor="#9AA3A9"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>
                </tbody>
            </table>
            
            <table width="100%" align="right">
            <tr><td colspan="10">&nbsp;</td></tr>
            <tr><td colspan="10" align="right""><div id="twdys1" runat="server" Visible="false" ><font color="red">Total working Days:-<label id="Tworkdys" runat="server"></label></font></div></td></tr>
             <tr>
            <td colspan="2" >
                <div id="dvPage" runat="server" visible="false">
                    <span style="font-family: Verdana; font-size: 8pt; color: Red; font-weight: bold">Note:
                        If you have more Images for Upload, Put all the Images is one Folder and  <br /> right                       
                        click the Folder--> click "Send to" --> again click "Compressed (Zip folder)"
                        <br />
                        then all the Images are Converted to "Zip Folder"</span>
                </div>
            </td>
            </tr>

<tr>
<td width="40%" valign="top">
                 <div id="divAttach" visible="false" style="border: 1px; border-style: solid; background-color: #3D717C;
                     color: Black" runat="server">
                     <p style="text-decoration: underline; font-family: Verdana; text-align: center; font-weight: bold">
                         Scan Bill Upload
                     </p>
                     <br />
                     <p style="font-family: Verdana; text-align: center">
                         <asp:LinkButton ID="lnkAttachment" runat="server" style="display:none" Text="Click here to Upload the Bills"></asp:LinkButton>
                     </p>
                     <p style="font-family: Verdana; text-align: center">
                         <asp:Label ID="lblAttachment" runat="server" style="display:none" Font-Bold="true"></asp:Label>
                         <asp:LinkButton CssClass="print" Style="font-family: Verdana;display:none" SkinID="dfs" ID="lbFileDel"
                             runat="server" Text="Remove" OnClick="lbFileDel_Onclick"></asp:LinkButton>
                             <asp:FileUpload ID="FileUpload2" runat="server" /></p>
                     <br />
                 </div>
                   <div align="center" id="divLinkattach" visible="false" runat="server" style=" border: 1px; border-style: solid; background-color: #ffebcd;
                        color: Black; height: 50px">
                        <br />
                        <a id="aTagAttach" target="_blank" runat="server">
                            <asp:Label ID="lblViewAttach" Font-Bold="true" Font-Names="Verdana" runat="server"></asp:Label>
                        </a>
                        <br />
                    </div>
                    </td>
<td colspan="8" align="right">

                                <asp:GridView ID="otherExpGrid" runat="server" Width="40%" Font-Name="Verdana"  Font-Size="8pt" 
            HeaderStyle-BackColor="#FFEFD5"
            HeaderStyle-ForeColor="black" HorizontalAlign="Center"
                                AutoGenerateColumns="false" EmptyDataText="No Records Found" GridLines="None"
                                PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt">
                                <HeaderStyle Font-Bold="true" />
                                <PagerStyle CssClass="pgr"></PagerStyle>
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                     <asp:TemplateField HeaderText="Fixed Expenses</br>(Per day in Rs/-)" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle ></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center" Wrap="false">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        <ItemTemplate>
                                           
                                            <asp:Label ID="lblSexpName" runat="server" Text='<%# Bind("Expense_Parameter_Name") %>'></asp:Label>
                                            <asp:HiddenField ID="hdnSexpName" runat="server" Value='<%#Eval("Expense_Parameter_Code")%>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Fixed Amount" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle ></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblSexpAmnt" runat="server" Text='<%# Bind("amount") %>'></asp:Label>
                                        </ItemTemplate>
                                         </asp:TemplateField>
                                          <asp:TemplateField HeaderText="Actual Amount(Pro Rate)" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle ></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblProAmnt" runat="server" Text='<%# Bind("Pro_rate") %>'></asp:Label>
                                        </ItemTemplate>
                                         </asp:TemplateField>
                               </Columns>
                                
                                <EmptyDataRowStyle ForeColor="#9AA3A9" Height="5px" BorderColor="#9AA3A9"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                            </asp:GridView>
</td></tr>
</table>
<div id="misExp" visible="false" runat="server">
<br />
<br />
<br />
<table width="100%"  border="0">
 <tr><td  style="padding-top:10px;text-align:right;color:red; font-family:Times New Roman;font-weight:bold;font-size:30px">Grand Total : </td><td style="padding-top:10px;color:red;text-align:right;font-family:Times New Roman;font-weight:bold;font-size:30px" runat="server" id="grandTotalName">0</td></tr></table> <asp:HiddenField ID="otherExpValues" runat="server" Value="" /><asp:HiddenField ID="Othtotal" runat="server" Value="0" /><asp:HiddenField ID="distString" runat="server" Value="" /><asp:HiddenField ID="allowString" runat="server" Value="" /><asp:HiddenField ID="allowString1" runat="server" Value="" /><asp:HiddenField ID="frmTovalues" runat="server" Value="" />
<br />
<br />
  <center>
<asp:Button ID="btnDrftSave" runat="server"  CssClass="BUTTON" Width="80px" Height="25px"
    Text="Draft Save" Visible="false" OnClientClick="saveOtherExp()" OnClick="btnSaveDraft_Click" />
            <asp:Button ID="btnSave" runat="server" CssClass="BUTTON" Width="80px" Height="25px"
    Text="Send To HO" Visible="true" OnClientClick="saveOtherExp()" OnClick="btnSave_Click" />
    </center>
    </div>
    </div>

    </form>

</body>
<script language="javascript">
    function saveOtherExp() {
        //alert(document.getElementById("otherExp"));
        var otherExpRmk = document.getElementsByName("OthExpRmk");
        //alert(otherExpRmk.length);
        var otherExpVal = document.getElementsByName("OthExpVal");
        var otherExp = document.getElementsByClassName("otherExp");
        var exp = 0, val = 0;
        var remarks = "";
        for (var i = 0; i < otherExpRmk.length; i++) {
            var value = otherExp[i].options[otherExp[i].selectedIndex].value;
            var text = otherExp[i].options[otherExp[i].selectedIndex].text;

            //alert(otherExpRmk[i].value + "::" + otherExpVal[i].value + "::" + otherExp[i].value);
            if (i == 0) {
                remarks = otherExpRmk[i].value;
                val = otherExpVal[i].value;
                exp = value + "=" + text;
            }
            else {
                remarks = remarks + "," + otherExpRmk[i].value;
                val = val + "," + otherExpVal[i].value;
                exp = exp + "," + value + "=" + text;

            }

        }
        //alert(remarks + "~" + val + "~" + exp);
        document.getElementById("otherExpValues").value = remarks + "~" + val + "~" + exp;
        document.getElementById("frmTovalues").value;


    }
    function tempValcal(date, rowDist, rowFare, multp, rowNum) {
        var sVal = document.getElementById("frmTovalues").value
        sVal = sVal + '#';


        // alert(date);
        // alert("dist::"+rowDist+"Fare::"+rowFare+"mulp::"+multp+"rowNum::"+rowNum);
        var $st = sVal.indexOf(date);
        //alert(date);
        //alert(sVal);
        var placewithdis = "";
        //alert($st);
        if ($st > -1) {
            $st = $st + (date).length;
            var $et = sVal.indexOf("#", $st);
            //alert($et);
            var ori = sVal.substring($st, $et);
            // alert("before :: "+ori);
            placewithdis = sVal.substring($st, $et).split('$');
            // alert(placewithdis[rowNum-1]);

            var rowStr = placewithdis[rowNum - 1].split('~');
            // alert(rowStr);
            rowStr[2] = rowDist;
            rowStr[3] = rowFare;
            rowStr[4] = multp;
            //alert(rowStr.join('~'));
            placewithdis[rowNum - 1] = rowStr.join('~');
            var newRString = placewithdis.join('$');
            //// alert("AFter:: " + newRString);
            //alert(sVal);
            // alert(date +  ori);
            // alert(date +  newRString);
            sVal = sVal.replace(date + ori, date + newRString);
            //alert(sVal);
            document.getElementById("frmTovalues").value = sVal.substring(0, sVal.length - 2);

        }

    }
    function distTable($this) {

        var $R1 = $this.parentNode.parentNode;
        var $cR = $this.parentNode;
        var date = $R1.cells[0].children[1].value;
        var dateid = date.substring(0, 10);
        //alert($cR.children[2].value);
        // alert($cR.children[2].innerHtml);
        if ($cR.children[2].value == "+" || $cR.children[2].value == "") {
            // alert('tes');
            var sVal = document.getElementById("frmTovalues").value;
            //alert(sVal);
            sVal = sVal + '#';

            //alert(sVal);

            //var dateid = $R1.cells[0].children[0].value;
            var $st = sVal.indexOf(date);
            //alert(date);
            //alert(sVal);
            var placewithdis = "From$To$0".split('$');
            //alert($st);
            if ($st > -1) {
                $st = $st + (date).length;
                var $et = sVal.indexOf("#", $st);
                //alert($et);
                placewithdis = sVal.substring($st, $et).split('$');
                //alert(placewithdis[0]);

            }
            if (placewithdis == "") {
                $cR.children[2].style.visibility = "hidden";
                return false;
            }
            var fareTot = 0;
            var distTot = 0;
            var distances = new Array();
            distances.push(["From", "To", "Distance", "Fare"]);
            for (var i = 0; i < placewithdis.length; i++) {
                var data = placewithdis[i].split('~');
                distances.push([data[0], data[1], data[2], data[3]]);
                if (data[2] == '' || data[2] == 'undefined')
                    data[2] = 0;
                if (data[3] == '' || data[3] == 'undefined')
                    data[3] = 0;

                fareTot = fareTot + parseFloat(data[3]);
                distTot = distTot + parseFloat(data[2]);
                if (fareTot == 0 || fareTot == 'undefined')
                    fareTot = '';
                if (distTot == 0 || distTot == 'undefined')
                    distTot = '';


            }
            distances.push(["Total", "", distTot, fareTot]);
            //Create a HTML Table element.
            var table = document.getElementById(dateid);
            for (var i = 0; i < table.rows.length; ) {
                table.deleteRow(i);
            }
            //alert(table);
            //alert("distTable_" + dateid)
            //var table = document.createElement("TABLE");
            table.border = "2";

            //Get the count of columns.
            var columnCount = distances[0].length;

            //Add the header row.
            var row = table.insertRow(-1);
            for (var i = 0; i < columnCount; i++) {
                var headerCell = document.createElement("TH");
                headerCell.innerHTML = distances[0][i];
                row.appendChild(headerCell);
            }

            //Add the data rows.
            for (var i = 1; i < distances.length; i++) {
                row = table.insertRow(-1);
                for (var j = 0; j < columnCount; j++) {
                    var cell = row.insertCell(-1);
                    if (j == 2) {

                        var index = parseInt($R1.rowIndex) + "_" + parseInt(i) + "_" + parseInt(j);
                        var inputt = "<input type='text' class='textbox' name='test_";
                        inputt = inputt + index;
                        inputt = inputt + "' id='test_";
                        inputt = inputt + index;
                        inputt = inputt + "' value='" + distances[i][j] + "' onkeyup = 'onInDistChange(this,";
                        inputt = inputt + "\"" + dateid + "\",\"" + distances.length + "\"" + ")' size='5'/>";
                        // alert(inputt);
                        cell.innerHTML = inputt;

                        // "<input type='text' class='textbox' name='test_" + index + "' id='test_" + index + "' value='" + distances[i][j] + "' size='5'/>";
                    }
                    else if (j == 3) {

                        var index = parseInt($R1.rowIndex) + "_" + parseInt(i) + "_" + parseInt(j);
                        var inputt = "<input type='text' class='textbox' ReadOnly='true' name='fare_";
                        inputt = inputt + index;
                        inputt = inputt + "' id='fare_";
                        inputt = inputt + index;
                        inputt = inputt + "' value='" + distances[i][j] + "' onkeyup = 'onInFareChange(this,";
                        inputt = inputt + "\"" + dateid + "\",\"" + distances.length + "\"" + ")' size='5'/>";
                        // alert(inputt);
                        cell.innerHTML = inputt;
                        //cell.Enabled = false;
                        // "<input type='text' class='textbox' name='test_" + index + "' id='test_" + index + "' value='" + distances[i][j] + "' size='5'/>";
                    }
                    else {
                        cell.innerHTML = distances[i][j];
                    }
                }
            }
            //alert($cR.cells[0].children[1])
            $cR.children[2].value = "-";
            $cR.children[2].innerHTML = "-";

        }
        else {
            //alert('tes111');
            var table = document.getElementById(dateid);
            for (var i = 0; i < table.rows.length; ) {
                table.deleteRow(i);
            }
            $cR.children[2].value = "+";
            $cR.children[2].innerHTML = "+";

        }

    }

    function onAllowTypeChange($e, flag, type) {
        var $R;
        var allType = $e.value;
        //alert(flag+" :: "+$e);
        if (flag == 'false') {
            $R = $e.parentNode.parentNode;
        }
        else {
            $R = $e;
            allType = type;
        }
        $R.cells[4].children[1].value = allType;
        var workType = $R.cells[2].children[0].innerHTML;
        var oldAllow = parseFloat($R.cells[5].children[0].innerHTML.replace(/,/g, ''));
        var oldRowTot = parseFloat($R.cells[9].children[0].innerHTML.replace(/,/g, ''));
        var $tot = $R.parentNode.children[$R.parentNode.children.length - 1].cells[9].children[0];
        var oldTot = parseFloat($tot.innerHTML.replace(/,/g, ''));
        var $grndAllowTot = $R.parentNode.children[$R.parentNode.children.length - 1].cells[5].children[0];
        var oldGrndAllowTot = parseFloat($grndAllowTot.innerHTML.replace(/,/g, ''));
        // alert(oldRowTot +" :: "+oldTot);
        var str = document.getElementById("allowString1").value;
        var out = str.substring(str.indexOf(workType), str.length);
        var out1 = out.substring(out.indexOf("=") + 1, out.indexOf("$"));
        var allowArr = out1.split("@");
        var ex = 0, os = 0, hq;
        ex = allowArr[0];
        os = allowArr[1];
        hq = allowArr[2];
        if (allType == "EX") {
            $R.cells[5].children[0].innerHTML = ex;
            $R.cells[5].children[1].value = ex;

        }
        else if (allType == "OS" || allType == "OS-EX") {
            $R.cells[5].children[0].innerHTML = os;
            $R.cells[5].children[1].value = os;
        }
        else if (allType == "HQ") {
            $R.cells[5].children[0].innerHTML = hq;
            $R.cells[5].children[1].value = hq;
        }
        else {
            $R.cells[5].children[0].innerHTML = "0";
            $R.cells[5].children[1].value = "0";
        }
        var newAllow = parseFloat($R.cells[5].children[0].innerHTML.replace(/,/g, ''));
        //alert(oldAllow + " :: " + newAllow);
        if (isNaN(oldAllow)) oldAllow = 0;
        if (isNaN(newAllow)) newAllow = 0;
        if (isNaN(oldRowTot)) oldRowTot = 0;

        $R.cells[9].children[0].innerHTML = oldRowTot - oldAllow + newAllow;
        $R.cells[9].children[1].value = oldRowTot - oldAllow + newAllow;
        $tot.innerHTML = oldTot - oldAllow + newAllow;
        $grndAllowTot.innerHTML = oldGrndAllowTot - oldAllow + newAllow;

        $grndTot = document.getElementById("grandTotalName");
        var grndVal = parseFloat($grndTot.innerHTML.replace(/,/g, ''));
        if (isNaN(grndVal)) grndVal = 0;
        var newtotval = grndVal - oldAllow + newAllow;
        grandtotalcalc(newtotval, grndVal);
    }
    function onAllowChange($e) {
        $R = $e.parentNode.parentNode;
        var oldAllow = parseFloat($R.cells[5].children[1].value.replace(/,/g, ''));
        var oldRowTot = parseFloat($R.cells[9].children[0].innerHTML.replace(/,/g, ''));
        //alert($R.parentNode.children.length - 1);
        var $tot = $R.parentNode.children[$R.parentNode.children.length - 1].cells[9].children[0];
        var oldTot = parseFloat($tot.innerHTML.replace(/,/g, ''));
        var $grndAllowTot = $R.parentNode.children[$R.parentNode.children.length - 1].cells[5].children[0];
        var oldGrndAllowTot = parseFloat($grndAllowTot.innerHTML.replace(/,/g, ''));
        //alert(oldRowTot + " :: " + oldTot);
        var newAllow = parseFloat($R.cells[5].children[0].value.replace(/,/g, ''));
        if (isNaN(oldAllow)) oldAllow = 0;
        if (isNaN(newAllow)) newAllow = 0;
        $R.cells[5].children[1].value = newAllow;
        //alert(oldAllow + " :: " + newAllow);
        $R.cells[9].children[0].innerHTML = oldRowTot - oldAllow + newAllow;
        $R.cells[9].children[1].value = oldRowTot - oldAllow + newAllow;
        $tot.innerHTML = oldTot - oldAllow + newAllow;
        $grndAllowTot.innerHTML = oldGrndAllowTot - oldAllow + newAllow;
        $grndTot = document.getElementById("grandTotalName");
        var grndVal = parseFloat($grndTot.innerHTML.replace(/,/g, ''));
        if (isNaN(grndVal)) grndVal = 0;
        var newtotval = grndVal - oldAllow + newAllow;
        grandtotalcalc(newtotval, grndVal);
    }

    function onFareChange($e) {
        $R = $e.parentNode.parentNode;
        var oldFare = parseFloat($R.cells[8].children[1].value.replace(/,/g, ''));
        var oldRowTot = parseFloat($R.cells[9].children[0].innerHTML.replace(/,/g, ''));
        var $tot = $R.parentNode.children[$R.parentNode.children.length - 1].cells[9].children[0];
        var oldTot = parseFloat($tot.innerHTML.replace(/,/g, ''));
        var $grndFareTot = $R.parentNode.children[$R.parentNode.children.length - 1].cells[8].children[0];
        var oldGrndFareTot = parseFloat($grndFareTot.innerHTML.replace(/,/g, ''));
        // alert(oldRowTot + " :: " + oldTot);
        var newFare = parseFloat($R.cells[8].children[0].value.replace(/,/g, ''));
        if (isNaN(oldFare)) oldFare = 0;
        if (isNaN(newFare)) newFare = 0;
        //alert(newFare + " :: " + oldFare);

        $R.cells[8].children[1].value = newFare;
        $R.cells[9].children[0].innerHTML = oldRowTot - oldFare + newFare;
        $R.cells[9].children[1].value = oldRowTot - oldFare + newFare;
        $tot.innerHTML = oldTot - oldFare + newFare;
        $grndFareTot.innerHTML = oldGrndFareTot - oldFare + newFare;

        $grndTot = document.getElementById("grandTotalName");
        var grndVal = parseFloat($grndTot.innerHTML.replace(/,/g, ''));
        if (isNaN(grndVal)) grndVal = 0;
        var newtotval = grndVal - oldFare + newFare;
        grandtotalcalc(newtotval, grndVal);

    }
    function onaddExpChange($e) {
        //alert("hi123");
        $R = $e.parentNode.parentNode;
        var oldaddExp = parseFloat($R.cells[9].children[1].value.replace(/,/g, ''));
        var oldRowTot = parseFloat($R.cells[11].children[0].innerHTML.replace(/,/g, ''));
        var $tot = $R.parentNode.children[$R.parentNode.children.length - 1].cells[11].children[0];
        var oldTot = parseFloat($tot.innerHTML.replace(/,/g, ''));
        var $grndaddExpTot = $R.parentNode.children[$R.parentNode.children.length - 1].cells[9].children[0];
        var oldGrndaddExpTot = parseFloat($grndaddExpTot.innerHTML.replace(/,/g, ''));
        //alert(oldRowTot + " :: " + oldTot);
        var newaddExp = parseFloat($R.cells[9].children[0].value.replace(/,/g, ''));
        if (isNaN(oldaddExp)) oldaddExp = 0;
        if (isNaN(newaddExp)) newaddExp = 0;
        //alert(newaddExp + " :: " + oldaddExp);

        $R.cells[9].children[1].value = newaddExp;
        $R.cells[11].children[0].innerHTML = oldRowTot - oldaddExp + newaddExp;
        $R.cells[11].children[1].value = oldRowTot - oldaddExp + newaddExp;
        $tot.innerHTML = oldTot - oldaddExp + newaddExp;
        $grndaddExpTot.innerHTML = oldGrndaddExpTot - oldaddExp + newaddExp;

        $grndTot = document.getElementById("grandTotalName");
        var grndVal = parseFloat($grndTot.innerHTML.replace(/,/g, ''));
        if (isNaN(grndVal)) grndVal = 0;
        var newtotval = grndVal - oldaddExp + newaddExp;
        grandtotalcalc(newtotval, grndVal);

    }
</script>
</html>
