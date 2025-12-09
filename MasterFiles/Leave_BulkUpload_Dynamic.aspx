<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Leave_BulkUpload_Dynamic.aspx.cs" Inherits="MasterFiles_Leave_BulkUpload_Dynamic" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Leave Upload</title>
    <style type="text/css">
        td.stylespc {
            padding-bottom: 5px;
            padding-right: 5px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <ucl:Menu ID="menu1" runat="server" />
        <br />
        <div>
            <center>
                <asp:Panel ID="pnlSalesForce" Width="90%" runat="server">
                    <table cellpadding="5px" cellspacing="5px" style="border: 1px solid Black; background-color: White; height: 350px" width="60%">
                        <tr>
                            <td>
                                <br />
                            </td>
                        </tr>
                        <tr>

                            <td align="center" class="stylespc">
                                <table align="center" width="300px">

                                    <tr>
                                        <td class="stylespc">
                                            <asp:Label ID="lblToYear" runat="server" Text="Financial Year" SkinID="lblMand"></asp:Label>
                                            <asp:DropDownList ID="ddlYear" runat="server" Width="150px" SkinID="ddlRequired">
                                                <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                                            </asp:DropDownList>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:Label ID="lblExcel" runat="server" SkinID="lblMand" Font-Size="Small" Font-Names="Verdana">Excel file</asp:Label>
                                            <asp:FileUpload ID="FlUploadcsv" runat="server" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td></td>
                                    </tr>
                                    <tr>
                                        <td align="center">
                                            <asp:Button ID="Button1" runat="server" Width="70px" Height="25px" BackColor="BurlyWood"
                                                Font-Size="Medium" Text="Upload" OnClick="btnUpload_Click" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <br />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="border: 1px solid Black; padding-left: 80px;">
                                            <asp:Label ID="lblIns" runat="server" Text="Note:" ForeColor="Red"></asp:Label>
                                            &nbsp; &nbsp;
                                        <asp:Label ID="Label1" runat="server" Font-Size="11px" Font-Names="Verdana" Width="280px"
                                            Text="1) Sheet Name Must be 'Leave_Upload'"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <br />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center">
                                            <asp:Label ID="lblExc" runat="server" Text="Excel Format File" Font-Size="Medium"></asp:Label>
                                            <asp:LinkButton ID="lnkDownload" runat="server" Font-Size="12px" Font-Names="Verdana"
                                                Text="Download Here" OnClick="lnkDownload_Click">  
                                            </asp:LinkButton>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:Panel ID="pnlDr" runat="server" Visible="false">
                                                <center>
                                                    <img src="../../Images/arrowdown1.gif" height="80px" alt="" />
                                                    <h2 style="color: Red; font-weight: bold; font-size: x-large">Not Uploaded List</h2>
                                                    <div class="single-des clearfix">
                                                        <asp:GridView ID="GrdFixation" runat="server" Width="100%" 
                                                            CssClass="table" HeaderStyle-ForeColor="White" HeaderStyle-BackColor="Teal" PagerStyle-CssClass="gridview1" AlternatingRowStyle-CssClass="alt"> <%-- OnRowDataBound="GrdFixation_RowDataBound"--%>

                                                            <Columns>
                                                            </Columns>
                                                            <EmptyDataRowStyle CssClass="no-result-area" />
                                                        </asp:GridView>

                                                        <asp:Label ID="Label2" runat="server" Text="Download Not Uploaded List" CssClass="label"></asp:Label>
                                                        <asp:LinkButton ID="lnlnot" runat="server"
                                                            Text="Download Here" OnClick="lnlnot_Click"> 
                                                        </asp:LinkButton>
                                                    </div>

                                                </center>
                                            </asp:Panel>

                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                    </table>
                </asp:Panel>
            </center>
        </div>
    </form>
</body>
</html>
