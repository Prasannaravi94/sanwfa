<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptDashboardSFE.aspx.cs"
    Inherits="MasterFiles_rptDashboardSFE" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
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
    <script type="text/javascript">
        var oldgridcolor;
        function SetMouseOver(element) {
            oldgridcolor = element.style.backgroundColor;
            element.style.backgroundColor = '#ffeb95';
            element.style.cursor = 'pointer';

        }
        function SetMouseOut(element) {
            element.style.backgroundColor = oldgridcolor;
            element.style.textDecoration = 'none';

        }
    </script>
    <script type="text/javascript" language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
    </script>
    <style type="text/css">
        .mGrid
        {
            width: 100%;
            background-color: #fff;
            margin: 5px 0 10px 0;
            border: solid 1px #525252;
            border-collapse: collapse;
        }
        .mGrid td
        {
            padding: 2px;
            border: solid 1px #c1c1c1;
        }
        .mGrid th
        {
            padding: 4px 2px;
            color: #fff;
            background: #424242 url(grd_head.png) repeat-x top;
            border-left: solid 1px #525252;
            font-size: 0.9em;
        }
        .mGrid .alt
        {
            background: #fcfcfc url(grd_alt.png) repeat-x top;
        }
        .mGrid .pgr
        {
            background: #424242 url(grd_pgr.png) repeat-x top;
        }
        .mGrid .pgr table
        {
            margin: 5px 0;
        }
        .mGrid .pgr td
        {
            border-width: 0;
            padding: 0 6px;
            border-left: solid 1px #666;
            font-weight: bold;
            color: #fff;
            line-height: 12px;
        }
        .mGrid .pgr a
        {
            color: #666;
            text-decoration: none;
        }
        .mGrid .pgr a:hover
        {
            color: #000;
            text-decoration: none;
        }
                
        .box
        {
            background: #FFFFFF;
            border: 2px solid #5f9ea0;
            border-radius: 8px;
        }
        
        .tableHead
        {
            background: white;
            color: black;
            border-style: solid;
            border-width: 1px;
            border-color: #a2cd5a;
        }
        .break
        {
            height: 10px;
        }
        
        .tableHead1
        {
            background: #F0E8D0;
            color: black;
            border-style: solid;
            border-width: 1px;
            border-color: #a2cd5a;
            border-top-left-radius: 20px;
            border-top-right-radius: 20px;
            border-bottom-left-radius: 20px;
            border-bottom-right-radius: 20px;
        }
        .tableHead2
        {
            background: #B0F0F0;
            color: black;
            border-style: solid;
            border-width: 1px;
            border-color: #a2cd5a;
            border-top-left-radius: 20px;
            border-top-right-radius: 20px;
            border-bottom-left-radius: 20px;
            border-bottom-right-radius: 20px;
        }
       
        
        .txtbox
        {
            border-top-left-radius: 20px;
            border-top-right-radius: 20px;
            border-bottom-left-radius: 20px;
            border-bottom-right-radius: 20px;
        }
        
        .circle {
  height: 50px;
  width: 50px;
  background-color: #555;
  border-radius: 50%;
  
}


.parallelogram {
	width: 100px;
	height: 50px;
	transform: skew(20deg);
	background: #555;
}

.starsix {
	width: 0;
	height: 0;
	border-left: 50px solid transparent;
	border-right: 50px solid transparent;
	border-bottom: 100px solid red;
	position: relative;
}


.cone {
  width: 0;
  height: 0;
  border-left: solid transparent;
  border-right: solid transparent;
  border-top: solid Tomato;
  -moz-border-radius: 20%;
  -webkit-border-radius: 20%;
  border-radius: 50%;
}
    </style>
