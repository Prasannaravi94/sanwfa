<%--<%@ Page Language="C#" AutoEventWireup="true" CodeFile="call_check.aspx.cs" Inherits="MasterFiles_call_check" %>--%>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>



    <%@ Page Title="" Language="C#" MasterPageFile="~/Admin.master" AutoEventWireup="true"
    CodeFile="call_check.aspx.cs" Inherits="MasterFiles_call_check" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style type="text/css">
      td.stylespc
        {
            padding-bottom: 5px;
            padding-right: 5px;
        }
        .auto-style1 {
            width: 114px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="Server">
    <script type="text/javascript">

        function OpenNewWindow() {
            var elemField = document.getElementById("<%= ddlFieldForce.ClientID %>");
            var ddlFromMonth = document.getElementById("<%= ddlFromMonth.ClientID %>");
            var ddlFromYear = document.getElementById("<%= ddlFromYear.ClientID %>");
        <%--  var ddlToMonth = document.getElementById("<%= ddlToMonth.ClientID %>");
            var ddlToYear = document.getElementById("<%= ddlToYear.ClientID %>");--%>
            var ddlmode = document.getElementById("<%= ddlmode.ClientID %>");

            var sf = elemField.selectedIndex;
            var fmSI = ddlFromMonth.selectedIndex;
            var fySI = ddlFromYear.selectedIndex;
            //var tmSI = ddlToMonth.selectedIndex;
            //var tySI = ddlToYear.selectedIndex;
            var mode = ddlmode.selectedIndex;
            if (sf == 0) {
                alert("Please select FieldForce!!");
                elemField.focus();
                return false;
            }
            else if (fmSI == 0) {
                alert("Please select From Month!!");
                ddlFromMonth.focus();
                return false;
            }
            if (fySI == 0) {
                alert("Please select From Year!!");
                ddlFromYear.focus();
                return false;
            }
            //else if (tmSI == 0) {
            //    alert("Please select To Month!!");
            //    ddlToMonth.focus();
            //    return false;
            //}
//            else if (tySI == 0) {
//                alert("Please select To Year!!");
//                ddlToYear.focus();
//                return false;
//            }
            var sfCode = elemField.options[sf].value;
            var fmCode = ddlFromMonth.options[fmSI].value;
            var fyCode = ddlFromYear.options[fySI].value;
            //var tmCode = ddlToMonth.options[tmSI].value;
            //var tyCode = ddlToYear.options[tySI].value;
            //var radiomode = chkmode.options[chkmode].value;
            var mcode =ddlmode.options[mode].text;

            window.open('AnalysisReports/rptcallcheck.aspx?sf_code=' + sfCode + '&sf_name=' + elemField.options[sf].text + '&fromMonthName=' + ddlFromMonth.options[fmSI].text + '&Frm_Month=' + fmCode + '&Frm_year=' + fyCode +  '&ddlmode=' + mcode + '', null, 'height=600, width=900,left=0,top=0, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no,menubar=no');

            return false;
        }

    </script>
 <div id="Divid" runat="server">
        </div>
    <center>
        <table>
            <tr>
                <td align="center" style="color: #8A2EE6; font-family: Verdana; font-weight: bold; text-transform: capitalize; font-size: 14px; text-align: center;">
                    <asp:Label ID="lblHead" runat="server" Text="Call Checkin" Font-Underline="True"
                        Font-Bold="True"></asp:Label>
                </td>
            </tr>
        </table>
    </center>
    <br />
    <center>
        <table >
            <tr>
                <td align="left" class="stylespc" style="height: 33px; width: 114px;">
                    <asp:Label ID="lblFieldForceName" runat="server" Text="Field Force Name" SkinID="lblMand"></asp:Label>
                </td>
                <td align="left" class="stylespc" style="height: 33px">
                    <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired">
                    </asp:DropDownList>
                    <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired"></asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td align="left" class="stylespc" style="height: 46px; width: 114px;">
                    <asp:Label ID="lblFromMonth" runat="server" Text=" Month" SkinID="lblMand"></asp:Label>
                </td>
                <td align="left" class="stylespc" style="height: 46px">
                    &nbsp;<asp:DropDownList ID="ddlFromMonth" runat="server" SkinID="ddlRequired">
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
                <td align="left" class="stylespc" style="height: 48px; width: 114px;">
              
                    <asp:Label ID="lblFromYear" runat="server" Text=" Year" SkinID="lblMand"></asp:Label>
              
                </td>
                <td align="left" class="stylespc" style="height: 48px">
              
                    <asp:DropDownList ID="ddlFromYear" runat="server" SkinID="ddlRequired">
                        <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                        <asp:ListItem Value="2014" Text="2014"></asp:ListItem>
                        <asp:ListItem Value="2015" Text="2015"></asp:ListItem>
                        <asp:ListItem Value="2016" Text="2016"></asp:ListItem>
                        <asp:ListItem Value="2017" Text="2017"></asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">
                     <asp:Label ID="Lblchk" runat="server" Text="check Mode" SkinID="lblMand"></asp:Label>
                    </td>
                    &nbsp;
                <td>  <asp:DropDownList ID="ddlmode" runat="server" SkinID="ddlRequired">
                        <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                        <asp:ListItem Value="1" Text="Doctor"></asp:ListItem>
                        <asp:ListItem Value="2" Text="Chemist"></asp:ListItem>
                        <asp:ListItem Value="3" Text="Stockist"></asp:ListItem>
                        <asp:ListItem Value="4" Text="Unlisted Doctor"></asp:ListItem>
                        <asp:ListItem Value="5" Text="Hospital"></asp:ListItem>
                        <asp:ListItem Value="6" Text="CIP"></asp:ListItem>
                      


                    </asp:DropDownList>
                     
               
                </td>
            </tr>
           <%-- <tr>
                <td colspan="4">--%>
                 
               <%-- </td>
            </tr>--%>
        </table>
        <br />
        <center>
           <asp:Button ID="CmdView" runat="server" Text="View" OnClientClick="OpenNewWindow();return false;" CssClass="BUTTON"/>
        </center>
    </center>
</asp:Content>
