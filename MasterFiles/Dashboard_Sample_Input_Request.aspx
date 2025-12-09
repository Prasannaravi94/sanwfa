<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Dashboard_Sample_Input_Request.aspx.cs" Inherits="MasterFiles_Dashboard_Sample_Input_Request"
    EnableEventValidation="false" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="content-type" content="text/html; charset=UTF-8" />
    <meta charset="UTF-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title></title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css" />
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css"
        integrity="sha384-BVYiiSIFeK1dGmJRAkycuHAHRg32OmUcww7on3RYdg4Va+PmSTsz/K68vbdEjh4u"
        crossorigin="anonymous" />
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap-theme.min.css"
        integrity="sha384-rHyoN1iRsVXV4nD0JutlnGaslCJuC7uwjduW9SVrLvRYooPp2bWYgmgJQIXwl/Sp"
        crossorigin="anonymous" />
    <link rel="stylesheet" href="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.12.2/css/bootstrap-select.min.css" />
    <link href="https://cdn.datatables.net/1.10.16/css/dataTables.bootstrap.min.css"
        rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.datatables.net/responsive/2.2.3/css/responsive.dataTables.min.css" />
    <link href="../css/pace/themes/blue/pace-theme-flash.css" rel="stylesheet" />
    <style>
        .blockUI.blockMsg.blockElement {
            border: none !important;
        }

        #loader {
            position: fixed;
            top: 50%;
            right: 50%;
            margin: auto;
        }

            #loader .dot {
                bottom: 0;
                height: 100%;
                left: 0;
                margin: auto;
                position: absolute;
                right: 0;
                top: 0;
                width: 87.5px;
            }

                #loader .dot::before {
                    border-radius: 100%;
                    content: "";
                    height: 87.5px;
                    left: 0;
                    position: absolute;
                    right: 0;
                    top: 0;
                    transform: scale(0);
                    width: 87.5px;
                }

                #loader .dot:nth-child(7n+1) {
                    transform: rotate(45deg);
                }

                    #loader .dot:nth-child(7n+1)::before {
                        animation: 0.8s linear 0.1s normal none infinite running load;
                        background: #00ff80 none repeat scroll 0 0;
                    }

                #loader .dot:nth-child(7n+2) {
                    transform: rotate(90deg);
                }

                    #loader .dot:nth-child(7n+2)::before {
                        animation: 0.8s linear 0.2s normal none infinite running load;
                        background: #00ffea none repeat scroll 0 0;
                    }

                #loader .dot:nth-child(7n+3) {
                    transform: rotate(135deg);
                }

                    #loader .dot:nth-child(7n+3)::before {
                        animation: 0.8s linear 0.3s normal none infinite running load;
                        background: #00aaff none repeat scroll 0 0;
                    }

                #loader .dot:nth-child(7n+4) {
                    transform: rotate(180deg);
                }

                    #loader .dot:nth-child(7n+4)::before {
                        animation: 0.8s linear 0.4s normal none infinite running load;
                        background: #0040ff none repeat scroll 0 0;
                    }

                #loader .dot:nth-child(7n+5) {
                    transform: rotate(225deg);
                }

                    #loader .dot:nth-child(7n+5)::before {
                        animation: 0.8s linear 0.5s normal none infinite running load;
                        background: #2a00ff none repeat scroll 0 0;
                    }

                #loader .dot:nth-child(7n+6) {
                    transform: rotate(270deg);
                }

                    #loader .dot:nth-child(7n+6)::before {
                        animation: 0.8s linear 0.6s normal none infinite running load;
                        background: #9500ff none repeat scroll 0 0;
                    }

                #loader .dot:nth-child(7n+7) {
                    transform: rotate(315deg);
                }

                    #loader .dot:nth-child(7n+7)::before {
                        animation: 0.8s linear 0.7s normal none infinite running load;
                        background: magenta none repeat scroll 0 0;
                    }

                #loader .dot:nth-child(7n+8) {
                    transform: rotate(360deg);
                }

                    #loader .dot:nth-child(7n+8)::before {
                        animation: 0.8s linear 0.8s normal none infinite running load;
                        background: #ff0095 none repeat scroll 0 0;
                    }

            #loader .lading {
                background-image: url("../images/loading.gif");
                background-position: 50% 50%;
                background-repeat: no-repeat;
                bottom: -40px;
                height: 20px;
                left: 0;
                position: absolute;
                right: 0;
                width: 180px;
            }

        @keyframes load {
            100% {
                opacity: 0;
                transform: scale(1);
            }
        }

        @keyframes load {
            100% {
                opacity: 0;
                transform: scale(1);
            }
        }

        .div_fixed {
            position: fixed;
            top: 350px;
            right: 10px;
        }
    </style>

    <script language="javascript" type="text/javascript">

        function isNumberKey(evt) {


            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                return false;
            }
            else {
                var name = $("#txtRate").val();

                var str = String.fromCharCode(charCode);
                if (parseInt(str) <= 60) {
                    return true;
                }
                else {
                    return false;
                }
            }
        }

        function FetchData_Grd(button) {
            // Get The base and Child controls

            var index = 0;


            var rowData = button.parentNode.parentNode;
            var rowIndex = (rowData.rowIndex) + 1;


            var rowscount = document.getElementById("<%= Grd_Samp_inp.ClientID %>").rows.length;
            var TargetBaseControl = document.getElementById('<%=this.Grd_Samp_inp.ClientID%>');

            // Get the all the control of the type Input in the basse contrl
            var inputList = TargetBaseControl.getElementsByTagName("input");
            // loop thorught the all textboxes

            var cnt = 0;
            var index = '';
            var cnt_Rate = 0;
            for (i = 2; i <= rowscount; i++) {
                if (i.toString().length == 1) {
                    index = cnt.toString() + i.toString();
                }
                else {
                    index = i.toString();
                }
                var txtRate = document.getElementById('Grd_Samp_inp_ctl' + index + '_txtRate');
                if (txtRate.value != "") {
                    cnt_Rate = parseInt(cnt_Rate) + parseInt(txtRate.value);

                    //if (parseInt(txtRate.value) <= 60) {
                    //}
                    //else {
                    //    document.getElementById("Grd_Samp_inp_ctl" + index + "_txtRate").value = "";
                    //}
                }
                $("#TxtQty_Tot").val(cnt_Rate);
            }

            if (cnt_Rate > 60) {
                alert("Only 60 qty in total can be allowed");

                if (rowIndex > 9) {
                    document.getElementById('Grd_Samp_inp_ctl' + rowIndex + '_txtRate').value = "";
                }
                else {
                    document.getElementById('Grd_Samp_inp_ctl0' + rowIndex + '_txtRate').value = "";
                }

                return false;
            }
        }


        function FetchData() {
            // Get The base and Child controls


            var index = 0;

            var rowscount = document.getElementById("<%= Grd_Samp_inp.ClientID %>").rows.length;
            var TargetBaseControl = document.getElementById('<%=this.Grd_Samp_inp.ClientID%>');

            // Get the all the control of the type Input in the basse contrl
            var inputList = TargetBaseControl.getElementsByTagName("input");
            // loop thorught the all textboxes

            var cnt = 0;
            var index = '';
            var cnt_Rate = 0;
            for (i = 2; i <= rowscount; i++) {
                if (i.toString().length == 1) {
                    index = cnt.toString() + i.toString();
                }
                else {
                    index = i.toString();
                }
                var txtRate = document.getElementById('Grd_Samp_inp_ctl' + index + '_txtRate');
                if (txtRate.value != "") {
                    cnt_Rate = parseInt(cnt_Rate) + parseInt(txtRate.value);

                    //if (parseInt(txtRate.value) <= 60) {
                    //}
                    //else {
                    //    document.getElementById("Grd_Samp_inp_ctl" + index + "_txtRate").value = "";
                    //}
                }
                $("#TxtQty_Tot").val(cnt_Rate);
            }

            if (cnt_Rate > 60) {
                alert("Only 60 qty in total can be allowed");
                document.getElementById('Grd_Samp_inp_ctl' + index + '_txtRate').value = "";
                return false;
            }
        }

        function isNumber(ev) {
            if (ev.type === "paste" || ev.type === "drop") {
                var textContent = (ev.type === "paste" ? ev.clipboardData : ev.dataTransfer).getData('text');
                return !isNaN(textContent) && textContent.indexOf(".") === -1;
            } else if (ev.type === "keydown") {
                if (ev.ctrlKey || ev.metaKey) {
                    return true
                };
                //                var keysToAllow = [8, 46, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57];

                // return keysToAllow.indexOf(ev.keyCode) > -1;


                var charCode = (ev.which) ? ev.which : ev.keyCode
                //if (charCode = 8 || charCode == 190 || charCode > 46) {  //8-->backspace , 46--> Delete  , 190 --> Dot(.)
                //    return true
                //}

                if (charCode == 190 || charCode == 8 || charCode == 9 || charCode == 35 || charCode == 36 || charCode == 37 || charCode == 39 || charCode == 46) {
                    return true
                }
                else {

                    var key = Number(ev.key) //Numbers only Access
                    if (isNaN(key) || ev.key === null) {
                        console.log("is not numeric")
                        return false;
                    }
                    else {
                        console.log("is numeric")
                        return true;
                    }
                }
                var key = Number(ev.key)
                if (isNaN(key) || ev.key === null) {
                    console.log("is not numeric")
                    return false;
                }
                else {
                    console.log("is numeric")
                    return true;
                }
            } else {
                return true
            }
        }
    </script>


