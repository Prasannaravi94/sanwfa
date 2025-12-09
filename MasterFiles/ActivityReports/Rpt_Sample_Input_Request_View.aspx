<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Rpt_Sample_Input_Request_View.aspx.cs"
    Inherits="MasterFiles_ActivityReports_Rpt_Sample_Input_Request_View" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Chemist_Business_FieldForce</title>
    <link type="text/css" rel="stylesheet" href="../../css/repstyle.css" />

     <script type="text/javascript">
         $(document).ready(function () {
             //
             $(".btnLstDr").mouseover(function () {
                 $(this).css("color", "Fuchsia");
                 $(this).css("font-weight", "bolder");
                 $(this).css("font-size", "14px");
             });
             $(".btnLstDr").mouseout(function () {
                 $(this).css("color", "black");
                 $(this).css("font-weight", "normal");
                 $(this).css("font-size", "13px");
             });
             //
             $(".btnDrMt").mouseover(function () {
                 $(this).css("color", "blue");
                 $(this).css("font-weight", "bolder");
                 $(this).css("font-size", "14px");
             });
             $(".btnDrMt").mouseout(function () {
                 $(this).css("color", "Fuchsia");
                 $(this).css("font-weight", "normal");
                 $(this).css("font-size", "13px");
             });
             //
             $(".btnDrSn").mouseover(function () {
                 $(this).css("color", "red");
                 $(this).css("font-weight", "bolder");
                 $(this).css("font-size", "14px");
             });
             $(".btnDrSn").mouseout(function () {
                 $(this).css("color", "blue");
                 $(this).css("font-weight", "normal");
                 $(this).css("font-size", "13px");
             });
             //
             $(".btnDrMsd").mouseover(function () {
                 $(this).css("color", "Fuchsia");
                 $(this).css("font-weight", "bolder");
                 $(this).css("font-size", "14px");
             });
             $(".btnDrMsd").mouseout(function () {
                 $(this).css("color", "darkgreen");
                 $(this).css("font-weight", "normal");
                 $(this).css("font-size", "13px");
             });
             //
         });
    </script>


    <script type = "text/javascript">
        var popUpObj;
        function showModalPopUp(sfcode, sf_name, fmonth, fyear, Mode) {
            popUpObj = window.open("Rpt_Sample_Input_Request_View_Zoom.aspx?sf_code=" + sfcode + "&sf_name=" + sf_name + "&FMonth=" + fmonth + "&FYear=" + fyear + "&Mode=" + Mode,
            "_blank",
        "ModalPopUp_Level1," +
         "0," +
        "toolbar=no," +
        "scrollbars=1," +
        "location=no," +
        "statusbar=no," +
        "menubar=no," +
        "status=no," +
        "addressbar=no," +
        "resizable=yes," +
        "width=650," +
        "height=450," +
        "left = 0," +
        "top=0"
        );
            popUpObj.focus();

            $(popUpObj.document.body).ready(function () {
                var ImgSrc = "https://s3.postimg.org/h5u7rfuvn/08_spinner.gif"
                $(popUpObj1.document.body).append('<div><p style="color:blue;margin-top:10%;margin-left:40%;">Loading Please Wait....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:310px; height: 300px;position: fixed;top: 20%;left: 30%;"  alt="" /></div>');
            });

            //LoadModalDiv();
        }
    </script>

    <script language="javascript" type="text/javascript">
        function callServerButtonEvent(a) {
            document.getElementById('<%=lblModeExc.ClientID%>').value = a;
           
            document.getElementById("btnExcelGrid").click();
        }   
    </script>
    <script language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
    </script>
    <style type="text/css">
        .rptCellBorder
        {
            border: 1px solid;
            border-color: #999999;
        }
        
        .remove
        {
            text-decoration: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <table>
        <tr>
            <td>
                <asp:TextBox ID="lblModeExc" runat="server" ForeColor="White" Width="0.01px" Height="0.01px"
                    BackColor="White"></asp:TextBox>
                <asp:Button ID="btnExcelGrid" runat="server" Font-Names="Verdana" Font-Size="10px"
                    BorderColor="Black" BorderStyle="Solid" Width="0.01px" Height="0.01px" OnClick="btnExcelGrid_Click" />
            </td>
        </tr>
    </table>
    <asp:Panel ID="pnlbutton" runat="server">
        <table width="100%">
            <tr>
                <td width="20%">
                </td>
                <td width="80%" align="center">
                    <asp:Label ID="lblHead" Text="Listed Doctor - Product Business View" SkinID="lblMand"
                        Font-Bold="True" Font-Underline="True" runat="server" ForeColor="#CC33FF"></asp:Label>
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
                                    OnClick="btnExcel_Click" />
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
        <center>
                <br />
                <br />
            </center>
        <center>
                <asp:Panel ID="pnlContents" runat="server" Width="100%">
                    <div>
                        <div align="center">
                        </div>
                        <div>
                            <table width="100%" align="center">
                                <tr>
                                    <td width="10%"></td>
                                    <td align="left">
                                        <asp:Label ID="lblIdRegionName" Text="Filed Force Name :" runat="server" SkinID="lblMand"></asp:Label>
                                        <asp:Label ID="lblRegionName" runat="server" SkinID="lblMand" Font-Bold="true"></asp:Label>
                                    </td>
                                    <td align="left">
                                        <asp:Label ID="lblIDMonth" Text="Month :" runat="server" SkinID="lblMand"></asp:Label>
                                        <asp:Label ID="lblMonth" runat="server" SkinID="lblMand"></asp:Label>
                                    </td>
                                    <td align="left">
                                        <asp:Label ID="lblIDYear" Text="Year :" runat="server" SkinID="lblMand" BackColor="White"></asp:Label>
                                        <asp:Label ID="lblYear" runat="server" SkinID="lblMand" BackColor="White"></asp:Label>
                                    </td>
                                </tr>
                            </table>
                        </div>
                        <br />
                        <table width="80%" align="center">
                            <tbody>
                                <tr>
                                    <td align="center">
                                       
                                        <asp:GridView ID="GrdFixation" runat="server" AlternatingRowStyle-CssClass="alt"
                                        AutoGenerateColumns="true" CssClass="mGrids" EmptyDataText="No Records Found"
                                        GridLines="Both" HorizontalAlign="Center" BorderWidth="1" OnRowCreated="GrdFixation_RowCreated"
                                         ShowHeader="False" Width="100%" Font-Names="calibri" OnRowDataBound="GrdFixation_RowDataBound" 
                                        Font-Size="Small" >
                                        <HeaderStyle Font-Bold="False" />
                                        <PagerStyle CssClass="pgr" />
                                        <SelectedRowStyle BackColor="BurlyWood" />
                                        <AlternatingRowStyle CssClass="alt" />
                                        <RowStyle HorizontalAlign="left" VerticalAlign="Middle" Font-Size="Small" Font-Names="calibri" />
                                        <Columns>
                                        </Columns>
                                        <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" BorderStyle="Solid"
                                            BorderWidth="2" Font-Bold="True" ForeColor="Black" Height="5px" HorizontalAlign="Center"
                                            VerticalAlign="Middle" />
                                    </asp:GridView>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </asp:Panel>
            </center>
    </div>
    </form>
</body>
</html>
