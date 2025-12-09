<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptVacantBlockId.aspx.cs" Inherits="MasterFiles_Reports_rptVacantBlockId" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>

        <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
            <link type="text/css" rel="stylesheet" href="../../css/repstyle.css" />
            <link type="text/css" rel="stylesheet" href="../../css/Report.css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
 <script language="Javascript">
     function RefreshParent() {
         window.opener.document.getElementById('form1').click();
         window.close();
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
</head>
<body>
    <form id="form1" runat="server">
     <asp:Panel ID="pnlbutton" runat="server">
        <table width="100%">
            <tr>
            <td width="20%"></td><td></td>
                <td width="80%" align="center" >
                <asp:Label ID="lbldiv" runat="server" Font-Underline="true" Text="Divison Name" Font-Size="18px" ForeColor="#794044" Font-Bold="true" ></asp:Label>
                </td>
                <td align="right">
                    <table>
                        <tr>
                            <td>
                                <asp:Button ID="btnPrint" runat="server" Text="Print" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                    OnClick="btnPrint_Click" />
                            </td>
                            <td>
                                <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                   />
                            </td>
                           
                            <td>
                                <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                    OnClientClick="RefreshParent();" OnClick="btnClose_Click" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
    </asp:Panel>
     <div>
     <br />
     <br />
    <center>
    <%--<asp:Label ID="lblProd" runat="server" Text="Product Exposure" SkinID="lblMand" ></asp:Label>--%>
    <br />
    <br />
    </center>
    <center>
    <asp:Panel ID="pnlContents" runat="server" Width="100%">
        <table width="100%" align="center">
            <tbody>
           <%-- <tr>
              <td align="center" >
               <asp:Label ID="lblfieldname" runat="server" Font-Size="14px" Font-Bold="true" Text="Vacant ID's " ></asp:Label>
       
              </td>
              
            </tr>--%>
                <tr>          
                    <td align="center" style="vertical-align:top">
                    <asp:Label ID="lblvac" runat="server" Font-Size="14px"  Font-Underline="true" Font-Bold="true" Text="Hold ID's " ></asp:Label>
                        <asp:GridView ID="grdvac" runat="server" HorizontalAlign="Center" Width="80%" EmptyDataText="No Records Found" OnRowDataBound="grdvac_Rowdatabound" 
                            AutoGenerateColumns="false" GridLines="None" CssClass="mGrid" AlternatingRowStyle-CssClass="alt" HeaderStyle-Wrap="false" 
                            AllowSorting="True">
                            <HeaderStyle Font-Bold="False" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField HeaderText="S.No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                  <asp:TemplateField  HeaderText="sf_Block_ID" ItemStyle-HorizontalAlign="Left" Visible="false" >
                                    <ItemTemplate>
                                        <asp:Label ID="lblsf_Block_ID" runat="server" Text='<%#Eval("sf_Block_ID")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField  HeaderText="sf_code" ItemStyle-HorizontalAlign="Left" Visible="false" >
                                    <ItemTemplate>
                                        <asp:Label ID="lblsfCode" runat="server" Text='<%#Eval("sf_code")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                 <asp:TemplateField  HeaderText="Employee Id" ItemStyle-HorizontalAlign="Left"  >
                                    <ItemTemplate>
                                        <asp:Label ID="lblempid" runat="server"  Text='<%#Eval("sf_emp_id")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField> 
                                 <asp:TemplateField  HeaderText="Fieldforce Name" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false"  >
                                    <ItemTemplate>
                                        <asp:Label ID="lblforce" runat="server" Text='<%#Eval("sf_name")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>                        

                                <asp:TemplateField HeaderText="Designation" ItemStyle-HorizontalAlign="Left">
                                  <ItemTemplate>
                                        <asp:Label ID="lbldesig" runat="server" Text='<%# Bind("sf_designation_short_name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="HQ" ItemStyle-HorizontalAlign="Left">
                                  <ItemTemplate>
                                        <asp:Label ID="lblhq" runat="server" Text='<%# Bind("sf_hq") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Reason for Hold" ItemStyle-HorizontalAlign="Left">
                                  <ItemTemplate>
                                        <asp:Label ID="lblblog" runat="server" Text='<%# Bind("sf_block_reason") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                 <asp:TemplateField HeaderText="Hold Start Date" ItemStyle-HorizontalAlign="Left">
                                  <ItemTemplate>
                                        <asp:Label ID="lblstartdate" runat="server" Text='<%# Bind("sf_block_start_date") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                  <asp:TemplateField HeaderText="Hold End Date" ItemStyle-HorizontalAlign="Left">
                                  <ItemTemplate>
                                        <asp:Label ID="lblenddate" runat="server" Text='<%# Bind("sf_block_end_date") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                 <asp:TemplateField HeaderText="Reporting Manager" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false">
                                  <ItemTemplate>
                                        <asp:Label ID="lblreport" runat="server" Text='<%# Bind("Reporting_ManagerName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Status" ItemStyle-HorizontalAlign="Left">
                                  <ItemTemplate>
                                        <asp:Label ID="lblstatus" runat="server"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                  <asp:TemplateField HeaderText="sf_block_flag" ItemStyle-HorizontalAlign="Left" Visible="false">
                                  <ItemTemplate>
                                        <asp:Label ID="lblflag" runat="server" Text='<%# Bind("sf_block_flag") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                               

                               
                            </Columns>
                               <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                        </asp:GridView>
                    </td>
                 <td align="center" style="vertical-align:top">
                 <asp:Label ID="lblblock" runat="server" Font-Size="14px" Font-Underline="true" Font-Bold="true" Text="Blocked ID's " ></asp:Label>
                        <asp:GridView ID="grdblock" runat="server" HorizontalAlign="Center" Width="80%" EmptyDataText="No Records Found" OnRowDataBound="grdblock_Rowdatabound" 
                            AutoGenerateColumns="false" GridLines="None" CssClass="mGrid" AlternatingRowStyle-CssClass="alt" HeaderStyle-Wrap="false" 
                            AllowSorting="True">
                            <HeaderStyle Font-Bold="False" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField HeaderText="S.No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSNo2" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                    <asp:TemplateField  HeaderText="sf_Block_ID" ItemStyle-HorizontalAlign="Left" Visible="false" >
                                    <ItemTemplate>
                                        <asp:Label ID="lblsf_Block_ID2" runat="server" Text='<%#Eval("sf_Block_ID")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField  HeaderText="sf_code" ItemStyle-HorizontalAlign="Left" Visible="false" >
                                    <ItemTemplate>
                                        <asp:Label ID="lblsfCode2" runat="server" Text='<%#Eval("sf_code")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                  <asp:TemplateField  HeaderText="Employee Id" ItemStyle-HorizontalAlign="Left"  >
                                    <ItemTemplate>
                                        <asp:Label ID="lblempid2" runat="server" Text='<%#Eval("sf_emp_id")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField> 
                                 <asp:TemplateField  HeaderText="Fieldforce Name" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false"  >
                                    <ItemTemplate>
                                        <asp:Label ID="lblforce2" runat="server"  Text='<%#Eval("sf_name")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>                        

                                  <asp:TemplateField HeaderText="Designation" ItemStyle-HorizontalAlign="Left">
                                  <ItemTemplate>
                                        <asp:Label ID="lbldesig2" runat="server" Text='<%# Bind("sf_designation_short_name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                  <asp:TemplateField HeaderText="HQ" ItemStyle-HorizontalAlign="Left">
                                  <ItemTemplate>
                                        <asp:Label ID="lblhq2" runat="server" Text='<%# Bind("sf_hq") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                
                                  <asp:TemplateField HeaderText="Reason for Block" ItemStyle-HorizontalAlign="Left">
                                  <ItemTemplate>
                                        <asp:Label ID="lblblog2" runat="server" Text='<%# Bind("sf_block_reason") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                 <asp:TemplateField HeaderText="Block Start Date" ItemStyle-HorizontalAlign="Left">
                                  <ItemTemplate>
                                        <asp:Label ID="lblstartdate2" runat="server" Text='<%# Bind("sf_block_start_date") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                  <asp:TemplateField HeaderText="Block End Date" ItemStyle-HorizontalAlign="Left">
                                  <ItemTemplate>
                                        <asp:Label ID="lblenddate2" runat="server" Text='<%# Bind("sf_block_end_date") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Reporting Manager" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false">
                                  <ItemTemplate>
                                        <asp:Label ID="lblreport2" runat="server" Text='<%# Bind("Reporting_ManagerName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Status" ItemStyle-HorizontalAlign="Left">
                                  <ItemTemplate>
                                        <asp:Label ID="lblstatus2" runat="server"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                  <asp:TemplateField HeaderText="sf_block_flag" ItemStyle-HorizontalAlign="Left" Visible="false">
                                  <ItemTemplate>
                                        <asp:Label ID="lblflag2" runat="server" Text='<%# Bind("sf_block_flag") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                                      
                               
                            </Columns>
                               <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                        </asp:GridView>
                    </td>
                     <td align="center" style="vertical-align:top">
                 <asp:Label ID="Label1" runat="server" Font-Size="14px" Font-Underline="true" Font-Bold="true" Text="Vacant ID's " ></asp:Label>
                        <asp:GridView ID="grdvacant" runat="server" HorizontalAlign="Center" Width="80%" EmptyDataText="No Records Found" OnRowDataBound="grdvacant_Rowdatabound" 
                            AutoGenerateColumns="false" GridLines="None" CssClass="mGrid" AlternatingRowStyle-CssClass="alt" HeaderStyle-Wrap="false" 
                            AllowSorting="True">
                            <HeaderStyle Font-Bold="False" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField HeaderText="S.No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSNov" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                    <asp:TemplateField  HeaderText="Employee Id" ItemStyle-HorizontalAlign="Left"  >
                                    <ItemTemplate>
                                        <asp:Label ID="lblemp_id" runat="server" Text='<%#Eval("sf_emp_id")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                             
                                 <asp:TemplateField  HeaderText="Fieldforce Name" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false"  >
                                    <ItemTemplate>
                                        <asp:Label ID="lblforcev" runat="server"  Text='<%#Eval("sf_name")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>     
                                
                                                   

                                  <asp:TemplateField HeaderText="Designation" ItemStyle-HorizontalAlign="Left">
                                  <ItemTemplate>
                                        <asp:Label ID="lbldesigv" runat="server" Text='<%# Bind("sf_designation_short_name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                  <asp:TemplateField HeaderText="HQ" ItemStyle-HorizontalAlign="Left">
                                  <ItemTemplate>
                                        <asp:Label ID="lblhqv" runat="server" Text='<%# Bind("sf_hq") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                              <asp:TemplateField  HeaderText="Resigned Date" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false"  >
                                    <ItemTemplate>
                                        <asp:Label ID="lblresigned_date" runat="server" Text='<%#Eval("Vacant_Date")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Reporting Manager" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false">
                                  <ItemTemplate>
                                        <asp:Label ID="lblreportv" runat="server" Text='<%# Bind("Reporting_To_SF_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                  <asp:TemplateField HeaderText="Active Flag" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false" Visible="false"> 
                                  <ItemTemplate>
                                        <asp:Label ID="lblflagv" runat="server" Text='<%# Bind("Sf_TP_Active_Flag") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Status" ItemStyle-HorizontalAlign="Left">
                                  <ItemTemplate>
                                        <asp:Label ID="lblstatusv" runat="server"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                
                               
                            </Columns>
                               <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                        </asp:GridView>
                    </td>
                </tr>
            </tbody>
        </table>
        </asp:Panel>
        </center>
    </div>
    </form>
</body>
</html>

