<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CIP_Deactivate.aspx.cs" Inherits="MasterFiles_MR_CIP_CIP_Deactivate" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
   
<head runat="server">
     <title>CIP Deactivation</title>
    <%--<link type="text/css" rel="stylesheet" href="../../../css/style.css" />  
       <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />--%>
   <%-- <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>--%>
    <%--<script type="text/javascript">
        function checkAll(objRef) {
            var GridView = objRef.parentNode.parentNode.parentNode;
            var inputList = GridView.getElementsByTagName("input");
            for (var i = 0; i < inputList.length; i++) {

                var row = inputList[i].parentNode.parentNode;
                if (inputList[i].type == "checkbox" && objRef != inputList[i]) {
                    if (objRef.checked) {

                        inputList[i].checked = true;
                    }
                    else {

                        inputList[i].checked = false;
                    }
                }
            }
        }
    </script>--%>

    <link type="text/css" href="../../../css/style.css" rel="stylesheet" />
    <link type="text/css" href="../../../css/Grid.css" rel="stylesheet" />
    <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>

    <script src="../../../JsFiles/jquery-1.8.3.min.js"></script>
     <script type="text/javascript">
        function checkAll(objRef) {          
            var GridView = objRef.parentNode.parentNode.parentNode;
            var inputList = GridView.getElementsByTagName("input");
            for (var i = 0; i < inputList.length; i++) {
             
                var row = inputList[i].parentNode.parentNode;
                if (inputList[i].type == "checkbox" && objRef != inputList[i]) {
                    if (objRef.checked) {
                      
                        inputList[i].checked = true;
                    }
                    else {
                     
                        inputList[i].checked = false;
                    }
                }
            }
        }
    </script>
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

 <script type="text/javascript">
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
             $('#Btnsrc').click(function () {

                <%-- var divi = $('#<%=ddlSrch.ClientID%> :selected').text();
                 var divi1 = $('#<%=ddlSrc2.ClientID%> :selected').text();--%>
                 if (divi1 == "---Select---") { alert("Select " + divi); $('#ddlSrc2').focus(); return false; }
                 if ($("#txtsearch").val() == "") { alert("Enter Doctor Name."); $('#txtsearch').focus(); return false; }

             });
         });
    </script>

  
