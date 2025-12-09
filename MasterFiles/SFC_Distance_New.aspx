<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SFC_Distance_New.aspx.cs" enableEventValidation="false"
    Inherits="MasterFiles_SFC_Distance_New" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SFC Updation</title>
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
   
    <script type="text/javascript">
        $(function () {
            var $txt = $('input[id$=txtNew]');
            var $ddl = $('select[id$=ddlFieldForce]');
            var $items = $('select[id$=ddlFieldForce] option');

            $txt.on('keyup', function () {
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
    function saveOtherExp() {
       
        var otherExp = document.getElementsByClassName("desig");
        var otherExp1 = document.getElementsByClassName("dropMode");
        var otherExp2 = document.getElementsByName("txtdistance");
        var desig = "";
        var dropMode = "";
        var txtdistance = "";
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
                val = otherExp2[i].value;
            }
            else {

                desig = desig + "," + value + "=" + text;
                dropMode = dropMode + "," + value1 + "=" + text1;
                val = val + "," + otherExp2[i].value;

            }

        }
        //alert(desig + "~" + dropMode);
        document.getElementById("otherExpValues").value = desig + "~" + dropMode + "~" + val;

    }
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
     <script type="text/javascript" language="javascript">
         $(document).ready(function () {
             $("#testImg").hide();
             $('#linkcheck').click(function () {
                 window.setTimeout(function () {
                     $("#testImg").show();
                 }, 500);
             })
         });
               
</script> 
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <div id="Divid" runat="server">
        </div>
        <center>
            <table>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblFF" runat="server" SkinID="lblMand" Text="FieldForce Name"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA"
                            Visible="false" ToolTip="Enter Text Here"></asp:TextBox>
                        <asp:LinkButton ID="linkcheck" runat="server" OnClick="linkcheck_Click">
                          <img src="../Images/Selective_Mgr.png" />
                        </asp:LinkButton>
                        <asp:DropDownList ID="ddlFieldForce" runat="server" Visible="false" SkinID="ddlRequired" Width="250px">
                            <asp:ListItem Selected="True" Text="---Select---"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired"></asp:DropDownList>
                        &nbsp
                        <asp:Button ID="btnGo" runat="server" Width="30px" Height="25px" Text="Go" CssClass="BUTTON"
                            Visible="false" OnClick="btnSubmit_Click" />
                        <asp:Button ID="btnclear" runat="server" CssClass="BUTTON" Width="40px" Height="25px" Visible="false"
                            Text="Clear" OnClick="btnClear_Click" />
                    </td>
                    <td>
                        <div id="testImg">
                            
                        </div>
                    </td>
                </tr>
            </table>
            <br />
            <br />
            <asp:Panel ID="pnl" runat="server" Visible="false">
            <table>
                <tr>
                    <td class="b" align="left" style="width: 100%; padding: 0px;" id="td1">
                        <table border="0" id="tableId" runat="server" clientidmode="Static">
                            <tr style="font-weight: bold">
                                <td class="tblHead" align="center" width="100%">
                                    <b>From Territory</b>
                                </td>
                                <td class="tblHead" align="center">
                                    <b>To Territory</b>
                                </td>
                                <td class="tblHead" align="center">
                                    <b>Distance</b>
                                </td>
                                <td class="tblHead" colspan="2" align="center">
                                    <b>Add/Del</b>
                                </td>
                            </tr>
                            <tr>
                                <td width="100%">
                                    <asp:DropDownList class="desig" ID="desig" runat="server" AutoPostBack="false" SkinID="ddlRequired">
                                       
                                    </asp:DropDownList>
                                </td>
                                <td>
                                    <asp:DropDownList class="dropMode" ID="dropMode" runat="server" AutoPostBack="false"
                                        SkinID="ddlRequired">
                                    
                                    </asp:DropDownList>
                                </td>

                                <td>
                                <asp:TextBox ID="txtdistance" class="txtdistance" name="txtdistance" runat="server" SkinID="MandTxtBox" Width="60"></asp:TextBox>
                                </td>

                                <td>
                                    <input type="button" id="btnadd" value=" + " class='btnSave' onclick="_AdRowByCurrElem(this)" />&nbsp
                                </td>
                                <td>
                                    <input type="button" value=" - " class='btnSave' onclick="DRForOthExp(this,this.parentNode.parentNode,1)" />
                                </td>
                            </tr>
                        </table>
                        <asp:HiddenField ID="otherExpValues" runat="server" Value="" />
                    </td>
                </tr>
            </table>
            <br />
            
        <asp:Button ID="btnSave" runat="server" CssClass="BUTTON" Width="70px" Height="25px"
                Text="Save" OnClientClick="saveOtherExp()" OnClick="btnSave_Click" />
            </asp:Panel>

        </center>
   
        <br />
        <center>
        </center>
    </form>
</body>
</html>
