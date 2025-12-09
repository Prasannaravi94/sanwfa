<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.master" AutoEventWireup="true" EnableEventValidation="false"
    CodeFile="TargetFixationValue.aspx.cs" Inherits="TargetFixationProduct" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style type="text/css">
        td.stylespc
        {
            padding-bottom: 5px;
            padding-right: 5px;
        }

        .textbox
        {
            background: white;
            border: 1px double #DDD;
            border-radius: 5px;
            box-shadow: 0 0 1px #333;
            color: #666;
            height: 20px;
            width: 275px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="Server">
    <ucl:Menu ID="menu" runat="server" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript">
        var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        specialKeys.push(9); //Backspace
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1 || (keyCode == 46) && ($(this).indexOf('.') != -1));
            return ret;
        }

        function showLoader(loaderType) {
            if (loaderType == "Search1") {
                document.getElementById("loaderSearchddlSFCode").style.display = '';
            }
        }

        $(document).ready(function () {
            $('#CmdGo').click(function () {
                var st = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (st == "---Select Clear---") { alert("Select Field Force Name."); $('ddlFieldForce').focus(); return false; }
                var st = $('#<%=ddlYear.ClientID%> :selected').text();
                if (st == "---Select---") { alert("Select Year."); $('ddlYear').focus(); return false; }
                var st = $('#<%=ddlmode.ClientID%> :selected').text();
                if (st == "---Select---") { alert("Select Mode."); $('ddlmode').focus(); return false; }
            });
        });

    </script>
    <link type="text/css" rel="stylesheet" href="../../css/Grid.css" />
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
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
    <center>
        <table>
            <tr>
                <td align="center" style="color: #8A2EE6; font-family: Verdana; font-weight: bold; text-transform: capitalize; font-size: 14px; text-align: center;">
                    <asp:Label ID="lblHead" runat="server" Text="Target Fixation Valuewise" Font-Underline="True"
                        Font-Bold="True"></asp:Label>
                </td>
            </tr>
        </table>
    </center>
    <br />
    <center>
        <table width="85%">
            <tr>
                <td align="center">
                    <table>
                        <tr>
                            <td align="left" class="stylespc" width="120px">
                                <asp:Label ID="lblFF" runat="server" SkinID="lblMand" Text="Fieldforce Name"></asp:Label>
                            </td>
                            <td align="left">
                                <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA"
                                    ToolTip="Enter Text Here" AutoPostBack="true" OnTextChanged="txtNew_TextChanged"></asp:TextBox>
                                <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired" CssClass="ddl" Width="250px"
                                    AutoPostBack="true" onchange="showLoader('Search1')">
                                    <asp:ListItem Value="0" Text="Select FeildForce"></asp:ListItem>
                                </asp:DropDownList>
                                <img src="../../Images/ajaxRoundLoader.gif" style="display: none;" id="loaderSearchddlSFCode" />
                                <asp:DropDownList ID="ddlSF" runat="server" SkinID="ddlRequired" Visible="false" CssClass="ddl">
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td align="left" class="stylespc">
                                <asp:Label ID="lblYear" runat="server" Text="Financial Year" SkinID="lblMand"></asp:Label>
                            </td>
                            <td align="left" class="stylespc">
                                <asp:DropDownList ID="ddlYear" runat="server" SkinID="ddlRequired" AutoPostBack="true"
                                    OnSelectedIndexChanged="ddlYear_SelectedIndexChanged">
                                </asp:DropDownList>
                            </td>
                            <td align="left"></td>
                        </tr>
                        <tr>
                            <td align="left" class="stylespc">
                                <asp:Label ID="lblperiod" runat="server" Text="Mode" SkinID="lblMand" Visible="false"></asp:Label>
                            </td>
                            <td align="left" class="stylespc">
                                <asp:DropDownList ID="ddlmode" runat="server" SkinID="ddlRequired" Visible="false">
                                </asp:DropDownList>
                                <asp:Button ID="CmdGo" runat="server" Text="GO" OnClick="CmdGo_Click" Width="40px" Height="25px" CssClass="BUTTON" />
                            </td>
                            <td align="left"></td>
                        </tr>
                    </table>
                    <br />
                </td>
            </tr>
            <tr>
                <td align="center">
                    <asp:GridView ID="gvTarget" runat="server" AutoGenerateColumns="false" CssClass="mGrid" OnRowDataBound="gvTarget_RowDataBound"
                        Width="60%" HorizontalAlign="Center" RowStyle-HorizontalAlign="Center">
                        <HeaderStyle ForeColor="White" />
                        <Columns>
                            <asp:TemplateField HeaderText="S.No">
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text='<%# ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Fieldforce Name" HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblSf_Name" runat="server" Text='<%# Eval("Sf_Name") %>' Width="250px">
                                    </asp:Label>
                                    <asp:HiddenField ID="hdnSf_Code" runat="server" Value='<%# Eval("Sf_Code") %>'></asp:HiddenField>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="HQ" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:Label ID="lblHQ" runat="server" Text='<%# Eval("Sf_HQ") %>' Width="100px">
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Designation" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:Label ID="lblDesignation" runat="server" Text='<%# Eval("sf_Designation_Short_Name") %>' Width="100px">
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Apr" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth4" runat="server" Width="50px" class="textbox" Text='<%# Eval("Apr_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="May" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth5" runat="server" Width="50px" class="textbox" Text='<%# Eval("May_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Jun" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth6" runat="server" Width="50px" class="textbox" Text='<%# Eval("Jun_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Jul" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth7" runat="server" Width="50px" class="textbox" Text='<%# Eval("Jul_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Aug" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth8" runat="server" Width="50px" class="textbox" Text='<%# Eval("Aug_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Sep" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth9" runat="server" Width="50px" class="textbox" Text='<%# Eval("Sep_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Oct" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth10" runat="server" Width="50px" class="textbox" Text='<%# Eval("Oct_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Nov" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth11" runat="server" Width="50px" class="textbox" Text='<%# Eval("Nov_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Dec" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth12" runat="server" Width="50px" class="textbox" Text='<%# Eval("Dec_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Jan" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth1" runat="server" Width="50px" class="textbox" Text='<%# Eval("Jan_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Feb" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth2" runat="server" Width="50px" class="textbox" Text='<%# Eval("Feb_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Mar" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth3" runat="server" Width="50px" class="textbox" Text='<%# Eval("Mar_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate>
                            No Records Found
                        </EmptyDataTemplate>
                    </asp:GridView>
                </td>
            </tr>
            <tr>
                <td align="center">
                    <asp:GridView ID="gvTarget2" runat="server" Visible="false" AutoGenerateColumns="false" CssClass="mGrid"
                        OnRowDataBound="gvTarget_RowDataBound" Width="60%" HorizontalAlign="Center" RowStyle-HorizontalAlign="Center">
                        <HeaderStyle ForeColor="White" />
                        <Columns>
                            <asp:TemplateField HeaderText="S.No">
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text='<%# ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Fieldforce Name" HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblSf_Name" runat="server" Text='<%# Eval("Sf_Name") %>' Width="250px">
                                    </asp:Label>
                                    <asp:HiddenField ID="hdnSf_Code" runat="server" Value='<%# Eval("Sf_Code") %>'></asp:HiddenField>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="HQ" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:Label ID="lblHQ" runat="server" Text='<%# Eval("Sf_HQ") %>' Width="100px">
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Designation" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:Label ID="lblDesignation" runat="server" Text='<%# Eval("sf_Designation_Short_Name") %>' Width="100px">
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Jan" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth1" runat="server" Width="50px" class="textbox" Text='<%# Eval("Jan_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Feb" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth2" runat="server" Width="50px" class="textbox" Text='<%# Eval("Feb_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Mar" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth3" runat="server" Width="50px" class="textbox" Text='<%# Eval("Mar_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Apr" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth4" runat="server" Width="50px" class="textbox" Text='<%# Eval("Apr_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="May" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth5" runat="server" Width="50px" class="textbox" Text='<%# Eval("May_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Jun" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth6" runat="server" Width="50px" class="textbox" Text='<%# Eval("Jun_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Jul" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth7" runat="server" Width="50px" class="textbox" Text='<%# Eval("Jul_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Aug" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth8" runat="server" Width="50px" class="textbox" Text='<%# Eval("Aug_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Sep" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth9" runat="server" Width="50px" class="textbox" Text='<%# Eval("Sep_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Oct" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth10" runat="server" Width="50px" class="textbox" Text='<%# Eval("Oct_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Nov" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth11" runat="server" Width="50px" class="textbox" Text='<%# Eval("Nov_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Dec" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMonth12" runat="server" Width="50px" class="textbox" Text='<%# Eval("Dec_Val") %>'
                                        Style="text-align: right;" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate>
                            No Records Found
                        </EmptyDataTemplate>
                    </asp:GridView>
                </td>
            </tr>
            <tr>
                <td align="center"></td>
            </tr>
        </table>
        <br />
        <asp:HiddenField ID="hdnTransSlNo" runat="server" />
        <asp:Button ID="btnSubmit" runat="server" Text="Save" Width="40px" Height="25px" OnClick="btnSubmit_Click" CssClass="BUTTON" Visible="false" />
    </center>
</asp:Content>
