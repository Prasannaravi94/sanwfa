<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Patient_Reg_Entry.aspx.cs"
    Inherits="MasterFiles_ActivityReports_Patient_Reg_Entry" %>
    
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <%--<script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>--%>
    <style type="text/css">
        body
        {
            background: #b6b7bc;
            font-size: .80em;
            font-family: "Helvetica Neue" , "Lucida Grande" , "Segoe UI" , Arial, Helvetica, Verdana, sans-serif;
            margin: 0px;
            padding: 0px;
            color: #696969;
        }
        
        a:link, a:visited
        {
            color: #034af3;
        }
        
        a:hover
        {
            color: #1d60ff;
            text-decoration: none;
        }
        
        a:active
        {
            color: #034af3;
        }
        
        p
        {
            margin-bottom: 10px;
            line-height: 1.6em;
        }
        
        
        /* HEADINGS   
----------------------------------------------------------*/
        
        h1, h2, h3, h4, h5, h6
        {
            font-size: 1.5em;
            color: #666666;
            font-variant: small-caps;
            text-transform: none;
            font-weight: 200;
            margin-bottom: 0px;
        }
        
        h1
        {
            font-size: 1.6em;
            padding-bottom: 0px;
            margin-bottom: 0px;
        }
        
        h2
        {
            font-size: 1.5em;
            font-weight: 600;
        }
        
        h3
        {
            font-size: 1.2em;
        }
        
        h4
        {
            font-size: 1.1em;
        }
        
        h5, h6
        {
            font-size: 1em;
        }
        
        /* this rule styles <h1> and <h2> tags that are the 
first child of the left and right table columns */
        .rightColumn > h1, .rightColumn > h2, .leftColumn > h1, .leftColumn > h2
        {
            margin-top: 0px;
        }
        
        
        /* PRIMARY LAYOUT ELEMENTS   
----------------------------------------------------------*/
        
        .page
        {
            width: 98%;
            background-color: #fff;
            margin: 20px auto 0px auto;
            border: 1px solid #496077;
        }
        
        .header
        {
            position: relative;
            margin: 0px;
            padding: 0px;
            background: #4b6c9e;
            width: 100%;
        }
        
        .header h1
        {
            font-weight: 700;
            margin: 0px;
            padding: 0px 0px 0px 20px;
            color: #f9f9f9;
            border: none;
           line-height: 2em; 
            font-size: 2em;
        }
        
        .main
        {
            padding: 0px 12px;
            margin: 12px 8px 8px 8px;
            min-height: 600px;
        }
        
        .leftCol
        {
            padding: 6px 0px;
            margin: 12px 8px 8px 8px;
            width: 200px;
            min-height: 200px;
        }
        
        .footer
        {
            color: #4e5766;
            padding: 8px 0px 0px 0px;
            margin: 0px auto;
            text-align: center;
            line-height: normal;
        }
        
        
        /* TAB MENU   
----------------------------------------------------------*/
        
        div.hideSkiplink
        {
            background-color: #3a4f63;
            width: 100%;
        }
        
        div.menu
        {
            padding: 4px 0px 4px 8px;
        }
        
        div.menu ul
        {
            list-style: none;
            margin: 0px;
            padding: 0px;
            width: auto;
        }
        
        div.menu ul li a, div.menu ul li a:visited
        {
            background-color: #465c71;
            border: 1px #4e667d solid;
            color: #dde4ec;
            display: block;
            line-height: 1.35em;
            padding: 4px 20px;
            text-decoration: none;
            white-space: nowrap;
        }
        
        div.menu ul li a:hover
        {
            background-color: #bfcbd6;
            color: #465c71;
            text-decoration: none;
        }
        
        div.menu ul li a:active
        {
            background-color: #465c71;
            color: #cfdbe6;
            text-decoration: none;
        }
        
        /* FORM ELEMENTS   
----------------------------------------------------------*/
        
        fieldset
        {
            margin: 1em 0px;
            padding: 1em;
            border: 1px solid #ccc;
        }
        
        fieldset p
        {
            margin: 2px 12px 10px 10px;
        }
        
        fieldset.login label, fieldset.register label, fieldset.changePassword label
        {
            display: block;
        }
        
        fieldset label.inline
        {
            display: inline;
        }
        
        legend
        {
            font-size: 1.1em;
            font-weight: 600;
            padding: 2px 4px 8px 4px;
        }
        
        input.textEntry
        {
            width: 320px;
            border: 1px solid #ccc;
        }
        
        input.passwordEntry
        {
            width: 320px;
            border: 1px solid #ccc;
        }
        
        div.accountInfo
        {
            width: 42%;
        }
        
        /* MISC  
----------------------------------------------------------*/
        
        .clear
        {
            clear: both;
        }
        
        .title
        {
            display: block;
            float: left;
            text-align: left;
            width: auto;
        }
        
        .loginDisplay
        {
            font-size: 1.1em;
            display: block;
            text-align: right;
            padding: 10px;
            color: White;
        }
        
        .loginDisplay a:link
        {
            color: white;
        }
        
        .loginDisplay a:visited
        {
            color: white;
        }
        
        .loginDisplay a:hover
        {
            color: white;
        }
        
        .failureNotification
        {
            font-size: 1.2em;
            color: Red;
        }
        
        .bold
        {
            font-weight: bold;
        }
        
        .submitButton
        {
            text-align: right;
            padding-right: 10px;
        }
        
        
        @import url('https://fonts.googleapis.com/css?family=Source+Code+Pro');
        
        body
        {
            background-image: url('');
            background-size: cover;
        }
        .nav
        {
            width: 240px;
            float: left;
            -webkit-transition: 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275) all;
            -moz-transition: 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275) all;
        }
        
        
        
        @import url('https://fonts.googleapis.com/css?family=Source+Code+Pro');
        
        body
        {
            background-image: url('');
            background-size: cover;
        }
        .nav
        {
            width: 240px;
            float: left;
            -webkit-transition: 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275) all;
            -moz-transition: 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275) all;
        }
        
        
        td.stylespc
        {
            padding-bottom: 5px;
            padding-right: 5px;
        }
        .mydropdownlist
        {
            font-size: 20px;
            padding: 5px 10px;
            border-radius: 5px; /*
color: #fff;
background-color: #cc2a41;*/
            font-weight: bold;
        }
        *
        {
            box-sizing: border-box;
        }
        
        html, body
        {
            margin: 0;
            padding: 0;
            width: 100%;
            width: 100%;
        }
        
        #wrapper
        {
            display: block;
            position: fixed;
            width: 100%;
            height: 100%;
        }
        
        #leftWrapper
        {
            display: inline-block;
            position: absolute;
            left: 0;
            margin: 0;
            padding: 0;
            width: 15em;
            height: 100%;
            background-color: #1e1e1e;
        }
        
        #listView
        {
            display: block;
            position: relative;
        }
        
        #listView li
        {
            display: block;
            list-style: none;
        }
        
        #listView li a
        {
            display: block;
            padding: 20px;
            color: #fff;
            font-family: sans-serif;
            font-size: 1.1em;
            text-decoration: none;
            border-top: 1px solid rgba(0, 0, 0, 0.5);
            border-bottom: 1px solid rgba(255, 255, 255, 0.04);
            -webkit-transition: all .20s ease;
            -moz-transition: all .20s ease;
            -o-transition: all .20s ease;
            transition: all .20s ease;
        }
        
        #rightWrapper
        {
            display: inline-block;
            position: absolute;
            left: 15em;
            margin: 0;
            padding: 0px 40px;
            width: calc(100% - 15em);
            height: 100%;
            overflow-y: scroll;
            background-color: #efefef;
            -webkit-transition: all .20s ease;
            -moz-transition: all .20s ease;
            -o-transition: all .20s ease;
            transition: all .20s ease;
        }
        
        #header
        {
            display: block;
            position: fixed;
            left: 15em;
            width: 100%;
            z-index: 999;
            background-color: #efefef;
            border-bottom: 2px solid rgba(0, 0, 0, 0.2);
            -webkit-transition: all .20s ease;
            -moz-transition: all .20s ease;
            -o-transition: all .20s ease;
            transition: all .20s ease;
        }
        
        #fullPage
        {
            display: inline-block;
            margin-left: 20px;
            padding: 10px;
            color: #1e1e1e;
            font-family: sans-serif;
            font-size: 2em;
            font-weight: bold;
            text-decoration: none;
            -webkit-transform: rotate(90deg);
            -moz-transform: rotate(90deg);
            -o-transform: rotate(90deg);
            transform: rotate(90deg);
        }
        
        #contentWrapper
        {
            display: block;
            position: relative;
            margin-top: 100px;
            width: 100%;
            height: 100%;
        }
        
        article
        {
            margin-bottom: 20px;
            color: #1e1e1e;
            font-family: sans-serif;
            font-size: 1em;
            text-decoration: none;
            background-color: #fff;
            border: 1px solid rgba(0, 0, 0, 0.1);
            border-bottom: 2px solid rgba(0, 0, 0, 0.1);
        }
        
        section
        {
            padding: 10px;
        }
        
        .article-header
        {
            padding: 10px;
            color: #fff;
            font-family: sans-serif;
            font-size: 1.5em;
            text-align: left;
            background-color: #2DCC70;
        }
        
        #showCase, #showCase section, #showCase section a
        {
            display: inline-block;
            padding: 10px;
            vertical-align: top;
            color: #1e1e1e;
            font-family: sans-serif;
            font-size: 1em;
            text-align: center;
            text-decoration: none;
            -webkit-transition: all .20s ease;
            -moz-transition: all .20s ease;
            -o-transition: all .20s ease;
            transition: all .20s ease;
        }
        
        #showCase
        {
            padding: 0;
        }
        
        #showCase section a
        {
            box-shadow: inset 0px -2px #2DCC70;
        }
        
        #showCase section a:hover
        {
            color: #fff;
            box-shadow: inset 0px -50px #2DCC70;
        }
        
        #social
        {
            text-align: center;
        }
        
        #social a
        {
            display: inline-block;
            width: 60px;
            height: 60px;
            box-shadow: inset 0px 0px;
        }
        
        #social a:hover
        {
            box-shadow: inset 0px 0px;
        }
        
        #social a img
        {
            max-width: 100%;
        }
        
        .full-page
        {
            left: 0 !important;
            width: 100% !important;
        }
        
        .list-item-active:after
        {
            content: "";
            position: absolute;
            margin-top: -65px;
            margin-left: 13.45em;
            width: 0;
            height: 0;
            border-top: 33px solid transparent;
            border-bottom: 33px solid transparent;
            border-right: 25px solid #2DCC70;
            -webkit-transition: all .20s ease;
            -moz-transition: all .20s ease;
            -o-transition: all .20s ease;
            transition: all .20s ease;
        }
        td.stylespc
        {
            padding-bottom: 10px;
            padding-right: 10px;
        }
           .mGrid
        {
            width: 100%;
            background-color: white;
            margin: 5px 0 10px 0;
            border: solid 1px black;
            border-collapse: collapse;
        }
        .mGrid td
        {
            padding: 2px;
            border: solid 1px black;
            color: black;
            border-color: black;
            border-left: solid 1px black;
            font-size: 12px;
            font-family: Calibri;
        }
        .mGrid th
        {
            padding: 4px 2px;
            color: black;
            background: #4b6c9e;
            border-color: black;
            border-left: solid 1px black;
            font-weight: bold;
            font-size: 13px;
            font-family: Calibri;
        }
        
        .mGrid .pgr
        {
            background: white;
        }
        .mGrid .pgr table
        {
            margin: 5px 0;
        }
        .mGrid .pgr td
        {
            border-width: 0;
            padding: 0 6px;
            border-left: solid 1px black;
            font-weight: bold;
            color: black;
            line-height: 12px;
        }
        .mGrid .pgr a
        {
            color: black;
            text-decoration: none;
        }
        .mGrid .pgr a:hover
        {
            color: #000;
            text-decoration: none;
        }
        .gridview1
        {
            background-color: #4b6c9e;
            border-style: none;
            padding: 2px;
            margin: 2% auto;
        }
        
        .gridview1 a
        {
            margin: auto 1%;
            border-style: none;
            border-radius: 50%;
            background-color: #444;
            padding: 5px 7px 5px 7px;
            color: #fff;
            text-decoration: none;
            -o-box-shadow: 1px 1px 1px #111;
            -moz-box-shadow: 1px 1px 1px #111;
            -webkit-box-shadow: 1px 1px 1px #111;
            box-shadow: 1px 1px 1px #111;
        }
        .gridview1 a:hover
        {
            background-color: #1e8d12;
            color: #fff;
        }
        .gridview1 td
        {
            border-style: none;
        }
        .gridview1 span
        {
            background-color: #ae2676;
            color: #fff;
            -o-box-shadow: 1px 1px 1px #111;
            -moz-box-shadow: 1px 1px 1px #111;
            -webkit-box-shadow: 1px 1px 1px #111;
            box-shadow: 1px 1px 1px #111;
            border-radius: 50%;
            padding: 5px 7px 5px 7px;
        }
         .mydropdownlist
        {
            font-size: 12px;
            padding: 4px 8px;
            border-radius: 4px;
            font-weight: bold;
            font-family: Verdana;
        }
    </style>
    <script type="text/javascript">
        $(function () {
            $("#fullPage").click(function () {
                $("#rightWrapper").toggleClass("full-page");
                $("#header").toggleClass("full-page");
            });
        })

        $(function () {
            $("#listView li").click(function () {
                if ($("#listView li").hasClass("list-item-active")) {
                    $("#listView li").removeClass("list-item-active");
                }
                $(this).addClass("list-item-active");
            });
        });
    </script>
    <link href="../Task_Management/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../Task_Management/css/bootstrap-select.min.css" />
     <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            $('#btnGo').click(function () {
                var Hosp = $('#<%=ddlHospital.ClientID%> :selected').text();
                if (Hosp == "--Select--") { alert("Select Hospital."); $('#ddlHospital').focus(); return false; }
                var Sf = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (Sf == "--Select--") { alert("Select FieldForce Name."); $('#ddlFieldForce').focus(); return false; }               

            });
            $('#btnSubmit').click(function () {
                var Hosp = $('#<%=ddlHospital.ClientID%> :selected').text();
                if (Hosp == "--Select--") { alert("Select Hospital."); $('#ddlHospital').focus(); return false; }

                var Sf = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (Sf == "--Select--") { alert("Select FieldForce Name."); $('#ddlFieldForce').focus(); return false; }

                if ($("#txtPatient").val() == "") { alert("Enter Patient."); $('#txtPatient').focus(); return false; }
                if ($('#rblGender input:checked').length == 0)
                { alert('Select Gender'); return false; }

                if ($("#txtmob").val() == "") { alert("Enter Mobile."); $('#txtmob').focus(); return false; }

                if ($("#txttown").val() == "") { alert("Enter Town."); $('#txttown').focus(); return false; }

                if ($("#txtadmDate").val() == "") { alert("Enter Admission Date."); $('#txtadmDate').focus(); return false; }
                if ($('#rdoPayment input:checked').length == 0)
                { alert('Select Payment'); return false; }

                var doc = $('#<%=ddlDoctor.ClientID%> :selected').text();
                if (doc == "---Select---") { alert("Select Referred Doctor."); $('#ddlDoctor').focus(); return false; }

            });

            

            $('#btnUpdate').click(function () {
                var Hosp = $('#<%=ddlHospital.ClientID%> :selected').text();
                if (Hosp == "--Select--") { alert("Select Hospital."); $('#ddlHospital').focus(); return false; }

                var Sf = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (Sf == "--Select--") { alert("Select FieldForce Name."); $('#ddlFieldForce').focus(); return false; }

                if ($("#txtPatient").val() == "") { alert("Enter Patient."); $('#txtPatient').focus(); return false; }
                if ($('#rblGender input:checked').length == 0)
                { alert('Select Gender'); return false; }

                if ($("#txtmob").val() == "") { alert("Enter Mobile."); $('#txtmob').focus(); return false; }

                if ($("#txttown").val() == "") { alert("Enter Town."); $('#txttown').focus(); return false; }

                if ($("#txtadmDate").val() == "") { alert("Enter Admission Date."); $('#txtadmDate').focus(); return false; }
                if ($('#rdoPayment input:checked').length == 0)
                { alert('Select Payment'); return false; }

                var doc = $('#<%=ddlDoctor.ClientID%> :selected').text();
                if (doc == "---Select---") { alert("Select Referred Doctor."); $('#ddlDoctor').focus(); return false; }

            });
        });
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
       <asp:ScriptManager ID="ScriptManager2" runat="server" EnablePageMethods="true">
        </asp:ScriptManager>
          
        <div class="page">
            <div class="header">
                <div class="title">
                    <h1>
                        Patient Registration Entry
                        <span style="position: absolute; right: 0;"> <asp:ImageButton ID="btnBack" ImageUrl="~/Images/Back_T.png"  Width="60px" runat="server" OnClick="btnBack_Click" /> </span>
                    </h1>
                </div>
                <div class="loginDisplay">
                    <asp:LoginView ID="HeadLoginView" runat="server" EnableViewState="false">
                        <AnonymousTemplate>
                            <a href="" id="HeadLoginStatus" runat="server"></a>
                        </AnonymousTemplate>
                        <%-- <LoggedInTemplate>
                        Welcome <span class="bold"><asp:LoginName ID="HeadLoginName" runat="server" /></span>!
                        [ <asp:LoginStatus ID="HeadLoginStatus" runat="server" LogoutAction="Redirect" LogoutText="Log Out" LogoutPageUrl="~/"/> ]
                    </LoggedInTemplate>--%>
                    </asp:LoginView>
                </div>
                <div class="clear hideSkiplink">
                    <%-- <asp:Menu ID="NavigationMenu" runat="server" CssClass="menu" 
                    EnableViewState="false" IncludeStyleBlock="false" Orientation="Horizontal">
                    <Items>
                        <asp:MenuItem NavigateUrl="" Text="Create Task"/>                        
                        <asp:MenuItem NavigateUrl="" Text="View Task"/>                       
                    </Items>
                </asp:Menu>--%>
                </div>
            </div>
            <div class="main">
                <center>
                    <table>
                        <tr>
                            <td align="left" class="stylespc">
                                <asp:Label ID="lblhosp" runat="server" Text="Hospital Name" Font-Bold="true" Font-Size="16px"
                                    Font-Names="verdana" ForeColor="#4b6c9e"></asp:Label>
                            </td>
                            <td align="left" class="stylespc">
                                <div class="row-fluid">
                                    <asp:DropDownList ID="ddlHospital" runat="server" data-live-search="true" class="selectpicker">
                                    </asp:DropDownList>
                                </div>
                            </td>
                            <td align="left" class="stylespc">
                                <asp:Label ID="lblFF" runat="server" Text="FieldForce Name" Font-Bold="true" Font-Size="16px"
                                    Font-Names="verdana" ForeColor="#4b6c9e"></asp:Label>
                            </td>
                            <td align="left" class="stylespc">
                                <div class="row-fluid">
                                    <asp:DropDownList ID="ddlFieldForce" AutoPostBack="true" runat="server" data-live-search="true" class="selectpicker" OnSelectedIndexChanged="ddlFieldForce_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </div>
                            </td>
                            <td align="left" class="stylespc">
                             <%--   <asp:Button runat="server" ID="btnGo" Text="Go" Style="background-color: #4b6c9e; color: White;
                                    font-weight: bold" OnClick="btnGo_Click" />--%>
                            </td>
                        </tr>
                    </table>
                </center>
                <hr style="width: 100%" />
                <asp:Panel ID="pnlpat" runat="server" Enabled="false">
                <h2 style="color: #4b6c9e; padding-bottom: 10px; padding-top: 0px;">
                    Patient Details</h2>
                <center>
                <asp:HiddenField ID="hdnmode" runat="server" />
                    <table width="70%">
                        <tr>
                            <td>
                                <table>
                                    <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="lblPatient" runat="server" Width="200px"  Font-Bold="true" Font-Size="14px" Font-Names="Verdana">Name of the Patient</asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <asp:TextBox ID="txtPatient" Width="200px" Height="30px" placeholder="Patient Name"  runat="server"></asp:TextBox>
                                        </td>
                                    </tr>
                                      <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label14" runat="server" Text="Gender" Font-Bold="true" Font-Size="14px" Font-Names="Verdana"></asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <asp:RadioButtonList ID="rblGender" CssClass="Radio" runat="server" RepeatColumns="3"
                                               >
                                                <asp:ListItem Value="Male">&nbsp;Male&nbsp; </asp:ListItem>
                                                <asp:ListItem Value="Female">&nbsp;Female</asp:ListItem>
                                            </asp:RadioButtonList>
                                        </td>
                                    </tr>
                                     <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label5" runat="server" Text="Mobile No" Font-Bold="true" Font-Size="14px" Font-Names="Verdana"></asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <asp:TextBox ID="txtmob" onkeypress="CheckNumeric(event);" autocomplete="off"  Width="200px" MaxLength="10" Height="30px" runat="server"></asp:TextBox>
                                        </td>
                                    </tr>
                                   
                                    <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label10" runat="server" Text="Name of Referred Doctor" Font-Bold="true" Font-Size="14px" Font-Names="Verdana"></asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <%--    <asp:TextBox ID="txtRDoc" Width="200px" runat="server"></asp:TextBox>--%>
                                            <asp:DropDownList ID="ddlDoctor" runat="server" Width="200px" CssClass="mydropdownlist">
                                            </asp:DropDownList>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label12" runat="server" Text="Referred Doctor Hospital" Font-Bold="true" Font-Size="14px" Font-Names="Verdana"></asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <asp:TextBox ID="txtRHos" autocomplete="off"  Width="200px" Height="30px" runat="server"></asp:TextBox>
                                        </td>
                                    </tr>
                                     <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label15" runat="server" Text="Manual Patient Id" Font-Bold="true" Font-Size="14px" Font-Names="Verdana"></asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <asp:TextBox ID="txtmpid" onkeypress="AlphaNumeric_NoSpecialChars(event);" autocomplete="off" Width="200px" Height="30px" MaxLength="25" runat="server"></asp:TextBox>
                                            <div id="error_msg"></div>

                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td>
                                <table>
                                    <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label4" runat="server" Width="120px" Text="Reg No" Font-Bold="true" Font-Size="14px" Font-Names="Verdana"></asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <asp:TextBox ID="txtReg" autocomplete="off"  Width="200px" Height="30px" runat="server"></asp:TextBox>
                                        </td>
                                    </tr>
                                     <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label2" runat="server" Font-Bold="true" Font-Size="14px" Font-Names="Verdana">Patient Town</asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <asp:TextBox ID="txttown" autocomplete="off"  Width="200px" Height="30px" runat="server" ></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label6" runat="server" Text="Guardian Name" Font-Bold="true" Font-Size="14px" Font-Names="Verdana"></asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <asp:TextBox ID="txtgurd" autocomplete="off"  Width="200px" Height="30px" runat="server"></asp:TextBox>
                                        </td>
                                    </tr>
                                      <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label9" runat="server" Text="Doctor Town" Font-Bold="true" Font-Size="14px" Font-Names="Verdana"></asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <asp:TextBox ID="txtDtown" autocomplete="off"  Width="200px" Height="30px" runat="server"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label7" runat="server" Text="Email ID" Font-Bold="true" Font-Size="14px" Font-Names="Verdana"></asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <asp:TextBox ID="txtEmail" autocomplete="off"  Width="200px" Height="30px" runat="server"></asp:TextBox>
                                        </td>
                                    </tr>
                                  
                                  
                                </table>
                            </td>
                            <td>
                                <table>
                                    <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label1" runat="server" Width="150px" Text="Admission Date" Font-Bold="true" Font-Size="14px" Font-Names="Verdana"></asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <asp:TextBox ID="txtadmDate"  autocomplete="off" runat="server" Width="200px" Height="30px" CssClass="AdmDate"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label3" runat="server" Text="Age" Font-Bold="true" Font-Size="14px" Font-Names="Verdana"></asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <asp:TextBox ID="txtage" onkeypress="CheckNumeric(event);" runat="server"  autocomplete="off" Width="200px" Height="30px"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label8" runat="server"  Text="G. Mobile No if any" Font-Bold="true" Font-Size="14px" Font-Names="Verdana"> </asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <asp:TextBox ID="txtGmob" onkeypress="CheckNumeric(event);" runat="server" MaxLength="10" autocomplete="off"  Width="200px" Height="30px"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label11" runat="server" Text="Doctor Mobile No" Font-Bold="true" Font-Size="14px" Font-Names="Verdana"></asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <asp:TextBox ID="txtDMob" onkeypress="CheckNumeric(event);" runat="server" MaxLength="10" autocomplete="off"  Width="200px" Height="30px"></asp:TextBox>
                                        </td>
                                    </tr>
                                   <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label13" runat="server" Text="Remarks" Font-Bold="true" Font-Size="14px" Font-Names="Verdana"></asp:Label>
                                        </td>
                                        <td align="left" class="stylespc">
                                            <asp:TextBox ID="txtRemark" autocomplete="off"  Width="200px" Height="30px" runat="server"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" class="stylespc">
                                            <asp:Label ID="Label16" runat="server" Text="Payment Method" Font-Bold="true" Font-Size="14px" Font-Names="Verdana"></asp:Label>
                                        </td>
                                          <td>
                                              <asp:RadioButtonList ID="rdoPayment" runat="server" Width="100px">
                                                  <asp:ListItem Value="Cash">Cash</asp:ListItem>
                                                  <asp:ListItem Value="Cashless">Cashless</asp:ListItem>
                                              </asp:RadioButtonList>
                                          </td>
                                        <%--<td align="left" class="stylespc">
                                            <asp:Checkbox ID="chckCash" Text="Cash" Width="200px" Height="30px" runat="server" ></asp:Checkbox>
                                        </td>
                                          <td align="left" class="stylespc">
                                            <asp:Checkbox ID="chckCashless" Text="Cashless"  Width="200px" Height="30px" runat="server"></asp:Checkbox>
                                        </td>--%>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                    </table>
                    <br />

                   <asp:HiddenField ID="hidPatient_Id" runat="server" />
                      
                          <asp:Button ID="btnSubmit" runat="server" Text="Save" CssClass="savebutton" OnClick="btnSubmit_Click" visible="true"   />
                    <asp:Button ID="btnUpdate" runat="server" Text="Update" Visible="false"  OnClick="btnUpdate_Click" />  
                            <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="savebutton"  onclick="btnClear_Click"   />


