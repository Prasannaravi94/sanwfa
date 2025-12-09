<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Doc_Qua_Trans.aspx.cs" Inherits="MasterFiles_Doc_Qua_Trans" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Transfer Doctor Qualification</title>
    
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            $('input:text:first').focus();
            $('input:text').bind("keydown", function (e) {
                var n = $("input:text").length;
                if (e.which == 13) { //Enter key
                    e.preventDefault(); //to skip default behavior of the enter key
                    var curIndex = $('input:text').index(this);
                    if ($('input:text')[curIndex].attributes['onfocus'].value != "this.style.backgroundColor='LavenderBlush'" && ($('input:text')[curIndex].value == '')) {
                        $('input:text')[curIndex].focus();
                    }
                    else {
                        var nextIndex = $('input:text').index(this) + 1;

                        if (nextIndex < n) {
                            e.preventDefault();
                            $('input:text')[nextIndex].focus();
                        }
                        else {
                            $('input:text')[nextIndex - 1].blur();
                            $('#btnSubmit').focus();
                        }
                    }
                }
            });
            $('#btnTransfer').click(function () {
             
                var To = $('#<%=ddlTrans_To.ClientID%> :selected').text();
                if (To == "--Select--") { alert("Select Transfer To"); $('#ddlTrans_To').focus(); return false; }

            });
        });
    </script>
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
        .clp
        {
           border-collapse: collapse;
        }
          
        td.stylespc
        {
            padding-bottom: 5px;
            padding-right: 5px;
        }
    
    </style>
</head>
<body>
    <form id="form1" runat="server">
  
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <link href="http://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/3.0.3/css/bootstrap.min.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="http://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/3.0.3/js/bootstrap.min.js"></script>
    <link href="http://cdn.rawgit.com/davidstutz/bootstrap-multiselect/master/dist/css/bootstrap-multiselect.css"
        rel="stylesheet" type="text/css" />
    <script src="http://cdn.rawgit.com/davidstutz/bootstrap-multiselect/master/dist/js/bootstrap-multiselect.js"
        type="text/javascript"></script>
    <script type="text/javascript">
        $(function () {
            $('[id*=lstQual]').multiselect({
                includeSelectAllOption: true
            });
        });
    </script>
    
    <div>
    <br />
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
            </table>
        <br />
        <center>
        <h3 style="text-decoration:underline">Transfer Qualification</h3>
        </center>
        <br />
        <center>
            <table border="0" cellpadding="5" cellspacing="5" id="tblQuatransfer" align="center">
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblTrans_From" runat="server" SkinID="lblMand" 
                           ><span style="Color:Red">*</span>Transfer From</asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                     <%--  <asp:DropDownList ID="ddlTrans_From" runat="server"  onblur="this.style.backgroundColor='White'"
                            onfocus="this.style.backgroundColor='#E0EE9D'" SkinID="ddlRequired" AutoPostBack="true"
                            onselectedindexchanged="ddlTrans_From_SelectedIndexChanged" 
                            TabIndex="2" >--%>
                        <asp:ListBox ID="lstQual" runat="server" SelectionMode="Multiple" Width="250px"
                            ></asp:ListBox>
                            <asp:Button ID="btngo" runat="server" Text="Go" BackColor="LightBlue" 
                            Width="30px" Height="25px" onclick="btngo_Click"/>
                    </td>
                </tr>
                   <tr>
                    <td align="left" class="stylespc" >
                        <asp:Label ID="lblQual" runat="server" SkinID="lblMand" Visible="false" 
                            >Selected Qualification</asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                     <asp:Label ID="lblselect" runat="server" Visible="false" Font-Size="14px" Font-Bold="true" ForeColor="Red"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblTrans_To" runat="server" SkinID="lblMand" 
                            ><span style="Color:Red">*</span>Transfer To</asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlTrans_To" runat="server"  onblur="this.style.backgroundColor='White'"
                            onfocus="this.style.backgroundColor='#E0EE9D'" SkinID="ddlRequired" 
                            TabIndex="2" >
                        </asp:DropDownList>
                    </td>
                </tr>
            </table>
            <br />
            <table>
                <tr>
                    <td align="left">
                        <asp:CheckBox ID="Chkdelete" runat="server" Font-Size="11px" Font-Names="Verdana"
                            Text=" 'Delete' After Transfer"  />
                    </td>
                </tr>
            </table>
        </center>
        <br />
      
        <center>
            <asp:HiddenField ID="txtconformmessageValue" runat="server" />
            <asp:Button ID="btnTransfer" runat="server" CssClass="BUTTON" Text="Transfer - Qualification" Width="150px" OnClick="btnTransfer_Click" />
        </center>
        <br />
        <center>
            <asp:Panel ID="pnlCount" runat="server" Visible="false">
                <asp:Table ID="Table1" runat="server" BorderStyle="Solid" Width="300px" BorderWidth="1" CssClass="clp"
                    CellSpacing="3" CellPadding="3">
                      <asp:TableHeaderRow>
                    <asp:TableHeaderCell ColumnSpan="2">
                    <asp:Label ID="lbltrans" runat="server" Text="Transaction Available" Font-Names="Verdana" Font-Bold="true" Font-Size="12px" ForeColor="Blue"></asp:Label>
                    </asp:TableHeaderCell>
                    </asp:TableHeaderRow>
                    <asp:TableRow>
                        <asp:TableCell BorderWidth="1" Width="80px" HorizontalAlign="Left">
                            <asp:Label ID="lblListed" runat="server" Text="Listed Dr Count" SkinID="lblMand"></asp:Label></asp:TableCell>
                        <asp:TableCell BorderWidth="1" Width="80px" HorizontalAlign="Center">
                            <asp:Label ID="lblDrcount" runat="server" Font-Bold="true"></asp:Label></asp:TableCell>
                    </asp:TableRow>
                    <asp:TableRow>
                        <asp:TableCell BorderWidth="1" Width="80px" HorizontalAlign="Left">
                            <asp:Label ID="lblUnListed" runat="server" Text="UnListed Dr Count" SkinID="lblMand"></asp:Label></asp:TableCell>
                        <asp:TableCell BorderWidth="1" Width="80px" HorizontalAlign="Center">
                            <asp:Label ID="lblUndrcount" runat="server" Font-Bold="true"></asp:Label></asp:TableCell>
                    </asp:TableRow>
                </asp:Table>
                <br />
                <asp:Button ID="btnConfirm" runat="server" Width="150px" Text="Confirm to Transfer" CssClass="BUTTON" OnClientClick="return confirm('Do you want to Transfer Qualification?') &&  confirm('Are you sure want to Transfer?');" 
                    OnClick="btnConfirm_Click" />
            </asp:Panel>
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
