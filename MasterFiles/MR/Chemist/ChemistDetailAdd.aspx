
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ChemistDetailAdd.aspx.cs" Inherits="MasterFiles_MR_Chemist_ChemistDetailAdd" %>
<%-- <%@ Register Src="~/UserControl/MenuUserControl_TP.ascx" TagName="Menu" TagPrefix="ucl" %>--%>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_TP_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "//www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="//www.w3.org/1999/xhtml">
<head runat="server">
   <title>Chemists Edit</title>
     <link type="text/css" rel="stylesheet" href="../../../css/style.css" />  
       <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />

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
    </style>
    
       <script type="text/javascript" src="//ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript">
        function ShowProgress()
        {
            setTimeout(function ()
            {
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
        $('form').live("submit", function ()
        {
            ShowProgress();
        });
    </script>
   
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
     <script type="text/javascript">
         function valid()
         {
             if ($("#txtName").val() == "") {
                 alert("Enter Pharmacy Name."); $('#txtName').focus(); return false;
             }
             if ($("#txtAddress").val() == "")
             {
                 alert("Enter Chemists Address."); $('#txtAddress').focus(); return false;
             }
            
             
             if ($("#txtAddress").val() == "") {
                 alert("Enter Chemists Address."); $('#txtAddress').focus(); return false;
             }
            
             var Terr = $('#<%=ddlTerritory.ClientID%> :selected').text();
             if (Terr == "---Select---")
             {
                 alert("Select Territory.");
                 $('#ddlTerritory').focus();
                 return false;
             }
            <%-- var DrpPham = $('#<%=DrpPham.ClientID%> :selected').text();
             if (DrpPham == "Select") {alert("Select Zone.");$('#DrpPham').focus();return false;}--%>

             var ddlMr = $('#<%=ddlMr.ClientID%> :selected').text();
             if (ddlMr == "Select") { alert("Select Title."); $('#ddlMr').focus(); return false; }

             if ($("#txtEmail").val() == "") {
                 alert("Enter Email."); $('#txtEmail').focus(); return false;
             }

             var ddlCat = $('#<%=ddlCat.ClientID%> :selected').text();
             if (ddlCat == "---Select---") { alert("Select Categories as per potential."); $('#ddlCat').focus(); return false; }
             
             if ($("#txtContact").val() == "") { alert("Enter Contact."); $('#txtContact').focus(); return false; }

             if ($("#txtMobile").val() == "") { alert("Enter Mobile."); $('#txtMobile').focus(); return false; }

             if ($("#txtPhone").val() == "") { alert("Enter phone."); $('#txtPhone').focus(); return false; }

             <%--var ddlCat = $('#<%=ddlClass.ClientID%> :selected').text();
             if (ddlCat == "---Select---") { alert("Select Class."); $('#ddlClass').focus(); return false; }--%>
         }
         
         </script>
</head>
<body>
     <form id="form1" runat="server">
    <div>
       <div align="center">
           <br>
   <h2 style="color:blue">Chemists Add</h2>
           </div>
<asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server" ScriptMode="Release">
        </asp:ToolkitScriptManager>
          <div id="Divid" runat="server">
        </div>
      <%--<asp:ScriptManager ID="ScriptManager1" runat="server">
</asp:ScriptManager>--%>
      <%--  <ucl:menu id="menu1" runat="server" />--%>
          <asp:Panel ID="pnlsf" runat="server" HorizontalAlign="Right" CssClass="marRight">
          <asp:Label ID="lblTerrritory" runat="server" Visible="true" Font-Names="Tahoma"></asp:Label>
        </asp:Panel>     
          <table id="Table1" runat="server" width="90%">
       
            <tr>
                 <td align="right" width="30%">
                     <%--   <asp:Label ID="lblTerrritory" runat="server" Font-Size="12px" Font-Names="Verdana" Visible="true"></asp:Label>--%>
                </td>
            </tr>
              <tr>
                <td align="right" colspan="2">
                    <asp:Button ID="btnBack" CssClass="BUTTON" Text="Back" runat="server" 
                    onclick="btnBack_Click" />
                    </td>
            </tr>
            </table>  
            <br />     
        <center>
        <table border="1" style="" align="center">
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblName" runat="server" ><span style="Color:Red">*</span>Name of Pharmacy </asp:Label>
                </td>
                <td class="stylespc">
                    <asp:TextBox ID="txtName" runat="server" Width="200px"  Text='<%#Eval("Chemists_Name")%>'></asp:TextBox>
                </td>
                 <td align="left" class="stylespc">
                    <asp:Label ID="lblAddress" runat="server" ><span style="Color:Red">*</span>Chemists Address</asp:Label>
                </td>
                <td class="stylespc">
                    <asp:TextBox ID="txtAddress" runat="server" Width="201px"  Text='<%#Eval("Chemists_Address1")%>'></asp:TextBox>
                </td>
            </tr>
         
         
            <tr>
             <%--  <td align="left" class="stylespc">
                  
                   <asp:Label ID="Label19" runat="server" > <span style="Color:Red">*</span>Zone</asp:Label>

                </td>
                
                <td class="stylespc">
                    <asp:DropDownList ID="DrpPham" runat="server" Height="20px" Width="192px" SkinID="ddlRequired">--%>
                       <%-- <asp:ListItem Value="South">Select</asp:ListItem>
                        <asp:ListItem Value="South">South</asp:ListItem>
                        <asp:ListItem Value="North"> North</asp:ListItem>
                        <asp:ListItem Value="East">East</asp:ListItem>  
                        <asp:ListItem Value="West">West</asp:ListItem> 
                        <asp:ListItem Value="South East">South East</asp:ListItem>
                        <asp:ListItem Value="North East"> North East</asp:ListItem>
                        <asp:ListItem Value="South West">South West</asp:ListItem>  
                        <asp:ListItem Value="North West">North West</asp:ListItem>  --%>
                         <%--<asp:ListItem Value="Central">Central</asp:ListItem>  
                         <asp:ListItem Value="Kolkata">Kolkata</asp:ListItem>  
                         <asp:ListItem Value="North">North</asp:ListItem>  
                         <asp:ListItem Value="Patna">Patna</asp:ListItem>  
                         <asp:ListItem Value="West">West</asp:ListItem>  
                         <asp:ListItem Value="Rajasthan">Rajasthan</asp:ListItem>  
                         <asp:ListItem Value="South">South</asp:ListItem>
                        
                         
                    </asp:DropDownList>
             
                </td>--%>
                              <td class="stylespc">
                    <asp:Label ID="Label20" runat="server" Text="Chemist ERP Code"></asp:Label>
                </td>
                         <td align="left" class="stylespc">
                    <asp:TextBox ID="txtchemERP" runat="server"  MaxLength="10" Text='<%#Eval("Chemist_ERP_Code")%>' Width="100px"></asp:TextBox>
                </td>
                <td align="left" class="stylespc">
                  
                   <span style="Color:Red">*</span> <asp:Label ID="lblTerritory" runat="server" >Territory</asp:Label>
                </td>
                <td class="stylespc">
                   
        <%--            <asp:TextBox ID="txtTerritory" runat="server" Enabled="false" Text='<%#Eval("Territory_Name")%>' Width="181px"></asp:TextBox>--%>
                   
                      <asp:DropDownList ID="ddlTerritory" runat="server" SkinID="ddlRequired">
                        </asp:DropDownList>
                        <asp:UpdatePanel ID="updatepanel1" runat="server">
                            <ContentTemplate>
                                <asp:TextBox ID="txtTerritory" runat="server" SkinID="TxtBxAllowSymb" Width="200px"></asp:TextBox>
                                <asp:HiddenField ID="hdnTerritoryId" runat="server"></asp:HiddenField>
                                <asp:PopupControlExtender ID="txtTerritory_PopupControlExtender" runat="server" Enabled="True"
                                    ExtenderControlID="" TargetControlID="txtTerritory" PopupControlID="Panel2" OffsetY="22">
                                </asp:PopupControlExtender>
                                <asp:Panel ID="Panel2" runat="server" Height="116px" Width="200px" BorderStyle="Solid"
                                    BorderWidth="2px" Direction="LeftToRight" ScrollBars="Auto" BackColor="#CCCCCC"
                                    Style="display: none">
                                       <div style="height: 17px; position: relative; background-color: #4682B4; text-transform: capitalize;
                                        width: 100%; float: left" align="right">
                                        <div class="closeLoginPanel">
                                            <a onclick="Sys.Extended.UI.PopupControlBehavior.__VisiblePopup.hidePopup();return false;"
                                                title="Close">X</a>
                                        </div>
                                    </div>
                                    <asp:CheckBoxList ID="ChkTerritory" runat="server" Width="180px" DataTextField="Territory_Name"
                                        DataValueField="Territory_Code" AutoPostBack="True" OnSelectedIndexChanged="ChkTerritory_SelectedIndexChanged"
                                        onclick="checkAll(this);">
                                    </asp:CheckBoxList>
                                </asp:Panel>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                </td>
            </tr>
          
            
            <tr>
               <td align="left" class="stylespc">
                    <span style="Color:Red">*</span>Title</td>
                <td class="stylespc">
                       <asp:DropDownList ID="ddlMr" runat="server" Height="20px" Width="200px" SkinID="ddlRequired">
                           <asp:ListItem Value="Mr1">Select</asp:ListItem>
                       <asp:ListItem Value="Mr">Mr</asp:ListItem>
                        <asp:ListItem Value="Mrs">Mrs</asp:ListItem>
                         <asp:ListItem Value="Ms">Ms</asp:ListItem>
                    <asp:ListItem Value="SMT">SMT</asp:ListItem>
                           </asp:DropDownList>
                </td>
                 <td align="left" class="stylespc">
                     <span style="Color:Red">*</span>Contact Person</td>
                <td class="stylespc">
                    <asp:TextBox ID="txtContact" runat="server"  Text='<%#Eval("Chemists_Contact")%>' Width="201px"></asp:TextBox>
                </td>
            </tr>
            <tr>
               <td align="left" class="stylespc">
                    Area / Place Name</td>
                <td class="stylespc">
                    <asp:TextBox ID="txtplace" runat="server"  Text='<%#Eval("Chemists_Fax")%>' Width="201px"></asp:TextBox>
                </td>
                   <td align="left" class="stylespc">
                       <span style="Color:Red">*</span>Class</td>

                 <td class="stylespc">
                    <asp:DropDownList ID="ddlClass" runat="server" SkinID="ddlRequired" >      
                                             
                                                </asp:DropDownList>
             
                </td>
               
               
                <tr>
                 <td align="left" class="stylespc">
                            <asp:Label ID="lblDOB" runat="server"  Text="Date of Birth "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlDobDate" runat="server" SkinID="ddlRequired" Width="50">
                              <%--  <asp:ListItem Value="00" Text="Select"></asp:ListItem>--%>
                                <asp:ListItem Value="01" Text="DD"></asp:ListItem>
                                <asp:ListItem Value="1" Text="01"></asp:ListItem>
                                <asp:ListItem Value="2" Text="02"></asp:ListItem>
                                <asp:ListItem Value="3" Text="03"></asp:ListItem>
                                <asp:ListItem Value="4" Text="04"></asp:ListItem>
                                <asp:ListItem Value="5" Text="05"></asp:ListItem>
                                <asp:ListItem Value="6" Text="06"></asp:ListItem>
                                <asp:ListItem Value="7" Text="07"></asp:ListItem>
                                <asp:ListItem Value="8" Text="08"></asp:ListItem>
                                <asp:ListItem Value="9" Text="09"></asp:ListItem>
                                <asp:ListItem Value="10" Text="10"></asp:ListItem>
                                <asp:ListItem Value="11" Text="11"></asp:ListItem>
                                <asp:ListItem Value="12" Text="12"></asp:ListItem>
                                <asp:ListItem Value="13" Text="13"></asp:ListItem>
                                <asp:ListItem Value="14" Text="14"></asp:ListItem>
                                <asp:ListItem Value="15" Text="15"></asp:ListItem>
                                <asp:ListItem Value="16" Text="16"></asp:ListItem>
                                <asp:ListItem Value="17" Text="17"></asp:ListItem>
                                <asp:ListItem Value="18" Text="18"></asp:ListItem>
                                <asp:ListItem Value="19" Text="19"></asp:ListItem>
                                <asp:ListItem Value="20" Text="20"></asp:ListItem>
                                <asp:ListItem Value="21" Text="21"></asp:ListItem>
                                <asp:ListItem Value="22" Text="22"></asp:ListItem>
                                <asp:ListItem Value="23" Text="23"></asp:ListItem>
                                <asp:ListItem Value="24" Text="24"></asp:ListItem>
                                <asp:ListItem Value="25" Text="25"></asp:ListItem>
                                <asp:ListItem Value="26" Text="26"></asp:ListItem>
                                <asp:ListItem Value="27" Text="27"></asp:ListItem>
                                <asp:ListItem Value="28" Text="28"></asp:ListItem>
                                <asp:ListItem Value="29" Text="29"></asp:ListItem>
                                <asp:ListItem Value="30" Text="30"></asp:ListItem>
                                <asp:ListItem Value="31" Text="31"></asp:ListItem>
                            </asp:DropDownList>
                            <asp:DropDownList ID="ddlDobMonth" runat="server" SkinID="ddlRequired" Width="50">
                                <%-- <asp:ListItem Value="00" Text="Select"></asp:ListItem>--%>
                                <asp:ListItem Value="01" Text="MM"></asp:ListItem>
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
                            <asp:DropDownList ID="ddlDobYear" runat="server" SkinID="ddlRequired" Width="60">
                               
                                <asp:ListItem Selected="True" Value="1900" Text="YYYY"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                       <td align="left" class="stylespc">
                            <asp:Label ID="lblDOW" runat="server" Text="Date Of Anniversary "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlDowDate" runat="server" SkinID="ddlRequired" Width="50">
                                <asp:ListItem Value="01" Text="DD"></asp:ListItem>
                                <asp:ListItem Value="1" Text="01"></asp:ListItem>
                                <asp:ListItem Value="2" Text="02"></asp:ListItem>
                                <asp:ListItem Value="3" Text="03"></asp:ListItem>
                                <asp:ListItem Value="4" Text="04"></asp:ListItem>
                                <asp:ListItem Value="5" Text="05"></asp:ListItem>
                                <asp:ListItem Value="6" Text="06"></asp:ListItem>
                                <asp:ListItem Value="7" Text="07"></asp:ListItem>
                                <asp:ListItem Value="8" Text="08"></asp:ListItem>
                                <asp:ListItem Value="9" Text="09"></asp:ListItem>
                                <asp:ListItem Value="10" Text="10"></asp:ListItem>
                                <asp:ListItem Value="11" Text="11"></asp:ListItem>
                                <asp:ListItem Value="12" Text="12"></asp:ListItem>
                                <asp:ListItem Value="13" Text="13"></asp:ListItem>
                                <asp:ListItem Value="14" Text="14"></asp:ListItem>
                                <asp:ListItem Value="15" Text="15"></asp:ListItem>
                                <asp:ListItem Value="16" Text="16"></asp:ListItem>
                                <asp:ListItem Value="17" Text="17"></asp:ListItem>
                                <asp:ListItem Value="18" Text="18"></asp:ListItem>
                                <asp:ListItem Value="19" Text="19"></asp:ListItem>
                                <asp:ListItem Value="20" Text="20"></asp:ListItem>
                                <asp:ListItem Value="21" Text="21"></asp:ListItem>
                                <asp:ListItem Value="22" Text="22"></asp:ListItem>
                                <asp:ListItem Value="23" Text="23"></asp:ListItem>
                                <asp:ListItem Value="24" Text="24"></asp:ListItem>
                                <asp:ListItem Value="25" Text="25"></asp:ListItem>
                                <asp:ListItem Value="26" Text="26"></asp:ListItem>
                                <asp:ListItem Value="27" Text="27"></asp:ListItem>
                                <asp:ListItem Value="28" Text="28"></asp:ListItem>
                                <asp:ListItem Value="29" Text="29"></asp:ListItem>
                                <asp:ListItem Value="30" Text="30"></asp:ListItem>
                                <asp:ListItem Value="31" Text="31"></asp:ListItem>
                            </asp:DropDownList>
                            <asp:DropDownList ID="ddlDowMonth" runat="server" SkinID="ddlRequired" Width="50">
                                <asp:ListItem Value="01" Text="MM"></asp:ListItem>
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
                            <asp:DropDownList ID="ddlDowYear" runat="server" SkinID="ddlRequired" Width="60">
                                <asp:ListItem Selected="True" Value="1900" Text="YYYY"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
            </tr>
               
                <tr>
               <td align="left" class="stylespc">
                    <asp:Label ID="Label7" runat="server"><span style="Color:Red">*</span>Email Id</asp:Label>
                </td>
                <td class="stylespc">
                    <asp:TextBox ID="txtEmail" runat="server"  Text='<%#Eval("Chemists_Email")%>' Width="201px"></asp:TextBox>
                </td>
                    <td align="left" class="stylespc">
                    <asp:Label ID="Label9" runat="server" ><span style="Color:Red">*</span>Mobile nos</asp:Label>
                </td>
                <td class="stylespc">
                    <asp:TextBox ID="txtMobile" runat="server"  Text='<%#Eval("Chemists_Mobile")%>' Width="100px"></asp:TextBox>
                </td>
            </tr>
              
              
                 <tr>
               <td align="left" class="stylespc">
                    <asp:Label ID="Label11" runat="server"><span style="Color:Red">*</span>Categories as per potential</asp:Label>
                </td>
                <td class="stylespc">
                   
                      <asp:DropDownList ID="ddlCat" runat="server" SkinID="ddlRequired"  
                                             >      
                                             
                                                </asp:DropDownList>
                </td>
           <td align="left" class="stylespc">
                    <asp:Label ID="lblPhone" runat="server"><span style="Color:Red">*</span>Phone</asp:Label>
                </td>
                <td class="stylespc">
                    <asp:TextBox ID="txtPhone" runat="server"  Text='<%#Eval("Chemists_Phone")%>' Width="100px"></asp:TextBox>
                </td>
         
               
                   
<%--                    <td class="stylespc">
                    <asp:Label ID="lblUTC" runat="server" Text="UTC"></asp:Label>
                </td>
                     <td class="stylespc">
                    <asp:TextBox ID="txtUTC" runat="server" Width="121px"  Text='<%#Eval("UTC")%>'></asp:TextBox>
                </td>--%>
                    
          
                
         </table> 
            </center>
        <br />
        <br />
        <br />
        <center>
                            <asp:Button ID="btnUpdate" CssClass="BUTTON" Text="Save" runat="server" OnClick="btnUpdate_Click" Width="82px" Height="30px" OnClientClick="return valid();"/>
                   </center> 
         
          <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../../../Images/loader.gif" alt="" />
        </div>    
    </div>
    </form>
</body>
</html>
