<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Hospital_Branch_ID_Allocation.aspx.cs"
    Inherits="MasterFiles_Hospital_Branch_ID_Allocation" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Hospital-Branch-Id-Allocation</title>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
    <style type="text/css">
        .ddl
        {
            border: 1px solid #1E90FF;
            border-radius: 4px;
            margin: 2px;
            font-size: 11px;
            font-family: Calibri;
            -webkit-appearance: none;
            width: 230px;
            background-image: url('css/download%20(2).png');
            background-position: 88px;
            background-position: 88px;
            background-repeat: no-repeat;
            text-indent: 0.01px; /*In Firefox*/
            text-overflow: ''; /*In Firefox*/
        }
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
        
        td.stylespc
        {
            padding-bottom: 5px;
            padding-right: 5px;
        }
        
        .auto-style1
        {
            width: 289px;
        }
    </style>
    <script src="http://code.jquery.com/jquery-1.8.2.js" type="text/javascript"></script>
    <link type="text/css" rel="stylesheet" href="../css/Grid.css" />
    <link type="text/css" rel="Stylesheet" href="../css/style.css" />
    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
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
        //$('form').live("submit", function () {
        //    ShowProgress();
        //});
    </script>
    <script type="text/javascript">
        function Validate() {
            var txtName = document.getElementById('<%=txtName.ClientID%>').value;
            if (txtName == '') {
                alert("Please Enter Hospital Name!!");
                return false;
            }
            var txtTown = document.getElementById('<%=txtTown.ClientID%>').value;
            if (txtTown == '') {
                alert("Please Enter Hospital Town!!");
                return false;
            }
            var txtShrtName = document.getElementById('<%=txtShrtName.ClientID%>').value;
            if (txtShrtName == '') {
                alert("Please Enter Hospital Short Name!!");
                return false;
            }
            
            var ddlmgr = document.getElementById('<%=ddlmgr.ClientID%>');
            if (ddlmgr.selectedIndex == '') {
                alert("Please Select Manager!!");
                return false;
            }
            return true;
        }
    </script>
   <%-- <script type="text/javascript" src="http://code.jquery.com/jquery-1.8.2.js">
        $('#Validate').click(function () {
            if ($("#txtName").val() == "") { alert("Please enter name"); $('#txtName').focus(); return false; }
        });

    </script>--%>
    <link href="../JScript/BootStrap/dist/css/bootstrap.css" rel="stylesheet" type="text/css" />
    <link href="../JScript/DateJs/AlertCSS.css" rel="stylesheet" type="text/css" />
    <script src="../JScript/DateJs/ValidationAlertJs.js" type="text/javascript"></script>
    <link href="/../netdna.bootstrapcdn.com/bootstrap/3.2.0/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="/../cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/css/bootstrap-select.min.css" />
