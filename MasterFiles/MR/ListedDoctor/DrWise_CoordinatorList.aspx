<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DrWise_CoordinatorList.aspx.cs" Inherits="MasterFiles_MR_ListedDoctor_DrWise_CoordinatorList" %>


<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Dr Wise Coordinator List</title>

    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>

    <link type="text/css" rel="stylesheet" href="../css/style.css" />
    <link href="../css/Font-Awesome-4.7.0/css/font-awesome.css" rel="stylesheet" />
    <link type="text/css" rel="stylesheet" href="/css/style.css" />
    <script type="text/javascript" src="/JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="/JsFiles/jquery-1.10.1.js"></script>
      <style>
        .HeaderList {
            color: #8A2EE6 !important;
    font-family: Verdana !important;
    font-weight: bold !important;
    text-transform: capitalize !important;
    font-size: 14px !important;
    text-align: center !important;
    text-decoration:underline;
}
        
    </style>
    <script type="text/javascript">
        function RefreshUpdatePanel() {


            //function searchDdl(item) {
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
            //}

            function countItemsFound(num) {
                $("#para").empty();
                if ($txt.val().length) {
                    $("#para").html(num + " items found");
                }

            }
            //});
        }
    </script>
    <script type="text/javascript">
        $(document).ready(function () {
            $('#btnSubmit').click(function () {
            if ($("#txtInhouse_Dr_Name").val() == "") { alert("Enter Inhouse Dr Name."); $('#txtInhouse_Dr_Name').focus(); AddPanel(); return false; }
            //if ($("#txtMobile").val() == "") { alert("Enter Mobile Name."); $('#txtMobile').focus(); AddPanel(); return false; }
            //if ($("#txtEmailID").val() == "") { alert("Enter E-Mail ID."); $('#txtEmailID').focus(); AddPanel(); return false; }
            //if ($("#txtRemark").val() == "") { alert("Enter Remark"); $('#txtRemark').focus(); AddPanel(); return false; }
            if ($("#ddlSpec option:selected").val() == "0") { alert("select Speciality Name"); $('#ddlSpec').focus(); AddPanel(); return false; }
            if ($("#ddlSpltyCord option:selected").val() == "0") { alert("select Coordinator Name"); $('#ddlSpltyCord').focus(); AddPanel(); return false; }
            if ($("#txtEmailID").val() != "") {
                if (!(/^([a-zA-Z0-9_.-])+@(([a-zA-Z0-9-])+.)+([a-zA-Z0-9]{2,4})+$/).test($("#txtEmailID").val())) {
                    alert('Please provide a valid email address');
                    $('#txtEmailID').focus();
                    return false;
                    AddPanel();
                }
            }
            return true;
            
            });
            $('#btnEdit').click(function () {
                //if ($("#txtMobile").val() == "") { alert("Enter Mobile Name."); $('#txtMobile').focus(); AddPanel(); return false; }
                //if ($("#txtEmailID").val() == "") { alert("Enter E-Mail ID."); $('#txtEmailID').focus(); AddPanel(); return false; }
                //if ($("#txtRemark").val() == "") { alert("Enter Remark"); $('#txtRemark').focus(); AddPanel(); return false; }
                if ($("#ddlSpec option:selected").val() == "0") { alert("select Speciality Name"); $('#ddlSpec').focus(); AddPanel(); return false; }
                if ($("#ddlSpltyCord option:selected").val() == "0") { alert("select Coordinator Name"); $('#ddlSpltyCord').focus(); AddPanel(); return false; }
				if ($("#txtEmailID").val() != "") {
					if (!(/^([a-zA-Z0-9_.-])+@(([a-zA-Z0-9-])+.)+([a-zA-Z0-9]{2,4})+$/).test($("#txtEmailID").val())) {
						alert('Please provide a valid email address');
						$('#txtEmailID').focus();
						return false;
						AddPanel();
					}
				}
                return true;

            });
        });

    </script>
    <script type="text/javascript">
        function AddPanel() {
            setTimeout(function () {
                $('.modal').hide();
                $('.loading').hide();
                return true;
            }, 500);
        }

    </script>
<%--        <script type="text/javascript">
            $("#grdInhouse_Dr_Code > tbody > tr:nth-child(1) > th:nth-child(3) > a").click(function () {
                alert("The paragraph was clicked.");
            });
       </script>--%>
