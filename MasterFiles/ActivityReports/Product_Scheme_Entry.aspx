<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Product_Scheme_Entry.aspx.cs"
    Inherits="MasterFiles_ActivityReports_Product_Scheme_Entry" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu2" TagPrefix="ucl3" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl1" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title></title>
    <style type="text/css">
        td.stylespc {
            padding-bottom: 5px;
            padding-right: 5px;
        }
    </style>

    <script type="text/javascript">
        function onlyNumbersnw(event) {
            //            var charCode = (event.which) ? event.which : event.keyCode
            //              if (charCode > 31 && (charCode < 48 || charCode > 57))
            //            // if (charCode > 31 && (charCode < 48 || charCode > 57 || charCode > 96 || charCode < 105))
            //              
            //                return false;



            //var charCode = (event.which) ? event.which : event.keyCode
            //if (charCode == 190) {  //190 --> Dot(.)
            //    return true
            //}
            //var key = Number(event.key) //Numbers only Access
            //if (isNaN(key) || event.key === null) {
            //    console.log("is not numeric")
            //    return false;
            //}
            //else {
            //    console.log("is numeric")
            //    return true;
            //}
        }
    </script>

    <script language="javascript" type="text/javascript">

        function isNumber(ev) {
            if (ev.type === "paste" || ev.type === "drop") {
                var textContent = (ev.type === "paste" ? ev.clipboardData : ev.dataTransfer).getData('text');
                return !isNaN(textContent) && textContent.indexOf(".") === -1;
            } else if (ev.type === "keydown") {
                if (ev.ctrlKey || ev.metaKey) {
                    return true
                };
                //                var keysToAllow = [8, 46, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57];

                // return keysToAllow.indexOf(ev.keyCode) > -1;


                var charCode = (ev.which) ? ev.which : ev.keyCode
                //if (charCode = 8 || charCode == 190 || charCode > 46) {  //8-->backspace , 46--> Delete  , 190 --> Dot(.)
                //    return true
                //}

                if (charCode == 190 || charCode == 8 || charCode == 9 || charCode == 35 || charCode == 36 || charCode == 37 || charCode == 39 || charCode == 46) {
                    return true
                }
                else {

                    var key = Number(ev.key) //Numbers only Access
                    if (isNaN(key) || ev.key === null) {
                        console.log("is not numeric")
                        return false;
                    }
                    else {
                        console.log("is numeric")
                        return true;
                    }
                }
                var key = Number(ev.key)
                if (isNaN(key) || ev.key === null) {
                    console.log("is not numeric")
                    return false;
                }
                else {
                    console.log("is numeric")
                    return true;
                }
            } else {
                return true
            }
        }
    </script>


    <%--<link href="//netdna.bootstrapcdn.com/bootstrap/3.2.0/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/css/bootstrap-select.min.css" />--%>

    <link href="//netdna.bootstrapcdn.com/bootstrap/3.2.0/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/css/bootstrap-select.min.css" />


    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script type="text/javascript">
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





    <script language="javascript" type="text/javascript">

        function validateTextBox() {
            // Get The base and Child controls
            var index = 0;

            var rowscount = document.getElementById("<%= Grd_Scheme.ClientID %>").rows.length;
            var TargetBaseControl = document.getElementById('<%=this.Grd_Scheme.ClientID%>');

            var TargetChildControl1 = "txtCampBusVal";
            var TargetChildControlCheck = "txtCampBusVal";
            // Get the all the control of the type Input in the basse contrl
            var inputList = TargetBaseControl.getElementsByTagName("input");
            // loop thorught the all textboxes            


            var cnt = 0;
            var index = '';
            var index1 = '';
            var Count = 0;
            var validation = 0;
            var validationRej = 0;

            for (i = 2; i <= rowscount; i++) {
                if (i.toString().length == 1) {
                    index = cnt.toString() + i.toString();
                }
                else {
                    index = i.toString();
                }
                var chkapp = document.getElementById('Grd_Scheme_ctl' + index + '_txtCampBusVal');
                var txtAmtSpnt = document.getElementById('Grd_Scheme_ctl' + index + '_txtAmtSpnt');

                if (txtAmtSpnt.value == "") {

                    alert('Enter Spent Amt');
                    $(txtAmtSpnt).focus();
                    return false;
                }
                if (chkapp.value != "") {
                    validation = validation + 1;
                }
            }
            if (validation == 0) {
                alert('Please Enter Value');
                var chkapp = document.getElementById('Grd_Scheme_ctl02_txtCampBusVal');
                $(chkapp).focus();
                return false;
            }
        }
    </script>


        <script type="text/javascript" language="javascript">
            $(document).ready(function () {
                if ($("#chkView").is(':checked')) {
                    $("#lblMonth").css("display", "none");
                    $("#txtEffect_From").css("display", "none");
                    $("#lblMnth_To").css("display", "none");
                    $("#txtEffect_To").css("display", "none");

                    $("#lblDate").css("display", "block");
                    $("#dvDate").css("display", "block");
                }
                else {
                    $("#lblMonth").css("display", "block");
                    $("#txtEffect_From").css("display", "block");
                    $("#lblMnth_To").css("display", "block");
                    $("#txtEffect_To").css("display", "block");

                    $("#lblDate").css("display", "none");
                    $("#dvDate").css("display", "none");
                }
            });
            $(document).on('change', '#chkView', function () {
                //debugger;
                if ($(this).prop('checked')) {
                    $("#lblMonth").css("display", "none");
                    $("#txtEffect_From").css("display", "none");
                    $("#lblMnth_To").css("display", "none");
                    $("#txtEffect_To").css("display", "none");

                    $("#lblDate").css("display", "block");
                    $("#dvDate").css("display", "block");
                } else {
                    $("#lblMonth").css("display", "block");
                    $("#txtEffect_From").css("display", "block");
                    $("#lblMnth_To").css("display", "block");
                    $("#txtEffect_To").css("display", "block");

                    $("#lblDate").css("display", "none");
                    $("#dvDate").css("display", "none");
                }
            });

            $("#rbtnBased").change(function () {
                //var ddlVal = $("#rbtnBased").val();
                var ddlVal = $("input[name='rbtnBased']:checked").val();
                if ($("#chkView").is(':checked')) {
                    $("#lblMonth").css("display", "none");
                    $("#txtEffect_From").css("display", "none");
                    $("#lblMnth_To").css("display", "none");
                    $("#txtEffect_To").css("display", "none");

                    $("#lblDate").css("display", "block");
                    $("#dvDate").css("display", "block");
                }
                else {
                    $("#lblMonth").css("display", "block");
                    $("#txtEffect_From").css("display", "block");
                    $("#lblMnth_To").css("display", "block");
                    $("#txtEffect_To").css("display", "block");

                    $("#lblDate").css("display", "none");
                    $("#dvDate").css("display", "none");
                }
            });

            $("#ddlState").change(function () {
                var ddlVal = $("#ddlState").val();

                if ($("#chkView").is(':checked')) {
                    $("#lblMonth").css("display", "none");
                    $("#txtEffect_From").css("display", "none");
                    $("#lblMnth_To").css("display", "none");
                    $("#txtEffect_To").css("display", "none");

                    $("#lblDate").css("display", "block");
                    $("#dvDate").css("display", "block");
                }
                else {
                    $("#lblMonth").css("display", "block");
                    $("#txtEffect_From").css("display", "block");
                    $("#lblMnth_To").css("display", "block");
                    $("#txtEffect_To").css("display", "block");

                    $("#lblDate").css("display", "none");
                    $("#dvDate").css("display", "none");
                }
            });
    </script>



    <script src="https://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.7.js" type="text/javascript"></script>
    <script src="https://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/jquery-ui.js" type="text/javascript"></script>
    <link href="https://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/themes/humanity/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript" language="javascript">
        var today = new Date();
        var lastDate = new Date(today.getFullYear(), today.getMonth(0) - 1, 31);
        var year = today.getFullYear() - 1;


        var dd = today.getDate();
        var mm = today.getMonth() + 01; //January is 0!
        var yyyy = today.getFullYear();

        var j = jQuery.noConflict();
        j(document).ready(function () {
            j('.DOBDate').datepicker
            ({
                minDate: dd + '/' + mm + '/' + yyyy,
                //                minDate: new Date(year, 11, 1),
                //                maxDate: new Date(year, 11, 31),

                dateFormat: 'dd/mm/yy'
                //                yearRange: "2010:2017",
            });

            j('.DOBfROMDate').datepicker
            ({
                //                                minDate: new Date(year, 11, 1),
                //                                maxDate: new Date(year, 11, 31),

                dateFormat: 'dd/mm/yy'
                //                yearRange: "2010:2017",
            });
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
                        <td align="center" style="color: #8A2EE6; font-family: Verdana; font-weight: bold; text-transform: capitalize; font-size: 14px; text-align: center;">
                            <asp:Label ID="lblHead" runat="server" Text="Product Scheme - Entry" Font-Underline="True"
                                Font-Bold="True"></asp:Label>
                        </td>
                    </tr>
                </table>
                <br />
            </center>

            <center>
                <table>
                    <tr>
                        <td align="center">
                            <asp:RadioButtonList ID="rbtnBased" RepeatDirection="Horizontal" runat="server" AutoPostBack="true" OnSelectedIndexChanged="rbtnBased_SelectedIndexChanged">
                                <asp:ListItem Value="P" Selected="True" Text=" Primary&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                                <asp:ListItem Value="S" Text=" Secondary&nbsp;&nbsp;&nbsp;"></asp:ListItem>
                            </asp:RadioButtonList>
                        </td>
                    </tr>
                </table>
                <br />
            </center>

            <center>
                <table>

                    <tr>
                        <td align="left" style="padding-bottom: 10px; padding-right: 10px;">
                            <asp:Label ID="lblstate" runat="server" Text="State Name" SkinID="lblMand"></asp:Label>
                        </td>

                        <td align="left" style="padding-bottom: 10px; padding-right: 10px;">
                            <div id="dvState" class="row-fluid">
                                <asp:DropDownList ID="ddlState" data-live-search="true" class="selectpicker" runat="server" SkinID="ddlRequired" Width="250px" AutoPostBack="true" OnSelectedIndexChanged="ddlState_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                        </td>
                    </tr>

                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblMonth" runat="server" Text="Effective From " SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:TextBox ID="txtEffect_From" runat="server" SkinID="MandTxtBox" CssClass="DOBfROMDate"
                                onkeypress="Calendar_enter(event);" onfocus="this.style.backgroundColor='#E0EE9D'"
                                onblur="this.style.backgroundColor='White'" TabIndex="6"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblMnth_To" runat="server" Text="Effective To " SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:TextBox ID="txtEffect_To" runat="server" SkinID="MandTxtBox" CssClass="DOBfROMDate"
                                onkeypress="Calendar_enter(event);" onfocus="this.style.backgroundColor='#E0EE9D'"
                                onblur="this.style.backgroundColor='White'" TabIndex="6"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" style="padding-bottom: 10px; padding-right: 10px;">
                            <asp:Label ID="lblDate" runat="server" Text="Select Date" SkinID="lblMand"></asp:Label>
                        </td>

                        <td align="left" style="padding-bottom: 10px; padding-right: 10px;">
                            <div id="dvDate" class="row-fluid">
                                <asp:DropDownList ID="ddlDate" data-live-search="true" class="selectpicker" runat="server" SkinID="ddlRequired" Width="250px">
                                </asp:DropDownList>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:CheckBox ID="chkView" Text="Edit" runat="server" />
                        </td>
                    </tr>
                    <tr align="center">
                        <td colspan="4" align="center">
                            <asp:Button ID="btnGo" runat="server" Text="Go" Width="30px" Height="25px" CssClass="BUTTON"
                                OnClick="btnGo_Click" />&nbsp;
                     
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <br />
                        </td>
                    </tr>
                </table>
            </center>
            <br />
            <center>
                <table style="width: 1300px; padding-top: 30px; margin-left: auto; margin-right: auto">
                    <tr>
                        <td style="padding: 10px">
                            <asp:GridView ID="Grd_Scheme" runat="server" Width="90%" HorizontalAlign="Center"
                                AutoGenerateColumns="False" AllowSorting="true" EmptyDataText="No Records Found"
                                CssClass="mGridImg" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt">
                                <HeaderStyle Font-Bold="False" />
                                <PagerStyle CssClass="pgr"></PagerStyle>
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Trans_Slno" HeaderStyle-HorizontalAlign="Center" HeaderStyle-ForeColor="White" Visible="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSl_No" runat="server" Text='<%# Bind("Sl_No") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Product Code" HeaderStyle-HorizontalAlign="Center" HeaderStyle-ForeColor="White" Visible="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProd_Code" runat="server" Text='<%# Bind("Product_Code_SlNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Product Name" HeaderStyle-ForeColor="White" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProd_Name" runat="server" Text='<%# Bind("Product_Detail_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Pack" HeaderStyle-ForeColor="White" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPack" runat="server" Text='<%# Bind("Product_Sale_Unit") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>



                                    <asp:TemplateField HeaderText="Rate " HeaderStyle-ForeColor="White" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="center">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtRate" runat="server" Width="120px" onkeypress="return onlyNumbersnw(event)"
                                                MaxLength="7" onpaste="return isNumber(event)" onkeydown="return isNumber(event)"
                                                ondrop="return isNumber(event)" rel="<%# Container.DataItemIndex  %>"
                                                Text='<%# Bind("Product_Rate") %>'></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Discount(%) " HeaderStyle-ForeColor="White" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="center">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtDiscount" runat="server" Width="120px" onkeypress="return onlyNumbersnw(event)"
                                                MaxLength="7" onpaste="return isNumber(event)" onkeydown="return isNumber(event)"
                                                ondrop="return isNumber(event)" rel="<%# Container.DataItemIndex  %>"
                                                Text='<%# Bind("Discount_Percentage") %>'></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Scheme Fixation" HeaderStyle-ForeColor="White" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="center">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtSchem_Fixa" runat="server" Width="120px" onkeypress="return onlyNumbersnw(event)"
                                                MaxLength="7" onpaste="return isNumber(event)" onkeydown="return isNumber(event)"
                                                ondrop="return isNumber(event)" onkeyup="FetchData(this)" rel="<%# Container.DataItemIndex  %>"
                                                Text='<%# Bind("Scheme_Qty_Fixation") %>'></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Scheme Qty" HeaderStyle-ForeColor="White" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="center">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtSchem_Qty" runat="server" Width="120px" onkeypress="return onlyNumbersnw(event)"
                                                MaxLength="7" onpaste="return isNumber(event)" onkeydown="return isNumber(event)"
                                                ondrop="return isNumber(event)" onkeyup="FetchData(this)" rel="<%# Container.DataItemIndex  %>"
                                                Text='<%# Bind("Scheme_Qty") %>'></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>


                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>

                </table>
            </center>
            <center>

                <asp:Button ID="btnSubmit" runat="server" Text="Save" CssClass="BUTTON" Width="100px"
                    Height="25px" OnClick="btnSave_Click" Visible="false" OnClientClick="javascript:return validateTextBox();" />
            </center>
            <div class="div_fixed">
                <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="BUTTON" Width="100px"
                    Height="25px" OnClick="btnSave_Click" OnClientClick="javascript:return validateTextBox();"
                    Visible="false" />
            </div>


            <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
            <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.2/js/bootstrap.min.js"></script>
            <script src="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/js/bootstrap-select.min.js"></script>
    </form>
</body>
</html>
