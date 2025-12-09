<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptDCRNotSubmit.aspx.cs"
    Inherits="Reports_rptDCRNotSubmit" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DCR Not Submit</title>
    <link id="Link1" type="text/css" runat="server" rel="stylesheet" href="../../css/Report.css" />
    
    <script language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
    </script>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/jquery-footable/0.1.0/css/footable.min.css"
    rel="stylesheet" type="text/css" />
<script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
<script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/jquery-footable/0.1.0/js/footable.min.js"></script>

   
    
     <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(function () {
            $('#btnExcel').click(function () {
                var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                location.href = url
                return false
            })
        })
    </script>


<script type="text/javascript">
    $(function () {
        $('[id*=GrdDCRSubmit]').footable();
    });
</script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <br />
        <table width="100%">
            <tr>
                <td width="80%">
                </td>
                <td align="right">
                    <table>
                        <tr>
                            <td>
                                <asp:Button ID="btnPrint" runat="server" Text="Print" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px" Visible="false"
                                    OnClick="btnPrint_Click" />
                            </td>
                            <td>
                               <%-- <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                    OnClick="btnExcel_Click" />--%>
                                 <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                    />

                            </td>
                            <td>
                                <asp:Button ID="btnPDF" runat="server" Text="PDF" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" 
                                    Width="60px" onclick="btnPDF_Click" />
                            </td>
                            <td>
                                <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px" OnClientClick="RefreshParent();" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
        <asp:Panel ID="pnlContents" runat="server">
            <center>
                <table border="0" width="90%">
                    <tr>
                        <td align="center">
                            <asp:Label ID="lblHead" runat="server" Text="Not Submitted DCR View for the month of "
                                Font-Underline="True" Font-Size="Small" Font-Bold="True"></asp:Label>
                        </td>
                    </tr>
                </table>
            </center>
            <br />
            <br />
            <%--<asp:Table ID="tbl" runat="server" BorderStyle="Solid" BorderWidth="1" Style="border-collapse: collapse;
                border: solid 1px Black;" GridLines="Both" Width="95%">
            </asp:Table>--%>
        
        <center>
            <br />
            <asp:Table ID="tblworktype" runat="server" Width="95%">
            </asp:Table>
            <asp:Label ID="lblNoRecord" runat="server" Width="60%" ForeColor="Black" BackColor="AliceBlue"
                Visible="false" Height="20px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2"
                Font-Bold="True">No Records Found</asp:Label>

                <asp:GridView ID="GrdDCRSubmit" runat="server" Width="100%" HorizontalAlign="Center"
                AutoGenerateColumns="false" PageSize="10" EmptyDataText="No Records Found" GridLines="Both"
                CssClass="footable" AlternatingRowStyle-CssClass="alt" OnRowDataBound="GrdDoctor_OnRowDataBound">
               
                <Columns>                
                    <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Left" HeaderStyle-BackColor="#336277"
                        HeaderStyle-ForeColor="White">
                        <ControlStyle Width="10%"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="SF_Code" ItemStyle-HorizontalAlign="Left" HeaderStyle-BackColor="#336277"
                        HeaderStyle-ForeColor="White" Visible="false">
                        <ControlStyle ></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblSfCode" runat="server" Text='<%# Bind("Sf_Code") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                   
                     <asp:TemplateField HeaderText="FieldForce Name" ItemStyle-HorizontalAlign="Left"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="180px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblSf" runat="server" Text='<%# Bind("sf_name") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>  
                    <asp:TemplateField HeaderText="Employee Code" ItemStyle-HorizontalAlign="Left"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="180px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblempcde" runat="server" Text='<%# Bind("sf_emp_id") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>   
                     <asp:TemplateField HeaderText="Status" ItemStyle-HorizontalAlign="Left"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="180px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblsts" runat="server" Text='<%# Bind("sf_Status") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>  

                    <asp:TemplateField HeaderText="HQ" ItemStyle-HorizontalAlign="Left"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="90px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblSf_HQ" runat="server" Text='<%# Bind("Sf_HQ") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                     <asp:TemplateField HeaderText="Designation" ItemStyle-HorizontalAlign="Center"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="50px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblDesig_color" runat="server" Text='<%# Bind("sf_Designation_Short_Name") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Joining_Date" ItemStyle-HorizontalAlign="Center"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="70px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblDOJ" runat="server" Text='<%# Bind("sf_joining_date") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Resigned_Date" ItemStyle-HorizontalAlign="Left" 
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="70px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblResigned_Date" runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Desig_Color" ItemStyle-HorizontalAlign="Center" Visible="false"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle ></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblDesigColor" runat="server" Text='<%# Bind("Desig_Color") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField> 
                    
                     <asp:TemplateField HeaderText="Last DCR Date" ItemStyle-HorizontalAlign="Center"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="80px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblLDD" runat="server" Text='<%# Bind("Last_DCR_Date") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>  
                    <asp:TemplateField HeaderText="Reporting_Manager1" ItemStyle-HorizontalAlign="Left" 
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="150px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblReporting_Manager1" runat="server" Text='<%# Bind("Reporting_Manager1") %>'></asp:Label>
                        </ItemTemplate>
                       
                    </asp:TemplateField>

                     <asp:TemplateField HeaderText="Reporting_Manager2" ItemStyle-HorizontalAlign="Left" 
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="158px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblReporting_Manager2" runat="server" Text='<%# Bind("Reporting_Manager2") %>'></asp:Label>
                        </ItemTemplate>                        
                    </asp:TemplateField>
                    
                    <asp:TemplateField HeaderText="Not Submitted DCR Dates" ItemStyle-HorizontalAlign="center"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        
                        <ItemTemplate>
                            <asp:Label ID="lblNSD" runat="server"  Text='<%# Bind("DCR_Not_Submit_Days") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>  
                    
                    <asp:TemplateField HeaderText="Not Submitted Count" ItemStyle-HorizontalAlign="Left"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="40px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblNSC" runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>  

                     <asp:TemplateField HeaderText="Approved Days" ItemStyle-HorizontalAlign="Left"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                       <%-- <ControlStyle Width="520px"></ControlStyle>--%>
                        <ItemTemplate>
                            <asp:Label ID="lblApprovedDays" Text='<%# Bind("Approved_Days") %>' runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Leave Days" ItemStyle-HorizontalAlign="Left"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <%--<ControlStyle Width="500px"></ControlStyle>--%>
                        <ItemTemplate>
                            <asp:Label ID="lblLeaveDays" Text='<%# Bind("Leave_Days") %>' runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                      <asp:TemplateField HeaderText="Leave Count" ItemStyle-HorizontalAlign="Left"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <%--<ControlStyle Width="500px"></ControlStyle>--%>
                        <ItemTemplate>
                            <asp:Label ID="lblLeaveCount" Text='<%# Bind("Leave_Count") %>' runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>
                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                    VerticalAlign="Middle" />
            </asp:GridView>
        </center>
        </asp:Panel>
    </div>
    </form>
</body>
</html>
