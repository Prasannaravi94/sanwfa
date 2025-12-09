<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Leave_Setup.aspx.cs" Inherits="MasterFiles_Options_Leave_Setup" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Leave Setup</title>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />

                <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
      <link href="../../JScript/DateJs/AlertCSS.css" rel="stylesheet" type="text/css" />
    <script src="../../JScript/DateJs/ValidationAlertJs.js" type="text/javascript"></script>

<script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
<script type="text/javascript">
    $(function () {
        
        $("#tblCustomers [id*=chkleave]").click(function ()
        {
            if ($(this).is(":checked")) {
                $("#tblCustomers [id*=chkdefault]").removeAttr("checked");
            }
        });
        $("#tblCustomers [id*=chkdefault]").click(function ()
        {

            if ($(this).is(":checked")) {
                $("#tblCustomers [id*=chkleave]").removeAttr("checked");
            }
        });
    });
</script>

    
       <script type="text/javascript">
    function isAlpha(event) {
    var keyCode = event.keyCode ? event.keyCode : event.which;
    var keyChar = String.fromCharCode(keyCode);

    // Allow only alphabets (a-z, A-Z) and optionally space
    var regex = /^[a-zA-Z\s]*$/;

    if (!regex.test(keyChar) && keyCode != 8 && keyCode != 32) {  // Allow Backspace (8) and Space (32)
        event.preventDefault();
    }
}
</script>
  <script type="text/javascript">
    function validatePastedText(event, textbox) {
    setTimeout(function () {
        // Get the pasted value
        var pastedValue = textbox.value;

        // Remove numbers and special characters (keep only alphabets and spaces)
        var cleanedValue = pastedValue.replace(/[^a-zA-Z\s]/g, '');

        // Update the textbox with the cleaned value
        textbox.value = cleanedValue;
    }, 1);
}
</script>
    <style>
          .box{
  
    border:3px solid #5f9ea0;
    border-radius:5px;
    background:#FFFFFF;
}
        </style>

</head>
<body>
    <form id="form1" runat="server">
    <div>
           <ucl:Menu ID="menu1" runat="server" />
        
        <br/>
    <center>
        <table ><tr><td>
            <table border="1px" class="box" >
                <tr><td>
            <center>
                <asp:Label ID="hd" runat="server" Text="SetUp" ForeColor="BlueViolet" Font-Bold="true"></asp:Label>
                </center>
        <table id="tblentitle" runat="server" visible="false">
            <tr><td style="width:50px"></td><td>
                <asp:label ID="lbllve" runat="server" Text="As Per Leave Entitlement" Font-Bold="true" ForeColor="Brown"></asp:label>
               </td>
                <td>
                     <asp:RadioButtonList ID="rdomandt" runat="server" RepeatDirection="Horizontal" Font-Bold="true">
                                    <asp:ListItem Value="Y">Yes</asp:ListItem>
                                    <asp:ListItem Value="N" Selected="True">No</asp:ListItem>
                                </asp:RadioButtonList>
                    </td>
                </tr>
            </table>
        </center>
        <br/>
        <center>
            <table>
                <tr><td align="left">
                    <asp:Label ID="head" runat="server" Text="Leave Type Requirement:-" Font-Bold="true"></asp:Label>
                    </td></tr>
                </table>
            </center>
        <center>
            <table id="tblCustomers" border="0" cellpadding="0" cellspacing="0">
                <tr>
                    <td align="left">
           
                      <table id="tblSecSale" border="1px solid" cellpadding="5" cellspacing="5" style="border-collapse: collapse;
                    border-width: 1; padding-right: 30px; background-color:white; width: 100%" class="tblSecSaleCss" >
                    <tr class="rpttr">
                        <td id="tdSNo" runat="server" style="background-color: #1d8681; color: white; border: 1px solid black;
                            text-align: center;" width="45px">
                            S.No
                        </td>
                        <td id="tdPName" runat="server" style="background-color: #1d8681; color: White; border: 1px solid black;
                            text-align: center" width="150px">
                           Type
                        </td>
                       
                        <asp:Repeater ID="rptleavetypeHeader" runat="server">
                            <ItemTemplate>
                                <td id="tdMainHdrSecVal" runat="server" align="center" style="background-color: #1d8681;
                                    color: White; width: 100px; border: 1px solid black">
                                    <asp:Literal ID="litSfName" Text='<%#Eval("Leave_SName") %>' runat="server"></asp:Literal>
                                    <br />
                                </td>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tr>
                    <tr>
                        <asp:Repeater ID="rpttype" runat="server">
                            <ItemTemplate>
                                <tr class="rpttr">

                                   <td id="tdlcode" runat="server" align="left" style="border: 1px solid black;">
                                    <%#Container.ItemIndex+1 %>
                                        <div style="font-size: 12px; font-family: Calibri">
                                       <%--     <asp:Literal ID="litsno" runat="server" Text='<%#Eval("slno") %>'></asp:Literal>--%>
                                           
                                            <asp:HiddenField ID="hidleave_Code" runat="server" Value='<%#Eval("value") %>' />
                                            <%-- <asp:HiddenField ID="hidPDesc" runat="server" Value='<%#Eval("Product_Description") %>' />--%>
                                        </div>
                                    </td>
                            
                                    <td id="tdlname" runat="server" align="left" style="border: 1px solid black;">
                                         <div style="font-size: 12px; font-family: Calibri">
                                       <%--     <asp:Literal ID="litsno" runat="server" Text='<%#Eval("slno") %>'></asp:Literal>--%>
                                            <asp:Label ID="litcatname" Text='<%#Eval("category") %>' runat="server"></asp:Label>
                                            <%-- <asp:HiddenField ID="hidPDesc" runat="server" Value='<%#Eval("Product_Description") %>' />--%>
                                        </div>
                                       <%-- <div style="font-size: 12px; font-family: Calibri">
                                            <asp:Label ID="litpname" Text='<%#Eval("category") %>' runat="server"></asp:Label>
                                        </div>--%>
                                    </td>
                                    <td id="tdlshnme" runat="server" align="left" style="border: 1px solid black;" visible="false">
                                    <%#Container.ItemIndex+1 %>
                                        <div style="font-size: 12px; font-family: Calibri">
                                       <%--     <asp:Literal ID="litsno" runat="server" Text='<%#Eval("slno") %>'></asp:Literal>--%>
                                            <asp:HiddenField ID="hdnshtnme" runat="server" Value='<%#Eval("shtnme") %>' />
                                            <%-- <asp:HiddenField ID="hidPDesc" runat="server" Value='<%#Eval("Product_Description") %>' />--%>
                                        </div>
                                    </td>
                                  
                                    <asp:Repeater ID="rptDetSecSale" runat="server" >
                                        <ItemTemplate>
                                            <td id="tdSecQty" runat="server" style="border: 1px solid black; height: 30;" align="center"
                                                valign="middle" class="DetSecSale">
                                                <asp:CheckBox ID="chkleave" runat="server"></asp:CheckBox>
                                                    
                                            <asp:HiddenField ID="hidlvecode" runat="server" EnableViewState="true"  Value='<%#Eval("Leave_code") %>' />
                                                <asp:HiddenField ID="hidlvename" Value='<%#Eval("Leave_Name") %>' EnableViewState="true"  runat="server" />
                                            </td>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                        <asp:HiddenField ID="hidprdcnt" runat="server" />
                        <asp:HiddenField ID="hidSfCnt" runat="server" />
                    </tr>
                         
                </table>
             
            </center>
       
       </td></tr>
        <tr>
            <td>
                <center>
                <table>
                    <tr><td>
                 Default
            <asp:CheckBox ID="chkdefault" runat="server"></asp:CheckBox>
