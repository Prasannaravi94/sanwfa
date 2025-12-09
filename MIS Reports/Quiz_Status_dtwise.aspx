<%@ Page Language="C#" AutoEventWireup="true" EnableEventValidation = "false" CodeFile="Quiz_Status_dtwise.aspx.cs" Inherits="MIS_Reports_Quiz_Status_dtwise" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quiz Test Result</title>
   
      <style type="text/css">
         .padding
        {
            padding:3px;
        }
          .chkboxLocation label 
{  
    padding-left: 5px; 
}
    td.stylespc
        {
            padding-bottom:5px;
            padding-right :5px;
        }
         .selected_row
        {
            background-color:lightblue;
            color:Black;
        }
        
    </style>
     <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript">
        $(function () {
            $("[id*=GrdFixation] td").bind("click", function () {
                var row = $(this).parent();
                $("[id*=GrdFixation] tr").each(function () {
                    if ($(this)[0] != row[0]) {
                        $("td", this).removeClass("selected_row");
                    }
                });
                $("td", row).each(function () {
                    if (!$(this).hasClass("selected_row")) {
                        $(this).addClass("selected_row");
                    } else {
                        $(this).removeClass("selected_row");
                    }
                });
            });
        });
    </script>
   
         <link type="text/css" rel="stylesheet" href="../../css/repstyle.css" />
<script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    
         <link type="text/css" rel="stylesheet" href="../../css/repstyle.css" />
  <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>

   <%-- <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>--%>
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
          function showQuizDetails(sfcode, div_code, sf_name, imonth, iyear, ans,day) {
              popUpObj = window.open("rptQuiz_Status.aspx?sfcode=" + sfcode + "&div_code=" + div_code + "&sf_name=" + sf_name + "&imonth=" + imonth + "&iyear=" + iyear + "&ans=" + ans +"&day=" + day,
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
                                         OnClientClick="return PrintPanel();"  Visible="false"
                                         />
                                </td>
                                <td>
                                   
                                     <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px" />
                                </td>
                             
                                <td>
                                    <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                        OnClientClick="RefreshParent()"
                                        />
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
      <asp:Panel ID="pnlContents" runat="server">
        
  
     <center>     
                 <div align="center">
                    <asp:Label ID="lblHead" runat="server" Text=""
                        Font-Underline="True"
                        Font-Bold="True" Font-Names="Verdana" ForeColor="BlueViolet" Font-Size="15pt"></asp:Label>
                    <br />
                       <br />
                    <asp:Label ID="LblForceName" runat="server" Font-Bold="True" Font-Names="Verdana"
                        Font-Size="12pt"></asp:Label>
                </div>
             
      <br />
      
                
                      
                        <asp:GridView ID="GrdFixation" runat="server" AlternatingRowStyle-CssClass="alt" 
                            AutoGenerateColumns="true" CssClass="mGrids" EmptyDataText="No Records Found" 
                            GridLines="Both" HorizontalAlign="Center"  BorderWidth="1"
                            OnRowCreated="GrdFixation_RowCreated" onrowdatabound="GrdFixation_RowDataBound" 
                            ShowHeader="False" Width="90%" Font-Names="calibri" Font-Size="Small">
                            <HeaderStyle Font-Bold="False" Wrap="false" />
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
                  
          
    </center>

        </asp:Panel>
    </div>

    </form>
</body>
</html>
