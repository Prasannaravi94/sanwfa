<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ListedDRCreation.aspx.cs"
    Inherits="MasterFiles_MR_ListedDRCreation" %>

<%@ Register Src="~/UserControl/MR_TP_Menu.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MenuUserControl_TP.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Listed Doctor Creation</title>
    <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
    <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />
    <style type="text/css">
        .modal {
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

        .loading {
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

        .marRight {
            margin-right: 35px;
        }

        .normal {
            background-color: white;
        }

        .highlight_clr {
            background-color: LightBlue;
        }

        .clp {
            border-collapse: collapse;
            background-color: White;
        }

        .closeLoginPanel {
            font-family: Verdana, Helvetica, Arial, sans-serif;
            height: 14px;
            font-size: 11px;
            font-weight: bold;
            position: absolute;
            top: -2px;
            right: 1px;
        }

            .closeLoginPanel a {
                background-color: Yellow;
                cursor: pointer;
                color: Black;
                text-align: center;
                text-decoration: none;
                padding: 3px;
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
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript">
    </script>
    <script type="text/javascript">
        function ValidateEmptyValue() {

            var grid = document.getElementById('<%= grdListedDR.ClientID %>');

            if (grid != null) {

                var Inputs = grid.getElementsByTagName("input");
                var cnt = 0;
                var index = '';
                var isEntry = false;
                for (i = 2; i < Inputs.length; i++) {
                    if (Inputs[i].type == 'text') {
                        if (i.toString().length == 1) {

                            index = cnt.toString() + i.toString();
                        }
                        else {

                            index = i.toString();
                        }
                        var isEmpty = false;
                        var DoctorName = document.getElementById('grdListedDR_ctl' + index + '_ListedDR_Name');
                        var Address = document.getElementById('grdListedDR_ctl' + index + '_ListedDR_Address1');
                        var Category = document.getElementById('grdListedDR_ctl' + index + '_ddlCatg');
                        var Speciality = document.getElementById('grdListedDR_ctl' + index + '_ddlspcl');
                        var sessionvalue = '<%= Session["div_code"] %>';
                        var Territory = document.getElementById('grdListedDR_ctl' + index + '_ddlTerr');
                        if(sessionvalue!="29")
                        {
                            if (DoctorName.value != '' && Address.value != '' && Category.value != '0' && Speciality.value != '0' && Territory.value != '0') {
                                isEntry = true;
                            }
                            if (DoctorName.value == '' && Address.value == '' && Category.value == '0' && Speciality.value == '0' && Territory.value == '0') {
                                isEmpty = true;
                            }
                            if ((isEntry == false) || (isEmpty == false)) {
                                if (DoctorName.value == '') {
                                    alert('Enter Listed Doctor Name');
                                    DoctorName.focus();
                                    return false;
                                }
                                else if (Address.value == '') {


                                    alert('Enter Address');
                                    Address.focus();
                                    return false;
                                }
                                else if (Category.value == '0') {
                                    alert('Select Category');
                                    Category.focus();
                                    return false;
                                }
                                else if (Speciality.value == '0') {
                                    alert('Select Speciality');
                                    Speciality.focus();
                                    return false;
                                }

                                else if (Territory.value == '0') {
                                    alert('Select Territory');
                                    Territory.focus();
                                    return false;
                                }
                            }


                        }
                        else {
                            if (DoctorName.value != ''   && Category.value != '0' && Speciality.value != '0' && Territory.value != '0') {
                                isEntry = true;
                            }
                            if (DoctorName.value == ''   && Category.value == '0' && Speciality.value == '0' && Territory.value == '0') {
                                isEmpty = true;
                            }
                            if ((isEntry == false) || (isEmpty == false)) {
                                if (DoctorName.value == '') {
                                    alert('Enter Listed Doctor Name');
                                    DoctorName.focus();
                                    return false;
                                }
                               
                                else if (Category.value == '0') {
                                    alert('Select Category');
                                    Category.focus();
                                    return false;
                                }
                                else if (Speciality.value == '0') {
                                    alert('Select Speciality');
                                    Speciality.focus();
                                    return false;
                                }

                                else if (Territory.value == '0') {
                                    alert('Select Territory');
                                    Territory.focus();
                                    return false;
                                }
                            }


                        }
                    }
                }

            }
            if (isEntry) {
                return true;
            }
        }
    </script>
    <style type="text/css">
        .AutoExtender {
            font-family: Verdana, Helvetica, sans-serif;
            font-size: .8em;
            font-weight: normal;
            border: solid 1px #006699;
            line-height: 20px;
            padding: 10px;
            background-color: White;
            margin-left: 10px;
            overflow-y: scroll;
            height: 200px;
        }

        .AutoExtenderList {
            border-bottom: dotted 1px #006699;
            cursor: pointer;
            color: Black;
        }

        .AutoExtenderHighlight {
            color: White;
            background-color: #006699;
            cursor: pointer;
        }

        #divwidth {
            width: 150px !important;
        }

            #divwidth div {
                width: 150px !important;
            }
    </style>
</head>
<body>
    <form id="form1" runat="server" name="frmquickproduct_entry" method="post">
        <div>
            <div id="Divid" runat="server">
            </div>
            <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
            </asp:ToolkitScriptManager>
            <%--<ucl:Menu ID="menu1" runat="server" />--%>
            <asp:Panel ID="pnlback" runat="server" HorizontalAlign="Right" Width="97%">
                <asp:Button ID="btnBack" CssClass="BUTTON" Height="25px" Width="60px" PostBackUrl="~/MasterFiles/MR/ListedDoctor/LstDoctorList.aspx"
                    Text="Back" runat="server" />
            </asp:Panel>
            <asp:Panel ID="pnlsf" runat="server" HorizontalAlign="Right" CssClass="marRight">
                <asp:Label ID="lblTerrritory" runat="server" Visible="true" Font-Names="Tahoma"></asp:Label>
            </asp:Panel>
            <center>
                <asp:Table ID="Table1" runat="server" BorderStyle="Solid" Width="850px" BorderWidth="1"
                    CssClass="clp" CellSpacing="3" CellPadding="3">
                    <%--     <asp:TableHeaderRow>
              <asp:TableHeaderCell ColumnSpan="2">
                    <asp:Label ID="lbltrans" runat="server" Text="Transaction Available" Font-Names="Verdana" Font-Bold="true" Font-Size="12px" ForeColor="Blue"></asp:Label>
                    </asp:TableHeaderCell>
                    </asp:TableHeaderRow>--%>
                    <asp:TableRow>
                        <asp:TableCell BorderWidth="1" HorizontalAlign="Left">
                            <asp:Label ID="lblListed" runat="server" Text="No of Listed Drs - " SkinID="lblMand"></asp:Label>
                            <asp:Label ID="lblDrcount" runat="server" ForeColor="Red" Font-Bold="true"></asp:Label>
                        </asp:TableCell>
                        <asp:TableCell BorderWidth="1" HorizontalAlign="Left">
                            <asp:Label ID="lblappcnt" runat="server" Text="Listed Drs Approval Pending - " SkinID="lblMand"></asp:Label>
                            <asp:Label ID="lblapp" runat="server" ForeColor="Red" Font-Bold="true"></asp:Label>
                        </asp:TableCell>
                        <asp:TableCell BorderWidth="1" HorizontalAlign="Left">
                            <asp:Label ID="lblListeddr" runat="server" Text="Lst Drs Deactivation Pending - "
                                SkinID="lblMand"></asp:Label>
                            <asp:Label ID="lbldeact" runat="server" ForeColor="Red" Font-Bold="true"></asp:Label>
                        </asp:TableCell>
                        <asp:TableCell BorderWidth="1" HorizontalAlign="Left">
                            <asp:Label ID="lblListeddr1" runat="server" Text="Add Against Deactivation Pending - "
                                SkinID="lblMand"></asp:Label>
                            <asp:Label ID="lbladddeact" runat="server" ForeColor="Red" Font-Bold="true"></asp:Label>
                        </asp:TableCell>
                    </asp:TableRow>
                </asp:Table>
            </center>
            <br />
            <center>
                <table>
                    <tr>
                        <td>
                            <asp:UpdatePanel ID="updatepanel1" runat="server">
                                <ContentTemplate>
                                    <asp:GridView ID="grdListedDR" runat="server" Width="85%" HorizontalAlign="Center"
                                        OnRowCreated="grdListedDR_RowCreated" AutoGenerateColumns="false" AllowPaging="True"
                                        PageSize="10" GridLines="None" OnRowDataBound="grdListedDR_RowDataBound" OnPageIndexChanging="grdListedDR_PageIndexChanging"
                                        CssClass="mGridImg" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt">
                                        <HeaderStyle Font-Bold="False" />
                                        <PagerStyle CssClass="pgr"></PagerStyle>
                                        <SelectedRowStyle BackColor="BurlyWood" />
                                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                        <Columns>
                                            <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblSNo" runat="server" Text='<%# ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Initial">
                                                <ItemStyle HorizontalAlign="Center" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblIni" runat="server" Text="Dr."></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Listed Doctor Name" HeaderStyle-HorizontalAlign="Center">
                                                <ItemStyle Width="160px" />
                                                <ItemTemplate>
                                                    <asp:TextBox ID="ListedDR_Name" SkinID="TxtBxAllowSymb" onkeypress="AlphaNumeric_NoSpecialChars(event);"
                                                        runat="server" Width="180px" Text='<%#Eval("ListedDR_Name")%>'></asp:TextBox>
                                                    <asp:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" ServiceMethod="AutoCompleteAjaxRequest"
                                                        ServicePath="~/MasterFiles/MR/ListedDoctor/Webservice/AutoComplete.asmx" MinimumPrefixLength="1"
                                                        CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="ListedDR_Name"
                                                        FirstRowSelected="false">
                                                    </asp:AutoCompleteExtender>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Address" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="ListedDR_Address1" onkeypress="AlphaNumeric(event);" runat="server"
                                                        SkinID="TxtBxAllowSymb" MaxLength="250" Width="250px" Text='<%#Eval("ListedDR_Address1")%>'></asp:TextBox>
                                                </ItemTemplate>
                                                <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Category" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlCatg" runat="server" SkinID="ddlRequired" DataSource="<%# FillCategory() %>"
                                                        DataTextField="Doc_Cat_SName" DataValueField="Doc_Cat_Code">
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Speciality" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlspcl" runat="server" SkinID="ddlRequired" DataSource="<%# FillSpeciality() %>"
                                                        DataTextField="Doc_Special_SName" DataValueField="Doc_Special_Code">
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Qualification" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlQual" runat="server" SkinID="ddlRequired" DataSource="<%# FillQualification() %>"
                                                        DataTextField="Doc_QuaName" DataValueField="Doc_QuaCode">
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Class" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlClass" runat="server" SkinID="ddlRequired" DataSource="<%# FillClass() %>"
                                                        DataTextField="Doc_ClsSName" DataValueField="Doc_ClsCode">
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <%--  <asp:TemplateField HeaderText="Type">
                                    <ItemTemplate>
                                        <asp:DropDownList ID="ddlType" runat="server" SkinID="ddlRequired">                                           
                                            <asp:ListItem Text="--Select--" Value="0"></asp:ListItem>
                                            <asp:ListItem Text="HQ" Value="1"></asp:ListItem>
                                            <asp:ListItem Text="EX" Value="2"></asp:ListItem>
                                            <asp:ListItem Text="OS" Value="3"></asp:ListItem>
                                            <asp:ListItem Text="OS-EX" Value="4"></asp:ListItem>
                                        </asp:DropDownList>
                                    </ItemTemplate>
                                </asp:TemplateField>     --%>
                                            <asp:TemplateField HeaderText="Territory" HeaderStyle-HorizontalAlign="Center">
                                                <ItemStyle Width="130px" />
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlTerr" Width="150px" runat="server" SkinID="ddlRequired"
                                                        DataSource="<%# FillTerritory() %>" DataTextField="Territory_Name" DataValueField="Territory_Code">
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Territory" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtTerritory" runat="server" SkinID="TxtBxAllowSymb" Width="400px"></asp:TextBox>
                                                    <asp:HiddenField ID="hdnTerritoryId" runat="server"></asp:HiddenField>
                                                    <asp:PopupControlExtender ID="txtTerritory_PopupControlExtender" runat="server" Enabled="True"
                                                        ExtenderControlID="" TargetControlID="txtTerritory" PopupControlID="Panel2" OffsetY="22">
                                                    </asp:PopupControlExtender>
                                                    <asp:Panel ID="Panel2" runat="server" Height="116px" Width="400px" BorderStyle="Solid"
                                                        BorderWidth="2px" Direction="LeftToRight" ScrollBars="Auto" BackColor="#CCCCCC"
                                                        Style="display: none">
                                                        <div style="height: 17px; position: relative; background-color: #4682B4; text-transform: capitalize; width: 100%; float: left"
                                                            align="right">
                                                            <div class="closeLoginPanel">
                                                                <a onclick="Sys.Extended.UI.PopupControlBehavior.__VisiblePopup.hidePopup();return false;"
                                                                    title="Close">X</a>
                                                            </div>
                                                        </div>
                                                        <asp:CheckBoxList ID="ChkTerritory" runat="server" Width="400px" DataTextField="Territory_Name"
                                                            DataValueField="Territory_Code" AutoPostBack="True" OnSelectedIndexChanged="ChkTerritory_SelectedIndexChanged"
                                                            onclick="checkAll(this);">
                                                        </asp:CheckBoxList>
                                                    </asp:Panel>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </td>
                    </tr>
                    <tr>
                        <td>&nbsp;
                        </td>
                    </tr>
                    <tr>
                        <td align="center">
                            <asp:Button ID="btnSave" CssClass="BUTTON" runat="server" Width="60px" Height="25px"
                                Text="Save" OnClick="btnSave_Click" OnClientClick="return ValidateEmptyValue()" />
                            <asp:Button ID="btnClear" CssClass="BUTTON" runat="server" Width="60px" Height="25px"
                                Text="Clear" OnClick="btnClear_Click" />
                        </td>
                    </tr>
                </table>
            </center>
            <div class="loading" align="center">
                Loading. Please wait.<br />
                <br />
                <img src="../../../Images/loader.gif" alt="" />
            </div>
        </div>
    </form>
</body>
</html>
