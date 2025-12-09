<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Manager_MissedCall_view.aspx.cs" Inherits="Manager_MissedCall_view" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Manager Missedcall View</title>
    <link type="text/css" rel="stylesheet" href="../../css/Grid.css" />
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
     <style type="text/css">
        .padding {
            padding: 3px;
        }

        .chkboxLocation label {
            padding-left: 5px;
        }

        td.stylespc {
            padding-bottom: 5px;
            padding-right: 5px;
        }
         body {
            font-family: Arial, Helvetica, sans-serif;
        }

        /* The Modal (background) */
        .modal {
            display: none; /* Hidden by default */
            position: fixed; /* Stay in place */
            z-index: 1; /* Sit on top */
            padding-top: 300px; /* Location of the box */
            left: 0;
            top: 0;
            width: 50%; /* Full width */
            height: 100%; /* Full height */
            overflow: auto; /* Enable scroll if needed */
            background-color: rgb(0,0,0); /* Fallback color */
            background-color: rgba(0,0,0,0.4); /* Black w/ opacity */
        }

        /* Modal Content */
        .modal-content {
            background-color: White;
            margin: auto;
            padding: 20px;
            border: 1px solid #888;
            width: 50%;
            border: 3px solid #5f9ea0;
        }

        /* The Close Button */
        .close {
            color: Red;
            float: right;
            font-size: 28px;
            font-weight: bold;
        }

            .close:hover, .close:focus {
                color: #000;
                text-decoration: none;
                cursor: pointer;
            }
             body {
            font-family: Arial, Helvetica, sans-serif;
        }

        /* The Modal (background) */
        .modal {
            display: none; /* Hidden by default */
            position: fixed; /* Stay in place */
            z-index: 1; /* Sit on top */
            padding-top: 300px; /* Location of the box */
            left: 0;
            top: 0;
            width: 50%; /* Full width */
            height: 100%; /* Full height */
            overflow: auto; /* Enable scroll if needed */
            background-color: rgb(0,0,0); /* Fallback color */
            background-color: rgba(0,0,0,0.4); /* Black w/ opacity */
        }

        /* Modal Content */
        .modal-content {
            background-color: White;
            margin: auto;
            padding: 20px;
            border: 1px solid #888;
            width: 50%;
            border: 3px solid #5f9ea0;
        }

        /* The Close Button */
        .close {
            color: Red;
            float: right;
            font-size: 28px;
            font-weight: bold;
        }

            .close:hover, .close:focus {
                color: #000;
                text-decoration: none;
                cursor: pointer;
            }
    </style>
     <meta name="viewport" content="width=device-width, initial-scale=1">
     <script type="text/javascript">
         var popUpObj;
         var popUpObjcip;
         function showModalPopUp(sf_code, Frm_Month, Frm_year, To_Month, To_year, sf_name) {

             popUpObj = window.open("Manager_MissedCall_view_zoom.aspx?sf_code=" + sf_code + "&Frm_Month=" + Frm_Month + "&Frm_year=" + Frm_year + "&To_Month=" + To_Month + "&To_year=" + To_year + "&sf_name=" + sf_name,
   "ModalPopUp"
   );
             popUpObj.focus();

             $(popUpObj.document.body).ready(function () {
                 var ImgSrc = "https://s10.postimg.org/b9kmgkw55/triangle_square_animation.gif"
                 $(popUpObj.document.body).append('<div><p style="color:red;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:500px; height: 500px;position: fixed;top: 10%;left: 10%;"  alt="" /></div>');
             });
         }

         function showModalPopUpCip(sf_code, Frm_Month, Frm_year, To_Month, To_year, sf_name) {

             popUpObjcip = window.open("Manager_MissedCall_Cip_view_zoom.aspx?sf_code=" + sf_code + "&Frm_Month=" + Frm_Month + "&Frm_year=" + Frm_year + "&To_Month=" + To_Month + "&To_year=" + To_year + "&sf_name=" + sf_name,
   "ModalPopUp"
   );
             popUpObj.focus();

             $(popUpObj.document.body).ready(function () {
                 var ImgSrc = "https://s10.postimg.org/b9kmgkw55/triangle_square_animation.gif"
                 $(popUpObj.document.body).append('<div><p style="color:red;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:500px; height: 500px;position: fixed;top: 10%;left: 10%;"  alt="" /></div>');
             });
         }

    </script>
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript">
        $(function () {
            var $txt = $('input[id$=txtNew]');
            var $ddl = $('select[id$=ddlFieldForce]');
            var $items = $('select[id$=ddlFieldForce] option');

            $txt.on('keyup', function () {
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

    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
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
                var Year = $('#<%=ddlfYear.ClientID%> :selected').text();
                if (Year == "---Select---") { alert("Select Year."); $('#ddlYear').focus(); return false; }
                var Month = $('#<%=ddlfMonth.ClientID%> :selected').text();
                if (Month == "---Select---") { alert("Select Month."); $('#ddlMonth').focus(); return false; }

                var sf_code = document.getElementById('<%=ddlFieldForce.ClientID%>').value;
             var Frm_year = document.getElementById('<%=ddlfYear.ClientID%>').value;
             var Frm_Month = document.getElementById('<%=ddlfMonth.ClientID%>').value;
             var To_year = document.getElementById('<%=ddltyear.ClientID%>').value;
             var To_Month = document.getElementById('<%=ddltmonth.ClientID%>').value;

            var chemchk = $('#<%=Typespec.ClientID%> :selected').text();
             if (chemchk == "Listed Doctor") {
                 showModalPopUp(sf_code, Frm_Month, Frm_year, To_Month, To_year, Name);

             }
             else
             {
                 showModalPopUpCip(sf_code, Frm_Month, Frm_year, To_Month, To_year, Name);
             }


            });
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

</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div id="Divid" runat="server"></div>
            <center>
                <br />
                <table>
                    <tr>
                    <td align="left" class="stylespc" width="120px">
                        <asp:Label ID="modechem" runat="server" SkinID="lblMand" Text="Mode"></asp:Label>
                         
                    </td>
                    <td align="left" class="stylespc">
                      
                        <asp:DropDownList ID="Typespec" runat="server" Width="300px" SkinID="ddlRequired"  AutoPostBack="true">
                         <asp:ListItem Value="0" Text="Listed Doctor"></asp:ListItem>
                          <asp:ListItem Value="1" Text="CIP"></asp:ListItem>
                       
                            
                        </asp:DropDownList>
                        
                    </td>
                  
               </tr>
                    <tr>
                        <td align="left" class="stylespc" width="120px">
                            <asp:Label ID="lblFF" runat="server" SkinID="lblMand" Text="Manager Name"></asp:Label>
                        </td>
                        <td align="left">
                            <%--<asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA"
                                ToolTip="Enter Text Here" ></asp:TextBox>--%>
                            <asp:DropDownList ID="ddlFieldForce" runat="server" Width="300px" SkinID="ddlRequired">
                            </asp:DropDownList>
                            <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired">
                            </asp:DropDownList>
                           
                        </td>
                    </tr>
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblFMonth" runat="server" SkinID="lblMand" Text="From Month"></asp:Label>
                        </td>
                        <td align="left">
                            <asp:DropDownList ID="ddlfMonth" runat="server" SkinID="ddlRequired">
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
                            <asp:Label ID="lblFYear" runat="server" SkinID="lblMand" Text="From Year"></asp:Label>
                            <asp:DropDownList ID="ddlfYear" runat="server" SkinID="ddlRequired">
                                <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblTMonth" runat="server" SkinID="lblMand" Text="To Month"></asp:Label>
                        </td>
                        <td align="left">
                            <asp:DropDownList ID="ddltmonth" runat="server" SkinID="ddlRequired">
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
                            <asp:Label ID="lblTYear" runat="server" SkinID="lblMand" Text="To Year" Width="55"></asp:Label>
                            <asp:DropDownList ID="ddltyear" runat="server" SkinID="ddlRequired">
                                <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                </table>
                <asp:Button ID="btnSubmit" runat="server" Width="35px" Height="25px" Text="Go" CssClass="savebutton" />
                <%--<asp:Button ID="btnGo" runat="server" Width="30px" Height="25px" Text="Go" CssClass="savebutton" />--%>
                <div class="loading" align="center">
                    Loading. Please wait...<br />
                    <br />
                    <img src="../../Images/loader.gif" alt="" />
                </div>
            </center>
        </div>
    </form>
</body>
</html>
