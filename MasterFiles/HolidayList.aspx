<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HolidayList.aspx.cs" Inherits="MasterFiles_HolidayList" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Holiday List</title>
    <link type="text/css" rel="stylesheet" href="../css/font-awesome.css" />
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
    <style type="text/css">
        .chkChoice input[type="checkbox"]
        {
            margin-right: 5px;
            margin-top: 10px;
        }

        .chkChoice td
        {
            padding-left: 5px;
        }
        .icon-invisible
        {
            visibility: hidden;
        }        
    </style>
    <%--<script type="text/javascript">
            var EmptyDataText = "No Records Found"
            function ShowEmptyDataHeader() {
                var Grid = document.getElementById("<%=grdHoliday.ClientID%>");
                var cell = Grid.getElementsByTagName("TD")[0];
                if (cell != null && cell.innerHTML == EmptyDataText) {
                    document.getElementById("dvHeader").style.display = "block";
                }
            }
            window.onload = ShowEmptyDataHeader;
    </script>--%>
    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>

    <script type="text/javascript">
        function ValidateEmptyValue() {
                var group = $('#<%#cblTState.ClientID%> input:checked');
                var hasChecked = false;
                for (var i = 0; i < group.length; i++) {
                    if (group[i].checked)
                        hasChecked = true;
                    break;
                }
                if (hasChecked == false) {
                    alert("Select atleast one State"); $('cblTState').focus(); return false;
                }
            }

        function blinker() {
            $('.blink_me').fadeOut(500);
            $('.blink_me').fadeIn(500);
        }
        setInterval(blinker, 1500);

    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <ucl:Menu ID="menu1" runat="server" />
            <table width="92%">
                <tr>
                    <td align="right">
                        <asp:LinkButton ID="lblbtnHtransfer" runat="server" SkinID="lblMand" CommandArgument="Show"
                            OnClick="lblbtnHtransfer_Click"><i class="fa fa-circle icon-invisible"></i></asp:LinkButton>
                    </td>
                </tr>
            </table>
            <br />

            <table width="80%">
                <tr>
                    <td style="width: 9.2%" />
                    <td>
                   <%--      <asp:Button ID="btnNew" runat="server" CssClass="BUTTON" Text="Add/Edit (Multi State)" Width="150px" Height="25px" OnClick="btnNew_Click" />&nbsp;
            	 <asp:Button ID="Button1" runat="server" CssClass="BUTTON" Text="old" onClick="btnold_Click" />&nbsp;--%>
                        <asp:Button ID="btnSingleNew" runat="server" CssClass="BUTTON" Text="Add/Edit (Single State)"
                            Width="160px" Height="25px" OnClick="btnSingleNew_Click" />&nbsp;
                <asp:Button ID="btnView" runat="server" CssClass="BUTTON" Text="Calendar View" Width="100px" Height="25px" OnClick="btnView_Click" />&nbsp;
                 <asp:Button ID="btnCons" runat="server" CssClass="BUTTON"
                     Text="Consolidated View" Width="130px" Height="25px" OnClick="btnCons_Click" />&nbsp;
                    </td>
                    <td></td>
                </tr>
            </table>
            <br />
            <table width="80%">
                <tr>
                    <td style="width: 9.2%" />
                    <td>
                        <asp:Label ID="lblsr" runat="server" Text="Select the State"></asp:Label>
                        <asp:DropDownList ID="ddlState" runat="server" AutoPostBack="true" SkinID="ddlRequired"
                            OnSelectedIndexChanged="ddlState_SelectedIndexChanged">
                        </asp:DropDownList>
                        <asp:Label ID="lblYear" runat="server" Text="Year "></asp:Label>
                        <asp:DropDownList ID="ddlYear" runat="server" AutoPostBack="true" SkinID="ddlRequired"
                            OnSelectedIndexChanged="ddlYear_SelectedIndexChanged">
                        </asp:DropDownList>
                    </td>
                </tr>
            </table>
            <br />
            <%-- <div id="dvHeader"></div> --%>
            <table align="center" style="width: 100%">
                <tbody>
                    <tr>
                        <td colspan="2" align="center">
                            <asp:GridView ID="grdHoliday" runat="server" Width="85%" HorizontalAlign="Center"
                                AutoGenerateColumns="False" AllowPaging="True"
                                OnRowUpdating="grdHoliday_RowUpdating" OnRowEditing="grdHoliday_RowEditing"
                                OnRowDeleting="grdHoliday_RowDeleting" EmptyDataText="No Records Found"
                                OnPageIndexChanging="grdHoliday_PageIndexChanging" OnRowCreated="grdHoliday_RowCreated"
                                OnRowCancelingEdit="grdHoliday_RowCancelingEdit"
                                GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr"
                                AlternatingRowStyle-CssClass="alt" AllowSorting="True">
                                <HeaderStyle Font-Bold="False" />
                                <PagerStyle CssClass="pgr"></PagerStyle>
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="HSlno" Visible="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblHSlno" runat="server" Text='<%#Eval("Sl_No")%>'></asp:Label>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="StateCode" Visible="false" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblStateCode" runat="server" Text='<%#Eval("State_Code")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField SortExpression="Academic_Year" ItemStyle-HorizontalAlign="Center" HeaderStyle-ForeColor="white" HeaderText="Academic Year">
                                        <ItemTemplate>
                                            <asp:Label ID="lblYear" runat="server" Text='<%#Eval("Academic_Year")%>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="White"></HeaderStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField SortExpression="State_Name" HeaderText="State" HeaderStyle-ForeColor="white">
                                        <ItemTemplate>
                                            <asp:Label ID="lblState" runat="server" Text='<%#Eval("State_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Center" />
                                        <HeaderStyle ForeColor="White"></HeaderStyle>
                                        <ItemStyle HorizontalAlign="Center"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField SortExpression="Holiday_Name" HeaderStyle-ForeColor="white" HeaderText="Holiday Name" ItemStyle-HorizontalAlign="Center">
                                        <%-- <EditItemTemplate>
                                <asp:TextBox ID="txtHolidayeName"  SkinID="TxtBxAllowSymb"  runat="server"  Text='<%# Bind("Holiday_Name") %>'></asp:TextBox>
                            </EditItemTemplate>--%>
                                        <ItemTemplate>
                                            <asp:Label ID="lblHolidayName" runat="server" Text='<%# Bind("Holiday_Name") %>'></asp:Label>
                                            <asp:Label ID="lblHolidayNameSlNo" Text='<%# Bind("Holiday_Name_Sl_No") %>' runat="server" Visible="false" />
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="White"></HeaderStyle>

                                        <ItemStyle HorizontalAlign="Justify"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Month">
                                        <%-- <EditItemTemplate>
                                <asp:TextBox ID="txtHolidayeName"  SkinID="TxtBxAllowSymb"  runat="server"  Text='<%# Bind("Holiday_Name") %>'></asp:TextBox>
                            </EditItemTemplate>--%>
                                        <ItemTemplate>
                                            <asp:Label ID="lblmonth" runat="server" Text='<%# Bind("Month") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="White"></HeaderStyle>
                                        <ItemStyle HorizontalAlign="Center"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField SortExpression="Holiday_Date" HeaderStyle-ForeColor="white" HeaderText="Holiday Date" ItemStyle-HorizontalAlign="Center">
                                        <EditItemTemplate>
                                            <asp:TextBox ID="txtDate" runat="server" onkeypress="Calendar_enter(event);" SkinID="TxtBxAllowSymb" Text='<%# Bind("Holiday_Date") %>'></asp:TextBox>
                                            <asp:CalendarExtender
                                                ID="CalendarExtender1" Format="dd-MM-yyyy"
                                                TargetControlID="txtDate" runat="server" />
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="lblDate" runat="server" Text='<%# Bind("Holiday_Date") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="White"></HeaderStyle>
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:TemplateField>
                                    <%--<asp:TemplateField HeaderText="Inline Edit" HeaderStyle-HorizontalAlign="Center" Visible="true">
                            <ControlStyle Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                            </ControlStyle>  
                            <ItemStyle HorizontalAlign="Center" />                          
                            <ItemTemplate>
                                <asp:LinkButton ID="lnkbutEdit" runat="server" Enabled="true" Text="Inline Edit">
                                </asp:LinkButton>
                            </ItemTemplate>                            
                        </asp:TemplateField>--%>
                                    <asp:CommandField ShowHeader="True" EditText="Inline Edit" HeaderText="Inline Edit" HeaderStyle-HorizontalAlign="CENTER"
                                        ShowEditButton="True">
                                        <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                                        <ItemStyle ForeColor="DarkBlue"
                                            HorizontalAlign="Center" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True"></ItemStyle>
                                    </asp:CommandField>
                                    <%-- <asp:HyperLinkField HeaderText="Edit" Text="Edit" DataNavigateUrlFormatString="HolidayFixation_old.aspx?Sl_No={0}"
                                DataNavigateUrlFields="Sl_No">
                                <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                </ControlStyle>
                                <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                            </asp:HyperLinkField>    --%>
                                    <asp:TemplateField HeaderText="Delete" HeaderStyle-HorizontalAlign="Center" Visible="true">
                                        <ControlStyle ForeColor="#CC0066" Font-Size="XX-Small" Font-Names="Verdana"
                                            Font-Bold="True"></ControlStyle>
                                        <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                                        <ItemStyle HorizontalAlign="Center" Font-Bold="False"></ItemStyle>
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkbutDel" runat="server" CommandArgument='<%# Eval("Sl_No") %>'
                                                CommandName="Delete" OnClientClick="return confirm('Do you want to delete the Holiday');">Delete
                                            </asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                            </asp:GridView>
                            <asp:Label ID="lblMessage" runat="server"></asp:Label>
                            <asp:Label ID="lbl_Old_Date_Tmp" Text="" Visible="false" runat="server" />
                        </td>
                    </tr>
                </tbody>
            </table>
            <table style="border-spacing: 40px;">
                <tr>
                    <td>
                        <p>
                            &nbsp;
                        </p>
                    </td>
                </tr>
            </table>
            <center>
                <asp:UpdatePanel ID="upStateWiseHoliday" runat="server">
                    <ContentTemplate>
                        <div id="divHtransfer" runat="server" visible="false">
                            <asp:Label ID="lblHtransfer" runat="server" Style="font-size: 14px; text-align: center;"
                                ForeColor="#8A2EE6" Font-Bold="True" Font-Names="Verdana" Text="Holiday Transfer - Division"
                                CssClass="under">
                            </asp:Label><br />
                            <table width="80%">
                                <tr>
                                    <td colspan="1">
                                        <br />
                                        <asp:Label ID="lbldivi" runat="server" Text="Division Name:" Width="100px"
                                            SkinID="lblMand"></asp:Label>
                                        <asp:DropDownList ID="ddlDivision" runat="server" SkinID="ddlRequired"
                                            OnSelectedIndexChanged="ddlDivision_SelectedIndexChanged"
                                            AutoPostBack="true">
                                        </asp:DropDownList>
                                    </td>
                                    <td colspan="2">
                                        <br />
                                        <asp:DropDownList ID="ddlDDivision" runat="server" SkinID="ddlRequired"
                                            OnSelectedIndexChanged="ddlDDivision_SelectedIndexChanged"
                                            AutoPostBack="true" Visible="false">
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="1">
                                        <asp:Label ID="lblTState" runat="server" Text="State:" Width="100px" Visible="false"
                                            SkinID="lblMand"></asp:Label>
                                        <asp:CheckBoxList ID="cblTState" Width="85%" Font-Size="8pt" runat="server"
                                            OnSelectedIndexChanged="cblTState_SelectedIndexChanged"
                                            RepeatColumns="2" DataTextField="Ch_Name" DataValueField="Ch_Code" AutoPostBack="true"
                                            CssClass="chkChoice">
                                        </asp:CheckBoxList>
                                        <%--OnSelectedIndexChanged="cblTState_SelectedIndexChanged"--%>
                                    </td>
                                    <td colspan="2">
                                        <asp:Label ID="lblDState" runat="server" Text="State:" Width="100px" Visible="false"
                                            SkinID="lblMand"></asp:Label>
                                        <asp:CheckBoxList ID="cblDState" Width="85%" Font-Size="8pt" runat="server"
                                            RepeatColumns="2" DataTextField="statename" DataValueField="state_code"
                                            CssClass="chkChoice" Enabled="false">
                                        </asp:CheckBoxList>
                                    </td>
                                </tr>
                            </table>
                            <br />
                            <asp:Button ID="btnTransfer" runat="server" CssClass="BUTTON" Text="Transfer" 
                                Width="70px" Height="25px" Visible="false" OnClick="btnTransfer_Click" OnClientClick="return ValidateEmptyValue()" />
                            <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="BUTTON" OnClick="btnClear_Click"
                                Width="70px" Height="25px" Visible="false" />
                        </div>
                    </ContentTemplate>
                </asp:UpdatePanel>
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
