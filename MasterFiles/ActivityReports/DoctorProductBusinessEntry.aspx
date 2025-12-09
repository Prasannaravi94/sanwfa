<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.master" AutoEventWireup="true" EnableEventValidation="false"
    CodeFile="DoctorProductBusinessEntry.aspx.cs" EnableViewState="true" Inherits="DoctorBusinessEntry" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
    <link href="../../css/Font-Awesome-4.7.0/css/font-awesome.css" rel="stylesheet" />
    <script type="text/javascript">
        function confirm_Save() {
            if (confirm('Do you want to delete the Doctor?')) {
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
        var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        specialKeys.push(9); //Tab
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1);
            return ret;
        }

        var sum = 0;
        function FetchData(button) {
            var cell = button.parentNode;
            var row = button.parentNode.parentNode;
            var Roow = cell.getAttribute("rel");
            var Roow1 = button.getAttribute("rel");
            var label = GetChildControl(row, "lblPrice").innerHTML;
            var label1 = GetChildControl(row, "txtQty").value;
            var label2 = GetChildControl(row, "txtValue").value;

            if (label2 == "") {
                var Multi = parseFloat(label) * parseFloat(label1);

                GetChildControl(row, "txtValue").value = Multi;

                if (!isNaN(Multi) && Multi.length != 0) {
                    sum += parseFloat(Multi);

                }
            }
            else {

                if (!isNaN(label2) && label2.length != 0) {
                    sum -= parseFloat(label2);
                }
                var Multi = parseFloat(label) * parseFloat(label1);

                GetChildControl(row, "txtValue").value = Multi;
                if (!isNaN(Multi) && Multi.length != 0) {
                    sum += parseFloat(Multi);
                }
            }

            var col1;
            var totalcol1 = 0;
            var grid = document.getElementById('<%=gvProduct.ClientID %>');

            for (i = 0; i < grid.rows.length; i++) {
                col1 = grid.rows[i].cells[4];

                for (j = 0; j < col1.childNodes.length; j++) {
                    if (col1.childNodes[j].type == "text") {
                        if (!isNaN(col1.childNodes[j].value) && col1.childNodes[j].value != "") {
                            totalcol1 += parseInt(col1.childNodes[j].value)
                        }
                    }
                }
            }
            document.getElementById('<%= txtTotalVal.ClientID %>').value = totalcol1.toString();

            return false;
        };

        function GetChildControl(element, id) {
            var child_elements = element.getElementsByTagName("*");
            for (var i = 0; i < child_elements.length; i++) {
                if (child_elements[i].id.indexOf(id) != -1) {
                    return child_elements[i];
                }
            }
        };

        function multiplication() {

        }

    </script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            try {
                $(".divgrid").each(function () {
                    var grid = $(this).find("table")[0];
                    var ScrollHeight = $(this).height();
                    var gridWidth = $(this).width() - 20;
                    var headerCellWidths = new Array();
                    for (var i = 0; i < grid.getElementsByTagName('TH').length; i++) {
                        headerCellWidths[i] = grid.getElementsByTagName('TH')[i].offsetWidth;
                    }
                    grid.parentNode.appendChild(document.createElement('div'));
                    var parentDiv = grid.parentNode; var table = document.createElement('table');
                    for (i = 0; i < grid.attributes.length; i++) {
                        if (grid.attributes[i].specified && grid.attributes[i].name != 'id') {
                            table.setAttribute(grid.attributes[i].name, grid.attributes[i].value);
                        }
                    }
                    table.style.cssText = grid.style.cssText;
                    table.style.width = gridWidth + 'px';
                    table.appendChild(document.createElement('tbody'));
                    table.getElementsByTagName('tbody')[0].appendChild(grid.getElementsByTagName('TR')[0]);
                    var cells = table.getElementsByTagName('TH');
                    var gridRow = grid.getElementsByTagName('TR')[0];
                    for (var i = 0; i < cells.length; i++) {
                        var width; if (headerCellWidths[i] > gridRow.getElementsByTagName('TD')[i].offsetWidth) {
                            width = headerCellWidths[i];
                        } else {
                            width = gridRow.getElementsByTagName('TD')[i].offsetWidth;
                        } cells[i].style.width = parseInt(width - 3) + 'px';
                        gridRow.getElementsByTagName('TD')[i].style.width = parseInt(width - 3) + 'px';
                    }
                    var gridHeight = grid.offsetHeight;
                    if (gridHeight < ScrollHeight)
                        ScrollHeight = gridHeight;
                    parentDiv.removeChild(grid);
                    var dummyHeader = document.createElement('div');
                    dummyHeader.appendChild(table); parentDiv.appendChild(dummyHeader);
                    var scrollableDiv = document.createElement('div');
                    if (parseInt(gridHeight) > ScrollHeight) {
                        gridWidth = parseInt(gridWidth) + 17;
                    }
                    scrollableDiv.style.cssText = 'overflow:auto;height:' + ScrollHeight + 'px;width:' + gridWidth + 'px';
                    scrollableDiv.appendChild(grid);
                    parentDiv.appendChild(scrollableDiv);

                    //fixed footer
                    var dummyFooter = document.createElement('div');
                    dummyFooter.innerHTML = dummyHeader.innerHTML;
                    var footertr = grid.rows[grid.rows.length - 1];
                    grid.deleteRow(grid.rows.length - 1);
                    gridHeight = grid.offsetHeight;
                    if (gridHeight < ScrollHeight)
                        ScrollHeight = gridHeight;
                    scrollableDiv.style.height = ScrollHeight + 'px';
                    dummyFooter.getElementsByTagName('Table')[0].deleteRow(0);
                    dummyFooter.getElementsByTagName('Table')[0].appendChild(footertr);
                    gridRow = dummyHeader.getElementsByTagName('Table')[0].getElementsByTagName('TR')[0];
                    for (var i = 0; i < footertr.cells.length; i++) {
                        var width;
                        if (headerCellWidths[i] > gridRow.getElementsByTagName('TH')[i].offsetWidth) {
                            width = headerCellWidths[i];
                        }
                        else {
                            width = gridRow.getElementsByTagName('TH')[i].offsetWidth;
                        }
                        footertr.cells[i].style.width = parseInt(width - 3) + 'px';
                    }
                    parentDiv.appendChild(dummyFooter);
                });
            }
            catch (err) { }
        }
    );
    </script>
    <style type="text/css">
        .divgrid
        {
            height: 315px;
            width: 700px;
        }

            .divgrid table
            {
                width: 350px;
            }

                .divgrid table th
                {
                    background-color: #666699;
                    color: #fff;
                }

        .dtxt
        {
            border: 1px solid #ffffFF;
            border-radius: 4px;
            margin: 2px;
            width: 70px;
            text-align: center;
            background-image: url('css/download%20(2).png');
            background-position: 88px;
            background-repeat: no-repeat;
            text-indent: 0.01px; /*In Firefox*/
        }

        .dd
        {
            border: 1px solid #1E90FF;
            border-radius: 4px;
            margin: 2px;
            width: 70px;
            background-image: url('css/download%20(2).png');
            background-position: 88px;
            background-repeat: no-repeat;
            text-indent: 0.01px; /*In Firefox*/
        }
    </style>
    <style type="text/css">
        .rptCellBorder
        {
            border: 1px solid;
            border-color: #999999;
        }

        .remove
        {
            text-decoration: none;
        }

        .mGrid1
        {
            width: 100%; /*background:url(menubg.gif) center center repeat-x;*/
            background: white;
            margin-right: 18px;
        }

            .mGrid1 td
            {
                padding: 2px;
                border: solid 1px Black;
                border-color: Black;
                border-left: solid 1px Black;
                border-right: solid 1px Black;
                border-top: solid 1px Black;
                font-size: small;
                font-family: Calibri;
            }

            .mGrid1 th
            {
                padding: 4px 2px;
                color: white;
                background: #666699;
                border-color: Black;
                border-left: solid 1px Black;
                border-right: solid 1px Black;
                border-top: solid 1px Black;
                border-bottom: solid 1px Black;
                font-weight: normal;
                font-size: small;
                font-family: Calibri;
            }


        td.stylespc
        {
            padding-bottom: 5px;
            padding-right: 5px;
        }

        .footer td
        {
            border: none;
        }

        .footer th
        {
            border: none;
        }

        .tbListedDr
        {
            width: 100%;
            background-color: white;
        }

            .tbListedDr th span
            {
                color: white !important;
            }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="Server">
    <div id="Divid" runat="server"></div>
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

        $(function () {
            var $txt = $('input[id$=txtNew1]');
            var $ddl = $('select[id$=ddlListedDr]');
            var $items = $('select[id$=ddlListedDr] option');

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
    <script type="text/javascript" src="http://malsup.github.io/jquery.blockUI.js"></script>
    <script type="text/javascript">
        function showLoader(loaderType) {
            if (loaderType == "Search1") {
                document.getElementById("loaderSearchddlSFCode").style.display = '';
            }
            if (loaderType == "Search2") {
                $('#dvTbListedDr').block({
                    message: '<h1>Please Wait...</h1>',
                    css: {
                        border: '3px solid #a00',
                        padding: '10px',
                        fontWeight: 'bold'
                    }
                });
            }
        }
        $(document).ready(function () {
            $('#<%=btnGo.ClientID%>').click(function () {
                var st1 = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (st1 == "---Select---") { alert("Select Field Force"); $('ddlFieldForce').focus(); return false; }
                var st = $('#<%=ddlMonth.ClientID%> :selected').text();
                if (st == "--Select--") { alert("Select Month"); $('ddlMonth').focus(); return false; }
            });

            $('#<%=lblbtnProduct.ClientID%>').click(function () {
                var st2 = $('#<%=ddlListedDr.ClientID%> :selected').text();
                if (st2 == "---Select---") { alert("Select ListedDr"); $('ddlListedDr').focus(); return false; }
                if (st2 == "") { alert("Select ListedDr"); $('ddlListedDr').focus(); return false; }

                $('#dvGridProduct').block({
                    message: '<h1>Please Wait...</h1>',
                    css: {
                        border: '3px solid #a00',
                        padding: '10px',
                        fontWeight: 'bold'
                    }
                });
            });

            $("#<%=testImg.ClientID%>").hide();
            $('#<%=linkcheck.ClientID%>').click(function () {
                window.setTimeout(function () {
                    $("#<%=testImg.ClientID%>").show();
                }, 500);
            });
        });

        var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        specialKeys.push(9); //Backspace
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1 || (keyCode == 46) && ($(this).indexOf('.') != -1));
            return ret;
        }
    </script>
    <center>
        <table>
            <tr>
                <td align="center" style="color: #8A2EE6; font-family: Verdana; font-weight: bold; text-transform: capitalize; font-size: 14px; text-align: center;">
                    <asp:Label ID="lblHead" runat="server" Text="Doctor Business - Entry" Font-Underline="True"
                        Font-Bold="True"></asp:Label>
                </td>
            </tr>
        </table>
        <br />
    </center>
    <center>
        <table>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblFF" runat="server" Text="FieldForce Name" SkinID="lblMand"></asp:Label>
                </td>
                <td>
                    <asp:LinkButton ID="linkcheck" runat="server" OnClick="linkcheck_Click">
                            <img src="../../Images/Selective_Mgr.png" />
                    </asp:LinkButton>
                </td>
                <td>
                    <div id="testImg" runat="server">
                        <img id="Img1" alt="" src="~/Images/loading/loading19.gif" style="height: 20px;" runat="server" /><span
                            style="font-family: Verdana; color: Red; font-weight: bold;">Loading Please Wait...</span>
                    </div>
                </td>
            </tr>
            <tr>
                <td align="left" class="stylespc">
                    <asp:HiddenField ID="hdnBasedOn" runat="server" />
                    <asp:Label ID="lblFieldForceName" runat="server" Text="FieldForce Name" Visible="false" SkinID="lblMand"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA" Visible="false"
                        ToolTip="Enter Text Here" AutoPostBack="true" OnTextChanged="txtNew_TextChanged"></asp:TextBox>
                    <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired" onchange="showLoader('Search1')"
                        OnSelectedIndexChanged="ddlFieldForce_SelectedIndexChanged" AutoPostBack="true"
                        Visible="false" Width="300px">
                    </asp:DropDownList>
                </td>
                <td style="display: none; color: red; font-weight: bold;" id="loaderSearchddlSFCode">
                    <ul class="fa-ul">
                        <li><i class="fa-li fa fa-refresh fa-spin"></i>Loading...</li>
                    </ul>
                </td>
            </tr>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblMonth" runat="server" Text="Month " SkinID="lblMand"></asp:Label>
                </td>
                <td align="left" class="stylespc">
                    <asp:DropDownList ID="ddlMonth" runat="server" SkinID="ddlRequired">
                        <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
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
                </td>
            </tr>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblYear" runat="server" Text="Year " SkinID="lblMand"></asp:Label>
                </td>
                <td align="left" class="stylespc">
                    <asp:DropDownList ID="ddlYear" runat="server" SkinID="ddlRequired">
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td>
                    <br />
                </td>
            </tr>
            <tr>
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
    <center>
        <asp:GridView ID="gvListedDr" runat="server" Visible="false" OnRowDeleting="gvListedDr_RowDeleting"
            AutoGenerateColumns="false" GridLines="None" HorizontalAlign="Center" Width="50%"
            CssClass="mGrid1" AlternatingRowStyle-CssClass="alt" RowStyle-HorizontalAlign="Center"
            ShowFooter="true" FooterStyle-HorizontalAlign="Center">
            <HeaderStyle Font-Bold="False" ForeColor="White" />
            <FooterStyle CssClass="footer" BorderStyle="None" BackColor="#666699" />
            <SelectedRowStyle BackColor="BurlyWood" />
            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
            <Columns>
                <asp:TemplateField HeaderText="S.No">
                    <ItemTemplate>
                        <asp:Label ID="lblSNo" runat="server" Text='<%# ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Listed Doctor Name" ItemStyle-HorizontalAlign="Left">
                    <ItemTemplate>
                        <asp:Label ID="lblDrName" runat="server" Text='<%#Eval("ListedDr_Name")%>'></asp:Label>
                        <asp:HiddenField ID="hdnListedDr_Code" runat="server" Value='<%#Eval("ListedDrCode")%>'></asp:HiddenField>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Specialty" ItemStyle-HorizontalAlign="Center">
                    <ItemTemplate>
                        <asp:Label ID="lblSpec" runat="server" Text='<%# Bind("Doc_Spec_ShortName") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Category" ItemStyle-HorizontalAlign="Center">
                    <ItemTemplate>
                        <asp:Label ID="lblCat" runat="server" Text='<%# Bind("Doc_Cat_ShortName") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText=" Sub Area" ItemStyle-HorizontalAlign="Center">
                    <ItemTemplate>
                        <asp:Label ID="lblterr" runat="server" Text='<%# Bind("Territory_Name") %>'></asp:Label>
                        <asp:HiddenField ID="hdnTrtyCode" runat="server" Value='<%# Bind("Territory_Code") %>'></asp:HiddenField>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Value" ItemStyle-HorizontalAlign="Center">
                    <ItemTemplate>
                        <asp:Label ID="lblDrValue" runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Edit" ItemStyle-HorizontalAlign="Center">
                    <ItemTemplate>
                        <asp:LinkButton ID="lblbtnEdit" runat="server" ToolTip="Edit"
                            OnClick="lblbtnEdit_Click" CommandName="Add"
                            OnClientClick="return ValidateEmptyValue()" SkinID="lblMand"><i class="fa fa-pencil"></i></asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Delete" ItemStyle-HorizontalAlign="Center">
                    <ItemTemplate>
                        <asp:LinkButton ID="lblbtnDel" runat="server" ToolTip="Delete"
                            CommandName="Delete" OnClientClick="return confirm_Save();" SkinID="lblMand"><i class="fa fa-times"></i></asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
        <br />
        <br />
        <div id="dvTbListedDr" style="width: 55%">
            <table id="tbListedDr" class="tbListedDr" runat="server" visible="false">
                <thead>
                    <tr>
                        <th align="center" style="background-color: #666699; color: white;">
                            <asp:Label ID="lblListedDr" ForeColor="White" runat="server" Text="Listed Doctor Name" SkinID="lblMand"></asp:Label>
                        </th>
                        <th align="center" style="background-color: #666699">
                            <asp:Label ID="lblSpecl" ForeColor="White" runat="server" Text="Specialty" SkinID="lblMand"></asp:Label>
                        </th>
                        <th align="center" style="background-color: #666699">
                            <asp:Label ID="lblCatgry" ForeColor="White" runat="server" Text="Category" SkinID="lblMand"></asp:Label>
                        </th>
                        <th align="center" style="background-color: #666699">
                            <asp:Label ID="lblterritory" ForeColor="White" runat="server" Text="Sub Area" SkinID="lblMand"></asp:Label>
                        </th>
                        <th align="center" style="background-color: #666699">
                            <asp:Label ID="lblProduct" ForeColor="White" runat="server" Text="Product" SkinID="lblMand"></asp:Label>
                        </th>
                    </tr>
                </thead>
                <tr>
                    <td align="center" class="stylespc">
                        <asp:TextBox ID="txtNew1" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA"
                            ToolTip="Enter Text Here" AutoPostBack="true" OnTextChanged="txtNew1_TextChanged"></asp:TextBox>
                        <asp:DropDownList ID="ddlListedDr" runat="server" SkinID="ddlRequired" onchange="showLoader('Search2')"
                            OnSelectedIndexChanged="ddlListedDr_SelectedIndexChanged" AutoPostBack="true"
                            Width="200px">
                        </asp:DropDownList>
                    </td>
                    <td align="center" class="stylespc">
                        <asp:Label ID="lblSpecName" ForeColor="Black" runat="server" Text="-" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="center" class="stylespc">
                        <asp:Label ID="lblCatName" ForeColor="Black" runat="server" Text="-" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="center" class="stylespc">
                        <asp:Label ID="lblTrName" ForeColor="Black" runat="server" Text="-" SkinID="lblMand"></asp:Label>
                        <asp:HiddenField ID="hdnTrCode" runat="server" />
                    </td>
                    <td align="center" class="stylespc">
                        <asp:LinkButton ID="lblbtnProduct" runat="server" Text="Fill Product" OnClick="lblbtnProduct_Click"></asp:LinkButton>
                    </td>
                </tr>
            </table>
        </div>
        <br />
        <br />
        <div id="dvGridProduct">
            <div id="dvProduct" runat="server" visible="false">
                <table align="right" style="margin-right: 340px">
                    <tr>
                        <td>
                            <asp:Label ID="lblTotal" runat="server" Font-Bold="true" Font-Size="14px" Text="Grand Total:" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtTotalVal" runat="server" Font-Bold="true" Font-Size="Large" ClientIDMode="Static"
                                CssClass="dtxt" BorderColor="#666699" Width="110px" Enabled="false"
                                BackColor="White" Text="0" ForeColor="Red" />
                        </td>
                    </tr>
                </table>
                <br />
                <br />
                <div class="divgrid">
                    <asp:GridView ID="gvProduct" runat="server"
                        AutoGenerateColumns="false" GridLines="None" HorizontalAlign="Center" Width="100%"
                        CssClass="mGrid1" AlternatingRowStyle-CssClass="alt" RowStyle-HorizontalAlign="Center"
                        ShowFooter="true" FooterStyle-HorizontalAlign="Center">
                        <HeaderStyle Font-Bold="False" />
                        <FooterStyle CssClass="footer" BorderStyle="None" BackColor="#666699" />
                        <SelectedRowStyle BackColor="BurlyWood" />
                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                        <Columns>
                            <asp:TemplateField HeaderText="Sl No" HeaderStyle-Width="10%" ItemStyle-Width="10%">
                                <ItemTemplate>
                                    <asp:Label ID="lblSlNo" runat="server" Text='<%# Container.DataItemIndex + 1 %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Product Name" HeaderStyle-Width="35%" ItemStyle-Width="40%"
                                HeaderStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:Label ID="lblProductName" runat="server" Text='<%# Eval("Product_Detail_Name") %>' />
                                    <asp:HiddenField ID="hdnProductCode" runat="server" Value='<%# Eval("Product_Detail_Code") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Pack" HeaderStyle-Width="19%" ItemStyle-Width="20%">
                                <ItemTemplate>
                                    <asp:Label ID="lblprd_sale" runat="server" Text='<%#Eval("Product_Sale_Unit")%>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Qty" HeaderStyle-Width="19%" ItemStyle-Width="20%">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtQty" runat="server" Width="45px" MaxLength="5" onpaste="return false"
                                        CssClass="dd" onkeyup="FetchData(this)" rel="<%# Container.DataItemIndex  %>"
                                        BackColor="#E3FDF8" onkeypress="return IsNumeric(event);" ondrop="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Value" HeaderStyle-Width="23%" ItemStyle-Width="20%">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtValue" runat="server" CssClass="dtxt" AutoPostBack="true"
                                        onkeyup="FetchData(this)" rel="<%# Container.DataItemIndex %>"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField>
                                <ItemTemplate>
                                    <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("Retailor_Price") %>' ForeColor="White"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
                <br />
                <br />
                <br />
                <br />
                <asp:Button ID="btnSave" CssClass="BUTTON" runat="server" Width="60px" CommandName="Save"
                    Height="25px" Text="Save" OnClick="btnSave_Click"
                    OnClientClick="return ValidateEmptyValue()" />&nbsp;
                <asp:Button ID="btnCancel" CssClass="BUTTON" runat="server" Width="60px"
                    Height="25px" Text="Clear" OnClick="btnCancel_Click" />
            </div>
        </div>
        <br />
        <br />
    </center>
</asp:Content>
