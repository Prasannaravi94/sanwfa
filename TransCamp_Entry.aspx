<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TransCamp_Entry.aspx.cs" Inherits="TransCamp_Entry" %>
<%@ Register Src="~/UserControl/MenuUserControl_TP.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <title>Camp Entry</title>
    <style type="text/css">
       #shadowBox {
  /*background-color: rgb(0, 0, 0);
  /* Fallback color */
  /*background-color: rgba(0, 0, 0, 0.2);*/
  /* Black w/opacity/see-through */
  /*border: 3px solid;*/
}

.rainbow {
  text-align: center;
  text-decoration: underline;
  font-size: 20px;
  /*font-family: monospace;*/
  font-family: "Helvetica Neue" , "Lucida Grande" , "Segoe UI" , Arial, Helvetica, Verdana, sans-serif;
  letter-spacing: 1px;
  animation: colorRotate 6s linear 0s infinite;
}

@keyframes colorRotate {
  from {
    color: #6666ff;
  }
  10% {
    color: #0099ff;
  }
  50% {
    color: #00ff00;
  }
  75% {
    color: #ff3399;
  }
  100% {
    color: #6666ff;
  }
}
    </style>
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
       td.stylespc
        {
            padding-bottom:5px;
            padding-right :5px;
        }
    
             
             #tbl {
                 width: 820px;
             }
                

         </style>
 
     <style type="text/css">
         .clr {
             Color: #4b6c9e;
             font-weight:bold;
         }
         .ln {
             text-align:left;
             font-size:large;
             font-family:sans-serif;
           }
         .DOBfROMDate {}
         </style>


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
    .tablecell
{
border-bottom: maroon 1px solid;
border-left: maroon 1px solid;
border-top: maroon 1px solid;
border-right: maroon 1px solid;
}
        .BUTTON {}
        .mGridImg {
            margin-left: -50px;
        }
        .align {
            margin-left: 30px;
        }
        </style>



   <script src="http://code.jquery.com/jquery-1.8.2.js" type="text/javascript"></script>
    <link type="text/css" rel="stylesheet" href="../../css/Grid.css" />
    <link type="text/css" rel="Stylesheet" href="../../css/style.css" />
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <script src="http://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.7.js" type="text/javascript"></script>
    <script src="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/jquery-ui.js" type="text/javascript"></script>
    <link href="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/themes/humanity/jquery-ui.css"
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
             j('.DOBfROMDate').datepicker
             ({


                 dateFormat: 'dd/mm/yy'

             });

         });
    </script>
   
     <script type="text/javascript">
         $(function () {
             var $txt = $('input[id$=txtNew]');
             var $ddl = $('select[id$=ddlSFCode]');
             var $items = $('select[id$=ddlSFCode] option');

             $txt.keyup(function () {
                 searchDdl($txt.val());
             });

             function searchDdl(item) {
                 $ddl.empty();
                 var exp = new RegExp(item, "i");
                 var arr = $.grep($items,
                   function (n) {
                       return exp.test($(n).text());
                   });

                 if (arr.length > 0) {
                     countItemsFound(arr.length);
                     $.each(arr, function () {
                         $ddl.append(this);
                         $ddl.get(0).selectedIndex = 0;
                     }
                   );
                 }
                 else {
                     countItemsFound(arr.length);
                     $ddl.append("<option>No Items Found</option>");
                 }
             }

             function countItemsFound(num) {
                 $("#para").empty();
                 if ($txt.val().length) {
                     $("#para").html(num + " items found");
                 }

             }
         });
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
         <div id="Divid" runat="server">
             </div>
        <br />
        <br />
 <table width="90%">
            <tr>
                <td align="right" colspan="3">
                    <%--     <asp:Button ID="btnBack" CssClass="BUTTON" Text="Back" runat="server" 
                    onclick="btnBack_Click" />--%>
                    <div style="margin-left: 90%">
                        <asp:ImageButton ID="btnBack" ImageUrl="~/Images/back3.jpg" runat="server"  />
                    </div>
                </td>
            </tr>
            <tr>
                <td style="width: 8.2%">
                </td>
                <td>
                    <asp:Panel ID="pnlAdmin" runat="server">
                        <asp:Label ID="lblSalesforce" runat="server" SkinID="lblMand" Text="Field Force Name" CssClass="align"></asp:Label>
                        <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA" 
                            ToolTip="Enter Text Here"></asp:TextBox>
                        <asp:DropDownList ID="ddlSFCode" runat="server" SkinID="ddlRequired" Width="300px">
                        </asp:DropDownList>
                        <asp:Button ID="btnGo" runat="server" Width="35px" Height="25px" Text="Go" CssClass="BUTTON" OnClick="btnGo_Click" 
                           />
                    </asp:Panel>
                </td>
                <td align="right" width="30%">
                    <asp:Label ID="lblTerrritory" runat="server" Font-Size="12px" Font-Names="Verdana"
                        Visible="true"></asp:Label>
                </td>
            </tr>
        </table>

         <table width="80%">
            <tr>
                <td style="width: 9.2%" />
                <td>
                 
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                 
                    <asp:Button ID="btnNew" runat="server" Width="89px" Height="25px"  CssClass="BUTTON"
                        Text="Add Camp" OnClick="btnNew_Click"  />&nbsp;
                </td>
            </tr>
             <br />
            
        </table>
             <center>
             
          <asp:Panel ID="pnlGrd" runat="server" Height="155px" style="text-align: center" Width="1199px">
              <br />
              <asp:GridView id="GrdHospital" runat="server" Width="97%" HorizontalAlign="Center"  class="tablecell" 
                  GridLines="Both" BorderStyle="Solid"  BorderWidth="1px" CellPadding="3"
                  EmptyDataText="No Records Found" AutoGenerateColumns="False" AllowSorting="True" OnRowCancelingEdit="GrdHospital_RowCancelingEdit" OnRowEditing="GrdHospital_RowEditing" OnRowUpdating="GrdHospital_RowUpdating"  
                  CssClass="mGridImg" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt" >
                    <PagerStyle CssClass="pgr"></PagerStyle>
                            <SelectedRowStyle BackColor="BurlyWood" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
             <Columns>
                       <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="center" HeaderStyle-ForeColor="White" headerStyle-backcolor="#666699">
                            <ItemTemplate>

                         <asp:Label ID="lblSNo" runat="server" width="20px" Text='<%#  (GrdHospital.PageIndex * GrdHospital.PageSize) +((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
              
                      <asp:TemplateField HeaderText="SlID" ItemStyle-HorizontalAlign="Left" 
                                    HeaderStyle-ForeColor="White" headerStyle-backcolor="#0099cc" visible="false" >                                    
                                    <ItemTemplate>
                                     <asp:Label ID="lblSlID" runat="server" Text='<%#Eval("Sl_No")%>' SkinID="lblMand"></asp:Label>
                                    </ItemTemplate>
                                    </asp:TemplateField> 


                                      <asp:TemplateField HeaderText=" sf Code" ItemStyle-HorizontalAlign="Left" 
                                    HeaderStyle-ForeColor="White" headerStyle-backcolor="#0099cc" visible="false" >                                    
                                    <ItemTemplate>
                                     <asp:Label ID="lblSFCODE" runat="server" Text='<%#Eval("SF_Code")%>' SkinID="lblMand"></asp:Label>
                                    </ItemTemplate>
                                    </asp:TemplateField>             
                                <asp:TemplateField HeaderText=" Camp Code" ItemStyle-HorizontalAlign="Left" 
                                    HeaderStyle-ForeColor="White" headerStyle-backcolor="#0099cc" visible="false" >                                    
                                    <ItemTemplate>
                                     <asp:Label ID="lblcode" runat="server" Text='<%#Eval("Campaign_Code")%>' SkinID="lblMand"></asp:Label>
                                    </ItemTemplate>
                                    </asp:TemplateField>  
                         

                                  <asp:TemplateField  ItemStyle-Width="120px" HeaderText="Name Of Camp" headerStyle-backcolor="#666699"
                                    HeaderStyle-ForeColor="white" ItemStyle-HorizontalAlign="center">
                                  
                                <%--    <EditItemTemplate>
                                        <asp:TextBox ID="txtCampName" runat="server" Width="300px"  SkinID="TxtBxAllowSymb" Text='<%# Bind("Campaign_Name") %>'></asp:TextBox>
                                        
                                    </EditItemTemplate>--%>
                                    <ItemTemplate>
                                        <asp:Label ID="lblCampName" runat="server" Width="350Px" Text='<%# Bind("Campaign_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                  <asp:TemplateField  ItemStyle-Width="120px" HeaderText="Venue" headerStyle-backcolor="#666699"
                                    HeaderStyle-ForeColor="white" ItemStyle-HorizontalAlign="center">
                                  
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtvenue" runat="server" Width="300px" SkinID="TxtBxAllowSymb" Text='<%# Bind("Camp_Venue") %>'></asp:TextBox>
                                        
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblvenue" runat="server" Width="300px" Text='<%# Bind("Camp_Venue") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                   <asp:TemplateField  ItemStyle-Width="120px" HeaderText="Date" headerStyle-backcolor="#666699"
                                    HeaderStyle-ForeColor="white" ItemStyle-HorizontalAlign="center">
                                  
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtDate" runat="server" CssClass="DOBfROMDate" onkeypress="Calendar_enter(event)" ItemStyle-Width="160px" SkinID="TxtBxAllowSymb" Text='<%# Bind("Camp_Date") %>'></asp:TextBox>
                                        
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblDate" runat="server" Text='<%# Bind("Camp_Date") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:CommandField ShowHeader="True" EditText="Inline Edit"   HeaderStyle-ForeColor="White" headerStyle-backcolor="#666699"
                                    HeaderText="Mode" HeaderStyle-HorizontalAlign="CENTER" ShowEditButton="True">
                                    
                                    <ItemStyle ForeColor="DarkBlue" HorizontalAlign="Center" Font-Size="XX-Small" Font-Names="Verdana"
                                        Font-Bold="True"></ItemStyle>
                                </asp:CommandField>
                                 <asp:HyperLinkField HeaderText="Edit" headerStyle-backcolor="#666699" Text="Edit" HeaderStyle-ForeColor="white" DataNavigateUrlFormatString="CampEntryAdd.aspx?type=2&Campaign_Code={0}&Sl_No={1}"
                                    DataNavigateUrlFields="Campaign_Code,Sl_No"  ItemStyle-HorizontalAlign="Center">
                                    <ControlStyle ForeColor="DarkBlue" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
                                    </ControlStyle>
                                    <ItemStyle ForeColor="DarkBlue" Font-Bold="False"></ItemStyle>
                                </asp:HyperLinkField>

                                </Columns>
                   <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                VerticalAlign="Middle" 
                                />
</asp:GridView>

          </asp:Panel>
                 </center>  
    </form>
</body>
</html>