<%--                     <asp:Button ID="btnSubmit" runat="server" Text="Save" OnClick="btnSubmit_Click" />  
                <asp:Button ID="btnUpdate" runat="server" Text="Update" Visible="false"  OnClick="btnUpdate_Click" />  
                <asp:Button ID="btnReset" runat="server" Text="Clear" OnClick="btnClear_Click" />--%>
                       

                   <%-- <asp:Button ID="btnSave" runat="server" Text="Save" Width="60px" Height="25px" Style="background-color: #4b6c9e;
                        color: White; font-weight: bold" OnClick="btnSave_Click" OnClientClick="return fncheck()" />
                    &nbsp;&nbsp;
                    <asp:Button ID="btnClear" runat="server" Text="Clear" Width="60px" Height="25px"
                        Style="background-color: #4b6c9e; color: White; font-weight: bold" 
                        OnClientClick="return clearall() "/>--%>
                </center>
                    </asp:Panel>
                <hr style="width: 100%" />
                                <h2 style="color: #4b6c9e; padding-bottom: 10px; padding-top: 0px;">
                    Patient List</h2>
                 
                <asp:GridView ID="grdPatient" runat="server" Width="95%" HorizontalAlign="Center" AutoGenerateColumns="false"
                    CssClass="mGrid" EmptyDataText="No Records Found" GridLines="Both" PagerStyle-CssClass="pgr"
                    AllowPaging="true" PageSize="10"  AlternatingRowStyle-CssClass="alt" 
                     OnPageIndexChanging="OnPageIndexChanging"  OnRowUpdating="grdPatient_RowUpdating" 
                                        OnRowEditing="grdPatient_RowEditing" OnRowCancelingEdit="grdPatient_RowCancelingEdit"  OnRowCommand="grdPatient_RowCommand"
 >
                                        
                    
                    <PagerStyle CssClass="gridview1"></PagerStyle>
                    <SelectedRowStyle BackColor="BurlyWood" />
                  
                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                    <Columns>
                        <asp:TemplateField HeaderText="S.No" HeaderStyle-ForeColor="white" ItemStyle-HorizontalAlign="Center" HeaderStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblSNo" runat="server" Text='<%#  (grdPatient.PageIndex * grdPatient.PageSize) +((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="sf Code" Visible="false">
                            <ItemTemplate>
                                <asp:Label ID="lblSfcode" runat="server" Text='<%#Eval("SF_Code")%>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="SL No"  Visible="false">
                            <ItemTemplate>
                                <asp:Label ID="lblSlNo" runat="server" Text='<%#Eval("Sl_No")%>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="ID No" HeaderStyle-ForeColor="white" HeaderStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblPatientId" runat="server" Text='<%#Eval("ID_No")%>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                       
                        <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Patient Name"  HeaderStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblPatientName" runat="server" Text='<%# Bind("Name_Of_Patient") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                           <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Patient Town"  HeaderStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lbltown" runat="server" Text='<%# Bind("Patient_Town") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Patient Mobile No" HeaderStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblMobile" runat="server" Text='<%# Bind("Patient_Mobile_No") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderStyle-ForeColor="White" HeaderText="Refered Doctor" ItemStyle-Width="280px" HeaderStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                 <asp:Label ID="lblRDoctor" runat="server" Text='<%# Bind("Ref_Doc_Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderStyle-ForeColor="White" HeaderText="Doctor Mobile No" HeaderStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lbldmobile" runat="server" Text='<%# Bind("Ref_Doc_Mobile_No") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Manual Patient Id"  HeaderStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblMPatientId" runat="server" Text='<%# Bind("Enterable_Manual_PID") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Payment Method"  HeaderStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblpaymentmode" runat="server" Text='<%# Bind("Payment_Mode") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                          <asp:TemplateField HeaderText="Edit">
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="lnkEdit" runat="server" CommandArgument='<%# Eval("ID_No") %>' CommandName="Edit">Edit
                                                    </asp:LinkButton>
                                                </ItemTemplate>
                                  </asp:TemplateField>


                         <asp:TemplateField HeaderText="Deactivate">
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="lnkDeactivate" runat="server" CommandArgument='<%# Eval("ID_No") %>' CommandName="Deactivate" OnClientClick="return confirm('Do you want to Deactivate the Patient');">Deactivate
                                                    </asp:LinkButton>
                                                </ItemTemplate>
                               </asp:TemplateField>
                     
            
                    </Columns>
                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                        VerticalAlign="Middle" />
                </asp:GridView>
         
            </div>
            <div class="clear">
            </div>
        </div>
    </div>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
    <script src="../Task_Management/js/bootstrap.min.js" type="text/javascript"></script>
    <script src="../Task_Management/js/bootstrap-select.min.js" type="text/javascript"></script>
    <script src="https://ajax.aspnetcdn.com/ajax/jquery/jquery-1.8.0.js"></script>
    <script src="https://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.22/jquery-ui.js"></script>
    <link rel="Stylesheet" href="https://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.10/themes/redmond/jquery-ui.css" />
    <script>
        $(document).ready(function () {

            $("#txtPatient").autocomplete({

                source: function (request, response) {
                    var FF = $("#ddlFieldForce").val();
                    var Hos = $("#ddlHospital").val();
                    var pat = $('#txtPatient').val()
                    var param = pat + "^" + FF + "^" + Hos;

                    $.ajax({
                        url: "Patient_Reg_Entry.aspx/getPatient",
                        //  data: JSON.stringify(param),
                        data: '{PName:' + JSON.stringify(param) + '}',
                        dataType: "json",
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        dataFilter: function (data) { return data; },
                        success: function (data) {
                            console.log(JSON.stringify(data));
                            response($.map(data.d, function (item) {
                                // console.log({  Name: item.EmpName });
                                return {
                                    value: item.PName + " (" + item.PTown + " - " + item.PMob + ")"

                                }
                            }))
                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {
                            var err = eval("(" + XMLHttpRequest.responseText + ")");
                            alert(err.Message)
                            // console.log("Ajax Error!");  
                        }
                    });
                },
                minLength: 2, //This is the Char length of inputTextBox  
                select: function (event, ui) {
                    $(this).val(ui.item.label); // display the selected text
                    var userid = ui.item.value;
                    var FF = $("#ddlFieldForce").val();
                    var Hos = $("#ddlHospital").val();
                    var param = userid + "^" + FF + "^" + Hos;
                    $.ajax({
                        type: "POST",
                        url: "Patient_Reg_Entry.aspx/GetPersonDetails",


                        data: '{name: "' + param + '" }',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (response) {
                            if (response.d != '') {
                                var user = JSON.parse(response.d);
                                if (user.mode != 'App') {
                                    $('#txtReg').val(user.Id_No);
                                }
                                //  $('#lblId').html(user.Id);
                                //  $('#lblName').html(user.Name);
                                $('#txtPatient').val(user.Name);
                                $('#txtgurd').val(user.Guard);
                                $('#txttown').val(user.Town);
                                $('#txtmob').val(user.Mob);
                                $('#txtage').val(user.Age);
                                $('#txtEmail').val(user.Email);
                                $('#txtGmob').val(user.Gmob);

                                $('#txtRHos').val(user.Ref_Hos);
                                $('#txtDtown').val(user.Ref_Town);
                                $('#txtDMob').val(user.Ref_Mob);
                                $('#txtRemark').val(user.Remark);
                                $('#hdnmode').val(user.mode);
                             
                               
                              
                                                                $('#ddlDoctor option').map(function () {
                                                                    if ($(this).val() == user.Ref_Doc) return this;
                                                                }).attr('selected', 'selected');
//                                var radio = $("[id*=rblGender] label:contains('" + user.Gender + "')").closest("td").find("input");
//                                radio.attr("checked", "checked");
                                return false;
                            }
                            else {
                                //  $('#lblId').html('no datafound');

                                $('#txtgurd').html('');
                                $('#txttown').html('');
                                $('#txtmob').html('');
                            }
                        },
                        error: function (response) {
                            alert(response.responseText);
                        }
                    });
                }
            });
        });
    </script>
    <script src="https://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.7.js" type="text/javascript"></script>
    <script src="https://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/jquery-ui.js" type="text/javascript"></script>
    <link href="https://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/themes/humanity/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript" language="javascript">
        var today = new Date();
        var lastDate = new Date(today.getFullYear(), today.getMonth(0) - 1, 31);
        var year = today.getFullYear() - 1;


        var dd = today.getDate();
        var mm = today.getMonth() + 01; //January is 0!
        var yyyy = today.getFullYear();

        var j = jQuery.noConflict();
        j(document).ready(function () {
            j('.AdmDate').datepicker
            ({


                dateFormat: 'dd/mm/yy'
                //                yearRange: "2010:2017",
            });


        });              
    </script>
    </form>
</body>
</html>
