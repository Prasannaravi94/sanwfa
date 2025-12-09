<%@ Page Language="C#" AutoEventWireup="true" CodeFile="RCPA_View.aspx.cs" Inherits="MasterFiles_RCPA_View" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>RCPA View</title>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
    <script type="text/javascript">
        var popUpObj;

        function showModalPopUp() {
            popUpObj = window.open("rptRCPAView.aspx?sf_Code=" + sf_Code + "&sf_Code_Name=" + sf_Code_Name + "&selValues=" + selValues,
                                    "ModalPopUp",
                                    "directories = 0," +
                                    "titlebar = 0," +
                                    "toolbar=no," +
                                    "scrollbars=yes," +
                                    "location=no," +
                                    "statusbar=no," +
                                    "menubar=no," +
                                    "addressbar=no," +
                                    "resizable=yes," +
                                    "width=800," +
                                    "height=600," +
                                    "left = 0," +
                                    "top=0"
                                    );
            popUpObj.focus();
        }
    </script>
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript" language="javascript">
        $(document).ready(function () {

            $("#testImg").hide();
            $('#linkcheck').click(function () {
                window.setTimeout(function () {
                    $("#testImg").show();
                }, 500);
            });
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
            $('#btnSubmit').click(function () {
                sf_Code = document.getElementById("ddlFieldForce").value;
                sf_Code_Name = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                var st = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (st == "---Select---") { alert("Select Field Force Name."); $('ddlFieldForce').focus(); return false; }
                var group = $('#<%=cblProductList.ClientID%> input:checked');
                var hasChecked = false;
                for (var i = 0; i < group.length; i++) {
                    if (group[i].checked)
                        hasChecked = true;
                    break;
                }
                if (hasChecked == false) {
                    alert("Select Product Name"); $('cblProductList').focus(); return false;
                }

                selValues = "";
                var ChkboxList1Ctl = document.getElementById("cblProductList");
                var itemarr = document.getElementById("cblProductList").getElementsByTagName("span");
                var ChkboxList1Arr = document.getElementById("cblProductList").getElementsByTagName("input");

                if (ChkboxList1Arr != null) {
                    for (var i = 0; i < ChkboxList1Arr.length; i++) {
                        if (ChkboxList1Arr[i].checked)
                            selValues += "'" + itemarr[i].getAttribute("dvalue") + "'" + ",";
                    }
                    if (selValues.length > 0)
                        selValues = selValues.substr(0, selValues.length - 1);
                }
                if (sf_Code != '' && sf_Code != 0 && sf_Code_Name != '' && selValues != '') {
                    showModalPopUp(sf_Code, sf_Code_Name, selValues);
                }
            });
        });
    </script>
    <script type="text/javascript">
        function showLoader(loaderType) {

            if (loaderType == "Search1") {
                document.getElementById("loaderSearchddlSFCode").style.display = '';
            }
        }

        $(function () {
            var $txt = $('input[id$=txtNew]');
            var $ddl = $('select[id$=ddlFieldForce]');
            var $items = $('select[id$=ddlFieldForce] option');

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
    <style type="text/css">
        .chkChoice input[type="checkbox"]
        {
            margin-right: 5px;
            margin-top: 10px;
        }

        .chkChoice td
        {
            padding-left: 5px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <ucl:Menu ID="menu1" runat="server" />
            <br />
            <center>
                <table>
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblFF" runat="server" Text="FieldForce Name" SkinID="lblMand"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA" Visible="false"
                                ToolTip="Enter Text Here" AutoPostBack="true" OnTextChanged="txtNew_TextChanged" onkeypress="showLoader('Search1')" ></asp:TextBox>
                            <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired" onchange="showLoader('Search1')"
                                OnSelectedIndexChanged="ddlFieldForce_SelectedIndexChanged" AutoPostBack="true"
                                Visible="false" Width="300px">
                            </asp:DropDownList>                            
                        </td>
                        <td>
                            <asp:LinkButton ID="linkcheck" runat="server" OnClick="linkcheck_Click">
                            <img src="/../Images/Selective_Mgr.png" />
                            </asp:LinkButton>
                        </td>
                        <td>
                            <img src="../../Images/ajaxRoundLoader.gif" style="display: none;" id="loaderSearchddlSFCode" />
                        </td>
                        <td>
                            <div id="testImg">
                                <img id="Img1" alt="" src="~/Images/loading/loading19.gif" style="height: 20px;" runat="server" /><span
                                    style="font-family: Verdana; color: Red; font-weight: bold;">Loading Please Wait...</span>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <br />
                        </td>
                    </tr>
                </table>
            </center>
            <center>
                <div id="Product" runat="server" visible="false">
                    <table width="85%">
                        <tr height="30" bgcolor="lightblue">
                            <td align="center" colspan="4">
                                <b class="subheading"><font color="blue">Select Product Name</font></b>
                            </td>
                        </tr>
                    </table>
                    <table width="85%">
                        <tr height="30">
                            <asp:CheckBoxList ID="cblProductList" Width="85%" Font-Size="8pt" runat="server"
                                RepeatColumns="4" DataTextField="Ch_Name" DataValueField="Ch_Code" CssClass="chkChoice">
                            </asp:CheckBoxList>
                        </tr>
                    </table>
                    <table width="85%">
                        <tr height="30" bgcolor="lightblue">
                            <td align="center" colspan="4"></td>
                        </tr>
                    </table>
                    <br />
                    <table width="85%">
                        <tr height="30">
                            <td>
                                <br />
                            </td>
                            <td align="center">
                                <asp:Button ID="btnSubmit" runat="server" Text="View" CssClass="BUTTON"
                                    Width="70px" Height="25px" />
                                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="BUTTON" OnClick="btnClear_Click"
                                    Width="70px" Height="25px" />
                            </td>
                        </tr>
                    </table>
                </div>
            </center>
        </div>
    </form>
</body>
</html>