</head>
<body>
    <form id="form1" runat="server">
    <%--    <asp:UpdatePanel runat="server" ID="upnlWrngCreation">
            <ContentTemplate>--%>
                <div>
                    <ucl:Menu ID="menu1" runat="server" />
                    <center>
                    <span class="HeaderList">Dr Wise Coordinato<a href='DrWise_SpltyMaster.aspx' style="color: #8A2EE6;">r</a> Li<a href='DrWise_SpltyCordEdit.aspx' style="color: #8A2EE6;">s</a>t</span>
                        </center>
                    <br />
                    <table width="80%">
                        <tr>
                            <td style="width: 9.2%" />
                            <td>
                                <asp:Button ID="btnNew" runat="server" CssClass="BUTTON" Width="60px" Height="25px"
                                    Text="Add" OnClick="btnNew_Click" OnClientClick="AddPanel();" />&nbsp;
          
                            </td>
                            <td></td>
                        </tr>
                    </table>
                    <br />
                    <center>
                        <asp:Panel ID="pnlAddOrEdit" runat="server">
                            <table align="center">
                                <tr>
                                    <td align="left" class="stylespc">
                                        <asp:Label ID="lblHos_Seg_SName" runat="server" SkinID="lblMand"
                                            Height="19px" Width="150px"><span style="Color:Red">*</span>Inhouse Dr Name</asp:Label>
                                    </td>
                                    <td align="left" class="stylespc">
                                        <asp:TextBox ID="txtInhouse_Dr_Name" SkinID="MandTxtBox" TabIndex="1" onfocus="this.style.backgroundColor='#E0EE9D'"
                                            onblur="this.style.backgroundColor='White'" runat="server" Width="200px" MaxLength="120" onkeypress="AlphaNumeric_NoSpecialChars(event);">
                                        </asp:TextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="left" class="stylespc">
                                        <asp:Label ID="lblMobile" runat="server" SkinID="lblMand"
                                            Height="18px" Width="150px">Mobile</asp:Label>
                                    </td>
                                    <td align="left" class="stylespc">
                                        <asp:TextBox ID="txtMobile" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                                            onblur="this.style.backgroundColor='White'" TabIndex="2" runat="server" Width="200px"
                                            MaxLength="120" onkeypress='return event.charCode >= 48 && event.charCode <= 57'>
                                        </asp:TextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="left" class="stylespc">
                                        <asp:Label ID="lblEmailId" runat="server" SkinID="lblMand"
                                            Height="18px" Width="150px">E-Mail ID</asp:Label>
                                    </td>
                                    <td align="left" class="stylespc">
                                        <asp:TextBox ID="txtEmailID" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                                            onblur="this.style.backgroundColor='White'" TabIndex="2" runat="server" Width="200px"
                                            MaxLength="120">
                                        </asp:TextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="left" class="stylespc">
                                        <asp:Label ID="lblRemark" runat="server" SkinID="lblMand"
                                            Height="18px" Width="150px">Remark</asp:Label>
                                    </td>
                                    <td align="left" class="stylespc">
                                        <asp:TextBox ID="txtRemark" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                                            onblur="this.style.backgroundColor='White'" TabIndex="2" runat="server" Width="200px"
                                            MaxLength="120" TextMode="multiline" Rows="20" style="height:50px;">
                                        </asp:TextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="left" class="stylespc">
                                        <asp:Label ID="Label1" runat="server" SkinID="lblMand"
                                            Height="18px" Width="150px"><span style="Color:Red">*</span>Speciality Name</asp:Label>
                                    </td>
                                    <td class="stylespc">
                                        <asp:DropDownList ID="ddlSpec" runat="server" Width="210px" onfocus="this.style.backgroundColor='#E0EE9D'"
                                            onblur="this.style.backgroundColor='White'" Height="25px">
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="left" class="stylespc">
                                        <asp:Label ID="Label2" runat="server" SkinID="lblMand"
                                            Height="18px" Width="150px"><span style="Color:Red">*</span>Coordinate Name</asp:Label>
                                    </td>
                                    <td class="stylespc">
                                        <asp:DropDownList ID="ddlSpltyCord" runat="server" Width="210px" onfocus="this.style.backgroundColor='#E0EE9D'"
                                            onblur="this.style.backgroundColor='White'"  Height="25px">
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="2" align="center" style="padding-top: 5px;">
                                        <asp:Button ID="btnSubmit" runat="server" TabIndex="3" CssClass="BUTTON" Width="60px" Height="25px" Text="Save" OnClick="btnSubmit_Click" OnClientClick="SavePanel();" />
                                                <asp:Button ID="btnEdit" runat="server" TabIndex="3" CssClass="BUTTON" Width="60px" Height="25px" Text="Edit" OnClick="btnEdit_Click" />
                                    </td>
                                    <td></td>
                                </tr>
                            </table>
                            <br />
                            <asp:Label ID="lblMsg" runat="server"></asp:Label>
                        </asp:Panel>
                    </center>
                    <table align="center" style="width: 100%">
                        <tbody>
                            <tr>
                                <td colspan="2" align="center">
                                    <%--    <asp:GridView ID="grdInhouse_Dr_Code" runat="server" Width="85%" HorizontalAlign="Center"
                                    AutoGenerateColumns="false" AllowPaging="True" PageSize="50" OnRowUpdating="grdInhouse_Dr_Code_RowUpdating"
                                    OnRowEditing="grdInhouse_Dr_Code_RowEditing" OnRowDeleting="grdInhouse_Dr_Code_RowDeleting" EmptyDataText="No Records Found"
                                    OnPageIndexChanging="grdInhouse_Dr_Code_PageIndexChanging" OnRowCreated="grdInhouse_Dr_Code_RowCreated"
                                    OnRowCancelingEdit="grdInhouse_Dr_Code_RowCancelingEdit" OnRowCommand="grdInhouse_Dr_Code_RowCommand"
                                    GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt"
                                    AllowSorting="True" OnSorting="grdDrWiseCo_Sorting">--%>
                                    <asp:GridView ID="grdInhouse_Dr_Code" runat="server" Width="85%" HorizontalAlign="Center"
                                        AutoGenerateColumns="false" AllowPaging="True" PageSize="200" OnRowDeleting="grdInhouse_Dr_Code_RowDeleting" EmptyDataText="No Records Found"
                                        OnPageIndexChanging="grdInhouse_Dr_Code_PageIndexChanging" OnRowCreated="grdInhouse_Dr_Code_RowCreated"
                                        OnRowCancelingEdit="grdInhouse_Dr_Code_RowCancelingEdit" OnRowCommand="grdInhouse_Dr_Code_RowCommand"
                                        GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt"
                                        AllowSorting="True" OnSorting="grdDrWiseCo_Sorting">
                                        <HeaderStyle Font-Bold="False" />
                                        <PagerStyle CssClass="pgr"></PagerStyle>
                                        <SelectedRowStyle BackColor="BurlyWood" />
                                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                        <Columns>
                                            <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Inhouse Dr Code" Visible="false">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblInhouse_Dr_Code" runat="server" Text='<%#Eval("Inhouse_Dr_Code")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField SortExpression="Inhouse_Dr_Name" HeaderStyle-Width="260px" HeaderStyle-ForeColor="white"
                                                HeaderText="Inhouse Dr Name" ItemStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblInhouse_Dr_Name" runat="server" Text='<%# Bind("Inhouse_Dr_Name") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField SortExpression="Splty_Name" HeaderStyle-Width="260px" HeaderStyle-ForeColor="white"
                                                HeaderText="Speciality Name" ItemStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblSplty_Name" runat="server" Text='<%# Bind("Splty_Name") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                          <%--  <asp:TemplateField SortExpression="Splty_Cord_Name" HeaderStyle-Width="160px" HeaderStyle-ForeColor="white"
                                                HeaderText="Speciality Coordinator Name" ItemStyle-HorizontalAlign="Left">
                                                <itemtemplate>
                                                    <asp:Label ID="lblSplty_Cord_Name" runat="server" Text='<%# Bind("Splty_Cord_Name") %>'></asp:Label>
                                                </itemtemplate>
                                            </asp:TemplateField>--%>
                                             <asp:HyperLinkField HeaderText="Speciality Coordinator Name" ItemStyle-HorizontalAlign="Center" DataNavigateUrlFormatString="DrWise_SpltyCordEdit.aspx?Splty_Cord_Code={0}" DataNavigateUrlFields="Splty_Cord_Code" DataTextField="Splty_Cord_Name" >
                                                    <controlstyle forecolor="black" font-size="XX-Small" font-names="Verdana" font-bold="True"></controlstyle>
                                                 <ItemStyle ForeColor="black" Font-Bold="False"></ItemStyle>
                                             </asp:HyperLinkField>

                                            <asp:HyperLinkField HeaderText="Edit" Text="Edit" ItemStyle-HorizontalAlign="Center"
                                                DataNavigateUrlFormatString="DrWise_CoordinatorList.aspx?Inhouse_Dr_Code={0}" DataNavigateUrlFields="Inhouse_Dr_Code">
                                                <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True"></ControlStyle>
                                                <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                            </asp:HyperLinkField>

                                            <asp:TemplateField HeaderText="Deactivate" ItemStyle-HorizontalAlign="Center">
                                                <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True"></ControlStyle>
                                                <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="lnkbutDeactivate" runat="server" CommandArgument='<%# Eval("Inhouse_Dr_Code") %>'
                                                        CommandName="Deactivate" OnClientClick="return confirm('Do you want to Deactivate Inhouse Doctor');">Deactivate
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
                        </tbody>
                    </table>
                    <div class="loading" align="center">
                        Loading. Please wait.<br />
                        <br />
                        <img src="../Images/loader.gif" alt="" />
                    </div>
                </div>
                <br />
                <br />
                <div id="dvLstdrWrngCreation" runat="server" visible="false">
                    <center>
                        <table width="50%" style="border: solid 1px #347C17; background-color: white; border-collapse: collapse">
                            <tr>
                                <td>
                                    <label id="lblOption" style="margin-left: 10px; color: #8A2EE6; font-family: Verdana; font-weight: bold; text-transform: capitalize; font-size: 14px; text-align: center;">
                                        &nbsp;Menu List</label>
                                    <br />
                                    <br />

                                </td>
                            </tr>
                        </table>
                        <br />


                    </center>
                </div>
   <%--         </ContentTemplate>

        </asp:UpdatePanel>--%>
    </form>
</body>
</html>


