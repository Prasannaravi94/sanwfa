<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ProductMap_Statewise.aspx.cs"
    Inherits="MasterFiles_ProductMap_Statewise" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>State Wise - Product Map</title>
    <link href="../css/style.css" rel="stylesheet" type="text/css" />
    <meta charset="UTF-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <script type="text/javascript" src="//ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
 
    <script type="text/javascript">
        $(document).ready(function () {
            $("[src*=plus]").live("click", function () {
                if ($(this).closest("tr").next().css('display') == "table-row") {
                    $(this).closest("tr").after("<tr class='camps'><td></td><td colspan = '1000'>" + $(this).next().html() + "</td></tr>")
                    $(this).next().remove();
                } else
                    $(this).closest("tr").next().css('display', 'table-row');
                $(this).attr("src", "../../../Images/minus.png");
            });
            $("[src*=minus]").live("click", function () {
                $(this).attr("src", "../../../Images/plus.png");
                $(this).closest("tr").next().css('display', 'none');
            });
        });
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
        .textalign
        {
            text-align: center;
            font-weight: bold;
        }
        
        .mycheckbox input[type="checkbox"]
        {
            margin-right: 7px;
        }
        
               /* Base for label styling */
        
        [type="checkbox"]:not(:checked), [type="checkbox"]:checked
        {
            position: absolute;
            left: -9999px;
        }
        [type="checkbox"]:not(:checked) + label, [type="checkbox"]:checked + label
        {
            position: relative;
            padding-left: 20px;
            cursor: pointer;
        }
        
        /* checkbox aspect */
        [type="checkbox"]:not(:checked) + label:before, [type="checkbox"]:checked + label:before
        {
            content: '';
            position: absolute;
            left: 0;
            top: 2px;
            width: 13px;
            height: 13px;
            border: 1px solid #aaa;
            background: #f8f8f8;
            border-radius: 3px;
            box-shadow: inset 0 1px 3px rgba(0,0,0,.3);
        }
        /* checked mark aspect */
        [type="checkbox"]:not(:checked) + label:after, [type="checkbox"]:checked + label:after
        {
            content: '✔';
            position: absolute;
            top: 2px;
            left: 3px;
            font-size: 14px;
            line-height: 0.8;
            color:#17ad0f;
            transition: all .2s;
        }
        /* checked mark aspect changes */
        [type="checkbox"]:not(:checked) + label:after
        {
            opacity: 0;
            transform: scale(0);
        }
        [type="checkbox"]:checked + label:after
        {
            opacity: 1;
            transform: scale(1);
        }
        /* disabled checkbox */
        [type="checkbox"]:disabled:not(:checked) + label:before, [type="checkbox"]:disabled:checked + label:before
        {
            box-shadow: none;
            border-color: #bbb;
            background-color: #ddd;
        }
        [type="checkbox"]:disabled:checked + label:after
        {
            color: #999;
        }
        [type="checkbox"]:disabled + label
        {
            color: #aaa;
        }
        /* accessibility */
        [type="checkbox"]:checked:focus + label:before, [type="checkbox"]:not(:checked):focus + label:before
        {
            border: 1px dotted blue;
        }
        
        /* hover style just for information */
        label:hover:before
        {
            border: 1px solid #4778d9 !important;
        }
        
        
        
        
    </style>
    <script type="text/javascript" src="//ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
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
    <script type="text/javascript">

        function confirm_Save() {

            if (confirm('Do you want to Tag the Product?')) {
                if (confirm('Are you sure?')) {
                    ShowProgress();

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
    <script type="text/javascript">
        $(document).ready(function () {
            //   $('input:text:first').focus();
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
            $('#btnGo').click(function () {

                var type = $('#<%=ddlStateProduct.ClientID%> :selected').text();
                var SubDiv = $('#<%=ddlSubDivision1.ClientID%> :selected').text();

                if (type == "---Select---") {

                    var txt = "Please Select State";
                    createCustomAlert(txt);
                    // alert("");
                    $('#ddlStateProduct').focus();
                    return false;
                }
                else if (SubDiv == "---Select---") {

                    var txt = "Please Select SubDivision";
                    createCustomAlert(txt);

                    $('#ddlSubDivision1').focus();
                    return false;
                }
            });
        });
    </script>
    <script type="text/javascript">
        $(function () {
            $("[id*=chkHeaderProduct]").click(function () {
                if ($(this).is(":checked")) {
                    $("[id*=DataList1] [id*=chkCatName]").attr("checked", "checked");


                }
                else {

                    var list = document.getElementById("<%=DataList1.ClientID%>");
                    var chklist = list.getElementsByTagName("input");
                    for (var i = 0; i < chklist.length; i++) {
                        if (chklist[i].type == "checkbox") {

                            var isChecked = $(chklist).prop("checked");

                            var text = $(chklist[i]).closest("td").find("label").html();

                            color = $(chklist[i]).closest("td").find("label").css('color');

                            //if (color == "rgb(255, 0, 0)") {

                            //    if (isChecked) {
                            //        chklist[i].checked = true;
                            //    }

                            //}
                            //else {
                                chklist[i].checked = false;
                            //}



                        }

                    }


                }
            });
            $("[id*=DataList1] [id*=chkCatName]").click(function () {



                if ($("[id*=DataList1] [id*=chkCatName]").length == $("[id*=DataList1] [id*=chkCatName]:checked").length) {
                    $("[id*=chkHeaderProduct]").attr("checked", "checked");
                }
                else {
                    $("[id*=chkHeaderProduct]").removeAttr("checked", "checked");
                }
            });
        });

       

    </script>
    <script type="text/javascript" language="javascript">
        function CheckBoxSelectionValidation() {
            var count = 0;
            var objgridview = document.getElementById('<%= DataList1.ClientID %>');

            for (var i = 0; i < objgridview.getElementsByTagName("input").length; i++) {

                var chknode = objgridview.getElementsByTagName("input")[i];

                if (chknode != null && chknode.type == "checkbox" && chknode.checked) {
                    count = count + 1;
                }
            }

            if (count == 0) {
                var txt = "Please select atleast one checkbox.";
                createCustomAlert(txt);

                return false;
            }
            else {
                return true;
            }
        }

    </script>
    <link href="../JScript/AlertCSS.css" rel="stylesheet" type="text/css" />
    <script src="../JScript/ValidationAlertJs.js" type="text/javascript"></script>
    <link href="../JScript/css/buttons/buttons.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
    <div style="height: 100%">
        <ucl:Menu ID="menu1" runat="server" />
        <br />
        <center>
            <table align="center">
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblStateProduct" runat="server" Text="Select State" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left">
                        <asp:DropDownList ID="ddlStateProduct" runat="server" SkinID="ddlRequired" Height="24px"
                            Width="170px">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblSubDivision" runat="server" Text="Select SubDivision" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left">
                        <asp:DropDownList ID="ddlSubDivision1" runat="server" SkinID="ddlRequired" Height="24px"
                            Width="170px">
                        </asp:DropDownList>
                    </td>
                </tr>
            </table>
            <br />
            <div style="margin-left: 7%">
                <asp:Button ID="btnGo" Text="GO" CssClass="BUTTON" Width="60px" Height="28px" runat="server"
                    OnClick="btnGo_Click" />
                <asp:Button ID="btnclr" runat="server" OnClick="btnclr_Click" Text="Clear" CssClass="BUTTON"
                    Width="60px" Height="28px"></asp:Button>
            </div>
            <br />
            <div>
            </div>
            <table width="100%">
                <tr>
                    <td align="center">
                        <asp:Label ID="lblSelect" Text="Select the Product" Font-Bold="true" runat="server"
                            ForeColor="#A52A2A" Font-Size="Medium" Font-Underline="true" Visible="false"></asp:Label>
                    </td>
                </tr>
            </table>
            <div>
                <asp:CheckBox ID="chkHeaderProduct" runat="server" Text="Select All" Style="margin-right: 70%;
                    color: Black; font-weight: bold; font-family: Arial; font-size: 14px" />
            </div>
            <br />
            <table align="center" border="1" cellpadding="1" cellspacing="1" style="border-collapse: collapse;">
                <tbody>
                    <tr>
                        <td align="center">
                            <asp:DataList ID="DataList1" class="responsive" Font-Size="9pt" HeaderStyle-BackColor="#666699"
                                Width="100%" runat="server" RepeatDirection="Vertical" RepeatColumns="3">
                                <HeaderStyle ForeColor="White" Height="30px" />
                                <HeaderTemplate>
                                    <div style="height: 30px; width: 100%">
                                        <div style="width: 33%; float: left; height: 30px;">
                                            <table style="width: 100%">
                                                <tr>
                                                    <td style="min-width:65px;max-width:75px">
                                                    <asp:Label ID="lblsln" runat="server" Font-Bold="true" Text="SL No"></asp:Label>
                                                    </td>
                                                    <td style="min-width:260px;max-width:310px">
                                                        <asp:Label ID="lblDocVisit" Text="Product Name" Font-Bold="true" runat="server"></asp:Label>
                                                    </td>
                                                    <td style="min-width:65px;max-width:75px">
                                                        <asp:Label ID="lblunit" Text="Pack" Font-Bold="true" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                            </table>
                                          
                                        </div>
                                        <div style="width: 33%; float: left; height: 30px;">
                                          
                                            <table style="width: 100%">
                                                <tr>
                                                    <td style="min-width:65px;max-width:75px">
                                                        <asp:Label ID="Label1" runat="server" Font-Bold="true" Text="SL No"></asp:Label>
                                                    </td>
                                                    <td style="min-width:260px;max-width:310px">
                                                        <asp:Label ID="Label2" Text="Product Name" Font-Bold="true" runat="server"></asp:Label>
                                                    </td>
                                                    <td style="min-width:65px;max-width:75px">
                                                        <asp:Label ID="Label3" Text="Pack" Font-Bold="true" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>
                                        <div style="width: 33%; float: left; height: 30px;">
                                          
                                            <table style="width: 100%">
                                                <tr>
                                                    <td style="min-width:65px;max-width:75px">
                                                        <asp:Label ID="Label4" runat="server" Font-Bold="true" Text="SL No"></asp:Label>
                                                    </td>
                                                    <td style="min-width:260px;max-width:310px">
                                                        <asp:Label ID="Label5" Text="Product Name" Font-Bold="true" runat="server"></asp:Label>
                                                    </td>
                                                    <td style="min-width:65px;max-width:75px">
                                                        <asp:Label ID="Label6" Text="Pack" Font-Bold="true" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>
                                    </div>
                                </HeaderTemplate>
                                <ItemStyle BackColor="White" ForeColor="Black" BorderWidth="1px" />
                                <AlternatingItemStyle />
                                <ItemStyle />
                                <ItemTemplate>
                                    <b></b>
                                    <div style="height: 30px; width: 100%">
                                     
                                        <table>
                                            <tr style="width: 100%; border: 1px solid black">
                                                <td style="min-width:65px;max-width:75px">
                                                    <asp:Label ID="lblSLNO" runat="server" Text='<%# Container.ItemIndex+1 %>'></asp:Label>
                                                </td>
                                                <td>
                                                    <asp:Label ID="lblPrdCode" runat="server" Text='<%#Eval("Product_Code_SlNo")%>' Visible="false"></asp:Label>
                                                </td>
                                                <td style="min-width:260px;max-width:310px">
                                                    <asp:CheckBox ID="chkCatName" Font-Names="Calibri" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "Product_Detail_Name")%>' />
                                                    <td style="min-width:65px;max-width:75px">
                                                        <asp:Label ID="lblprd_sale" runat="server" Text='<%#Eval("Product_Sale_Unit")%>'></asp:Label>
                                                    </td>
                                            </tr>
                                        </table>
                                    </div>
                                </ItemTemplate>
                            </asp:DataList>
                        </td>
                    </tr>
                </tbody>
            </table>
        </center>
        <br />
        <br />
        <center>
            <asp:Button ID="btnSubmit" runat="server" Text="Save" CssClass="BUTTON" Width="60px"
                Height="28px" Visible="false" OnClick="btnSubmit_Click" />
        </center>
    </div>
    </form>
</body>
</html>
