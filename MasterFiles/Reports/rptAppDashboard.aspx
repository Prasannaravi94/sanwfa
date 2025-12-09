<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptAppDashboard.aspx.cs"
    Inherits="MasterFiles_Reports_rptAppDashboard" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>APP Dashboard</title>
    <link type="text/css" rel="stylesheet" href="../../css/Report.css" />
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script language="javascript" type="text/javascript">
        function popdcrMap(SF_Code, DCR_date, div_code) {
            //            strOpen = "DCR_ShowMap.aspx?sf_Code=" + SF_Code + "&strDate=" + DCR_date + "&Map=0",
//            strOpen = "Location_Finder.aspx?sf_Code=" + SF_Code + "&strDate=" + DCR_date + "&Map=0",
            strOpen = "Location_Finder.aspx?sf_Name=" + "&SFCode=" + "/" + SF_Code + "/" + "&DivID=" + div_code + " &StrDate=" + "/" + DCR_date + "/&Mode=" + "/" + "D" + " ";
             window.open(strOpen, 'popWindow', 'toolbar=0,scrollbars=1,location=0,statusbar=1,menubar=0,resizable=1,width=800,height=600,left = 0,top = 0');
            return false;
        }
    </script>
    <%-- <script language="javascript" type="text/javascript">
      function popdcrDetail(SF_Code, fmon, fyr, sf_name) {
          strOpen = "Rpt_DCR_View.aspx?sf_code=" + SF_Code + "&cur_month=" + fmon + "&cur_year=" + fyr + "&Mode=View All DCR Date(s)" + "&sf_name=" + sf_name,
             window.open(strOpen, 'popWindow', 'toolbar=0,scrollbars=1,location=0,statusbar=1,menubar=0,resizable=1,width=800,height=600,left = 0,top = 0');
      }
    </script>--%>
    <script language="javascript" type="text/javascript">
        function popdcrDetail(SF_Code, DCR_date) {
            strOpen = "rptAppDashboard2.aspx?sf_code=" + SF_Code + "&strDate=" + DCR_date,
             window.open(strOpen, 'popWindow', 'toolbar=0,scrollbars=1,location=0,statusbar=1,menubar=0,resizable=1,width=800,height=600,left = 0,top = 0');
            return false;
        }
    </script>
    <script language="javascript" type="text/javascript">
        function popdcrPhoto(SF_Code, DCR_date) {
            strOpen = "AppDash_Photo.aspx?sf_Code=" + SF_Code + "&strDate=" + DCR_date,
             window.open(strOpen, 'popWindow', 'toolbar=0,scrollbars=1,location=0,statusbar=1,menubar=0,resizable=1,width=800,height=600,left = 0,top = 0');
            return false;
        }
    </script>
    <%--<script type="text/javascript">
     var popUpObj;
     function popdcrDetail(SF_Code, DCR_date) {
         popUpObj = window.open("rptAppDashboard2.aspx?sf_code=" + SF_Code + "&strDate=" + DCR_date,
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
         //LoadModalDiv();
         $(popUpObj.document.body).ready(function () {

             //  var ImgSrc = "../E-Report_DotNet/Images/loading/loading47.gif";

             //  var ImgSrc = "http://i.imgur.com/KUJoe.gif";

             var ImgSrc = "https://s10.postimg.org/4i4mt6p3t/loading_23_ook.gif"

             // var ImgSrc = "https://s9.postimg.org/lr9knv0of/loading_Square.gif";


             $(popUpObj.document.body).append('<div><p style="color:red; width:180px; margin:0 auto;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:400px; height: 300px;position: fixed;top: 10%;left: 15%;"  alt="" /></div>');

             // $(popUpObj.document.body).append('<div><p>Loading Please Wait ....</p></div><div class="preload"> <img src="http://i.imgur.com/KUJoe.gif" style=" width: 100px; height: 100px;position: fixed;top: 50%;left: 50%;"></div>');
         });
     }
   

     
   
    </script>--%>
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
            border-color: #999999;
        }
        
        .remove
        {
            text-decoration: none;
        }
    </style>

    <style>
