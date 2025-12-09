    <%@ Page Language="C#" AutoEventWireup="true" CodeFile="AutoMailingReports.aspx.cs" Inherits="MasterFiles_Options_SetupScreen" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Auto Mailing Reports</title>
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.datatables.net/1.10.16/css/jquery.dataTables.min.css" rel="stylesheet" />
    <link href="https://cdn.datatables.net/responsive/2.2.1/css/responsive.dataTables.min.css" rel="stylesheet" />
    <link href="../../css/Font-Awesome-4.7.0/css/font-awesome.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.3.0/css/datepicker.css" rel="stylesheet" type="text/css" />
    <style>
        input[type="checkbox"], input[type="radio"]
        {
            position: absolute;
            right: 9000px;
        }

            /*Check box*/
            input[type="checkbox"] + label:before
            {
                content: "\f096";
                font-family: "FontAwesome";
                speak: none;
                font-style: normal;
                font-weight: normal;
                font-variant: normal;
                text-transform: none;
                line-height: 1;
                -webkit-font-smoothing: antialiased;
                width: 1em;
                display: inline-block;
                margin-right: 5px;
            }

            input[type="checkbox"]:checked + label:before
            {
                content: "\f14a";
                color: #2980b9;
                animation: effect 250ms ease-in;
            }

            input[type="checkbox"]:disabled + label
            {
                color: #aaa;
            }

                input[type="checkbox"]:disabled + label:before
                {
                    content: "\f0c8";
                    color: #ccc;
                }

            /*Radio box*/

            input[type="radio"] + label:before
            {
                content: "\f10c";
                font-family: "FontAwesome";
                speak: none;
                font-style: normal;
                font-weight: normal;
                font-variant: normal;
                text-transform: none;
                line-height: 1;
                -webkit-font-smoothing: antialiased;
                width: 1em;
                display: inline-block;
                margin-right: 5px;
            }

            input[type="radio"]:checked + label:before
            {
                content: "\f192";
                color: #8e44ad;
                animation: effect 250ms ease-in;
            }

            input[type="radio"]:disabled + label
            {
                color: #aaa;
            }

                input[type="radio"]:disabled + label:before
                {
                    content: "\f111";
                    color: #ccc;
                }

        /*Radio Toggle*/

        .toggle input[type="radio"] + label:before
        {
            content: "\f204";
            font-family: "FontAwesome";
            speak: none;
            font-style: normal;
            font-weight: normal;
            font-variant: normal;
            text-transform: none;
            line-height: 1;
            -webkit-font-smoothing: antialiased;
            width: 1em;
            display: inline-block;
            margin-right: 10px;
        }

        .toggle input[type="radio"]:checked + label:before
        {
            content: "\f205";
            color: #16a085;
            animation: effect 250ms ease-in;
        }

        .toggle input[type="radio"]:disabled + label
        {
            color: #aaa;
        }

            .toggle input[type="radio"]:disabled + label:before
            {
                content: "\f204";
                color: #ccc;
            }


        @keyframes effect
        {
            0%
            {
                transform: scale(0);
            }

            25%
            {
                transform: scale(1.3);
            }

            75%
            {
                transform: scale(1.4);
            }

            100%
            {
                transform: scale(1);
            }
        }

        .loading
        {
            display: none !important;
        }

        /* The switch - the box around the slider */
        .switch
        {
            position: relative;
            display: inline-block;
            width: 60px;
            height: 34px;
        }

            /* Hide default HTML checkbox */
            .switch input
            {
                display: none;
            }

        /* The slider */
        .slider
        {
            position: absolute;
            cursor: pointer;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-color: #ccc;
            -webkit-transition: .4s;
            transition: .4s;
        }

            .slider:before
            {
                position: absolute;
                content: "";
                height: 26px;
                width: 26px;
                left: 4px;
                bottom: 4px;
                background-color: white;
                -webkit-transition: .4s;
                transition: .4s;
            }

        input:checked + .slider
        {
            background-color: #2196F3;
        }

        input:focus + .slider
        {
            box-shadow: 0 0 1px #2196F3;
        }

        input:checked + .slider:before
        {
            -webkit-transform: translateX(26px);
            -ms-transform: translateX(26px);
            transform: translateX(26px);
        }

        /* Rounded sliders */
        .slider.round
        {
            border-radius: 34px;
        }

            .slider.round:before
            {
                border-radius: 50%;
            }
    </style>




