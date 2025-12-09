<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Mgr_Auto_Allowance_Fixation.aspx.cs"
    Inherits="MasterFiles_Mgr_Auto_Allowance_Fixation" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manager Auto - Allowance Fixation</title>
    <link type="text/css" rel="Stylesheet" href="../css/style.css" />
    <script src="../JScript/jquery-1.10.2.js" type="text/javascript"></script>
<script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
     <script type="text/javascript">

         $(document).ready(function () {



             $("table[id*=grdMgrAllowance]  tr td select").change(function () {

                // alert(this.id);

                 var Id = this.id;
                 var select = this;

                 if (this.value == 'ACT'|| this.value=='HQ') {
                     // $('.Dist').css('display', 'none');



                     //var ID = $("#" + Id).next('td').find('input:text').attr('id');
                     var ID = $(select).closest("tr").find("input[type=text][id*=txtdist]").css('display', 'none');

                   //alert(ID);

                 }
                 else {
                     //  $('.Dist').css('display', 'block');
                     var ID = $(select).closest("tr").find("input[type=text][id*=txtdist]").css('display', 'block');
                 }
             });

         });
       

         
         
</script>
 <script type="text/javascript">
     $(function () {
         var $txt = $('input[id$=txtNew]');
         var $ddl = $('select[id$=ddlSubdiv]');
         var $items = $('select[id$=ddlSubdiv] option');

         $txt.on('keyup', function () {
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
<script type="text/javascript" language="javascript">
         $(document).ready(function () {
             $("#testImg").hide();
             $('#linkcheck').click(function () {
                 window.setTimeout(function () {
                     $("#testImg").show();
                 }, 500);
             })
         });
               
</script> 
</head>

 
<body>

    <form id="form1" runat="server">
   
    <div>
     <div id="Divid" runat="server">
        </div>
        <%--<ucl:Menu ID="menu1" runat="server" />
        <br />--%>
        <center>
            <table width="90%">
                <tr>
                       <td align="center" class="stylespc">
                        <asp:Label ID="lblSubdiv" runat="server" SkinID="lblMand" Text="FieldForce Name :- "></asp:Label>
                        <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA" Visible="false"
                        ToolTip="Enter Text Here"></asp:TextBox>
						<asp:LinkButton ID="linkcheck" runat="server" 
                            onclick="linkcheck_Click">
                          <img src="../Images/Selective_Mgr.png" />
						</asp:LinkButton>
                        <asp:DropDownList ID="ddlSubdiv" SkinID="ddlRequired" runat="server" Visible="false">
                         </asp:DropDownList>
                        <asp:DropDownList ID="ddlSF" runat="server" SkinID="ddlRequired" Visible="false">
                        </asp:DropDownList>
                        <asp:Button ID="btngo" Text="Go"  runat="server" SkinID="ddlRequired" OnClick="btnGo_Click" CssClass="BUTTON" Visible="false" />
                    </td>
					<td>
                    
                          <div id="testImg">
                                            <img id="Img1" alt="" src="~/Images/loading/loading19.gif" style="height:20px;" runat="server" /><span
                                                style="font-family: Verdana; color: Red; font-weight: bold; ">Loading Please Wait...</span>
                           </div>
                    </td>
                </tr>
                 <tr>
                    <td height="20px">
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <asp:Label ID="lblSelect" Text="Select the Fieldforce" ForeColor="Red" Font-Size="Large"
                            runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="center" colspan="2">
                        <asp:GridView ID="grdMgrAllowance" Width="50%" runat="server" AutoGenerateColumns="false" OnRowDataBound="grdWTAllowance_RowDataBound"
                            BorderStyle="Solid" CssClass="mGrid" AlternatingRowStyle-CssClass="alt" GridLines="None">
                            <Columns>
                                <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="7%">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSNo" runat="server" Text='<%# ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Fieldforce" HeaderStyle-Width="50%" ItemStyle-HorizontalAlign="Left">
                                    <ItemTemplate>
                                        <asp:Label font-size="9pt" font-name="Lucida Console"  ID="lblField_Name" runat="server" Text='<%# Eval("sf_name")%>'></asp:Label>
                                        <asp:HiddenField runat="server" ID="hidcode" Value='<%# Eval("sf_code")%>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Allowance Type" ItemStyle-HorizontalAlign="Center"
                                    HeaderStyle-Width="10%">    
                                    <ItemTemplate>
                                        <asp:DropDownList ID="Territory_Type" Width="200px" runat="server" SkinID="ddlRequired">
                                            <asp:ListItem Text="--Select--" Value="0"></asp:ListItem>
                                           <%-- <asp:ListItem Text="HQ" Value="HQ"></asp:ListItem>
                                            <asp:ListItem Text="EX" Value="EX"></asp:ListItem>--%>
                                            <asp:ListItem Text="OS" Value="OS"></asp:ListItem>
                                            <asp:ListItem Text="ACTUAL" Value="ACT"></asp:ListItem>
                                            <asp:ListItem Text="EX" Value="EX"></asp:ListItem>
                                            <%--<asp:ListItem Text="MANUAL" Value="MAN"></asp:ListItem>--%>
                                            
                                         </asp:DropDownList>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                  <asp:TemplateField HeaderText="Distance One Way (MGR HQ-MR HQ)" ItemStyle-HorizontalAlign="Center" Visible="false"
                                    HeaderStyle-Width="10%">    
                                    <ItemTemplate>
                                       <asp:TextBox ID="txtdist" runat="server" Width="50px" CssClass="Dist" Text='<%# Bind("Dist") %>'></asp:TextBox>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                </Columns>
                            <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                    VerticalAlign="Middle" />
                        </asp:GridView>
                    </td>
                </tr>
                <tr>
                <td></td>
                </tr>
                <tr>
                <td Height="13"></td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <asp:Button ID="btnSave" Text="Save" Width="70px" CssClass="BUTTON" runat="server"
                            OnClick="btnSave_Click" />
                    </td>
                </tr>
               
            
            </table>
        </center>
           <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../Images/loader.gif" alt="" />
        </div>
    </div>
   
    </form>
</body>
                              
</html>
