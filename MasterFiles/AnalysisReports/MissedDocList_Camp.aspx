<%@ Page Language="C#" AutoEventWireup="true" CodeFile="MissedDocList_Camp.aspx.cs" Inherits="MIS_Reports_MissedDocList_Camp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Missed Doctor List</title>
    <link type="text/css" rel="stylesheet" href="../../css/Report.css" />
        <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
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
                            <tr>
                                <td>
                                    <asp:Button ID="btnPrint" runat="server" Text="Print" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                       OnClientClick="return PrintPanel();" />
                                </td>
                                <td>
                                    <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                         />
                                </td>
                                
                                <td>
                                    <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                        OnClientClick="RefreshParent()" />
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
            <br />
            <asp:Panel ID="pnlContents" runat="server">
                <div align="center">
                    <asp:Label ID="lblHead" runat="server" Text="Missed Doctor List for the Month of "
                        Font-Underline="True" Font-Bold="True" ForeColor="Green" Font-Size="12pt"></asp:Label>
                    <br />
                    <asp:Label ID="lblsubhead" runat="server" Font-Underline="True" Visible="false" Font-Bold="True"
                        Font-Size="9pt"></asp:Label>
                </div>
                <br />
             <%--   <center>
                <table width="100%" style="text-align:center">
                    <tr>
                        <td style="width: 3.6%" />
                        <td>
                            <asp:Label ID="lblType" runat="server" SkinID="lblMand" Text="Search By"></asp:Label>
                            <asp:DropDownList ID="ddlSrch" runat="server" SkinID="ddlRequired" AutoPostBack="true"
                                TabIndex="1" OnSelectedIndexChanged="ddlSrch_SelectedIndexChanged">
                                <asp:ListItem Text="ALL" Value="1" Selected="True"></asp:ListItem>
                                <asp:ListItem Text="Doctor Speciality" Value="2"></asp:ListItem>
                                <asp:ListItem Text="Doctor Category" Value="3"></asp:ListItem>
                                <asp:ListItem Text="Doctor Qualification" Value="4"></asp:ListItem>
                                <asp:ListItem Text="Doctor Class" Value="5"></asp:ListItem>
                                   <asp:ListItem Text="Doctor Campaign" Value="6"></asp:ListItem>
                               <%--  <asp:ListItem Text="Doctor Territory" Value="6"></asp:ListItem>--%>
                                <%--<asp:ListItem Text="Doctor Name" Value="7" ></asp:ListItem>--%>
                          <%--  </asp:DropDownList>
                            <asp:TextBox ID="txtsearch" runat="server" SkinID="MandTxtBox" CssClass="TEXTAREA"
                                Visible="false"></asp:TextBox>
                            <asp:DropDownList ID="ddlSrc2" runat="server" Visible="false" SkinID="ddlRequired"
                                TabIndex="4">
                            </asp:DropDownList>
                            <asp:Button ID="Btnsrc" runat="server" CssClass="BUTTON" Width="30px" Height="25px"
                                Text="Go" OnClick="Btnsrc_Click" Visible="false" />
                        </td>
                    </tr>
                </table>
                </center>--%>
                <br />
                <center>
                <asp:Label ID="lblmiss" Text="Missed Listed Doctor" runat="server" Font-Size="Large" ForeColor="Red"></asp:Label>
                    <asp:Label ID="lblmisCnt" runat="server" Font-Size="Large" ForeColor="BlueViolet"></asp:Label>
                </center>
                <div>
                    <asp:GridView ID="grdDoctor" runat="server" AutoGenerateColumns="false" CssClass="mGrid" EmptyDataText="No Records Found" 
                        OnRowDataBound="grdDoctor_RowDataBound" BorderWidth="1" HeaderStyle-BackColor="#0097AC"
                        Font-Size="8pt" HorizontalAlign="Center" AllowSorting="True" OnSorting="grdDoctor_Sorting"
                        Width="85%">
                        <HeaderStyle BackColor="#0097AC" ForeColor="White" BorderWidth="1" />
                        <RowStyle BorderWidth="1" />
                        
                        <Columns>
                        
                            <asp:TemplateField HeaderText="S.No" HeaderStyle-BackColor="#0097AC" ItemStyle-HorizontalAlign="Center">
                                <ControlStyle Width="40%" />
                                <HeaderTemplate></HeaderTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text="<%#  ((GridViewRow)Container).RowIndex + 1 %>"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Listed Doctor Code" HeaderStyle-BackColor="#0097AC"
                                ItemStyle-HorizontalAlign="Left" Visible="false">
                                <ControlStyle Width="90%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDRCode" HeaderStyle-BackColor="#0097AC" runat="server" Text='<%# Bind("ListedDrCode") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="ListedDr_Name"
                                HeaderText="Listed Doctor Name" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="90%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDRName" runat="server" Text='<%# Bind("ListedDr_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                             <%-- <asp:TemplateField HeaderStyle-BackColor="#0097AC" 
                                HeaderText="Previous Visit" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="90%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblVisit" runat="server" ForeColor="Red"  ></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>--%>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_QuaName" HeaderText="Qual"
                                ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="60%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblAddress" runat="server" Text='<%# Bind("Doc_QuaName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_Cat_SName"
                                HeaderText="Category" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDOB" runat="server" Text='<%# Bind("Doc_Cat_SName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_Special_SName"
                                HeaderText="Specialty" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblMobile" runat="server" Text='<%# Bind("Doc_Special_SName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_ClsSName"
                                HeaderText="Class" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblEMail" runat="server" Text='<%# Bind("Doc_ClsSName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                           <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="territory_Name"
                                HeaderText="Territory" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="70%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblterr" runat="server" Text='<%# Bind("territory_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_SubCatName"
                                HeaderText="Campaign" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="70%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblsub" runat="server" Text='<%# Bind("Doc_SubCatName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                         <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                        VerticalAlign="Middle" />
                    </asp:GridView>
                </div>
            </asp:Panel>
        </center>
        <br />
           <center>
                <asp:Label ID="lblone" Text="One Visit Listed Doctor" runat="server" Font-Size="Large" ForeColor="Red"></asp:Label>
                <asp:Label ID="lbloneCnt" runat="server" Font-Size="Large" ForeColor="BlueViolet"></asp:Label>
                </center>
        <center>
        <asp:GridView ID="grdOneVisit" runat="server" AutoGenerateColumns="false" CssClass="mGrid"
                         BorderWidth="1" HeaderStyle-BackColor="#0097AC" EmptyDataText="No Records Found"  
                        Font-Size="8pt" HorizontalAlign="Center" 
                        Width="85%">
                        <HeaderStyle BackColor="#0097AC" ForeColor="White" BorderWidth="1" />
                        <RowStyle BorderWidth="1" />
                        <Columns>
                            <asp:TemplateField HeaderText="S.No" HeaderStyle-BackColor="#0097AC" ItemStyle-HorizontalAlign="Center">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text="<%#  ((GridViewRow)Container).RowIndex + 1 %>"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Listed Doctor Code" HeaderStyle-BackColor="#0097AC"
                                ItemStyle-HorizontalAlign="Left" Visible="false">
                                <ControlStyle Width="90%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDRCode" HeaderStyle-BackColor="#0097AC" runat="server" Text='<%# Bind("ListedDrCode") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" 
                                HeaderText="Listed Doctor Name" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="90%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDRName" runat="server" Text='<%# Bind("ListedDr_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC"  HeaderText="Qual"
                                ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="60%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblAddress" runat="server" Text='<%# Bind("Doc_Qua_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" 
                                HeaderText="Category" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDOB" runat="server" Text='<%# Bind("Doc_Cat_ShortName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" 
                                HeaderText="Specialty" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblMobile" runat="server" Text='<%# Bind("Doc_Spec_ShortName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" 
                                HeaderText="Class" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblEMail" runat="server" Text='<%# Bind("Doc_Class_ShortName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" 
                                HeaderText="Territory" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="70%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblterr" runat="server" Text='<%# Bind("territory_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                                 <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_SubCatName"
                                HeaderText="Campaign" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="70%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblsub" runat="server" Text='<%# Bind("Doc_SubCatName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                          <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                        VerticalAlign="Middle" />
                    </asp:GridView>
        </center>
           <br />
              <center>
                <asp:Label ID="lbltwo" Text="Two Visit Listed Doctor" runat="server" Font-Size="Large" ForeColor="Red"></asp:Label>
                    <asp:Label ID="lbltwoCnt" runat="server" Font-Size="Large" ForeColor="BlueViolet"></asp:Label>
                </center>
        <center>
        <asp:GridView ID="grdTwoVisit" runat="server" AutoGenerateColumns="false" CssClass="mGrid"
                        BorderWidth="1" HeaderStyle-BackColor="#0097AC" EmptyDataText="No Records Found"  
                        Font-Size="8pt" HorizontalAlign="Center" 
                        Width="85%">
                        <HeaderStyle BackColor="#0097AC" ForeColor="White" BorderWidth="1" />
                        <RowStyle BorderWidth="1" />
                         <Columns>
                            <asp:TemplateField HeaderText="S.No" HeaderStyle-BackColor="#0097AC" ItemStyle-HorizontalAlign="Center">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text="<%#  ((GridViewRow)Container).RowIndex + 1 %>"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Listed Doctor Code" HeaderStyle-BackColor="#0097AC"
                                ItemStyle-HorizontalAlign="Left" Visible="false">
                                <ControlStyle Width="90%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDRCode" HeaderStyle-BackColor="#0097AC" runat="server" Text='<%# Bind("ListedDrCode") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="ListedDr_Name"
                                HeaderText="Listed Doctor Name" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="90%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDRName" runat="server" Text='<%# Bind("ListedDr_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_QuaName" HeaderText="Qual"
                                ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="60%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblAddress" runat="server" Text='<%# Bind("Doc_Qua_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_Cat_SName"
                                HeaderText="Category" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDOB" runat="server" Text='<%# Bind("Doc_Cat_ShortName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_Special_SName"
                                HeaderText="Specialty" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblMobile" runat="server" Text='<%# Bind("Doc_Spec_ShortName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_ClsSName"
                                HeaderText="Class" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblEMail" runat="server" Text='<%# Bind("Doc_Class_ShortName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="territory_Name"
                                HeaderText="Territory" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="70%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblterr" runat="server" Text='<%# Bind("territory_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                                 <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_SubCatName"
                                HeaderText="Campaign" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="70%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblsub" runat="server" Text='<%# Bind("Doc_SubCatName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                          <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                        VerticalAlign="Middle" />
                    </asp:GridView>
        </center>
           <br /> <center>
                <asp:Label ID="lblthree" Text="Three Visit Listed Doctor" runat="server" Font-Size="Large" ForeColor="Red"></asp:Label>
                <asp:Label ID="lblthreecnt" runat="server" Font-Size="Large" ForeColor="BlueViolet"></asp:Label>
                </center>
        <center>
        <asp:GridView ID="grdThreeVisit" runat="server" AutoGenerateColumns="false" CssClass="mGrid"
                         BorderWidth="1" HeaderStyle-BackColor="#0097AC" EmptyDataText="No Records Found"  
                        Font-Size="8pt" HorizontalAlign="Center" 
                        Width="85%">
                        <HeaderStyle BackColor="#0097AC" ForeColor="White" BorderWidth="1" />
                        <RowStyle BorderWidth="1" />
                        <Columns>
                            <asp:TemplateField HeaderText="S.No" HeaderStyle-BackColor="#0097AC" ItemStyle-HorizontalAlign="Center">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text="<%#  ((GridViewRow)Container).RowIndex + 1 %>"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Listed Doctor Code" HeaderStyle-BackColor="#0097AC"
                                ItemStyle-HorizontalAlign="Left" Visible="false">
                                <ControlStyle Width="90%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDRCode" HeaderStyle-BackColor="#0097AC" runat="server" Text='<%# Bind("ListedDrCode") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="ListedDr_Name"
                                HeaderText="Listed Doctor Name" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="90%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDRName" runat="server" Text='<%# Bind("ListedDr_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_QuaName" HeaderText="Qual"
                                ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="60%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblAddress" runat="server" Text='<%# Bind("Doc_Qua_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_Cat_SName"
                                HeaderText="Category" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDOB" runat="server" Text='<%# Bind("Doc_Cat_ShortName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_Special_SName"
                                HeaderText="Specialty" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblMobile" runat="server" Text='<%# Bind("Doc_Spec_ShortName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_ClsSName"
                                HeaderText="Class" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblEMail" runat="server" Text='<%# Bind("Doc_Class_ShortName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="territory_Name"
                                HeaderText="Territory" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="70%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblterr" runat="server" Text='<%# Bind("territory_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                                 <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_SubCatName"
                                HeaderText="Campaign" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="70%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblsub" runat="server" Text='<%# Bind("Doc_SubCatName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                         <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                        VerticalAlign="Middle" />
                    </asp:GridView>
        </center>
             <br />
              <center>
                <asp:Label ID="lblmore" Text="More than Three Visit Listed Doctor" runat="server" Font-Size="Large" ForeColor="Red"></asp:Label>
                <asp:Label ID="lblmoreCnt" runat="server" Font-Size="Large" ForeColor="BlueViolet"></asp:Label>
                </center>
        <center>
        <asp:GridView ID="grdMoreVisit" runat="server" AutoGenerateColumns="false" CssClass="mGrid"
                        BorderWidth="1" HeaderStyle-BackColor="#0097AC" EmptyDataText="No Records Found"  
                        Font-Size="8pt" HorizontalAlign="Center" 
                        Width="85%">
                        <HeaderStyle BackColor="#0097AC" ForeColor="White" BorderWidth="1" />
                        <RowStyle BorderWidth="1" />
                         <Columns>
                            <asp:TemplateField HeaderText="S.No" HeaderStyle-BackColor="#0097AC" ItemStyle-HorizontalAlign="Center">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text="<%#  ((GridViewRow)Container).RowIndex + 1 %>"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Listed Doctor Code" HeaderStyle-BackColor="#0097AC"
                                ItemStyle-HorizontalAlign="Left" Visible="false">
                                <ControlStyle Width="90%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDRCode" HeaderStyle-BackColor="#0097AC" runat="server" Text='<%# Bind("ListedDrCode") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="ListedDr_Name"
                                HeaderText="Listed Doctor Name" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="90%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDRName" runat="server" Text='<%# Bind("ListedDr_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_QuaName" HeaderText="Qual"
                                ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="60%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblAddress" runat="server" Text='<%# Bind("Doc_Qua_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_Cat_SName"
                                HeaderText="Category" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblDOB" runat="server" Text='<%# Bind("Doc_Cat_ShortName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_Special_SName"
                                HeaderText="Specialty" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblMobile" runat="server" Text='<%# Bind("Doc_Spec_ShortName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_ClsSName"
                                HeaderText="Class" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="40%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblEMail" runat="server" Text='<%# Bind("Doc_Class_ShortName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="territory_Name"
                                HeaderText="Territory" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="70%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblterr" runat="server" Text='<%# Bind("territory_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                                 <asp:TemplateField HeaderStyle-BackColor="#0097AC" SortExpression="Doc_SubCatName"
                                HeaderText="Campaign" ItemStyle-HorizontalAlign="Left">
                                <ControlStyle Width="70%" />
                                <ItemTemplate>
                                    <asp:Label ID="lblsub" runat="server" Text='<%# Bind("Doc_SubCatName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                         <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                        VerticalAlign="Middle" />
                    </asp:GridView>
        </center>
    </div>
    </form>
</body>
</html>
