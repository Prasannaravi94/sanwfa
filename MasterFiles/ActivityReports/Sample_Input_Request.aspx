<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Sample_Input_Request.aspx.cs"
    Inherits="MasterFiles_ActivityReports_Sample_Input_Request" %>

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

        function isNumberKey(evt) {


            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                return false;
            }
            else {
                var name = $("#txtRate").val();

                var str = String.fromCharCode(charCode);
                if (parseInt(str) <= 60) {
                    return true;
                }
                else {
                    return false;
                }
            }
        }

        function FetchData_Grd(button) {
            // Get The base and Child controls

            var index = 0;


            var rowData = button.parentNode.parentNode;
            var rowIndex = (rowData.rowIndex) + 1;


            var rowscount = document.getElementById("<%= Grd_Samp_inp.ClientID %>").rows.length;
            var TargetBaseControl = document.getElementById('<%=this.Grd_Samp_inp.ClientID%>');

            // Get the all the control of the type Input in the basse contrl
            var inputList = TargetBaseControl.getElementsByTagName("input");
            // loop thorught the all textboxes

            var cnt = 0;
            var index = '';
            var cnt_Rate = 0;
            for (i = 2; i <= rowscount; i++) {
                if (i.toString().length == 1) {
                    index = cnt.toString() + i.toString();
                }
                else {
                    index = i.toString();
                }
                var txtRate = document.getElementById('Grd_Samp_inp_ctl' + index + '_txtRate');
                if (txtRate.value != "") {
                    cnt_Rate = parseInt(cnt_Rate) + parseInt(txtRate.value);

                    //if (parseInt(txtRate.value) <= 60) {
                    //}
                    //else {
                    //    document.getElementById("Grd_Samp_inp_ctl" + index + "_txtRate").value = "";
                    //}
                }
                $("#TxtQty_Tot").val(cnt_Rate);
            }

            if (cnt_Rate > 60) {
                alert("Only 60 qty in total can be allowed");

                if (rowIndex > 9) {
                    document.getElementById('Grd_Samp_inp_ctl' + rowIndex + '_txtRate').value = "";
                }
                else {
                    document.getElementById('Grd_Samp_inp_ctl0' + rowIndex + '_txtRate').value = "";
                }

                return false;
            }
            else if (cnt_Rate < 1) {
                alert('Please Enter Qty');
                return false;
            }
        }


        function FetchData() {
            // Get The base and Child controls


            var index = 0;

            var rowscount = document.getElementById("<%= Grd_Samp_inp.ClientID %>").rows.length;
            var TargetBaseControl = document.getElementById('<%=this.Grd_Samp_inp.ClientID%>');

            // Get the all the control of the type Input in the basse contrl
            var inputList = TargetBaseControl.getElementsByTagName("input");
            // loop thorught the all textboxes

            var cnt = 0;
            var index = '';
            var cnt_Rate = 0;
            for (i = 2; i <= rowscount; i++) {
                if (i.toString().length == 1) {
                    index = cnt.toString() + i.toString();
                }
                else {
                    index = i.toString();
                }
                var txtRate = document.getElementById('Grd_Samp_inp_ctl' + index + '_txtRate');
                if (txtRate.value != "") {
                    cnt_Rate = parseInt(cnt_Rate) + parseInt(txtRate.value);

                    //if (parseInt(txtRate.value) <= 60) {
                    //}
                    //else {
                    //    document.getElementById("Grd_Samp_inp_ctl" + index + "_txtRate").value = "";
                    //}
                }
                $("#TxtQty_Tot").val(cnt_Rate);
            }

            if (cnt_Rate > 60) {
                alert("Only 60 qty in total can be allowed");
                document.getElementById('Grd_Samp_inp_ctl' + index + '_txtRate').value = "";
                return false;
            }
            else if (cnt_Rate < 1) {
                alert('Please Enter Qty');
                return false;
            }
        }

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

    <script type="text/javascript">
        $(document).ready(function () {
            function blinker() {
                $('.blink_me').fadeOut(500);
                $('.blink_me').fadeIn(500);
            }
            setInterval(blinker, 1000);
        });
    </script>

    <script src="http://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.7.js" type="text/javascript"></script>
    <script src="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/jquery-ui.js" type="text/javascript"></script>
    <link href="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/themes/humanity/jquery-ui.css"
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
                            <asp:Label ID="lblHead" runat="server" Text="Sample/Input Request Form" Font-Underline="True"
                                Font-Bold="True"></asp:Label>
                        </td>
                    </tr>
                </table>
                <br />
            </center>

            <center>
                <table>
                    <tr>
                        <td align="left" style="padding-bottom: 5px; padding-right: 5px;">
                            <asp:Label ID="Label3" runat="server" Text="Mode " SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" style="padding-bottom: 5px; padding-right: 5px;">
                            <div id="Div1" class="row-fluid">
                                <asp:DropDownList ID="ddlMode" data-live-search="true" class="selectpicker" runat="server" SkinID="ddlRequired" Width="250px" AutoPostBack="true" OnSelectedIndexChanged="ddlMonth_SelectedIndexChanged">
                                    <asp:ListItem Value="S" Text="Sample"></asp:ListItem>
                                    <asp:ListItem Value="I" Text="Input"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" style="padding-bottom: 5px; padding-right: 5px;">
                            <asp:Label ID="lblstate" runat="server" Text="FieldForce Name" SkinID="lblMand"></asp:Label>
                        </td>

                        <td align="left" style="padding-bottom: 5px; padding-right: 5px;">
                            <div id="dvState" class="row-fluid">
                                <asp:DropDownList ID="ddlFieldForce" data-live-search="true" class="selectpicker" runat="server" SkinID="ddlRequired" Width="250px">
                                </asp:DropDownList>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" style="padding-bottom: 5px; padding-right: 5px;">
                            <asp:Label ID="Label1" runat="server" SkinID="lblMand" Text="Month"></asp:Label>
                        </td>
                        <td align="left" style="padding-bottom: 5px; padding-right: 5px;">
                            <div id="Div2" class="row-fluid">
                                <asp:DropDownList ID="ddlMonth" data-live-search="true" class="selectpicker" runat="server" SkinID="ddlRequired" Width="250px" AutoPostBack="true" OnSelectedIndexChanged="ddlMonth_SelectedIndexChanged">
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
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" style="padding-bottom: 5px; padding-right: 5px;">
                            <asp:Label ID="Label2" runat="server" SkinID="lblMand" Text="Year"></asp:Label>
                        </td>
                        <td align="left" style="padding-bottom: 5px; padding-right: 5px;">
                            <div id="Div3" class="row-fluid">
                                <asp:DropDownList ID="ddlYear" data-live-search="true" class="selectpicker" runat="server" SkinID="ddlRequired" Width="250px" AutoPostBack="true" OnSelectedIndexChanged="ddlMonth_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                        </td>
                    </tr>

                    <tr>
                        <td align="left" style="padding-bottom: 15px; padding-right: 15px;">
                            <asp:Label ID="lblDate" runat="server" Text="Select Date" SkinID="lblMand"></asp:Label>
                        </td>

                        <td align="left" style="padding-bottom: 15px; padding-right: 15px;">
                            <div id="dvDay" class="row-fluid">
                                <asp:DropDownList ID="ddlDay" data-live-search="true" class="selectpicker" runat="server" SkinID="ddlRequired" Width="250px">
                                </asp:DropDownList>
                            </div>
                        </td>
                    </tr>

                    <tr align="center">
                        <td colspan="4" align="center">
                            <asp:Button ID="btnGo" runat="server" Text="Go" Width="30px" Height="25px" CssClass="BUTTON"
                                OnClick="btnGo_Click" />&nbsp;
                      <asp:Button ID="btnClear" CssClass="BUTTON" runat="server" Width="60px"
                          Height="25px" Text="Clear" OnClick="btnClear_Click" />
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
                <asp:Label ID="lblHeadLock" runat="server" Visible="false" CssClass="blink_me" Style="font-size: 18px; color: red; font-weight: bold;">"Sample/Input Request Locked... Please Contact Admin</asp:Label>
            </center>
            <center>
                <table width="65%">
                    <tr>
                        <td>
                            <asp:GridView ID="Grd_Samp_inp" runat="server" Width="100%" HorizontalAlign="Center" AutoGenerateColumns="False" AllowSorting="true" EmptyDataText="No Records Found"
                                CssClass="mGridImg" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt" HeaderStyle-HorizontalAlign="Center" OnRowDataBound="Grd_Samp_inp_RowDataBound">
                                <HeaderStyle Font-Bold="False" />
                                <PagerStyle CssClass="pgr"></PagerStyle>
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Width="20px" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Trans_Slno" HeaderStyle-ForeColor="White" Visible="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSl_No" runat="server" Text='<%# Bind("Trans_SlNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Product Code" HeaderStyle-ForeColor="White" Visible="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProd_Code" runat="server" Text='<%# Bind("Sampl_input_Code") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Product Name" HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProd_Name" runat="server" Width="220px" Text='<%# Bind("Sampl_input_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Pack" HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPack" runat="server" Width="60px" Text='<%# Bind("Product_Sale_Unit") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Request Qty " HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="center">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtRate" runat="server" SkinID="MandTxtBox" Width="80px" Height="25px" Style="text-align: center" onkeypress="return isNumber(event)" MaxLength="2"
                                                Text='<%# Bind("Request_Qty") %>' onpaste="return isNumber(event)" onkeydown="return isNumber(event)"
                                                ondrop="return false" onkeyup="FetchData_Grd(this)"></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Remarks " HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="center">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtReason" runat="server" Width="280px" Height="40px" TextMode="MultiLine" MaxLength="30" Text='<%# Bind("Remarks") %>'></asp:TextBox>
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
            <br />
            <center>

                <asp:Button ID="btnSubmit" runat="server" Text="Save" CssClass="BUTTON" Width="100px"
                    Height="25px" OnClick="btnSave_Click" Visible="false" OnClientClick="javascript:return FetchData();" />
            </center>
            <div class="div_fixed">

                <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="BUTTON" Width="100px"
                    Height="25px" OnClick="btnSave_Click" OnClientClick="javascript:return FetchData();"
                    Visible="false" />
                <br />
                <br />
                <asp:Label ID="lblQty_Tot" runat="server" Visible="false" Text="Total Qty:"
                    Font-Bold="true"></asp:Label>
                &nbsp;&nbsp;
                    <asp:TextBox ID="TxtQty_Tot" runat="server" Visible="false" Enabled="false" Font-Bold="true"
                        Font-Names="Andalus" ForeColor="Red" Text-align="Center" BackColor="#d6e9c6"
                        BorderStyle="Solid" Width="50px"></asp:TextBox>

            </div>


            <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
            <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.2/js/bootstrap.min.js"></script>
            <script src="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/js/bootstrap-select.min.js"></script>
    </form>
</body>
</html>