</head>
<body>
    <form id="form1" runat="server">
    <div id="Divid" runat="server">
    </div>
    <center>
            <div style="text-align: center; color: Blue; font-size: medium; text-decoration: underline">
                <%--HOSPITAL BRANCH ID ALLOCATION--%>
            </div>
        </center>
    <br />
    <center>
            <table id="tableval" >
                <tr>
                    <td align="left" class="auto-style1">
                        <asp:Label ID="lblName" SkinID="lblMand" runat="server">Hospital Name: </asp:Label>
                    </td>
                    <td align="left" class="stylespc">&nbsp;
                    <asp:TextBox ID="txtName" runat="server" CssClass="required" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                        onkeypress="AlphaNumeric_NoSpecialChars(event)" MaxLength="150" onblur="this.style.backgroundColor='White'" Height="23px" Width="210px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblTown" SkinID="lblMand" runat="server">Hospital Town: </asp:Label>
                    </td>
                    <td align="left" class="stylespc">&nbsp;
                    <asp:TextBox ID="txtTown" runat="server" CssClass="required" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                        onkeypress="AlphaNumeric_NoSpecialChars(event)" MaxLength="70" onblur="this.style.backgroundColor='White'" Height="29px" Width="167px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblShrtName" SkinID="lblMand" runat="server">Hospital Short Name: </asp:Label>
                    </td>
                    <td align="left" class="stylespc">&nbsp;
                    <asp:TextBox ID="txtShrtName" runat="server" CssClass="required" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                        onkeypress="AlphaNumeric_NoSpecialChars(event)" MaxLength="10" onblur="this.style.backgroundColor='White'" Height="28px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblMangr" SkinID="lblMand" runat="server">Manager: </asp:Label>
                    </td>
                    <td align="left" class="stylespc">&nbsp;
                   <asp:DropDownList ID="ddlmgr" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlmgr_SelectedIndexChanged">
                       <asp:ListItem Value="0">--Select--</asp:ListItem>
                   </asp:DropDownList>
                        <%--<asp:Button ID="btnFieldForce" Text="Submit" runat="server" OnClick="btnFieldForce_Click" Style="display: none;"/>--%>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="Label1" runat="server" Text="Base Level" SkinID="lblMand">Base Level FieldForce: </asp:Label>
                    </td>
                      <td style="border: none" align="left">
                                <div class="row-fluid">
                                    <asp:ListBox ID="lstFieldForce" runat="server" SelectionMode="Multiple" CssClass="ddl">
                                    </asp:ListBox>
                                </div>
                            </td>
                </tr>
            </table>
            <br />
         <asp:HiddenField ID="hidTaskID" runat="server" />
       <br />
            <asp:Button ID="btnSave" CssClass="BUTTON" runat="server" Text="Save" BackColor="#99CCFF" Width="57px" OnClick="btnSave_Click" OnClientClick="return Validate();"></asp:Button>
            <asp:Button ID="btnReset" CssClass="BUTTON" runat="server" Text="Reset All" BackColor="#99CCFF" Width="57px"
                OnClick="btnReset_Click"/>
        </center>
    <br />
    <br />
    <br />
    <center>
        <asp:GridView ID="grv_View1" runat="server" Width="40%" HorizontalAlign="Center" GridLines="None" 
            onrowcommand="grv_View1_RowCommand"  AutoGenerateColumns="false" CssClass="mGridImg" AlternatingRowStyle-CssClass="alt"
          onrowediting="grv_View1_RowEditing">
              <HeaderStyle Font-Bold="False" />
            <SelectedRowStyle BackColor="BurlyWood" />
            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                <Columns>
                    <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Center" HeaderStyle-ForeColor="White" HeaderStyle-BackColor="#666699">
                        <ItemTemplate>
                            <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Chemist Code" Visible="false">
                        <ItemTemplate>
                            <asp:Label ID="lblHos_Brch_Id" runat="server" Text='<%#Eval("Hospital_Branch_ID")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <%--<asp:TemplateField HeaderText="S.No" HeaderStyle-ForeColor="White" HeaderStyle-BackColor="#666699">
                     <ItemTemplate>
                         <asp:Label ID="lblSNo" runat="server" Text='<%#Eval("S.No"%>'></asp:Label>
                     </ItemTemplate>
                 </asp:TemplateField>--%>
                    <asp:TemplateField HeaderText="Hospital Name" HeaderStyle-ForeColor="White" HeaderStyle-BackColor="#666699">                       
                        <ItemTemplate>
                            <asp:Label ID="lblName" runat="server" Text='<%#Eval("Hospital_Name")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Hospital Town" HeaderStyle-ForeColor="White" HeaderStyle-BackColor="#666699">                        
                        <ItemTemplate>
                            <asp:Label ID="lblTown" runat="server" Text='<%#Eval("Hospital_Town")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>                  

                      <asp:TemplateField HeaderText="Edit" HeaderStyle-ForeColor="White" HeaderStyle-BackColor="#666699" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="40" >
                    <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                    </ControlStyle>
                    <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkEdit" runat="server" CommandArgument='<%# Eval("Hospital_Branch_ID") %>'
                            CommandName="Edit">Edit
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </center>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.2/js/bootstrap.min.js"></script>
    <script src="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/js/bootstrap-select.min.js"></script>
    <link type="text/css" href="../css/multiple-select.css" rel="Stylesheet" />
    <script type="text/javascript" src="../JsFiles/multiple-select_2.js"></script>
    <script type="text/javascript">
        $('[id*=lstFieldForce]').multipleSelect();
    </script>
    </form>
</body>
</html>
