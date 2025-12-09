<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Sample_Input_Acknowledge.aspx.cs" Inherits="MasterFiles_MR_Sample_Input_Acknowledge" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Sample Acknowledgement</title>
     <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
     <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript">
        function Validate() { 
            // Reference the GridView
            var gv = document.getElementById("<%= grdsample.ClientID %>");
            var rowCount = gv.rows.length;

            // Loop through GridView rows (starting from 1 to skip header)
            for (var i = 1; i < rowCount; i++) {
                var row = gv.rows[i];

                // Get all inputs, spans, and textareas in the row
                var inputs = row.getElementsByTagName('input');
                var spans = row.getElementsByTagName('span');
                var areas = row.getElementsByTagName('textarea');

                // Safety checks
                if (inputs.length === 0 || spans.length < 3) continue;

                // Parse the input and label values safely
                var receivedQty = parseInt(inputs[0].value) || 0;
                var despatchedQty = parseInt(spans[3].innerText || spans[3].textContent) || 0;

                if (receivedQty > despatchedQty) {
                    alert('Not possible to enter more than Despatched Qty');
                    inputs[0].focus();
                    return false;
                }

                //if (receivedQty !== despatchedQty) {
                //    if (areas.length === 0 || areas[0].value.trim() === "") {
                //        alert('Please enter remarks if quantity differs from despatched quantity.');
                //        areas[0].focus();
                //        return false;
                //    }
                //}
            }

            return true; // All good
        }

    </script> 
</head>
<body>
    <form id="form1" runat="server">
          <div id="Divid" runat="server">
            </div>
        <br/>
        <center>
            <asp:Label ID="lblhead" runat="server" Text="Sample/Input Acknowledgement" ForeColor="Brown" Font-Size="Large" Font-Bold="true"></asp:Label>
            </center>
        <br/>
        <table align="right">

            <tr>
                
                <td align="right">
                    <asp:Button ID="btnHome" runat="server" Width="150px" Height="30px" CssClass="roundCorner" ForeColor="White" BackColor="Green" Text="Direct to Home Page"  OnClick="btngohome_click"/>&nbsp;
                   
                <asp:Button ID="btnLogout" runat="server" Width="90px" Height="30px" CssClass="roundCorner"
                        Text="Logout" OnClick="btnLogout_Click" BackColor="Red" ForeColor="White" />
                     </td>
                </tr>
        </table>
        <br/><br/>
    <div>
        <center>
            <table>
                <tr>
                    <td>
                        <u><asp:Label ID="lblsample" runat="server" Text="SAMPLE ACKNOWLEDGEMENT" ForeColor="SaddleBrown" Font-Bold="true"></asp:Label></u>&nbsp;
                        <asp:label ID="lblmonth" runat="server" Text="" ForeColor="SaddleBrown" Font-Bold="true"></asp:label> 
                        <asp:label ID="lblYear" runat="server" Text="" ForeColor="SaddleBrown" Font-Bold="true" Visible="false"></asp:label> 
                    </td>
                </tr>
                </table>
            </center><br/>
        <center>
            <table width="70%">
                <tr>
                    <td >
                        <asp:GridView ID="grdsample" runat="server" AutoGenerateColumns="false" CssClass="mGrid" EmptyDataText="No Records Found" width="100%">
                          <Columns>
                           <asp:TemplateField HeaderText="S.No">
                                <ControlStyle Width="90%"></ControlStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text='<%# (grdsample.PageIndex * grdsample.PageSize) + ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                              <asp:TemplateField HeaderText="sl No" Visible="false">
                                <ItemTemplate>
                                    <asp:Label ID="lblslno" runat="server" Text='<%#Eval("Sl_No") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Product code" Visible="false">
                                <ItemTemplate>
                                    <asp:Label ID="lblprdtcode" runat="server" Text='<%#Eval("Product_Code_SlNo") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Product Name">
                                <ItemTemplate>
                                    <asp:Label ID="lblprdtname" runat="server" Text='<%#Eval("Product_Detail_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Pack">
                                <ItemTemplate>
                                    <asp:Label ID="lblpack" runat="server" Text='<%#Eval("Product_Sale_Unit") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Despatch Qty">
                                <ItemTemplate>
                                    <asp:Label ID="lbldespatch" runat="server" Text='<%#Eval("Despatch_Actual_qty") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Actual Reced.Qty">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtreceivedqty" runat="server" Text='<%#Eval("Despatch_Actual_qty") %>' Width="50px" MaxLength="3"></asp:TextBox>
                                    </ItemTemplate>
                                </asp:TemplateField>
                               <asp:TemplateField HeaderText="ReMarks">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtremarks" runat="server" Text='' Width="50px" MaxLength="250"></asp:TextBox>
                                    </ItemTemplate>
                                </asp:TemplateField>

                              </Columns>
                             <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                            BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                            VerticalAlign="Middle"/>
                        </asp:GridView>
                    </td>
                  </tr>
                </table>
            <asp:RadioButtonList ID="rdoyesNo" AutoPostBack="true" runat="server"   
                                     RepeatDirection="Horizontal"  Width="200px" Height="40px" 
                                     onselectedindexchanged="rdoyesNo_SelectedIndexChanged" >
                                    <asp:ListItem ID="Green" Value="1">Yes</asp:ListItem>
                                    <asp:ListItem ID="Red"   Value="2">No</asp:ListItem>
                                   
                                </asp:RadioButtonList>
        </center>
        <br />
        <br/><br/>
        <center>
        <div>
            <asp:Button ID="btnsavesample" runat="server" Text="Save" Width="60px"  BackColor="LightBlue" OnClientClick="return Validate()" OnClick="btnsavesample_click"/>
            </div>
    </center>
        <br/>
       

    </div>
    </form>
</body>
</html>
