<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CIP_Edit.aspx.cs" Inherits="MasterFiles_MR_CIP_CIP_Edit" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Bulk Edit - CIP</title>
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
        .marRight
        {
            margin-right:35px;
        }
         .normal
{
    background-color:white;
}
.highlight_clr
{
    background-color:lightblue;
}
.border
{
  text-decoration:line-through Red;
 
}
    </style>

     <link href="../../../JScript/DateJs/AlertCSS.css" rel="stylesheet" type="text/css" />
    <script src="../../../JScript/DateJs/ValidationAlertJs.js" type="text/javascript"></script>
<script type="text/javascript">

    function Validate_1() {
        var gridView = $("table[id*=GrdCip]");
        var dropdownList = $("table[id*=GrdCip] select");

        var GvLength = $("table[id*=GrdCip] tr:not(:first)").length;

        selected = $("table[id*=GrdCip]  tr td select");

        Len = $("table[id*=GrdCip]  tr td select").length;
        //alert(Len);

        Textbox = $("table[id*=GrdCip] tr td input:text");

        TxtLen = $("table[id*=GrdCip] tr td input:text").length;

        if (GvLength > 0) {

            for (var i = 0; i < Len; i++) {

             
                
                var ddldesig = $(selected[i]).closest("td").find("select[id$='Desig_code'] option:selected").text();
                var ddlQualication = $(selected[i]).closest("td").find("select[id$='Doc_QuaCode'] option:selected").text();
           //     var ddlClass = $(selected[i]).closest("td").find("select[id$='Cls_code'] option:selected").text();
                var ddldept = $(selected[i]).closest("td").find("select[id$='Depart_code'] option:selected").text();
                //var ddlLead = $(selected[i]).closest("td").find("select[id$='LeadStage_code'] option:selected").text();
                //var ddlBranch = $(selected[i]).closest("td").find("select[id$='Branch_code'] option:selected").text();


                //                   var Address = $(Textbox[i]).closest("td").find("[id$='ListedDR_Address1']").val();
                //                   var Lst_DOB = $(Textbox[i]).closest("td").find("[id$='ListedDR_DOB']").val();
                //                   var Lst_DOW = $(Textbox[i]).closest("td").find("[id$='ListedDR_DOW']").val();
                //                   var No_Of_Visit = $(Textbox[i]).closest("td").find("[id$='No_of_Visit']").val();
                //                   var Lst_Mobile = $(Textbox[i]).closest("td").find("[id$='ListedDR_Mobile']").val();
                //                   var Lst_Phone = $(Textbox[i]).closest("td").find("[id$='ListedDR_Phone']").val();
                //                   var Lst_Email = $(Textbox[i]).closest("td").find("[id$='ListedDR_EMail']").val();



                for (var j = 0; j < TxtLen; j++) {

                    var Lst_Dr_Name = $(Textbox[j]).closest("td").find("[id$='name']").val();

                    if (Lst_Dr_Name == "") {

                        createCustomAlert("Please Enter CIP Name");
                        $(this).focus();
                        return false;

                    }
                    else {
                    }
                }

               if (ddldesig == "---Select---") {
                    createCustomAlert("Please Select Designation");
                    $(this).focus();
                    return false;
                }
                else if (ddlQualication == "---Select---") {
                    createCustomAlert("Please Select Qualification");
                    $(this).focus();
                    return false;
                }
                //else if (ddlClass == "---Select---") {
                //    createCustomAlert("Please Select Class");
                //    $(this).focus();
                //    return false;
                //}
                else if (ddldept == "---Select---") {
                    createCustomAlert("Please Select Department");
                    $(this).focus();
                    return false;
                }
                //else if (ddlLead == "---Select---") {
                //    createCustomAlert("Please Select Lead Stage");
                //    $(this).focus();
                //    return false;
                //}
                //else if (ddlBranch == "---Select---") {
                //    createCustomAlert("Please Select Branch");
                //    $(this).focus();
                //    return false;
                //}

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

</head>
<body>
 
    <form id="form2" runat="server" name="frmquickproduct_entry" method="post">
   
    <div>
     <div id="Divid" runat="server" ></div>
        <%--<ucl:Menu ID="menu1" runat="server" />--%>
        <asp:Panel ID="pnlsf" runat="server" HorizontalAlign="Right" CssClass="marRight">
          <asp:Label ID="lblTerrritory" runat="server" Visible="true" Font-Names="Tahoma"></asp:Label>
        </asp:Panel>

          <table id="Table1" runat="server" width="90%">
       
            <tr>
                 <td align="right" style="margin-right:25px">
              <%--      <asp:Label ID="lblTerrritory" runat="server" Font-Size="12px" Font-Names="Verdana" Visible="true"></asp:Label>--%>
                </td>
            </tr>
              <tr>
                <td align="right" colspan="2">
                    <asp:Button ID="btnBack" CssClass="BUTTON" Text="Back" runat="server" 
                    onclick="btnBack_Click" />
                    </td>
            </tr>
            </table>   
        
        <center>
        <table border="0" cellpadding="3" cellspacing="3" id="tblLocationDtls" align="center" width ="80%">
        <tr>      
            <td rowspan="" align="center">
                <asp:Label ID="lblTitle" runat="server" Width="180px" Text="Select the Fields to Edit"  
                    TabIndex="6" BorderColor="#E0E0E0" BorderStyle="None" Font-Bold="True" Font-Names="Verdana"
                    Font-Size="Small" ForeColor="BlueViolet">
                </asp:Label>
            </td>
        </tr>
        <tr>
            <td align="left" >
              
                <asp:CheckBoxList ID="CblCipCode" CssClass="Checkbox" runat="server" style="margin-left:200px" 
                    RepeatColumns="1" RepeatDirection= "Vertical" Width="700px" Font-Names="Verdana" Font-Size="12px">
                       <asp:ListItem Value="name">&nbsp;CIP Name</asp:ListItem>
                      <%-- <asp:ListItem Value="Territory_Code">&nbsp;Territory</asp:ListItem>--%>
                        <asp:ListItem Value="Doc_QuaCode">&nbsp;Qualification</asp:ListItem>
                        <asp:ListItem Value="Desig_code">&nbsp;Designation</asp:ListItem>
                      <asp:ListItem Value="Depart_code">&nbsp;Department</asp:ListItem>
                      <asp:ListItem Value="Cls_code">&nbsp;Class</asp:ListItem>
                      
                     
                        <asp:ListItem Value="Mobile">&nbsp;Contact Mobile No</asp:ListItem>
                        <asp:ListItem Value="Email_Work">&nbsp;Email Id</asp:ListItem>
                    <asp:ListItem Value="Pincode" >&nbsp;Pincode</asp:ListItem>
                     <asp:ListItem Value="Address1" >&nbsp;Address</asp:ListItem>
                     <asp:ListItem Value="LeadStage_code" >&nbsp;Lead Stage</asp:ListItem>
                     <asp:ListItem Value="Branch_code" >&nbsp;Applicable Branch</asp:ListItem>
                      <asp:ListItem Value="Tariff_code" >&nbsp;Applicable Tariff</asp:ListItem>
                      <asp:ListItem Value="LeadType_code" >&nbsp;Lead Type</asp:ListItem>
                    <asp:ListItem Value="LeadSource_code" >&nbsp;Lead Source</asp:ListItem>
                    <asp:ListItem Value="Category_Id" >&nbsp;Category</asp:ListItem>

                      <asp:ListItem Value="Gender" >&nbsp;Gender</asp:ListItem>
                      
                   
                       <asp:ListItem Value="Hospital_Code">&nbsp;Institute Name/Hospital Name</asp:ListItem>
                  
                    
                     <%--<asp:ListItem Value="Hospital_Code">&nbsp;Institute Name/Hospital Name</asp:ListItem>--%>
                     
                </asp:CheckBoxList>
            </td>
        </tr>
     </table>
      <br />
        <table>       
         <tr>
            <td style="width:15%" />
            <td width="40%">
                    <asp:Label ID="lblType" runat="server" SkinID="lblMand" Text="Search By" ></asp:Label>
                    <asp:DropDownList ID="ddlSrch" runat="server" SkinID="ddlRequired" AutoPostBack="true"    
                        TabIndex="1" onselectedindexchanged= "ddlSrch_SelectedIndexChanged">                    
                                    <asp:ListItem Text="ALL" Value="1" Selected="True"></asp:ListItem>
                                    <asp:ListItem Text="CIP Name" Value="2" ></asp:ListItem>
                                    <asp:ListItem Text="Qualification" Value="3"></asp:ListItem>
                                    <%--<asp:ListItem Text="Territory" Value="4"></asp:ListItem>--%>
                         <asp:ListItem Text="Designation" Value="5"></asp:ListItem>
                         <asp:ListItem Text="Class" Value="6"></asp:ListItem>
                          <asp:ListItem Text="Department" Value="7"></asp:ListItem>
                  <%--   <asp:ListItem Text="Lead Stage" Value="8"></asp:ListItem>
                         <asp:ListItem Text="Application Branch" Value="9"></asp:ListItem>--%>
                    </asp:DropDownList>
                    <asp:TextBox id="txtsearch" runat="server" CssClass="TEXTAREA" Visible= "false" ></asp:TextBox> 
                    <asp:DropDownList ID="ddlSrc2" runat="server" AutoPostBack="false"  Visible ="false" 
                                    SkinID="ddlRequired" TabIndex="4">                    
                                </asp:DropDownList>       
                                   </td>
                <td align="left" width="40%" style="vertical-align:bottom">
                    <asp:Button ID="btnOk" runat="server" CssClass="BUTTON" Width="35px" Height="25px" Text="Go" 
                        onclick="btnOk_Click" />
                    &nbsp;
                    <asp:Button ID="btnClr" CssClass="BUTTON" runat="server" Width="60px" Height="25px" Text="Clear" 
                         onclick="btnClr_Click" />
                </td>
            </tr>
        </table>
        <br />

<center>
           <table runat="server" id="tblDoctor" visible="false"  width="90%" >
            <tr>
                <td>
                    <asp:GridView ID="GrdCip" runat="server" Width="100%" HorizontalAlign="Center" 
                  OnRowDataBound="GrdCip_RowDataBound"
                        AutoGenerateColumns="false" EmptyDataText="No Records Found" 
                        GridLines="None" CssClass="mGridImg" PagerStyle-CssClass="pgr" 
                        AlternatingRowStyle-CssClass="alt">
                        <HeaderStyle Font-Bold="False" />                        
                        <SelectedRowStyle BackColor="BurlyWood"/>
                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>                      
                        <Columns>                
                            <asp:TemplateField HeaderText="S.No">
                                  <ItemStyle  Width="70px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="id" Visible="false">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblid" runat="server" Text='<%#Eval("id")%>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="CIP Name" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:Label ID="name1" runat="server" SkinID="TxtBxAllowSymb" Width="165px" Text='<%# Bind("name") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Left"></ItemStyle>
                            </asp:TemplateField>
                           
                       <%--     <asp:TemplateField HeaderText="Territory" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:DropDownList ID="Territory_Code" runat="server" Width="140px" SkinID="ddlRequired" DataSource ="<%# FillTerritory() %>" DataTextField="Territory_Name" DataValueField="Territory_Code">                                           
                                    </asp:DropDownList>
                                </ItemTemplate>
                            </asp:TemplateField> --%>    
                                    <asp:TemplateField HeaderText="Designation" HeaderStyle-HorizontalAlign="Center">
                                         <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                     <asp:DropDownList ID="Desig_code" runat="server" Width="140px" SkinID="ddlRequired" DataSource ="<%# FillDesignation() %>" DataTextField="name" DataValueField="id">                                           
                                    </asp:DropDownList>
                                </ItemTemplate>
                            </asp:TemplateField> 
                            
                            <asp:TemplateField HeaderText="Qualification" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:DropDownList ID="Doc_QuaCode" runat="server" Width="140px" SkinID="ddlRequired" DataSource ="<%# FillQualification() %>" DataTextField="name" DataValueField="id">                                           
                                    </asp:DropDownList>
                                </ItemTemplate>
                            </asp:TemplateField> 
                                <asp:TemplateField HeaderText="Class" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:DropDownList ID="Cls_code" runat="server" Width="140px" SkinID="ddlRequired" DataSource ="<%# FillClass() %>" DataTextField="Doc_ClsName" DataValueField="Doc_ClsCode">                                           
                                    </asp:DropDownList>
                                </ItemTemplate>
                            </asp:TemplateField> 
                          
                                      <asp:TemplateField HeaderText="Department" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:DropDownList ID="Depart_code" runat="server" Width="140px" SkinID="ddlRequired" DataSource ="<%# FillDepartment() %>" DataTextField="Cip_Department_Name" DataValueField="Cip_Department_Code">                                           
                                    </asp:DropDownList>
                                </ItemTemplate>
                            </asp:TemplateField>
                         
                            <asp:TemplateField HeaderText="Contact Mobile No" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:TextBox ID="Mobile" onkeypress="CheckNumeric(event);" SkinID="TxtBxAllowSymb"  runat="server" MaxLength="12" Text='<%# Bind("Mobile") %>'></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                         
                            <asp:TemplateField HeaderText="Email Id" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:TextBox ID="Email_Work"  SkinID="TxtBxAllowSymb"  runat="server" MaxLength="25" Text='<%# Bind("Email_Work") %>'></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                              <asp:TemplateField HeaderText="Pincode" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:TextBox ID="Pincode" onkeypress="CheckNumeric(event);" SkinID="TxtBxAllowSymb"  runat="server" MaxLength="12" Text='<%# Bind("Pincode") %>'></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Address" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:TextBox ID="Address1"  SkinID="TxtBxAllowSymb"  runat="server" MaxLength="1000" Text='<%# Bind("Address1") %>'></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>

                          <asp:TemplateField HeaderText="CIP Name" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Center">
                               <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:TextBox ID="name" runat="server" SkinID="TxtBxAllowSymb" Width="165px" Text='<%# Bind("name") %>'></asp:TextBox>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Left"></ItemStyle>
                            </asp:TemplateField>
                              
                                 <asp:TemplateField HeaderText="Lead Stage" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                              <asp:DropDownList ID="LeadStage_code" runat="server" Width="140px" SkinID="ddlRequired" DataSource ="<%# FillLeadStage_New() %>" DataTextField="LeadStage_Name" DataValueField="LeadStage_Id">                                           
                                    </asp:DropDownList>

                                </ItemTemplate>
                            </asp:TemplateField> 
                               <asp:TemplateField HeaderText="Applicable Branch" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:DropDownList ID="Branch_code" runat="server" Width="140px" SkinID="ddlRequired" DataSource ="<%# FillBranch_New() %>" DataTextField="LeadBranch_Name" DataValueField="LeadBranch_Id">                                           
                                    </asp:DropDownList>
                                </ItemTemplate>
                            </asp:TemplateField>
                             <asp:TemplateField HeaderText="Applicable Tariff" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:DropDownList ID="Tariff_code" runat="server" Width="140px" SkinID="ddlRequired" DataSource ="<%# FillTarriff_New() %>" DataTextField="ApplicableTariff_Name" DataValueField = "ApplicableTariff_Id" >                                           
                                    </asp:DropDownList>
                                </ItemTemplate>
                            </asp:TemplateField>
                             <asp:TemplateField HeaderText="Lead Type" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:DropDownList ID="LeadType_code" runat="server" Width="140px" SkinID="ddlRequired" DataSource ="<%# FillLeadType_New() %>" DataTextField="LeadType_Name" DataValueField="LeadType_Id">                                           
                                    </asp:DropDownList>
                                </ItemTemplate>
                            </asp:TemplateField>
                             <asp:TemplateField HeaderText="Lead Source" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:DropDownList ID="LeadSource_code" runat="server" Width="140px" SkinID="ddlRequired" DataSource ="<%# FillLeadSource_New() %>" DataTextField="LeadSource_Name" DataValueField="LeadSource_Id">                                           
                                    </asp:DropDownList>
                                </ItemTemplate>
                            </asp:TemplateField>
                             <asp:TemplateField HeaderText="Category " HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:DropDownList ID="Category_Id" runat="server" Width="140px" SkinID="ddlRequired" DataSource ="<%# FillCPcategory_New() %>" DataTextField="Category_Name" DataValueField="Category_Id">                                           
                                    </asp:DropDownList>
                                </ItemTemplate>
                            </asp:TemplateField>

                               <asp:TemplateField HeaderText="Gender"  HeaderStyle-HorizontalAlign="Center">
                                    <ItemTemplate>
                                               <asp:DropDownList ID="Gender" runat="server" SkinID="ddlRequired" > 
                                                       <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                                                       <asp:ListItem Value="M" Text=" Male " ></asp:ListItem>
                                                        <asp:ListItem Value="F" Text=" Female"></asp:ListItem>

                                                 </asp:DropDownList>
                                                    
                                    </ItemTemplate>
                                                
                              </asp:TemplateField>
                          


                            <asp:TemplateField HeaderText="Institute Name/Hospital Name" HeaderStyle-HorizontalAlign="Center">
                            <ItemStyle  Width="200px"></ItemStyle>
                                    <ItemTemplate>
                                      <%--  <asp:UpdatePanel ID="updatepanel1" runat="server">
                                            <ContentTemplate>--%>
                                                <asp:TextBox ID="TextBox1" runat="server"  Width="350px" SkinID="MandTxtBox"></asp:TextBox>
                                                <asp:HiddenField ID="hdnhospitalId" runat="server"></asp:HiddenField>
                                                <asp:PopupControlExtender ID="TextBox1_PopupControlExtender" runat="server" Enabled="True"
                                                    ExtenderControlID="" TargetControlID="TextBox1" PopupControlID="Panel1" OffsetY="22">
                                                </asp:PopupControlExtender>
                                                <asp:Panel ID="Panel1" runat="server" Height="200px" Width="350px" BorderStyle="Solid"
                                                    BorderWidth="1px" Direction="LeftToRight" ScrollBars="Auto" BackColor="#CCCCCC"
                                                    Style="display: none">
                                                    <%--    <div style="height:15px; position:relative; background-color: #4682B4; 
                                        text-transform: capitalize; width:100%; float: left" align="right">
                                        <asp:Button ID="btnsubdiv" Style="font-family: Verdana; font-size: 7pt; font-weight:bold; width: 25px; background-color: Yellow; 
                                            Color: Black; margin-top: -1px;" Text="X" runat="server" OnClick="btnClose_Click"  OnClientClick="HidePopup();" />
                                        
                                            </div>--%>
                                              <div style="height: 17px; position: relative;
 background-color: #4682B4; text-transform: capitalize;
  width: 100%; float: left" align="right">
    <div class="closeLoginPanel">
     <a onclick="Sys.Extended.UI.PopupControlBehavior.__VisiblePopup.hidePopup();return false;"
       title="Close">X</a>
  </div>
  </div>
                                                    <asp:CheckBoxList ID="Hospital_Code" runat="server"  CssClass="collp" DataSource="<%# FillCheckBoxList() %>"
                                                        DataTextField="Hospital_Name" DataValueField="Hospital_Code" AutoPostBack="True" OnSelectedIndexChanged="Hospitalcode_SelectedIndexChanged"
                                                        Width="350px">
                                                    </asp:CheckBoxList>
                                                      </asp:Panel> 
                                    </ItemTemplate>
                                </asp:TemplateField>  
                           <%--   <asp:TemplateField HeaderText="Lead Stage" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:DropDownList ID="LeadStage_code" runat="server" Width="140px" SkinID="ddlRequired" DataSource ="<%# FillLeadStage() %>" DataTextField="LeadStage_Name" DataValueField="LeadStage_Id">                                           
                                    </asp:DropDownList>
                                </ItemTemplate>
                            </asp:TemplateField> 
                              <asp:TemplateField HeaderText="Application Branch" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:DropDownList ID="Branch_code" runat="server" Width="140px" SkinID="ddlRequired" DataSource ="<%# FillBranch() %>" DataTextField="LeadBranch_Name" DataValueField="LeadBranch_Id">                                           
                                    </asp:DropDownList>
                                </ItemTemplate>
                            </asp:TemplateField> --%>

                            <%--  <asp:TemplateField HeaderText="Lead Stage" HeaderStyle-HorizontalAlign="Center">
                                 <ItemStyle  Width="200px"></ItemStyle>
                                <ItemTemplate>
                                    <asp:DropDownList ID="LeadStage_code" runat="server" Width="140px" SkinID="ddlRequired" DataSource ="<%# FillLeadStage_New() %>" DataTextField="LeadStage_Name" DataValueField="LeadStage_Id">                                           
                                    </asp:DropDownList>
                                </ItemTemplate>
                            </asp:TemplateField> --%>
                                


                        </Columns>
                       <%--<EmptyDataRowStyle BackColor="AliceBlue" ForeColor="DarkBlue" Font-Names="Verdana"  HorizontalAlign="Center" Font-Bold="true"  />            --%>
                       <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle"  />
                    </asp:GridView>
                </td>
            </tr>
          
            </table>
            </center>
            <br />
            <table align="center">
            <tr>
                <td align="center">
                    <asp:Button ID="btnUpdate" CssClass="BUTTON" runat="server" Width="70px" Height="25px" Text="Update" Visible="false" 
                        OnClientClick="return Validate_1();" Onclick="btnSave_Click"/>
                </td>
            </tr>
        </table>
         <asp:Label ID="lblMessage" runat="server"></asp:Label>
        </center>                     
    </div>
    <div class="div_fixed">
         <asp:Button ID="btnSave" runat="server" Text="Update" CssClass="BUTTON" Width="70px" Height="25px" OnClick="btn_Update_click"
            OnClientClick="return Validate_1();" Visible="false"/>
    </div>    
     <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../../../Images/loader.gif" alt="" />
        </div>
    </form>
</body>
</html>
