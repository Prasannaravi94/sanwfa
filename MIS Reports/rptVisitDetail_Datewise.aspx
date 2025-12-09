<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptVisitDetail_Datewise.aspx.cs" Inherits="MIS_Reports_rptVisitDetail_Datewise" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Visit Detail - DateWise</title>
 <link type="text/css" rel="stylesheet" href="../../css/repstyle.css" />
  <link type="text/css" rel="stylesheet" href="../css/Report.css" />
      <script src="../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
     <script language="Javascript">
         function RefreshParent() {
             window.opener.document.getElementById('form1').click();
             window.close();
         }
    </script>
    <script type="text/javascript">
        $(function () {
            $('#btnExcel').click(function () {
                //var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                //location.href = url
                var myBlob = new Blob([pnlContents.innerHTML], { type: 'application/vnd.ms-excel' });
                var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                var a = document.createElement("a");
                document.body.appendChild(a);
                a.href = url;
                a.download = "VisitDetails_datewise.xls";
                a.click();
                setTimeout(function () { window.URL.revokeObjectURL(url); }, 0);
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
             .divider
    {

    height: 2px;

    width: 90%;

    margin: 5px auto 5px auto;

    vertical-align: middle;

    background-color:#E9E7E3;
    
    }
        
        .remove  
  {
    text-decoration:none;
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
                    <asp:Label ID="lblHead" Text="Visit Detail - DateWise" SkinID="lblMand" Font-Bold="true"  Font-Underline="true"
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
                    <td width="9%"></td>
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
            <table width="100%" align="center">
                <tbody>
                    <tr>
                        <td align="center">
                            <asp:Table ID="tbl"  runat="server" Style="border-collapse: collapse;  border: solid 1px Black;
                                 font-family: Calibri" Font-Size="8pt" GridLines="Both" Width="95%">
                            </asp:Table>
                        </td>
                    </tr>
                </tbody>
            </table>  
              <table  width="100%" align="center">
            <tbody >
                     <tr>
                    <td>
                        <div align="center">
                            <asp:DataList ID="DLoneVisitDoc"
                                ForeColor="White" runat="server" RepeatDirection="Vertical" OnItemDataBound="ItemDB" align="center"
                                RepeatColumns="1">
                                <HeaderStyle BorderColor="Black" />
                                <ItemStyle BackColor="#E6F5F7" />
                                <%-- <ItemTemplate> 
                                       <asp:Label ID="lblName" Style="text-align: left; font-family: Verdana; font-size: 8pt"
                                       runat="server" Text='<%# Eval("sf_name") %>'></asp:Label>
                               </ItemTemplate>--%>
                                <ItemStyle BackColor="White" ForeColor="Black" BorderWidth="1px" />
                                <%--<AlternatingItemStyle BackColor="#B2E0E6" />--%>
                                <ItemStyle />
                                <%-- <ItemTemplate>                                   
                                   <asp:Label ID="lblName" Style="text-align: left; font-family: Verdana; font-size: 8pt"
                                       runat="server" Text='<%# Eval("Territory_Planned") %>'></asp:Label>
                               </ItemTemplate>--%>
                                <ItemTemplate>

                                <table >

                                  <tr>
                                  <td colspan="6">

                                    <h3 width="200px" align="center"  style="background-color: LightSeaGreen; color: White;font-size:11pt;">
                                        <%# Eval("Date_Name")%>
                                        
                                    </h3>
                                  </td>
                                  </tr>
                                    <tr class="divider">
                           <%--         <td>
                                      <asp:Label id="lblSLNO" runat="server" Width="50px" Text='<%# Container.ItemIndex+1 %>' ></asp:Label>
                                    </td>--%>
                                <td>
                                <asp:Label ID="lblDr_Name" runat="server" Width="200px" Font-Size="9pt"  Text='<%# Eval("ListedDr_Name")%>'></asp:Label>
                               </td>
                              
                                <td>
                                <asp:Label ID="lblQual" runat="server" Width="100px" Font-Size="9pt" Text='<%# Eval("Doc_Qua_Name")%>'></asp:Label>
                                </td>
                                 <td>
                                <asp:Label ID="lblspec" runat="server" Width="100px" Font-Size="9pt" Text='<%# Eval("Doc_Spec_ShortName")%>'></asp:Label>
                                </td>
                                 <td>
                                <asp:Label ID="lblcat" runat="server" Width="100px" Font-Size="9pt" Text='<%# Eval("Doc_Cat_ShortName")%>'></asp:Label>
                                </td>
                                 <td>
                                <asp:Label ID="lblclass" runat="server" Width="100px" Font-Size="9pt" Text='<%# Eval("Doc_Class_ShortName")%>'></asp:Label>
                                </td>
                                <td>
                                <asp:Label ID="lblprod" runat="server" Width="500px" Font-Size="9pt" Text='<%# Eval("Product_Detail")%>'></asp:Label>
                                </td>
                                
                                  </tr>
                                </table>
                                    <%--<br />
                                    <b>
                                        <asp:Label runat="server" Text='<%# Eval("sf_name")%>' ID="lblTitle"> </asp:Label>
                                        <br />
                                        Tour Date :
                                        <%#Eval("Date")%>
                                        <br />
                                        Territory_Planned :
                                        <%# Eval("Territory_Planned")%>
                                        <br />--%>
                                </ItemTemplate>
                            </asp:DataList>
                        </div>
                    </td>
                </tr>
            </tbody>
            </table>

         <table  width="100%" align="center">
            <tbody >
                     <tr>
                    <td>
                        <div align="center">
                            <asp:DataList ID="DLoneVisitCIP"
                                ForeColor="White" runat="server" RepeatDirection="Vertical" OnItemDataBound="ItemDB_CIP" align="center"
                                RepeatColumns="1">
                                <HeaderStyle BorderColor="Black" />
                                <ItemStyle BackColor="#E6F5F7" />
                              
                                <ItemStyle BackColor="White" ForeColor="Black" BorderWidth="1px" />
                                
                                <ItemStyle />
                             
                                <ItemTemplate>

                                <table >

                                  <tr>
                                  <td colspan="6">

                                    <h3 width="200px" align="center"  style="background-color: LightSeaGreen; color: White;font-size:11pt;">
                                        <%# Eval("Date_Name")%>
                                        
                                    </h3>
                                  </td>
                                  </tr>
                                    <tr class="divider">
                           <%--         <td>
                                      <asp:Label id="lblSLNO" runat="server" Width="50px" Text='<%# Container.ItemIndex+1 %>' ></asp:Label>
                                    </td>--%>
                                <td>
                                <asp:Label ID="lblCIP_Name" runat="server" Width="200px" Font-Size="9pt"  Text='<%# Eval("Name")%>'></asp:Label>
                               </td>
                                <td>
                                <asp:Label ID="lblCIPhosp" runat="server" Width="200px" Font-Size="9pt"  Text='<%# Eval("Hospital_Name")%>'></asp:Label>
                               </td>
                                <td>
                                <asp:Label ID="lblCIPQual" runat="server" Width="100px" Font-Size="9pt" Text='<%# Eval("Qua_Name")%>'></asp:Label>
                                </td>
                                 <td>
                                <asp:Label ID="lblCIPdesg" runat="server" Width="100px" Font-Size="9pt" Text='<%# Eval("Designation_Name")%>'></asp:Label>
                                </td>
                                 <td>
                                <asp:Label ID="lblCIPcat" runat="server" Width="100px" Font-Size="9pt" Text='<%# Eval("Category_Name")%>'></asp:Label>
                                </td>
                                
                                <td>
                                <asp:Label ID="lblCIPprod" runat="server" Width="500px" Font-Size="9pt" Text='<%# Eval("Product_Detail")%>'></asp:Label>
                                </td>
                                
                                  </tr>
                                </table>
                                    <%--<br />
                                    <b>
                                        <asp:Label runat="server" Text='<%# Eval("sf_name")%>' ID="lblTitle"> </asp:Label>
                                        <br />
                                        Tour Date :
                                        <%#Eval("Date")%>
                                        <br />
                                        Territory_Planned :
                                        <%# Eval("Territory_Planned")%>
                                        <br />--%>
                                </ItemTemplate>
                            </asp:DataList>
                        </div>
                    </td>
                </tr>
            </tbody>
            </table>
            <br />
            </div>      
    </asp:Panel>
    </form>
</body>
</html>



