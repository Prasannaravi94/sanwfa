<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TP_Dump.aspx.cs" Inherits="MasterFiles_AnalysisReports_TP_Dump" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Tour Plan Dump</title>
    <style type="text/css">
        .padding {
            padding: 3px;
        }

        .chkboxLocation label {
            padding-left: 5px;
        }

        td.stylespc {
            padding-bottom: 5px;
            padding-right: 5px;
        }
    </style>
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>


</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div id="Divid" runat="server">
            </div>
            <br />
             <center>
            <table>
                <tr>
                    <td align="left" class="stylespc">
                                        <asp:Label ID="Label1" runat="server" Text="Month" CssClass="label"></asp:Label>
                        </td>
                    <td align="left" class="stylespc">
                                        <asp:DropDownList ID="ddlMonth" runat="server"  CssClass="nice-select">
                                            <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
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
                                        <asp:Label ID="Label3" runat="server" CssClass="label" Text="Year"></asp:Label>
                        </td>
                    <td align="left" class="stylespc">
                                        <asp:DropDownList ID="ddlYear" runat="server" Width="80px"  CssClass="nice-select">
                                            <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                                        </asp:DropDownList>
                                     </td>
                       </tr>
                <tr>
                    <td align="left" class="stylespc">
                                        <asp:Label ID="Label2" runat="server" CssClass="label" Text="Mode"></asp:Label>
                        </td>
                    <td align="left" class="stylespc">
                                        <asp:DropDownList ID="ddlMode" runat="server" Width="80px"  CssClass="nice-select">
                                            <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                                            <asp:ListItem Value="MR" Text="MR"></asp:ListItem>
                                            <asp:ListItem Value="MGR" Text="MGR"></asp:ListItem>
                                        </asp:DropDownList>
                                     </td>
                            <br />
                             </tr>
                
            </table>
            <br />
            <center>
                                <asp:LinkButton ID="btnSubmit" runat="server" Font-Size="Medium" Font-Bold="true"
                                    Text="Download Excel" OnClick="btnSubmit_Click" />
                            </center>
                                </div>
                        
                   
                
        <script src="//cdnjs.cloudflare.com/ajax/libs/select2/4.0.3/js/select2.full.min.js" type="text/javascript"></script>
    </form>
</body>
</html>
