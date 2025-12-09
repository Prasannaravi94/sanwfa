<%@ Page Language="C#" AutoEventWireup="true" CodeFile="GPS_GEOFence.aspx.cs" Inherits="GPS_GEOFence" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html
xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Gps/GeoFence and Geo Tagg Deletion</title>
    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
    <script type="text/javascript" src="../JScript/DateJs/date.js"></script>
    <style type="text/css">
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
    </style>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript">
        function ShowProgress() {
            setTimeout(function () {
                var modal = $(' <div />');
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
                if ($("#txtmsg").val() == "") { alert("Enter Notification Message."); $('#txtmsg').focus(); return false; }

            });
        });


    </script>
    <script type="text/javascript" language="javascript">
        $(document).ready(function () {
            $("#testImg").hide();
            $('#linkcheck').click(function () {
                window.setTimeout(function () {
                    $("#testImg").show();
                }, 500);
            })
        });

    </script>
    <script type="text/javascript">
        $(function () {
            $("#btnSubmit").click(function () {
                var startDate = document.getElementById("txtEffFrom").value;
                var endDate = document.getElementById("txtEffTo").value;
                alert(startDate);
                alert(endDate);
                if ((Date.parse(startDate) >= Date.parse(endDate))) {
                    alert("Effective To date should be greater Efffective From date");
                    return false;

                }
            });
        });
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
                    $ddl.append(" <option>No Items Found</option>");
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
    <script type="text/javascript">
        function SelectAllCheckboxes(chk, selector) {

            $('#<%=grdgps.ClientID%>').find(selector + " input:checkbox").each(function () {
                $(this).prop("checked", $(chk).prop("checked"));
            });
        }


    </script>


    <style type="text/css">
        .PanelClass {
            border: solid 1px Black;
        }

            .PanelClass:hover {
                border: solid 1px #FF0000;
                color: red;
            }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <%--
				<ucl:Menu ID="menu1" runat="server" />--%>
            <div id="Divid" runat="server"></div>
            <center>
                <br />
                <br />
                <table>
                    <tr>


                        <td>
                            <asp:RadioButtonList ID="rdoFenceTagg" AutoPostBack="true" runat="server" CssClass="PanelClass" RepeatDirection="Horizontal" OnSelectedIndexChanged="rdoFenceTagg_SelectedIndexChanged" Width="389px">
                                <asp:ListItem Value="1">Gps/Geo Fence User Allocation</asp:ListItem>
                                <asp:ListItem Value="2">Geo Tagg Deletion</asp:ListItem>

                            </asp:RadioButtonList>
                        </td>

                    </tr>

                </table>
                <br />
                <asp:Panel ID="pnlGeoFence" runat="server">
                    <center>
                        <asp:Label ID="Label1" runat="server" Text="Gps/Geo Fence User Allocation" Font-Bold="true" ForeColor="MediumVioletRed" Font-Underline="true"></asp:Label>
                        <br />
                        <br />
                        <table id="docBusPrd">
                            <tr>
                                <td align="left" class="stylespc">
                                    <asp:Label ID="lblFilter" runat="server" Text="Filed Force Name" SkinID="lblMand"></asp:Label>
                                </td>
                                <td align="left" class="stylespc">
                                    <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA" Visible="false"
                                        ToolTip="Enter Text Here"></asp:TextBox>
                                    <asp:LinkButton ID="linkcheck" runat="server"
                                        OnClick="linkcheck_Click">
											<img src="../Images/Selective_Mgr.png" />
                                    </asp:LinkButton>
                                    <asp:DropDownList ID="ddlFieldForce" runat="server" Width="300px" Visible="false" SkinID="ddlRequired">
                                        <%--     
											
											<asp:ListItem Selected="True">---Select---</asp:ListItem>--%>
                                    </asp:DropDownList>
                                    <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired"></asp:DropDownList>
                                </td>
                                <td>
                                    <div id="testImg">
                                        <img id="Img1" alt="" src="~/Images/loading/loading19.gif" style="height: 20px;" runat="server" />
                                        <span
                                            style="font-family: Verdana; color: Red; font-weight: bold;">Loading Please Wait...</span>
                                    </div>
                                </td>
                            </tr>
                        </table>
                        <table>
                            <tr align="center">
                                <td>
                                    <asp:Button ID="btnGo" runat="server" Width="30px" Height="25px" Text="Go" CssClass="BUTTON" OnClick="btnGo_Click" />
                                </td>
                            </tr>
                        </table>
                    </center>
                    <br />

                    <table width="50%" id="pnlprint" runat="server" visible="false">
                        <tr>
                            <td colspan="3" align="right">
                                <asp:LinkButton ID="btnExcel" BorderColor="Black" BorderWidth="1PX" BackColor="Yellow" OnClick="btnExcel_Click"
                                    Text="Excel" runat="server" Style="text-align: center; width: 60px; height: 22px; text-decoration: none; color: Black"></asp:LinkButton>
                            </td>
                        </tr>
                    </table>

                    <asp:GridView ID="grdgps" runat="server" Width="59%" HorizontalAlign="Center"
                        AutoGenerateColumns="false"
                        GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" EmptyDataText="No Records Found"
                        AlternatingRowStyle-CssClass="alt" OnRowDataBound="grdgps_RowDataBound" Height="191px">
                        <HeaderStyle Font-Bold="False" />
                        <PagerStyle CssClass="pgr"></PagerStyle>
                        <SelectedRowStyle BackColor="BurlyWood" />
                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                        <Columns>
                            <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="20px">
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text='<%#  (grdgps.PageIndex * grdgps.PageSize) +((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" Visible="false">
                                <ControlStyle Width="90%"></ControlStyle>
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="Left"></ItemStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblsf_code" runat="server" Text='<%# Bind("Sf_Code") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <%-- <asp:TemplateField  ItemStyle-HorizontalAlign="Left" HeaderText="Reporting Mgr" Visible="false">
                                    <ControlStyle Width="90%"></ControlStyle>
                                    <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="Left" ></ItemStyle>                                
                                    <ItemTemplate>
                                        <asp:Label ID="lblReport" runat="server" Text='<%# Bind("Reporting_To_leve1") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField> --%>

                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="FieldForce Name">
                                <ControlStyle Width="90%"></ControlStyle>
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" Width="300px" BorderColor="Black"></ItemStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblsf_name" runat="server" Text='<%# Bind("Sf_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="HQ">
                                <ControlStyle Width="60%"></ControlStyle>
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" Width="200px" BorderColor="Black"></ItemStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblhq" runat="server" Text='<%# Bind("Sf_HQ") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="Designation">
                                <ControlStyle Width="10%"></ControlStyle>
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" Width="100px" BorderColor="Black"></ItemStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lbldesg" runat="server" Text='<%# Bind("sf_Designation_Short_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderStyle-Width="1%" ItemStyle-HorizontalAlign="center" HeaderText="GPS">
                                <HeaderTemplate>
                                    <asp:CheckBox ID="chkAll" runat="server" Text="GPS " onclick="SelectAllCheckboxes(this, '.GPS')" />
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <asp:CheckBox ID="chkId" runat="server" Font-Bold="true" CssClass="GPS" />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-Width="1%" ItemStyle-HorizontalAlign="center" HeaderText="GEO Fencing">
                                <HeaderTemplate>
                                    <asp:CheckBox ID="chkAll_G" runat="server" Text="GEO Fencing Doctor" onclick="SelectAllCheckboxes(this, '.GEO')" />
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <asp:CheckBox ID="chkfencing" runat="server" Font-Bold="true" CssClass="GEO" />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="GeoNeed" Visible="false">
                                <ControlStyle Width="90%"></ControlStyle>
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" Width="50px" BorderColor="Black"></ItemStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblGeoNeed" runat="server" Text='<%# Bind("GeoNeed") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>


                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="GeoFence" Visible="false">
                                <ControlStyle Width="90%"></ControlStyle>
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" Width="50px" BorderColor="Black"></ItemStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblGeoFence" runat="server" Text='<%# Bind("Geofence") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-Width="1%" ItemStyle-HorizontalAlign="center" HeaderText="GEO Fencing Chemist">
                                <HeaderTemplate>
                                    <asp:CheckBox ID="chkAll_chem" runat="server" Text="GEO Fencing Chemist" onclick="SelectAllCheckboxes(this, '.chem')" />
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <asp:CheckBox ID="chkfencingche" runat="server" Font-Bold="true" CssClass="chem" />
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderStyle-Width="1%" ItemStyle-HorizontalAlign="center" HeaderText="GEO Fencing Stock">
                                <HeaderTemplate>
                                    <asp:CheckBox ID="chkAll_stock" runat="server" Text="GEO Fencing Stock" onclick="SelectAllCheckboxes(this, '.stock')" />
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <asp:CheckBox ID="chkfencingstock" runat="server" Font-Bold="true" CssClass="stock" />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderStyle-Width="1%" ItemStyle-HorizontalAlign="center" HeaderText="GEO Fencing Hospital">
                                <HeaderTemplate>
                                    <asp:CheckBox ID="chkAll_Hospital" runat="server" Text="GEO Fencing Hospital" onclick="SelectAllCheckboxes(this, '.Hos')" />
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <asp:CheckBox ID="chkfencingHospital" runat="server" Font-Bold="true" CssClass="Hos" />
                                </ItemTemplate>
                            </asp:TemplateField>


                            <asp:TemplateField HeaderStyle-Width="9.5%" ItemStyle-HorizontalAlign="center" HeaderText="GEO Fencing Unlisted Doctor">
                                <HeaderTemplate>
                                    <asp:CheckBox ID="chkAll_Unlisted" runat="server" Text="GEO Fencing Unlisted Doctor" onclick="SelectAllCheckboxes(this, '.Unlst')" />
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <asp:CheckBox ID="chkfencingUnlisted" runat="server" Font-Bold="true" CssClass="Unlst" />
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="Chemist" Visible="false">
                                <ControlStyle Width="90%"></ControlStyle>
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" Width="50px" BorderColor="Black"></ItemStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblGeoChe" runat="server" Text='<%# Bind("GeoFencingche") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>


                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="stock" Visible="false">
                                <ControlStyle Width="90%"></ControlStyle>
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" Width="50px" BorderColor="Black"></ItemStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblGeostck" runat="server" Text='<%# Bind("GeoFencingstock") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>



                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="Hospital" Visible="false">
                                <ControlStyle Width="90%"></ControlStyle>
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" Width="50px" BorderColor="Black"></ItemStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblGeoHos" runat="server" Text='<%# Bind("GeoFencingcip") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="Unlisted" Visible="false">
                                <ControlStyle Width="90%"></ControlStyle>
                                <ItemStyle BorderStyle="Solid" BorderWidth="1px" Width="50px" BorderColor="Black"></ItemStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblGeoun" runat="server" Text='<%# Bind("GeoFencingulDr") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>

                        </Columns>
                        <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                    </asp:GridView>
                    <br />


                    <td align="center">
                        <asp:Button ID="btnUpdate" CommandName="Update" runat="server" Width="90px" Height="25px"
                            CssClass="BUTTON" Text="Save Setting" OnClick="btnUpdate_Click" />
                        <asp:Button ID="btnCancel" runat="server" Text="Cancel" Width="70px" Height="25px"
                            CssClass="BUTTON" />
                    </td>
                </asp:Panel>
            </center>
        </div>
    </form>
</body>
</html>