<%--<script type=”text/javascript”>
$(document).ready(function () {
$(‘#chkAll’).click(function () {
if ($(this).is(“:checked”)) {
$(‘#chkListedCIP’).prop(‘checked’, true);
//add the selected class from each row
$(‘#chkListedCIP’).closest(“tr”).addClass(“selected”);
} else {
$(‘#chkListedCIP’).prop(‘checked’, false);
//remove selected class from each row
$(‘#chkListedCIP’).closest(“tr”).removeClass(“selected”);
}
});
$(‘#chkListedCIP’).click(function () {
//remove chkSelectAll checked when any of the child checkbox clicked
$(‘#chkAll’).removeAttr(“checked”);

if ($(this).is(“:checked”)) {
//add the selected class to selected row
$($(this).closest(“tr”)).addClass(“selected”);
} else {
//remove the selected class from selected row
$($(this).closest(“tr”)).removeClass(“selected”);
}
});
});
</script>--%>
</head>
<body>
    <form id="form1" runat="server">
    <div>
     <div id="Divid" runat="server"></div>
       <%-- <ucl:Menu ID="menu1" runat="server" />--%>
       <asp:Panel ID="pnlsf" runat="server" HorizontalAlign="Right" CssClass="marRight">
          <asp:Label ID="lblTerrritory" runat="server" Visible="true" Font-Names="Tahoma"></asp:Label>
        </asp:Panel> 

          <table id="Table1" runat="server" width="90%">
       
            <tr>
                 <td align="right" width="30%">
               
                </td>

            </tr>
              
              <tr>
                  <td style="width:100px"></td>
                  <%--<td>
                       <asp:Image ID="imgCrosslbl" runat="server" ImageUrl="../../../Images/cross.png" />&nbsp;
                    <asp:Label ID="lblvisit" runat="server" Text="Visited Dr"></asp:Label> &nbsp;
                     <asp:Image ID="imgCross2lbl" runat="server" ImageUrl="../../../Images/Campcross.png" />&nbsp;
                    <asp:Label ID="lblHosp" runat="server" Text="Hospital"></asp:Label>&nbsp;
                      </td>--%>
                <td align="right" colspan="2">
                    <asp:Button ID="btnBack" CssClass="BUTTON" Text="Back" runat="server" 
                    onclick="btnBack_Click" />
                    </td>
            </tr>
            </table>  
       
       <%-- <table width="100%">
            <tr>
              <td style="width:8%" />
                <td>
                    <asp:Label ID="lblType" runat="server" SkinID="lblMand" Text="Search By"></asp:Label>
                    <asp:DropDownList ID="ddlSrch" runat="server" Width="150px" SkinID="ddlRequired" 
                        AutoPostBack="true" TabIndex="1" OnSelectedIndexChanged="ddlSrch_SelectedIndexChanged">
                        <asp:ListItem Text="ALL" Value="1" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Doctor Speciality" Value="2"></asp:ListItem>
                        <asp:ListItem Text="Doctor Category" Value="3"></asp:ListItem>
                        <asp:ListItem Text="Doctor Qualification" Value="4"></asp:ListItem>
                        <asp:ListItem Text="Doctor Class" Value="5"></asp:ListItem>
                      <%--  <asp:ListItem Text="Doctor Territory" Value="6"></asp:ListItem>--%>
                       <%-- <asp:ListItem Text="Doctor Name" Value="7"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:TextBox ID="txtsearch" runat="server" SkinID="MandTxtBox" CssClass="TEXTAREA" Visible="false"></asp:TextBox>
                    <asp:DropDownList ID="ddlSrc2" runat="server"  Visible="false"
                       Width="130px"
                        SkinID="ddlRequired" TabIndex="4">
                    </asp:DropDownList>
                    <asp:Button ID="Btnsrc" runat="server" CssClass="BUTTON" Width="30px" Height="25px" Text="Go" OnClick="Btnsrc_Click"
                        Visible="false" />
                </td>
            </tr>
        </table>--%>
        <br />
        <table width="100%" align="center">
            <tbody>
                <tr>
                    <td colspan="2" align="center">
                        <asp:GridView ID="grdCIP" runat="server" Width="85%" HorizontalAlign="Center" EmptyDataText="No Records Found"
                            AutoGenerateColumns="false" GridLines="None" CssClass="mGridImg" AlternatingRowStyle-CssClass="alt" 
                          OnRowDataBound="grdDoctor_RowDataBound" >

                            <HeaderStyle Font-Bold="False" />
                            <SelectedRowStyle BackColor="BurlyWood" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center">
                                    <HeaderTemplate>
                                        <asp:CheckBox ID="chkAll" runat="server" Text=" Select All" onclick="checkAll(this);" />
                                    </HeaderTemplate>
                                       <ItemTemplate>                       
                                     <asp:CheckBox ID="chkListedCIP" runat="server" />                                 
                                      
                                     <asp:Image ID="imgCross" runat="server" ImageUrl="../../../Images/cross.png" Visible="false" /> 
                                          <%-- <asp:Image ID="imgCross2" runat="server" ImageUrl="../../../Images/Campcross.png" Visible="false" /> --%>                                                                               
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="S.No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="id" Visible="false">
                                    <ItemTemplate>
                                        <asp:Label ID="lblid" runat="server" Text='<%#Eval("id")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                   
                                <asp:TemplateField SortExpression="CIP Name" HeaderText="CIP Name" ItemStyle-HorizontalAlign="Left" 
                                    HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblCipName" runat="server" Text='<%#Eval("name")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Visit Date" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                <asp:Label ID="lblVisit" runat="server" Text='<%#Bind("dte") %>'></asp:Label>
                                </ItemTemplate>
                                   </asp:TemplateField>
                                <asp:TemplateField  ItemStyle-HorizontalAlign="Left" HeaderText="Qualification" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblqual" runat="server" Text='<%# Bind("Qua_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField  ItemStyle-HorizontalAlign="Left" HeaderText="Territory" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblcat" runat="server" Text='<%# Bind("Territory_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                  <asp:TemplateField  ItemStyle-HorizontalAlign="Left" HeaderText="Class" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblclass" runat="server" Text='<%# Bind("Type") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField  ItemStyle-HorizontalAlign="Left" HeaderText="Contact No" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblQua" runat="server" Text='<%# Bind("Mobile") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField  ItemStyle-HorizontalAlign="Left" HeaderText="Hospital Name" HeaderStyle-ForeColor="White">
                                    <ItemTemplate>
                                        <asp:Label ID="lblHos" runat="server" Text='<%# Bind("Hospital_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                
                            </Columns>
                             <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                        </asp:GridView>
                    </td>
                </tr>
            </tbody>
        </table>
    </div>
    <div class="div_fixed">
        <asp:Button ID="btnSave" runat="server" CssClass="BUTTON" Text="De-Activate" OnClick="btnSave_Click" Visible="false" />
    </div>
     <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../../../Images/loader.gif" alt="" />
        </div>
    </form>
</body>
</html>
