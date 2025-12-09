<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptAppDashboard2.aspx.cs"
    Inherits="MasterFiles_Reports_rptAppDashboard2" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link type="text/css" rel="stylesheet" href="../../css/Report.css" />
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
</head>
<body>
    <form id="form1" runat="server">
    <asp:Panel ID="pnlbutton" runat="server">
        <table width="100%">
            <tr>
                <td width="20%">
                </td>
                <td>
                </td>
                <td width="80%" align="center">
                    <asp:Label ID="lblProd" runat="server" Text="Day Wise Call Report" Font-Underline="true" Font-Bold="true" ForeColor="#794044"
                        Font-Size="14px"></asp:Label>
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
    <br />
    <br />
    </center>
    <center>
        <asp:Panel ID="pnlContents" runat="server" Width="100%">
            <table width="100%" align="center">
                <tbody>
                    <tr>
                        <%--<td ></td>--%>
                        <td align="center">
                            <%--    <asp:Label ID="lblfieldname" runat="server" Font-Size="14px" Text="Fieldforce Name:" ></asp:Label>
               <asp:Label ID="lblname" runat="server" SkinID="lblMand"></asp:Label>--%>
                        </td>
                    </tr>
                    <tr>
                        <td align="center">
                            <asp:GridView ID="grdApp" runat="server" Width="60%" HorizontalAlign="Center"
                                EmptyDataText="No Records Found" AutoGenerateColumns="false" GridLines="None" 
                                CssClass="mGrid" AlternatingRowStyle-CssClass="alt" AllowSorting="True" >
                                <HeaderStyle Font-Bold="False" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                    <asp:TemplateField HeaderText="Date" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                        ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lbldcr_date" runat="server" Text='<%#Eval("DCR_date")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                            <asp:TemplateField HeaderText="Submitted Date" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                        ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblsubmit_date" runat="server" Text='<%#Eval("Submission_Date")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Fieldforce Name" ItemStyle-HorizontalAlign="Left"
                                        HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblforce" runat="server" Text='<%#Eval("sf_name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="HQ" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                        ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblhq" runat="server" Text='<%#Eval("sf_HQ")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Address" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                        ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lbladdress" runat="server" Text='<%#Eval("address")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Start Area-Lat-Long" ItemStyle-HorizontalAlign="Left"
                                        HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblStart_Area_Lat_Long" class="FLC" runat="server" Text='<%#Eval("Start_Area_Lat_Long")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Start Area-Location" ItemStyle-HorizontalAlign="Left"
                                        HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblStart_Area_location" class="FLC1" runat="server" Text='<%#Eval("Start_area_location")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Stop Area Lat-Long" ItemStyle-HorizontalAlign="Left"
                                        HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLeave_Area_Lat_Long" runat="server" Text='<%#Eval("Leave_Area_Lat_Long")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                
                                    <asp:TemplateField HeaderText="Stop Area Location" ItemStyle-HorizontalAlign="Left"
                                        HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLeave_Area_location" runat="server" Text='<%#Eval("Leave_area_location")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                      <asp:TemplateField HeaderText="Day Remark" ItemStyle-HorizontalAlign="Left"
                                        HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRemarks" runat="server" Text='<%#Eval("Remarks")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                            </asp:GridView>
                            <br />
                            <br />
                            <asp:GridView ID="grdDr" runat="server" Width="60%" HorizontalAlign="Center" EmptyDataText="No Records Found"
                                AutoGenerateColumns="false" GridLines="None" CssClass="mGrid" AlternatingRowStyle-CssClass="alt" ShowFooter="true"
                                AllowSorting="True"  OnRowDataBound="grdDr_OnRowDataBound">
                                <HeaderStyle Font-Bold="False" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Time" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lbltime" runat="server" Text='<%#Eval("Time")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Type" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lbltype" runat="server" Text='<%#Eval("Type")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Name" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblName" runat="server" Text='<%#Eval("Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Area" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblArea" runat="server" Text='<%#Eval("Area")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Mobile" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblMobile" runat="server" Text='<%#Eval("Mobile")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Worked With" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblwrkwith" runat="server" Text='<%#Eval("Worked_with_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Address" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lbladdress" runat="server" Text='<%#Eval("address")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Working Address" ItemStyle-HorizontalAlign="Left"
                                        ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblwrkaddress" runat="server" Text='<%#Eval("Working_Address")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Lat Long" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lbllatlong" class="LatLng" runat="server" Text='<%# Bind("latlong") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="KM" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblKM"  class="Dista"  runat="server" Text='<%#Eval("KM")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Cummalative" ItemStyle-HorizontalAlign="Left" ItemStyle-Wrap="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCummalative" class="CumKm" runat="server" Text='<%# Bind("Cummalative") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>
                </tbody>
            </table>

            <div align="right" style="width:700px">
            <asp:Label ID="lblfinal" runat="server" Font-Bold="true" Font-Size="12" ForeColor="Red" Text="Final KM :" ></asp:Label>
            <asp:Label ID="lblfinalvalue" runat="server" CssClass="CumKm" Font-Bold="true" Font-Size="12" ForeColor="Red"></asp:Label>
            </div>

        </asp:Panel>
        <%-- <table width="100%" align="center">
                <tbody>
                    <tr>
                        <td align="center">
                            <asp:Table ID="tbl"  runat="server" Style="border-collapse: collapse;  border: solid 1px Black;
                                 font-family: Calibri" Font-Size="8pt" GridLines="Both" Width="70%" >
                            </asp:Table>
                        </td>
                    </tr>
                </tbody>
            </table>  --%>
    </center>
    </div>
    </form>
