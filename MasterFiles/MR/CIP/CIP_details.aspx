<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CIP_details.aspx.cs" Inherits="MasterFiles_MR_CIP_CIP_details" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>CIP</title>
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
     <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />  
    <script src="JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
     <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>
      <script type="text/javascript">
          $(function () {
              var $txt = $('input[id$=txtsearch]');
              var $ddl = $('select[id$=ddlSearch]');
              var $items = $('select[id$=ddlSearch] option');

              $txt.keyup(function () {
                  searchDdl($txt.val());
              });

              function searchDdl(item) {
                  $ddl.empty();
                  var exp = new RegExp(item, "i");
                  var arr = $.grep($items,
                    function (n) {
                        return exp.test($(n).text());
                    });

                  if (arr.length > 0) {
                      countItemsFound(arr.length);
                      $.each(arr, function () {
                          $ddl.append(this);
                          $ddl.get(0).selectedIndex = 0;
                      }
                    );
                  }
                  else {
                      countItemsFound(arr.length);
                      $ddl.append("<option>No Items Found</option>");
                  }
              }

              function countItemsFound(num) {
                  $("#para").empty();
                  if ($txt.val().length) {
                      $("#para").html(num + " items found");
                  }

              }
          });
    </script>
     <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
     <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>
      <script type="text/javascript">
          $(function () {
              var $txt = $('input[id$=txtNew]');
              var $ddl = $('select[id$=ddlSFCode]');
              var $items = $('select[id$=ddlSFCode] option');

              $txt.keyup(function () {
                  searchDdl($txt.val());
              });

              function searchDdl(item) {
                  $ddl.empty();
                  var exp = new RegExp(item, "i");
                  var arr = $.grep($items,
                    function (n) {
                        return exp.test($(n).text());
                    });

                  if (arr.length > 0) {
                      countItemsFound(arr.length);
                      $.each(arr, function () {
                          $ddl.append(this);
                          $ddl.get(0).selectedIndex = 0;
                      }
                    );
                  }
                  else {
                      countItemsFound(arr.length);
                      $ddl.append("<option>No Items Found</option>");
                  }
              }

              function countItemsFound(num) {
                  $("#para").empty();
                  if ($txt.val().length) {
                      $("#para").html(num + " items found");
                  }

              }
          });
    </script>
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
         <div id="Divid" runat="server">
        </div>
    <div>
  <table width="90%">
            <tr>
                <td align="right" colspan="3">
                    <%--     <asp:Button ID="btnBack" CssClass="BUTTON" Text="Back" runat="server" 
                    onclick="btnBack_Click" />--%>
                    <div style="margin-left: 90%">
                        <asp:ImageButton ID="btnBack" ImageUrl="~/Images/back3.jpg" runat="server" OnClick="btnBack_Click" />
                    </div>
                </td>
            </tr>
            <tr>
                <td style="width: 8.2%">
                </td>
                <td>
                    <asp:Panel ID="pnlAdmin" runat="server">
                        <asp:Label ID="lblSalesforce" runat="server" SkinID="lblMand" Text="Field Force Name"></asp:Label>
                        <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA" 
                            ToolTip="Enter Text Here"></asp:TextBox>
                        <asp:DropDownList ID="ddlSFCode" runat="server" SkinID="ddlRequired" Width="250px">
                        </asp:DropDownList>
                        <asp:Button ID="btnGo" runat="server" Width="35px" Height="25px" Text="Go" CssClass="BUTTON"
                            OnClick="btnSubmit_Click" />
                    </asp:Panel>
                </td>
                <td align="right" width="30%">
                    <asp:Label ID="lblTerrritory" runat="server" Font-Size="12px" Font-Names="Verdana"
                        Visible="true"></asp:Label>
                </td>
            </tr>
        </table>
          <br />
        <table width="80%">
            <tr>
                <td style="width: 9.2%" />
                <td>
                    <asp:Button ID="btncAdd" runat="server" CssClass="BUTTON" Text="Add" OnClick="btnCAdd_Click" Width="100px" /> &nbsp;&nbsp;
                    <asp:Button ID="btnEdit" runat="server" CssClass="BUTTON" Text="Edit" OnClick="btnEdit_Click" Width="120px" /> &nbsp;&nbsp;
                    <asp:Button ID="btnDeAc" runat="server" CssClass="BUTTON" Text="Deactivate" Width="130px"
                        OnClick="btnDeAc_Click" /> &nbsp;&nbsp;
                   <%--  <asp:Button ID="Button1" runat="server" CssClass="BUTTON" Text="Change S.No" Width="130px" />--%>
                    <asp:Button ID="btnReAc" runat="server" CssClass="BUTTON" Text="Reactivate" Width="130px" OnClick="btnReAc_Click" />
                </td>
            </tr>
        </table>
        <br/>
                      <table width="100%">
            <tr>
                <td style="width: 7%" />
                <td>
                    <asp:Label ID="lblType" runat="server" SkinID="lblMand" Text="Search By"></asp:Label>
                    <asp:DropDownList ID="ddlSrch" runat="server" SkinID="ddlRequired" AutoPostBack="true"
                        TabIndex="1" OnSelectedIndexChanged="ddlSrch_SelectedIndexChanged">
                        <asp:ListItem Text="ALL" Value="1" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="CIP Name" Value="2"></asp:ListItem>
                        <asp:ListItem Text="CIP Qualification" Value="3"></asp:ListItem>
                        <asp:ListItem Text="CIP Department" Value="4"></asp:ListItem>
                        <asp:ListItem Text="CIP Designation" Value="5"></asp:ListItem>
                        <asp:ListItem Text="CIP Class" Value="6"></asp:ListItem>
                        <asp:ListItem Text="CIP Hospital" Value="7"></asp:ListItem>
                        <asp:ListItem Text="CIP Territory" Value="8"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:TextBox ID="txtsearch" runat="server" SkinID="MandTxtBox" CssClass="TEXTAREA"
                        Visible="false"></asp:TextBox>
                    <asp:DropDownList ID="ddlSrc2" runat="server" Visible="false" SkinID="ddlRequired"
                        TabIndex="4">
                    </asp:DropDownList>
                    <asp:Button ID="Btnsrc" runat="server" CssClass="BUTTON" Width="30px" Height="25px"
                        Text="Go" OnClick="Btnsrc_Click" Visible="false" />
                </td>
            </tr>
           <%-- <tr>
                <td align="center" colspan="2" style="width: 50%">
                    <asp:DataList ID="dlAlpha" RepeatDirection="Horizontal" OnItemCommand="dlAlpha_ItemCommand"
                        runat="server" HorizontalAlign="Center" AlternatingItemStyle-ForeColor="Red">
                        <SeparatorTemplate>
                        </SeparatorTemplate>
                        <ItemTemplate>
                            &nbsp
                            <asp:LinkButton ID="lnkbtnAlpha" ForeColor="Black" Font-Names="Calibri" Font-Size="14px"
                                runat="server" CommandArgument='<%#bind("ListedDr_Name") %>' Text='<%#bind("ListedDr_Name") %>'>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:DataList>
                </td>
            </tr>--%>
        </table>
          <asp:Panel ID="pnlselect" runat="server"  Visible="false">
        
        <table width="100%">
            <tr>
                <td>
                    <br />
                </td>
            </tr>
            <tr>
                <td align="center"> 
                    <asp:Label ID="lblSelect" runat="server" Font-Size="Large" ForeColor="Red"  Visible="false"
                        Text="Select the FieldForce and Press the 'Go' Button"></asp:Label>

                        <%--  <asp:Label ID="lblSelec1" runat="server" Font-Size="Large" ForeColor="Red"  Visible="false"
                        Text="Click the 'ALL' Link"></asp:Label>--%>
                </td>
            </tr>
        </table>
        </asp:Panel>
          <table width="100%" align="center">
            <tbody>
                <tr>
                    <td colspan="2" align="center">
                        <asp:GridView ID="GrdCIP" runat="server" Width="85%" HorizontalAlign="Center"
                            EmptyDataText="No Records Found" AutoGenerateColumns="false" AllowPaging="True"
                            PageSize="10" OnSorting="GrdCIP_Sorting" OnPageIndexChanging="GrdCIP_PageIndexChanging"
                            
                            GridLines="None" CssClass="mGridImg"
                            PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt" AllowSorting="True"
                          >
                            <HeaderStyle Font-Bold="False" />
                            <PagerStyle CssClass="gridview1"></PagerStyle>
                            <SelectedRowStyle BackColor="BurlyWood" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                
                                <asp:TemplateField HeaderText="S.No">
                                    <ItemTemplate>
                                        <%--  <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>--%>
                                        <asp:Label ID="lblSNo" runat="server" Text='<%#  (GrdCIP.PageIndex * GrdCIP.PageSize) +((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                  <asp:TemplateField  HeaderText="CIP id" Visible="false"
                                    ItemStyle-HorizontalAlign="Left" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblid" runat="server" Text='<%#Eval("id")%>'></asp:Label>
                                    </ItemTemplate>
                                 
                                </asp:TemplateField>
                               
                                <asp:TemplateField  HeaderText="CIP Name"
                                    ItemStyle-HorizontalAlign="Left" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblCIP" runat="server" Text='<%#Eval("name")%>'></asp:Label>
                                    </ItemTemplate>
                                   <%-- <EditItemTemplate>
                                        <asp:TextBox ID="txtDocName" SkinID="MandTxtBox" runat="server" Text='<%#Eval("ListedDr_Name")%>'></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvDoc" runat="server"  setfocusonerror="true" ControlToValidate="txtDocName"
                                            ErrorMessage="*Required"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>--%>
                                </asp:TemplateField>
                                 <asp:TemplateField  HeaderText="Institute Name/Hospital Name"
                                    ItemStyle-HorizontalAlign="Left" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblhsptlnme" runat="server" Text='<%#Eval("Hospital_Name")%>'></asp:Label>
                                    </ItemTemplate>
                                   <%-- <EditItemTemplate>
                                        <asp:TextBox ID="txtDocName" SkinID="MandTxtBox" runat="server" Text='<%#Eval("ListedDr_Name")%>'></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvDoc" runat="server"  setfocusonerror="true" ControlToValidate="txtDocName"
                                            ErrorMessage="*Required"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>--%>
                                </asp:TemplateField>
                                 <asp:TemplateField  HeaderText="Territory"
                                    ItemStyle-HorizontalAlign="Left" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblterrnme" runat="server" Text='<%#Eval("Territory_Name")%>'></asp:Label>
                                    </ItemTemplate>
                                   <%-- <EditItemTemplate>
                                        <asp:TextBox ID="txtDocName" SkinID="MandTxtBox" runat="server" Text='<%#Eval("ListedDr_Name")%>'></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvDoc" runat="server"  setfocusonerror="true" ControlToValidate="txtDocName"
                                            ErrorMessage="*Required"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>--%>
                                </asp:TemplateField>
                                  
                                    <asp:TemplateField  HeaderText="Qualification"
                                    ItemStyle-HorizontalAlign="Left" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblQuanme" runat="server" Text='<%#Eval("Qua_Name")%>'></asp:Label>
                                    </ItemTemplate>
                                   <%-- <EditItemTemplate>
                                        <asp:TextBox ID="txtDocName" SkinID="MandTxtBox" runat="server" Text='<%#Eval("ListedDr_Name")%>'></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvDoc" runat="server"  setfocusonerror="true" ControlToValidate="txtDocName"
                                            ErrorMessage="*Required"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>--%>
                                </asp:TemplateField>
                                 <asp:TemplateField  HeaderText="Address"
                                    ItemStyle-HorizontalAlign="Left" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblAdd" runat="server" Text='<%#Eval("Address")%>'></asp:Label>
                                    </ItemTemplate>
                                   <%-- <EditItemTemplate>
                                        <asp:TextBox ID="txtDocName" SkinID="MandTxtBox" runat="server" Text='<%#Eval("ListedDr_Name")%>'></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvDoc" runat="server"  setfocusonerror="true" ControlToValidate="txtDocName"
                                            ErrorMessage="*Required"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>--%>
                                </asp:TemplateField>
                        <%--        
                        <asp:CommandField ShowHeader="True" EditText="Inline Edit" HeaderText="Inline Edit"
                                    HeaderStyle-HorizontalAlign="CENTER" HeaderStyle-Width="90px" ShowEditButton="True">
                                    <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                                    <ItemStyle ForeColor="DarkBlue" HorizontalAlign="Center" Font-Size="XX-Small" Font-Names="Verdana"
                                        Font-Bold="True"></ItemStyle>
                                </asp:CommandField> --%>      
                             <%--   <asp:HyperLinkField HeaderText="View" Text="View" DataNavigateUrlFormatString="ListedDr_DetailAdd.aspx?type=1&ListedDrCode={0}"
                                    DataNavigateUrlFields="ListedDrCode" ItemStyle-HorizontalAlign="Center">
                                    <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                    </ControlStyle>
                                    <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                </asp:HyperLinkField>--%>
                                 <asp:HyperLinkField  HeaderText="Edit" Text="Edit" HeaderStyle-Width="100px" DataNavigateUrlFormatString="CIP_Add.aspx?type=1&id={0}&amp;name={1}&amp;"
                                         DataNavigateUrlFields="id,name"   HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="Center">
                                        <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                          </ControlStyle>
                                            <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                    </asp:HyperLinkField>

                                  <asp:HyperLinkField HeaderText="Edit." Text="Edit" HeaderStyle-Width="100px" DataNavigateUrlFormatString="CIP_Add_Apex.aspx?type=1&id={0}&amp;name={1}&amp;"
                                         DataNavigateUrlFields="id,name"   HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="Center">
                                        <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                          </ControlStyle>
                                            <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                    </asp:HyperLinkField>
                              <%--  <asp:TemplateField HeaderText="Deactivate">
                                <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                </ControlStyle>
                                <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                <ItemTemplate>
                                    <asp:LinkButton ID="lnkbutDeactivate" runat="server" CommandArgument='<%# Eval("id") %>'
                                        CommandName="Deactivate" OnClientClick="return confirm('Do you want to Deactivate the CIP');">Deactivate
                                    </asp:LinkButton>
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
      
    </div>
         
    </form>
</body>
</html>
