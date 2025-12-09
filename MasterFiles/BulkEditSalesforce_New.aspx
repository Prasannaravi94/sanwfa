<%@ Page Language="C#" AutoEventWireup="true" CodeFile="BulkEditSalesforce_New.aspx.cs"
    Inherits="MasterFiles_BulkEditSalesforce_New" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>FieldForce - Bulk Edit</title>
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
    <script src="../JsFiles/jquery-1.4.1.min.js" type="text/javascript"></script>
    <script src="../JsFiles/ScrollableGridPlugin.js" type="text/javascript"></script>
    <style type="text/css">
        .modal {
            position: fixed;
            top: 0;
            left: 0;
            background-color: gray;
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
    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <ucl:Menu ID="menu1" runat="server" />
            <br />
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
                function myDropDown() {
                    var myDropDown = document.getElementById("ddlFilter");
                    var length = myDropDown.options.length;
                    //open dropdown
                    myDropDown.size = length;
                    //close dropdown
                    myDropDown.size = 0;
                }
            </script>
            <script type="text/javascript">
                function HidePopup() {

                    var popup = $find('TextBox1_PopupControlExtender');
                    popup.hide();
                }
            </script>
            <script type="text/javascript">
                function checkAllSample() {
                    var grid = document.getElementById('<%= grdSalesForce.ClientID %>');
                    if (grid != null) {
                        var inputList = grid.getElementsByTagName("input");
                        var cnt = 0;
                        var index = '';
                        var chkallSample = document.getElementById('grdSalesForce_ctl01_chkAllSample');
                        for (i = 2; i < inputList.length; i++) {
                            if (i.toString().length == 1) {
                                index = cnt.toString() + i.toString();
                            }
                            else {
                                index = i.toString();
                            }
                            var chkSample = document.getElementById('grdSalesForce_ctl' + index + '_chkSample');

                            if (chkallSample.checked) {

                                chkSample.checked = true;
                            }
                            else {
                                chkSample.checked = false;

                            }
                        }
                    }
                }

                function checkAllInput() {
                    var grid = document.getElementById('<%= grdSalesForce.ClientID %>');
                    if (grid != null) {
                        var inputList = grid.getElementsByTagName("input");
                        var cnt = 0;
                        var index = '';
                        var chkallInput = document.getElementById('grdSalesForce_ctl01_chkAllInput');
                        for (i = 2; i < inputList.length; i++) {
                            if (i.toString().length == 1) {
                                index = cnt.toString() + i.toString();
                            }
                            else {
                                index = i.toString();
                            }
                            var chkInput = document.getElementById('grdSalesForce_ctl' + index + '_chkInput');

                            if (chkallInput.checked) {
                                chkInput.checked = true;
                            }
                            else {
                                chkInput.checked = false;
                            }
                        }
                    }
                }
            </script>
            <center>
                <br />
                <table width="100%">
                    <tbody>
                        <tr>
                            <td align="center">
                                <asp:Label ID="Label1" runat="server" Text="Select Field To Edit" Font-Bold="true" ForeColor="Red"></asp:Label>
                                &nbsp;
                            <asp:DropDownList ID="ddlselectfield" runat="server" SkinID="ddlRequired" Height="24px">
                                <asp:ListItem Value="1">All</asp:ListItem>
                                <asp:ListItem Value="5">User Name</asp:ListItem>
                                <asp:ListItem Value="6">Password</asp:ListItem>
                                <asp:ListItem Value="7">HQ</asp:ListItem>
                                <asp:ListItem Value="8">State</asp:ListItem>
                                <asp:ListItem Value="9">Employee ID</asp:ListItem>
                                <%--  <asp:ListItem Value="Designation_Code">Designation</asp:ListItem>--%>
                                <asp:ListItem Value="10">Joining Date</asp:ListItem>
                                <asp:ListItem Value="11">Sub Division</asp:ListItem>
                                <asp:ListItem Value="12">Fieldforce Type</asp:ListItem>
                                <asp:ListItem Value="13">Mobile No</asp:ListItem>
                                <asp:ListItem Value="14">Total Lock(Delayed Days)</asp:ListItem>
                                <asp:ListItem Value="15">HQ Code & HQ Name</asp:ListItem>
                                <%-- <asp:ListItem Value="16">HQ Name</asp:ListItem>--%>
                                <asp:ListItem Value="17">Confirmation Date</asp:ListItem>
                                <asp:ListItem Value="18">Category</asp:ListItem>
                                <asp:ListItem Value="19">HQ Short Name</asp:ListItem>
                                <asp:ListItem Value="20">DCR Sample/Input Qty Validation</asp:ListItem>
                                <asp:ListItem Value="21">Zone/Area/Region</asp:ListItem>
                            </asp:DropDownList>
                                <asp:Button ID="btngoo" runat="server" Width="30px" Height="25px" Text="Go" CssClass="BUTTON"
                                    OnClick="btngoo_Click" />
                            </td>
                            <td style="width: 8%" />
                        </tr>
                    </tbody>
                </table>
                <br />
                <%--  <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>--%>
                <table width="100%">
                    <tbody>
                        <tr>
                            <td align="center">
                                <asp:Label ID="lblFilter" runat="server" Text="Filter By Manager" Visible="false"></asp:Label>
                                &nbsp;
                            <asp:DropDownList ID="ddlFilter" runat="server" SkinID="ddlRequired" Visible="false">
                            </asp:DropDownList>
                                <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired">
                                </asp:DropDownList>
                                <asp:Button ID="btnGo" runat="server" Width="30px" Height="25px" Text="Go" CssClass="BUTTON"
                                    OnClick="btnGo_Click" Visible="false" />
                            </td>
                            <td style="width: 8%" />
                        </tr>
                    </tbody>
                </table>
                <%-- </ContentTemplate>
            </asp:UpdatePanel>
                --%>
                <br />
                <table width="100%">
                    <tr>
                    </tr>
                </table>
                <table runat="server" id="tblSalesForce" visible="false" width="85%">
                    <tr>
                        <td>
                            <asp:GridView ID="grdSalesForce" runat="server" HorizontalAlign="Center" AutoGenerateColumns="false"
                                OnRowCreated="grdSalesForce_RowCreated" OnRowDataBound="grdSalesForce_RowDataBound"
                                GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt"
                                EmptyDataText="No Records Found">
                                <HeaderStyle Font-Bold="False" />
                                <PagerStyle CssClass="pgr"></PagerStyle>
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="10px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="SF_Code" Visible="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSFCode" runat="server" Text='<%#Eval("Sf_Code")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="FieldForce Name" ItemStyle-HorizontalAlign="Left"
                                        HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSf_Name" runat="server" SkinID="TxtBxAllowSymb" widht="220px" MaxLength="150"
                                                Text='<%# Bind("Sf_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="250px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Designation" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDesignation" runat="server" SkinID="TxtBxAllowSymb" Text='<%# Bind("Designation_Short_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="160px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="HQ" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSf_HQ" runat="server" SkinID="TxtBxAllowSymb" MaxLength="150" Text='<%# Bind("Sf_HQ") %>'></asp:Label>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="160px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="User Name" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:TextBox ID="UsrDfd_UserName" runat="server" SkinID="TxtBxAllowSymb" MaxLength="70"
                                                Text='<%# Bind("UsrDfd_UserName") %>'></asp:TextBox>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="150px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Password" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:TextBox ID="Sf_Password" runat="server" SkinID="TxtBxAllowSymb" Width="100px"
                                                MaxLength="15" Text='<%# Bind("Sf_Password") %>'></asp:TextBox>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="120px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="HQ" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:TextBox ID="Sf_HQ" runat="server" SkinID="TxtBxAllowSymb" Width="100px" MaxLength="150"
                                                Text='<%# Bind("Sf_HQ") %>'></asp:TextBox>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="120px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="State" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:DropDownList ID="State_Code" runat="server" Width="180px" DataSource="<%# FillState() %>"
                                                DataTextField="StateName" DataValueField="State_Code" SkinID="ddlRequired">
                                            </asp:DropDownList>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="150px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Employee ID" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:TextBox ID="sf_emp_id" runat="server" SkinID="TxtBxAllowSymb" MaxLength="10"
                                                Width="80px" Text='<%# Bind("sf_emp_id") %>'></asp:TextBox>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="10px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Joining Date">
                                        <ItemStyle HorizontalAlign="Left" Width="120px"></ItemStyle>
                                        <ItemTemplate>
                                            <asp:TextBox ID="Sf_Joining_Date" onkeypress="Calendar_enter(event);" runat="server"
                                                Text='<%# Bind("Sf_Joining_Date") %>' SkinID="MandTxtBox"></asp:TextBox>
                                            <asp:CalendarExtender ID="CalendarExtender1" Format="dd/MM/yyyy" TargetControlID="Sf_Joining_Date"
                                                runat="server" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Sub Division" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:UpdatePanel ID="updatepanel1" runat="server">
                                                <ContentTemplate>
                                                    <asp:TextBox ID="TextBox1" runat="server" SkinID="TxtBxAllowSymb" Width="145px"></asp:TextBox>
                                                    <asp:HiddenField ID="hdnSubDivisionId" runat="server"></asp:HiddenField>
                                                    <asp:PopupControlExtender ID="TextBox1_PopupControlExtender" runat="server" Enabled="True"
                                                        ExtenderControlID="" TargetControlID="TextBox1" PopupControlID="Panel1" OffsetY="22">
                                                    </asp:PopupControlExtender>
                                                    <asp:Panel ID="Panel1" runat="server" Height="116px" Width="155px" BorderStyle="Solid"
                                                        BorderWidth="1px" Direction="LeftToRight" ScrollBars="Auto" BackColor="#CCCCCC"
                                                        Style="display: none">
                                                        <%--  <div style="height:15px; position:relative; background-color: #4682B4; 
                                        text-transform: capitalize; width:100%; float: left" align="right">
                                        <asp:Button ID="btnsubdiv" Style="font-family: Verdana; font-size: 7pt; font-weight:bold; width: 25px; background-color: Yellow; 
                                            Color: Black; margin-top: -1px;" Text="X" runat="server" OnClick="btnClose_Click"  OnClientClick="HidePopup();" />
                                        
                                            </div>--%>
                                                        <div style="height: 17px; position: relative; background-color: #4682B4; text-transform: capitalize; width: 100%; float: left"
                                                            align="right">
                                                            <div class="closeLoginPanel">
                                                                <a onclick="Sys.Extended.UI.PopupControlBehavior.__VisiblePopup.hidePopup();return false;"
                                                                    title="Close">X</a>
                                                            </div>
                                                        </div>
                                                        <asp:CheckBoxList ID="subdivision_code" runat="server" Width="155px" CssClass="collp"
                                                            DataSource="<%# FillCheckBoxList() %>" DataTextField="subdivision_name" DataValueField="subdivision_code"
                                                            AutoPostBack="True" OnSelectedIndexChanged="subdivision_code_SelectedIndexChanged"
                                                            onclick="checkAll1(this);">
                                                        </asp:CheckBoxList>
                                                        <%--   <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:Ereportcon %>"
                                                        SelectCommand="SELECT [subdivision_code],[subdivision_name] FROM [mas_subdivision]"></asp:SqlDataSource>--%>
                                                    </asp:Panel>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Fieldforce Type" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:DropDownList ID="Fieldforce_Type" runat="server" Width="180px" SkinID="ddlRequired">
                                                <asp:ListItem Selected="True" Text="---Select---" Value="0"></asp:ListItem>
                                                <asp:ListItem Text="Trainee" Value="1"></asp:ListItem>
                                                <asp:ListItem Text="Probation" Value="2"></asp:ListItem>
                                                <asp:ListItem Text="Confirmed" Value="3"></asp:ListItem>
                                            </asp:DropDownList>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="150px"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Mobile No" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:TextBox ID="SF_Mobile" runat="server" SkinID="TxtBxAllowSymb" MaxLength="10" onkeypress="CheckNumeric(event);"
                                                Width="80px" Text='<%# Bind("SF_Mobile") %>'></asp:TextBox>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="10px"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Total Lock(Delayed Days)" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:TextBox ID="sf_short_name" runat="server" SkinID="TxtBxAllowSymb" MaxLength="25" onkeypress="CheckNumeric(event);"
                                                Width="80px" Text='<%# Bind("sf_short_name") %>'></asp:TextBox>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="10px"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="HQ Code" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:TextBox ID="SF_Cat_Code" runat="server" SkinID="TxtBxAllowSymb" Width="100px" MaxLength="150"
                                                Text='<%# Bind("SF_Cat_Code") %>'></asp:TextBox>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="120px"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="HQ Name" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:TextBox ID="Approved_By" runat="server" SkinID="TxtBxAllowSymb" Width="100px" MaxLength="200"
                                                Text='<%# Bind("Approved_By") %>'></asp:TextBox>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="120px"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Confirmation Date">
                                        <ItemStyle HorizontalAlign="Left" Width="120px"></ItemStyle>
                                        <ItemTemplate>
                                            <asp:TextBox ID="SF_DOW" onkeypress="Calendar_enter(event);" runat="server"
                                                Text='<%# Bind("SF_DOW") %>' SkinID="MandTxtBox"></asp:TextBox>
                                            <asp:CalendarExtender ID="CalendarExtender2" Format="dd/MM/yyyy" TargetControlID="SF_DOW"
                                                runat="server" />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Category" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:DropDownList ID="Category" runat="server" onblur="this.style.backgroundColor='White'"
                                                onfocus="this.style.backgroundColor='#E0EE9D'" SkinID="ddlRequired">
                                                <asp:ListItem Selected="True" Text="---Select---" Value="0"></asp:ListItem>
                                                <asp:ListItem Text="Metro" Value="M"></asp:ListItem>
                                                <asp:ListItem Text="Non-Metro" Value="N"></asp:ListItem>

                                            </asp:DropDownList>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="150px"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="HQ Short Name" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:TextBox ID="Hqsname" runat="server" SkinID="TxtBxAllowSymb" Width="100px" MaxLength="200"
                                                Text='<%# Bind("T_HQ_SName") %>'></asp:TextBox>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="120px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="DCR_Sample" ItemStyle-HorizontalAlign="Left" Visible="false" HeaderStyle-ForeColor="White">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDCR_Sample" runat="server" Text='<%#Eval("Sf_DCRSample_Valid")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center" HeaderStyle-ForeColor="White" ItemStyle-Width="100">
                                        <HeaderTemplate>
                                            <asp:CheckBox ID="chkAllSample" Text="DCR Sample Validation Needed" runat="server" onclick="checkAllSample(this);" />
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <asp:CheckBox ID="chkSample" runat="server" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="DCR_Input" ItemStyle-HorizontalAlign="Left" Visible="false" HeaderStyle-ForeColor="White">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDCR_Input" runat="server" Text='<%#Eval("Sf_DCRInput_Valid")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center" HeaderStyle-ForeColor="White" ItemStyle-Width="100">
                                        <HeaderTemplate>
                                            <asp:CheckBox ID="chkAllInput" Text="DCR Input Validation Needed" runat="server" onclick="checkAllInput(this);" />
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <asp:CheckBox ID="chkInput" runat="server" />
                                        </ItemTemplate>
                                    </asp:TemplateField>


                                    <asp:TemplateField HeaderText="Zone" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:DropDownList ID="Zone_Code" runat="server" Width="180px" DataSource="<%# FillZone() %>"
                                                DataTextField="Zone_Name" DataValueField="Zone_Code"  SkinID="ddlRequired">
                                            </asp:DropDownList>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="150px"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Area" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:DropDownList ID="Area_Code" runat="server" Width="180px" DataSource="<%# FillArea() %>"
                                                DataTextField="Area_Name" DataValueField="Area_Code" SkinID="ddlRequired">
                                            </asp:DropDownList>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="150px"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Region" HeaderStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:DropDownList ID="Region_Code" runat="server" Width="180px" DataSource="<%# FillRegion() %>"
                                                DataTextField="Region_Name" DataValueField="Region_Code" SkinID="ddlRequired">
                                            </asp:DropDownList>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left" Width="150px"></ItemStyle>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <br />
                        </td>
                    </tr>
                    <tr>
                        <td align="center">
                            <asp:Button ID="btnUpdate" CssClass="BUTTON" runat="server" Width="70px" Height="25px"
                                Text="Update" OnClick="btnUpdate_Click" />
                        </td>
                    </tr>
                </table>
            </center>
            <div class="loading" align="center">
                Loading. Please wait.<br />
                <br />
                <img src="../Images/loader.gif" alt="" />
            </div>
        </div>
    </form>
</body>
</html>