</head>
<body>
    <form id="form1" runat="server">

    <center>
        <table width="100%" id="tbl" runat="server" >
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
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px" />
                            </td>
                            <td>
                                <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                    OnClientClick="RefreshParent();" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
     
        <center>
            <asp:Panel ID="pnlContents" runat="server">
                <div align="center">
                    <asp:Label ID="lblHead" runat="server" Text="SFE - Dash Board (at a Glance) " Font-Underline="True"
                        ForeColor="#794044" Font-Bold="True" Font-Names="Verdana" Font-Size="11pt"></asp:Label>
                    <br />
                  
                    <asp:Label ID="LblForceName" runat="server" Font-Bold="True" Font-Names="Verdana"
                        Font-Size="9pt"></asp:Label>
                
                <br />
                <br />
          
                    <%--<asp:Label ID="lblstock" runat="server" Font-Bold="True" Font-Names="Verdana" ForeColor="Pink"
                        Font-Size="9pt"></asp:Label>--%>
                   
                    <asp:Panel ID="pnlconsol" runat="server" Visible="false">
                        <table width="90%" >
                      
                                        <tr>
                                            <td align="center" class="tableHead2">
                                                <asp:Label ID="Label6" runat="server" Font-Bold="True" Font-Names="Verdana" Font-Size="9pt" 
                                                    Font-Underline="True" ForeColor="#794044" Text="Coverage (Count of fieldforce - Range of %)"></asp:Label>
                                                <br />
                                                <br />
                                                <div id="addtex_Consol6" runat="server" align="left">
                                                </div>
                                                <br />
                                                <br />
                                            </td>
                                            <td width="40px"></td>
                                            <td align="center" class="tableHead1">
                                                <asp:Label ID="Label8" runat="server" Font-Bold="True" Font-Names="Verdana" Font-Size="9pt"
                                                    Font-Underline="True" ForeColor="#794044" Text="Call Average (Count of fieldforce - Rangewise)"></asp:Label>
                                                <br />
                                                <br />
                                                <div id="addtex_Consol7" runat="server" align="left">
                                                </div>
                                                <br />
                                                <br />
                                            </td>
                                        </tr>
                                        <caption>
                                            <tr>
                                                <td class="break">
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="center" class="tableHead1">
                                                    <asp:Label ID="Label7" runat="server" Font-Bold="True" Font-Names="Verdana" Font-Size="9pt"
                                                        Font-Underline="True" ForeColor="#794044" Text="Missed Call (Count of fieldforce - Range of %)"></asp:Label>
                                                    <br />
                                                    <br />
                                                    <div id="addtex_Consol8" runat="server" align="left">
                                                    </div>
                                                    <br />
                                                    <br />
                                                </td>
                                                <td width="40px"></td>
                                                <td align="center" class="tableHead2">
                                                    <asp:Label ID="Label9" runat="server" Font-Bold="True" Font-Names="Verdana" Font-Size="9pt"
                                                        Font-Underline="True" ForeColor="#794044" Text="No.of Days in Field (Count of fieldforce - Rangewise)"></asp:Label>
                                                    <br />
                                                    <br />
                                                    <div id="addtex_Consol9" runat="server" align="left">
                                                    </div>
                                                    <br />
                                                    <br />
                                                </td>
                                            </tr>

                                            <tr>
                                        <td class="break">
                                        </td>
                                    </tr>
                            <tr>
                                <td class="break">
                                </td>
                            </tr>
                            <tr>
                                <td align="center" class="tableHead1">
                                    <asp:Label ID="Label1" runat="server" Text="Drs Visit - Categorywise (Count of fieldforce - Range of %)" Font-Underline="True"
                                        ForeColor="#794044" Font-Bold="True" Font-Names="Verdana" Font-Size="9pt"></asp:Label>
                                    <br />
                                    <br />
                                    <div align="left" id="addtex_Consol1" runat="server">
                                    </div>
                                </td>
                                <td width="40px"></td>
                                <td align="center" class="tableHead2">
                                    <asp:Label ID="Label2" runat="server" Text="Drs Missed - Categorywise (Count of fieldforce - Range of %)" Font-Underline="True"
                                        ForeColor="#794044" Font-Bold="True" Font-Names="Verdana" Font-Size="9pt"></asp:Label>
                                    <br />
                                    <br />
                                    <div align="left" id="addtex_Consol2" runat="server">
                                    </div>
                                </td>
                            </tr>
                            <caption>
                                <tr>
                                    <td class="break">
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" class="tableHead2">
                                        <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Names="Verdana" Font-Size="9pt"
                                            Font-Underline="True" ForeColor="#794044" Text="Drs Visit - Frequencywise (Count of fieldforce - Range of %)"></asp:Label>
                                        <br />
                                        <br />
                                        <div id="addtex_Consol3" runat="server" align="left">
                                        </div>
                                    </td>
                                    <td width="40px"></td>
                                    <td align="center" class="tableHead1">
                                        <asp:Label ID="Label4" runat="server" Font-Bold="True" Font-Names="Verdana" Font-Size="9pt"
                                            Font-Underline="True" ForeColor="#794044" Text="Drs Missed - Frequencywise (Count of fieldforce - Range of %)"></asp:Label>
                                        <br />
                                        <br />
                                        <div id="addtex_Consol4" runat="server" align="left">
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="break">
                                    </td>
                                </tr>
                                <caption>
                                    
                                    <caption>
                                       
                                    <tr>
                                        <td align="center" class="tableHead1">
                                            <asp:Label ID="Label5" runat="server" Font-Bold="True" Font-Names="Verdana" Font-Size="9pt"
                                                Font-Underline="True" ForeColor="#794044" Text="Drs Visit - Classwise (Count of fieldforce - Range of %)"></asp:Label>
                                            <br />
                                            <br />
                                            <div id="addtex_Consol5" runat="server" align="left">
                                            </div>
                                        </td>
                                        <td width="40px"></td>
                                       <%-- <td align="left" class="tableHead2">--%>
                                            <%-- <asp:Label ID="Label6" runat="server" Text="Coverage" Font-Underline="True"
                                        ForeColor="#794044" Font-Bold="True" Font-Names="Verdana" Font-Size="9pt"></asp:Label>
                                        <br />
                                        <br />
                                    <div align="center" id="addtex_Consol6" runat="server">
                                    </div>--%>
                              <%--          </td>--%>
                                    </tr>
                                        </caption>
                                    </caption>
                                </caption>
                            </caption>
                        </table>
                    </asp:Panel>
                    <div align="center" id="addtextbox" runat="server">
                    </div>
                    <asp:TextBox ID="Tomatocolor" runat="server" Width="30px" BackColor="Tomato" Enabled="false"></asp:TextBox>
                    <asp:LinkButton ID="Tomato" runat="server" onclick="Tomato_Click"></asp:LinkButton>
                    &nbsp;&nbsp;&nbsp;
                    <asp:TextBox ID="Yellowcolor" runat="server" Width="30px" BackColor="Yellow" Enabled="false"></asp:TextBox>
                    <asp:LinkButton ID="Yellow" runat="server" onclick="Yellow_Click"></asp:LinkButton>
                    &nbsp;&nbsp;&nbsp;
                    <asp:TextBox ID="LightGreencolor" runat="server" Width="30px" BackColor="LightGreen"
                        Enabled="false"></asp:TextBox>
                   <asp:LinkButton ID="LightGreen" runat="server" onclick="LightGreen_Click"></asp:LinkButton>
                    &nbsp;&nbsp;&nbsp;
                    <asp:TextBox ID="LightPinkcolor" runat="server" Width="30px" BackColor="LightPink"
                        Enabled="false"></asp:TextBox>
                     <asp:LinkButton ID="LightPink" runat="server" onclick="LightPink_Click"></asp:LinkButton>
                    &nbsp;&nbsp;&nbsp;
                    <asp:TextBox ID="Aquacolor" runat="server" Width="30px" BackColor="Aqua" Enabled="false"></asp:TextBox>
                    <asp:LinkButton ID="Aqua" runat="server" onclick="Aqua_Click"></asp:LinkButton>
                    &nbsp;&nbsp;&nbsp;
                    <asp:TextBox ID="SkyBluecolor" runat="server" Width="30px" BackColor="SkyBlue" Enabled="false"></asp:TextBox>
                   <asp:LinkButton ID="SkyBlue" runat="server" onclick="SkyBlue_Click"></asp:LinkButton>
                </div>
                <br />
                <center>
                    <asp:Panel ID="Panel1" runat="server">
                        <table width="95%">
                            <caption>
                                <asp:GridView ID="grdAppdashboard" runat="server" Width="80%" Font-Size="11px" Font-Names="Calibri"
                                    OnRowDataBound="grdAppdashboard_Rowdatabound" HorizontalAlign="Center" OnRowCreated="grdAppdashboard_RowCreated"
                                    ShowHeader="false" AutoGenerateColumns="false" GridLines="None" CssClass="mGrid"
                                    AlternatingRowStyle-CssClass="alt" AllowSorting="True">
                                    <HeaderStyle Font-Bold="False" />
                                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Fieldforce Name" ItemStyle-HorizontalAlign="Left"
                                            HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblsf_name" runat="server" Text='<%#Eval("sf_name")%>'></asp:Label>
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
                                                <asp:Label ID="lblhq" runat="server" Text='<%#Eval("sf_hq")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Date of Joining" ItemStyle-HorizontalAlign="Left"
                                            HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblsf_joining_date" runat="server" Text='<%#Eval("sf_joining_date")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField Visible="false" ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblvalue" runat="server" Text='<%#Eval("coverage")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                         <asp:TemplateField HeaderText="No.of Dr"  ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lbltotdrlist" runat="server" Text='<%#Eval("totdrlist")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        
                                        <asp:TemplateField HeaderText="Drs Met"  ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblDr_mett" runat="server" Text='<%#Eval("Dr_mett")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                           <asp:TemplateField HeaderText="Drs Seen"  ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblDr_seenn" runat="server" Text='<%#Eval("Dr_seenn")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                         <asp:TemplateField HeaderText="No.of FW"  ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblNo_FW" runat="server" Text='<%#Eval("No_FW")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="0 - 10" ItemStyle-HorizontalAlign="center" HeaderStyle-Wrap="false"
                                            ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lbl1" runat="server"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="11 - 20" ItemStyle-HorizontalAlign="center" HeaderStyle-Wrap="false"
                                            ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lbl2" runat="server"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="21 - 30" ItemStyle-HorizontalAlign="center" HeaderStyle-Wrap="false"
                                            ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lbl3" runat="server"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="31 - 40" ItemStyle-HorizontalAlign="center" HeaderStyle-Wrap="false"
                                            ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lbl4" runat="server"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="41 - 50" ItemStyle-HorizontalAlign="center" HeaderStyle-Wrap="false"
                                            ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lbl5" runat="server"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="51 - 60" ItemStyle-HorizontalAlign="center" HeaderStyle-Wrap="false"
                                            ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lbl6" runat="server"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="61 - 70" ItemStyle-HorizontalAlign="center" HeaderStyle-Wrap="false"
                                            ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lbl7" runat="server"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="71 - 80" ItemStyle-HorizontalAlign="center" HeaderStyle-Wrap="false"
                                            ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lbl8" runat="server"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="81 - 90" ItemStyle-HorizontalAlign="center" HeaderStyle-Wrap="false"
                                            ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lbl9" runat="server"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="91 - 95" ItemStyle-HorizontalAlign="center" HeaderStyle-Wrap="false"
                                            ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lbl10" runat="server"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="96 - 100" ItemStyle-HorizontalAlign="center" HeaderStyle-Wrap="false"
                                            ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lbl11" runat="server"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Color" Visible="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblBackColor" runat="server" Font-Size="10px" Font-Names="sans-serif"
                                                    ForeColor="#483d8b" Text='<%# Bind("Desig_Color") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="sf_code" ItemStyle-HorizontalAlign="Left" HeaderStyle-Wrap="false"
                                            Visible="false" ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblsf_code" runat="server" Text='<%#Eval("sf_Code")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>
                            </caption>
                        </table>
                    </asp:Panel>
                </center>
            </asp:Panel>
        </center>
    </center>
    </div>
    </form>
</body>
</html>
