<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Stockist_View.aspx.cs" Inherits="MasterFiles_Stockist_View"
    EnableEventValidation="false" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Stockist View</title>
    <style type="text/css">
        td.stylespc
        {
            padding-bottom: 5px;
            padding-right: 5px;
        }
    </style>
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
    <script src="http://code.jquery.com/jquery-1.8.2.js" type="text/javascript"></script>
    <script type="text/javascript" src="../JsFiles/jquery.tooltip.min.js"></script>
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
            $('#btnSearch').click(function () {

                //var divi = $('#<%=ddlFields.ClientID%> :selected').text();
                // var divi1 = $('#<%=ddlSrc.ClientID%> :selected').text();
                //if (divi1 == "---Select---") { alert("Select " + divi); $('#ddlSrc').focus(); return false; }


            });
        }); 
    </script>
    <script type="text/javascript" language="javascript">

        $(document).ready(function () {



            var ddlVal = $("#ddlFields").val();

            if (ddlVal == "State") {
                $("#ddlSrc").css("display", "block");
                $("#txtsearch").css("display", "none");

                var TypeDel = {};
                TypeDel.Type = ddlVal;

                GetDropDownVal(TypeDel, ddlVal);

            }
            if (ddlVal == "Territory") {
                $("#ddlSrc").css("display", "block");
                $("#txtsearch").css("display", "none");

                var TypeDel = {};
                TypeDel.Type = ddlVal;

                GetDropDownVal(TypeDel, ddlVal);

                //alert($("#hdnProduct").val());

            }
            if (ddlVal == "Stockist_Name") {
                $("#ddlSrc").css("display", "none");
                $("#txtsearch").css("display", "block");

                var TypeDel = {};
                TypeDel.Type = ddlVal;

                GetDropDownVal(TypeDel, ddlVal);

            }

            $("#ddlFields").change(function () {

                var ddlVal = $("#ddlFields").val();

                if (ddlVal == "Stockist_Name") {
                    $("#txtsearch").css("display", "block");
                    $("#ddlSrc").css("display", "none");
                    $("#lblValue").css("display", "block");

                    var TypeDel = {};
                    TypeDel.Type = ddlVal;

                    GetDropDownVal(TypeDel, ddlVal);

                }
                else if (ddlVal == "State") {
                    $("#ddlSrc").css("display", "block");
                    $("#txtsearch").css("display", "none");
                    $("#lblValue").css("display", "block");

                    var TypeDel = {};
                    TypeDel.Type = ddlVal;

                    $("#txtsearch").val("");

                    GetDropDownVal(TypeDel, ddlVal);
                }
                else if (ddlVal == "Territory") {
                    $("#ddlSrc").css("display", "block");
                    $("#txtsearch").css("display", "none");
                    $("#lblValue").css("display", "block");

                    var TypeDel = {};
                    TypeDel.Type = ddlVal;

                    $("#txtsearch").val("");

                    GetDropDownVal(TypeDel, ddlVal);

                }

            });


        });


        function GetDropDownVal(TypeDel, ddlVal) {

            $("#ddlSrc").empty();
            // $("#txtsearch").val("");

            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "Stockist_Bulk_DeActivation.aspx/GetDropDown",
                data: '{objDDL:' + JSON.stringify(TypeDel) + '}',
                dataType: "json",
                success: function (result) {
                    $("#ddlSrc").empty();
                    //  $('#ddlSrc').append("<option value='0'>--Select--</option>");

                    if (ddlVal == "State") {

                        $.each(result.d, function (key, value) {
                            $('#ddlSrc').append($("<option></option>").val(value.State_Code).html(value.StateName));

                        });

                        var StateName = $("#hdnProduct").val();

                        $("#ddlSrc option:contains('" + StateName + "')").attr('selected', 'selected');

                    }
                    else if (ddlVal == "Territory") {

                        $("#ddlSrc").empty();
                        $("#ddlSrc").append("<option value='0'>--All--</option>");

                        $.each(result.d, function (key, value) {


                            $('#ddlSrc').append($("<option></option>").val(value.Hq_ID).html(value.HQ_Name));

                        });

                        var HQName = $("#hdnProduct").val();

                        $("#ddlSrc option:contains('" + HQName + "')").attr('selected', 'selected');

                    }

                },
                error: function ajaxError(result) {
                    alert("Error");
                }
            });

        }

        function ProcessData() {
            $("#hdnProduct").val($("#ddlSrc option:selected").text());

            $("#ddlSrc option:selected").val($("#hdnProduct").val());
            return true;
        }

    </script>
    <script type="text/javascript">
        function PrintPanel() {
            var panel = document.getElementById("<%=pnlContents.ClientID %>");
            var printWindow = window.open('', '', 'height=400,width=800');
            printWindow.document.write('<html><head>');
            printWindow.document.write('</head><body >');
            printWindow.document.write(panel.innerHTML);
            printWindow.document.write('</body></html>');
            printWindow.document.close();
            setTimeout(function () {
                printWindow.print();
            }, 500);
            return false;
        }
    </script>
    <script type="text/javascript">
        $(function () {
            $('#btnExcel').click(function () {
                var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                location.href = url
                return false
            })
        })
    </script>
    <script type="text/javascript" language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
    </div>
    <br />
    <table width="100%">
        <tr>
            <td width="80%">
            </td>
            <td align="right">
                <table>
                    <tr>
                        <td>
                            <asp:Button ID="btnPrint" runat="server" Text="Print" Font-Names="Verdana" Font-Size="10px"
                                BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                OnClientClick="return PrintPanel();" />
                        </td>
                        <td>
                            <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px" />
                        </td>
                        <td>
                            <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                OnClientClick="RefreshParent();" />
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
    <br />
    <center>
        <table width="100%">
            <tr>
                <td align="left" style="width: 45%;">
                    &nbsp;
                    <div style="width: 100%; height: 40px; margin-left: 500px">
                        <div style="float: left">
                            <asp:Label ID="SearchBy" runat="server" Text="SearchBy"> </asp:Label>&nbsp;
                        </div>
                        <div style="float: left">
                            <asp:DropDownList ID="ddlFields" runat="server" SkinID="ddlRequired" CssClass="DropDownList">
                                <asp:ListItem Value="">---Select---</asp:ListItem>
                                <asp:ListItem Value="Stockist_Name">Stockist Name</asp:ListItem>
                                <asp:ListItem Value="State" Selected="true">State Name</asp:ListItem>
                                <asp:ListItem Value="Territory">HQ Name</asp:ListItem>
                            </asp:DropDownList>
                            &nbsp;
                        </div>
                        <div style="float: left">
                            <asp:TextBox ID="txtsearch" runat="server" CssClass="TEXTAREA" SkinID="MandTxtBox"></asp:TextBox>
                            <asp:DropDownList ID="ddlSrc" runat="server" onfocus="this.style.backgroundColor='#E0EE9D'"
                                Height="25px" SkinID="ddlRequired" TabIndex="4">
                            </asp:DropDownList>
                            <asp:HiddenField ID="hdnProduct" runat="server" />
                        </div>
                        <div style="float: left">
                            &nbsp
                            <asp:Button ID="btnSearch" OnClick="btnSearch_Click" runat="server" Width="30px"
                                Height="25px" Text="Go" CssClass="BUTTON" OnClientClick="return ProcessData()"></asp:Button>
                            &nbsp
                            <asp:Button ID="btnclr" OnClick="btnClear_Click" runat="server" Width="60px" Height="25px"
                                Visible="false" Text="Clear" CssClass="BUTTON"></asp:Button>
                        </div>
                    </div>
                </td>
            </tr>
        </table>
    </center>
    <table width="80%">
        <tbody>
            <tr>
                <td style="width: 30%" />
                <td colspan="2" align="center">
                    <asp:Label ID="lblValue" Text="Select the State Name" runat="server" Style="font-family: Verdana;
                        font-weight: bold; color: Red"></asp:Label>
                </td>
            </tr>
            <tr>
                <td style="width: 30%" />
                <td colspan="2" align="center">
                    <asp:DataList ID="dlAlpha" RepeatDirection="Horizontal" OnItemCommand="dlAlpha_ItemCommand"
                        runat="server" HorizontalAlign="Center">
                        <SeparatorTemplate>
                        </SeparatorTemplate>
                        <ItemTemplate>
                            &nbsp
                            <asp:LinkButton ID="lnkbtnAlpha" Font-Names="Calibri" Font-Size="14px" runat="server"
                                ForeColor="#8A2EE6" CommandArgument='<%#bind("Stockist_Name") %>' Text='<%#bind("Stockist_Name") %>'>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:DataList>
                </td>
            </tr>
        </tbody>
    </table>
    <asp:Panel ID="pnlContents" runat="server">
        <table width="100%" align="center">
            <tbody>
                <tr>
                    <td colspan="2" align="center">
                        <asp:GridView ID="grdStockist" runat="server" Width="80%" HorizontalAlign="Center"
                            AutoGenerateColumns="False" EmptyDataText="No Records Found" OnPageIndexChanging="grdStockist_PageIndexChanging"
                            GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt"
                            AllowSorting="True" OnSorting="grdStockist_Sorting" OnRowDataBound="grdStockist_RowDataBound">
                            <HeaderStyle Font-Bold="False" />
                            <PagerStyle CssClass="pgr"></PagerStyle>
                            <RowStyle Wrap="true" />
                            <SelectedRowStyle BackColor="BurlyWood" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField HeaderText="S.No">
                                    <ControlStyle Width="90%"></ControlStyle>
                                    <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="Left">
                                    </ItemStyle>
                                    <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                    <ItemTemplate>
                                        <asp:Label ID="lblSNo" runat="server" Text='<%# (grdStockist.PageIndex * grdStockist.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Stockist_Code" Visible="false">
                                    <ControlStyle Width="50%" CssClass="TEXTAREA"></ControlStyle>
                                    <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="Left">
                                    </ItemStyle>
                                    <ItemTemplate>
                                        <asp:Label ID="lblSF_Code" runat="server" Text='<%#   Bind("Stockist_Code") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Stockist Name" SortExpression="Stockist_Name" HeaderStyle-ForeColor="white">
                                    <ItemStyle BorderStyle="Solid" BorderWidth="1px" Width="250px" BorderColor="Black"
                                        HorizontalAlign="Left"></ItemStyle>
                                    <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                    <ItemTemplate>
                                        <asp:Label ID="lblStockistName" runat="server" Text='<%# Bind("Stockist_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="ERP Code" Visible="true" SortExpression="Stockist_Designation"
                                    HeaderStyle-ForeColor="white">
                                     <ItemStyle BorderStyle="Solid" BorderWidth="1px" Width="250px" BorderColor="Black"
                                        HorizontalAlign="Left"></ItemStyle>
                                    <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                    <ItemTemplate>
                                        <asp:Label ID="lblERPCode" runat="server" Text='<%# Bind("Stockist_Designation") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="State" Visible="true" SortExpression="State" HeaderStyle-ForeColor="white">
                                       <ItemStyle BorderStyle="Solid" BorderWidth="1px" Width="250px" BorderColor="Black"
                                        HorizontalAlign="Left"></ItemStyle>
                                    <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                    <ItemTemplate>
                                        <asp:Label ID="lblState" runat="server" Text='<%# Bind("State") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="HQ Name" Visible="true" HeaderStyle-ForeColor="white"
                                    SortExpression="Territory">
                                        <ControlStyle Width="90%"></ControlStyle>
                                    <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="Left">
                                    </ItemStyle>
                                    <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                    <ItemTemplate>
                                        <asp:Label ID="lblTerritory" runat="server" Text='<%# Bind("Territory") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Address">
                                    <ItemStyle BorderStyle="Solid" BorderWidth="1px" Width="250px" BorderColor="Black"
                                        HorizontalAlign="Left"></ItemStyle>
                                    <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                    <ItemTemplate>
                                        <asp:Label ID="lblStockist_Address" runat="server" Text='<%# Bind("Stockist_Address") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Phone No">
                                    <ControlStyle Width="90%"></ControlStyle>
                                    <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="Left">
                                    </ItemStyle>
                                    <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                    <ItemTemplate>
                                        <asp:Label ID="lblStockist_Mobile" runat="server" Text='<%# Bind("Stockist_Mobile") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="FieldForce Name">
                                    <ControlStyle Width="90%"></ControlStyle>
                                    <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="Left">
                                    </ItemStyle>
                                    <HeaderStyle BorderStyle="Solid" BorderWidth="1px" Width="200px" BorderColor="Black">
                                    </HeaderStyle>
                                    <ItemTemplate>
                                        <%--   <asp:Label ID="chkboxSalesforce" runat="server" Text='<%# ((string)Eval("SfName")).Replace("\n", "<br/>") %>' ></asp:Label>--%>
                                        <asp:Literal runat="server" ID="Values" Text='<%# string.Join("<br />", Eval("SfName").ToString().Split(new []{","},StringSplitOptions.None)) %>'>
                                        </asp:Literal>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                VerticalAlign="Middle" />
                        </asp:GridView>
                    </td>
                </tr>
            </tbody>
        </table>
    </asp:Panel>
    <div class="loading" align="center">
        Loading. Please wait.<br />
        <br />
        <img src="../Images/loader.gif" alt="" />
    </div>
    </form>
</body>
</html>
