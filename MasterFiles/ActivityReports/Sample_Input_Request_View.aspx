<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Sample_Input_Request_View.aspx.cs" Inherits="MasterFiles_ActivityReports_Sample_Input_Request_View" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    
    <title>Sample/Input Request View</title>
    <link type="text/css" rel="Stylesheet" href="../../css/rptMissCall.css" />
    <link type="text/css" rel="stylesheet" href="../../css/Grid.css" />
    <link type="text/css" rel="stylesheet" href="../../css/style.css" /> 
    <script type="text/javascript">
        var popUpObj;
        function showModalPopUp(sfcode, fmon, fyr, sfname) {
            popUpObj = window.open("Rpt_Sample_Input_Request_View.aspx?sfcode=" + sfcode + "&FMonth=" + fmon + "&FYear=" + fyr + "&sf_name=" + sfname,
                        "ModalPopUp",
                        "toolbar=no," +
                        "scrollbars=yes," +
                        "location=no," +
                        "statusbar=no," +
                        "menubar=no," +
                        "addressbar=no," +
                        "resizable=yes," +
                        "width=900," +
                        "height=600," +
                        "left = 0," +
                        "top=0"
                        );
            popUpObj.focus();

            $(popUpObj.document.body).ready(function () {
                var ImgSrc = "https://s4.postimg.org/j1heaetwt/loading16.gif"
                $(popUpObj.document.body).append('<div><p style="color:blue;margin-top:10%;margin-left:40%;">Loading Please Wait....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style="width:310px;height:300px;position:fixed;top:20%;left:30%;"  alt="" /></div>');
            });

        }
        
    </script>
   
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
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript">
        function showLoader(loaderType) {
            if (loaderType == "Search1") {
                document.getElementById("loaderSearchddlSFCode").style.display = '';
            }
        }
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
            $('#btnGo').click(function () {
                var sfcode = $('#<%=ddlFieldForce.ClientID%> :selected').val();
                var sfname = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (sfname == "---Select Clear---") { alert("Select Field Force Name."); $('#ddlFieldForce').focus(); return false; }
                var FMont = $('#<%=ddlFMonth.ClientID%> :selected').val();
                var FMonth = $('#<%=ddlFMonth.ClientID%> :selected').text();
                if (FMonth == "---Select---") { alert("Select From Month."); $('#ddlFMonth').focus(); return false; }
                var FYea = $('#<%=ddlFYear.ClientID%> :selected').val();
                var FYear = $('#<%=ddlFYear.ClientID%> :selected').text();
                if (FYear == "---Select---") { alert("Select From Year."); $('#ddlFYear').focus(); return false; }

                var frmMonth = $('#ddlFMonth').find(":selected").index();
                var ToMonth = $('#ddlTMonth').find(":selected").index();               
                
                var SMCode = $('#<%=hdnSfCode.ClientID%>').val();

                    if (SMCode == 1 ) {
                        var sfcode = '<%= Session["sf_code"].ToString() %>';
                        var sfname = '<%= Session["sf_name"].ToString() %>';
                        var fmon = $('#<%=ddlFMonth.ClientID%> :selected').val();
                        var fyr = $('#<%=ddlFYear.ClientID%> :selected').val();

                        showModalPopUp(sfcode, fmon, fyr, sfname) 
                    }
                    else if (SMCode == 3 || SMCode == 2) {
                        var sfcode = $('#<%=ddlFieldForce.ClientID%> :selected').val();
                        var sfname = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                        var fmon = $('#<%=ddlFMonth.ClientID%> :selected').val();
                        var fyr = $('#<%=ddlFYear.ClientID%> :selected').val();

                        showModalPopUp(sfcode, fmon, fyr, sfname)
                    }
            });
        });
    </script>

    <link href="//netdna.bootstrapcdn.com/bootstrap/3.2.0/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/css/bootstrap-select.min.css" />

</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:HiddenField ID="hdnSfCode" runat="server" />
            <div id="Divid" runat="server">
            </div>
            <center>
                <br />
                <table>
                   <tr>
                        <td align="left" style="padding-bottom: 5px; padding-right: 5px;">
                            <asp:Label ID="lblFF" runat="server" Text="FieldForce Name" SkinID="lblMand"></asp:Label>
                        </td>

                        <td align="left" style="padding-bottom: 5px; padding-right: 5px;">
                            <div id="dvState" class="row-fluid">
                                <asp:DropDownList ID="ddlFieldForce" data-live-search="true" class="selectpicker" runat="server" SkinID="ddlRequired" Width="250px">
                                </asp:DropDownList>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" style="padding-bottom: 5px; padding-right: 5px;">
                            <asp:Label ID="Label1" runat="server" SkinID="lblMand" Text="Month"></asp:Label>
                        </td>
                        <td align="left" style="padding-bottom: 5px; padding-right: 5px;">
                            <div id="Div2" class="row-fluid">
                                <asp:DropDownList ID="ddlFMonth" data-live-search="true" class="selectpicker" runat="server" SkinID="ddlRequired" Width="250px" >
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
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" style="padding-bottom: 5px; padding-right: 5px;">
                            <asp:Label ID="Label2" runat="server" SkinID="lblMand" Text="Year"></asp:Label>
                        </td>
                        <td align="left" style="padding-bottom: 5px; padding-right: 5px;">
                            <div id="Div3" class="row-fluid">
                                <asp:DropDownList ID="ddlFYear" data-live-search="true" class="selectpicker" runat="server" SkinID="ddlRequired" Width="250px" >
                                </asp:DropDownList>
                            </div>
                        </td>
                    </tr>
                </table>
                <br /> 
                <asp:Button ID="btnGo" runat="server" Width="40px" Height="25px" Text="View" CssClass="BUTTON" />
            </center>
        </div>

         <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
            <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.2/js/bootstrap.min.js"></script>
            <script src="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/js/bootstrap-select.min.js"></script>
    </form>
</body>
</html>
