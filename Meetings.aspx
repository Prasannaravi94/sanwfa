<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Meetings.aspx.cs" Inherits="Meetings" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="css/bootstrap-4.3.1-dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="css/jquery-confirm.min.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
    <div>
    </div>
    <script src="JsFiles/jquery-3.4.1.js" type="text/javascript"></script>
    <script src="JsFiles/jquery-confirm.min.js" type="text/javascript"></script>
    <script type="text/javascript">
        window.onload = function () {

            var loc = window.location.href + '';

            if (loc.indexOf('http://') == 0) {
                window.location.assign = loc.replace('http://', 'https://');
                top.location = loc.replace('http://', 'https://');
            }
        }
        function Success() {
            $.confirm({
                title: 'Success!',
                content: 'Status Updated!',
                buttons: {
                    ok: function () {
                        window.close();
                    }
                }
            });

        }

        function RedirectPage(url) {
            window.location.href = url;
        }
    </script>
    <div class="container justify-content-center shadow p-3 mb-5 mt-2 bg-white rounded">
        <div class="row d-flex justify-content-center">
            <asp:Panel ID="Panel1" runat="server">
            </asp:Panel>
        </div>
    </div>
    </form>
</body>
</html>
