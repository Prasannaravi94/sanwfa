<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SpecialityWise AnalysisReport.aspx.cs" Inherits="MasterFiles_AnalysisReports_SpecialityWise_AnalysisReport" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>All Managers - Speciality Wise Brand Analysis</title>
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
    </style>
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
    <style type="text/css">
        table, th {
            border: 1px solid black;
            border-collapse: collapse;
        }

        .padding {
            padding-left: 3px;
            padding-right: 3px;
            padding-top: 3px;
            padding-bottom: 3px;
        }

        .under {
            margin-top: 2px;
            text-decoration: underline;
        }

        .paddingChk {
            padding: 3px;
        }

        .chkboxLocation label {
            padding-right: 5px;
        }

        .modal {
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

        td.stylespc {
            padding-bottom: 5px;
            padding-right: 5px;
        }

        .Cal_Theme .ajax__calendar_container {
            background-color: #EDCF81;
            border: solid 1px #cccccc;
        }

        .Cal_Theme .ajax__calendar_header {
            background-color: #FFFFEA;
            margin-bottom: 4px;
        }

        .Cal_Theme .ajax__calendar_title,
        .Cal_Theme .ajax__calendar_next,
        .Cal_Theme .ajax__calendar_prev {
            color: #004080;
            padding-top: 3px;
        }

        .Cal_Theme .ajax__calendar_body {
            background-color: #FFFFEA;
            border: solid 1px #cccccc;
        }

        .Cal_Theme .ajax__calendar_dayname {
            text-align: center;
            font-weight: bold;
            margin-bottom: 4px;
            margin-top: 2px;
        }

        .Cal_Theme .ajax__calendar_day {
            text-align: center;
        }

        .Cal_Theme .ajax__calendar_hover .ajax__calendar_day,
        .Cal_Theme .ajax__calendar_hover .ajax__calendar_month,
        .Cal_Theme .ajax__calendar_hover .ajax__calendar_year,
        .Cal_Theme .ajax__calendar_active {
            color: #FFFFFF;
            font-weight: bold;
            background-color: #4A89B9;
        }

        .Cal_Theme .ajax__calendar_today {
            font-weight: bold;
        }

        .Cal_Theme .ajax__calendar_other,
        .Cal_Theme .ajax__calendar_hover .ajax__calendar_today,
        .Cal_Theme .ajax__calendar_hover .ajax__calendar_title {
            color: #000000;
        }
    </style>

    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            if ($('#chkdate').prop('checked')) {
                $("#lblFrmMoth").css("display", "none");
                $("#ddlFrmMonth").css("display", "none");
                $("#Label2").css("display", "none");
                $("#ddlFrmYear").css("display", "none");

                $("#lblEffFrom").css("display", "block");
                $("#txtLeave").css("display", "block");
                $("#lblEffTo").css("display", "block");
                $("#txtLeaveto").css("display", "block");
                $("#imgPopup").css("display", "block");
                $("#imgPop").css("display", "block");
                $("#btnSubm_CFW").css("display", "block");
                

            } else {
                $("#lblFrmMoth").css("display", "block");
                $("#ddlFrmMonth").css("display", "block");
                $("#Label2").css("display", "block");
                $("#ddlFrmYear").css("display", "block");

                $("#lblEffFrom").css("display", "none");
                $("#txtLeave").css("display", "none");
                $("#lblEffTo").css("display", "none");
                $("#txtLeaveto").css("display", "none");
                $("#imgPopup").css("display", "none");
                $("#imgPop").css("display", "none");
                $("#btnSubm_CFW").css("display", "none");
            }
        });

        $(document).on('change', '#chkdate', function () {
            //debugger;
            if ($(this).prop('checked')) {
                $("#lblFrmMoth").css("display", "none");
                $("#ddlFrmMonth").css("display", "none");
                $("#Label2").css("display", "none");
                $("#ddlFrmYear").css("display", "none");

                $("#lblEffFrom").css("display", "block");
                $("#txtLeave").css("display", "block");
                $("#lblEffTo").css("display", "block");
                $("#txtLeaveto").css("display", "block");
                $("#imgPopup").css("display", "block");
                $("#imgPop").css("display", "block");
                $("#btnSubm_CFW").css("display", "block");
            } else {
                $("#lblFrmMoth").css("display", "block");
                $("#ddlFrmMonth").css("display", "block");
                $("#Label2").css("display", "block");
                $("#ddlFrmYear").css("display", "block");

                $("#lblEffFrom").css("display", "none");
                $("#txtLeave").css("display", "none");
                $("#lblEffTo").css("display", "none");
                $("#txtLeaveto").css("display", "none");
                $("#imgPopup").css("display", "none");
                $("#imgPop").css("display", "none");
                $("#btnSubm_CFW").css("display", "none");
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
                            <asp:Label ID="lblFilter" runat="server" Text="Filed Force Name" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA"
                                Visible="false" ToolTip="Enter Text Here"></asp:TextBox>
                            <asp:DropDownList ID="ddlFieldForce" runat="server" Width="300px" SkinID="ddlRequired">
                                <%--     <asp:ListItem Selected="True">---Select---</asp:ListItem>--%>
                            </asp:DropDownList>
                            <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired">
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblFrmMoth" runat="server" Text="From Month" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <table>
                                <tr>
                                    <td>


                                        <asp:DropDownList ID="ddlFrmMonth" runat="server" SkinID="ddlRequired">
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
                                    <td>
                                        <asp:Label ID="Label2" runat="server" SkinID="lblMand" Text="From Year"></asp:Label>
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="ddlFrmYear" runat="server" Width="80px" SkinID="ddlRequired">
                                            <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                </tr>

                            </table>
                        </td>
                    </tr>
                   
                     
                </table>
                <br />
                <center> 
                    <asp:LinkButton ID="btnSubmit" runat="server" Font-Size="Medium" Font-Bold="true"
                        Text="Download Excel" OnClick="btnSubmit_Click" />
                </center>
                 <br />
                
            </center>
        </div>
    </form>
</body>
</html>
