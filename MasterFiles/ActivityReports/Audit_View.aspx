<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Audit_View.aspx.cs" Inherits="Audit_View" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Audit Report</title>
    <style type="text/css">
        .padding
        {
            padding: 3px;
        }
        .chkboxLocation label
        {
            padding-left: 5px;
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
          <script type="text/javascript">
              var popUpObj;

              function showModalPopUp_1(sfcode, Month, Year, sf_name, Repeat_Mode1,ModeValue)
              {
                 
                  popUpObj = window.open("Manager_Audit_Report.aspx?sf_code=" + sfcode + "&FMonth=" + Month + "&Fyear=" + Year + "&sf_name=" + sf_name + "&Mode=" + Repeat_Mode1 + "&ModeValue="+ ModeValue,
          "ModalPopUp",
          "toolbar=no," +
          "scrollbars=yes," +
          "location=no," +
          "statusbar=no," +
          "menubar=no," +
          "addressbar=no," +
          "resizable=yes," +
          "width=800," +
          "height=600," +
          "left = 0," +
          "top=0"
          );
                  popUpObj.focus();
                
                  $(popUpObj.document.body).ready(function ()
                  {

                      var ImgSrc = "http://s11.postimg.org/47q6jab8j/konlang.gif"
                      $(popUpObj.document.body).append('<div><p style="color:red;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:500px; height: 300px;position: fixed;top: 20%;left: 30%;"  alt="" /></div>');
                  });
              }
         </script>
        
      
      <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
           <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
     <script type="text/javascript">
         $(document).ready(function () {
             //   $('input:text:first').focus();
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

             $('#btnSubmit').click(function () {

                 var Name = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                 if (Name == "---Select---") { alert("Select Fieldforce Name."); $('#ddlFieldForce').focus(); return false; }
                 var Year = $('#<%=ddlYear.ClientID%> :selected').text();
                if (Year == "---Select---") { alert("Select Year."); $('#ddlYear').focus(); return false; }
                var Month = $('#<%=ddlMonth.ClientID%> :selected').text();
                 if (Month == "---Select---") { alert("Select Month."); $('#ddlMonth').focus(); return false; }
                 var ModeValue = $('#<%=ddlRepeat_Mode.ClientID%> :selected').text();
                 if (ModeValue == "---Select---") { alert("Select Mode."); $('#ddlRepeat_Mode').focus(); return false; }


                 

                var sf_Code = document.getElementById('<%=ddlFieldForce.ClientID%>').value;
               
                     var Year1 = document.getElementById('<%=ddlYear.ClientID%>').value;
                 var Month1 = document.getElementById('<%=ddlMonth.ClientID%>').value;
                 var Repeat_Mode1 = document.getElementById('<%=ddlRepeat_Mode.ClientID%>').value;


                 showModalPopUp_1(sf_Code, Month1, Year1, Name, Repeat_Mode1,ModeValue);
                  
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
    <div>
     <div id="Divid" runat="server">
        </div>
        <ucl:Menu ID="Menu1" runat="server" />
        <br />
        <center>
            <table>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblFilter" runat="server" Text="Filed Force Name" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA"
                            ToolTip="Enter Text Here"></asp:TextBox>
                        <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired"  Width="300px">
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblMoth" runat="server" Text="Month" Width="50px" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlMonth" runat="server" SkinID="ddlRequired" Height="24px" Width="85px">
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
                        <asp:Label ID="lblToYear" runat="server" Text="Year" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlYear" runat="server" Width="85px" SkinID="ddlRequired" Height="23px">
                            <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="Label1" runat="server" Text="Mode" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlRepeat_Mode" runat="server" Width="170px" SkinID="ddlRequired">
                            <asp:ListItem  Value="-1" Text="---Select---"></asp:ListItem>
                            <asp:ListItem Value="0">All</asp:ListItem>
                            <asp:ListItem Value="1">Call Average</asp:ListItem>
                            <asp:ListItem Value="1">Missed Call</asp:ListItem>
                            <asp:ListItem Value="1">Doctorwise Periodically</asp:ListItem>
                            <asp:ListItem Value="1">Analysis - DCR</asp:ListItem>
                            <asp:ListItem Value="1">Coverage Analysis</asp:ListItem>
                            <asp:ListItem Value="1">Secondary Sale</asp:ListItem>
                            <asp:ListItem Value="1">Tour Plan</asp:ListItem>
                            <asp:ListItem Value="1">DCR View</asp:ListItem>
                            <asp:ListItem Value="1">Product Exposure Analysis</asp:ListItem>
                            <asp:ListItem Value="1">Sample Issued FieldForce</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        &nbsp;</td>
                    <td align="left" class="stylespc">
                        &nbsp;</td>
                </tr>
            </table>
            <br />
            <asp:Button ID="btnSubmit" runat="server" Width="70px" Height="25px" Text="View"
                BackColor="LightBlue"/>
        </center>
    </div>
    </form>
</body>
</html>