</td></tr></table></center>
                </td></tr>
        </table>
      
          <br /><br/>
        <center>
                <asp:Button ID="btnSubmit" runat="server" Text="Save" Width="90px" Height="25px" 
                    BackColor="LightBlue" OnClick="btnSave_Click" />
            </center>
          </td>
        </tr></table></td>
        <td width="70px">
            
            </td>
     
        <td style="vertical-align:top;">
            <table border="1" class="box"><tr><td>
            <table>
                 <center>
                <asp:Label ID="Label1" runat="server" Text="Type" ForeColor="BlueViolet" Font-Bold="true"></asp:Label>
                </center>
              
            </table>
                 <center >
            <table width="100%" align="center">
            
              <tr >
                  <td colspan="2" align="center">
                        <asp:GridView ID="grdleave" runat="server" Width="20%" HorizontalAlign="Center" 
                        AutoGenerateColumns="false"  GridLines="None"  ShowFooter="True"  OnRowCreated="grdleave_RowCreated"  OnSelectedIndexChanging="grdleave_SelectedIndexChanging"
                        CssClass="mGrid" PagerStyle-CssClass="pgr" OnRowCommand="grdleave_RowCommand" >
                        <HeaderStyle Font-Bold="false" />
                        <PagerStyle CssClass ="pgr" />
                        <SelectedRowStyle BackColor="BurlyWood" />
                        <AlternatingRowStyle CssClass="alt" />
                        
                           <Columns>
                          
                              <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Left" HeaderStyle-Width="5%">
                                 <ItemTemplate >
                                   <asp:Label ID="lblSNo" runat="server" Text ='<%# (grdleave.PageIndex * grdleave.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>    
                                 </ItemTemplate>
                              </asp:TemplateField>
                                  <asp:TemplateField HeaderText ="Leave_code" Visible="false" >
                                 <ItemTemplate >
                                    <asp:Label ID="lblcode" runat="server" Text='<%#Eval("Leave_code")%>'></asp:Label>
                                 </ItemTemplate>
                              
                              </asp:TemplateField>

                              <asp:TemplateField HeaderText="Short Name" ItemStyle-HorizontalAlign="Left" HeaderStyle-Width="8%">
                                 <ItemTemplate>
                                   <asp:TextBox ID="txtlve_Sname" onkeypress="return isAlpha(event);" onpaste="validatePastedText(event, this)"  runat="server" MaxLength="3"  SkinID="TxtBxNumOnly" Width="120px" Text='<%# Bind("Leave_SName") %>'></asp:TextBox>  
                                 </ItemTemplate>
                                 <FooterTemplate>
                               <asp:TextBox ID="txt_SName" runat="server" SkinID="TxtBxNumOnly" onkeypress="return isAlpha(event);" onpaste="validatePastedText(event, this)"  MaxLength="3"  Width="120px" align="left"></asp:TextBox>
                             </FooterTemplate>
                              </asp:TemplateField>
                               <asp:TemplateField HeaderText="Name" ItemStyle-HorizontalAlign="Left" HeaderStyle-Width="8%">
                                 <ItemTemplate >
                                   <asp:TextBox ID="txtlve_name" onkeypress="return isAlpha(event);" onpaste="validatePastedText(event, this)"  runat="server" MaxLength="25"   SkinID="TxtBxNumOnly" Width="120px" Text='<%# Bind("Leave_Name") %>'></asp:TextBox>  
                                 </ItemTemplate>
                                 <FooterTemplate>
                               <asp:TextBox ID="txt_Name" runat="server" SkinID="TxtBxNumOnly" onkeypress="return isAlpha(event);" onpaste="validatePastedText(event, this)"  MaxLength="25" Width="120px" align="left"></asp:TextBox>
                             </FooterTemplate>
                              </asp:TemplateField>
                             <asp:TemplateField HeaderText="More" HeaderStyle-Width="40px">
                             <FooterTemplate>
                             <asp:Button ID="btnadd" runat="server" CssClass="BUTTON" CausesValidation ="true"  Width="60px" Height="25px" CommandName="Select"  Text="Add" OnClientClick="" />
                             <%--<asp:LinkButton ID="LkB1" runat="server" CommandName="Select">Add Folder</asp:LinkButton>--%>
                              </FooterTemplate>
                              </asp:TemplateField>
                               <asp:TemplateField HeaderText="Deactivate/Reactivate" ItemStyle-HorizontalAlign="Center">
                                <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                </ControlStyle>
                                <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                <ItemTemplate>
                                <%--<asp:Button ID="btnDelete" runat ="server" CssClass="BUTTON" Width="50px" Height="20px" CommandArgument='<%# Eval("Move_MailFolder_Id") %>' CommandName ="Delete" Text="Delete" OnClientClick="return confirm('Do you want to Delete the Folder Name');" />--%>
                                   
                                   <%-- <asp:LinkButton ID="lnkbutDeactivate" runat="server" CommandArgument='<%# Eval("Leave_code") %>'
                                        CommandName="Deactivate" OnClientClick="return confirm('Do you want to Deactivate the Leave');">Deactivate
                                    </asp:LinkButton>--%>
                                       <asp:LinkButton ID="lnkbutDeactivate" runat="server" CommandArgument='<%# Eval("Leave_code") %>' CommandName="ToggleStatus"
                                                                OnClientClick='<%# GetClientClickConfirmation(Eval("Active_Flag")) %>'>
                                                             <%# Eval("Active_Flag") != null && Eval("Active_Flag").ToString() == "0" ?  "Deactivate" : "<span style=\"color: red;\">Reactivate</span>" %>
                                                            </asp:LinkButton>
                              </ItemTemplate>
                              </asp:TemplateField>
                           </Columns>
                         <%--<EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />--%>                              
                                <EmptyDataTemplate>
                                                    <tr>
                                                        <th scope="col">S.No</th>
                                                        <th scope="col">Short Name</th>
                                                        <th scope="col">Name</th>
                                                        <th>More</th>
                                                        <th>Deactivate</th>
                                                    </tr>
                                                    <tr>
                                                        <td></td>
                                                        <td>
                                                            <asp:TextBox ID="txt_SName" runat="server" CssClass="input" MaxLength="3" onkeypress="return isAlpha(event);"  onpaste="validatePastedText(event, this)"   align="left"></asp:TextBox>

                                                        </td>
                                                        <td>
                                                            <asp:TextBox ID="txt_Name" runat="server" CssClass="input" onkeypress="return isAlpha(event);" onpaste="validatePastedText(event, this)"  MaxLength="25"  align="left"></asp:TextBox>
                                                        </td>
                                                        <td>
                                                            <asp:Button ID="btnadd" runat="server" CssClass="savebutton" CausesValidation="true" Width="60px" Height="25px" CommandName="Select" Text="Add" OnClientClick="" />
                                                        </td>
                                                        <td></td>
                                                    </tr>
                                                </EmptyDataTemplate>
                        </asp:GridView>  
                          
                  </td>
              </tr>
            
            </table>
          
            <br />
            <br />          

              <asp:Button ID="btnUpdate" runat="server" CssClass="BUTTON" Width="70px" Height="25px" Text="Save" OnClick="btnUpdate_Click" />

         
         </center>
        </td>
        </td></tr></table>
        </tr></table>

    </div>
    </form>
</body>
</html>
