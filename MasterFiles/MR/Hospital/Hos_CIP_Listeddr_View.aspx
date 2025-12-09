<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Hos_CIP_Listeddr_View.aspx.cs" Inherits="MasterFiles_MR_Hospital_Hos_CIP_Listeddr_View" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>CIP-Listeddr View</title>
     <link type="text/css" rel="stylesheet" href="../../../css/style.css" />  
       <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />

      <style type="text/css">
        .modal
        {
            position: fixed;
            top: 0;
            left: 0;
            background-color: black;
            z-index: 99;
            opacity: 0.8;
            filter: alpha(opacity=80);
            -moz-opacity: 0.8;
            min-height: 100%;
            width: 100%;
        }
        .loading
        {
            font-family: Arial;
            font-size: 10pt;
            border: 5px solid #67CFF5;
            width: 200px;
            height: 100px;
            display: none;
            position: fixed;
            background-color: White;
            z-index: 999;
        }
            .marRight
        {
            margin-right:35px;
        }
           
    </style>
       <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript">
        function ShowProgress() {
            setTimeout(function () {
                var modal = $('<div />');
                modal.addClass("modal");
                $('body').append(modal);
                var loading = $(".loading");
                loading.show();
                var top = Math.max($(window).height() / 2 - loading[0].offsetHeight / 2, 0);
                var left = Math.max($(window).width() / 2 - loading[0].offsetWidth / 2, 0);
                loading.css({ top: top, left: left });
            }, 200);
        }
        $('form').live("submit", function () {
            ShowProgress();
        });
    </script>
       <script type="text/javascript">
           var popUpObj;
           function showModalPopUp(Hospital_Code,sf_code,Type,sf_name) {
              
      
               popUpObj = window.open("Hos_CIPlstdr_Zoom.aspx?Hospital_Code=" + Hospital_Code + "&sf_code=" + sf_code + "&Type=" + Type + "&sf_name=" + sf_name,
        "_blank",
       "ModalPopUp," +
       "toolbar=no," +
       "scrollbars=yes," +
       "location=no," +
       "statusbar=no," +
       "menubar=no," +
       "addressbar=no," +
       "resizable=yes," +
       "width=700," +
       "height=500," +
       "left = 0," +
       "top=0"
       );
               popUpObj.focus();
           }
             </script>
   <script type = "text/javascript">
        var popUpObj;
        function showModalPopUp_New(sf_code, sf_name) {
            popUpObj = window.open("Hos_CIP_Listeddr_zoom.aspx?sf_code=" + sf_code + "&sfname=" + sf_name,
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
</head>
<body>
    <form id="form1" runat="server">
    <div>
      <div id="Divid" runat="server"></div> 
           <center>
     <asp:Panel ID="pnlSf" runat="server">
        <table>
            <tr>
                <td>
                    <asp:Label ID="lblSF" runat="server" Text="Field Force Name " SkinID="lblMand"></asp:Label>
                </td>
                <td>&nbsp;
                <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA" 
            ToolTip="Enter Text Here"></asp:TextBox>
                    <asp:DropDownList ID="ddlFieldForce" runat="server" Width="300px" SkinID="ddlRequired" >
                    </asp:DropDownList>
                </td>
                <td>&nbsp;
                    <asp:Button ID="Button1" runat="server" Text="Go" OnClick="btnGo_Click" CssClass="BUTTON" />
                </td>
            </tr>
        </table>
   </asp:Panel>
               </center>
         <br/><br/>
         <div> <center>
            <asp:Label ID="HyperLink1" runat="server" Text=""></asp:Label>  </center> 
            
        </div> 
        <center>
                        <asp:Panel ID="Panel1" runat="server">
                            <table width="80%">
                                <caption>
                                    <asp:GridView ID="Grd_HoscipLstdr_View" runat="server" AlternatingRowStyle-CssClass="alt"
                                        AutoGenerateColumns="true" CssClass="mGrid" EmptyDataText="No Records Found" OnRowDataBound="Grd_HoscipLstdr_View_RowDataBound"
                                        GridLines="Both" HorizontalAlign="Center" BorderWidth="1" OnRowCreated="Grd_HoscipLstdr_View_RowCreated" 
                                         ShowHeader="False" Width="90%" Font-Names="calibri"  
                                        Font-Size="Small">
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
                                </caption>
                            </table>
                        </asp:Panel>
                    </center>
    </div>
    </form>
</body>
</html>
