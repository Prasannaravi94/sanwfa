<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DCR_Entry_Mode.aspx.cs"
    Inherits="MasterFiles_Subdiv_Salesforcewise" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" tagPrefix="ajax" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DCR - Status (count - Modewise)</title>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
   

    
</head>
<body>
 <script type="text/javascript">
     function PrintGridData() {
         var prtGrid = document.getElementById('<%=grdSalesForce.ClientID %>');
         prtGrid.border = 1;
         var prtwin = window.open('', 'PrintGridViewData', 'left=0,top=0,width=800,height=500,tollbar=0,scrollbars=1,status=0,resizable=yes');
         prtwin.document.write(prtGrid.outerHTML);
         prtwin.document.close();
         prtwin.focus();
         prtwin.print();
         prtwin.close();
     }

    </script>
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
<script type="text/javascript">
        $(document).ready(function () {
            // $('input:text:first').focus();
            $('input:text').bind("keydown", function (e) {
                var n = $("input:text").length;
                if (e.which == 13) { //Enter key
                    e.preventDefault(); //to skip default behavior of the enter key
                    var curIndex = $('input:text').index(this);

                    if ($('input:text')[curIndex].value == '') {
                        $('input:text')[curIndex].focus();
                    }
                    else {
                        var nextIndex = $('input:text').index(this) + 1;

                        if (nextIndex < n) {
                            e.preventDefault();
                            $('input:text')[nextIndex].focus();
                        }
                        else {
                            $('input:text')[nextIndex - 1].blur();
                            $('#btnSubmit').focus();
                        }
                    }
                }
            });
            $("input:text").on("keypress", function (e) {
                if (e.which === 32 && !this.value.length)
                    e.preventDefault();
            });
            $('#btnSF').click(function () {
                var Prod = $('#<%=ddlSubdiv.ClientID%> :selected').text();
                if (Prod == "---Select---") { alert("Select Salesforce Name."); $('#ddlSubdiv').focus(); return false; }
            });
        });
    </script>
    <form id="form1" runat="server">
    <div>
    <div id="Divid" runat="server"></div>
        <br />
        <center>
            <table>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblSubdiv" runat="server" SkinID="lblMand" Text="FieldForce Name"></asp:Label>
                    </td>
                     <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlSubdiv" SkinID="ddlRequired" runat="server">
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlSF" runat="server" SkinID="ddlRequired" Visible="false">
                        </asp:DropDownList>
                    </td>
                     <td align="left" class="stylespc">
                        <asp:Label ID="lblMonth" runat="server" SkinID="lblMand" Text="Month"></asp:Label>
                    </td>
                    <td align="left" class="stylespc"><asp:dropdownlist ID="monthId" runat="server"></asp:dropdownlist></td>
                      <td align="left" class="stylespc">
                        <asp:Label ID="lblYr" runat="server" SkinID="lblMand" Text="Year"></asp:Label>
                    </td> 
                    <td align="left" class="stylespc"><asp:DropDownList ID="yearID" runat="server"></asp:DropDownList></td>
                    <td>&nbsp;&nbsp;&nbsp;</td>
                   <td><asp:Button ID="btnSF" runat="server" Width="30px" Height="25px" Text="Go" CssClass="BUTTON"
                OnClick="btnSF_Click" /></td>
                </tr>
            </table>
        </center>
        <br />
        <table align="right" style="margin-right: 5%">
            <tr>
                <td align="right">
                    <asp:Panel ID="pnlprint" runat="server" Visible="false">
                        <input type="button" id="btnPrint" value="Print" style="width: 60px; height: 25px"
                            onclick="PrintGridData()" />
                    </asp:Panel>
                </td>
            </tr>
        </table>
      
            <table width="100%" align="center">
                <tbody>
                    <tr>
                        <td align="center">
                            <asp:GridView ID="grdSalesForce" runat="server" Width="65%" HorizontalAlign="Center"
                                AutoGenerateColumns="false" Font-Size="10" EmptyDataText="No Records Found" GridLines="None"
                                CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt">
                                <HeaderStyle Font-Bold="False" />
                                <PagerStyle CssClass="pgr"></PagerStyle>
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Text='<%# (grdSalesForce.PageIndex * grdSalesForce.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Fieldforce Name">
                                        <ItemStyle BorderStyle="Solid"  BorderWidth="1px" BorderColor="Black" HorizontalAlign="Left">
                                        </ItemStyle>
                                        <ItemTemplate>
                                            <asp:HiddenField ID="sfNameHidden" runat="server" Value='<%#Eval("sf_name")%>' />
                                            <asp:HiddenField ID="sfCodeHidden" runat="server" Value='<%#Eval("SF_Code")%>' />
                                                                                    </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Head Quater" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblsfName" runat="server" Text='<%# Bind("sf_HQ") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
									<asp:TemplateField HeaderText="Emp Id" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblEmpId" runat="server" Text='<%# Bind("sf_emp_id") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Designation" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblDesig" runat="server" Text='<%# Bind("sf_Designation_short_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                      <asp:TemplateField HeaderText="Desktop" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lbldesk" runat="server" Text='<%# Bind("Desktop") %>'></asp:Label>
                                            <asp:Panel ID="Panel1" runat="server" style="background-color:#cccccc">
                                    <asp:Label ID="Labeldesk" runat="server" Text='<%# Bind("desdt")%>'></asp:Label>
                           </asp:Panel>
                             <ajax:BalloonPopupExtender ID="PopupControlExtender" runat="server"
                                   TargetControlID="lbldesk"
                                    BalloonPopupControlID="Panel1"
                                    Position="BottomRight"
                                   BalloonStyle="Cloud"
                                   BalloonSize="Small"
                                    CustomCssUrl="CustomStyle/BalloonPopupOvalStyle.css"
                                     CustomClassName="oval"
                                     UseShadow="true"
                                    ScrollBars="Auto"
                                     DisplayOnMouseOver="true"
                                     DisplayOnFocus="false"
                                     DisplayOnClick="false" />
                                        </ItemTemplate>

                                    </asp:TemplateField>
                                   <asp:TemplateField HeaderText="Mobile" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblApps" runat="server" Text='<%# Bind("Mobile")%>'></asp:Label>
                                            <asp:Panel ID="Panel2" runat="server" style="background-color:#cccccc">
                                            <asp:Label ID="LabelApps" runat="server" Text='<%# Bind("mobdt")%>'></asp:Label>
                           </asp:Panel>
                             <ajax:BalloonPopupExtender ID="PopupControlExtender1"  runat="server"
                                   TargetControlID="lblApps"
                                    BalloonPopupControlID="Panel2"
                                    Position="BottomRight"
                                   BalloonStyle="Cloud"
                                   BalloonSize="Small"
                                    CustomCssUrl="CustomStyle/BalloonPopupOvalStyle.css"
                                     CustomClassName="oval"
                                     UseShadow="true"
                                    ScrollBars="Auto"
                                     DisplayOnMouseOver="true"
                                     DisplayOnFocus="false"
                                     DisplayOnClick="false" />
                                        </ItemTemplate>

                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Apps" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblMobile" runat="server" Text='<%# Bind("Apps")%>'></asp:Label>
                                             <asp:Panel ID="Panel3" runat="server" style="background-color:#cccccc">
                                            <asp:Label ID="LabelMobile" runat="server" Text='<%# Bind("Appdt")%>'></asp:Label>
                           </asp:Panel>
                             <ajax:BalloonPopupExtender ID="PopupControlExtender3"  runat="server"
                                   TargetControlID="lblMobile"
                                    BalloonPopupControlID="Panel3"
                                    Position="BottomRight"
                                   BalloonStyle="Rectangle"
                                   BalloonSize="Small"
                                    CustomCssUrl="CustomStyle/BalloonPopupOvalStyle.css"
                                     CustomClassName="oval"
                                     UseShadow="true"
                                    ScrollBars="Auto"
                                     DisplayOnMouseOver="true"
                                     DisplayOnFocus="false"
                                     DisplayOnClick="false" />
                                        </ItemTemplate>

                                    </asp:TemplateField>
                             <asp:TemplateField HeaderText="E-detailing" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblEdt" runat="server" Text='<%# Bind("Edt")%>'></asp:Label>
                                         <asp:Panel ID="Panel5" runat="server" style="background-color:#cccccc">
                                            <asp:Label ID="LabelEdt" runat="server" Text='<%# Bind("edtdt")%>'></asp:Label>
                           </asp:Panel>
                             <ajax:BalloonPopupExtender ID="PopupControlExtender5"  runat="server"
                                   TargetControlID="lblEdt"
                                    BalloonPopupControlID="Panel5"
                                    Position="BottomRight"
                                   BalloonStyle="Cloud"
                                   BalloonSize="Small"
                                    CustomCssUrl="CustomStyle/BalloonPopupOvalStyle.css"
                                    CustomClassName="oval"
                                    UseShadow="true"
                                    ScrollBars="Auto"
                                     DisplayOnMouseOver="true"
                                     DisplayOnFocus="false"
                                     DisplayOnClick="false" />
                                        </ItemTemplate>

                                    </asp:TemplateField>

                                 <asp:TemplateField HeaderText="Others" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblothers" runat="server" Text='<%# Bind("Oths")%>'></asp:Label>
                                             <asp:Panel ID="Panel4" runat="server" style="background-color:#cccccc">
                                            <asp:Label ID="Labelothers" runat="server" Text='<%# Bind("othdt")%>'></asp:Label>
                           </asp:Panel>
                             <ajax:BalloonPopupExtender ID="PopupControlExtender4"  runat="server"
                                   TargetControlID="lblothers"
                                    BalloonPopupControlID="Panel4"
                                    Position="BottomRight"
                                   BalloonStyle="Cloud"
                                   BalloonSize="Small"
                                    CustomCssUrl="CustomStyle/BalloonPopupOvalStyle.css"
                                     CustomClassName="oval"
                                     UseShadow="true"
                                    ScrollBars="Auto"
                                     DisplayOnMouseOver="true"
                                     DisplayOnFocus="false"
                                     DisplayOnClick="false" />
                                        </ItemTemplate>

                                    </asp:TemplateField>
                                <%-- <asp:TemplateField HeaderText="iOS" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                       <ItemTemplate>
                                            <asp:Label ID="lbliOS" runat="server" Text='<%# Bind("iOS")%>'></asp:Label>
                                             <asp:Panel ID="pnliOS" runat="server" style="background-color:#cccccc">
                                            <asp:Label ID="LabeliOS" runat="server" Text='<%# Bind("iOSdt")%>'></asp:Label>
                           </asp:Panel>
                             <ajax:BalloonPopupExtender ID="PopupCntrlExtendiOS"  runat="server"
                                   TargetControlID="lbliOS"
                                    BalloonPopupControlID="pnliOS"
                                    Position="BottomRight"
                                   BalloonStyle="Cloud"
                                   BalloonSize="Small"
                                    CustomCssUrl="CustomStyle/BalloonPopupOvalStyle.css"
                                     CustomClassName="oval"
                                     UseShadow="true"
                                    ScrollBars="Auto"
                                     DisplayOnMouseOver="true"
                                     DisplayOnFocus="false"
                                     DisplayOnClick="false" />
                                        </ItemTemplate>

                                    </asp:TemplateField>--%>
                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>
                </tbody>
            </table>
         <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../../Images/loader.gif" alt="" />
        </div>
    </div>
    </form>
</body>
</html>
