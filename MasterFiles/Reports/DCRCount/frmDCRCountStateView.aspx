<%@ Page Language="C#" AutoEventWireup="true" CodeFile="frmDCRCountStateView.aspx.cs" Inherits="MasterFiles_Reports_DCRCount_frmDCRCountStateView" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ Register Src="~/UserControl/pnlMenu.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src ="~/UserControl/MGR_Menu.ascx" TagName ="Menu1" TagPrefix="ucl" %>
<%@ Register Src ="~/UserControl/MR_Menu.ascx" TagName ="Menu2" TagPrefix="ucl" %>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DCR Count State Wise</title>
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
     <div>
               
        <div id="Divid" runat="server"></div>
           
        </div>
        <br />
        <center>
            <table>
                <tr>
                    <td id="lblDiv" align="left" class="stylespc" width="120px" runat="server">
                        <asp:Label ID="lblDivision"  runat="server" Text="Division Name " SkinID="lblMand"></asp:Label>
                    </td>
                    <td id="ddlDiv" align="left" class="stylespc" runat="server">
                        <asp:DropDownList ID="ddlDivision" runat="server" SkinID="ddlRequired"
                            >
                        </asp:DropDownList>
                    </td>
                </tr>
                
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblMoth" runat="server" Text="Month" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlMonth" runat="server" SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Jan"></asp:ListItem>
                            <asp:ListItem Value="2" Text="Feb"></asp:ListItem>
                            <asp:ListItem Value="3" Text="Mar"></asp:ListItem>
                            <asp:ListItem Value="4" Text="Apr"></asp:ListItem>
                            <asp:ListItem Value="5" Text="May"></asp:ListItem>
                            <asp:ListItem Value="6" Text="Jun"></asp:ListItem>
                            <asp:ListItem Value="7" Text="Jul"></asp:ListItem>
                            <asp:ListItem Value="8" Text="Aug"></asp:ListItem>
                            <asp:ListItem Value="9" Text="Sep"></asp:ListItem>
                            <asp:ListItem Value="10" Text="Oct"></asp:ListItem>
                            <asp:ListItem Value="11" Text="Nov"></asp:ListItem>
                            <asp:ListItem Value="12" Text="Dec"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblYear" runat="server" Text="To Year" SkinID="lblMand"></asp:Label>
                        <span style="margin-left: 14px"></span>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlYear" runat="server" Width="80px" SkinID="ddlRequired">
                            <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblWOVacant"  Text="With Vacants" runat="server" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:CheckBox ID="chkWOVacant"   runat="server" />
                    </td>
                </tr>  
            </table>
            <br />
              <asp:Button ID="btnSubmit" runat="server" Width="70px" Height="25px" Text="View"
                CssClass="btnnew" onclick="btnSubmit_Click"  />

                <br />
                <br />
                <asp:Label ID="lblHead" runat="server" style="text-decoration:underline;font-weight:bold;font-family:Verdana" SkinID="lblMand">
                </asp:Label>
                <br />
                <br />

                 <asp:GridView ID="GvDcrCount" runat="server" AutoGenerateColumns="false" Width="40%" ShowFooter="true"
                  CssClass="mGrid" OnRowDataBound="grdExpense_RowDataBound">
                    <HeaderStyle BorderWidth="1" Font-Names="Verdana" Font-Size="8pt" />
                    <RowStyle BorderWidth="1" Font-Names="Verdana" Font-Size="8pt" Wrap="false" />
                    <Columns>
                        <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="20"
                            HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="20"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="State Code" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="40"
                            HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White" Visible="false">
                            <ControlStyle Width="40"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblStateCode" ForeColor="Red" runat="server" Text='<%# Bind("state_code") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Vacant" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="40"
                            HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White" Visible="false">
                            <ControlStyle Width="40"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblVacant" ForeColor="Red" runat="server"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>                          

                        <asp:TemplateField HeaderText="State Name" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="40"
                             HeaderStyle-CssClass="" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="40"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblStateName" runat="server"  Text='<%# Bind("statename") %>'></asp:Label>
                            </ItemTemplate>
                            <FooterTemplate>
                                        <asp:Label ID="lblTotal" style="color:Red;font-weight:bold" runat="server" Text="Total"></asp:Label>
                                        </FooterTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Tour Month" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="40"
                             HeaderStyle-CssClass="" Visible="false" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="40"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblMonth" runat="server"  Text='<%# Bind("IMonth") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                         <asp:TemplateField HeaderText="Tour Year" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="40"
                             HeaderStyle-CssClass="" Visible="false" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="40"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblYear" runat="server"  Text='<%# Bind("IYear") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>   
                        <asp:TemplateField HeaderText="DivCode" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="40"
                             HeaderStyle-CssClass="" Visible="false" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ControlStyle Width="40"></ControlStyle>
                            <ItemTemplate>
                                <asp:Label ID="lblDiv_Code" runat="server"  Text='<%# Bind("Div_Code") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField> 

                        <asp:TemplateField HeaderText="FieldForce Count"
                       ItemStyle-HorizontalAlign="Left" ItemStyle-Width="40"
                             HeaderStyle-CssClass="" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                            <ItemTemplate>                                
                                <asp:Label ID="lblFieldCount" runat="server" Text='<%# Eval("FieldForce_Count") %>'></asp:Label>                            
                            </ItemTemplate>
                            <FooterTemplate>
                                <asp:Label ID="FlblFieldCount" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                            </FooterTemplate>
                       </asp:TemplateField>
                                              
                       <asp:TemplateField HeaderText="DCR Count"
                       ItemStyle-HorizontalAlign="Left" ItemStyle-Width="40"
                             HeaderStyle-CssClass="" HeaderStyle-BackColor="#0097AC" HeaderStyle-ForeColor="White">
                         <ItemTemplate>
                          <asp:HyperLink ID="hypDCRCount" Target="_blank" runat="server" Text='<%# Eval("DCR_Count") %>' NavigateUrl='<%# String.Format("rptDCRCountStateView.aspx?state_code={0}&Month={1}&Year={2}&Div_Code={3}&Vacant={4}&StateName={5}",Eval("state_code"), Eval("IMonth"), Eval("IYear"),Eval("Div_Code"),Eval("Vacant"),Eval("statename")) %>'>
                          
                          </asp:HyperLink>
                         </ItemTemplate>
                           <FooterTemplate>
                                          <asp:Label ID="lblTotalCount" style="color:Red;font-weight:bold" runat="server"></asp:Label>
                                        </FooterTemplate>
                       </asp:TemplateField>
                    </Columns>
                </asp:GridView>
        </center>
        <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../../../Images/loader.gif" alt="" />
        </div>
    </form>
</body>
</html>