</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
        <asp:UpdatePanel ID="upAdmDashboard" runat="server">
            <ContentTemplate>
                <nav class="navbar navbar-default">
                    <div class="container" style="margin-top: 12px;">
                        <div class="row">
                            <div class="col-sm-12">
                                <div class="row">
                                    <div class="col-md-4 col-sm-4">
                                        <div class="form-group form-group-sm">
                                            <asp:DropDownList ID="ddlFieldForce" runat="server" CssClass="selectpicker" data-live-search="true"  AutoPostBack="true" OnSelectedIndexChanged="ddlMonth_SelectedIndexChanged">
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                    <div class="col-md-4 col-sm-4">
                                        <div class="form-group form-group-sm">
                                            <div class="row">
                                                <div class="col-md-2 col-sm-2">
                                                    <asp:Label ID="Label2" runat="server" Text="Mode:"></asp:Label>
                                                </div>
                                                <div class="col-md-5 col-sm-5">
                                                    <asp:DropDownList ID="ddlMode" runat="server" CssClass="selectpicker" data-live-search="true" AutoPostBack="true" OnSelectedIndexChanged="ddlMonth_SelectedIndexChanged">
                                                        <asp:ListItem Value="S" Text="Sample"></asp:ListItem>
                                                        <asp:ListItem Value="I" Text="Input"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-4 col-sm-4">
                                        <div class="form-group form-group-sm">
                                            <div class="row">
                                                <div class="col-md-4 col-sm-4">
                                                    <asp:Label ID="lblFrom" runat="server" Text="Month/Year:"></asp:Label>
                                                </div>
                                                <div id="Div2" class="col-md-3 col-sm-3">
                                                    <asp:DropDownList ID="ddlMonth" runat="server" CssClass="form-control col-md-2 col-sm-2" AutoPostBack="true" OnSelectedIndexChanged="ddlMonth_SelectedIndexChanged">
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
                                                </div>
                                                <div id="Div3" class="col-md-3 col-sm-3">
                                                    <asp:DropDownList ID="ddlYear" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMonth_SelectedIndexChanged">
                                                    </asp:DropDownList>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-4 col-sm-4">
                                        <div class="form-group form-group-sm">
                                            <div class="row">
                                                <div class="col-md-4 col-sm-4">
                                                    <asp:Label ID="lblDate" runat="server" Text="Select Date:"></asp:Label>
                                                </div>
                                                <div id="dvDay" class="col-md-3 col-sm-3">
                                                    <asp:DropDownList ID="ddlDay" data-live-search="true" class="selectpicker" runat="server" Width="150px">
                                                    </asp:DropDownList>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-12 text-center">
                                <div class="row">
                                    <div class="form-group form-group-sm">
                                        <asp:Button ID="btnGo" runat="server" OnClick="btnGo_Click" CssClass="btn btn-primary" Text="Go"
                                            OnClientClick="showLoader('Search1')" />
                                        <asp:Button ID="btnback" runat="server" OnClick="btnback_Click" CssClass="btn btn-primary" Text="Back"
                                            OnClientClick="showLoader('Search1')" />
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </nav>
                <div id="main" class="container">
                    <div class="row">
                        <div class="col-sm-12">
                            <div class="panel panel-primary">
                                <div align="Right">
                                    <br />
                                    <asp:Button ID="btnClear" runat="server" CssClass="btn btn-primary" OnClientClick="showLoader('Search1')"
                                        Text="Clear" OnClick="btnClear_Click" Visible="false" />
                                </div>
                                <div class="panel-body">
                                    <div id="navbar">
                                        <ul class="nav navbar-nav navbar-right">
                                            <li>
                                                <li></li>
                                            </li>
                                        </ul>
                                    </div>

                                    <div class="row">
                                        <div class="col-sm-12">
                                            <div class="panel panel-primary">
                                                <div class="panel-body">
                                                    <div class="row">
                                                        <div class="container-fluid">
                                                            <div class="table-responsive">
                                                                <center>
                                                        <div>
                                                     <asp:Label ID="lblHeadLock" runat="server" Visible="false" CssClass="blink_me" Style="font-size: 18px; color: red; font-weight: bold;">"Sample/Input Request Locked... Please Contact Admin"</asp:Label>
                                                </div>
                                                            </center>
                                                                <asp:GridView ID="Grd_Samp_inp" runat="server" CssClass="table table-bordered table-hover tbSSBFS" EmptyDataText="No Records Found"
                                                                    HorizontalAlign="Center" AutoGenerateColumns="False" AllowSorting="true"
                                                                    OnRowDataBound="Grd_Samp_inp_RowDataBound">
                                                                    <HeaderStyle Font-Bold="False" />
                                                                    <PagerStyle CssClass="pgr"></PagerStyle>
                                                                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                                                    <Columns>
                                                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="Center">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblSNo" runat="server" Width="20px" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Trans_Slno" HeaderStyle-ForeColor="White" Visible="false">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblSl_No" runat="server" Text='<%# Bind("Trans_SlNo") %>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Product Code" HeaderStyle-ForeColor="White" Visible="false">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblProd_Code" runat="server" Text='<%# Bind("Sampl_input_Code") %>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Product Name" HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="Left">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblProd_Name" runat="server" Width="220px" Text='<%# Bind("Sampl_input_Name") %>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Pack" HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="center">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblPack" runat="server" Width="60px" Text='<%# Bind("Product_Sale_Unit") %>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Request Qty " HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="center">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox ID="txtRate" runat="server" SkinID="MandTxtBox" Width="80px" Height="25px" Style="text-align: center" onkeypress="return isNumber(event)" MaxLength="2"
                                                                                    Text='<%# Bind("Request_Qty") %>' onpaste="return isNumber(event)" onkeydown="return isNumber(event)"
                                                                                    ondrop="return false" onkeyup="FetchData_Grd(this)"></asp:TextBox>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Remarks " HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="center">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox ID="txtReason" runat="server" Width="280px" Height="40px" TextMode="MultiLine" MaxLength="30" Text='<%# Bind("Remarks") %>'></asp:TextBox>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>
                                                                    </Columns>
                                                                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                                                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                                                        VerticalAlign="Middle" />
                                                                </asp:GridView>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-12 text-center">
                                            <div class="row">
                                                <div class="form-group form-group-sm">
                                                    <%--  <asp:Button ID="btnSubmit" runat="server" OnClick="btnSave_Click" CssClass="btn btn-primary" Text="Save"
                                                        OnClientClick="javascript:return FetchData();" Visible="false" />--%>
                                                     <asp:Button ID="btnSave" runat="server"  CssClass="btn btn-primary"  OnClientClick="javascript:return FetchData();" 
                                        Text="Save" OnClick="btnSave_Click" Visible="false" />

                                                    <div class="div_fixed">
                                                        <br />
                                                        <br />
                                                        <asp:Label ID="lblQty_Tot" runat="server" Visible="false" Text="Total Qty:"
                                                            Font-Bold="true"></asp:Label>
                                                        &nbsp;&nbsp;
                    <asp:TextBox ID="TxtQty_Tot" runat="server" Visible="false" Enabled="false" Font-Bold="true"
                        Font-Names="Andalus" ForeColor="Red" Text-align="Center" BackColor="#d6e9c6"
                        BorderStyle="Solid" Width="50px"></asp:TextBox>

                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ddlFieldForce" />
                <asp:PostBackTrigger ControlID="ddlMonth" />
                <asp:PostBackTrigger ControlID="ddlYear" />
                <asp:PostBackTrigger ControlID="ddlMode" />
                <asp:PostBackTrigger ControlID="ddlDay" />

                <asp:PostBackTrigger ControlID="btnGo" />
                <asp:PostBackTrigger ControlID="btnback" />
            </Triggers>
        </asp:UpdatePanel>
    </form>
    <script src="https://code.jquery.com/jquery-3.3.1.min.js" integrity="sha256-FgpCb/KJQlLNfOu91ta32o/NMZxltwRo8QtmkMRdAu8="
        crossorigin="anonymous"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.11.0/umd/popper.min.js"
        integrity="sha384-b/U6ypiBEHpOf/4+1nzFpr53nxSS+GLCkfwBdFNTxtclqqenISfwAzpKaMNFNmj4"
        crossorigin="anonymous"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"
        integrity="sha384-Tc5IQib027qvyjSMfHjOMaLkfuWVxZxUPnCJA7l2mCWNIpG9mGCD8wGNIcPD7Txa"
        crossorigin="anonymous"></script>
    <script src="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.12.2/js/bootstrap-select.min.js"></script>
    <script src="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.12.2/js/i18n/defaults-*.min.js"></script>
    <script type="text/javascript" src="https://cdn.datatables.net/1.10.16/js/jquery.dataTables.min.js"></script>
    <script type="text/javascript" src="https://cdn.datatables.net/1.10.16/js/dataTables.bootstrap.min.js"></script>
    <script type="text/javascript" src="https://cdn.datatables.net/responsive/2.2.3/js/dataTables.responsive.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/raphael/2.1.0/raphael-min.js"></script>
    <script type="text/javascript" src="http://malsup.github.io/jquery.blockUI.js"></script>
    <script src="../css/pace/pace.js"></script>
    <script>
        $(document).ready(function () {
            $('.selectpicker').selectpicker();

            $('#tbSSBFS').DataTable({
                dom: 'Bfrtip',
                paging: false,
                searching: false,
                ordering: false,
                processing: true,
                info: false,
                buttons: []
            });
        });

        // Tooltips Initialization
        $(function () {
            $('[data-toggle="tooltip"]').tooltip()
        })
    </script>
    <script>
        function showLoader(loaderType) {
            if (loaderType == "Search1") {
                //$('#loader').show();
                document.getElementById("loader").style.display = '';
                $('html').block({
                    message: $('#loader'),
                    centerX: true,
                    centerY: true
                });
            }
        }
    </script>

</body>
<div class="container">
    <div class="row">
        <div id="loader" style="display: none;">
            <div class="dot">
            </div>
            <div class="dot">
            </div>
            <div class="dot">
            </div>
            <div class="dot">
            </div>
            <div class="dot">
            </div>
            <div class="dot">
            </div>
            <div class="dot">
            </div>
            <div class="dot">
            </div>
            <div class="lading">
            </div>
        </div>
    </div>
</div>
</html>
