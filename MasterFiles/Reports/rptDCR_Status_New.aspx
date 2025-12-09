<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptDCR_Status_New.aspx.cs" Inherits="MasterFiles_Reports_rptDCR_Status_New" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
<link type="text/css" rel="stylesheet" href="../../css/repstyle.css" />
 <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
     <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>

  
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
   .cls
        {
            font-weight: bold;
            padding: 5px;
            border: 3px solid #C1DAD7;
        }                
        .c1
        {
            background: #4b8c74;
        }
        
        .c2
        {
            background: #74c476;
        }
        
        .c3
        {
            background: #a4e56d;
        }
        
        .c4
        {
            background: #cffc83;
        }
    </style>

</head>
<body>
    <form id="form1" runat="server">
      <asp:Panel ID="pnlContents" runat="server" Width="100%">
    <div>
        <asp:Panel ID="pnlbutton" runat="server">
            <table width="100%">
                <tr>
                <td width="20%"></td>
                    <td width="80%" align="center" >
                    <asp:Label ID="lblHead" Text="Daily Call Status" ForeColor="Maroon" Font-Size="14px"  Font-Bold="true"  Font-Underline="true"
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
                            <asp:Label ID="lblIdRegionName" Text="Filed Force Name :" runat="server" SkinID="lblMand"></asp:Label>
                            <asp:Label ID="lblRegionName" runat="server" SkinID="lblMand" Font-Bold="true" ></asp:Label>
                        </td>
                       
                        <td align="left">
                            <asp:Label ID="lblIDMonth" Text="Month :" runat="server" SkinID="lblMand"></asp:Label>
                            <asp:Label ID="lblMonth" runat="server" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left">
                            <asp:Label ID="lblIDYear" Text="Year :" runat="server" SkinID="lblMand"></asp:Label>
                            <asp:Label ID="lblYear" runat="server" SkinID="lblMand"></asp:Label>
                        </td>
                        
                    </tr>
                </table>
           </div>
            <br />
             <asp:Panel ID="Panel1" runat="server">
            <table  align="center" width="100%">
              
                    <tr>
                        <td align="center" style="vertical-align: top;">
                         
                               
                                        <asp:GridView ID="Grdprd" runat="server" AlternatingRowStyle-CssClass="alt"
                                            AutoGenerateColumns="true" CssClass="mGrids" EmptyDataText="No Records Found"
                                            GridLines="Both" HorizontalAlign="Center" BorderWidth="1" OnRowCreated="Grdprd_RowCreated"
                                            OnRowDataBound="Grdprd_RowDataBound" ShowHeader="False"  Font-Names="calibri"
                                            Font-Size="Small">
                                            <HeaderStyle Font-Bold="False" />
                                            <PagerStyle CssClass="pgr" />
                                            <SelectedRowStyle BackColor="BurlyWood" />
                                            <AlternatingRowStyle CssClass="alt" />
                                            <RowStyle HorizontalAlign="left" VerticalAlign="Middle" Font-Size="11px" Font-Names="calibri" />
                                            <Columns>
                                            </Columns>
                                            <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" BorderStyle="Solid"
                                                BorderWidth="2" Font-Bold="True" ForeColor="Black" Height="5px" HorizontalAlign="Center"
                                                VerticalAlign="Middle" />
                                        </asp:GridView>

                            
                          

                    
                        </td>
                          <td align="center" style="vertical-align: top;">
                        
                             
                                   
                                        <asp:GridView ID="GridView1" runat="server" AlternatingRowStyle-CssClass="alt"
                                            AutoGenerateColumns="true" CssClass="mGrids" EmptyDataText="No Records Found"
                                            GridLines="Both" HorizontalAlign="Center" BorderWidth="1" OnRowCreated="GridView1_RowCreated"
                                            OnRowDataBound="GridView1_RowDataBound" ShowHeader="False" Font-Names="calibri"
                                            Font-Size="Small">
                                            <HeaderStyle Font-Bold="False" />
                                            <PagerStyle CssClass="pgr" />
                                            <SelectedRowStyle BackColor="BurlyWood" />
                                            <AlternatingRowStyle CssClass="alt" />
                                            <RowStyle HorizontalAlign="left" VerticalAlign="Middle" Font-Size="11px" Font-Names="calibri" />
                                            <Columns>
                                            </Columns>
                                            <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" BorderStyle="Solid"
                                                BorderWidth="2" Font-Bold="True" ForeColor="Black" Height="5px" HorizontalAlign="Center"
                                                VerticalAlign="Middle" />
                                        </asp:GridView>

                                  
                              
                            

                        
                        </td>
                    </tr>
               
            </table>  
              </asp:Panel>
            <br />

       
            <center >
            <asp:Label ID="lblwrk" Text="Work Type" Font-Bold="true" ForeColor="Tomato" Font-Size="15px" Font-Underline="true" runat="server" ></asp:Label>
            </center>
            <br />

             <table width="100%">
                <tr>
                    <td>
                        <center>
                            <asp:DataList ID="DataList2" Font-Size="9pt" HeaderStyle-BackColor="#666699" Width="60%"
                                runat="server" RepeatDirection="Vertical" RepeatColumns="3">
                                <HeaderStyle ForeColor="White" />
                                <ItemStyle BackColor="White" ForeColor="Black" />
                                <AlternatingItemStyle />
                                <ItemStyle />
                                <ItemTemplate>
                                    <b></b>
                                    <asp:Label ID="lblWType_SName" ForeColor="HotPink" Font-Bold="true" runat="server"
                                        Width="10%" Text='<%#Eval("WType_SName")%>'></asp:Label>&nbsp&nbsp
                                    <asp:Label ID="lblWorktype_Name_B" ForeColor="darkMagenta" Font-Bold="true" runat="server"
                                        Text='<%#Eval("Worktype_Name_B")%>'></asp:Label>&nbsp&nbsp&nbsp&nbsp&nbsp
                                </ItemTemplate>
                            </asp:DataList>
                        </center>
                    </td>
                    <td>
                        <table>
                            <tr class="cls">
                                <th class="c1 cls">
                                    Short Name
                                </th>
                                <th class="c2 cls">
                                    Full Name
                                </th>
                               
                            </tr>
                            <tr class="cls">
                                <td class="c1 cls">
                                    TL
                                </td>
                                <td class="c2 cls">
                                    Total Leave Days
                                </td>

                                
                            </tr>
                            <tr>
                                <td class="c1 cls">
                                    TH
                                </td>
                                <td class="c2 cls">
                                    Total Holiday Days
                                </td>
                                
                            </tr>
                             <tr>
                                <td class="c1 cls">
                                    TW
                                </td>
                                <td class="c2 cls">
                                    Total WeekOff Days
                                </td>
                                
                            </tr>
                                <tr>
                                <td class="c1 cls">
                                    TD
                                </td>
                                <td class="c2 cls">
                                    Total Delayed Days
                                </td>
                                
                            </tr>


                           
                        </table>
                    </td>
                </tr>
            </table>
            </div>      
    </asp:Panel>
    </form>
</body>
</html>