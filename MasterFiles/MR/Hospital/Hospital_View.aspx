<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Hospital_View.aspx.cs" Inherits="MasterFiles_MR_Hospital_Hospital_View" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hospital View</title>
     <link type="text/css" rel="stylesheet" href="../../../css/style.css" />  
       <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />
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
            margin-right:35px;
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
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <div id="Divid" runat="server"></div> 
           <center>
     <asp:Panel ID="pnlSf" runat="server">
        <table>
            <tr>
                <td>
                    <asp:Label ID="lblSF" runat="server" Text="Field Force Name " SkinID="lblMand"></asp:Label>
                </td>
                <td>&nbsp;
                <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA" 
            ToolTip="Enter Text Here"></asp:TextBox>
                    <asp:DropDownList ID="ddlFieldForce" runat="server" Width="300px" SkinID="ddlRequired" >
                    </asp:DropDownList>
                </td>
                <td>&nbsp;
                    <asp:Button ID="Button1" runat="server" Text="Go" OnClick="btnGo_Click" CssClass="BUTTON" />
                </td>
            </tr>
        </table>
   </asp:Panel>
               </center>
         <br/>
          <asp:Panel ID="pnltype" runat="server" Visible="false">
    <table style="width: 100%">
        <tr>
            <td width="55%">
            </td>
            <td align="right" width="10%">
                <asp:Label ID="lblType" runat="server" Text="Type" SkinID="lblMand"></asp:Label>
            </td>
            <td align="right" width="8%">&nbsp;
                <asp:DropDownList ID="rdoType" runat="server" SkinID="ddlRequired">
                    <asp:ListItem Value="0" Text="Class" Selected="True"></asp:ListItem>
                   
                </asp:DropDownList>
            </td>
            <td>&nbsp;
                <asp:Button ID="btnGo" runat="server" CssClass="BUTTON" Text=">>" OnClick="btnGo_Click" />
            </td>
        </tr>
    </table>
    </asp:Panel>
         <br />
    <center>
        <asp:Table ID="tbl" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both" 
            Width="60%">
        </asp:Table>
         <asp:Label ID="lblNoRecord" runat="server" Width="60%" ForeColor="Black" BackColor="AliceBlue" Visible="false" Height="20px" BorderColor="Black"  BorderStyle="Solid" BorderWidth="2" Font-Bold="True" >No Records Found</asp:Label>
         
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
