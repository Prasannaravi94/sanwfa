<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CampEntryAdd.aspx.cs" Inherits="CampEntryAdd" %>

<%@ Register Src="~/UserControl/MenuUserControl_TP.ascx" TagName="Menu" TagPrefix="ucl" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Camp Entry</title>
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
        .loading {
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
        .auto-style1 {
            width: 238px;
        }
        .DOBfROMDate {}
        #txtCommentBox {
            width: 474px;
            height: 47px;
        }
        .BUTTON {
            height: 26px;
        }
    </style>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.1/jquery.min.js"></script>
    <script type="text/javascript">
        $(function () {

            $('.number-only').keypress(function (e) {
                if (isNaN(this.value + "" + String.fromCharCode(e.charCode))) return false;
            })
            .on("cut copy paste", function (e) {
                e.preventDefault();
            });

        });
    </script>
     <script src="http://code.jquery.com/jquery-1.8.2.js" type="text/javascript"></script>
    <link type="text/css" rel="stylesheet" href="../../css/Grid.css" />
    <link type="text/css" rel="Stylesheet" href="../../css/style.css" />
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <script src="http://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.7.js" type="text/javascript"></script>
    <script src="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/jquery-ui.js" type="text/javascript"></script>
    <link href="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/themes/humanity/jquery-ui.css"
        rel="stylesheet" type="text/css" />
     <script type="text/javascript" language="javascript">
         var today = new Date();
         var lastDate = new Date(today.getFullYear(), today.getMonth(0) - 1, 31);
         var year = today.getFullYear() - 1;


         var dd = today.getDate();
         var mm = today.getMonth() + 01; //January is 0!
         var yyyy = today.getFullYear();

         var j = jQuery.noConflict();
         j(document).ready(function ()
         {
             j('.DOBfROMDate').datepicker
             ({
                 dateFormat: 'dd/mm/yy'
             });
         });
    </script>
      <script type="text/javascript">
          $(function () {
              var $txt = $('input[id$=txtNew]');
              var $ddl = $('select[id$=ddlSFCode]');
              var $items = $('select[id$=ddlSFCode] option');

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
    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
    <%--    <script type="text/javascript">
        $(document).ready(function () {
            // $('input:text:first').focus();
            $('input:text').bind("keydown", function (e) {
                var n = $("input:text").length;
                if (e.which == 13) { //Enter key
                    e.preventDefault(); //to skip default behavior of the enter key
                    var curIndex = $('input:text').index(this);

                    if ($('input:text')[curIndex].value == '') {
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
                if ($("#txtSubDivision_Sname").val() == "") { alert("Please Enter Short Name."); $('#txtSubDivision_Sname').focus(); return false; }
                if ($("#txtSubDivision_Name").val() == "") { alert("Please Enter Sub Division Name."); $('#txtSubDivision_Name').focus(); return false; }
            });
        });
    </script>--%>

     <script src="http://ajax.googleapis.com/ajax/libs/jquery/1.11.1/jquery.min.js"></script>
    <script type="text/javascript">
        function sum() {
          
            var txtFirstNumberValue = document.getElementById('txtNobAtte').value;
            var txtSecondNumberValue = document.getElementById('txtnobHos').value;
            var result = (parseFloat(txtSecondNumberValue) / parseFloat(txtFirstNumberValue) * 100).toFixed(2);
            if (!isNaN(result)) {
                document.getElementById('txtConversion').value = result;
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div>
        <div id="Divid" runat="server">
            </div>
        <br />
         <asp:Panel ID="pnlsf" runat="server" HorizontalAlign="Right" CssClass="marRight">
            <asp:Label ID="lblTerrritory" runat="server" Visible="true" Font-Names="Tahoma"></asp:Label>
        </asp:Panel>
        <table id="Table1" runat="server" width="90%">
            <tr>
                <td align="right" width="30%">
                    <%--   <asp:Label ID="lblTerrritory" runat="server" SkinID="lblMand" Font-Size="12px" Font-Names="Verdana"
                        Visible="true"></asp:Label>--%>
                </td>
            </tr>
            <tr>
                <td align="right" colspan="2">
                    <asp:Button ID="btnBack" CssClass="BUTTON" Text="Back" runat="server" OnClick="btnBack_Click" />
                </td>
            </tr>
        </table>
        <center>
            <table border="0" cellpadding="3" cellspacing="3" id="tblDocCatDtls">
                <tr>
                    <td align="left" class="auto-style1">
                       <asp:Label ID="Label1" runat="server"  CssClass="clr"><span style="Color:Red">*</span>Name of Camp</asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                          <asp:DropDownList ID="drpCampName" runat="server" Height="31px" style="margin-left: 0px" Width="350px"></asp:DropDownList>
                    </td>
                </tr>
                <tr>
                  <td align="left" class="auto-style1">
                        <asp:Label ID="lblvenue" runat="server" SkinID="lblMand" 
                            Height="18px" Width="120px"><span style="Color:Red">*</span>Venue</asp:Label>
                    </td>
                   <td align="left" class="stylespc">
                        <asp:TextBox ID="txtvenue" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" TabIndex="2" runat="server" Width="286px"
                            MaxLength="75" ></asp:TextBox>
                    </td>
                </tr>
                 <tr>
                  <td align="left" class="auto-style1">
                        <asp:Label ID="Label2" runat="server" SkinID="lblMand" 
                            Height="18px" Width="120px"><span style="Color:Red">*</span>Contact Number</asp:Label>
                    </td>
                   <td align="left" class="stylespc">
                        <asp:TextBox ID="txtnum" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" TabIndex="3" runat="server" Width="200px"
                            MaxLength="60" ></asp:TextBox>
                    </td>
                </tr>
                 <tr>
                  <td align="left" class="auto-style1">
                        <asp:Label ID="Label3" runat="server" SkinID="lblMand" 
                            Height="18px" Width="120px"><span style="Color:Red">*</span>Camp Date</asp:Label>
                    </td>
                   <td align="left" class="stylespc">
                        <asp:TextBox ID="txtdate" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" CssClass="DOBfROMDate" onkeypress="Calendar_enter(event)"  TabIndex="4" runat="server" Width="119px"
                             ></asp:TextBox>
                    </td>
                </tr>
                 <tr>
                  <td align="left" class="auto-style1">
                        <asp:Label ID="Label4" runat="server" SkinID="lblMand" 
                            Height="18px" Width="232px"><span style="Color:Red">*</span>No of Patient Registered</asp:Label>
                    </td>
                   <td align="left" class="stylespc">
                        <asp:TextBox ID="txtNobPatientReg" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" TabIndex="5" runat="server" Width="44px"
                            MaxLength="3"  class="number-only" ></asp:TextBox>
                    </td>
                </tr>
                 <tr>
                  <td align="left" class="auto-style1">
                        <asp:Label ID="Label5" runat="server" SkinID="lblMand" 
                            Height="18px" Width="218px"><span style="Color:Red">*</span>No of Patient Attended</asp:Label>
                    </td>
                   <td align="left" class="stylespc">
                        <asp:TextBox ID="txtNobAtte" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" TabIndex="6" runat="server" Width="44px"
                            MaxLength="3" onkeyup="sum();" class="number-only" ></asp:TextBox>
                    </td>
                </tr>
                 <tr>
                  <td align="left" class="auto-style1">
                        <asp:Label ID="Label6" runat="server" SkinID="lblMand" 
                            Height="18px" Width="231px"><span style="Color:Red">*</span>No of Patient came to Hospital</asp:Label>
                    </td>
                   <td align="left" class="stylespc">
                        <asp:TextBox ID="txtnobHos" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" TabIndex="7" runat="server" Width="44px"
                            MaxLength="3" onkeyup="sum();" class="number-only" ></asp:TextBox>
                    </td>
                </tr>
                 <tr>
                  <td align="left" class="auto-style1">
                        <asp:Label ID="Label7" runat="server" SkinID="lblMand" 
                            Height="18px" Width="120px"><span style="Color:Red">*</span>Conversion in %</asp:Label>
                    </td>
                   <td align="left" class="stylespc">
                        <asp:TextBox ID="txtConversion" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" MaxLength="4" TabIndex="8" runat="server" Width="66px"></asp:TextBox>
                    </td>
                </tr>
                 <tr>
                  <td align="left" class="auto-style1">
                        <asp:Label ID="Label8" runat="server" SkinID="lblMand" 
                            Height="18px" Width="120px"><span style="Color:Red">*</span>Advised Treatment</asp:Label>
                    </td>
                   <td align="left" class="stylespc">
                        <asp:TextBox ID="txttreatment" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" TabIndex="9" runat="server" Width="336px"
                            MaxLength="300"></asp:TextBox>
                    </td>
                </tr>
                 <tr>
                  <td align="left" class="auto-style1">
                        <asp:Label ID="Label9" runat="server" SkinID="lblMand" 
                            Height="18px" Width="120px"><span style="Color:Red">*</span>Remarks</asp:Label>
                    </td>
                   <td align="left" class="stylespc">
                       <%-- <asp:TextBox ID="txtRemarks" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" TabIndex="10" runat="server" Width="584px"
                            MaxLength="700"></asp:TextBox>--%>
                       <textarea id="txtCommentBox" runat="server" onblur="this.style.backgroundColor='White'" onfocus="this.style.backgroundColor='#E0EE9D'"></textarea>
                    </td>
                </tr>
              
            </table>
        </center>
        <br />
        <center>
            <asp:Button ID="btnSubmit" runat="server" CssClass="BUTTON" Width="60px" Height="25px" Text="Save" OnClick="btnSubmit_Click"  />
        &nbsp;<asp:Button ID="btnclear" runat="server" CssClass="BUTTON" Width="60px" Height="25px" Text="Clear" OnClick="btnclear_Click"  />
        </center>
        <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="Images/loader.gif" alt="" />
        </div>
    </div>
    </form>
</body>
</html>
