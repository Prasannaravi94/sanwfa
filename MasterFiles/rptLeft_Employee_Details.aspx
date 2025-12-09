<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptLeft_Employee_Details.aspx.cs" Inherits="MasterFiles_rptResigned_User_Status" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Left Employee Details</title>
    <link type="text/css" rel="Stylesheet" href="../css/Report.css"/>
    <script src="../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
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
   
    <style type="text/css">
        .rptCellBorder
        {
            border: 1px solid;
            border-color :#999999;
        }
        
        .remove  
  {
    text-decoration:none;
  }
.Grid {background-color: #fff; margin: 5px 0 10px 0; border: solid 1px #525252; border-collapse:collapse; font-family:Calibri; color: #474747;}
.Grid td {
      padding: 2px;
      border: solid 1px #c1c1c1; }
.Grid th  {
      padding : 4px 2px;
      color: #fff;
      background: #363670 url(Images/grid-header.png) repeat-x top;
      border-left: solid 1px #525252;
      font-size: 0.9em; }
.Grid .alt {
      background: #fcfcfc url(Images/grid-alt.png) repeat-x top; }
.Grid .pgr {background: #363670 url(Images/grid-pgr.png) repeat-x top; }
.Grid .pgr table { margin: 3px 0; }
.Grid .pgr td { border-width: 0; padding: 0 6px; border-left: solid 1px #666; font-weight: bold; color: #fff; line-height: 12px; }  
.Grid .pgr a { color: Gray; text-decoration: none; }
.Grid .pgr a:hover { color: #000; text-decoration: none; }
- See more at: http://www.dotnetfox.com/articles/gridview-custom-css-style-example-in-Asp-Net-1088.aspx#sthash.vNmATWeI.dpuf
        .mGrid
        {
            margin-bottom: 0px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <asp:Panel ID="pnlbutton" runat="server">
            <table width="100%">
                <tr>
                <td width="20%"></td>
                    <td width="80%" align="center" >
                    <asp:Label ID="lblHead" Text="Left Employee Details"  Font-Underline="True" Font-Size="14px" Font-Bold="True" ForeColor="#794044" 
                runat="server"></asp:Label>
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
    </div>
    <asp:Panel ID="pnlContents" runat="server" Width="100%">
    <div>
        <div align="center">
            <%--<asp:Label ID="lblHead" Text="Product Exposure Analysis" SkinID="lblMand" Font-Underline="true"
                runat="server"></asp:Label>--%>
        </div>
        <div>
                <table width="100%" align="center">
                    <tr>
                    <td width="2.5%"></td>
                        <td align="left">
                            <asp:Label ID="lblIdRegionName" Text="Filed Force Name :" runat="server" SkinID="lblMand" Visible="false"></asp:Label>
                            <asp:Label ID="lblRegionName" runat="server" SkinID="lblMand" Font-Bold="true" Visible="false" ></asp:Label>
                        </td>
                       
                        <td align="left">
                            <asp:Label ID="lblIDMonth" Text="Month :" runat="server" SkinID="lblMand"></asp:Label>
                            <asp:Label ID="lblMonth" runat="server" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left">
                            <asp:Label ID="lblIDYear" Text="Year :" runat="server" SkinID="lblMand"></asp:Label>
                            <asp:Label ID="lblYear" runat="server" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left">
                        <asp:Label ID="lblprd_name" Text="Product Name :" runat="server" SkinID="lblMand" Visible="false"></asp:Label>
                            <asp:Label ID="lblname" runat="server" SkinID="lblMand" Font-Bold="true"></asp:Label>
                        </td>
                    </tr>
                </table>
           </div>
            <br />
              <table width="100%" align="center">
                <tbody>
                    <tr>
                        <td align="center">
                            <asp:GridView ID="grdSalesForce" runat="server" Width="85%" HorizontalAlign="Center"
                                AutoGenerateColumns="false" PageSize="10" EmptyDataText="No Records Found" AllowSorting="True" OnSorting="grdSalesForce_Sorting"
                                CssClass="mGrid"  AlternatingRowStyle-CssClass="alt">
                                <HeaderStyle Font-Bold="False" />
                        
                                <PagerStyle CssClass="gridview1"  ></PagerStyle>
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No">
                                        <ControlStyle Width="90%"></ControlStyle>                                   
                                                                          
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" Font-Size="9pt"  runat="server" Text='<%# (grdSalesForce.PageIndex * grdSalesForce.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Sf_Code" Visible="false">
                                   
                                        <ItemTemplate>
                                            <asp:Label ID="lblSF_Code" Font-Size="9pt"  runat="server" Text='<%#   Bind("SFCODE") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField  HeaderText="Employee Code" >                                                                      
                                        <ItemTemplate>
                                            <asp:Label ID="lblemp_code" Font-Size="9pt"  runat="server" Text='<%# Bind("EMPID") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                 
                                    <asp:TemplateField SortExpression="SF_Name" HeaderText="FieldForce Name" HeaderStyle-ForeColor="White"  >                              
                                        <ItemTemplate>
                                            <asp:Label ID="lblsfName" Font-Size="9pt"  runat="server" Text='<%# Bind("SFNAME") %>'></asp:Label></a>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                  
                                    <asp:TemplateField SortExpression="sf_Designation_Short_Name"  HeaderText="Designation" HeaderStyle-ForeColor="White" >
                                        <ItemTemplate>
                                            <asp:Label ID="lblDesiName" Font-Size="9pt"  runat="server" Text='<%# Bind("DESG") %>'></asp:Label>
                                        </ItemTemplate>                                     
                                    </asp:TemplateField>
                                    <asp:TemplateField SortExpression="Sf_HQ" HeaderText="HQ" HeaderStyle-ForeColor="White">                                    
                                        <ItemTemplate>
                                            <asp:Label ID="lblHQ" Font-Size="9pt"  runat="server" Text='<%# Bind("HQ") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Date of Joining" >                                    
                                        <ItemTemplate>
                                            <asp:Label ID="lbl_Dcr_Start" Font-Size="9pt"  runat="server" Text='<%# Bind("JOINDATE") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Date of Exit" >                                    
                                        <ItemTemplate>
                                            <asp:Label ID="lbl_Dcr_End" Font-Size="9pt"  runat="server" Text='<%# Bind("EXITDATE") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Date of last report submitted" >                                    
                                        <ItemTemplate>
                                            <asp:Label ID="lbl_Dcr_submitdt" Font-Size="9pt"  runat="server" Text='<%# Bind("DCRSUBMITTEDDT") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Last Expense Paid month" HeaderStyle-ForeColor="White">                                    
                                        <ItemTemplate>
                                            <asp:Label ID="paidmon" Font-Size="9pt"  runat="server" Text='<%# Bind("PAIDMON") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Pending Expense Month" HeaderStyle-ForeColor="White">                                    
                                        <ItemTemplate>
                                            <asp:Label ID="pendingmon" Font-Size="9pt"  runat="server" Text='<%# Bind("PENDINGMON") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Pending Expense Amount" HeaderStyle-ForeColor="White">                                    
                                        <ItemTemplate>
                                            <asp:Label ID="pendingamt" Font-Size="9pt"  runat="server" Text='<%# Bind("PENDINGAMT") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Closing Balance CL" HeaderStyle-ForeColor="White">                                    
                                        <ItemTemplate>
                                            <asp:Label ID="cl" Font-Size="9pt"  runat="server" Text='<%# Bind("CL_BAL") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Closing Balance SL" HeaderStyle-ForeColor="White">                                    
                                        <ItemTemplate>
                                            <asp:Label ID="sl" Font-Size="9pt"  runat="server" Text='<%# Bind("SL_BAL") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Closing Balance PL" HeaderStyle-ForeColor="White">                                    
                                        <ItemTemplate>
                                            <asp:Label ID="pl" Font-Size="9pt"  runat="server" Text='<%# Bind("PL_BAL") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <%--  <asp:TemplateField HeaderText="TP View">
                                  <ControlStyle Font-Bold="True" Font-Names="Verdana" Font-Size="X-Small" ForeColor="darkblue" />
                                  <ItemStyle BorderColor="LightGray" BorderStyle="Solid" BorderWidth="1px" Font-Bold="False"
                                   ForeColor="darkblue" />
                                       <ItemTemplate>
                                 <a target="_blank" href="rptResigned_User_Status1.aspx?sfcode=<%# Eval("SF_Code") %>&DCR_Start_Date=<%#Eval("DCR_Start_Date") %>&DCR_End_Date=<%#Eval("DCR_End_Date") %>&div_code=<%#Eval("Division_Code") %>&SF_Name=<%#Eval("SF_Name") %>&TP_DCR=TP" class="tr_det_head"
                                onclick="ShowProgress();">Click Here </a>
                              
                                </ItemTemplate>
                             </asp:TemplateField>--%>

                              
                                
                                   <%--  <asp:HyperLinkField HeaderText="TP View" Text="Click here" DataNavigateUrlFormatString="~/MasterFiles/rptResigned_User_Status1.aspx?sfcode={0}&amp;DCR_Start_Date={1}&amp;DCR_End_Date={2}&amp;div_code={3}&amp;SF_Name={4}&amp;tp_DCR=TP"
                                        DataNavigateUrlFields="SF_Code,DCR_Start_Date,DCR_End_Date,Division_Code,SF_Name,TP_DCR">
                                        <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                        </ControlStyle>
                                        <ItemStyle BorderStyle="Solid" ForeColor="DarkBlue" BorderWidth="1px" Font-Size="9pt" 
                                            HorizontalAlign="Center" Font-Bold="False"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" ></HeaderStyle>
                                    </asp:HyperLinkField>--%>
                                    <%-- <asp:HyperLinkField HeaderText="DCR View" Text="Click here" DataNavigateUrlFormatString="~/MasterFiles/rptResigned_User_Status1.aspx?sfcode={0}&amp;DCR_Start_Date={1}&amp;DCR_End_Date={2}&amp;div_code={3}&amp;SF_Name={4}&amp;tp_DCR=DCR"
                                        DataNavigateUrlFields="SF_Code,DCR_Start_Date,DCR_End_Date,Division_Code,SF_Name,TP_DCR">
                                        <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                        </ControlStyle>
                                        <ItemStyle BorderStyle="Solid" ForeColor="DarkBlue" BorderWidth="1px" Font-Size="9pt" 
                                            HorizontalAlign="Center" Font-Bold="False"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" ></HeaderStyle>
                                    </asp:HyperLinkField>--%>

                                   <%--  <asp:HyperLinkField HeaderText="Leave Status" Text="Click here" DataNavigateUrlFormatString="~/MasterFiles/rptResigned_User_Status1.aspx?sfcode={0}&amp;DCR_Start_Date={1}&amp;DCR_End_Date={2}&amp;div_code={3}&amp;SF_Name={4}&amp;tp_DCR=Leave"
                                        DataNavigateUrlFields="SF_Code,DCR_Start_Date,DCR_End_Date,Division_Code,SF_Name,TP_DCR">
                                        <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                        </ControlStyle>
                                        <ItemStyle BorderStyle="Solid" ForeColor="DarkBlue" BorderWidth="1px" Font-Size="9pt" 
                                            HorizontalAlign="Center" Font-Bold="False"></ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" ></HeaderStyle>
                                    </asp:HyperLinkField>--%>
                                   
                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>
                </tbody>
            </table>
            </div>      
    </asp:Panel>
    </form>
</body>
</html>