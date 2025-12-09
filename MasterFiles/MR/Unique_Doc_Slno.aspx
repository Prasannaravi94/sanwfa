<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Unique_Doc_Slno.aspx.cs"
    Inherits="MasterFiles_MR_Unique_Doc_Slno" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Drs UNI No - Generation</title>
    <link type="text/css" rel="stylesheet" href="../../css/Grid.css" />
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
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
                            $('#btnReset').focus();
                        }
                    }
                }
            });
            $("input:text").on("keypress", function (e) {
                if (e.which === 32 && !this.value.length)
                    e.preventDefault();
            });
            $('#btnReset').click(function () {

                if (confirm("Do you want to Delete all Generated UNI No's and Create Once Again?")) {
                    if (confirm("Are You Sure ?")) {
                        return true;
                    }
                    else {
                        return false;
                    }
                } else {
                    return false;
                }
            });


            $('#btnSubmit').click(function () {
                if (confirm("Do you want to Allowcate all Generated UNI No's")) {
                    return true;
                } else {
                    return false;
                }
            });


        }); 
    </script>
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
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
    <style>
        .box
        {
            border: 3px solid #5f9ea0;
            border-radius: 5px;
            background: #FFFFFF;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
        <br />
        <table align="center" width="100%" align="center">
            <tr>
                <td align="center">
                    <table border="1px" width="40%" class="box" align="center">
                        <tr align="center">
                            <td>
                                <table>
                                    <tr align="center">
                                         <td></td>
                                    </tr>
                                </table>
                                <br />
                            </td>
                        </tr>
                        <tr align="center">
                            <td>
                                <table>
                                    <tr align="center">
                                        <td class="stylespc" align="left">
                                            <asp:Label ID="lblMode" runat="server" SkinID="lblMand" Width="130px" Text="Mode"></asp:Label>
                                        </td>
                                        <td class="stylespc" align="left">
                                            <asp:DropDownList ID="ddlMode" runat="server" onblur="this.style.backgroundColor='White'"
                                                onfocus="this.style.backgroundColor='#E0EE9D'" SkinID="ddlRequired" TabIndex="7">
                                                <asp:ListItem Text="All Listed Drs" Value="0"></asp:ListItem>
                                                <asp:ListItem Text="Speciality Wise" Value="1"></asp:ListItem>
                                                <asp:ListItem Text="Subdivision - HQ Wise" Value="2"></asp:ListItem>
                                                   <asp:ListItem Text="Division Wise" Value="3"></asp:ListItem>
                                            </asp:DropDownList>
                                        </td> 
                                    </tr>
                                </table>
                                <br />
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <table id="tblentitle" runat="server">
                                    <tr>
                                        <td style="width: 20px">
                                        </td>
                                        <td>
                                            <asp:Label ID="lbllve" runat="server" Text="No of SlNo Allocated Drs " Font-Bold="true"
                                                ForeColor="Brown"></asp:Label>
                                        </td>
                                        <td style="width: 20px">
                                        </td>
                                        <td>
                                            <asp:Label ID="lblDr_cnt" runat="server" Text="No  " Font-Bold="true" ForeColor="Brown"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 20px">
                                        </td>
                                        <td>
                                            <asp:Label ID="Label3" runat="server" Text="Not Allocated SlNo " Font-Bold="true"
                                                ForeColor="Brown"></asp:Label>
                                        </td>
                                        <td style="width: 20px">
                                        </td>
                                        <td>
                                            <asp:Label ID="lblNull_Dr" runat="server" Text="No  " Font-Bold="true" ForeColor="Brown"></asp:Label>
                                        </td>
                                    </tr>
                                     
                                </table>
                                <br />
                                   <br />
                            </td>
                        </tr>
                        <tr align="center">
                            <td>
                                <table align="center">
                                    <tr align="center">
                                        <td>
                                            <asp:Button ID="btnSubmit" runat="server" Text="Allocate Slno" Width="90px" Height="25px"
                                                BackColor="LightBlue" OnClick="btnSubmit_Click" />
                                        </td>
                                        <td width="2%">
                                        </td>
                                        <td>
                                            <asp:Button ID="btnReset" runat="server" Text="Reset" Width="90px" Height="25px"
                                                BackColor="LightBlue" OnClick="btnReset_Click" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                        </td>
                                    </tr>
                                </table>
                                <br />
                                <br />
                            </td>
                        </tr>
                        <tr>
                            <td>
                            </td>
                        </tr>
                    </table>
                    <br />
                    <center>
                
<%--              <asp:Button ID="Button1" runat="server" Text="Reset" CssClass="BUTTON"  Width="90px" Height="25px
                    OnClientClick="return confirm('Do you want to Reset the Target/Achievement');" 
                    onclick="btnReset_Click"  />--%>
            </center>
                </td>
            </tr>
        </table>
    </div>
    </center>
    <div class="loading" align="center">
        Loading. Please wait.<br />
        <br />
        <img src="../../Images/loader.gif" alt="" />
    </div>
    </div>
    </form>
</body>
</html>