</head>
<body>
    <form id="form1" runat="server">
        <div>
            <ucl:Menu ID="menu1" runat="server" />
            <br />
            <asp:UpdatePanel ID="upStateWiseHoliday" runat="server">
                <ContentTemplate>
                    <div class="container-fluid" style="background-color: white; width: 95%;">
                        <div class="row">
                            <div class="col-sm-12">
                                <div class="row">
                                    <div class="col-sm-12">
                                        <br />
                                        <asp:GridView ID="gvAutoMail" runat="server" CssClass="table table-bordered table-hover" CellSpacing="0"
                                            AutoGenerateColumns="false" OnDataBound="gvAutoMail_DataBound">
                                            <Columns>
                                                <asp:TemplateField HeaderText="Sl No" HeaderStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblSlNo" runat="server" Text='<%# Container.DataItemIndex + 1 %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Report Name" HeaderStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblRptName" runat="server"></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Required From YYYY-MM" HeaderStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <%--<asp:DropDownList ID="ddlRqMnthFrom" runat="server" AutoPostBack="true" CssClass="form-control"
                                                            OnSelectedIndexChanged="ddlRqMnthFrom_SelectedIndexChanged">
                                                            <asp:ListItem Value="0">---Select---</asp:ListItem>
                                                            <asp:ListItem Value="1">January</asp:ListItem>
                                                            <asp:ListItem Value="2">February</asp:ListItem>
                                                            <asp:ListItem Value="3">March</asp:ListItem>
                                                            <asp:ListItem Value="4">April</asp:ListItem>
                                                            <asp:ListItem Value="5">May</asp:ListItem>
                                                            <asp:ListItem Value="6">June</asp:ListItem>
                                                            <asp:ListItem Value="7">July</asp:ListItem>
                                                            <asp:ListItem Value="8">August</asp:ListItem>
                                                            <asp:ListItem Value="9">September</asp:ListItem>
                                                            <asp:ListItem Value="10">October</asp:ListItem>
                                                            <asp:ListItem Value="11">November</asp:ListItem>
                                                            <asp:ListItem Value="12">December</asp:ListItem>
                                                        </asp:DropDownList>--%>
                                                        <div id="datepicker" class="input-group date" data-date-format="yyyy-mm" style="width: 150px;">
                                                            <asp:TextBox ID="txtRqFrom" runat="server" AutoPostBack="true" ClientIDMode="Static"
                                                                CssClass="form-control rqFrom" OnTextChanged="txtRqFrom_TextChanged"></asp:TextBox>
                                                            <span class="input-group-addon"><i class="glyphicon glyphicon-calendar"></i></span>
                                                        </div>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Required To YYYY-MM" HeaderStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <%--<asp:DropDownList ID="ddlRqMnthTo" runat="server" AutoPostBack="true" CssClass="form-control"
                                                            OnSelectedIndexChanged="ddlRqMnthTo_SelectedIndexChanged" Enabled="false">
                                                            <asp:ListItem Value="0">---Select---</asp:ListItem>
                                                            <asp:ListItem Value="1">January</asp:ListItem>
                                                            <asp:ListItem Value="2">February</asp:ListItem>
                                                            <asp:ListItem Value="3">March</asp:ListItem>
                                                            <asp:ListItem Value="4">April</asp:ListItem>
                                                            <asp:ListItem Value="5">May</asp:ListItem>
                                                            <asp:ListItem Value="6">June</asp:ListItem>
                                                            <asp:ListItem Value="7">July</asp:ListItem>
                                                            <asp:ListItem Value="8">August</asp:ListItem>
                                                            <asp:ListItem Value="9">September</asp:ListItem>
                                                            <asp:ListItem Value="10">October</asp:ListItem>
                                                            <asp:ListItem Value="11">November</asp:ListItem>
                                                            <asp:ListItem Value="12">December</asp:ListItem>
                                                        </asp:DropDownList>--%>
                                                        <div id="datepicker" class="input-group date" data-date-format="yyyy-mm" style="width: 150px;">
                                                            <asp:TextBox ID="txtRqTo" runat="server" AutoPostBack="true" ClientIDMode="Static"
                                                                CssClass="form-control rqTo" Enabled="false" OnTextChanged="txtRqTo_TextChanged"></asp:TextBox>
                                                            <span class="input-group-addon"><i class="glyphicon glyphicon-calendar"></i></span>
                                                        </div>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Required Date" HeaderStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <div id="datepicker" class="input-group date" data-date-format="yyyy-MM-dd" style="width: 150px;">
                                                            <asp:TextBox ID="txtRqDate" runat="server" AutoPostBack="true" ClientIDMode="Static"
                                                                CssClass="form-control rqdate" Enabled="false" OnTextChanged="txtRqDate_TextChanged"></asp:TextBox>
                                                            <span class="input-group-addon"><i class="glyphicon glyphicon-calendar"></i></span>
                                                        </div>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <%-- <asp:HiddenField ID="rblPeriod" Value="2" runat="server"></asp:HiddenField>--%>
                                                <asp:TemplateField HeaderText="Enable Periodic" HeaderStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:RadioButtonList ID="rblPeriod" CssClass="radiostyle" runat="server">
                                                            <asp:ListItem Value="0" Text="None" Selected="True"></asp:ListItem>
                                                            <asp:ListItem Value="1" Text="Daily"></asp:ListItem>
                                                            <asp:ListItem Value="2" Text="Weekly"></asp:ListItem>
                                                            <asp:ListItem Value="3" Text="Monthly"></asp:ListItem>
                                                        </asp:RadioButtonList>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Subject" HeaderStyle-HorizontalAlign="Center" Visible="false">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtSubject" runat="server" Enabled="false" TextMode="MultiLine"
                                                            CssClass="form-control" Style="resize: none"></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Content" HeaderStyle-HorizontalAlign="Center" Visible="false">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtContent" runat="server" Enabled="false" TextMode="MultiLine" CssClass="form-control" Style="resize: none"></asp:TextBox>
                                                        <asp:TextBox ID="txthdnContent" runat="server" Visible="false" TextMode="MultiLine"></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Mail To" HeaderStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtEMail" runat="server" Enabled="false" CssClass="form-control"  Width="350px" Height="100px" ></asp:TextBox>


