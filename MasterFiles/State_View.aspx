<%@ Page Language="C#" AutoEventWireup="true" CodeFile="State_View.aspx.cs" Inherits="MasterFiles_State_View" %>

<%@ Register Src="~/UserControl/pnlMenu.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>State View</title>
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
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
    </style>
        <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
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
</head>
<body>
    
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
        <br />
        <%--  <table width="92%">--%>           <%-- <tr>
                <td style="width: 8%" />--%>              <%--  <td>
                    <asp:Button ID="btnNew" runat="server" CssClass="BUTTON"  Width="60px" Height="25px" Text="Add" OnClick="btnNew_Click" />
                     &nbsp;
                <asp:Button ID="btnSlNo_Gen" runat="server" CssClass="BUTTON" Text="S.No Gen" Height="25px" Width="80px" onClick="btnSlNo_Gen_Click" />&nbsp;
                  <asp:Button ID="btnReactivate" runat="server" CssClass="BUTTON" Width="110px" Height="25px" Text="Reactivation" OnClick="btnReactivate_Click" />
                </td>--%>                <%--<td align="right">
                      <asp:Label ID="Lbldivi" runat="server" SkinID="lblMand" >Division Name</asp:Label>
                    
                           <asp:DropDownList ID="ddlDivision" runat="server" SkinID="ddlRequired"  OnSelectedIndexChanged="ddlDivision_SelectedIndexChanged" 

                            AutoPostBack="true">
                        </asp:DropDownList>
                    </td>--%>               
        <%--    </tr>
        </table>--%>
       <center>
        <td align="center" style="width: 45%">
                                <span id="ctl03_lblHeading" class="under" style="color:#336277;font-family:Verdana;font-weight:bold;text-transform: capitalize;
                                    font-size: 14px; text-align: center;">State View</span>
                            </td>
    </center>
        <table align="center" style="width: 100%" >
     <tbody>
           <center>
         <tr>
           
                        <%--<span id="lblDivision" style="display:inline-block;width:100px;FONT-SIZE: 8pt;COLOR: black;FONT-FAMILY: Verdana;">Division Name </span>--%>                 <%--   </td>--%>
                    <td align="center" class="stylespc" width="120px">

                        <asp:Label ID="lblactivity" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>Select Division </asp:Label>
                        
                    
              
                        <asp:DropDownList ID="ddlDivision" runat="server" SkinID="ddlRequired">
                        </asp:DropDownList>
                   
            
             <asp:Button ID="btnGo" runat="server" Width="35px" Height="25px" Text="Go" CssClass="BUTTON"
                            OnClick="btnSubmit_Click" />
               </td>
             </tr>
        <tr>            
            <td colspan="2" align="center">
               <asp:GridView ID="grdHoID" runat="server" Width="85%" HorizontalAlign="Center" 
                     AutoGenerateColumns="false" EmptyDataText ="No Records Found" 
                     onrowcommand="grdHoID_RowCommand"                 
                     GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" 
                     AlternatingRowStyle-CssClass="alt" >
                     <HeaderStyle Font-Bold="False" />
                     <PagerStyle CssClass="pgr"></PagerStyle>
                     <SelectedRowStyle BackColor="BurlyWood"/>
                     <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                     <Columns>                
                        <asp:TemplateField HeaderText="S.No" HeaderStyle-ForeColor="White">
                            <ItemTemplate>
                                <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <%--<asp:TemplateField HeaderText="State code" Visible="false">
                                <ItemTemplate>
                                    <asp:Label ID="lblHOID" runat="server" Text='<%#Eval("state_code")%>'></asp:Label>
                                </ItemTemplate>
                        </asp:TemplateField>--%>
                        <asp:TemplateField  HeaderStyle-ForeColor="white" HeaderText="State code" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lbl_Name" runat="server" Text='<%# Bind("state_code") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                         <asp:TemplateField  HeaderStyle-ForeColor="white" HeaderText="State Name" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lbl_Name" runat="server" Text='<%# Bind("statename") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                         <%-- <asp:TemplateField  HeaderStyle-ForeColor="white" HeaderText="User Name" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lbl_UsrName" runat="server" Text='<%# Bind("User_Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                          <asp:TemplateField  HeaderStyle-ForeColor="white" HeaderText="Password" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lbl_Pwd" runat="server" Text='<%# Bind("Password") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                      <%--   <asp:TemplateField  HeaderStyle-ForeColor="white" HeaderText="Reporting To" ItemStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lbl_RptTo" runat="server" Text='<%# Bind("Reporting_To_Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                       <%-- <asp:HyperLinkField HeaderText="Edit" Text="Edit" HeaderStyle-ForeColor="White" DataNavigateUrlFormatString="HO_ID_Creation.aspx?HO_ID={0}"
                                DataNavigateUrlFields="HO_ID">
                                <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                </ControlStyle>
                                <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                            </asp:HyperLinkField>
                        <asp:TemplateField HeaderText="Deactivate" HeaderStyle-ForeColor="White">
                                <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                </ControlStyle>
                                <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                <ItemTemplate>
                                    <asp:LinkButton ID="lnkbutDeactivate" runat="server" CommandArgument='<%# Eval("HO_ID") %>'
                                        CommandName="Deactivate" OnClientClick="return confirm('Do you want to Deactivate');">Deactivate
                                    </asp:LinkButton>--%>
                              <%--  </ItemTemplate>
                            </asp:TemplateField>   --%>                
                      </Columns>
                         <EmptyDataRowStyle ForeColor ="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderWidth="2" Font-Bold="true" HorizontalAlign="Center" VerticalAlign="Middle" />
                </asp:GridView>
              </td>
             </tr>
            </tbody>
          </table>
           <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../Images/loader.gif" alt="" />
        </div>
    </div>
    </form>
</body>
</html>
