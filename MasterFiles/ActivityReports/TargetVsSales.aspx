<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TargetVsSales.aspx.cs" Inherits="MasterFiles_ActivityReports_TargetVsSales" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Target Vs Sales</title>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript">


        function OpenNewWindow() {

            var mode = document.getElementById("<%=ddlmode.ClientID %>").value;


            var div_code = "";
            var sf_type = '<%=Session["sf_type"] %>';

            if (sf_type == 1 || sf_type == 2) {
                div_code = '<%=Session["div_code"] %>';
            }
            else {
                div_code = '<%=Session["div_code"] %>';
                if (div_code.includes(",")) {
                    div_code = div_code.substring(0, div_code.length - 1)
                }
            }

            if (mode == "3") {

                var elemField = document.getElementById("<%= ddlFieldForce.ClientID %>");
                var ddlFromMonth = document.getElementById("<%= ddlFromMonth.ClientID %>");
                var ddlFromYear = document.getElementById("<%= ddlFromYear.ClientID %>");


                var sf = elemField.selectedIndex;
                var fmSI = ddlFromMonth.selectedIndex;
                var fySI = ddlFromYear.selectedIndex;




                //              if (sf == 0) {
                //                  alert("Select FieldForce!!");
                //                  elemField.focus();
                //                  return false;
                //              }
                if (fmSI == 0) {
                    alert("Select From Month!!");
                    ddlFromMonth.focus();
                    return false;
                }
                //            if (fySI == 0) {
                //                alert("Please select From Year!!");
                //                ddlFromYear.focus();
                //                return false;
                //            }

                //            else if (tySI == 0) {
                //                alert("Please select To Year!!");
                //                ddlToYear.focus();
                //                return false;
                //            }
                var sfCode = elemField.options[sf].value;
                var fmCode = ddlFromMonth.options[fmSI].value;
                var fyCode = ddlFromYear.options[fySI].value;

                var popUpObj;

                popUpObj = window.open('rptTargetVsSales.aspx?sf_code=' + sfCode + '&sf_name=' + elemField.options[sf].text + '&fromMonthName=' + ddlFromMonth.options[fmSI].text + '&Frm_Month=' + fmCode + '&Frm_year=' + fyCode + '&toMonthName=' + ddlFromMonth.options[fmSI].text + '&To_Month=' + fmCode + '&To_year=' + fyCode + '&mode=' + mode + '&div_code=' + div_code + '', null, 'height=600, width=900,left=0,top=0, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no, menubar=no');
            }
            else {

                var elemField = document.getElementById("<%= ddlFieldForce.ClientID %>");
                var ddlFromMonth = document.getElementById("<%= ddlFromMonth.ClientID %>");
                var ddlFromYear = document.getElementById("<%= ddlFromYear.ClientID %>");
                var ddlToMonth = document.getElementById("<%= ddlToMonth.ClientID %>");
                var ddlToYear = document.getElementById("<%= ddlToYear.ClientID %>");


                var sf = elemField.selectedIndex;
                var fmSI = ddlFromMonth.selectedIndex;
                var fySI = ddlFromYear.selectedIndex;
                var tmSI = ddlToMonth.selectedIndex;
                var tySI = ddlToYear.selectedIndex;

                //              if (sf == 0) {
                //                  alert("Select FieldForce!!");
                //                  elemField.focus();
                //                  return false;
                //              }
                if (fmSI == 0) {
                    alert("Select From Month!!");
                    ddlFromMonth.focus();
                    return false;
                }
                //            if (fySI == 0) {
                //                alert("Please select From Year!!");
                //                ddlFromYear.focus();
                //                return false;
                //            }
                if (tmSI == 0) {
                    alert("Select To Month!!");
                    ddlToMonth.focus();
                    return false;
                }
                //            else if (tySI == 0) {
                //                alert("Please select To Year!!");
                //                ddlToYear.focus();
                //                return false;
                //            }
                var sfCode = elemField.options[sf].value;
                var fmCode = ddlFromMonth.options[fmSI].value;
                var fyCode = ddlFromYear.options[fySI].value;
                var tmCode = ddlToMonth.options[tmSI].value;
                var tyCode = ddlToYear.options[tySI].value;

                var popUpObj;

                popUpObj = window.open('rptTargetVsSales.aspx?sf_code=' + sfCode + '&sf_name=' + elemField.options[sf].text + '&fromMonthName=' + ddlFromMonth.options[fmSI].text + '&Frm_Month=' + fmCode + '&Frm_year=' + fyCode + '&toMonthName=' + ddlToMonth.options[tmSI].text + '&To_Month=' + tmCode + '&To_year=' + tyCode + '&mode=' + mode + '&div_code=' + div_code + '', null, 'height=600, width=900,left=0,top=0, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no, menubar=no');
            }

            popUpObj.focus();
            $(popUpObj.document.body).ready(function () {

                //  var ImgSrc = "../E-Report_DotNet/Images/loading/loading47.gif";

                //  var ImgSrc = "http://i.imgur.com/KUJoe.gif";

                var ImgSrc = "https://s3.postimg.org/h5u7rfuvn/08_spinner.gif"

                // var ImgSrc = "https://s9.postimg.org/lr9knv0of/loading_Square.gif";


                $(popUpObj.document.body).append('<div><p style="color:red; width:180px; margin:0 auto;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:600px; height: 400px;position: fixed;top: 10%;left: 15%;"  alt="" /></div>');

                // $(popUpObj.document.body).append('<div><p>Loading Please Wait ....</p></div><div class="preload"> <img src="http://i.imgur.com/KUJoe.gif" style=" width: 100px; height: 100px;position: fixed;top: 50%;left: 50%;"></div>');
            });
            return false;
        }


    </script>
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
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblFieldForceName" runat="server" Text="Field Force Name" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA"
                                ToolTip="Enter Text Here"></asp:TextBox>
                            <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired" Width="300px">
                            </asp:DropDownList>
                            <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired"></asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblFromMonth" runat="server" Text="From Month" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:DropDownList ID="ddlFromMonth" runat="server" SkinID="ddlRequired">
                                <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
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

                            <asp:Label ID="lblFromYear" runat="server" Text="From Year" SkinID="lblMand"></asp:Label>

                            <asp:DropDownList ID="ddlFromYear" runat="server" SkinID="ddlRequired"
                                Height="24px">
                                <%--<asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                        <asp:ListItem Value="2014" Text="2014"></asp:ListItem>
                        <asp:ListItem Value="2015" Text="2015"></asp:ListItem>
                        <asp:ListItem Value="2016" Text="2016"></asp:ListItem>
                        <asp:ListItem Value="2017" Text="2017"></asp:ListItem>--%>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblToMonth" runat="server" Text="To Month" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:DropDownList ID="ddlToMonth" runat="server" SkinID="ddlRequired">
                                <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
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

                            <asp:Label ID="lblToYear" runat="server" Text="To Year" SkinID="lblMand"></asp:Label>

                            <asp:DropDownList ID="ddlToYear" runat="server" SkinID="ddlRequired">
                                <%--    <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                        <asp:ListItem Value="2014" Text="2014"></asp:ListItem>
                        <asp:ListItem Value="2015" Text="2015"></asp:ListItem>
                        <asp:ListItem Value="2016" Text="2016"></asp:ListItem>
                        <asp:ListItem Value="2017" Text="2017"></asp:ListItem>--%>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblmode" runat="server" Text="Mode" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:DropDownList ID="ddlmode" runat="server" SkinID="ddlRequired" AutoPostBack="true"
                                OnSelectedIndexChanged="ddlmode_SelectedIndexChanged">
                                <asp:ListItem Value="1" Text="Product Wise"></asp:ListItem>
                                <asp:ListItem Value="2" Text="Fieldforce Wise"></asp:ListItem>
                                <asp:ListItem Value="3" Text="Fieldforcewise Dashboard"></asp:ListItem>
                                <asp:ListItem Value="4" Text="HQ Wise"></asp:ListItem>
                                <asp:ListItem Value="5" Text="State Wise"></asp:ListItem>
                                <%--   <asp:ListItem Value="6" Text="Consolidated Growth"></asp:ListItem>--%>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <%-- <tr>
                <td colspan="4">--%>

                    <%-- </td>
            </tr>--%>
                </table>
                <br />
                <center>
                    <asp:Button ID="CmdView" runat="server" Text="View" OnClientClick="OpenNewWindow();return false;" CssClass="BUTTON" />
                </center>
            </center>
            </asp:Content>

    
        </div>
    </form>
</body>
</html>
