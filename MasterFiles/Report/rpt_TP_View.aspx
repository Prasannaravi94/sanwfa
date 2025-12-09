<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rpt_TP_View.aspx.cs" Inherits="MasterFiles_Report_rpt_TP_View" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <link type="text/css" rel="Stylesheet" href="../../css/Report.css" />
    <script language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
    </script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>

     <script type="text/javascript" language="javascript">
         $(function () {
             $('#btnExcel').click(function () {
                 var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                 location.href = url
                 return false
             })
         })
    </script>
     <script language="javascript" type="text/javascript">
         function popUp(Terr, Sf_Code, Date, Div_Code,mon,yr,type) {
             strOpen = "TerritoryWiseDrList.aspx?Terr=" + Terr + "&Sf_Code=" + Sf_Code + "&Date=" + Date + "&Div_Code=" + Div_Code + "&mon=" + mon + "&yr=" + yr + "&type="+type
             window.open(strOpen, 'popWindow', 'toolbar=0,scrollbars=1,location=0,statusbar=1,menubar=0,resizable=1,width=400,height=600,left = 0,top = 0');
         }
    </script>
</head>
<body>
    <form id="form1" runat="server">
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
                                    OnClick="btnPrint_Click" />
                            </td>
                            <td>
                                <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                     />
                            </td>
                            <td>
                                <asp:Button ID="btnPDF" runat="server" Text="PDF" Visible="false" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                    OnClick="btnPDF_Click" />
                            </td>
                            <td>
                                <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                    BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                    OnClientClick="RefreshParent()" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
    </asp:Panel>
    <asp:Panel ID="pnlContents" runat="server" Width="100%">
        <center>
            <div align="center">
                <asp:Label ID="lblHead" runat="server" Text="TP View"
                    Font-Underline="True" Style="font-family: Verdana; font-size: 9pt" Font-Bold="True"></asp:Label>
                <asp:Label ID="lblHq" runat="server" Font-Underline="True" Font-Size="9pt" Font-Bold="True"></asp:Label></div>
            <br />
            <br />
            <div id="tblStatus" style="padding-left: 50px" runat="server" width="90%" class="common"
                align="left">
                <table>
                    <tr>
                        <td width="10%">
    <asp:Label ID="lblFieldForce" runat="server" Font-Size="10pt" Text="FieldForce Name" ForeColor="Maroon" 
                                CssClass="TPFontSize"></asp:Label>
                        </td>
                         <td width="30%">
                            <asp:Label ID="lblFieldForceValue" Font-Size="10pt" runat="server" CssClass="TPFontSize" ForeColor="Maroon" ></asp:Label>
                            <asp:Label ID="lbltpfieldforcenames" Font-Size="10pt" runat="server" CssClass="TPFontSize" ForeColor="Maroon" ></asp:Label>
                        </td>
                        <td width="50px">
                            </td>
                         <td width="5%" align="left">
                            <asp:Label ID="lblValHQ" Text="HQ" Font-Size="10pt" runat="server" CssClass="TPFontSize" ForeColor="Maroon"></asp:Label>
                        </td>
                        <td width="10%">
                            <asp:Label ID="lblHQValue" runat="server" Font-Size="10pt" CssClass="TPFontSize" ForeColor="Maroon"></asp:Label>
                        </td>
                         <td width="50px">
                            </td>
                        <td width="5%" align="left">
                            <asp:Label ID="lblDesgn" Text="Designation" Font-Size="10pt"  runat="server" CssClass="TPFontSize" ForeColor="Maroon"></asp:Label>
                        </td>
                        <td width="10%">
                            
                            <asp:Label ID="lblDesgnValue" runat="server" Font-Size="10pt" CssClass="TPFontSize" ForeColor="Maroon" ></asp:Label>
                        </td>
                   </tr>
                    <tr>

                        <td></td>
                        </tr>
                    <tr>
                        <td width="10%">
 <asp:Label ID="lblstatus" runat="server" Font-Size="10pt" Text="Status" CssClass="TPFontSize" ForeColor="Maroon"></asp:Label>
                        </td>
                         <td width="10%">
 :<asp:Label ID="lblstatusdetail" runat="server" Font-Size="10pt" Text="" CssClass="TPFontSize" ></asp:Label>
                        </td>
                         <td width="50px">
                            </td>
                        <td width="15%" align="left">
                            <asp:Label ID="lblCompleted" runat="server" Font-Size="10pt" Text="Completed Date/Time"  ForeColor="Maroon"
                                CssClass="TPFontSize"></asp:Label>
                        </td>
                        <td width="15%">
                            <asp:Label ID="lblCompletedValue" runat="server" Font-Size="10pt" CssClass="TPFontSize"  ForeColor="Magenta"></asp:Label>
                        </td>
                         <td width="50px">
                            </td>
                        <td width="15%" align="left">
                            <asp:Label ID="lblConfirmed" runat="server" Font-Size="10pt" Text="Confirmed Date/Time"  ForeColor="Maroon"
                                CssClass="TPFontSize"></asp:Label>
                        </td>
                        <td width="15%">
                            <asp:Label ID="lblConfirmedValue" runat="server" Font-Size="10pt" Width="140px" CssClass="TPFontSize"  ForeColor="DarkGreen"></asp:Label>
                        </td>
                    </tr>
                    </table>
               
               <%-- <table align="center" width="100%">
                    <tr>
                        <td width="10%">
                            <asp:Label ID="lblFieldForce" runat="server" Font-Size="9pt" Text="FieldForce Name"
                                CssClass="TPFontSize"></asp:Label>
                        </td>
                        <td width="30%">
                            <asp:Label ID="lblFieldForceValue" Font-Size="9pt" runat="server" CssClass="TPFontSize"></asp:Label>
                            <asp:Label ID="lbltpfieldforcenames" Font-Size="9pt" runat="server" CssClass="TPFontSize"></asp:Label>
                        </td>
                        
                       
                        <td width="10%">
                            <asp:Label ID="lblValHQ" Text="HQ" Font-Size="9pt" runat="server" CssClass="TPFontSize"></asp:Label>
                        </td>
                        <td width="15%">
                            <asp:Label ID="lblHQValue" runat="server" Font-Size="9pt" CssClass="TPFontSize"></asp:Label>
                        </td>
                        
                        <td width="10%">
                        
                        </td>
                        <td width="10%">
                            <asp:Label ID="lblDesgn" Text="Designation" Font-Size="9pt"  runat="server" CssClass="TPFontSize"></asp:Label>
                        </td>
                        <td width="10%">
                            <asp:Label ID="lblDesgnValue" runat="server" Font-Size="9pt" CssClass="TPFontSize"></asp:Label>
                        </td>
                    </tr>
                </table>--%>
            </div>
            <%--<div style="padding-left: 50px" runat="server" width="90%" class="common" align="left">
                <table align="center" width="90%">
                    <tr>
                       
                        <td width="15%">
                            <asp:Label ID="lblCompleted" runat="server" Font-Size="9pt" Text="Completed Date/Time"
                                CssClass="TPFontSize"></asp:Label>
                        </td>
                        <td width="15%">
                            <asp:Label ID="lblCompletedValue" runat="server" Font-Size="9pt" CssClass="TPFontSize"></asp:Label>
                        </td>
                        <td width="10%">
                        </td>
                        
                        <td width="15%">
                            <asp:Label ID="lblConfirmed" runat="server" Font-Size="9pt" Text="Confirmed Date/Time"
                                CssClass="TPFontSize"></asp:Label>
                        </td>
                        <td width="15%">
                            <asp:Label ID="lblConfirmedValue" runat="server" Font-Size="9pt" Width="140px" CssClass="TPFontSize"></asp:Label>
                        </td>
                        <td width="10%">
                        </td>
                        <td width="15%">
                        </td>
                        <td width="15%">
                        </td>
                    </tr>
                </table>
            </div>--%>
            <br />
            <br />
  <div align="right" style="margin-right: 4%">
                <asp:Label ID="summ" runat="server" Text="Consolidated Summary" Font-Bold="true" ForeColor="Olive"
                    Font-Size="14px" Font-Underline="true"></asp:Label>
            </div>
            <div align="right">
                <asp:GridView ID="grdSummary" runat="server" Width="20%" AutoGenerateColumns="false"
                    EmptyDataText="No Data found for View" CssClass="mGrid">
                    <HeaderStyle Font-Bold="False" />
                    <SelectedRowStyle BackColor="BurlyWood" />
                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                    <HeaderStyle BorderWidth="1" />
                    <Columns>
                        <asp:TemplateField HeaderText="S.No">
                            <ItemTemplate>
                                <asp:Label ID="lbno" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Particular">
                            <ItemTemplate>
                                <asp:Label ID="lblparticular" runat="server" Text='<%#Eval("type_nam") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="No.of Days">
                            <ItemTemplate>
                                <asp:Label ID="lbldays" runat="server" Text='<%#Eval("days") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
            <br />

            <%--<table width="90%">
                <tr>
                    <td style="width: 45%;" align="left">
                        
                    </td>
                    <td style="width: 30%;" align="left">
                       
                    </td>
                    <td style="width: 35%;" align="left">
                    </td>
                </tr>
            </table>--%>
            <div align="center" width="100%">
                <asp:GridView ID="grdTP" runat="server" Width="100%" HorizontalAlign="Center" BorderWidth="1"
                    CellPadding="2" EmptyDataText="No Data found for View" AutoGenerateColumns="false"
                    OnRowDataBound="grdTP_RowDataBound" CssClass="mGrid">
                    <HeaderStyle Font-Bold="False" />
                    <SelectedRowStyle BackColor="BurlyWood" />
                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                    <HeaderStyle BorderWidth="1" />
                    <Columns>
                        <asp:TemplateField HeaderText="S.No" ItemStyle-Width="50" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblSNo" runat="server" Font-Size="9pt" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Date" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblTourPlan" runat="server" Font-Size="9pt" Text='<%#Eval("tour_date")%>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Work Type" ItemStyle-Width="100" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblWorkType" runat="server" Text='<%# Bind("Worktype_Name_B") %>'
                                    Font-Size="9pt"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                          <%-- <asp:TemplateField HeaderText="Type" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lbltype" runat="server" Font-Size="9pt" Text='<%# Bind("type") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                        
                        <asp:TemplateField HeaderText="Joint Work (WorkedWith)" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="9pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblWorkWithSFName" runat="server" Font-Size="9pt" Text='<%# Bind("Worked_With_SF_Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                                                <asp:TemplateField HeaderStyle-BorderWidth="1" HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="50">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lnkcount" runat="server" CausesValidation="False" Text='<%# Eval("Tour_Schedule1") %>'
                                         OnClientClick='<%# "return popUp(\"" + Eval("Tour_Schedule1") + "\",\"" + Eval("sf_code")  + "\",\"" + Eval("tour_date")  + "\",\"" + Eval("division_code")  + "\",\"" + Eval("mon")  + "\",\"" + Eval("yr")  + "\",\"" + Eval("type")  + "\");" %>' style="text-decoration:none;color:Black" >
                                        </asp:LinkButton>
                                    </ItemTemplate>
                                                    </asp:TemplateField>

                        <asp:TemplateField HeaderText="Work Type" ItemStyle-Width="100" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblWorkType2" runat="server" Text='<%# Bind("Worktype_Name_B1") %>'
                                    Font-Size="9pt"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>


                        <asp:TemplateField HeaderText="Territory Planned2" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblterr2" runat="server" Font-Size="9pt" Text='<%# Bind("Tour_Schedule2") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Work Type" ItemStyle-Width="100" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblWorkType3" runat="server" Text='<%# Bind("Worktype_Name_B2") %>'
                                    Font-Size="9pt"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Territory Planned3" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                            ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblterr3" runat="server" Font-Size="9pt" Text='<%# Bind("Tour_Schedule3") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                         <asp:TemplateField HeaderText="Type" ItemStyle-Width="200" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lbltype" runat="server" Font-Size="9pt" Text='<%# Bind("type") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Objective" ItemStyle-Width="300" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblObjective" runat="server" Font-Size="9pt" Text='<%#Eval("objective")%>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                           <asp:TemplateField HeaderText="Manager_JFW" ItemStyle-Width="100" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblManager_JFW" runat="server" Text='<%# Bind("Manager_JFW") %>' Font-Size="9pt"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                         <asp:TemplateField HeaderText="mon" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center" Visible="false">
                            <ItemTemplate>
                                <asp:Label ID="mon" runat="server" Font-Size="9pt" Text='<%#Eval("mon")%>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                         <asp:TemplateField HeaderText="yr" ItemStyle-Width="70" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center" Visible="false">
                            <ItemTemplate>
                                <asp:Label ID="yr" runat="server" Font-Size="9pt" Text='<%#Eval("yr")%>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                           <asp:TemplateField HeaderText="Doctor Name" ItemStyle-Width="300" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lbldr_name" runat="server" Font-Size="9pt"  Text='<%# string.Join("<br />", Eval("Dr_Name").ToString().Split(new []{","},StringSplitOptions.None)) %>'>
           ></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                         <asp:TemplateField HeaderText="Doctor Count" ItemStyle-Width="80" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lbldr_cnt" runat="server" Font-Size="9pt" Text='<%#Eval("dr_cnt")%>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                           <asp:TemplateField HeaderText="Chemist Name" ItemStyle-Width="100" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblMRChemName" runat="server" Text='<%# string.Join("<br />", Eval("Chem_Name").ToString().Split(new []{","},StringSplitOptions.None)) %>'>
                                    Font-Size="9pt"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        
                         <asp:TemplateField HeaderText="Chemist Count" ItemStyle-Width="80" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblchem_cnt" runat="server" Font-Size="9pt" Text='<%#Eval("chem_cnt")%>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Hospital  Name" ItemStyle-Width="300" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblhos_name" runat="server" Font-Size="9pt" Text='<%# string.Join("<br />", Eval("Hosptial_Name").ToString().Split(new []{","},StringSplitOptions.None)) %>'>></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                         <asp:TemplateField HeaderText="Hospital Count" ItemStyle-Width="80" HeaderStyle-BorderWidth="1"
                            HeaderStyle-Font-Size="8pt" ItemStyle-BorderWidth="1" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblhos_cnt" runat="server" Font-Size="9pt" Text='<%#Eval("Hospital_cnt")%>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                        Width="80%" VerticalAlign="Middle" />
                </asp:GridView>
                <asp:Table ID="tbl" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                    Width="80%" align="center">
                </asp:Table>
            </div>
        </center>
    </asp:Panel>
    </form>
</body>
</html>