.button {
    background-color: #4CAF50;
    border: none;
    color: white;
    padding: 5px 10px;
    text-align: center;
    text-decoration: none;
    display: inline-block;
    font-size: 11px;
    margin: 4px 2px;
    cursor: pointer;
     border-radius: 50%;
}

.button:hover
{
    background: Orange;
    border: solid 1px grey;
    font-family: Arial, sans-serif;
    font-size: 12px;
    font-weight: bold;
    color: Red;   
    height: 25px;

}
</style>
</head>
<body>
    <form id="form1" runat="server">
    <%--  <asp:ScriptManager ID="ToolkitScriptManager1" runat="server">
    </asp:ScriptManager>--%>
    <div>
        <asp:Panel ID="pnlbutton" runat="server">
            <table width="100%">
                <tr>
                    <td width="20%">
                    </td>
                    <%--   <td width="80%" align="center" >
                    <asp:Label ID="lblHead" Text="Field Activity Summary"  ForeColor="	#ff7256" Font-Bold="true"  Font-Underline="true"
                runat="server"></asp:Label>
                    </td>--%>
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
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px" />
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
                <center>
                    <table width="100%">
                        <tr align="center">
                            <td width="80%" align="center">
                                <asp:Label ID="lblHead" Text="APP - Dashboard" ForeColor="	#ff7256" Font-Bold="true"
                                    Font-Underline="true" Font-Size="15px" runat="server"></asp:Label>
                            </td>
                        </tr>
                    </table>
                </center>
                <table width="100%" align="center">
                    <tr>
                        <td width="2.5%">
                        </td>
                        <td align="left">
                            <asp:Label ID="lblIdRegionName" Text="Filed Force Name :" runat="server" SkinID="lblMand"></asp:Label>
                            <asp:Label ID="lblRegionName" runat="server" Font-Size="11px" ForeColor="#68228b"
                                Font-Bold="true"></asp:Label>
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

                    <tr>
                     <td width="2.5%">
                        </td>
                    <td>
                    <asp:DropDownList ID="ddlFieldForce" runat="server" Width="300px" Visible="false" AutoPostBack="true" 
                            SkinID="ddlRequired" 
                            onselectedindexchanged="ddlFieldForce_SelectedIndexChanged" >
                            
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired"></asp:DropDownList>
                    
                    </td>
                    </tr>
                </table>
            </div>
            <br />
            <table width="100%" align="center">
                <tbody>
                    <tr>
                        <td align="center">
                            <asp:Panel ID="Panel1" runat="server">
                                <table width="95%">
                                    <caption>
                                        <%--<asp:GridView ID="Grdprd" runat="server" AlternatingRowStyle-CssClass="alt"
                                            AutoGenerateColumns="true" CssClass="mGrids" EmptyDataText="No Records Found"
                                            GridLines="Both" HorizontalAlign="Center" BorderWidth="1" OnRowCreated="Grdprd_RowCreated"
                                            OnRowDataBound="Grdprd_RowDataBound" ShowHeader="False" Width="90%" Font-Names="calibri"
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
                                        </asp:GridView>--%>
                                        <%--    <asp:UpdatePanel ID="UpdatePanel1" runat="server">    
                                               <ContentTemplate>--%>
                                        <asp:GridView ID="grdApp" runat="server" Width="60%" Font-Size="11px" Font-Names="Calibri"
                                            OnRowCreated="grdApp_Rowcreated" OnRowDataBound="GrdApp_RowDataBound" HorizontalAlign="Center"
                                            EmptyDataText="No Records Found" AutoGenerateColumns="false" ShowHeader="false"
                                            GridLines="None" CssClass="mGrid" AlternatingRowStyle-CssClass="alt" AllowSorting="True">
                                            <HeaderStyle Font-Bold="False" />
                                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                            <Columns>
                                                <asp:TemplateField HeaderText="S.No">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                 <asp:TemplateField HeaderText="sf_code" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false" Visible="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblsf_code" runat="server" Text='<%#Eval("sf_code")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="DCR Date" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lbldcr_date" runat="server" Text='<%#Eval("DCR_date")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Fieldforce Name" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblforce" runat="server" Text='<%#Eval("sf_name")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Emp Code" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblemp_id" runat="server" Text='<%#Eval("sf_emp_id")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Desigantion" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lbldesig" runat="server" Text='<%#Eval("sf_Designation_Short_Name")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="HQ" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblhq" runat="server" Text='<%#Eval("sf_HQ")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Division" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblsubdiv" runat="server" Text='<%#Eval("sub_divisionname")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Date of Joining" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lbldatejoin" runat="server" Text='<%#Eval("sf_joining_date")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Day Plan time" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblday_plan_time" runat="server" Text='<%#Eval("Day_Plan_time")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="TP Area" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lbltp_area" runat="server" Text='<%#Eval("Tp_area")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Joining Area -Mobile <br>(Day Plan Location)" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lbljoinarea_loc" runat="server" Text='<%#Eval("Joining_Area_location")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Lat Long" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lbllat_long" runat="server" Text='<%#Eval("lat_long")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Working Type" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblwrk_type" runat="server" Text='<%#Eval("WorkType_Name")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Work With" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblwrk_with" runat="server" Text='<%#Eval("Worked_with_Name")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Working Clusters -Actual" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblterr_name" runat="server" Text='<%#Eval("territory_name")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="DA Type" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblterr_type" runat="server" Text='<%#Eval("terr_type")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="First Call" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblfirst_call" runat="server" Text='<%#Eval("first_call")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="First Call Lat-long" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblfirst_call_latlong" runat="server" Text='<%#Eval("first_lat_long")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="First Call Location" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblfirst_call_location" runat="server" Text='<%#Eval("first_call_Location")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Last Call" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lbllast_call" runat="server" Text='<%#Eval("last_call")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Last Call Lat-long" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lbllast_call_latlong" runat="server" Text='<%#Eval("last_lat_long")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Last Call Location" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lbllast_call_location" runat="server" Text='<%#Eval("last_call_Location")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="POB" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lbltp_POB" runat="server" Text='<%#Eval("POB")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Start Time" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblStart_time" runat="server" Text='<%#Eval("start_time")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Start Area-Location" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblStartarea_loc" runat="server" Text='<%#Eval("Start_area_location")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Start Area-Lat-Long" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblstartarea_latlong" runat="server" Text='<%#Eval("Start_Area_Lat_Long")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Leave Time" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblleave_time" runat="server" Text='<%#Eval("leave_time")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Leave Area-Location" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblleavearea_loc" runat="server" Text='<%#Eval("Leave_area_location")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Stop Lat-Long" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblleavearea_latlong" runat="server" Text='<%#Eval("Leave_Area_Lat_Long")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Submited Date" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblsub_date" runat="server" Text='<%#Eval("Submission_Date")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Manual KM" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblManual_KM" runat="server" Text='<%#Eval("Manual_KM")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Manual DA" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblManual_DA" runat="server" Text='<%#Eval("Manual_DA")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="No.Dr Calls" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lbldrcalls_mas" runat="server" Text='<%#Eval("No_Dr_Calls_mas")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="No.Chemist Calls" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblchemcalls_mas" runat="server" Text='<%#Eval("No_Chemist_Calls_mas")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="STP-KM" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblSTP_KM" runat="server" Text='<%#Eval("STP_KM")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="No.Dr Calls" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblDr_calls" runat="server" Text='<%#Eval("Dr_calls")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <%--   <asp:TemplateField HeaderText="No.Stockist Calls" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblStockist_calls" runat="server" Text='<%#Eval("Stockist_calls")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>--%>
                                                <asp:TemplateField HeaderText="No.Chemist Calls" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblChem_calls" runat="server" Text='<%#Eval("Chem_calls")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="No.Stockist Calls" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblstockist_calls" runat="server" Text='<%#Eval("stockist_calls")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="GPS KM" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <span data-sf="<%# Eval("SF_Code") %>" data-dt="<%#Eval("DCR_date") %>" class="distDisp">
                                                        </span>
                                                        <asp:Label ID="lblGPS_KM" runat="server" Text='<%#Eval("GPS_KM")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <%--   <asp:TemplateField HeaderText="Detail" ItemStyle-HorizontalAlign="Left"
                                                    HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:LinkButton ID="linkdetail" runat="server" CausesValidation="False" Text="Detail" Font-Bold ="true" 
                                                            OnClientClick='<%# "return popdcrDetail(\"" + Eval("SF_Code") + "\",\"" + Eval("month")  + "\",\"" + Eval("year")  + "\",\"" + Eval("sf_name")  + "\");" %>' >
                                                        </asp:LinkButton>
                                                    </ItemTemplate>
                                                </asp:TemplateField>--%>
                                                <asp:TemplateField HeaderText="Detail" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:LinkButton ID="linkdetail" runat="server" CausesValidation="False" Text="Detail"
                                                            Font-Bold="true" OnClientClick='<%# "return popdcrDetail(\"" + Eval("SF_Code") + "\",\"" + Eval("DCR_date")  + "\");" %>'>
                                                        </asp:LinkButton>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Map" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:LinkButton ID="linkmap" runat="server" CausesValidation="False" Text="Map" Font-Bold="true"
                                                            OnClientClick='<%# "return popdcrMap(\"" + Eval("SF_Code") + "\",\"" + Eval("DCR_date")  + "\");" %>'>
                                                        </asp:LinkButton>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Photo" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <asp:LinkButton ID="linkphoto" runat="server" CausesValidation="False" Text="Photo"
                                                            Font-Bold="true" OnClientClick='<%# "return popdcrPhoto(\"" + Eval("SF_Code") + "\",\"" + Eval("DCR_date")  + "\");" %>'>
                                                        </asp:LinkButton>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Color" Visible="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblBackColor" runat="server" Font-Size="10px" Font-Names="sans-serif"
                                                            ForeColor="#483d8b" Text='<%# Bind("Desig_Color") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                            <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                                BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                                VerticalAlign="Middle" />
                                        </asp:GridView>
                                        <%--  </ContentTemplate>
                        </asp:UpdatePanel>--%>
                                    </caption>
                                </table>
                            </asp:Panel>
                            <%-- <asp:Table ID="tbl"  runat="server" Style="border-collapse: collapse;  border: solid 1px Black;
                                 font-family: Calibri" Font-Size="8pt" GridLines="Both" Width="95%">
                            </asp:Table>--%>
                        </td>
                    </tr>
                    <tr>
                    <td align="left">
    <asp:Button ID="btnprev" runat="server" Text="Prev >>" onclick="btnprev_Click" Visible="false" CssClass="button" Enabled="false" />
                    <asp:Button ID="btnnext" runat="server" Text="Next >>" onclick="btnnext_Click" Visible="false" CssClass="button" />

                     <asp:DataList ID="dlAlpha" RepeatDirection="Horizontal" Font-Size="11" OnItemCommand="dlAlpha_ItemCommand"  border="1" cellpadding="1" cellspacing="1" style="border-collapse: collapse"
                                runat="server" Width="20%" HorizontalAlign="center" BackColor="LightBlue" >
                           
                                
                                <ItemTemplate>
                                    <%--    <asp:LinkButton ID="lnkbtnAlpha" runat="server" Font-Names="Calibri" Font-Size="15px"
                                        ForeColor="#8A2EE6" CommandArgument='<%#bind("sf_name") %>' Text='<%#bind("sf_name") %>'>
                                    </asp:LinkButton>--%>
                                    <asp:LinkButton ID="lnkLetter" runat="server" CommandName="Filter" Font-Underline="false" ForeColor="Purple" CommandArgument='<%# DataBinder.Eval(Container, "DataItem.Letter")%>'>
                                   <%# DataBinder.Eval(Container, "DataItem.Letter")%>
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:DataList>
                            </td>
                    </tr>
                </tbody>
            </table>
        </div>
    </asp:Panel>
    </form>
