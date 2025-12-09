<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Hospital_DeActivate_New.aspx.cs" Inherits="MasterFiles_MR_Hospital_Hospital_DeActivate_New" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hospital DeActivate</title>
     <link type="text/css" rel="stylesheet" href="../../../css/style.css" />  
       <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />
    <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>
    <script type = "text/javascript">
        function checkAll(objRef) {
            var GridView = objRef.parentNode.parentNode.parentNode;
            var inputList = GridView.getElementsByTagName("input");
            for (var i = 0; i < inputList.length; i++) {
                //Get the Cell To find out ColumnIndex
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
</head>
<body>
    <form id="form1" runat="server">
    <div>
     <div id="Divid" runat="server"></div>
     <%--<ucl:Menu ID="menu1" runat="server" /> --%>
       <asp:Panel ID="pnlsf" runat="server" HorizontalAlign="Right" CssClass="marRight">
          <asp:Label ID="lblTerrritory" runat="server" Visible="true" Font-Names="Tahoma"></asp:Label>
        </asp:Panel>
    
          <table id="Table1" runat="server" width="90%">
       
            <tr>
                 <td align="right">
                 <%--   <asp:Label ID="lblTerrritory" runat="server" Font-Size="12px" Font-Names="Verdana" Visible="true"></asp:Label>--%>
                </td>
            </tr>
              <tr>
                  <td style="width:100px">
                      </td>
                  <td>
                      <%--<asp:Image ID="imgCrosslbl" runat="server" ImageUrl="../../../Images/cross.png" />&nbsp;
                    <asp:Label ID="lblvisit" runat="server" Text="Visited Dr"></asp:Label> &nbsp;--%>
                        <asp:Image ID="imgCross2lbl" runat="server" ImageUrl="../../../Images/Campcross.png" />&nbsp;
                    <asp:Label ID="lblcamp" runat="server" Text="Doctor"></asp:Label>&nbsp;
                     <asp:Image ID="imgCross1lbl" runat="server" ImageUrl="../../../Images/PinkCross.png" />&nbsp;
                    <asp:Label ID="lblcore" runat="server" Text="CIP"></asp:Label>&nbsp;
                      </td>
                <td align="right" colspan="2">
                    <asp:Button ID="btnBack" CssClass="BUTTON" Text="Back" runat="server" 
                    onclick="btnBack_Click" />
                    </td>
            </tr>
            </table>   
            <br />
      <table width="100%" align="center">
        <tbody>               
            <tr>
                <td colspan="2" align="center">
                    <asp:GridView ID="grdHospital" runat="server" Width="85%" HorizontalAlign="Center" 
                        AutoGenerateColumns="false"  EmptyDataText="No Records Found"  onrowdatabound="grdHospital_RowDataBound"  
                        GridLines="None" CssClass="mGridImg"  AlternatingRowStyle-CssClass="alt" 
                        AllowSorting="True" OnSorting="grdHospital_Sorting">
                        <HeaderStyle Font-Bold="False" />
                        <SelectedRowStyle BackColor="BurlyWood"/>
                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                        <Columns>                
                            <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center">
                                <HeaderTemplate>
                                    <asp:CheckBox ID="chkAll" runat="server" Text="  Select All" onclick = "checkAll(this);" />
                                </HeaderTemplate>
                                <ItemTemplate>
                                <asp:CheckBox ID="chkHospital"  runat="server" />
                                <asp:Image ID="imgCross" runat="server" ImageUrl="../../../Images/cross.png" Visible="false" />
                                <asp:Image ID="imgCross1" runat="server" ImageUrl="../../../Images/PinkCross.png" Visible="false" />  
                                <asp:Image ID="imgCross2" runat="server" ImageUrl="../../../Images/Campcross.png" Visible="false" />                                         
                                </ItemTemplate>
                            </asp:TemplateField> 
                            <asp:TemplateField HeaderText="S.No">                                
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Hospital Code" Visible ="false">
                                <ItemTemplate>
                                    <asp:Label ID="lblHospitalCode" runat="server" Text='<%#Eval("Hospital_Code")%>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField SortExpression="Hospital_Name" HeaderText="Hospital Name" HeaderStyle-ForeColor="white" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblHospitalName" runat="server" Text='<%#Eval("Hospital_Name")%>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Visit Date" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                <asp:Label ID="lblVisit" runat="server" Text='<%#Bind("dte") %>'></asp:Label>
                                </ItemTemplate>
                                   </asp:TemplateField>
                            <asp:TemplateField SortExpression="Hospital_Contact" HeaderText="Contact Person" HeaderStyle-ForeColor="white" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblHospitalContact" runat="server" Text='<%#Eval("Hospital_Contact")%>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField SortExpression="territory_Name" HeaderText="Territory" HeaderStyle-ForeColor="white" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblterr" runat="server" Text='<%# Bind("territory_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                           <asp:TemplateField  HeaderText="CIP Name" ItemStyle-HorizontalAlign="Left" >
                               <%--//SortExpression="CIP Name"HeaderStyle-ForeColor="White"--%>
                                    <ItemTemplate>
                                        <asp:Label ID="lblCipName" runat="server" Text='<%#Eval("name")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                             <asp:TemplateField  HeaderText="Doctor Name" ItemStyle-HorizontalAlign="Left" >
                           
                                    <ItemTemplate>
                                        <asp:Label ID="lblDocName" runat="server" Text='<%#Eval("ListedDr_Name")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                        </Columns>
                           <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                VerticalAlign="Middle" />
                    </asp:GridView>
                </td> 
            </tr> 
        </tbody>
    </table>
    
    </div>
    <div class="div_fixed">
         <asp:Button ID="btnSave" runat="server" Text="De-Activate" Width="90px" Height="25px" CssClass="BUTTON" onclick="btnSave_Click" Visible="false" />
    </div>    
      <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../../../Images/loader.gif" alt="" />
        </div>
    </form>
</body>
</html>
