<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Manager_MissedCall_Cip_view_zoom.aspx.cs" Inherits="MIS_Reports_Manager_MissedCall_Cip_view_zoom" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Manager Missed Call - View</title>
       <link type="text/css" rel="stylesheet" href="../../css/repstyle.css" />
    <style type="text/css">
        .tr_det_head
        {
            font-family: Verdana;
            color: White;
            font-size: 9pt;
            height: 22px;
            font-weight: bold;
            font-family: Calibri;
            background: #0097AC;
            border-color: Black;
            border-style: solid;
        }
         .mGrids {
            text-align:left !important;
        }
    </style>
      <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script type="text/javascript">
        function PrintPanel() {
            var panel = document.getElementById("<%=pnlContents.ClientID %>");
            var printWindow = window.open('', '', 'height=400,width=800');
            printWindow.document.write('<html><head>');
            printWindow.document.write('</head><body >');
            printWindow.document.write(panel.innerHTML);
            printWindow.document.write('</body></html>');
            printWindow.document.close();
            setTimeout(function () {
                printWindow.print();
            }, 500);
            return false;
        }
    </script>
    <script type="text/javascript">
        $(function () {
            $('#btnExcel').click(function () {
                var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                location.href = url
                return false
            })
        })
    </script>
    <script type="text/javascript" language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
    </script>
       <script type = "text/javascript">
           var popUpObj;
           debugger
           function showMissedDR(sfcode, fmon, div_code, fyr, cmode, vmode, cnt) {
               //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
               popUpObj = window.open("MissedCipList.aspx?sfcode=" + sfcode + "&FMonth=" + fmon + "&div_code=" + div_code + "&FYear=" + fyr + "&cMode=" + cmode + "&vMode=" + vmode + "&cnt=" + cnt,
            "_blank",
    "ModalPopUp," +
    "0," +
    "toolbar=no," +
    "scrollbars=yes," +
    "location=no," +
    "statusbar=no," +
    "menubar=no," +
    "addressbar=no," +
    "resizable=yes," +
    "width=800," +
    "height=600," +
    "left = 0," +
    "top = 0"
    );
               popUpObj.focus();
               //  LoadModalDiv();
               $(popUpObj.document.body).ready(function () {

                   var ImgSrc = "https://s17.postimg.org/his04fcbz/v00106.gif"


                   $(popUpObj.document.body).append('<div><p style="color:red;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:200px; height: 200px;position: fixed;top: 10%;left: 10%;"  alt="" /></div>');


               });
           }

    </script>
</head>
    <body>
    <form id="form1" runat="server">
    <div>
        <br />
        <center>
            <br />
            <table width="100%">
                <tr>
                    <td width="80%">
                    </td>
                    <td align="right">
                        <table>
                            <tr style="float: right; margin-right: 10px;">
                                <td>
                                    <asp:ImageButton ID="btnPrint" ImageUrl="~/Images/printer.png" runat="server" Width="35px"
                                        Height="30px" OnClientClick="return PrintPanel();" />&nbsp;&nbsp;&nbsp;
                                </td>
                                <td>
                                    <asp:ImageButton ID="btnExcel" ImageUrl="~/Images/Excels.png" runat="server" Height="30px"
                                        Width="35px" />&nbsp;&nbsp;&nbsp;
                                </td>
                                <td>
                                    <asp:ImageButton ID="btnClose" ImageUrl="~/Images/closebtn.png" runat="server" Height="30px"
                                        Width="35px" OnClientClick="RefreshParent()" />
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
            <br />
            <br />
            <asp:Panel ID="pnlContents" runat="server">
                <center>
                    <div align="center">
                        <asp:Label ID="lblHead" runat="server" Text="Visit Details for the month of " Font-Underline="True"
                            Font-Bold="True" Font-Names="Verdana" Font-Size="11pt"></asp:Label>
                        <br />
                        <asp:Label ID="LblForceName" runat="server" Font-Bold="True" Font-Names="Verdana"
                            Font-Size="9pt"></asp:Label>
                    </div>
                </center>
                <br />
                <left>
                  <asp:Panel ID="Panel1" runat="server">
                    <table width="95%"> 
                        <caption>
                            <asp:GridView ID="GrdFixation" runat="server" AlternatingRowStyle-CssClass="alt" 
                                AutoGenerateColumns="true" CssClass="mGrids" EmptyDataText="No Records Found" 
                                GridLines="Both" HorizontalAlign="Left"  BorderWidth="1"
                                OnRowCreated="GrdFixation_RowCreated" onrowdatabound="GrdFixation_RowDataBound" 
                                ShowHeader="False" Width="90%">
                                <HeaderStyle Font-Bold="False" />
                                <PagerStyle CssClass="pgr" />
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt" />
                                <RowStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                <Columns>
                                </Columns>
                                <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" 
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" ForeColor="Black" 
                                    Height="5px" HorizontalAlign="Center" VerticalAlign="Middle" />
                            </asp:GridView>
                        </caption>
                    </table>
                </asp:Panel>
            </left>
        </asp:Panel>
        </center>
    </div>
    </form>
