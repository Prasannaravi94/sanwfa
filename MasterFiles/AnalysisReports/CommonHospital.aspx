<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CommonHospital.aspx.cs" Inherits="MasterFiles_AnalysisReports_CommonHospital" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Common Hospital - Dump</title>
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
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div id="Divid" runat="server"></div>
            <br />

            <br />
            <br />
            <br />

            <center>

                <asp:linkbutton ID="btnSubmit" runat="server" Text="Download Excel" OnClick="btnSubmit_Click" Font-Size="Medium" Font-Bold="true"/>
               &nbsp&nbsp&nbsp
                <asp:linkbutton ID="btnCSV" runat="server" Text="Download CSV" OnClick="btnCSV_Click" Font-Size="Medium" Font-Bold="true"/>
            </center>

            <br />

            <br />
            <br />


        </div>
    </form>
</body>
</html>