<%--                                                               <asp:RegularExpressionValidator ID="retxtEMail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Please enter valid email addresses separated by ; and in the following format xxxx@xxxx.com" Font-Bold="True" ForeColor="Red" ValidationExpression="^\s*((\s*[a-zA-Z0-9\._%-]+@[a-zA-Z0-9\.-]+\.[a-zA-Z]{2,4}\s*[;]{1}\s*){1,100}?)?([a-zA-Z0-9\._%-]+@[a-zA-Z0-9\.-]+\.[a-zA-Z]{2,4})\s*$"></asp:RegularExpressionValidator>--%>

                                                     <asp:RegularExpressionValidator ID="retxtEMail" runat="server" ControlToValidate="txtEMail" 
                                             ErrorMessage="Please enter a valid E-mail ID for multilple use ';' to seperate !" ValidationExpression="\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*([;]\s*\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*)*"></asp:RegularExpressionValidator>
                                                       
                                                      


                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderStyle-HorizontalAlign="Center">
                                                    <%--<HeaderTemplate>
                                                        <label class="switch">
                                                            <asp:CheckBox ID="chkHSelect" runat="server" onclick="CheckAll(this)" />
                                                            <span class="slider round"></span>
                                                        </label>
                                                    </HeaderTemplate>--%>
                                                    <ItemTemplate>
                                                        <label class="switch">
                                                            <asp:CheckBox ID="chkSelect" runat="server" />
                                                            <span class="slider round"></span>
                                                        </label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                        <br />
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-sm-12">
                                        <div class="form-group" align="center">
                                            <asp:Button runat="server" ID="btnSubmit" Text="Submit" OnClick="btnSubmit_Click"
                                                ValidationGroup="vgSubmit" CssClass="btn btn-primary" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>
        </div>
    </form>
    <script src="https://code.jquery.com/jquery-1.12.4.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
    <script src="https://cdn.datatables.net/1.10.16/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.10.16/js/dataTables.bootstrap.min.js"></script>
    <script src="https://cdn.datatables.net/responsive/2.2.1/js/dataTables.responsive.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.3.0/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="http://malsup.github.io/jquery.blockUI.js"></script>
    <script>
        $(document).ready(function () {

          $('#<%=btnSubmit.ClientID%>').click(function () {
                $('#<%=upStateWiseHoliday.ClientID%>').block({
                    message: '<h1>Please Wait...</h1>',
                    css: {
                        border: '3px solid #a00',
                        padding: '10px',
                        fontWeight: 'bold'
                    }
                });
            });

            $('#<%=gvAutoMail.ClientID%>').DataTable({
                "searching": false,
                "paging": false,
                "paging": false,
                "info": false,
                "ordering": false,
            });

            Sys.WebForms.PageRequestManager.getInstance().add_endRequest(EndRequestHandler);
            function EndRequestHandler(sender, args) {
                $(".rqdate").datepicker({
                    format: 'yyyy-mm-dd',
                    autoclose: true,
                    todayHighlight: true,
                    startDate: new Date()
                });

                $(".rqFrom").datepicker({
                    format: "yyyy-mm",
                    autoclose: true,
                    endDate: '+0d',
                    startView: "months",
                    minViewMode: "months"
                });

                $(".rqTo").datepicker({
                    format: "yyyy-mm",
                    autoclose: true,
                    endDate: '+0d',
                    startView: "months",
                    minViewMode: "months"
                });
            }



            $(".rqdate").datepicker({
                format: 'yyyy-mm-dd',
                autoclose: true,
                todayHighlight: true,
                startDate: new Date()
            });

            $(".rqFrom").datepicker({
                format: "yyyy-mm",
                autoclose: true,
                endDate: '+0d',
                startView: "months",
                minViewMode: "months"
            });

            $(".rqTo").datepicker({
                format: "yyyy-mm",
                autoclose: true,
                endDate: '+0d',
                startView: "months",
                minViewMode: "months"
            });
        });

       

        function CheckAll(oCheckbox) {
            var gvAutoMail = document.getElementById("<%=gvAutoMail.ClientID %>");
            for (i = 1; i < gvAutoMail.rows.length; i++) {
                gvAutoMail.rows[i].cells[0].getElementsByTagName("INPUT")[0].checked = oCheckbox.checked;
                SetDatePicker();
            }
        }
    </script>
</body>
</html>
