<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Mail_Status.aspx.cs" Inherits="MasterFiles_Mail_Status" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Mail - Status</title>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
    <script type="text/javascript">
        function PrintGridData() {
            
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
    <script src="http://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.7.js" type="text/javascript"></script>
    <script src="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/jquery-ui.js" type="text/javascript"></script>
    <link href="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/themes/humanity/jquery-ui.css"
        rel="stylesheet" type="text/css" />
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
               
            });
        });
    </script>
        <script type="text/javascript">

            var j = jQuery.noConflict();
            j(document).ready(function () {
                j('.DOBDate').datepicker
            ({
                changeMonth: true,
                changeYear: true,
                yearRange: '2000:' + new Date().getFullYear().toString(),
                //                yearRange: "2010:2017",
                dateFormat: 'dd/mm/yy'
            });
            });
            
    </script>
</head>
<body>
    <form id="form1" runat="server">
  
    <div>
     <ucl:Menu ID="menu1" runat="server" />
        <br />
        <center>
            <table>
            <tr style="height: 25px;" >
                    <td valign="middle" style="vertical-align: middle;" align="left" class="stylespc">
                        <asp:Label ID="Label1" runat="server" Text="From Date" SkinID="lblMand"></asp:Label>
                    </td>
                    <td valign="top" align="left" class="stylespc">
                       
                            <asp:TextBox ID="txtStartDate" runat="server" Height="25px" onblur="this.style.backgroundColor='White'"
                                        CssClass="DOBDate" onfocus="this.style.backgroundColor='#E0EE9D'" onkeypress="Calendar_enterBa(event);" onpaste="return false"
                                        SkinID="MandTxtBox" TabIndex="9" Width="145px"></asp:TextBox>
                    </td>
                     <td valign="middle" style="vertical-align: middle;" align="left" class="stylespc">
                        <asp:Label ID="Label2" runat="server" Text="To Date" SkinID="lblMand"></asp:Label>
                    </td>
                    <td valign="top" align="left" class="stylespc">
                                          <asp:TextBox ID="txtEndDate" runat="server" Height="25px" onblur="this.style.backgroundColor='White'"
                                        CssClass="DOBDate" onfocus="this.style.backgroundColor='#E0EE9D'" onkeypress="Calendar_enterBa(event);" onpaste="return false"
                                        SkinID="MandTxtBox" TabIndex="9" Width="145px"></asp:TextBox>
                    </td>
                     <td><asp:Button ID="btnSF" runat="server" Width="50px" Height="25px" Text="View" CssClass="BUTTON"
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
                            <asp:GridView ID="grdMail" runat="server" Width="65%" HorizontalAlign="Center"
                                AutoGenerateColumns="false" Font-Size="10" EmptyDataText="No Records Found" GridLines="None"
                                CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt" PageSize="20" AllowPaging="true" OnPageIndexChanging="grdMail_PageIndexChanging">
                     <HeaderStyle Font-Bold="False" />
                     <PagerStyle CssClass="gridview1"></PagerStyle>
                     <SelectedRowStyle BackColor="BurlyWood"/>
                     <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                   
                                  
                                          <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Text='<%# (grdMail.PageIndex * grdMail.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Mail Sent From">
                                        <ItemStyle BorderStyle="Solid"  BorderWidth="1px" BorderColor="Black" HorizontalAlign="Left">
                                        </ItemStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="sfNameHidden" runat="server" Text='<%# Eval("sf_name") %>'></asp:Label>
                                            <asp:HiddenField ID="sfCodeHidden" runat="server" Value='<%# Eval("sf_code") %>' />
                                            <asp:HiddenField ID="slnoHidden" runat="server" Value='<%# Eval("trans_sl_no") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Mail Sent to" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                               <asp:HiddenField ID="lblMailHidden" runat="server" Value='<%# Eval("cnt") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
									
                                      <asp:TemplateField HeaderText="Subject" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="left">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
											<asp:HiddenField ID="lblSubject" runat="server" Value='<%# Eval("Mail_Subject") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Sent Date" ItemStyle-HorizontalAlign="Left">
                                        <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="left">
                                        </ItemStyle>
                                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                        <ItemTemplate>
                                            <asp:Label ID="lbltime" runat="server" Text='<%# Eval("mail_sent_time") %>'></asp:Label>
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
         
         <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../../Images/loader.gif" alt="" />
        </div>
    </div>
    </form>
</body>
</html>
