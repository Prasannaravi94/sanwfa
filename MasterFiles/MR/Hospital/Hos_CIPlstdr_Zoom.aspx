<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Hos_CIPlstdr_Zoom.aspx.cs" Inherits="MasterFiles_MR_Hospital_Hos_CIPlstdr_Zoom" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
        <title></title>
 

    <%-- <script type="text/javascript">
         $(document).ready(function () {
             $(".btnLstDr").mouseover(function () {
                 $(this).css("color", "Fuchsia");
                 $(this).css("font-weight", "bolder");
                 $(this).css("font-size", "13px");
             });
         });
             </script>--%>

       <script type="text/javascript" language="Javascript">
           function RefreshParent() {
               window.opener.document.getElementById('form1').click();
               window.close();
           }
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
         <div align="center">
                        <asp:Label ID="lblHead" runat="server" Text="Hospital-CIP-Listeddr View" Font-Underline="True"
                            Font-Bold="True" Font-Names="Verdana" Font-Size="11pt"></asp:Label>
                        <br />
                        <asp:Label ID="LblForceName" runat="server" Font-Bold="True" Font-Names="Verdana"
                            Font-Size="9pt"></asp:Label>
             <br/>
              <asp:Label ID="typecnt" runat="server" Font-Bold="True" Font-Names="Verdana"
                            Font-Size="9pt"></asp:Label>
                    </div>
              <asp:Panel ID="Panel1" runat="server">
                            <table width="80%">
                                <caption>
                                    <asp:GridView ID="Grd_HosCIP" runat="server" AlternatingRowStyle-CssClass="alt"
                                        AutoGenerateColumns="true" CssClass="mGrid" EmptyDataText="No Records Found"
                                     
                                        GridLines="Both" HorizontalAlign="Center" BorderWidth="1" OnRowCreated="Grd_HosCIP_RowCreated" 
                                         ShowHeader="False" Width="90%" Font-Names="calibri"  
                                        Font-Size="Small">
                                        <HeaderStyle Font-Bold="False" />
                                        <PagerStyle CssClass="pgr" />
                                        <SelectedRowStyle BackColor="BurlyWood" />
                                        <AlternatingRowStyle CssClass="alt" />
                                        <RowStyle HorizontalAlign="left" VerticalAlign="Middle" Font-Size="Small" Font-Names="calibri" />
                                        <Columns>
                                        </Columns>
                                        <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" BorderStyle="Solid"
                                            BorderWidth="2" Font-Bold="True" ForeColor="Black" Height="5px" HorizontalAlign="Center"
                                            VerticalAlign="Middle" />
                                    </asp:GridView>
                                </caption>
                            </table>
                        </asp:Panel>
    
    </div>
    </form>
</body>
</html>
