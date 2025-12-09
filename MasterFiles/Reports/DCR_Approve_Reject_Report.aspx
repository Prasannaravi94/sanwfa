<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DCR_Approve_Reject_Report.aspx.cs" Inherits="MasterFiles_Reports_DCR_Approve_Reject_Report" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   
 <title>DCR View Report</title>
    <link type="text/css" rel="Stylesheet" href="../../css/Report.css" />
    
    <style>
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
        }
        .tbldetail_main
        {
            font-family: Verdana;
            font-size: 7.8pt;
            height: 17px;
            border: 1px solid;
            border-color: #999999;
        }
        .tbldetail_Data
        {
            height: 18px;
        }
        .Holiday
        {
            color: Red;
            font-size: 9pt;
            font-family: Calibri;
        }
        .NoRecord
        {
            font-size: 10pt;
            font-weight: bold;
            color: Red;
            background-color: AliceBlue;
        }
    </style>
    <script language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
    </script>
</head>

<body>
    <form id="form1" runat="server">
    <div>

    <br />
    <br />
    <br />
        <center>          
            <asp:Panel ID="pnlContents" runat="server" Width="100%">
                <table border="0" width="90%">                  
                    <tr>
                        <td align="center" style="color: #8A2EE6; font-family: Verdana; font-weight: bold;
                    text-transform: capitalize;">
                          <asp:Label ID="lblHead" runat="server" Width="905px" 
                        Text="Reject/Approve View from   " Font-Underline="True" 
                        Font-Bold="True" BorderStyle="None" Font-Size="11pt"></asp:Label>
                        </td>
                    </tr>
                    </table>

                    <br />
                    <br />
                  <table width="90%">
                    <tr>
                        <td>
                            <asp:GridView ID="gvApproveReject" runat="server" Width="100%" HorizontalAlign="Center"
                                BorderWidth="1" CellPadding="2" EmptyDataText="No Data found for View" AutoGenerateColumns="false"
                                CssClass="mGrid">
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No" ItemStyle-Width="30" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Font-Size="9pt" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Fieldforce Name" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblffNAme" runat="server" Font-Size="9pt" Text='<%#Eval("Sf_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="HQ" ItemStyle-Width="100" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblHQ" runat="server" Font-Size="9pt" Text='<%#Eval("Sf_HQ")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Designation" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDesignation" runat="server" Font-Size="9pt" Text='<%#Eval("sf_Designation_Short_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Mode" ItemStyle-Width="60" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblMode" runat="server" Font-Size="9pt" Style="text-align: center" Text='<%#Eval("Mode")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                     <asp:TemplateField HeaderText="Reject/Approve DCR Date" ItemStyle-Width="90" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDCRDate" runat="server" Font-Size="9pt" Text='<%#Eval("Activity_Date")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Work Type" ItemStyle-Width="100" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWrkType" runat="server" Font-Size="9pt" Text='<%#Eval("WorkType_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Reject/Approve Reason" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblReason" runat="server" Font-Size="9pt" Text='<%#Eval("ReasonforRejection")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Reject/Approve Date" ItemStyle-Width="90" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRjctAppDate" runat="server" Font-Size="9pt" Text='<%#Eval("Rejected_Date")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>                                 
                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>
                </table>
            </asp:Panel>
            <br />
        </center>
    </div>
    </form>
</body>
</html>
