<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AllowanceFixation_View.aspx.cs"
    Inherits="MasterFiles_AllowanceFixation_View" EnableEventValidation="false" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Allowance Fixation View</title>
    <link type="text/css" rel="Stylesheet" href="../css/style.css" />
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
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

    <style type="text/css">
 .grid-container {
            width: 90%;
            height: 400px; /* Adjust as needed */
            /*overflow-y: auto;*/
            position: relative;
            margin: 0 auto;
        }

        .mGrid {
            width: 100%;
            border-collapse: collapse;
        }

        .mGrid th, .mGrid td {
            padding: 8px;
            text-align: left;
            border: 1px solid #ddd;
        }

        .mGrid th {
            background: #f9f9f9; /* Change background as needed */
            position: -webkit-sticky;
            position: sticky;
            top: 0;
            z-index: 10;
        }

    </style>
<script type="text/javascript">
    function Calculation() {
    alert('test')
        var grid = document.getElementById("<%= grdWTAllowance.ClientID%>");
        for (var i = 0; i < grid.rows.length - 1; i++) {
            var txtAmountReceive = $("input[id*=myTextBox13]")
            if (txtAmountReceive[i].value != '') {

                alert(txtAmountReceive[i].value);
                
            }
        }
    }  
</script> 

<script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
      <script type="text/javascript">
          $(function () {
              var $txt = $('input[id$=txtNew]');
              var $ddl = $('select[id$=ddlRegion]');
              var $items = $('select[id$=ddlRegion] option');

              $txt.on('keyup', function () {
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

             $(document).ready(function () {
            //const $gridContainer = $('.grid-container');
            //const $thead = $gridContainer.find('thead');

            //$gridContainer.on('scroll', function () {
            //    const scrollTop $(this).scrollTop();
            //    $thead.css('transform', `translateY(${scrollTop}px)`);
            //});
        });
 
    </script>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
    </div>
    <div>
    <center>
        <table width="90%">
            <tr>
            <td style="width:4.6%"></td>
                <td align="left">
                    <asp:Label ID="lblRegionWise" width="110px" runat="server" SkinID="lblMand" Text="Field Force Name"></asp:Label>

                    <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA"
            ToolTip="Enter Text Here"></asp:TextBox>
                    <asp:DropDownList ID="ddlRegion" runat="server" SkinID="ddlRequired" AutoPostBack="false" Width="300px"
                        OnSelectedIndexChanged="ddlRegion_SelectedIndexChanged">
                    </asp:DropDownList>
                    &nbsp
                    <asp:Button Visible="true" ID="btnGo" runat="server" Width="30px" Height="25px" Text="Go" CssClass="BUTTON"
                      OnClick="btnSubmit_Click" />
                </td>
             
                
                 <td style="width:4.6%"></td>
            </tr>
            <tr>
                <td height="20px">
                </td>
            </tr>
          </table>
          </center>
           <table align="right" style="margin-right: 150px">
            <tr>           
                <td align="left">
                    <asp:Panel ID="pnlExcel" runat="server" Visible="false">
                        <asp:LinkButton ID="btnExcel" BorderColor="Black" BorderWidth="1PX" BackColor="#66ff66" Text="Excel" OnClick="btnExcel_Click" runat="server" Style="text-align:center; width: 60px; height: 22px; text-decoration:none;color:Black"></asp:LinkButton>
                    </asp:Panel>
                </td>
                
                <td align="right">                    
                    <asp:Panel ID="pnlprint" runat="server" Visible="false">
                        <input type="button" id="btnPrint" value="Print" style="width: 60px; height: 25px"
                            onclick="PrintGridData()" />
                    </asp:Panel>
                </td>
            </tr>
        </table>
        
          <center>
          <table width="90%">
            <tr>  
          
           
               <td  align="center">
               <div class="grid-container">
                    <asp:GridView ID="grdWTAllowance" Width="90%" runat="server" AutoGenerateColumns="false"
                        BorderStyle="Solid" CssClass="mGrid" AlternatingRowStyle-CssClass="alt" 
                        GridLines="None">
                        <Columns>
                            <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="4%">
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" SkinID="lblMand" runat="server" Text='<%# ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="FieldForce Name" HeaderStyle-Width="10%" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblFieldForceName" Width="240px" SkinID="lblMand" Text='<%# Eval("sf_Name")%>'
                                        runat="server"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Designation_Code" HeaderStyle-Width="10%" Visible="false" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lbldesigcode" SkinID="lblMand" Text='<%# Eval("Designation_Code")%>' Visible="false"
                                        runat="server"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="SF_Code" HeaderStyle-Width="10%" Visible="false" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblsfcode" SkinID="lblMand" Text='<%# Eval("sf_code")%>' Visible="false"
                                        runat="server"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Designation" HeaderStyle-Width="10%" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblDesignation" SkinID="lblMand" Text='<%# Eval("Designation_Short_Name")%>'
                                        runat="server"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="HQ" HeaderStyle-Width="10%" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblsf_hq" SkinID="lblMand" Width="120px" Text='<%# Eval("sf_hq")%>' runat="server"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="HQ_Exp" ItemStyle-HorizontalAlign="Left" HeaderStyle-Width="5px">
                                <ItemTemplate>
                                    <asp:label ID="txtHq" style="text-align:center;font-family:Calibri" Width="50px"  Text='<%# Eval("HQ_Allowance")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="EX-HQ" ItemStyle-HorizontalAlign="Center" HeaderStyle-Width="50px">
                                <ItemTemplate>
                                    <asp:label ID="txtEXHQ" style="text-align:center;font-family:Calibri" Width="60px" Text='<%# Eval("EX_HQ_Allowance")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="OS" ItemStyle-HorizontalAlign="Center" HeaderStyle-Width="40px">
                                <ItemTemplate>
                                    <asp:label ID="txtOS" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("OS_Allowance")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Hill" ItemStyle-HorizontalAlign="Center" HeaderStyle-Width="10px">
                                <ItemTemplate>
                                    <asp:label ID="txtHill" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Hill_Allowance")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Fare/KM" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:label ID="txtFareKm" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("FareKm_Allowance")%>'  runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                              <HeaderTemplate>
                                <table id="tblData" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" width="3%">Range I Above Kms.&nbsp;
                                        <asp:label ID="txtRange" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:label>
                                        <asp:RadioButtonList Enabled="false" ID="rbtLstRating" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="true" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>

                                    </tr></table>
                                    </HeaderTemplate>

                                <ItemTemplate>
                                    <asp:label ID="txtRangeofFare1" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare1")%>'  runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                                                            <HeaderTemplate>
                                <table id="tblData2" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" >Range II Above Kms.&nbsp;
                                        <asp:label ID="txtRange2" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:label>
                                        <asp:RadioButtonList Enabled="false" ID="rbtLstRating2" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="True" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>

                                    </tr></table>
                                    </HeaderTemplate>

                                <ItemTemplate>
                                    <asp:label ID="txtRangeofFare2" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare2")%>'  runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                                                            <HeaderTemplate>
                                <table id="tblData3" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" >Range III Above Kms.&nbsp;
                                        <asp:label ID="txtRange3" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:label>
                                        <asp:RadioButtonList Enabled="false" ID="rbtLstRating3" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="True" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>

                                    </tr></table>
                                    </HeaderTemplate>

                                <ItemTemplate>
                                    <asp:label ID="txtRangeofFare3" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare3")%>'  runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                              <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                                                            <HeaderTemplate>
                                <table id="tblData4" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" >Range IV Above Kms.&nbsp;
                                        <asp:label ID="txtRange4" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:label>
                                        <asp:RadioButtonList Enabled="false" ID="rbtLstRating4" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="True" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>

                                    </tr></table>
                                    </HeaderTemplate>

                                <ItemTemplate>
                                    <asp:label ID="txtRangeofFare4" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare4")%>'  runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                                                            <HeaderTemplate>
                                <table id="tblData5" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" >Range V Above Kms.&nbsp;
                                        <asp:label ID="txtRange5" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:label>
                                        <asp:RadioButtonList Enabled="false" ID="rbtLstRating5" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="True" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>

                                    </tr></table>
                                    </HeaderTemplate>

                                <ItemTemplate>
                                    <asp:label ID="txtRangeofFare5" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare5")%>'  runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                                                            <HeaderTemplate>
                                <table id="tblData6" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" >Range VI Above Kms.&nbsp;
                                        <asp:label ID="txtRange6" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:label>
                                        <asp:RadioButtonList Enabled="false" ID="rbtLstRating6" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="True" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>

                                    </tr></table>
                                    </HeaderTemplate>

                                <ItemTemplate>
                                    <asp:label ID="txtRangeofFare6" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare6")%>'  runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                                                            <HeaderTemplate>
                                <table id="tblData7" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" >Range VII Above Kms.&nbsp;
                                        <asp:label ID="txtRange7" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:label>
                                        <asp:RadioButtonList Enabled="false" ID="rbtLstRating7" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="True" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>

                                    </tr></table>
                                    </HeaderTemplate>

                                <ItemTemplate>
                                    <asp:label ID="txtRangeofFare7" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare7")%>'  runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                                                            <HeaderTemplate>
                                <table id="tblData8" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" >Range VIII Above Kms.&nbsp;
                                        <asp:label ID="txtRange8" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:label>
                                        <asp:RadioButtonList Enabled="false" ID="rbtLstRating8" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="True" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>

                                    </tr></table>
                                    </HeaderTemplate>

                                <ItemTemplate>
                                    <asp:label ID="txtRangeofFare8" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare8")%>'  runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                             <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:label ID="TextBox13" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column1")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                             <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">

                                <ItemTemplate>
                                    <asp:label ID="TextBox14" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column2")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                             <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:label ID="TextBox15" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column3")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>     
                            
                             <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:label ID="TextBox16"  style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column4")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>  
                            
                            <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:label ID="TextBox17"  style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column5")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>   
                            
                            <asp:TemplateField HeaderText="Wtype_Fixed_Column1" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:label ID="TextBox20" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Wtype_Fixed_Column1")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                             <asp:TemplateField HeaderText="Wtype_Fixed_Column2" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:label ID="TextBox21" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Wtype_Fixed_Column2")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                             <asp:TemplateField HeaderText="Wtype_Fixed_Column3" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:label ID="TextBox22" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Wtype_Fixed_Column3")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>     
                            
                             <asp:TemplateField HeaderText="Wtype_Fixed_Column4" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:label ID="TextBox23"  style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Wtype_Fixed_Column4")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>  
                            
                            <asp:TemplateField HeaderText="Wtype_Fixed_Column5" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:label ID="TextBox24"  style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Wtype_Fixed_Column5")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>                      
                            
                            <asp:TemplateField HeaderText="Effective From" HeaderStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:label ID="txtEffective" style="text-align:center;font-family:Calibri" Width="80px" runat="server" Text='<%# Eval("Effective_Form")%>' ReadOnly="false" MaxLength="10"></asp:label>
                                   <%-- <asp:CalendarExtender ID="CalendarExtender2" Format="dd/MM/yyyy" TargetControlID="txtEffective"  runat="server" />--%>
                                </ItemTemplate>
                            </asp:TemplateField>  
                            
                            <%--<asp:TemplateField>                                                          
                               <ItemTemplate>
                                    <asp:Repeater ID="rptCont" runat="server">
                                        <ItemTemplate>
                                                   <asp:TextBox ID="txtRept" runat="server"></asp:TextBox> 
                                        </ItemTemplate>
                                    </asp:Repeater>
                              </ItemTemplate>
                            </asp:TemplateField>--%>
                           
                        </Columns>
                    </asp:GridView>
              </div>
                </td>
                
            </tr>
             
            <tr>
                <td height="20px">
                </td>
            </tr>
            
        </table>
       </center>
        
        <br />
    
     <asp:Panel ID="pnlContents"  runat="server" Width="100%" style="display:none">
     
                    
                         <asp:GridView ID="GrdViewExpense" runat="server" Width="85%" HorizontalAlign="Center"
                AutoGenerateColumns="false" Font-Size="10" EmptyDataText="No Records Found" GridLines="None"
                CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt">
                <HeaderStyle Font-Bold="False" />
                <PagerStyle CssClass="pgr"></PagerStyle>
                <SelectedRowStyle BackColor="BurlyWood" />
                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                        <Columns>
                            <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="4%">
                             <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblSNo" SkinID="lblMand" runat="server" Text='<%# ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="FieldForce Name" HeaderStyle-Width="10%" ItemStyle-HorizontalAlign="Left">
                             <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblFieldForceName" Width="240px" SkinID="lblMand" Text='<%# Eval("sf_Name")%>'
                                        runat="server"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Designation_Code" HeaderStyle-Width="10%" Visible="false" ItemStyle-HorizontalAlign="Left">
                             <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lbldesigcode" SkinID="lblMand" Text='<%# Eval("Designation_Code")%>' Visible="false"
                                        runat="server"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="SF_Code" HeaderStyle-Width="10%" Visible="false" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblsfcode" SkinID="lblMand" Text='<%# Eval("sf_code")%>' Visible="false"
                                        runat="server"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Designation" HeaderStyle-Width="10%" ItemStyle-HorizontalAlign="Left">
                             <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblDesignation" SkinID="lblMand" Text='<%# Eval("Designation_Short_Name")%>'
                                        runat="server"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="HQ" HeaderStyle-Width="10%" ItemStyle-HorizontalAlign="Left">
                             <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblsf_hq" SkinID="lblMand" Width="120px" Text='<%# Eval("sf_hq")%>' runat="server"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="HQ_Exp" ItemStyle-HorizontalAlign="Left" HeaderStyle-Width="5px">
                             <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="txtHq" style="text-align:center;font-family:Calibri" Width="50px"  Text='<%# Eval("HQ_Allowance")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="EX-HQ" ItemStyle-HorizontalAlign="Center" HeaderStyle-Width="50px">
                             <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="txtEXHQ" style="text-align:center;font-family:Calibri" Width="60px" Text='<%# Eval("EX_HQ_Allowance")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="OS" ItemStyle-HorizontalAlign="Center" HeaderStyle-Width="40px">
                             <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="txtOS" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("OS_Allowance")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Hill" ItemStyle-HorizontalAlign="Center" HeaderStyle-Width="10px">
                             <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="txtHill" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Hill_Allowance")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Fare/KM" ItemStyle-HorizontalAlign="Center">
                             <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="txtFareKm" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("FareKm_Allowance")%>'  runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                              <HeaderTemplate>
                                <table id="tblData" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" width="3%">Range I Above Kms.&nbsp;
                                        <asp:label ID="txtRange" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:label>
                                        <asp:RadioButtonList  ID="rbtLstRating" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="true" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>

                                    </tr></table>
                                    </HeaderTemplate>
                                     <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="txtRangeofFare1" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare1")%>'  runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                                                            <HeaderTemplate>
                                <table id="tblData2" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" >Range II Above Kms.&nbsp;
                                        <asp:label ID="txtRange2" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:label>
                                        <asp:RadioButtonList ID="rbtLstRating2" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="True" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>

                                    </tr></table>
                                    </HeaderTemplate>
                                     <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="txtRangeofFare2" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare2")%>'  runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                             <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                              <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="TextBox13" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column1")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                             <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                              <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="TextBox14" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column2")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                             <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                              <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="TextBox15" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column3")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>     
                            
                             <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                              <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="TextBox16"  style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column4")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>  
                            
                            <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                             <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="TextBox17"  style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column5")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>   
                            
                            <asp:TemplateField HeaderText="Wtype_Fixed_Column1" Visible="false" ItemStyle-HorizontalAlign="Center">
                             <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="TextBox20" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Wtype_Fixed_Column1")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                             <asp:TemplateField HeaderText="Wtype_Fixed_Column2" Visible="false" ItemStyle-HorizontalAlign="Center">
                              <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="TextBox21" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Wtype_Fixed_Column2")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>

                             <asp:TemplateField HeaderText="Wtype_Fixed_Column3" Visible="false" ItemStyle-HorizontalAlign="Center">
                              <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="TextBox22" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Wtype_Fixed_Column3")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>     
                            
                             <asp:TemplateField HeaderText="Wtype_Fixed_Column4" Visible="false" ItemStyle-HorizontalAlign="Center">
                              <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="TextBox23"  style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Wtype_Fixed_Column4")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>  
                            
                            <asp:TemplateField HeaderText="Wtype_Fixed_Column5" Visible="false" ItemStyle-HorizontalAlign="Center">
                             <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="TextBox24"  style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Wtype_Fixed_Column5")%>' runat="server"></asp:label>
                                </ItemTemplate>
                            </asp:TemplateField>                      
                            
                            <asp:TemplateField HeaderText="Effective From" HeaderStyle-HorizontalAlign="Center">
                             <ItemStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black" HorizontalAlign="center">
                        </ItemStyle>
                        <HeaderStyle BorderStyle="Solid" BorderWidth="1px" BorderColor="Black"></HeaderStyle>
                                <ItemTemplate>
                                    <asp:label ID="txtEffective" style="text-align:center;font-family:Calibri" Width="80px" runat="server" Text='<%# Eval("Effective_Form")%>' ReadOnly="false" MaxLength="10"></asp:label>
                                 
                                </ItemTemplate>
                            </asp:TemplateField>  
                            
                          
                           
                        </Columns>
                        <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                    VerticalAlign="Middle" />
                    </asp:GridView>
                    
                   </asp:Panel>
                   </div>
    </form>
</body>
</html>
