<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Designation.aspx.cs" Inherits="MasterFiles_Designation" %>

<%@ Register Src="~/UserControl/pnlMenu.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Designation</title>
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
        <table width="92%">
            <tr>
                <td style="width: 8%" />
                <td>
                    <asp:Button ID="btnNew" runat="server" CssClass="BUTTON"  Width="60px" Height="25px" Text="Add" OnClick="btnNew_Click" />
                     &nbsp;
                <asp:Button ID="btnSlNo_Gen" runat="server" CssClass="BUTTON" Text="S.No Gen" Height="25px" Width="80px" onClick="btnSlNo_Gen_Click" />&nbsp;
                  <asp:Button ID="btnReactivate" runat="server" CssClass="BUTTON" Width="110px" Height="25px" Text="Reactivation" OnClick="btnReactivate_Click" />&nbsp;
                  <asp:Button ID="btnDes_level" runat="server" CssClass="BUTTON" Width="150px" Height="25px"
                        Text="Designation level - Mgr" OnClick="btnDes_level_Click" />
                </td>
                <td align="right">
                      <asp:Label ID="Lbldivi" runat="server" SkinID="lblMand" >Division Name</asp:Label>
                    
                           <asp:DropDownList ID="ddlDivision" runat="server" SkinID="ddlRequired"  OnSelectedIndexChanged="ddlDivision_SelectedIndexChanged" 

                            AutoPostBack="true">
                        </asp:DropDownList>
                    </td>
               
            </tr>
        </table>
        <br />
        <table align="center" style="width: 100%">
            <tr>
              <td colspan="2" align="center">
                    <asp:GridView ID="grdDesignation" runat="server" Width="85%" HorizontalAlign="Center" 
                      onrowupdating="grdDesignation_RowUpdating" onrowediting="grdDesignation_RowEditing"
                      onrowcommand="grdDesignation_RowCommand" EmptyDataText="No Records Found" 
                     onpageindexchanging="grdDesignation_PageIndexChanging" OnRowCreated="grdDesignation_RowCreated"
                     onrowcancelingedit="grdDesignation_RowCancelingEdit" AllowSorting="true" OnSorting="grdDesignation_Sorting"  
                        AutoGenerateColumns="false" GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr"
                        >
                        <Columns>
                        <asp:TemplateField HeaderText="S.No" HeaderStyle-ForeColor="white" ItemStyle-HorizontalAlign="Left" HeaderStyle-Width = "5%">
                            <ItemTemplate>
                                <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                           <asp:TemplateField HeaderText="Designation_Code" Visible="false">
                                <ItemTemplate>
                                    <asp:Label ID="lblDesignationCode" runat="server" Text='<%#Eval("Designation_Code")%>'></asp:Label>
                                </ItemTemplate>
                        </asp:TemplateField>
                           <asp:TemplateField SortExpression="Designation_Short_Name" HeaderText="Short Name" HeaderStyle-ForeColor="white" ItemStyle-HorizontalAlign="Left" HeaderStyle-Width = "10%">
                            <EditItemTemplate> 
                                <asp:TextBox ID="txtShortName" runat="server" SkinID="TxtBxAllowSymb" MaxLength="4" onkeypress="CharactersOnly(event);" Text='<%# Bind("Designation_Short_Name") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lblShortName" runat="server" Text='<%# Bind("Designation_Short_Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField SortExpression="Designation_Name" HeaderStyle-Width = "45%" ItemStyle-HorizontalAlign="Left" HeaderText="Designation" HeaderStyle-ForeColor="white">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtDesignationName" Enabled="false"  SkinID="TxtBxAllowSymb" Width="160px" runat="server" MaxLength="70" onkeypress="CharactersOnly(event);" Text='<%# Bind("Designation_Name") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lblDesignationName"  runat="server" Text='<%# Bind("Designation_Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                         <asp:TemplateField ItemStyle-HorizontalAlign="Center"  HeaderText="Level" HeaderStyle-ForeColor="white">
                           
                            <ItemTemplate>
                                <asp:Label ID="lbllevel"  runat="server" Text='<%# Bind("Level") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                          <asp:TemplateField ItemStyle-HorizontalAlign="Center"  HeaderText="FieldForce Count" HeaderStyle-ForeColor="white">
                           
                            <ItemTemplate>
                                <asp:Label ID="lblSfCount"  runat="server" Text='<%# Bind("sf_count") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                             <asp:TemplateField ItemStyle-HorizontalAlign="Center"  HeaderText="Division_Code" HeaderStyle-ForeColor="white" Visible="false">
                           
                            <ItemTemplate>
                                <asp:Label ID="lbldivi"  runat="server" Text='<%# Bind("Division_Code") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:CommandField ShowHeader="True" EditText="Inline Edit" HeaderStyle-ForeColor="white" HeaderText="Inline Edit" HeaderStyle-HorizontalAlign="CENTER" 
                                ShowEditButton="True" >
                                <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                                <ItemStyle ForeColor="DarkBlue" 
                                    HorizontalAlign="Center" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                </ItemStyle>
                        </asp:CommandField>
                         <asp:HyperLinkField HeaderText="Edit" Text="Edit" HeaderStyle-ForeColor="white" DataNavigateUrlFormatString="DesignationCreation.aspx?Designation_Code={0}&amp;Division_Code={1}"
                                DataNavigateUrlFields="Designation_Code,Division_Code">
                                <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                </ControlStyle>
                                <ItemStyle ForeColor="DarkBlue" HorizontalAlign="Center" Font-Bold="False"></ItemStyle>
                        </asp:HyperLinkField>
                   
                         <asp:TemplateField HeaderText="Deactivate" HeaderStyle-ForeColor="white" HeaderStyle-Width="100px" ItemStyle-HorizontalAlign="Center">
                                <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                </ControlStyle>
                                <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                <ItemTemplate>
                                    <asp:LinkButton ID="lnkbutDeactivate" runat="server" CommandArgument='<%# Eval("Designation_Code") %>'
                                        CommandName="Deactivate" OnClientClick="return confirm('Do you want to Deactivate the Designation');">Deactivate
                                    </asp:LinkButton>
                                     <asp:Label ID="lblimg" runat="server" Text="Deactivate" Visible="false" >                                        
                                      <img src="../Images/deact1.png" alt="" width="55px" title="This Designation Exists in Field Force" />
                                        </asp:Label> 
                                </ItemTemplate>
                            </asp:TemplateField>    
                        </Columns>
                         <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                    </asp:GridView>
                </td>
            </tr>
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
