<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Miscellanious_Zoom.aspx.cs" Inherits="MasterFiles_MR_Miscellanious_Zoom" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Expense Statement</title>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
     
   
     <style type="text/css">
             table {
    border-collapse: collapse;
}

.tdHead
{
background: #c2f0f0; /* Old browsers */


}
.tblHead
{
background: #c2f0f0;
}
.mainGrid
{
background: #c2f0f0; /* Old browsers */

}
</style>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
<script type="text/javascript" language="javascript">
    $(function () {
        $('#btnExcel').click(function () {

            var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
            location.href = url
            return false
        })
    })
    </script>
   
</head>
<script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
  
<body class="bodycss">
    <form id="form1" runat="server">
 
    <div class="mainDiv" id="mainDiv" runat="server" visible="true">
   
  <asp:Panel id="pnlContents" runat="server" style="font-size:2pt">
     <center><font size="1" face="Verdana, Arial, Helvetica, sans-serif"><b><u>Miscellaneous View For The month of <span id="mnthtxtId" runat="server"></span>-<span id="yrtxtId" runat="server"></span></u></b></font></center>
 
     
 <div id="MainId" runat="server" visible="true">
     <table  width="100%" align="center">
                <tbody>
                <tr>
<td align="left"  style="font-weight:bold;font-size:small;" id="fieldforceId" runat="server"></td>
<td align="left" style="font-weight:bold;font-size:small;" id="hqId" runat="server"></td>
<td align="right" style="font-weight:bold;font-size:small;" id="empId" runat="server"></td>
</tr>
                    <tr>
                        <td align="right" colspan="3">
                           

                                <asp:GridView ID="grdExpMain" runat="server" Width="100%" HorizontalAlign="Center"
                                AutoGenerateColumns="false" Font-Size="10" EmptyDataText="No Records Found" GridLines="None" 
                                CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt" ShowFooter="true" OnRowDataBound="grdExpense_RowDataBound" >
                                <HeaderStyle Font-Bold="true" />
                                <PagerStyle CssClass="pgr"></PagerStyle>
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                 <FooterStyle Width="60px"  BorderStyle="Solid"  BorderWidth="1px" BorderColor="Black"
                                            HorizontalAlign="center"></FooterStyle>
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        <ItemTemplate>
                                           
                                            <asp:Label ID="lblSNo" runat="server" Text='<%# (grdExpMain.PageIndex * grdExpMain.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Miscellaneous" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center">
                                        </ItemStyle>
                                         <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lbl_Mis" runat="server" Text='<%# Bind("Paritulars") %>'></asp:Label>
                                        </ItemTemplate>
                                          <FooterTemplate >
                                        <asp:Label ID="lblTotal" style="color:Red;font-weight:bold" runat="server" Text="Total"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Amount" ItemStyle-HorizontalAlign="Left">
                                        <ControlStyle></ControlStyle>
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9" HorizontalAlign="center">
                                        </ItemStyle>
                                         <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="#9AA3A9"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lbl_MisAmt" runat="server" Text='<%# Bind("Amt") %>'></asp:Label>
                                        </ItemTemplate>
                                         <FooterTemplate>
                                          <asp:Label ID="ftlblMisAmt" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                   
                                </Columns>
                                <EmptyDataRowStyle ForeColor="#9AA3A9" Height="5px" BorderColor="#9AA3A9"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>
                </tbody>
            </table>
            

    </div>
    </asp:Panel>
    </div>
    
    </form>

</body>

</html>
