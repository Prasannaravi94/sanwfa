<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Option_Expense_Lock.aspx.cs" Inherits="MasterFiles_Option_Expense_Lock" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
    <script type="" language="javascript">
    function validate() {
    
    if (confirm('Do you want to Release?')) {
        if (confirm('Are you sure?')) {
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
   </script>
<body>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
        <br />
        <center>
            <u><b>SS Entry Lock Release<br />( after Primary Upload )</b></u></center>
        <br />
        <center>
            <table>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblSubstk" runat="server" SkinID="lblMand" Text="Stockist Name"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlSTK" runat="server" SkinID="ddlRequired" Visible="true">
                            <asp:ListItem Value="All" Text="-- All Stockist --"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblMonth" runat="server" SkinID="lblMand" Text="Month"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="monthId" SkinID="ddlRequired" runat="server">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblYr" runat="server" SkinID="lblMand" Text="Year"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="yearID" runat="server" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td>
                        &nbsp;&nbsp;&nbsp;
                    </td>
                    <td>
                        <asp:Button ID="btnSF" runat="server" Width="100px" Height="25px" Text="Lock Release" CssClass="BUTTON" OnClientClick="return validate();"
                            OnClick="btn_LockSubmit" />
                    </td>
                </tr>
            </table>
        </center>
        <br />
    </div>
    </form>
</body>
</html>