</body>
<script type="text/javascript" src="http://maps.googleapis.com/maps/api/js?key=AIzaSyARDAXf3Z3lN4n8kOBEL0Xx0c2P1U6vM2w&sensor=false&libraries=places"></script>
<script type="text/javascript">
    $(document).ready(function () {
        console.log("ready!");
        var directionsService = new google.maps.DirectionsService();

        /*$(".distDisp").each(function(){
        dis=findDistance(this);
        dis.CalDist(dis);
        });*/
        ikk = 0;
        function CalcDistbyCtrl() {
            $xc = $(".distDisp");
            if (ikk < $xc.length) {
                ikk++;
                dis = findDistance($xc[ikk - 1]);
                dis.CalDist(dis);
            }
        }
        CalcDistbyCtrl();
        function findDistance(x) {
            console.log($(x).closest('tr').attr('data-locs').replace(/&quot;/g, '"'));
            var DistCalc = {
                waypoints: JSON.parse($(x).closest('tr').attr('data-locs').replace(/&quot;/g, '"')),
                ctrl: x,
                iloop: 1,
                TotDist: 0,
                CalDist: function (tx) {
                    if (this.waypoints.length > 1) {
                        source = new google.maps.LatLng(this.waypoints[this.iloop - 1].lat, this.waypoints[this.iloop - 1].lng);
                        destination = new google.maps.LatLng(this.waypoints[this.iloop].lat, this.waypoints[this.iloop].lng);
                        //*********DISTANCE AND DURATION**********************//
                        var service = new google.maps.DistanceMatrixService();
                        service.getDistanceMatrix({
                            origins: [source],
                            destinations: [destination],
                            travelMode: google.maps.TravelMode.DRIVING,
                            unitSystem: google.maps.UnitSystem.METRIC,
                            avoidHighways: false,
                            avoidTolls: false
                        }, function (response, status) {
                            if (status == google.maps.DistanceMatrixStatus.OK && response.rows[0].elements[0].status != "ZERO_RESULTS") {
                                var distance = response.rows[0].elements[0].distance.text;
                                if (distance.indexOf(' km') > -1) tx.TotDist += parseFloat(distance.replace(' km', '')) * 1000
                                if (distance.indexOf(' m') > -1) tx.TotDist += parseFloat(distance.replace(' m', ''));
                                console.log(tx.TotDist + '=' + distance);
                                tx.iloop++
                                if (tx.iloop < tx.waypoints.length) {
                                    setTimeout(function () { tx.CalDist(tx); }, 500);
                                }
                                else {
                                    tx.ctrl.innerHTML += (tx.TotDist / 1000) + " Km";
                                    setTimeout(function () { CalcDistbyCtrl(); }, 300);
                                }
                            } else {
                                //tx.ctrl.innerHTML += "!";
                                console.log("Unable to find the distance via road. : " + status);
                                if (tx.iloop < tx.waypoints.length)
                                    setTimeout(function () { tx.CalDist(tx); }, 1000);
                                else {
                                    tx.ctrl.innerHTML += (tx.TotDist / 1000) + " Km!";
                                    setTimeout(function () { CalcDistbyCtrl(); }, 1000);
                                }
                            }
                        });
                    } else {
                        tx.ctrl.innerHTML += "-";
                        setTimeout(function () { CalcDistbyCtrl(); }, 300);
                    }
                }
            }
            return DistCalc;
        }
    });
</script>
</html>
