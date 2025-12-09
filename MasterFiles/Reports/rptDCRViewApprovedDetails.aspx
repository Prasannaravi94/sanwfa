<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptDCRViewApprovedDetails.aspx.cs"
    Inherits="Reports_rptDCRViewApprovedDetails" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .tblHead
        {
            font-family: Verdana;
            color: White;
            font-size: 9pt;
            font-weight: bold;
            font-family: Calibri;
            background: #0097AC;
            height: 25px;
            border: 1px solid;
            border-color: #999999;
        }
        .tblRow
        {
            font-size: 8pt;
            border: 1px solid;
            border-color: #999999;
            font-family: Verdana;
        }
        .tbldetail_main
        {
            font-family: Verdana;
            font-size: 7.8pt;
            height: 17px;
            border: 1px solid;
            border-color: #999999;
        }
    </style>

    <script language="Javascript" type="text/javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <center>
            <asp:Panel ID="pnlbutton" runat="server">
                <table width="100%">
                    <tr>
                        <td width="80%">
                        </td>
                        <td align="right">
                            <table>
                                <tr>
                                    <td>
                                        <asp:Button ID="btnPrint" runat="server" Text="Print" Font-Names="Verdana" Font-Size="10px"
                                            BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" 
                                            Width="60px" onclick="btnPrint_Click" />
                                    </td>
                                    <td>
                                        <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                            BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" 
                                            Width="60px" onclick="btnExcel_Click" />
                                    </td>
                                    <td>
                                        <asp:Button ID="btnPDF" runat="server" Text="PDF" Font-Names="Verdana" Font-Size="10px"
                                           Visible="false"  BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px" />
                                    </td>
                                    <td>
                                        <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                            BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                            OnClientClick="RefreshParent();" />
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
            </asp:Panel>
            <asp:Panel ID="pnlContents" runat="server" Width="100%">
                <table border="0" width="100%">
                    <tr>
                       
                        <td align="center" colspan="3">
                            <asp:Label ID="lblHead" runat="server" Text="Daily Call Report for " Visible="true"
                                Font-Underline="True" Font-Size="8pt" Font-Bold="True"></asp:Label>
                        </td>
                        
                    </tr>
                    <tr>
                   
                        <td align="left" style="width:35%;">
                            <asp:Label ID="lblFieldForceName" runat="server" Text="Daily Call Report for "
                                Visible="true" Font-Size="8pt" Font-Bold="True"></asp:Label>
                        </td>
                        <td align="left" style="width:35%;">
                            <asp:Label ID="lblSubArea" runat="server"  Text="Daily Call Report for " Visible="true"
                                Font-Size="8pt" Font-Bold="True"></asp:Label>
                        </td>
                        <td align="left" style="width:40%;">
                            <asp:Label ID="lblHQ" runat="server"  Text="Daily Call Report for " Visible="true"
                                Font-Size="8pt" Font-Bold="True"></asp:Label>
                        </td>
                    </tr>
                    </table>
                    <table>
                    <tr>
                        <td colspan="3">
                            <asp:GridView ID="grdLstDr" runat="server" Width="100%" HorizontalAlign="Center"
                                BorderWidth="1" CellPadding="2" EmptyDataText="" AutoGenerateColumns="false"
                                OnRowDataBound="grdLstDr_RowDataBound" CssClass="mGrid">
                                <HeaderStyle Font-Bold="False" Wrap="false" />
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <HeaderStyle BorderWidth="1" BackColor="#0097AC"  ForeColor="White"/>
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No" ItemStyle-Width="50" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Font-Size="9pt" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Session" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlan" runat="server" Font-Size="9pt" Text='<%#Eval("Session")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Time" ItemStyle-Width="50" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTime" runat="server" Font-Size="9pt" Text='<%# Bind("Time") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Check In" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanti" runat="server" Font-Size="9pt" Text='<%#Eval("Checkin_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Check Out" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanto" runat="server" Font-Size="9pt" Text='<%#Eval("Checkout_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Listed Doctor Name"  ItemStyle-Width="20%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-Wrap="false"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblListedDr_Name" Font-Size="8pt" runat="server" Text='<%# Bind("ListedDr_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Address" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-Wrap="false" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDoc_Address" runat="server" Font-Size="9pt" Text='<%# Bind("listeddr_address1") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField> 
                                    <asp:TemplateField HeaderText="Category" ItemStyle-Width="320" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDoc_Category" runat="server" Font-Size="9pt" Text='<%# Bind("Doc_cat_shortname") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField> 
                                    <asp:TemplateField HeaderText="Speciality" ItemStyle-Width="320" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDoc_Speciality" runat="server" Font-Size="9pt" Text='<%# Bind("Doc_Spec_shortname") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField> 
                                     <asp:TemplateField HeaderText="Qual" ItemStyle-Width="260" HeaderStyle-BorderWidth="1" Visible="false"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblQual" runat="server" Font-Size="9pt" Text='<%# Bind("doc_qua_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                                                      

                                     <asp:TemplateField HeaderText="Sub Area" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-Wrap="false" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblArea" runat="server" Font-Size="9pt" Text='<%# Bind("SDP_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Actual Place of Work" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-Wrap="false" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProduct_Remainded" runat="server" Font-Size="9pt" Text='<%# Bind("GeoAddrs") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Previous Visit" ItemStyle-Width="260" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLast_Visit" runat="server" Font-Size="9pt" ></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    
                                    <asp:TemplateField HeaderText="Worked With" ItemStyle-Wrap="false" ItemStyle-Width="15%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWorked_With" runat="server" Font-Size="9pt" Text='<%# Bind("Worked_with_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                     <asp:TemplateField HeaderText="Product Sampled" ItemStyle-Wrap="false" ItemStyle-Width="45%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProduct_Detail"  runat="server" Text='<%# Bind("Product_Detail") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Input" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                         HeaderStyle-Font-Size="8pt" ItemStyle-Wrap="false" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblGift_Name" runat="server" Font-Size="9pt" Text='<%# Bind("Gift_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Call Remark" ItemStyle-Wrap="false" ItemStyle-Width="35%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCallFeedback"  runat="server" Text='<%# Bind("Rx") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="ActivityRemark" Visible="false" ItemStyle-Wrap="false" ItemStyle-Width="35%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblActivityRemark"  runat="server" Text='<%# Bind("Activity_remarks") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                   
                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    Width="80%" VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>
                    <tr><td height="5px">
                    </td></tr>
                    <tr>
                        <td colspan="2">
                             <asp:GridView ID="GVChemist" runat="server" Width="100%" HorizontalAlign="Center"
                                BorderWidth="1" CellPadding="2" OnRowDataBound="GVChemist_RowDataBound" EmptyDataText="" AutoGenerateColumns="false"
                                CssClass="mGrid">
                                <HeaderStyle Font-Bold="False" Wrap="false" />
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <HeaderStyle BorderWidth="1" BackColor="#0097AC" ForeColor="White" />

                                <Columns>
                                    <asp:TemplateField HeaderText="S.No" ItemStyle-Width="50" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Font-Size="9pt" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                      <asp:TemplateField HeaderText="Session" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlan" runat="server" Font-Size="9pt" Text='<%#Eval("Session")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Time" ItemStyle-Width="50" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTime" runat="server" Font-Size="9pt" Text='<%# Bind("Time") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Check In" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanti" runat="server" Font-Size="9pt" Text='<%#Eval("Checkin_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Check Out" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanto" runat="server" Font-Size="9pt" Text='<%#Eval("Checkout_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Chemists Name" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblChemists_Name" runat="server" Font-Size="9pt" Text='<%#Eval("Chemists_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Address" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblChemists_Address" runat="server" Font-Size="9pt" Text='<%#Eval("chemists_address1")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Order Booking Value" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPOB" runat="server" Font-Size="9pt" Text='<%# Bind("POB") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Sub Area" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSubArea" runat="server" Font-Size="9pt" Text='<%#Eval("SDP_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Actual Place of Work" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblActual" runat="server" Font-Size="9pt" Text='<%# Bind("GeoAddrs") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Previous Visit" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPreVisit" runat="server" Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Worked With" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWorked_With" runat="server" Text='<%# Bind("Worked_with_Name") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Product Sampled" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" HeaderStyle-Width="400px" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProduct_Detail"  runat="server" Text='<%# Bind("Product_Detail") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Input" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                         HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblGift_Name" runat="server" Font-Size="9pt" Text='<%# Bind("additional_gift_dtl") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Call Remark" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                         HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCallFeedback" runat="server" Font-Size="9pt" Text='<%# Bind("Rx") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="ActivityRemark" Visible="false" ItemStyle-Wrap="false" ItemStyle-Width="35%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblActivityRemark"  runat="server" Text='<%# Bind("Activity_remarks") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    
                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    Width="80%" VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>

                    <tr>
                        <td colspan="2">
                             <asp:GridView ID="GVCIP" runat="server" Width="100%" HorizontalAlign="Center"
                                BorderWidth="1" CellPadding="2" OnRowDataBound="GVCIP_RowDataBound" EmptyDataText="" AutoGenerateColumns="false"
                                CssClass="mGrid">
                                <HeaderStyle Font-Bold="False" Wrap="false" />
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <HeaderStyle BorderWidth="1" BackColor="#0097AC" ForeColor="White" />

                                <Columns>
                                    <asp:TemplateField HeaderText="S.No" ItemStyle-Width="50" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Font-Size="9pt" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                      <asp:TemplateField HeaderText="Session" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlan" runat="server" Font-Size="9pt" Text='<%#Eval("Session")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                      <asp:TemplateField HeaderText="Time" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlant" runat="server" Font-Size="9pt" Text='<%#Eval("time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Check In" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanti" runat="server" Font-Size="9pt" Text='<%#Eval("Checkin_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Check Out" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanto" runat="server" Font-Size="9pt" Text='<%#Eval("Checkout_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                 
                                    <asp:TemplateField HeaderText="CIP Name" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCIP_Name" runat="server" Font-Size="9pt" Text='<%#Eval("name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                     <asp:TemplateField HeaderText="Corporate Name" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCIP_hName" runat="server" Font-Size="9pt" Text='<%#Eval("hospital_name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                     <asp:TemplateField HeaderText="Address" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblChemists_Address" runat="server" Font-Size="9pt" Text='<%#Eval("Address1")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Order Booking Value" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPOB" runat="server" Font-Size="9pt" Text='<%# Bind("POB") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Sub Area" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSubArea" runat="server" Font-Size="9pt" Text='<%#Eval("SDP_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Actual Place of Work" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblActual" runat="server" Font-Size="9pt" Text='<%# Bind("GeoAddrs") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Previous Visit" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPreVisit" runat="server" Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Worked With" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWorked_With" runat="server" Text='<%# Bind("Worked_with_Name") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Product Sampled" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" HeaderStyle-Width="400px" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProduct_Detail"  runat="server" Text='<%# Bind("Product_Detail") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Input" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                         HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblGift_Name" runat="server" Font-Size="9pt" Text='<%# Bind("additional_gift_dtl") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Call Remark" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                         HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCallFeedback" runat="server" Font-Size="9pt" Text='<%# Bind("Rx") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="ActivityRemark" Visible="false" ItemStyle-Wrap="false" ItemStyle-Width="35%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblActivityRemark"  runat="server" Text='<%# Bind("Activity_remarks") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    
                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    Width="80%" VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>
 
                    <tr><td height="5px">
                    </td></tr>
                   <tr>
                        <td colspan="2">
                             <asp:GridView ID="GVHOS" runat="server" Width="100%" HorizontalAlign="Center"
                                BorderWidth="1" CellPadding="2" OnRowDataBound="GVHOS_RowDataBound" EmptyDataText="" AutoGenerateColumns="false"
                                CssClass="mGrid">
                                <HeaderStyle Font-Bold="False" Wrap="false" />
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <HeaderStyle BorderWidth="1" BackColor="#0097AC" ForeColor="White" />

                                <Columns>
                                    <asp:TemplateField HeaderText="S.No" ItemStyle-Width="50" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Font-Size="9pt" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                      <asp:TemplateField HeaderText="Session" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlan" runat="server" Font-Size="9pt" Text='<%#Eval("Session")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                  <asp:TemplateField HeaderText="Check In" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanti" runat="server" Font-Size="9pt" Text='<%#Eval("Checkin_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Check Out" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanto" runat="server" Font-Size="9pt" Text='<%#Eval("Checkout_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Hospital Name" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCIP_Name" runat="server" Font-Size="9pt" Text='<%#Eval("Hospital_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Address" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblChemists_Address" runat="server" Font-Size="9pt" Text='<%#Eval("Hospital_Address1")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Order Booking Value" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPOB" runat="server" Font-Size="9pt" Text='<%# Bind("POB") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Sub Area" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSubArea" runat="server" Font-Size="9pt" Text='<%#Eval("SDP_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Actual Place of Work" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblActual" runat="server" Font-Size="9pt" Text='<%# Bind("GeoAddrs") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Previous Visit" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPreVisit" runat="server" Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Worked With" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWorked_With" runat="server" Text='<%# Bind("Worked_with_Name") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Product Sampled" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" HeaderStyle-Width="400px" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProduct_Detail"  runat="server" Text='<%# Bind("Product_Detail") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Input" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                         HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblGift_Name" runat="server" Font-Size="9pt" Text='<%# Bind("additional_gift_dtl") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Call Remark" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                         HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCallFeedback" runat="server" Font-Size="9pt" Text='<%# Bind("Rx") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="ActivityRemark" Visible="false" ItemStyle-Wrap="false" ItemStyle-Width="35%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblActivityRemark"  runat="server" Text='<%# Bind("Activity_remarks") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    
                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    Width="80%" VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>


                    <tr><td height="5px">
                    </td></tr>
                    <tr>
                        <td colspan="2">
                       <asp:GridView ID="GVUnlstDr" runat="server" AutoGenerateColumns="false" 
                                BorderWidth="1" CellPadding="2" CssClass="mGrid" EmptyDataText="" 
                                HorizontalAlign="Center" OnRowDataBound="GVUnlstDr_RowDataBound" Width="100%">
                                <HeaderStyle Font-Bold="False" Wrap="false" />
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt" />
                                <HeaderStyle BackColor="#0097AC" BorderWidth="1" ForeColor="White" />
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No" ItemStyle-Width="50" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Font-Size="9pt" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Session" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlan" runat="server" Font-Size="9pt" Text='<%#Eval("Session")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Time" ItemStyle-Width="50" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTime" runat="server" Font-Size="9pt" Text='<%# Bind("Time") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Check In" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanti" runat="server" Font-Size="9pt" Text='<%#Eval("Checkin_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Check Out" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanto" runat="server" Font-Size="9pt" Text='<%#Eval("Checkout_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="UnListed Doctor Name"  ItemStyle-Width="20%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-Wrap="false"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblListedDr_Name" Font-Size="8pt" runat="server" Text='<%# Bind("UnListedDr_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Address" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-Wrap="false" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDoc_Address" runat="server" Font-Size="9pt" Text='<%# Bind("Unlisteddr_address1") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField> 
                                    <asp:TemplateField HeaderText="Category" ItemStyle-Width="320" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDoc_Category" runat="server" Font-Size="9pt" Text='<%# Bind("Doc_cat_name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField> 
                                    <asp:TemplateField HeaderText="Speciality" ItemStyle-Width="320" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDoc_Speciality" runat="server" Font-Size="9pt" Text='<%# Bind("Doc_Special_name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField> 
                                    
                                                                      

                                     <asp:TemplateField HeaderText="Sub Area" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-Wrap="false" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblArea" runat="server" Font-Size="9pt" Text='<%# Bind("SDP_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Actual Place of Work" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-Wrap="false" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProduct_Remainded" runat="server" Font-Size="9pt" Text='<%# Bind("GeoAddrs") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Previous Visit" ItemStyle-Width="260" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLast_Visit" runat="server" Font-Size="9pt" ></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    
                                    <asp:TemplateField HeaderText="Worked With" ItemStyle-Wrap="false" ItemStyle-Width="15%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWorked_With" runat="server" Font-Size="9pt" Text='<%# Bind("Worked_with_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                     <asp:TemplateField HeaderText="Product Sampled" ItemStyle-Wrap="false" ItemStyle-Width="45%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProduct_Detail"  runat="server" Text='<%# Bind("Product_Detail") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Input" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                         HeaderStyle-Font-Size="8pt" ItemStyle-Wrap="false" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblGift_Name" runat="server" Font-Size="9pt" Text='<%# Bind("Gift_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Call Remark" ItemStyle-Wrap="false" ItemStyle-Width="35%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCallFeedback"  runat="server" Text='<%# Bind("Rx") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="ActivityRemark" Visible="false" ItemStyle-Wrap="false" ItemStyle-Width="35%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblActivityRemark"  runat="server" Text='<%# Bind("Activity_remarks") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" 
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" ForeColor="Black" 
                                    Height="5px" HorizontalAlign="Center" VerticalAlign="Middle" Width="80%" />
                            </asp:GridView>
                            
                        </td>
                        </tr>
                    <tr>
                        <td height="5px">
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <asp:GridView ID="GVStockist" runat="server" AutoGenerateColumns="false" 
                                BorderWidth="1" CellPadding="2" CssClass="mGrid" EmptyDataText="" 
                                HorizontalAlign="Center" Width="100%">
                                <HeaderStyle Font-Bold="False" />
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt" />
                                <HeaderStyle BackColor="#0097AC" BorderWidth="1" ForeColor="White" />
                                <Columns>
                                    <asp:TemplateField HeaderStyle-BorderWidth="1" HeaderStyle-Font-Size="8pt" 
                                        HeaderText="S.No" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center" 
                                        ItemStyle-Width="50">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Font-Size="9pt" 
                                                Text="<%#  ((GridViewRow)Container).RowIndex + 1 %>"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Check In" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanti" runat="server" Font-Size="9pt" Text='<%#Eval("Checkin_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Check Out" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanto" runat="server" Font-Size="9pt" Text='<%#Eval("Checkout_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderStyle-BorderWidth="1" HeaderStyle-Font-Size="8pt" 
                                        HeaderText="Stockist Name" ItemStyle-BorderWidth="1" 
                                        ItemStyle-HorizontalAlign="Left" ItemStyle-Width="70">
                                        <ItemTemplate>
                                            <asp:Label ID="lblStockist_Name" runat="server" Font-Size="9pt" 
                                                Text='<%#Eval("Stockist_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderStyle-BorderWidth="1" HeaderStyle-Font-Size="8pt" 
                                        HeaderText="Worked With" ItemStyle-BorderWidth="1" 
                                        ItemStyle-HorizontalAlign="Left" ItemStyle-Width="100">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWorked_with_Name" runat="server" Font-Size="9pt" 
                                                Text='<%# Bind("Worked_with_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderStyle-BorderWidth="1" HeaderStyle-Font-Size="9pt" 
                                        HeaderText="POB" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left" 
                                        ItemStyle-Width="200">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPOB" runat="server" Font-Size="9pt" Text='<%# Bind("POB") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" 
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" ForeColor="Black" 
                                    Height="5px" HorizontalAlign="Center" VerticalAlign="Middle" Width="80%" />
                            </asp:GridView>
                        </td>
                    </tr>
                    <tr><td height="5px">
                    </td></tr>
                    <tr>
                        <td colspan="2">
                             <asp:GridView ID="GVambulance" runat="server" Width="100%" HorizontalAlign="Center"
                                BorderWidth="1" CellPadding="2" EmptyDataText="" AutoGenerateColumns="false"
                                CssClass="mGrid">
                                <HeaderStyle Font-Bold="False" Wrap="false" />
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <HeaderStyle BorderWidth="1" BackColor="#0097AC" ForeColor="White" />

                                <Columns>
                                    <asp:TemplateField HeaderText="S.No" ItemStyle-Width="50" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Font-Size="9pt" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                      <asp:TemplateField HeaderText="Session" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlan" runat="server" Font-Size="9pt" Text='<%#Eval("Session")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Time" ItemStyle-Width="50" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTime" runat="server" Font-Size="9pt" Text='<%# Bind("Time") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Check In" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanti" runat="server" Font-Size="9pt" Text='<%#Eval("Checkin_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Check Out" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanto" runat="server" Font-Size="9pt" Text='<%#Eval("Checkout_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Ambulance Name" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblambul_Name" runat="server" Font-Size="9pt" Text='<%#Eval("Ambulance_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%-- <asp:TemplateField HeaderText="Address" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblChemists_Address" runat="server" Font-Size="9pt" Text='<%#Eval("chemists_address1")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                   <%-- <asp:TemplateField HeaderText="Order Booking Value" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPOB" runat="server" Font-Size="9pt" Text='<%# Bind("POB") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                    <asp:TemplateField HeaderText="Sub Area" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSubArea" runat="server" Font-Size="9pt" Text='<%#Eval("Ambulance_Location")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Actual Place of Work" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblActual" runat="server" Font-Size="9pt" Text='<%# Bind("GeoAddrs") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Previous Visit" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPreVisit" runat="server" Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Contact Person" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWorked_With" runat="server" Text='<%# Bind("Ambulance_Driver_Name") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Mobile No" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" HeaderStyle-Width="400px" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProduct_Detail"  runat="server" Text='<%# Bind("Ambulance_Contact_No") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%--<asp:TemplateField HeaderText="Worked With" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWorked_With" runat="server" Text='<%# Bind("Worked_with_Name") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Product Sampled" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" HeaderStyle-Width="400px" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProduct_Detail"  runat="server" Text='<%# Bind("Product_Detail") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Input" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                         HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblGift_Name" runat="server" Font-Size="9pt" Text='<%# Bind("additional_gift_dtl") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                     <asp:TemplateField HeaderText="Call Remark" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                         HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCallFeedback" runat="server" Font-Size="9pt" Text='<%# Bind("Activity_remarks") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="ActivityRemark" Visible="false" ItemStyle-Wrap="false" ItemStyle-Width="35%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblActivityRemark"  runat="server" Text='<%# Bind("Activity_remarks") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    
                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    Width="80%" VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>
                          <tr><td height="5px">
                    </td></tr>
                    <tr>
                        <td colspan="2">
                             <asp:GridView ID="GVothers" runat="server" Width="100%" HorizontalAlign="Center"
                                BorderWidth="1" CellPadding="2" EmptyDataText="" AutoGenerateColumns="false"
                                CssClass="mGrid">
                                <HeaderStyle Font-Bold="False" Wrap="false" />
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <HeaderStyle BorderWidth="1" BackColor="#0097AC" ForeColor="White" />

                                <Columns>
                                    <asp:TemplateField HeaderText="S.No" ItemStyle-Width="50" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Font-Size="9pt" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                      <asp:TemplateField HeaderText="Session" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlan" runat="server" Font-Size="9pt" Text='<%#Eval("Session")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Time" ItemStyle-Width="50" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTime" runat="server" Font-Size="9pt" Text='<%# Bind("Time") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Check In" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanti" runat="server" Font-Size="9pt" Text='<%#Eval("Checkin_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Check Out" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTourPlanto" runat="server" Font-Size="9pt" Text='<%#Eval("Checkout_time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Others Name" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblothers_Name" runat="server" Font-Size="9pt" Text='<%#Eval("Institute_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>                                   
                                   <%-- <asp:TemplateField HeaderText="Order Booking Value" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPOB" runat="server" Font-Size="9pt" Text='<%# Bind("POB") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                    <asp:TemplateField HeaderText="Sub Area" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSubArea" runat="server" Font-Size="9pt" Text='<%#Eval("SDP_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Actual Place of Work" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblActual" runat="server" Font-Size="9pt" Text='<%# Bind("GeoAddrs") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Previous Visit" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPreVisit" runat="server" Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Contact Person" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWorked_With" runat="server" Text='<%# Bind("Institute_ContactPerson_Name") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Mobile No" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" HeaderStyle-Width="400px" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProduct_Detail"  runat="server" Text='<%# Bind("Institute_ContactPerson_Number") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%--<asp:TemplateField HeaderText="Worked With" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWorked_With" runat="server" Text='<%# Bind("Worked_with_Name") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Product Sampled" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt" HeaderStyle-Width="400px" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProduct_Detail"  runat="server" Text='<%# Bind("Product_Detail") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Input" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                         HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblGift_Name" runat="server" Font-Size="9pt" Text='<%# Bind("additional_gift_dtl") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                     <asp:TemplateField HeaderText="Call Remark" ItemStyle-Wrap="false" ItemStyle-Width="10%" HeaderStyle-BorderWidth="1"
                                         HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCallFeedback" runat="server" Font-Size="9pt" Text='<%# Bind("Activity_remarks") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="ActivityRemark" Visible="false" ItemStyle-Wrap="false" ItemStyle-Width="35%" HeaderStyle-BorderWidth="1"
                                        HeaderStyle-Font-Size="8pt"  ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblActivityRemark"  runat="server" Text='<%# Bind("Activity_remarks") %>'
                                                Font-Size="9pt"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    
                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    Width="80%" VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <asp:GridView ID="GVData" runat="server" AutoGenerateColumns="false" 
                                BorderWidth="1" CellPadding="2" CssClass="mGrid" EmptyDataText="No Data Found" 
                                HorizontalAlign="Center" Width="100%">
                                <HeaderStyle Font-Bold="False" />
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt" />
                                <HeaderStyle BackColor="#0097AC" BorderWidth="1" ForeColor="White" />
                                <Columns>
                                    <asp:TemplateField HeaderStyle-BorderWidth="1" HeaderStyle-Font-Size="8pt" 
                                        HeaderText="S.No" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center" 
                                        ItemStyle-Width="50">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Font-Size="9pt" 
                                                Text="<%#  ((GridViewRow)Container).RowIndex + 1 %>"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderStyle-BorderWidth="1" HeaderStyle-Font-Size="8pt" 
                                        HeaderText="Stockist Name" ItemStyle-BorderWidth="1" 
                                        ItemStyle-HorizontalAlign="Left" ItemStyle-Width="70">
                                        <ItemTemplate>
                                            <asp:Label ID="lblStockist_Name" runat="server" Font-Size="9pt" 
                                                Text='<%#Eval("Stockist_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderStyle-BorderWidth="1" HeaderStyle-Font-Size="8pt" 
                                        HeaderText="Worked With" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left"
                                        ItemStyle-Width="100">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWorked_with_Name" runat="server" Font-Size="9pt" 
                                                Text='<%# Bind("Worked_with_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderStyle-BorderWidth="1" HeaderStyle-Font-Size="9pt" 
                                        HeaderText="POB" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left" 
                                        ItemStyle-Width="200">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPOB" runat="server" Font-Size="9pt" Text='<%# Bind("POB") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" 
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" ForeColor="Black" 
                                    Height="5px" HorizontalAlign="Center" VerticalAlign="Middle" Width="80%" />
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
