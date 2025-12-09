<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FieldForceTracking.aspx.cs" Inherits="MIS_Reports_FieldForceTracking" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>FieldForce Tracking Report</title>
    <link type="text/css" rel="stylesheet" href="../css/style1.css" />
    <link rel="stylesheet" type="text/css" media="all" href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.7.2/themes/smoothness/jquery-ui.css" />
    <style type="text/css">
        input[type='text'], select, label {
            line-height: 22px;
            padding: 4px 6px;
            font-size: medium;
            border-radius: 7px;
            width: 100%;
            font-weight: normal;
        }
        .btnview {
            padding: 5px 19px;
        }
        .tentry td {
        padding:5px;
        }
    </style>
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>     
    <script src="https://cdnjs.cloudflare.com/ajax/libs/moment.js/2.11.1/moment.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.1/jquery.min.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {

            var today = new Date();
            var dd = today.getDate();
            var mm = today.getMonth() + 1; //January is 0!

            var yyyy = today.getFullYear();
            if (dd < 10) {
                dd = '0' + dd;
            }
            if (mm < 10) {
                mm = '0' + mm;
            }
            var today = dd + '/' + mm + '/' + yyyy;
            $('#txtFrom').val(today);
            $('#txtTo').val(today);




            $(document).on('click', '.btnview', function (e) {
                var sf_code = $("#ddlFieldForce").val();
                if (sf_code == "---Select Field Force---") { alert('Select Field Force'); $("#ddlFieldForce").focus(); return false; }

                var Fdt = $("#txtFrom").val();
                var Tdt = $("#txtTo").val();
                var SFName = $("#ddlFieldForce  option:selected").text();

                var str = 'rptFieldForceTracking.aspx?&SFCode=' + sf_code + '&FDate=' + Fdt + '&TDate=' + Tdt + '&SFName=' + SFName;

                window.open(str, "_blank", 'resizable=yes,toolbar=no,scrollbars=1,menubar=no,status=no,width=1100,height=700,left=0,top=0');
            });

        });
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div id="Divid" runat="server">
        </div>
        
    <center>
          <table class="tentry">
              <tr>
                  <td>
                    <label for="ddlFF" class="control-label">Field Force</label>
                  </td>
                  <td>
                       <asp:DropDownList ID="ddlFieldForce" runat="server" Style="min-width: 100px; width: 350px;FONT-SIZE: xx-small; COLOR: #000000; padding: 1px 3px  0.2em; Height:24px;BORDER-TOP-STYLE: groove;FONT-FAMILY: Verdana;BORDER-RIGHT-STYLE: groove;BORDER-LEFT-STYLE: groove;BORDER-BOTTOM-STYLE: groove; "></asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td>
                        <label id="Label4" class="control-label">From</label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtFrom" runat="server" Height="25px" onblur="this.style.backgroundColor='White'"
                        onfocus="this.style.backgroundColor='#E0EE9D'" onkeypress="Calendar_enterBa(event);" SkinID="MandTxtBox" TabIndex="9"
                        Width="145px"></asp:TextBox>
                        <asp:CalendarExtender ID="CalendarExtender1" Format="dd/MM/yyyy" runat="server" TargetControlID="txtFrom" />
                    </td>
                </tr>
                <tr>
                    <td>
                        <label id="Label5" class="control-label">To</label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtTo" runat="server" Height="25px" onblur="this.style.backgroundColor='White'"
                        onfocus="this.style.backgroundColor='#E0EE9D'" onkeypress="Calendar_enterBa(event);" SkinID="MandTxtBox" TabIndex="9"
                        Width="145px"></asp:TextBox>
                        <asp:CalendarExtender ID="CalendarExtender2" Format="dd/MM/yyyy" runat="server" TargetControlID="txtTo" />
                    </td>
                </tr>
                <tr>
                    <td align="center" colspan="2">
                    <a name="btnview" type="button" class="BUTTON btnview" style="width: 100px">View</a>
                </td>
            </tr>
        </table>
        </center>
    </form>
</body>
</html>

