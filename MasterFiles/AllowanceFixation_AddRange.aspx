<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AllowanceFixation_AddRange.aspx.cs"
    Inherits="MasterFiles_AllowanceFixation_AddRange" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <title>Allowance Fixation</title>
    <link type="text/css" rel="Stylesheet" href="../css/style.css" />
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
<script type="text/javascript" language="javascript">
         $(document).ready(function () {
             $("#testImg").hide();
             $('#linkcheck').click(function () {
                 window.setTimeout(function () {
                     $("#testImg").show();
                 }, 500);
             })
         });
               
</script> 
</head>
<body>

        <style type="text/css">
 .grid-container {
            width: 100%;
            height: 400px; /* Adjust as needed */
            overflow-y: auto;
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

<script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
      <script type="text/javascript">

            $(document).ready(function () {
            const $gridContainer = $('.grid-container');
            const $thead = $gridContainer.find('thead');

            $gridContainer.on('scroll', function () {
                const scrollTop $(this).scrollTop();
                $thead.css('transform', `translateY(${scrollTop}px)`);
            });
          });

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

<td align="left" class="stylespc">
                            <asp:Label ID="lblRegionWise" runat="server" SkinID="lblMand" Text="FieldForce Name"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                    <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA" Visible="false"
            ToolTip="Enter Text Here"></asp:TextBox>
<asp:LinkButton ID="linkcheck" runat="server" 
                            onclick="linkcheck_Click">
                          <img src="../Images/Selective_Mgr.png" />
					</asp:LinkButton>
                    <asp:DropDownList ID="ddlRegion" runat="server" SkinID="ddlRequired" Visible="false" Width="300px"
                        OnSelectedIndexChanged="ddlRegion_SelectedIndexChanged">
                    </asp:DropDownList>
                    &nbsp
                    <asp:Button ID="btnGo" runat="server" Width="30px" Height="25px" Text="Go" CssClass="BUTTON" Visible="false"
                      OnClick="btnSubmit_Click" />
                </td>
<td>
                    
                          <div id="testImg">
                                            <img id="Img1" alt="" src="~/Images/loading/loading19.gif" style="height:20px;" runat="server" /><span
                                                style="font-family: Verdana; color: Red; font-weight: bold; ">Loading Please Wait...</span>
                           </div>
                    </td>
             
                <td align="right" >
                    <asp:Label ID="lblDate" runat="server" Text="Date"  SkinID="lblMand"></asp:Label>
              
                  <asp:TextBox ID="txtTPStartDate" TabIndex="1" style="font-family:Calibri" runat="server" Width="75px" 
                        ontextchanged="txtTPStartDate_TextChanged" AutoPostBack="true" >
                        </asp:TextBox>
                                <asp:CalendarExtender ID="CalendarExtender2" runat="server" Format="dd-MM-yyyy"
                                    TargetControlID="txtTPStartDate" />
                </td>
                 <td style="width:4.6%"></td>
            </tr>

            <tr>
                <td height="20px">
                </td>
            </tr>
           
           
                         
        
            
          </table>
          </center>
           <center><asp:Label ID="lblSelect" style="white-space:pre" Text="Select the Fieldforce" ForeColor="Red" Font-Size="Large"
                            runat="server"></asp:Label></center> 



                             <asp:Panel ID="pnldes" runat="server">
  <table width="100%" >
            <tr >
               <%-- <td style="width: 20%">
                </td>--%>
                <td align="left">
                    <asp:Label ID="Label1" runat="server" SkinID="lblMand" Text="Designation"></asp:Label>
                    <asp:DropDownList ID="ddldesig" runat="server" SkinID="ddlRequired" AutoPostBack="false">
                    </asp:DropDownList>  &nbsp; &nbsp;
                </td>
                <td align="left">
                    <asp:Label ID="Label7" runat="server" SkinID="lblMand" Text="Category"></asp:Label>
                    <asp:DropDownList ID="dd2cat" runat="server" SkinID="ddlRequired" AutoPostBack="false">
                    <asp:ListItem Text="Metro" Value="Metro"></asp:ListItem>
                    <asp:ListItem Text="Non-Metro" Value="Non-Metro"></asp:ListItem>
                    </asp:DropDownList>  &nbsp; &nbsp;
                </td>
                 <td align="left">
                    <asp:Label ID="Label8" runat="server" SkinID="lblMand" Text="Status"></asp:Label>
                    <asp:DropDownList ID="dd3sts" runat="server" SkinID="ddlRequired" AutoPostBack="false">
                      <asp:ListItem Text="trainee" Value="trainee"></asp:ListItem>
                        <asp:ListItem Text="Probation" Value="Probation"></asp:ListItem>
                         <asp:ListItem Text="Confirmed" Value="Confirmed"></asp:ListItem>
                    </asp:DropDownList>  &nbsp; &nbsp;
                </td>
              
                <td align="left">
                    <asp:Label ID="Label2" runat="server" SkinID="lblMand" Text="HQ"></asp:Label>
                    <asp:TextBox ID="txthqdes" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                <td align="left">
                    <asp:Label ID="Label3" runat="server" SkinID="lblMand" Text="EX"></asp:Label>
                    <asp:TextBox ID="txtEXdes" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                 <td align="left">
                    <asp:Label ID="Label4" runat="server" SkinID="lblMand" Text="OS"></asp:Label>
                    <asp:TextBox ID="txtosdes" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                 <td align="left">
                    <asp:Label ID="Label5" runat="server" SkinID="lblMand" Text="Hill"></asp:Label>
                    <asp:TextBox ID="txthilldes" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
               <td align="left">
                    <asp:Label ID="Label6" runat="server" SkinID="lblMand" Text="Fare/KM"></asp:Label>
                    <asp:TextBox ID="txtfaredes" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                    <td align="left">
                    <asp:Label ID="Label9" runat="server" SkinID="lblMand" Text="CarFare/KM"></asp:Label>
                    <asp:TextBox ID="txtcardes" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                &nbsp;&nbsp;
                <%--  <td align="left">
                    <asp:Label ID="Label7" runat="server" SkinID="lblMand" Text="Special HQ"></asp:Label>
                    <asp:TextBox ID="txtspehqdes" runat="server" SkinID="MandTxtBox" Width="50px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                  <td align="left">
                    <asp:Label ID="Label8" runat="server" SkinID="lblMand" Text="Special EX"></asp:Label>
                    <asp:TextBox ID="txtspecexdes" runat="server" SkinID="MandTxtBox" Width="50px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                  <td align="left">
                    <asp:Label ID="Label9" runat="server" SkinID="lblMand" Text="Special OS"></asp:Label>
                    <asp:TextBox ID="txtspecosdes" runat="server" SkinID="MandTxtBox" Width="50px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                  <td align="left">
                    <asp:Label ID="Label10" runat="server" SkinID="lblMand" Text="Special Meeting Day"></asp:Label>
                    <asp:TextBox ID="txtspecmeetdes" runat="server" SkinID="MandTxtBox" Width="50px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                  <td align="left">
                    <asp:Label ID="Label11" runat="server" SkinID="lblMand" Text="Special Transit Day"></asp:Label>
                    <asp:TextBox ID="txtspectrandes" runat="server" SkinID="MandTxtBox" Width="50px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
--%>
                <td>&nbsp;&nbsp;</td>
                  <td align="left">
                    <asp:Label ID="Label12" runat="server" SkinID="lblMand"  Width="90px" Text="Range I Above Kms"></asp:Label>
                    <asp:TextBox ID="txtrange1des" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>

                 <td align="left">
                    <asp:Label ID="Label13" runat="server" SkinID="lblMand" Width="80px" Text="Range II Above Kms"></asp:Label>
                    <asp:TextBox ID="txtrange2des" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>

                  <%--*************************** Add Range Start **************************--%>
                  <td align="left">
                    <asp:Label ID="Label10" runat="server" SkinID="lblMand" Width="80px" Text="Range III Above Kms"></asp:Label>
                    <asp:TextBox ID="txtrange3des" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                  <td align="left">
                    <asp:Label ID="Label11" runat="server" SkinID="lblMand" Width="80px" Text="Range IV Above Kms"></asp:Label>
                    <asp:TextBox ID="txtrange4des" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                  <td align="left">
                    <asp:Label ID="Label19" runat="server" SkinID="lblMand" Width="80px" Text="Range V Above Kms"></asp:Label>
                    <asp:TextBox ID="txtrange5des" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                  <td align="left">
                    <asp:Label ID="Label20" runat="server" SkinID="lblMand" Width="80px" Text="Range VI Above Kms"></asp:Label>
                    <asp:TextBox ID="txtrange6des" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                  <td align="left">
                    <asp:Label ID="Label21" runat="server" SkinID="lblMand" Width="80px" Text="Range VII Above Kms"></asp:Label>
                    <asp:TextBox ID="txtrange7des" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                  <td align="left">
                    <asp:Label ID="Label22" runat="server" SkinID="lblMand" Width="80px" Text="Range VIII Above Kms"></asp:Label>
                    <asp:TextBox ID="txtrange8des" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                <%--************************ End Range ***********************--%>

                  <td align="left">
                    <asp:Label ID="Label14" runat="server" SkinID="lblMand" Visible="false" Text="one"></asp:Label>
                    <asp:TextBox ID="TextBoxx1" runat="server" SkinID="MandTxtBox" Visible="false" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                  <td align="left">
                    <asp:Label ID="Label15" runat="server" SkinID="lblMand" Visible="false" Text="two"></asp:Label>
                    <asp:TextBox ID="TextBoxx2" runat="server" SkinID="MandTxtBox" Visible="false" Width="60px" CssClass="TEXTAREA"></asp:TextBox>
                </td>
                  <td align="left">
                    <asp:Label ID="Label16" runat="server" SkinID="lblMand" Text="three" Visible="false"></asp:Label>
                    <asp:TextBox ID="TextBoxx3" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA" Visible="false"></asp:TextBox>
                </td>
                  <td align="left">
                    <asp:Label ID="Label17" runat="server" SkinID="lblMand" Text="four" Visible="false"></asp:Label>
                    <asp:TextBox ID="TextBoxx4" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA" Visible="false"></asp:TextBox>
                </td>
                  <td align="left">
                    <asp:Label ID="Label18" runat="server" SkinID="lblMand" Text="five" Visible="false"></asp:Label>
                    <asp:TextBox ID="TextBoxx5" runat="server" SkinID="MandTxtBox" Width="60px" CssClass="TEXTAREA" Visible="false"></asp:TextBox>
                </td>
                <td>
                <asp:Button Visible="true" ID="btndes" runat="server" Width="30px" Height="25px" Text="Go"
                            CssClass="BUTTON" OnClick="btndes_Click" />
                </td>

            </tr>
        </table>
</asp:Panel>

        <br />
     
          <center>
          <table width="90%">
            <tr>  
           
               <td  align="center">
                    <div class="grid-container">
                    <asp:GridView ID="grdWTAllowance" Width="90%" runat="server" AutoGenerateColumns="false"
                        BorderStyle="Solid" CssClass="mGrid" AlternatingRowStyle-CssClass="alt" 
                        GridLines="None" onrowdatabound="grdWTAllowance_RowDataBound">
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
                            <asp:TemplateField HeaderText="Employee Code" HeaderStyle-Width="10%" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblEmpcode" SkinID="lblMand" Text='<%# Eval("sf_emp_id")%>'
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
                             <asp:TemplateField HeaderText="Category" HeaderStyle-Width="10%" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblCat" SkinID="lblMand" Text='<%# Eval("sf_desgn")%>'
                                        runat="server"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                             <asp:TemplateField HeaderText="Status" HeaderStyle-Width="10%" ItemStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblSts" SkinID="lblMand" Text='<%# Eval("Fieldforce_Type")%>'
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
                                    <asp:TextBox ID="txtHq" style="text-align:center;font-family:Calibri" Width="50px"  Text='<%# Eval("HQ_Allowance")%>' runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="EX-HQ" ItemStyle-HorizontalAlign="Center" HeaderStyle-Width="50px">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtEXHQ" style="text-align:center;font-family:Calibri" Width="60px" Text='<%# Eval("EX_HQ_Allowance")%>' runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="OS" ItemStyle-HorizontalAlign="Center" HeaderStyle-Width="40px">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtOS" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("OS_Allowance")%>' runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Hill" ItemStyle-HorizontalAlign="Center" HeaderStyle-Width="10px">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtHill" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Hill_Allowance")%>' runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Fare/KM" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtFareKm" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("FareKm_Allowance")%>'  runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                             <asp:TemplateField HeaderText="CarFare/KM" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtCarKm" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("CarKm_Allowance")%>'  runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                              <HeaderTemplate>
                                <table id="tblData" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" width="3%">Range I Above Kms.&nbsp;
                                        <asp:TextBox ID="txtRange" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:TextBox>
                                        <asp:RadioButtonList ID="rbtLstRating" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="true" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>

                                    </tr></table>
                                    </HeaderTemplate>

                                <ItemTemplate>
                                    <asp:TextBox ID="txtRangeofFare1" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare1")%>'  runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                                                            <HeaderTemplate>
                                <table id="tblData2" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" >Range II Above Kms.&nbsp;
                                        <asp:TextBox ID="txtRange2" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:TextBox>
                                        <asp:RadioButtonList ID="rbtLstRating2" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="True" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>

                                    </tr></table>
                                    </HeaderTemplate>

                                <ItemTemplate>
                                    <asp:TextBox ID="txtRangeofFare2" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare2")%>'  runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                              <%--  **************** Extra Range Added Start  ***********************--%>

                             <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                              <HeaderTemplate>
                                <table id="tblData" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" width="3%">Range III Above Kms.&nbsp;
                                        <asp:TextBox ID="txtRange3" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:TextBox>
                                        <asp:RadioButtonList ID="rbtLstRating3" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="true" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>
                                    </tr></table>
                                    </HeaderTemplate>
                                <ItemTemplate>
                                    <asp:TextBox ID="txtRangeofFare3" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare3")%>'  runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>

                              <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                              <HeaderTemplate>
                                <table id="tblData" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" width="3%">Range IV Above Kms.&nbsp;
                                        <asp:TextBox ID="txtRange4" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:TextBox>
                                        <asp:RadioButtonList ID="rbtLstRating4" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="true" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>
                                    </tr></table>
                                    </HeaderTemplate>
                                <ItemTemplate>
                                    <asp:TextBox ID="txtRangeofFare4" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare4")%>'  runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>

                              <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                              <HeaderTemplate>
                                <table id="tblData" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" width="3%">Range V Above Kms.&nbsp;
                                        <asp:TextBox ID="txtRange5" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:TextBox>
                                        <asp:RadioButtonList ID="rbtLstRating5" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="true" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>
                                    </tr></table>
                                    </HeaderTemplate>
                                <ItemTemplate>
                                    <asp:TextBox ID="txtRangeofFare5" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare5")%>'  runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>

                              <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                              <HeaderTemplate>
                                <table id="tblData" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" width="3%">Range VI Above Kms.&nbsp;
                                        <asp:TextBox ID="txtRange6" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:TextBox>
                                        <asp:RadioButtonList ID="rbtLstRating6" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="true" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>
                                    </tr></table>
                                    </HeaderTemplate>
                                <ItemTemplate>
                                    <asp:TextBox ID="txtRangeofFare6" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare6")%>'  runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>

                              <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                              <HeaderTemplate>
                                <table id="tblData" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" width="3%">Range VII Above Kms.&nbsp;
                                        <asp:TextBox ID="txtRange7" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:TextBox>
                                        <asp:RadioButtonList ID="rbtLstRating7" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="true" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>
                                    </tr></table>
                                    </HeaderTemplate>
                                <ItemTemplate>
                                    <asp:TextBox ID="txtRangeofFare7" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare7")%>'  runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>

                              <asp:TemplateField HeaderText="Range of Fare" ItemStyle-HorizontalAlign="Center">
                              <HeaderTemplate>
                                <table id="tblData" border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" width="3%">Range VIII Above Kms.&nbsp;
                                        <asp:TextBox ID="txtRange8" style="text-align:center;font-family:Calibri" Width="50px" Text='60'  runat="server"></asp:TextBox>
                                        <asp:RadioButtonList ID="rbtLstRating8" runat="server" 
                                        RepeatDirection="Horizontal" RepeatLayout="Table">
                                            <asp:ListItem Text="Consolidated" Selected="true" Value="Consolidated"></asp:ListItem>
                                            <asp:ListItem Text="Separate" Value="Separate"></asp:ListItem>
                                        </asp:RadioButtonList>            
                                        </td>
                                    </tr></table>
                                    </HeaderTemplate>
                                <ItemTemplate>
                                    <asp:TextBox ID="txtRangeofFare8" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Range_of_Fare8")%>'  runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <%--  **************** Extra Range Added  End  ***********************--%>
                             <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox13" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column1")%>' runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>

                             <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">

                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox14" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column2")%>' runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>

                             <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox15" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column3")%>' runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>     
                            
                             <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox16"  style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column4")%>' runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>  
                            
                            <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox17"  style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column5")%>' runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>   
                            <asp:TemplateField HeaderText="Range of Fare" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox18"  style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Fixed_Column6")%>' runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField> 
                            <asp:TemplateField HeaderText="Wtype_Fixed_Column1" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox20" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Wtype_Fixed_Column1")%>' runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>

                             <asp:TemplateField HeaderText="Wtype_Fixed_Column2" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox21" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Wtype_Fixed_Column2")%>' runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>

                             <asp:TemplateField HeaderText="Wtype_Fixed_Column3" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox22" style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Wtype_Fixed_Column3")%>' runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>     
                            
                             <asp:TemplateField HeaderText="Wtype_Fixed_Column4" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox23"  style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Wtype_Fixed_Column4")%>' runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>  
                            
                            <asp:TemplateField HeaderText="Wtype_Fixed_Column5" Visible="false" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox24"  style="text-align:center;font-family:Calibri" Width="50px" Text='<%# Eval("Wtype_Fixed_Column5")%>' runat="server"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>                      
                            
                            <asp:TemplateField HeaderText="Effective From" HeaderStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtEffective" style="text-align:center;font-family:Calibri" Width="80px" runat="server" Text='<%# Eval("Effective_Form")%>' ReadOnly="false" MaxLength="10"></asp:TextBox>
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
            <tr>
                <td colspan="6" align="center">
                    <asp:Button ID="btnSave" CssClass="BUTTON" style="margin-left:80px" 
                        runat="server" Width="50px" Visible="false" 
                     Text="Save"  OnClick="btnSave_Click" 
                          />
                </td>
            </tr>
        </table>
       </center>
        <br />
    </div>
    </form>
</body>
</html>