</body>

<script type="text/javascript" src="http://maps.googleapis.com/maps/api/js?key=AIzaSyARDAXf3Z3lN4n8kOBEL0Xx0c2P1U6vM2w&sensor=false&libraries=places"></script>
<script type="text/javascript">
    $(document).ready(function () {
        console.log("ready!");
        var directionsService = new google.maps.DirectionsService();
        ikk = 0;
        $fx = $(".FLC");
        $pvLatLng = $($fx[0]).text().replace('/', ','); console.log($pvLatLng);
        $x = $(".LatLng");
        $dy = $(".Dista");
        $tKm = $(".CumKm");
        TotDist = 0
        console.log($x.length);
        function CalcDistbyCtrl() {
            if (ikk < $x.length) {
                if ($pvLatLng, $($x[ikk]).text() != "") {
                    findDistance($pvLatLng, $($x[ikk]).text(), $($dy[ikk]), $($tKm[ikk]));
                    $pvLatLng = $($x[ikk]).text();
                }
                ikk++;
            }
        }
        CalcDistbyCtrl();
        function findDistance(frmL, ToL, $y, $tKms) {
            frmloc = frmL.split(',');
            toloc = ToL.split(',');
            source = new google.maps.LatLng(frmloc[0], frmloc[1]);
            destination = new google.maps.LatLng(toloc[0], toloc[1]);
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

                    console.log(frmloc[0] + ',' + frmloc[1] + ' - ' + toloc[0] + ',' + toloc[1] + '-' + distance);
                    $($y).html(distance);
                    if (distance.indexOf(' km') > -1) TotDist += parseFloat(distance.replace(' km', '')) * 1000
                    if (distance.indexOf(' m') > -1) TotDist += parseFloat(distance.replace(' m', ''));
                    if (TotDist > 1000)
                        $($tKms).html((TotDist / 1000) + " km");
                    else
                        $($tKms).html(TotDist + " m");
                    setTimeout(function () { CalcDistbyCtrl(); }, 300);

                }
                else {
                    $($y).html("-");
                    setTimeout(function () { CalcDistbyCtrl(); }, 1000);
                }
            });
        }
    });
</script>
</html>