</body>
<%--<body style="overflow-x: scroll">
    <form id="form1" runat="server">
        <div class="row justify-content-center">
            <div class="col-lg-12">
                <div class="row justify-content-center">
                    <div class="col-lg-2">

                        <br />
                        <div runat="server" id="divSettings" style="cursor: pointer; margin-left: 10px;">
                            <asp:ImageButton ID="settings" runat="server" ImageUrl="../Images/cog.png" ToolTip="Show/Hide Grid Columns" Style="width: 30px; height: 30px; position: absolute;" />
                            <asp:Label ID="Label5" runat="server" Text="Show/Hide Columns" CssClass="label" Font-Size="14px" Style="margin-left: 32px; margin-top: 4px; height: 30px; display: inline-block; vertical-align: middle; font-weight: 401;"></asp:Label>
                        </div>
                    </div>
                    <div class="col-lg-7">
                        <div align="center">
                            <h2 class="text-center">Missed Call - Manager View</h2>
                        </div>
                        <br />
                        <div align="center">
                            <asp:Label ID="lblHead" runat="server" Text="Details for the month of " CssClass="reportheader"></asp:Label>
                            <br />
                            <asp:Label ID="LblForceName" runat="server" CssClass="label" Font-Size="18px"></asp:Label>
                        </div>
                        <div class="col-lg-3">
                            <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server"></asp:ToolkitScriptManager>


                        </div>
                    </div>
                </div>
                <div class="container clearfix" style="max-width: 1350px;">
                    <div class="row justify-content-center">
                        <div class="col-lg-12">
                            <asp:Panel ID="pnlContents" runat="server">
                                <left>
                  <asp:Panel ID="Panel1" runat="server">
                    <table width="95%"> 
                        <caption>
                              <%--   --%>
                           <%-- <asp:GridView ID="GrdFixation" runat="server" AlternatingRowStyle-CssClass="alt" 
                                AutoGenerateColumns="true" CssClass="mGrids" EmptyDataText="No Records Found" 
                                GridLines="Both" HorizontalAlign="Center"  BorderWidth="1"
                           OnRowCreated="GrdFixationMode_RowCreated" onrowdatabound="GrdFixationMode_RowDataBound" 
                                ShowHeader="False" Width="90%">
                                <HeaderStyle Font-Bold="False" />
                                <PagerStyle CssClass="pgr" />
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt" />
                                <RowStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                <Columns>
                                </Columns>
                                <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" 
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" ForeColor="Black" 
                                    Height="5px" HorizontalAlign="Center" VerticalAlign="Middle" />
                            </asp:GridView>
                        </caption>
                    </table>
                </asp:Panel>
            </left>--%>
                                <%--<div class="display-Approvaltable clearfix">
                                    <br />

                                    <asp:ModalPopupExtender ID="ModalPopupExtender1" runat="server" CancelControlID="btnCancelnew"
                                        PopupControlID="Panel2" TargetControlID="divSettings" BackgroundCssClass="modalBackgroundNew"></asp:ModalPopupExtender>
                                    <asp:Panel ID="Panel2" runat="server" CssClass="modalPopup" Width="250px" align="center" Style="display: none; height: auto;">
                                        <div class="header">
                                            Show/Hide Column
                                        </div>
                                        <div class="body">
                                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                <ContentTemplate>
                                                    <div style="height: auto; background-color: #f4f8fa; border: 1px solid Silver; overflow: auto; color: #90a1ac; font-size: 14px; border-radius: 10px; border: 1px solid #d1e2ea; background-color: #f4f8fa; margin-top: 0px; text-align: left;">
                                                        <asp:CheckBoxList ID="cblGridColumnList" Font-Size="8pt" runat="server"
                                                            CssClass="chkChoice">
                                                        </asp:CheckBoxList>
                                                        <br />
                                                        <br />
                                                        <div class="w-100 designation-submit-button text-center clearfix">
                                                           
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </asp:Panel>
                                    <asp:Panel ID="Panel1" runat="server">
                                        <div class="display-Approvaltable clearfix">
                                            <div class="table-responsive" style="scrollbar-width: thin; overflow: inherit">
                                                <asp:Panel ID="Panel3" runat="server">
                                                 
                                                     <asp:GridView ID="GrdFixation" runat="server" HorizontalAlign="Center" EmptyDataText="No found for Approval"
                                                AutoGenerateColumns="False" GridLines="None" CssClass="table" >
                                                      <Columns>
                                                            <asp:TemplateField HeaderText="Sl.No" ItemStyle-Width="50">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                                                </ItemTemplate>
                                                                <ItemStyle Width="50px" />
                                                            </asp:TemplateField>

                                                            <asp:TemplateField HeaderText="Manager Name" ItemStyle-Width="185">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lblSF_Name" runat="server" Text='<%#Eval("sf_name")%>'></asp:Label>
                                                                </ItemTemplate>
                                                                <ItemStyle Width="200px" />
                                                            </asp:TemplateField>

                                                            <asp:TemplateField HeaderText="Designation" ItemStyle-Width="185">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lblSF_Name" runat="server" Text='<%#Eval("desg")%>'></asp:Label>
                                                                </ItemTemplate>
                                                                <ItemStyle Width="200px" />
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="HQ" ItemStyle-Width="185">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lblSF_Name" runat="server" Text='<%#Eval("hq")%>'></asp:Label>
                                                                </ItemTemplate>
                                                                <ItemStyle Width="200px" />
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="List" ItemStyle-Width="185">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lblSF_list" runat="server" Text='<%#Eval("R_ATTL")%>'></asp:Label>
                                                                </ItemTemplate>
                                                                <ItemStyle Width="200px" />
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Met" ItemStyle-Width="185">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lblSF_met" runat="server" Text='<%#Eval("R_BMT")%>'></asp:Label>
                                                                </ItemTemplate>
                                                                <ItemStyle Width="200px" />
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Seen" ItemStyle-Width="185">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lblSF_seen" runat="server" Text='<%#Eval("R_BSN")%>'></asp:Label>
                                                                </ItemTemplate>
                                                                <ItemStyle Width="200px" />
                                                            </asp:TemplateField>
                                                             <asp:TemplateField HeaderText="Missed" ItemStyle-Width="185">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lblSF_missed" runat="server" Text='<%#Eval("R_CMSD")%>'></asp:Label>
                                                                </ItemTemplate>
                                                                <ItemStyle Width="200px" />
                                                            </asp:TemplateField>
                                                        </Columns>
                                                        <EmptyDataRowStyle CssClass="no-result-area" />
                                                    </asp:GridView>
                                                </asp:Panel>
                                            </div>
                                        </div>
                                    </asp:Panel>
                                </div>
                            </asp:Panel>
                        </div>
                    </div>
                </div>
                <br />
                <br />
            </div>
    </form>
</body>--%>
</html>

