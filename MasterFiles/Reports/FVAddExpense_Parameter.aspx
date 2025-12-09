<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FVAddExpense_Parameter.aspx.cs"
    Inherits="MasterFiles_FVAddExpense_Parameter" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Fixed / Variable Expense</title>
    <link type="text/css" rel="Stylesheet" href="../css/style.css" />
    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    
</head>
<body>
    <script type="text/javascript">
        $(document).ready(function () {
            $('#btnSave').click(function () {
                if ($("#txtParameter").val() == "") {
                    alert("Enter Parameter Name.");
                    $('#txtParameter').focus();
                    return false;
                }
                if ($("#txtFixedAmount").val() == "") {
                    alert("Enter Fixed amount.");
                    $('#txtFixedAmount').focus();
                    return false;
                }
                var multiple = $('#<%=ddlExpenseType.ClientID%> :selected').text();
                if (multiple == "--Select--") { alert("Select Expense Type."); $('#ddlExpenseType').focus(); return false; }
              

            });
        });
    </script>
    <script type="text/javascript">

        $(function () {

            $("[id*=ChkD]").bind("click", function () {

                if ($(this).is(":checked")) {

                    $("[id*=chkboxDesig] input").attr("checked", "checked");

                } else {

                    $("[id*=chkboxDesig] input").removeAttr("checked");

                }

            });

            $("[id*=chkboxDesig] input").bind("click", function () {

                if ($("[id*=chkboxDesig] input:checked").length == $("[id*=chkboxDesig] input").length) {

                    $("[id*=ChkD]").attr("checked", "checked");

                }
                else 
                {
                 $("[id*=ChkD]").removeAttr("checked");

                }

            });


     });


     function checkAll(objRef) {
         var GridView = objRef.parentNode.parentNode.parentNode;
         var inputList = GridView.getElementsByTagName("input");
         for (var i = 0; i < inputList.length; i++) {

             var row = inputList[i].parentNode.parentNode;
             if (inputList[i].type == "checkbox" && objRef != inputList[i]) {
                 if (objRef.checked) {

                     inputList[i].checked = true;
                 }
                 else {

                     inputList[i].checked = false;
                 }
             }
         }
     }


    

     function validateCheckBoxes() {
         var isValid = false;
         var gridView = document.getElementById('<%= grdDesig.ClientID %>');
         for (var i = 1; i < gridView.rows.length; i++) {
             var inputs = gridView.rows[i].getElementsByTagName('input');
             if (inputs != null && inputs[0] != null) {
                 if (inputs[0].type == "checkbox") {
                     if (inputs[0].checked) {
                         isValid = true;
                         return true;
                     }
                 }
             }
         }
         alert("Please select atleast one Designation");
         return false;
     }
    </script>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
        <br />
        <center>
         <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
            <table border="0" cellpadding="3" cellspacing="3" id="tblStateDtls" align="center"
                style="width: 24%">
                
                        <tr>
                            <td align="left">
                                <asp:Label ID="lblParameter" runat="server" SkinID="lblMand" Width="100px" Height="18px"><span style="Color:Red">*</span>Parameter</asp:Label>
                            </td>
                            <td align="left">
                                <asp:TextBox ID="txtParameter" runat="server" SkinID="MandTxtBox" Width="180px" onfocus="this.style.backgroundColor='#E0EE9D'"
                                    onblur="this.style.backgroundColor='White'" TabIndex="1" MaxLength="50">
                                </asp:TextBox>
                            </td>
                        </tr>
               
                        <tr>
                            <td align="left">
                                <asp:Label ID="lblExpenseType" runat="server" SkinID="lblMand" Height="19px" Width="100px"><span style="Color:Red">*</span>Expense Type</asp:Label>
                            </td>
                            <td align="left">
                                <asp:DropDownList ID="ddlExpenseType" runat="server" AutoPostBack="true" Width="120px"
                                    SkinID="ddlRequired" OnSelectedIndexChanged="OnSelectedIndex_ddlExpenseType">
                                    <asp:ListItem Text="--Select--" Value="0"></asp:ListItem>
                                    <asp:ListItem Text="Fixed" Value="F"></asp:ListItem>
                                    <asp:ListItem Text="Variable" Value="V"></asp:ListItem>
                                    <asp:ListItem Text="Variable with Limit" Value="L"></asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                  
                      
                       </table>
            <table border="1" cellpadding="5" cellspacing="5" >
                      <tr>
                    <td rowspan="" align="center">
                        <asp:Label ID="lblTitle_designDtls" runat="server" Width="210px" Text="Select the Designation"
                            TabIndex="8" BorderColor="#E0E0E0" BorderStyle="None" Font-Bold="True" Font-Underline="true" Font-Names="Verdana"
                            Font-Size="12px" ForeColor="#8A2EE6" ></asp:Label>
                    </td>
                </tr>                         
                <tr>
                    <td rowspan="" align="center">
                      <asp:GridView ID="grdDesig" runat="server" Width="85%" HorizontalAlign="Center" EmptyDataText="No Records Found"
                            AutoGenerateColumns="false" GridLines="None" CssClass="mGridImg" AlternatingRowStyle-CssClass="alt" OnRowDataBound="grdDesig_RowDataBound" >
                            <HeaderStyle Font-Bold="False" />
                            <SelectedRowStyle BackColor="BurlyWood" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center">
                                    <HeaderTemplate>
                                        <asp:CheckBox ID="chkAll" runat="server" Text=" Select All" onclick="checkAll(this);" />
                                    </HeaderTemplate>
                                       <ItemTemplate>                       
                                     <asp:CheckBox ID="chkDesig" runat="server" />                                 
                                  </ItemTemplate>
                                </asp:TemplateField>
                               
                                <asp:TemplateField HeaderText="desig Code" Visible="false">
                                    <ItemTemplate>
                                        <asp:Label ID="lblDesigCode" runat="server" Text='<%#Eval("Desig_code")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField  HeaderText="Designation Name" ItemStyle-HorizontalAlign="Left" 
                                    HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblDesigName" runat="server" Text='<%#Eval("designation_short_name")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Variable Limit" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                <asp:TextBox ID="txtFixedAmt" runat="server" Visible="false" Text='' Width="50px"></asp:TextBox>
                                </ItemTemplate>
                                   </asp:TemplateField>
                                         
                            </Columns>
                             <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                        </asp:GridView>
                    </td>
                    
                </tr>
            </table>
              </ContentTemplate>
                </asp:UpdatePanel>
                <br />
                <center>  
                        <asp:Button ID="btnSave" runat="server" Text="Save" size="30%" Width="5%" Height='30px' CssClass="BUTTON" OnClientClick="return validateCheckBoxes()" OnClick="btnSave_Click" />

                </center>
        </center>
        
    </div>
    </form>
</body>
</html>
