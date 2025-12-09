<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DCR_Analysis_Dump_New.aspx.cs" Inherits="MIS_Reports_DCR_Analysis_Dump_New" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DCR Analysis Dump </title>
    <link type="text/css" rel="Stylesheet" href="../css/rptMissCall.css" />
    <link type="text/css" rel="stylesheet" href="../css/Grid.css" />
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
       <script src="http://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.7.js" type="text/javascript"></script>
    <script src="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/jquery-ui.js" type="text/javascript"></script>
    <link href="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/themes/humanity/jquery-ui.css"  rel="stylesheet" type="text/css" />

      <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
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
        $('form').live("submit", function () {
            ShowProgress();
        });
    </script>
     <link rel="stylesheet" href="https://code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
     <script src="https://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.7.js" type="text/javascript"></script>
    <script src="https://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/jquery-ui.js" type="text/javascript"></script>
    <link href="https://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/themes/humanity/jquery-ui.css"
        rel="stylesheet" type="text/css" />

<script>
    //      $(function () {
    //          $(".DOBDate").datepicker();
    //      });


    var j = jQuery.noConflict();
    j(document).ready(function () {
        j('.DOBDate').datepicker
            ({
                dateFormat: 'dd/mm/yy'
            });
    });  
  </script>

       <script type="text/javascript">
           $(function () {
               var $txt = $('input[id$=txtNew]');
               var $ddl = $('select[id$=ddlFieldForce]');
               var $items = $('select[id$=ddlFieldForce] option');

               $txt.keyup(function () {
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
</head>
<body>
    <form id="form1" runat="server">
    <div>
     <ucl:Menu ID="menu1" runat="server" /> 
        <br />
        <center>

         <table >
            <tr>
                <td align="left" class="stylespc" width="120px">
                    <asp:Label ID="lblFF" runat="server" Text="FieldForce Name" SkinID="lblMand"></asp:Label>     
                    </td>
                    <td align="left" class="stylespc">  
                    
              <%--        <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA"
            ToolTip="Enter Text Here"></asp:TextBox>  --%>        
                   <asp:DropDownList ID="ddlFieldForce" runat="server" Width="300px" SkinID="ddlRequired" >
                    <asp:ListItem Selected="True" Value="-1" Text="---Select---"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired"></asp:DropDownList>
                </td>
            </tr>
             

                 <tr>
                      <td align="left" class="stylespc">
                         <asp:Label ID="lblfrom" runat="server" SkinID="lblMand" Text="From Date"  ></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                       <asp:TextBox ID="txtFromdte" runat="server"  Height="22px" MaxLength="10" 
                        CssClass="DOBDate" onfocus="this.style.backgroundColor='#E0EE9D'" onblur="this.style.backgroundColor='White'"
                         onkeypress="CheckNumeric(event);" SkinID="TxtBxNumOnly"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc"> 
                        <asp:Label ID="lblto" runat="server" SkinID="lblMand" Text="To Date"  ></asp:Label>
                    </td>
                   <td align="left" class="stylespc">
                        <asp:TextBox ID="txtTodte" runat="server" SkinID="TxtBxNumOnly" Height="22px" MaxLength="10" 
                         CssClass="DOBDate" onfocus="this.style.backgroundColor='#E0EE9D'" onblur="this.style.backgroundColor='White'"
                        onkeypress="CheckNumeric(event);" ></asp:TextBox>
                       
                    </td>
                </tr>
          
          </table>
          </center>

           <br />
            <center>
               
                <asp:LinkButton ID="btnSubmit" runat="server" Font-Size="Medium" Font-Bold="true"
                    Text="Download Excel" OnClick="btnSubmit_Click" />
            </center>
    </div>
    </form>
</body>
</html>
