<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Stockist_Bulk_DeActivation.aspx.cs"
    Inherits="MasterFiles_Stockist_Bulk_DeActivation"   EnableEventValidation="false"%>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Stockist Deactivation</title>
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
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
        .marRight
        {
            margin-right: 35px;
        }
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

        }); 
    </script>
    <script type="text/javascript">
        $(document).ready(function () {


            var arrayOfValues = [];

            //            $("#btnSubmit").click(function () {

            //                $("#<%=grdStockist.ClientID %> input:checkbox[id*=chkStockist]").each(function () {

            //                    var StockCode = $(this).closest('tr').find('td:eq(2)').text();

            //                    alert(StockCode);
            //                    arrayOfValues.push(StockCode);
            //                }).get();
            //            });


            var gridView1Control = document.getElementById('<%= grdStockist.ClientID %>');


            $('#<%=btnSubmit.ClientID %>').click(function (e) {

                $('input:checkbox[id$=chkStockist]:checked', gridView1Control).each(function (item, index) {

                    // var StockCode = $(this).closest('tr').find('td:eq(1)').val();
                    var id = $(this).closest('tr').find('input:hidden[id$=hdnId]').val();
                    alert(id);

                });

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

            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "Stockist_Bulk_DeActivation.aspx/GetDropDown",
                data: '{objDDL:' + JSON.stringify(TypeDel) + '}',
                dataType: "json",
                success: function (result) {
                    $('#ddlSrc').empty();
                    //  $('#ddlSrc').append("<option value='0'>--Select--</option>");

                    if (ddlVal == "State") {

                        $.each(result.d, function (key, value) {
                            $('#ddlSrc').append($("<option></option>").val(value.State_Code).html(value.StateName));

                        });

                        var StateName = $("#hdnProduct").val();

                        $("#ddlSrc option:contains('" + StateName + "')").attr('selected', 'selected');

                    }
                    else if (ddlVal == "Territory") {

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
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <div>
            <ucl:Menu ID="menu1" runat="server" />
        </div>
        <br />

         <div style="float: right">
                        <asp:Button ID="btnBack" runat="server" Width="60px" Height="25px" CssClass="BUTTON"
                            Text="Back" OnClick="btnBack_Click" Visible="true" />
                    </div>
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
        <center>
        
    <table width="80%">
        <tbody>
        <tr>
        <td colspan="2" align="center">       
        <asp:Label ID="lblValue" Text="Select the State Name" runat="server" style="font-family:Verdana;font-weight:bold;color:Red"></asp:Label> </td>
        </tr>
            <tr>
                <td/>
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
    </center>
        <table width="100%" align="center">
            <tbody>
                <tr>
                    <td colspan="2" align="center">
                        <asp:GridView ID="grdStockist" runat="server" Width="80%" HorizontalAlign="Center"
                            AutoGenerateColumns="False" EmptyDataText="No Records Found" GridLines="None"
                            CssClass="mGrid" AlternatingRowStyle-CssClass="alt"  
                            AllowSorting="True" OnSorting="grdStockist_Sorting">
                            <HeaderStyle Font-Bold="False" />
                            <PagerStyle CssClass="pgr"></PagerStyle>
                            <RowStyle Wrap="true" />
                            <SelectedRowStyle BackColor="BurlyWood" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center">
                                    <HeaderTemplate>
                                        <asp:CheckBox ID="chkAll" runat="server" Text=" Select All" onclick="checkAll(this);" />
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <asp:CheckBox ID="chkStockist" runat="server" />
                                        <asp:HiddenField ID="hdnId" runat="server" Value='<%#Eval("Stockist_Code") %>' />
                                        <asp:Image ID="imgCross" runat="server" ImageUrl="../../../Images/cross.png" Visible="false" />
                                    </ItemTemplate>
                                </asp:TemplateField>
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
                                        <asp:Label ID="lblSF_Code" runat="server" Text='<%# Bind("Stockist_Code") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Stockist Name" SortExpression="Stockist_Name" HeaderStyle-ForeColor="white">
                                    <ItemStyle BorderStyle="Solid" BorderWidth="1px" Width="250px" BorderColor="Black"
                                        HorizontalAlign="Left" ></ItemStyle>
                                    <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                    <ItemTemplate>
                                        <asp:Label ID="lblStockistName" runat="server" Text='<%# Bind("Stockist_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="State" Visible="true" SortExpression="State" HeaderStyle-ForeColor="white">
                                    <ItemTemplate>
                                        <asp:Label ID="lblState" runat="server" Text='<%# Bind("State") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="HQ Name" Visible="true" SortExpression="Territory" HeaderStyle-ForeColor="white">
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
                                    <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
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
    </div>
    <br />
    <center>
            <asp:Button ID="btnSubmit" runat="server" Width="110px"  Height="25px" Text="De-Activate" 
              CssClass="BUTTON" onclick="btnSubmit_Click" />
        </center>
    <div class="div_fixed">
        <asp:Button ID="btnSave" runat="server" CssClass="BUTTON" Width="110px" Height="25px"
            Text="De-Activate" onclick="btnSave_Click"  />
    </div>
    <div class="loading" align="center">
        Loading. Please wait.<br />
        <br />
        <img src="../Images/loader.gif" alt="" />
    </div>
    </form>
</body>
</html>
