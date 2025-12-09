<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ListedDrEdit2.aspx.cs" Inherits="MasterFiles_MR_ListedDoctor_ListedDrEdit2" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Src="~/UserControl/MenuUserControl_TP.ascx" TagName="Menu" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MR_TP_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Bulk Edit - Listed Doctor</title>
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
    <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
    <style type="text/css">
        .modal
        {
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
        .loading
        {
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
         .ddl {
            border: 1px solid #1e90ff;
            border-radius: 4px;
            margin: 2px;
            font-size: 11px;
            font-family: calibri;
            -webkit-appearance: none;
            width: 300px;
            background-image: url('css/download%20(2).png');
            background-position: 88px;
            background-position: 88px;
            background-repeat: no-repeat;
            text-indent: 0.01px; /*in firefox*/
        }

        .marRight
        {
            margin-right: 35px;
        }
        .normal
        {
            background-color: white;
        }
        .highlight_clr
        {
            background-color: lightblue;
        }
        .border
        {
            text-decoration: line-through Red;
        }
        .closeLoginPanel
        {
            font-family: Verdana, Helvetica, Arial, sans-serif;
            height: 14px;
            font-size: 11px;
            font-weight: bold;
            position: absolute;
            top: -2px;
            right: 1px;
        }
        
        .closeLoginPanel a
        {
            background-color: Yellow;
            cursor: pointer;
            color: Black;
            text-align: center;
            text-decoration: none;
            padding: 3px;
        }
    </style>
    <link href="../../../JScript/DateJs/AlertCSS.css" rel="stylesheet" type="text/css" />
    <script src="../../../JScript/DateJs/ValidationAlertJs.js" type="text/javascript"></script>
    <script type="text/javascript">

        function Validate_1() {
            var gridView = $("table[id*=grdDoctor]");
            var dropdownList = $("table[id*=grdDoctor] select");

            var GvLength = $("table[id*=grdDoctor] tr:not(:first)").length;

            selected = $("table[id*=grdDoctor]  tr td select");

            Len = $("table[id*=grdDoctor]  tr td select").length;
            //alert(Len);

            Textbox = $("table[id*=grdDoctor] tr td input:text");

            TxtLen = $("table[id*=grdDoctor] tr td input:text").length;

            if (GvLength > 0) {

                for (var i = 0; i < Len; i++) {

                    var ddlTerritory = $(selected[i]).closest("td").find("select[id$='Territory_Code'] option:selected").text();
                    var ddlSpecial = $(selected[i]).closest("td").find("select[id$='Doc_Special_Code'] option:selected").text();
                    var ddlCategory = $(selected[i]).closest("td").find("select[id$='Doc_Cat_Code'] option:selected").text();
                    var ddlQualication = $(selected[i]).closest("td").find("select[id$='Doc_QuaCode'] option:selected").text();
                    var ddlClass = $(selected[i]).closest("td").find("select[id$='Doc_ClsCode'] option:selected").text();


                    //                   var Address = $(Textbox[i]).closest("td").find("[id$='ListedDR_Address1']").val();
                    //                   var Lst_DOB = $(Textbox[i]).closest("td").find("[id$='ListedDR_DOB']").val();
                    //                   var Lst_DOW = $(Textbox[i]).closest("td").find("[id$='ListedDR_DOW']").val();
                    //                   var No_Of_Visit = $(Textbox[i]).closest("td").find("[id$='No_of_Visit']").val();
                    //                   var Lst_Mobile = $(Textbox[i]).closest("td").find("[id$='ListedDR_Mobile']").val();
                    //                   var Lst_Phone = $(Textbox[i]).closest("td").find("[id$='ListedDR_Phone']").val();
                    //                   var Lst_Email = $(Textbox[i]).closest("td").find("[id$='ListedDR_EMail']").val();



                    for (var j = 0; j < TxtLen; j++) {

                        var Lst_Dr_Name = $(Textbox[j]).closest("td").find("[id$='ListedDr_Name']").val();

                        if (Lst_Dr_Name == "") {

                            createCustomAlert("Please Enter Doctor Name");
                            $(this).focus();
                            return false;

                        }
                        else {
                        }
                    }

                    if (ddlTerritory == "---Select---") {

                        createCustomAlert("Please Select Territory");
                        $(this).focus();
                        return false;
                    }
                    else if (ddlSpecial == "---Select---") {
                        createCustomAlert("Please Select Speciality");
                        $(this).focus();
                        return false;
                    }
                    else if (ddlCategory == "---Select---") {
                        createCustomAlert("Please Select Category");
                        $(this).focus();
                        return false;
                    }
                    else if (ddlQualication == "---Select---") {
                        createCustomAlert("Please Select Qualification");
                        $(this).focus();
                        return false;
                    }
                    else if (ddlClass == "---Select---") {
                        createCustomAlert("Please Select Class");
                        $(this).focus();
                        return false;
                    }

                    else if (Lst_Dr_Name == "") {

                        createCustomAlert("Please Enter Doctor Name");
                        $(this).focus();
                        return false;

                    }
                    else {
                    }

                }

            }

        }

    </script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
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
    <script src="http://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.7.js" type="text/javascript"></script>
    <script src="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/jquery-ui.js" type="text/javascript"></script>
    <link href="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/themes/humanity/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript">

        var j = jQuery.noConflict();
        j(document).ready(function () {
            j('.DOBDate').datepicker
            ({
                changeMonth: true,
                changeYear: true,
                yearRange: '1930:' + new Date().getFullYear().toString(),
                //                yearRange: "2010:2017",
                dateFormat: 'dd/mm/yy'
            });
        });
            
    </script>
    <script type="text/javascript">

        function checkAll(obj1) {

        }  
      

    </script>
    <script type="text/javascript">

        function checkAll1(obj1) {

        }


    </script>
</head>
<body>
    <form id="form1" runat="server" name="frmquickproduct_entry" method="post">
    <div>
        <div id="Divid" runat="server">
        </div>
        <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
        </asp:ToolkitScriptManager>
        <%--<ucl:Menu ID="menu1" runat="server" />--%>
        <asp:Panel ID="pnlsf" runat="server" HorizontalAlign="Right" CssClass="marRight">
            <asp:Label ID="lblTerrritory" runat="server" Visible="true" Font-Names="Tahoma"></asp:Label>
        </asp:Panel>
        <table id="Table1" runat="server" width="90%">
            <tr>
                <td align="right" style="margin-right: 25px">
                    <%--      <asp:Label ID="lblTerrritory" runat="server" Font-Size="12px" Font-Names="Verdana" Visible="true"></asp:Label>--%>
                </td>
            </tr>
            <tr>
                <td align="right" colspan="2">
                    <asp:Button ID="btnBack" CssClass="BUTTON" Text="Back" runat="server" OnClick="btnBack_Click" />
                </td>
            </tr>
        </table>
        <center>
            <table border="0" cellpadding="3" cellspacing="3" id="tblLocationDtls" align="center"
                width="80%">
                <tr>
                    <td rowspan="" align="center">
                        <asp:Label ID="lblTitle" runat="server" Width="180px" Text="Select the Fields to Edit"
                            TabIndex="6" BorderColor="#E0E0E0" BorderStyle="None" Font-Bold="True" Font-Names="Verdana"
                            Font-Size="Small" ForeColor="BlueViolet">
                        </asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="left">
                        <asp:CheckBoxList ID="CblDoctorCode" CssClass="Checkbox" runat="server" Style="margin-left: 200px; white-space:nowrap;" 
                            RepeatColumns="6" RepeatDirection="Horizontal" Width="900px" Font-Names="Verdana"
                            Font-Size="13px" >
                            <asp:ListItem Value="Territory_Code">&nbsp;Territory</asp:ListItem>
                            <asp:ListItem Value="Doc_Special_Code">&nbsp;Speciality</asp:ListItem>
                            <asp:ListItem Value="Doc_Cat_Code">&nbsp;Category</asp:ListItem>
                            <asp:ListItem Value="Doc_QuaCode">&nbsp;Qualification</asp:ListItem>
                            <asp:ListItem Value="Doc_ClsCode">&nbsp;Class</asp:ListItem>
                            <asp:ListItem Value="ListedDR_Address1">&nbsp;Address</asp:ListItem>
                            <asp:ListItem Value="ListedDR_DOB">&nbsp;DOB</asp:ListItem>
                            <asp:ListItem Value="ListedDR_DOW">&nbsp;DOW</asp:ListItem>
                            <asp:ListItem Value="No_of_Visit">&nbsp;No of Visit</asp:ListItem>
                            <asp:ListItem Value="ListedDR_Mobile">&nbsp;Mobile No</asp:ListItem>
                            <asp:ListItem Value="ListedDR_Phone">&nbsp;Telephone No</asp:ListItem>
                            <asp:ListItem Value="ListedDR_EMail">&nbsp;EMail ID</asp:ListItem>
                            <asp:ListItem Value="ListedDr_Name">&nbsp;Listed Dr Name</asp:ListItem>
                             <asp:ListItem Value="ListedDr_PinCode">&nbsp;Pin Code</asp:ListItem> 
                               <asp:ListItem Value="Doctor_Type">&nbsp;Doctor Type</asp:ListItem>   
                            <asp:ListItem Value="Geo_Tag_Count">&nbsp;Geo Tag Count</asp:ListItem> 
                            <asp:ListItem Value="City">&nbsp;City</asp:ListItem>  
                            <asp:ListItem Value="ListedDr_Avg_Patients">&nbsp;Avg no of patients per day</asp:ListItem> 
                             <asp:ListItem Value="Privileged_Customer">&nbsp;Privileged Customer</asp:ListItem>  
                            <asp:ListItem Value="ListedDr_Class_Patients">&nbsp;Class of patients</asp:ListItem>  
                            <asp:ListItem Value="ListedDr_Consultation_Fee">&nbsp;Consultation Fees</asp:ListItem> 
                         <asp:ListItem Value="ListedDr_Profile">&nbsp;Working Place</asp:ListItem>    
                        </asp:CheckBoxList>
                    </td>
                </tr>
            </table>
            <br />
            <table>
                <tr>
                    <td style="width: 15%" />
                    <td width="40%">
                        <asp:Label ID="lblType" runat="server" SkinID="lblMand" Text="Search By"></asp:Label>
                        <asp:DropDownList ID="ddlSrch" runat="server" SkinID="ddlRequired" AutoPostBack="true"
                            TabIndex="1" OnSelectedIndexChanged="ddlSrch_SelectedIndexChanged">
                            <asp:ListItem Text="ALL" Value="1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Doctor Speciality" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Doctor Category" Value="3"></asp:ListItem>
                            <asp:ListItem Text="Doctor Qualification" Value="4"></asp:ListItem>
                            <asp:ListItem Text="Doctor Class" Value="5"></asp:ListItem>
                            <%-- <asp:ListItem Text="Doctor Territory" Value="6"></asp:ListItem>--%>
                            <asp:ListItem Text="Doctor Name" Value="7"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:TextBox ID="txtsearch" runat="server" CssClass="TEXTAREA" Visible="false"></asp:TextBox>
                        <asp:DropDownList ID="ddlSrc2" runat="server" AutoPostBack="false" Visible="false"
                            OnSelectedIndexChanged="ddlSrc2_SelectedIndexChanged" SkinID="ddlRequired" TabIndex="4">
                        </asp:DropDownList>
                    </td>
                    <td align="left" width="40%" style="vertical-align: bottom">
                        <asp:Button ID="btnOk" runat="server" CssClass="BUTTON" Width="35px" Height="25px"
                            Text="Go" OnClick="btnOk_Click" />
                        &nbsp;
                        <asp:Button ID="btnClr" CssClass="BUTTON" runat="server" Width="60px" Height="25px"
                            Text="Clear" OnClick="btnClr_Click" />
                    </td>
                </tr>
            </table>
            <br />
            <center>
                <table runat="server" id="tblDoctor" visible="false" width="90%">
                    <tr>
                        <td>
                            <asp:UpdatePanel ID="updatepanel1" runat="server">
                                <ContentTemplate>
                                    <asp:GridView ID="grdDoctor" runat="server" Width="100%" HorizontalAlign="Center"
                                        OnRowDataBound="grdDoctor_RowDataBound" OnRowCreated="grdListedDR_RowCreated"
                                        AutoGenerateColumns="false" EmptyDataText="No Records Found" GridLines="None"
                                        CssClass="mGridImg" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt">
                                        <HeaderStyle Font-Bold="False" />
                                        <SelectedRowStyle BackColor="BurlyWood" />
                                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                        <Columns>
                                            <asp:TemplateField HeaderText="S.No">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Doctor_Code" Visible="false">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblDoctorCode" runat="server" Text='<%#Eval("ListedDrCode")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Doctor" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="ListedDrName" runat="server" SkinID="TxtBxAllowSymb" Width="165px"
                                                        Text='<%# Bind("ListedDr_Name") %>'></asp:Label>
                                                </ItemTemplate>
                                                <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Territory" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="Territory_Code" runat="server" Width="140px" SkinID="ddlRequired"
                                                        DataSource="<%# FillTerritory() %>" DataTextField="Territory_Name" DataValueField="Territory_Code">
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Speciality" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="Doc_Special_Code" runat="server" SkinID="ddlRequired" DataSource="<%# FillSpeciality() %>"
                                                        DataTextField="Doc_Special_SName" DataValueField="Doc_Special_Code">
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Category" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="Doc_Cat_Code" runat="server" SkinID="ddlRequired" DataSource="<%# FillCategory() %>"
                                                        DataTextField="Doc_Cat_SName" DataValueField="Doc_Cat_Code">
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Qualification" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="Doc_QuaCode" runat="server" SkinID="ddlRequired" DataSource="<%# FillQualification() %>"
                                                        DataTextField="Doc_QuaName" DataValueField="Doc_QuaCode">
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Class" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="Doc_ClsCode" runat="server" SkinID="ddlRequired" DataSource="<%# FillClass() %>"
                                                        DataTextField="Doc_ClsSName" DataValueField="Doc_ClsCode">
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Address" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="ListedDR_Address1" SkinID="TxtBxAllowSymb" runat="server" Width="700px"
                                                        Text='<%# Bind("ListedDR_Address1") %>'></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="DOB" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <%--<asp:TextBox ID="ListedDR_DOB"  SkinID="TxtBxAllowSymb" onkeypress="Calendar_enter(event);" runat="server" MaxLength="12" Text='<%# Bind("ListedDR_DOB") %>'></asp:TextBox>--%>
                                                    <asp:TextBox ID="ListedDR_DOB" SkinID="TxtBxAllowSymb" runat="server" CssClass="DOBDate"
                                                        MaxLength="12" Text='<%# Bind("ListedDR_DOB") %>'></asp:TextBox>
                                                    <%-- <asp:CalendarExtender   
                                            ID="CalendarExtender1" Format="dd/MM/yyyy"  
                                            TargetControlID="ListedDR_DOB"                                               
                                            runat="server" /> --%>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="DOW" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <%-- <asp:TextBox ID="ListedDR_DOW"  SkinID="TxtBxAllowSymb" onkeypress="Calendar_enter(event);"  runat="server" MaxLength="12" Text='<%# Bind("ListedDR_DOW") %>'></asp:TextBox>--%>
                                                    <asp:TextBox ID="ListedDR_DOW" SkinID="TxtBxAllowSymb" runat="server" MaxLength="12"
                                                        CssClass="DOBDate" Text='<%# Bind("ListedDR_DOW") %>'></asp:TextBox>
                                                    <%-- <asp:CalendarExtender   
                                            ID="CalendarExtender2" Format="dd/MM/yyyy"  
                                            TargetControlID="ListedDR_DOW"                                               
                                            runat="server" /> --%>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="No of Visit" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="No_of_Visit" SkinID="TxtBxAllowSymb" runat="server" MaxLength="5"
                                                        Text='<%# Bind("No_of_Visit") %>'></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Mobile No" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="ListedDR_Mobile" onkeypress="CheckNumeric(event);" SkinID="TxtBxAllowSymb"
                                                        runat="server" MaxLength="12" Text='<%# Bind("ListedDR_Mobile") %>'></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Telephone No" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="ListedDR_Phone" onkeypress="CheckNumeric(event);" SkinID="TxtBxAllowSymb"
                                                        runat="server" MaxLength="12" Text='<%# Bind("ListedDR_Phone") %>'></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="EMail ID" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="ListedDR_EMail" SkinID="TxtBxAllowSymb" runat="server" MaxLength="25"
                                                        Text='<%# Bind("ListedDR_EMail") %>'></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Territory" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtTerritory" runat="server" SkinID="TxtBxAllowSymb" Width="400px"></asp:TextBox>
                                                    <asp:HiddenField ID="hdnTerritoryId" runat="server"></asp:HiddenField>
                                                    <asp:PopupControlExtender ID="txtTerritory_PopupControlExtender" runat="server" Enabled="True"
                                                        ExtenderControlID="" TargetControlID="txtTerritory" PopupControlID="Panel2" OffsetY="22">
                                                    </asp:PopupControlExtender>
                                                    <asp:Panel ID="Panel2" runat="server" Height="116px" Width="400px" BorderStyle="Solid"
                                                        BorderWidth="2px" Direction="LeftToRight" ScrollBars="Auto" BackColor="#CCCCCC"
                                                        Style="display: none">
                                                        <div style="height: 17px; position: relative; background-color: #4682B4; text-transform: capitalize;
                                                            width: 100%; float: left" align="right">
                                                            <div class="closeLoginPanel">
                                                                <a onclick="Sys.Extended.UI.PopupControlBehavior.__VisiblePopup.hidePopup();return false;"
                                                                    title="Close">X</a>
                                                            </div>
                                                        </div>
                                                        <asp:CheckBoxList ID="ChkTerritory" runat="server" Width="400px" DataTextField="Territory_Name"
                                                            DataValueField="Territory_Code" AutoPostBack="True" OnSelectedIndexChanged="ChkTerritory_SelectedIndexChanged"
                                                            onclick="checkAll1(this);">
                                                        </asp:CheckBoxList>
                                                    </asp:Panel>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Listed Dr Name" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="ListedDr_Name" runat="server" SkinID="TxtBxAllowSymb" Width="165px"
                                                        Text='<%# Bind("ListedDr_Name") %>'></asp:TextBox>
                                                </ItemTemplate>
                                                <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Pin Code" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="ListedDr_PinCode" runat="server" SkinID="TxtBxAllowSymb" Width="165px"
                                                        Text='<%# Bind("ListedDr_PinCode") %>'></asp:TextBox>
                                                </ItemTemplate>
                                                <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                            </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Doctor Type" HeaderStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                               <asp:DropDownList ID="Doctor_Type" runat="server" SkinID="ddlRequired" >                                           
                                               <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                                                <asp:ListItem Value="1" Text="LMEF ( Medical Journal)"></asp:ListItem>
                                               </asp:DropDownList>
                                           </ItemTemplate>
                                   </asp:TemplateField>  
                                  <asp:TemplateField HeaderText="Geo Tag Count" HeaderStyle-HorizontalAlign="Center">
                                     <ItemTemplate>
                                       <asp:DropDownList ID="Geo_Tag_Count" runat="server" SkinID="ddlRequired" >                                           
                                            <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>                                    
                                            <asp:ListItem Value="1" Text="1"></asp:ListItem>
                                            <asp:ListItem Value="2" Text="2"></asp:ListItem>
                                            <asp:ListItem Value="3" Text="3"></asp:ListItem>
                                            <asp:ListItem Value="4" Text="4"></asp:ListItem>
                                            <asp:ListItem Value="5" Text="5"></asp:ListItem>
                                            <asp:ListItem Value="6" Text="6"></asp:ListItem>
                                             <asp:ListItem Value="7" Text="7"></asp:ListItem>
                                    </asp:DropDownList>
                             
                                   </ItemTemplate>
                                </asp:TemplateField>   
                                 <asp:TemplateField HeaderText="City"  HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="City" SkinID="TxtBxAllowSymb" Width="165px"
                                                        runat="server"  Text='<%# Bind("City") %>'></asp:TextBox>
                                                </ItemTemplate>
                                  </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Avg no of patients per day"  HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="ListedDr_Avg_Patients" SkinID="TxtBxAllowSymb" Width="165px"
                                                        runat="server"  Text='<%# Bind("ListedDr_Avg_Patients") %>'></asp:TextBox>
                                                </ItemTemplate>
                                  </asp:TemplateField>
                                             
                                       
                                            <asp:TemplateField HeaderText="Privileged Customer"  HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                   <asp:DropDownList ID="Privileged_Customer" runat="server" SkinID="ddlRequired" > 
                                                       <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                                                       <asp:ListItem Value="Y" Text=" Yes " ></asp:ListItem>
                                                       <asp:ListItem Value="N" Text=" No" ></asp:ListItem>
                                                    </asp:DropDownList>
                                                    
                                                </ItemTemplate>
                                                
                                            </asp:TemplateField>

                                            <%--<asp:TemplateField HeaderText="Class of patients"  HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                   <asp:DropDownList ID="ListedDr_Class_Patients" runat="server" SkinID="ddlRequired" > 
                                                       <asp:ListItem Value="0" Text="--Select--"></asp:ListItem> 
                                                       
                                                       <asp:ListItem Value="1">&nbsp;Higher&nbsp;&nbsp;</asp:ListItem>
                                                      <asp:ListItem Value="2">&nbsp;Upper Middle&nbsp;&nbsp;</asp:ListItem>
                                                      <asp:ListItem Value="3">&nbsp;Middle&nbsp;&nbsp;</asp:ListItem>
                                                      <asp:ListItem Value="4">&nbsp;Lower&nbsp;&nbsp;</asp:ListItem>
                                                    </asp:DropDownList>
                                                    
                                                </ItemTemplate>
                                                
                                            </asp:TemplateField>--%>


                                             <asp:TemplateField HeaderText="Class of patients" HeaderStyle-HorizontalAlign="Center">
                            <ItemStyle  Width="170px"></ItemStyle>
                                    <ItemTemplate>
                                       <asp:ListBox ID="ListedDr_Class_Patients" runat="server" SelectionMode="Multiple" CssClass="ddl">
                                               <asp:ListItem Value="1">&nbsp;Higher&nbsp;&nbsp;</asp:ListItem>
                                                      <asp:ListItem Value="2">&nbsp;Upper Middle&nbsp;&nbsp;</asp:ListItem>
                                                      <asp:ListItem Value="3">&nbsp;Middle&nbsp;&nbsp;</asp:ListItem>
                                                      <asp:ListItem Value="4">&nbsp;Lower&nbsp;&nbsp;</asp:ListItem>

                                       </asp:ListBox>
                                    </ItemTemplate>
                                </asp:TemplateField>    
                                            
                                          <%--  <asp:TemplateField HeaderText="Class of patients" HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtCPatients" runat="server" SkinID="TxtBxAllowSymb" Width="400px"></asp:TextBox>
                                                  
                                                    <asp:PopupControlExtender ID="txtCPatients_PopupControlExtender" runat="server" Enabled="True"
                                                        ExtenderControlID="" TargetControlID="txtCPatients" PopupControlID="Panel2" OffsetY="22">
                                                    </asp:PopupControlExtender>
                                                    <asp:Panel ID="Panel3" runat="server" Height="116px" Width="400px" BorderStyle="Solid"
                                                        BorderWidth="2px" Direction="LeftToRight" ScrollBars="Auto" BackColor="#CCCCCC"
                                                        Style="display: none">
                                                        <div style="height: 17px; position: relative; background-color: #4682B4; text-transform: capitalize;
                                                            width: 100%; float: left" align="right">
                                                            <div class="closeLoginPanel">
                                                                <a onclick="Sys.Extended.UI.PopupControlBehavior.__VisiblePopup.hidePopup();return false;"
                                                                    title="Close">X</a>
                                                            </div>
                                                        </div>
                                                        <asp:CheckBoxList ID="ChkCPatients" runat="server" Width="400px" DataTextField="ListedDr_Class_Patients"
                                                            DataValueField="ListedDr_Class_Val" DataSource="<%# Fillpat() %>"
                                                            AutoPostBack="True" OnSelectedIndexChanged="ChkCPatients_SelectedIndexChanged"
                                                            onclick="checkAll(this);">
                                                              
                                                        </asp:CheckBoxList>
                                                    </asp:Panel>
                                                </ItemTemplate>
                                            </asp:TemplateField>--%>
                                              <%-- <asp:ListItem Value="0" Text="--Select--"></asp:ListItem> --%>
                                         <%--<asp:TemplateField HeaderText="Class of patients" HeaderStyle-HorizontalAlign="Center">
                                              <asp:ListItem Value="1" Text="Higher"></asp:ListItem>
                                                        <asp:ListItem Value="2" Text="Upper Middle"></asp:ListItem>
                                                          <asp:ListItem Value="3" Text="Middle"></asp:ListItem>
                                                         <asp:ListItem Value="4" Text="Lower"></asp:ListItem>
                                            <EditItemTemplate>
                                          <asp:ListBox ID="ListedDr_Class_Patients" runat="server" SelectedValue='<%# Eval("ListedDr_Class_Patients") %>' SelectionMode="Multiple">
                                                   <asp:ListItem Value="0" Text="--Select--"></asp:ListItem> 
                                                  <asp:ListItem Value="1" Text="Higher"></asp:ListItem>
                                                  <asp:ListItem Value="2" Text="Upper Middle"></asp:ListItem>
                                                  <asp:ListItem Value="3" Text="Middle"></asp:ListItem>
                                                  <asp:ListItem Value="4" Text="Lower"></asp:ListItem>
                                           </asp:ListBox>
                                        </EditItemTemplate>
                                          <%--<ItemTemplate>
                                                 <asp:Label ID="ListedDr_Class_Patients" runat="server" Text='<%# Eval("ListedDr_Class_Patients") %>'></asp:Label>
                                          </ItemTemplate>
                                        </asp:TemplateField>--%>

                                              <asp:TemplateField HeaderText="Consultation Fees"  HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                  
                                                    <asp:DropDownList ID="ListedDr_Consultation_Fee" runat="server" SkinID="ddlRequired"  > 
                                                        <asp:ListItem Value="0" Text="--Select--"></asp:ListItem> 
                                                        <asp:ListItem Value="1" Text=" > Rs.500"></asp:ListItem>
                                                         <asp:ListItem Value="2" Text=" Rs.200 to 500"></asp:ListItem>
                                                         <asp:ListItem Value="3" Text=" < Rs.200"></asp:ListItem>
                                                    </asp:DropDownList>

                                                    
                                                </ItemTemplate>
                                              
                                            </asp:TemplateField>
                                              <asp:TemplateField HeaderText="Working Place"  HeaderStyle-HorizontalAlign="Center">
                                                <ItemTemplate>

                                                    <asp:DropDownList ID="ListedDr_Profile" runat="server" SkinID="ddlRequired" > 
                                                       <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>                                 
                                                       <asp:ListItem Value="1" Text=" Private Nursing Home "></asp:ListItem>
                                                       <asp:ListItem Value="2" Text=" Govt College "></asp:ListItem>
                                                       <asp:ListItem Value="3" Text=" Private Institution / Corporate Hospital "></asp:ListItem>
                                                       <asp:ListItem Value="4" Text=" Private Practice"></asp:ListItem>
                                                    </asp:DropDownList>
                                                  
                                                </ItemTemplate>
                                                
                                            </asp:TemplateField>
                                        </Columns>
                                        <%--<EmptyDataRowStyle BackColor="AliceBlue" ForeColor="DarkBlue" Font-Names="Verdana"  HorizontalAlign="Center" Font-Bold="true"  />            --%>
                                        <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                            BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                            VerticalAlign="Middle" />
                                    </asp:GridView>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </td>
                    </tr>
                </table>
            </center>
            <br />
            <table align="center">
                <tr>
                    <td align="center">
                        <asp:Button ID="btnUpdate" CssClass="BUTTON" runat="server" Width="70px" Height="25px"
                            Text="Update" Visible="false" OnClick="btnUpdate_Click" OnClientClick="return Validate_1();" />
                    </td>
                </tr>
            </table>
            <asp:Label ID="lblMessage" runat="server"></asp:Label>
        </center>
    </div>
    <div class="div_fixed">
        <asp:Button ID="btnSave" runat="server" Text="Update" CssClass="BUTTON" Width="70px"
            Height="25px" OnClick="btnSave_Click" OnClientClick="return Validate_1();" Visible="false" />
    </div>
    <div class="loading" align="center">
        Loading. Please wait.<br />
        <br />
        <img src="../../../Images/loader.gif" alt="" />
    </div>
           <link type="text/css" href="../css/multiple-select.css" rel="Stylesheet" />

        <script type="text/javascript" src="../JsFiles/multiple-select_2.js"></script>
        <script type="text/javascript">

            $('[id*=CheckBoxList1]').multipleSelect();
        </script>       
    </form>
</body>
</html>
