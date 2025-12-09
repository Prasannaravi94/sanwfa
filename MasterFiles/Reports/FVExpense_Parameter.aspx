<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FVExpense_Parameter.aspx.cs"
    Inherits="MasterFiles_FVExpense_Parameter" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Fixed/Variable Expense</title>
    <link type="text/css" rel="Stylesheet" href="../css/style.css" />
<script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
     <script language="javascript" type="text/javascript">


         function cbmchng(e) {

             var Id = e.id;

             var select = e.id;
             //alert(this.value);

             var Data = [];

             Data = select.split('_');



             var txtLimitID = Data[0] + "_" + Data[1] + "_txtLimit";
             //alert(txtLimitID);
             var txtLimit1ID = Data[0] + "_" + Data[1] + "_txtLimit1";

             var tt = $("#" + Id).val();

             if (tt == 'L') {

                 $("#" + txtLimitID).css('display', 'block');
                 $("#" + txtLimit1ID).css('display', 'block');
                 //               
             }
             else {



                 $("#" + txtLimitID).css('display', 'none');
                 $("#" + txtLimit1ID).css('display', 'none');
                 $("#" + txtLimitID).val("");
                 $("#" + txtLimit1ID).val("");


             }
         }
          </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
        <br />
        <center>
        
       
        <table width="80%">
            <tr>
                <td style="width: 19.2%" />
               
                <td align="left" width="22%">
                    <asp:Button ID="btnNew" runat="server" CssClass="BUTTON" Width="60px" Height="25px"
                        Text="Add" OnClick="btnNew_Click" />
                </td>
                <td align="left" style="margin-left: 75%">
                  <span runat="server" id="levelset" style="font-weight:bold; text-decoration:underline; border-style:none; font-family:Verdana; font-size:14px; border-color:#E0E0E0; color :#8A2EE6">Fixed/Variable Expense</span>
               
                   
                </td>
            </tr>
            <tr><td height="15px"></td></tr>
           
        </table>
        </center>
        
        <center>
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
        <table align="center" style="width: 60%">
            <tr>
                <td align="center">
                    <asp:GridView ID="grdFVeExpParameter" runat="server" Width="50%" HorizontalAlign="Center" RowStyle-Wrap="false"
                        OnRowUpdating="grdFVeExpParameter_RowUpdating" OnRowEditing="grdFVeExpParameter_RowEditing"
                        OnRowDeleting="grdFVeExpParameter_RowDeleting" EmptyDataText="No Records Found"
                        OnRowCreated="grdFVeExpParameter_RowCreated" OnRowDataBound="grdFVeExpParameter_RowDataBound"
                        OnRowCancelingEdit="grdFVeExpParameter_RowCancelingEdit" AutoGenerateColumns="false"
                        GridLines="None" CssClass="mGrid">
                        <Columns>
                            <asp:TemplateField HeaderText="S.No" HeaderStyle-ForeColor="white" ItemStyle-HorizontalAlign="Left"
                                HeaderStyle-Width="10px">
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Parameter Code" Visible="false">
                                <ItemTemplate>
                                    <asp:Label ID="lblExpParameter_Code" runat="server" Text='<%#Eval("Expense_Parameter_Code")%>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Parameter Name" HeaderStyle-ForeColor="white" ItemStyle-HorizontalAlign="Left" 
                                HeaderStyle-Width="140px">
                              
                                <ItemTemplate>
                                    <asp:Label ID="lblExpParameter_Name" runat="server" Text='<%# Bind("Expense_Parameter_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="Expense Type" HeaderStyle-ForeColor="white"
                                HeaderStyle-Width="90px">
                                <ItemTemplate>
                                    <asp:Label ID="lblExpenseType" runat="server" Text='<%# Bind("Param_type") %>'></asp:Label>
                                </ItemTemplate>
                               
                            </asp:TemplateField>
                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="Designation with Limit" HeaderStyle-ForeColor="white"
                                HeaderStyle-Width="90px">
                                <ItemTemplate>
                                    <asp:Label ID="lblExpenseType1" runat="server" Text='<%# Bind("Deisgnation") %>'></asp:Label>
                                </ItemTemplate>
                                
                            </asp:TemplateField>
                            
                             <asp:HyperLinkField HeaderText="Edit" Text="Edit" HeaderStyle-ForeColor="white" DataNavigateUrlFormatString="FVAddExpense_Parameter.aspx?Expense_Parameter_Code={0}"
                                DataNavigateUrlFields="Expense_Parameter_Code">
                                <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                </ControlStyle>
                                <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                        </asp:HyperLinkField>
                            <asp:TemplateField HeaderText="Delete" Visible="false" HeaderStyle-ForeColor="white" HeaderStyle-Width="50px">
                                <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                </ControlStyle>
                                <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                <ItemTemplate>
                                    <asp:LinkButton ID="lnkbutDel" runat="server" CommandArgument='<%# Eval("Expense_Parameter_Code") %>'
                                        CommandName="Delete" OnClientClick="return confirm('Do you want to delete the Designation');">Delete
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                            BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                            VerticalAlign="Middle" />
                    </asp:GridView>
                </td>
            </tr>
        </table>
         </ContentTemplate>
        </asp:UpdatePanel>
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
