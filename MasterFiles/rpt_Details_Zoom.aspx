<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rpt_Details_Zoom.aspx.cs" Inherits="MasterFiles_Reports_rptExp_Consolidated_View" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title></title>
<%--    <link type="text/css" rel="stylesheet" href="../../css/style.css" />--%>

    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
   <%-- <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>--%>
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
     <script type="text/javascript" language="javascript">
         $(function () {
             $('#btnExcel').click(function () {
                 var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                 location.href = url
                 return false
             })
         })
    </script>
    <script type="text/javascript">
        $(document).ready(function () {
            $(".btnDrSn").mouseover(function () {
                $(this).css("color", "Fuchsia");
                $(this).css("font-weight", "bolder");
                $(this).css("font-size", "15px");
            });
            $(".btnDrSn").mouseout(function () {
                $(this).css("color", "blue");
                $(this).css("font-weight", "normal");
                $(this).css("font-size", "13px");
            });
        });
    </script>  
   
    <script language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
        function popzoom(sfcode) {
            var mnth = document.getElementById('<%# hidmnth.ClientID%>').value;
            var yr = document.getElementById('<%# hidyr.ClientID%>').value;
            strOpen = "Miscellanious_Zoom.aspx?sf_code=" + sfcode + "&month=" + mnth + "&year=" + yr + "",
             window.open(strOpen, 'popWindow', 'toolbar=0,scrollbars=1,location=0,statusbar=1,menubar=0,resizable=1,width=300,height=200,left = 0,top = 0');
            return false;
        }
    </script>

    <script type="text/javascript">
        $(document).ready(function () {
            
            $('#btndelete').click(function () {
                if ($("#txtdate").val() != "") {
                    alert("do you want to delete MyDayPlan");
                    $('#txtdate').focus();
                    return true;
                }
            });
               
         });
       
    </script>
    <style type="text/css">
      * {
            padding: 0px; 
            margin-left: 0px;
            margin-right: 0px;
            margin-top: 0px;
        }
	
        .mGrid
        {
            width: 100%; /*background:url(menubg.gif) center center repeat-x;*/
            background: white;
        }
        .mGrid td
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
        
        
        .mGrid th
        {
            padding: 4px 2px;
            color: white;
            background: #A6A6D2;
            border-color: Black;
            border-left: solid 1px Black;
            border-right: solid 1px Black;
            border-top: solid 1px Black;
            border-bottom: solid 1px Black;
            font-weight: normal;
            font-size: small;
            font-family: Calibri;
        }
        
        .mGrid .pgr
        {
            background: #A6A6D2;
        }
        .mGrid .pgr table
        {
            margin: 5px 0;
        }
        .mGrid .pgr td
        {
            border-width: 0;
            padding: 0 6px;
            text-align: left;
            border-left: solid 1px #666;
            font-weight: bold;
            color: White;
            line-height: 12px;
        }
        .mGrid .pgr th
        {
            background: #A6A6D2;
        }
        .mGrid .pgr a
        {
            color: #666;
            text-decoration: none;
        }
        .mGrid .pgr a:hover
        {
            color: #000;
            text-decoration: none;
        }
        td.stylespc
        {
            padding-bottom: 5px;
            padding-right: 5px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <asp:Panel ID="pnlbutton" runat="server">
        <table width="100%">
            <tr>
                <td width="80%">
                </td>
                <td align="right">
                    <table>
                        <tr>
                            <td>
                                <asp:Button ID="btnPrint" runat="server" Visible="false" Text="Print" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                     />
                            </td>
                            <td>
                                <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                     />
                            </td>
                            <td>
                                <asp:Button ID="btnPDF" runat="server" Text="PDF" Visible="false" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px" 
                                     />
                            </td>
                            <td>
                                <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                    OnClientClick="RefreshParent()" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
    </asp:Panel>
   <asp:Panel ID="pnlContents" runat="server">
       <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server" ScriptMode="Release">
        </asp:ToolkitScriptManager>
            <table width="100%" align="center">
                <tbody>
                    <tr>
                        <td align="center" colspan="3">
                            <asp:Label ID="lblHead" runat="server" Font-Underline="True" Font-Size="Small" Font-Bold="True"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td width="40%">
                            <asp:Label ID="lblFieldForceName" SkinID="lblMand" Font-Bold="true" runat="server"></asp:Label>
                        </td>
                        <td>
                            <asp:Label ID="lblHQ" Font-Bold="true" SkinID="lblMand" runat="server"></asp:Label>
                        </td>
                        <td>
                            <asp:Label ID="lblDesig" Font-Bold="true" SkinID="lblMand" runat="server"></asp:Label>
                        </td>
                         <td>
                         <asp:HiddenField ID="hidmnth" runat="server" />
                        <asp:HiddenField ID="hidyr" runat="server" />
                       <asp:HiddenField ID="hiddiv" runat="server" /></td>
                    </tr>
                    <tr>
                        <td align="right" class="stylespc">
                             <asp:Label ID="lblfrom" Visible="false" runat="server" SkinID="lblMand" Text="Date" ></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:TextBox ID="txtEffFrom" runat="server"  Visible="false" SkinID="MandTxtBox" style="visibility: visible;" ></asp:TextBox>
                            <asp:CalendarExtender ID="CalendarExtender1" Format="dd/MM/yyyy" TargetControlID="txtEffFrom"
                                runat="server" />
                             
                            <asp:Button ID="btngo"  runat="server"  Visible="false" Text="Go" Width="35px"
                            Height="25px" CssClass="BUTTON" onclick="btngo_Click"></asp:Button>
                        </td>
                        <td align="left" class="stylespc">
                        </td>
                        
                    </tr>
                    <tr>
                        <td align="right" class="stylespc">
                    <asp:Label ID="lblFF" runat="server" Text="FieldForce Name" SkinID="lblMand"></asp:Label>
                   </td>
                   <td>
                    <asp:DropDownList ID="ddlFFType" runat="server" AutoPostBack="true"
                        onselectedindexchanged="ddlFFType_SelectedIndexChanged" SkinID="ddlRequired">
                        <asp:ListItem Value="0" Text="Alphabetical"></asp:ListItem>
                        <asp:ListItem Value="1" Text="Team" Selected="True"></asp:ListItem>
                    </asp:DropDownList>
                     <asp:DropDownList ID="ddlAlpha" runat="server" AutoPostBack="true" Visible="false"
                        onselectedindexchanged="ddlAlpha_SelectedIndexChanged" SkinID="ddlRequired">
                    </asp:DropDownList>

                    <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired"></asp:DropDownList>
                    <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired"></asp:DropDownList>

                </td>
                    </tr>
                    <tr>

                        <td align="right" class="stylespc">
                            <asp:Label ID="Label1" runat="server" SkinID="lblMand" Text="My Day Plan Delete"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:TextBox ID="txtdate" runat="server" SkinID="MandTxtBox" style="visibility: visible;" ></asp:TextBox>
                            <asp:CalendarExtender ID="CalendarExtender2" Format="dd/MM/yyyy" TargetControlID="txtdate"
                                runat="server" />                             
                        </td>
                         </tr>
                        <tr>
                        <td align="right" class="stylespc">
                        <asp:Button ID="btndelete"  runat="server" Text="Delete" Width="50px"
                            Height="25px" CssClass="BUTTON" onclick="btndelete_Click"></asp:Button>
                             </td>
                            </tr>
                   
                </tbody>
             </table>
       <br />
       <br />
       <br />
       <br />
       <br />

            <table width="100%" align="center">
                <tbody>
                    <tr>
                        
                        <td align="center">
                            <asp:Label ID="lblcode" runat="server" Text="Worktype Code" Visible="false"></asp:Label>                          
                        </td>
                    </tr>
                    <tr>                        
                        <td align="center">
                            <asp:Label ID="lblname" runat="server" Text="Worktype Name"></asp:Label>
                        </td>
                    </tr>
                    <tr>                        
                        <td align="center">
                            <asp:Label ID="fieldwrk" runat="server" Text="Fieldwork Indicator"></asp:Label>
                        </td>
                    </tr>
                    <tr>                        
                        <td align="center">
                            <asp:Label ID="div" runat="server" Text="Division Code"></asp:Label>
                        </td>
                    </tr>
                    <tr>                        
                        <td align="center">
                            <asp:Label ID="Record" runat="server" Text="DCR flag value"></asp:Label>
                        </td>
                    </tr>
                    <tr>                        
                        <td align="center">
                            <asp:Label ID="missed" runat="server" Text="Missed Flag"></asp:Label>
                        </td>
                    </tr>
                    <tr>                        
                        <td align="center">
                            <asp:Label ID="delay" runat="server" Text="Delayed Flag"></asp:Label>
                        </td>
                    </tr>
                    <tr>                        
                        <td align="center">
                            <asp:Label ID="leave" runat="server" Text="Leave Form"></asp:Label>
                        </td>
                    </tr>
                </tbody>
            </table>
        </asp:Panel>
    </div>
	
    </form>
</body>
</html>
