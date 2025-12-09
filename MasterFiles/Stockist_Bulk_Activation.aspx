<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Stockist_Bulk_Activation.aspx.cs"
    Inherits="MasterFiles_Stockist_Bulk_Activation" EnableEventValidation="false" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>ReActivation Stockist</title>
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
    <link href="../JScript/DateJs/AlertCSS.css" rel="stylesheet" type="text/css" />
    <script src="../JScript/DateJs/ValidationAlertJs.js" type="text/javascript"></script>
    <script src="../JScript/jquery-1.10.2.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            $('#btnSearch').click(function () {


                var ddlVal = $("#ddlFields").val();
                var divi1 = $('#<%=ddlSrc.ClientID%> :selected').text();
                // if (divi1 == "---Select---") { createCustomAlert("Please Select " + divi + "."); $('#ddlStockist').focus(); return false; }


                if (ddlVal == "State") {
                    if (divi1 == "---Select---") {
                        createCustomAlert("Please Select State.");
                        $('#ddlStockist').focus();
                        return false;
                    }
                }
                if (ddlVal == "Territory") {
                    if (divi1 == "--Select--") {
                        createCustomAlert("Please Select HQ Name.");
                        $('#ddlStockist').focus();
                        return false;
                    }
                }
                if (ddlVal == "Stockist_Name") {
                    if ($("#txtsearch").val() == "") {

                        createCustomAlert("Please Enter Stockist Name."); $('#txtsearch').focus(); return false;
                    }
                }

                else {
                    return true;
                }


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
        <ucl:Menu ID="menu1" runat="server" />
    </div>
    <br />
    <div style="float: right">
        <asp:Button ID="btnBack" runat="server" Width="60px" Height="25px" CssClass="BUTTON"
            Text="Back" OnClick="btnBack_Click" Visible="true" />
    </div>
    <table width="100%">
        <tr>
            <td width="50%">
                &nbsp;
                <div style="width: 100%; height: 40px; margin-left: 100px">
                    <div style="float: left">
                        <asp:Label ID="SearchBy" runat="server" Text="SearchBy"> </asp:Label>&nbsp;
                    </div>
                    <div style="float: left">
                        <asp:DropDownList ID="ddlFields" runat="server" SkinID="ddlRequired" CssClass="DropDownList">
                            <asp:ListItem Value="">---Select---</asp:ListItem>
                            <asp:ListItem Value="Stockist_Name" Selected="true">Stockist Name</asp:ListItem>
                            <asp:ListItem Value="State">State Name</asp:ListItem>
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
                            Height="25px" Text="Go" CssClass="BUTTON" OnClientClick="return ProcessData()">
                        </asp:Button>
                        &nbsp
                        <asp:Button ID="btnclr" runat="server" Width="60px" Height="25px" Visible="false"
                            Text="Clear" CssClass="BUTTON"></asp:Button>
                    </div>
                </div>
            </td>
        </tr>
    </table>
    <table width="100%" align="center">
        <tbody>
            <tr>
                <td colspan="2" style="width: 50%" align="center">
                    <asp:DataList ID="dlAlpha" RepeatDirection="Horizontal" OnItemCommand="dlAlpha_ItemCommand"
                        runat="server" HorizontalAlign="Center" Visible="false">
                        <SeparatorTemplate>
                        </SeparatorTemplate>
                        <ItemTemplate>
                            &nbsp
                            <asp:LinkButton ID="lnkbtnAlpha" runat="server" Font-Names="Calibri" Font-Size="14px"
                                ForeColor="#8A2EE6" CommandArgument='<%#bind("stockist_name") %>' Text='<%#bind("stockist_name") %>'>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:DataList>
                </td>
            </tr>
        </tbody>
    </table>
    <div style="width: 100%">
        <center>
        <asp:GridView ID="gv_Activate" runat="server" Width="85%" HorizontalAlign="Center"
                            AutoGenerateColumns="false" GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt"
                            Visible="false">
                            <HeaderStyle Font-Bold="false" />                        
                            <SelectedRowStyle BackColor="BurlyWood" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField HeaderText="S.No">
                                    <ItemTemplate>
                                     
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Stockist_Code" Visible="false">
                                    <ItemTemplate>
                                        <asp:Label ID="lblStockist_Code1" runat="server" Text='<%# Eval("Stockist_Code") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField  HeaderText="Stockist Name" HeaderStyle-Width="300px" ItemStyle-Font-Bold="true" ItemStyle-Font-Size="15px" ItemStyle-ForeColor="Red" ItemStyle-HorizontalAlign="Center"
                                        HeaderStyle-ForeColor="white">                                   
                                    <ItemTemplate>
                                        <asp:Label ID="lblStockist_Name1" CssClass="blink" style="color:Red;font-family:Andalus;" runat="server" Text='<%# Bind("Stockist_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="State"  ItemStyle-Font-Bold="true" ItemStyle-Font-Size="15px" ItemStyle-ForeColor="Red" ItemStyle-HorizontalAlign="Center"
                                        HeaderStyle-ForeColor="white">                                    
                                    <ItemTemplate>
                                        <asp:Label ID="lblState1" runat="server" CssClass="blink" style="color:Red;font-family:Andalus;"  Text='<%# Bind("State") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="HQ Name" Visible="true" ItemStyle-Font-Bold="true" ItemStyle-Font-Size="15px" ItemStyle-ForeColor="Red" ItemStyle-HorizontalAlign="Center"
                                        HeaderStyle-ForeColor="white">
                                   
                                    <ItemTemplate>
                                        <asp:Label ID="lblTerritory1" runat="server" CssClass="blink" style="color:Red;font-family:Andalus;" Text='<%# Bind("Territory") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Contact Person"  ItemStyle-Font-Bold="true" ItemStyle-Font-Size="15px" ItemStyle-ForeColor="Red" ItemStyle-HorizontalAlign="Center"
                                        HeaderStyle-ForeColor="white">
                                  
                                    <ItemTemplate>
                                        <asp:Label ID="lblStockist_ContactPerson1" CssClass="blink" style="color:Red;font-family:Andalus;" runat="server" Text='<%# Bind("Stockist_ContactPerson") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Mobile No"  ItemStyle-Font-Bold="true" ItemStyle-Font-Size="15px" ItemStyle-ForeColor="Red" ItemStyle-HorizontalAlign="Center"
                                        HeaderStyle-ForeColor="white">
                                   
                                    <ItemTemplate>
                                        <asp:Label ID="lblStockist_Mobile1" runat="server" CssClass="blink" style="color:Red;font-family:Andalus;" Text='<%# Bind("Stockist_Mobile") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>    
                                   <asp:TemplateField HeaderText="Deactivate Date"  ItemStyle-Font-Bold="true" ItemStyle-Font-Size="15px" ItemStyle-ForeColor="Red" ItemStyle-HorizontalAlign="Center"
                                        HeaderStyle-ForeColor="white">
                                   
                                    <ItemTemplate>
                                        <asp:Label ID="lblDeactivateDate1" runat="server" CssClass="blink" style="color:Red;font-family:Andalus;" Text='<%# Bind("Stockist_Mobile") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>  
                                <asp:HyperLinkField HeaderText="Activate" Text="Activate" >
                                    <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                    </ControlStyle>
                                    <ItemStyle ForeColor="DarkBlue" HorizontalAlign="Center" Font-Bold="False"></ItemStyle>
                                </asp:HyperLinkField>
                              
                            </Columns>
                            <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                VerticalAlign="Middle" />
                        </asp:GridView>
        </center>
    </div>
    <center>
    <div>
        <asp:GridView ID="grdAct_Stockist" runat="server" Width="85%" HorizontalAlign="Center"
            AutoGenerateColumns="false" EmptyDataText="No Records Found" GridLines="None"
            CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt"
            Visible="false" AllowPaging="True" PageSize="10" AllowSorting="True" 
            OnPageIndexChanging="grdAct_Stockist_PageIndexChanging"
            OnRowCommand="grdAct_Stockist_RowCommand" OnSorting="grdAct_Stockist_Sorting" >
            <HeaderStyle Font-Bold="false" />
            <PagerStyle CssClass="gridview1"></PagerStyle>
            <SelectedRowStyle BackColor="BurlyWood" />
            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
            <Columns>
                <asp:TemplateField HeaderText="S.No">
                    <ItemTemplate>
                        <asp:Label ID="lblSNo_A" runat="server" Text='<%# (grdAct_Stockist.PageIndex * grdAct_Stockist.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Stockist_Code" Visible="false">
                    <ItemTemplate>
                        <asp:Label ID="lblStockist_Code_A" runat="server" Text='<%# Eval("Stockist_Code") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField SortExpression="Stockist_Name" HeaderText="Stockist Name" ItemStyle-HorizontalAlign="Left"
                    HeaderStyle-ForeColor="white">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtStockist_Name_A" runat="server" SkinID="TxtBxAllowSymb" MaxLength="150"
                            Text='<%# Bind("Stockist_Name") %>'></asp:TextBox>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblStockist_Name_A" runat="server" Text='<%# Bind("Stockist_Name") %>'></asp:Label>
                    </ItemTemplate>
                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="State" SortExpression="State" HeaderStyle-ForeColor="white">
                    <EditItemTemplate>
                        <%-- <asp:TextBox ID="txtState" runat="server" SkinID="TxtBxNumOnly" MaxLength="10" Text='<%# Bind("State") %>'></asp:TextBox>--%>
                        <asp:Label ID="lblState_A" runat="server" Text='<%# Bind("State") %>' Visible="false" />
                        <asp:DropDownList ID="ddlState_A" runat="server" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblState_A" runat="server" Text='<%# Bind("State") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="HQ Name" Visible="true" SortExpression="Territory" HeaderStyle-ForeColor="white">
                    <EditItemTemplate>
                        <%--  <asp:TextBox ID="txtTerritory" runat="server" SkinID="TxtBxNumOnly" MaxLength="10"
                                            Text='<%# Bind("Territory") %>'></asp:TextBox>--%>
                        <asp:Label ID="lblHQName_A" runat="server" Text='<%# Bind("Territory") %>' Visible="false" />
                        <asp:DropDownList ID="ddlHQ_A" runat="server" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblTerritory_A" runat="server" Text='<%# Bind("Territory") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Contact Person" ItemStyle-HorizontalAlign="Left">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtStockist_ContactPerson_A" runat="server" SkinID="TxtBxAllowSymb"
                            MaxLength="150" Text='<%# Bind("Stockist_ContactPerson") %>'></asp:TextBox>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblStockist_ContactPerson_A" runat="server" Text='<%# Bind("Stockist_ContactPerson") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Mobile No">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtStockist_Mobile_A" runat="server" SkinID="TxtBxNumOnly" MaxLength="10"
                            Text='<%# Bind("Stockist_Mobile") %>'></asp:TextBox>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblStockist_Mobile_A" runat="server" Text='<%# Bind("Stockist_Mobile") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="DeActivate Date" SortExpression="DeActivateDate" HeaderStyle-ForeColor="white">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtDeAct" runat="server" SkinID="TxtBxNumOnly" MaxLength="10" Text='<%# Bind("DeActivateDate") %>'></asp:TextBox>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblDeActDate" runat="server" Text='<%# Bind("DeActivateDate") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Activate">
                    <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                    </ControlStyle>
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkbutActivate" runat="server" CommandArgument='<%# Eval("Stockist_Code") %>'
                            CommandName="Activate" OnClientClick="return confirm('Do you want to Activate the Stockist');">Activate
                        </asp:LinkButton>
                    </ItemTemplate>
                    <ItemStyle ForeColor="DarkBlue" HorizontalAlign="Center" Font-Size="XX-Small" Font-Names="Verdana"
                        Font-Bold="True"></ItemStyle>
                </asp:TemplateField>
            </Columns>
        <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
        VerticalAlign="Middle" />
        </asp:GridView>
    </div>
    </center>
    </form>
</body>
</html>
