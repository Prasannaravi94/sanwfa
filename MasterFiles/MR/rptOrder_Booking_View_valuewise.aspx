<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptOrder_Booking_View_valuewise.aspx.cs" Inherits="MasterFiles_MR_rptOrder_Booking_View_valuewise" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Order Booking Valuewise</title>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="description" content="" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://fonts.googleapis.com/css?family=Roboto:300,400,500,700,900&display=swap"
        rel="stylesheet" />
    <link rel="stylesheet" href="../../assets/css/font-awesome.min.css" />
    <link rel="stylesheet" href="../../assets/css/bootstrap.min.css" />
    <link rel="stylesheet" href="../../assets/css/style.css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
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

      <script type="text/javascript">
    function callServerButtonEvent(sfCode, Month, Year, sfname, mode, Value) {
        
      // //alert("sfCode: " + sfCode + ", Month: " + Month + ", Year: " + Year + 
      // //       ", sfname: " + sfname + ", mode: " + mode + 
      // //       ", Value: " + Value + ", stockist_name: " + stockist_name);
      //  <%-- document.getElementById('<%=sf_Code.ClientID%>').value = a;
            document.getElementById('<%=lblYearExc.ClientID%>').value = b;--%>
         //document.getElementById("btnExcelGrid").click();
   
    }
</script>


    <style type="text/css">
        .box {
            background: #FFFFFF;
            border: 2px solid #FC8EAC;
            border-radius: 8px;
        }

        .box2 {
            background: #FFFFFF;
            border: 2px solid #7E8D29;
            border-radius: 8px;
        }

        .table td, .table th {
            border-top: 0px solid !important;
        }
        
        #Divclass {
    /*max-width: 1350px;*/ 
 max-width: 1200px;

  }


    </style>
</head>
<body>
 
     <form id="form1" runat="server">
   <%-- <div>
      <ucl2:Menu2 ID="menu1" runat="server" />
    </div>--%>
    <div>
    <%--<asp:HyperLink Target="_parent"--%>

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
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                        OnClick="btnPrint_Click"/>
                                </td>
                                <td>
                                    <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                         />
                                </td>
                               <%-- <td>
                                    <asp:Button ID="btnPDF" runat="server" Text="PDF" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                          />
                                </td>--%>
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
            <asp:Label ID="lblHead" Text="Order Booking From" SkinID="lblMand" Font-Underline="true"
                runat="server"></asp:Label>
        </div>
        <div>
                <table width="86%" align="center">
                    <tr>
                    <td width="2.5%"> </td>
                        <td align="left" width="45%">
                            <asp:Label ID="lblIdRegionName" Text="Filed Force Name :" runat="server" Font-Size="14px" SkinID="lblMand"></asp:Label>
                            <asp:Label ID="lblRegionName" runat="server" Font-Size="14px" SkinID="lblMand"></asp:Label>
                        </td>
                       
                    <%--  <td align="left">
                            <asp:Label ID="lblIDMonth" Text="Month :" runat="server" SkinID="lblMand"></asp:Label>
                            <asp:Label ID="lblMonth" runat="server" SkinID="lblMand"></asp:Label>
                        </td>--%>
                        

                         <td align="right">
                            <asp:Label ID="Label1" Text="Type :" runat="server" Font-Size="14px" SkinID="lblMand"></asp:Label>
                            <asp:Label ID="lblstockist" runat="server" Font-Size="14px" SkinID="lblMand"></asp:Label>
                        </td>
                    </tr>
                </table>
           </div>
            <br />
             <asp:Panel ID="Panel1" runat="server">
                <table width="100%"> 
                    <caption>
                        <asp:GridView ID="grddr" runat="server" AlternatingRowStyle-CssClass="alt" 
                            AutoGenerateColumns="true" CssClass="mGrids" EmptyDataText="No Records Found" 
                            GridLines="Both" HorizontalAlign="Center"  BorderWidth="1"
                            OnRowCreated="grddr_RowCreated" onrowdatabound="grddr_RowDataBound" 
                            ShowHeader="False" Width="90%" Font-Names="calibri" Font-Size="Small">
                            <HeaderStyle Font-Bold="False" />
                            <PagerStyle CssClass="pgr" />
                            <SelectedRowStyle BackColor="BurlyWood" />
                            <AlternatingRowStyle CssClass="alt" />
                            <RowStyle HorizontalAlign="left" VerticalAlign="Middle" Font-Size="Small" Font-Names="calibri" />
                            <Columns>
                            </Columns>
                            <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" 
                                BorderStyle="Solid" BorderWidth="2" Font-Bold="True" ForeColor="Black" 
                                Height="5px" HorizontalAlign="Center" VerticalAlign="Middle" />
                        </asp:GridView>
                    </caption>
                </table>
            </asp:Panel>
            </div>      
    </asp:Panel>
    </form>
</body>
</html>
