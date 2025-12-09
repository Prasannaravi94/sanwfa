<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Territory_Detail.aspx.cs" Inherits="MasterFiles_Territory_Detail" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>

<%@ Register Src ="~/UserControl/MR_Menu.ascx" TagName ="Menu2" TagPrefix="ucl2" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Detail Add</title>
      <link type="text/css" rel="stylesheet" href="../../../css/style.css" />  
       <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />
      <style type="text/css">
          td.stylespc
        {
            padding-bottom:5px;
            padding-right :5px;
        }
      </style>
           <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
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
               $("input:text").on("keypress", function (e) {
                   if (e.which === 32 && !this.value.length)
                       e.preventDefault();
               });
               $('#btnSave').click(function () {
                   if ($("#txtAlName").val() == "") { alert("Enter City."); $('#txtAlName').focus(); return false; }
                   var Res = document.getElementById("rdoYes");
                   if (Res.checked) {
                      
                       if ($("#txtFare").val() == "") { alert("Enter Fare."); $('#txtFare').focus(); return false; }
                   }
               });
           });
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
     <div id="Divid" runat="server">
        </div>
        <br />
      
           <center>
        <table>
          <tr>
                <td>
                    <asp:Label ID="lblN" runat="server" Font-Size="Small" Font-Bold="true" Text="Name:" ></asp:Label>                   
                    <asp:Label ID="lblName" runat="server" Font-Size="Small" ForeColor="Red" Font-Bold="true" Text='<%#Eval("Territory_Name")%>'></asp:Label>
                  &nbsp;&nbsp;</td>
             
           
                <td>
                <asp:Label ID="lblty" runat="server" Font-Size="Small" Font-Bold="true" Text="Type:" ></asp:Label>               
                    <asp:Label ID="lblType" runat="server" Font-Size="Small" ForeColor="Red" Font-Bold="true" Text='<%# Bind("Territory_Cat") %>'></asp:Label>
                </td>
               
            </tr>
          </table>
         </center>
          <br />
          <center>
          <table cellpadding='3' cellspacing='3' width="18%">
          <tr>
          <td align="left"  class="stylespc">
          <asp:Label ID="lblSName" runat="server" text="Short Name" SkinID="lblMand"></asp:Label> 
               </td>
               <td align="left">
               <asp:TextBox ID="txtSName" runat="server" MaxLength="6" SkinID="MandTxtBox" onkeypress="CharactersOnly(event);" Text='<%#Eval("Territory_SName")%>'></asp:TextBox>
               </td>
          </tr>
            <tr>
            <td align="left"  class="stylespc">
                    <asp:Label ID="lblAlName" runat="server" SkinID="lblMand" Text="City Name"></asp:Label>
                </td>
               <td align="left">
                    <asp:TextBox ID="txtAlName" runat="server" MaxLength="50" SkinID="MandTxtBox"  Text='<%#Eval("Alias_Name")%>'></asp:TextBox>
                </td>
            </tr> 
               <tr>
            <td align="left"  class="stylespc">
                    <asp:Label ID="lblHill" runat="server" SkinID="lblMand" Text="Hill Station"></asp:Label>
            </td>
            <td align="left"  class="stylespc">
              <asp:RadioButton ID="rdoYes" runat="server" Font-Bold="true" Text="Yes"  GroupName="FF" />
                                <asp:RadioButton ID="rdoNo" runat="server" Font-Bold="true" Text="No"  GroupName="FF" />
            </td>
            </tr>  
            <tr>
              <td align="left"  class="stylespc">
                    <asp:Label ID="Label1" runat="server" SkinID="lblMand" Text="Fare/Km"></asp:Label>
                </td>
               <td align="left" class="stylespc">
                    <asp:TextBox ID="txtFare" runat="server" MaxLength="6" onkeypress="CheckNumeric(event);" SkinID="MandTxtBox"  Text='<%#Eval("Fare")%>'></asp:TextBox>
                </td>
            </tr> 
         </table> 
         </center>
         <br />
         <center>
         <table cellpadding="3" cellspacing="3" width="8%">
         <tr>
         <td>
        <asp:Button ID="btnSave" CssClass="BUTTON" runat="server" Width="60px" Height="25px" Text="Save"  OnClick="btnSave_Click" />
        </td>
        </tr>
         </table>                          
         </center>
    </div>
    </form>
</body>
</html>
