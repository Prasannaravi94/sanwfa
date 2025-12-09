<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Delayed_Released.aspx.cs" Inherits="MasterFiles_Options_Delayed_Released" %>

<%--<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Delayed_Release.aspx.cs" EnableEventValidation="false" Inherits="MasterFiles_Options_Delayed_Release" %>--%>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Delayed Release</title>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <%--<link type="text/css" rel="stylesheet" href="../../css/Grid.css" />--%>
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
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

        });
    </script>

    <script type="text/javascript" language="javascript">
        function validateCheckBoxes() {
            var isValid = false;
            var gridView = document.getElementById('<%= grdRelease.ClientID %>');
            var validator = document.getElementById('RequiredFieldValidator1');
            for (var i = 1; i < gridView.rows.length; i++) {
                var inputs = gridView.rows[i].getElementsByTagName('input');
                if (inputs != null) {
                    if (inputs[0].type == "checkbox") {
                        if (inputs[0].checked) {
                            isValid = true;

                            if (confirm('Do you want to Realease?')) {

                            }
                            else {
                                return false;
                            }
                            return true;

                            if (confirm('Do you want to Realease?')) {
                                if (confirm('Are you sure?')) {
                                    ShowProgress();

                                    return true;

                                }
                                else {
                                    return false;
                                }
                            }
                            else {
                                return false;
                            }
                        }
                    }
                }
            }
            alert("Please Select at least one record.");

            return false;
        }
    </script>
    <script type="text/javascript">
        $(function () {
            var $txt = $('input[id$=txtNew]');
            var $ddl = $('select[id$=ddlFieldForce]');
            var $items = $('select[id$=ddlFieldForce] option');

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
    <script type="text/javascript">
        $(function () {
            var $txt = $('input[id$=txtNew]');
            var $ddl = $('select[id$=ddlFieldForce1]');
            var $items = $('select[id$=ddlFieldForce1] option');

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
    <script type="text/javascript">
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
              
              ShowDateWise();
          });
    </script>
    <link href="../../assets/css/select2.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/css/bootstrap-select.min.css" />
    <script type="text/javascript">
        $(document).ready(function () {
            $(".custom-select2").select2();
        });
    </script>
  
    <script type="text/javascript">


        function ShowDateWise() {
            var fieldForce = document.getElementById('<%=ddlFieldForce.ClientID%>').value;
            var x = document.getElementById('ChkDtWise');
            if (fieldForce == '0') {
                x.style.display = "block";
                $('#ChkDtWise').siblings()[0].style.display = "block";
            }
            else {
                x.style.display = "none";
                $('#ChkDtWise').siblings()[0].style.display = "none";
            }

            document.getElementById("ChkDtWise").checked = false;
            var ddlDate = document.getElementById('divddlDate');
            ddlDate.style.display = "none";
        }

        function DateWiseMissed() {
            var checkBox = document.getElementById("ChkDtWise");
            var ddlDate = document.getElementById('divddlDate');
            if (checkBox.checked) {

                ddlDate.style.display = "block";

            } else {
                ddlDate.style.display = "none";


            }

        }


    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div id="Divid" runat="server">
            </div>
            <br />
        <center>
              <table>
                    <tr style="height:25px;">
                <tr style="height:25px;">
                <td align="left" class="stylespc">
                    <asp:Label ID="lblYear" runat="server" Text="Year" SkinID="lblMand"></asp:Label>                    
                 </td>
                 <td align="left" class="stylespc"> 
                    <asp:DropDownList ID="ddlYear" runat="server" SkinID="ddlRequired" AutoPostBack="true"  
                         onselectedindexchanged="ddlYear_SelectedIndexChanged">
                    </asp:DropDownList>
                </td>
            </tr>
            </tr>
                     <tr style="height:25px;" >
                <td align="left" class="stylespc">
                    <asp:Label ID="lblMonth" runat="server" Text="Month" SkinID="lblMand"></asp:Label>                  
               </td>
               <td align="left" class="stylespc">
                    <asp:DropDownList ID="ddlMonth" runat="server" SkinID="ddlRequired" AutoPostBack="true"  OnSelectedIndexChanged="ddlMonth_SelectedIndexChanged">
                        <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
                        <asp:ListItem Value="1" Text="January"></asp:ListItem>
                        <asp:ListItem Value="2" Text="February"></asp:ListItem>
                        <asp:ListItem Value="3" Text="March"></asp:ListItem>
                        <asp:ListItem Value="4" Text="April"></asp:ListItem>
                        <asp:ListItem Value="5" Text="May"></asp:ListItem>
                        <asp:ListItem Value="6" Text="June"></asp:ListItem>
                        <asp:ListItem Value="7" Text="July"></asp:ListItem>
                        <asp:ListItem Value="8" Text="August"></asp:ListItem>
                        <asp:ListItem Value="9" Text="September"></asp:ListItem>
                        <asp:ListItem Value="10" Text="October"></asp:ListItem>
                        <asp:ListItem Value="11" Text="November"></asp:ListItem>
                        <asp:ListItem Value="12" Text="December"></asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
                     <tr style="height:25px">
                <td align="left" class="stylespc">
                    <asp:Label ID="lblFF" runat="server" Text="FieldForce Name" SkinID="lblMand"></asp:Label>     
                    </td>
                    <td align="left" class="stylespc">   
                    <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA"
            ToolTip="Enter Text Here"></asp:TextBox>         
                    <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired" Width="300px"  onchange="ShowDateWise()">
                   
                    </asp:DropDownList>
                    <asp:Button ID="btnGo" runat="server" CssClass="BUTTON" Width="30px" Height="25px" Text="Go" onclick="btnGo_Click"  />
                </td>
                   <td>
                   <asp:DropDownList ID="DropDownList1" runat="server" SkinID="ddlRequired" Width="300px" Visible="false">
                   
                    </asp:DropDownList>
                    <asp:Button ID="Button2" runat="server" CssClass="BUTTON" Width="30px" Visible="false"  Height="25px" Text="Go" onclick="btnGo1_Click"  />
                </td>
              
              
            </tr>
                   <tr style="height:25px" >
                  <td>
                     <asp:CheckBox ID="ChkDtWise" runat="server" Text="Date-Wise" onclick="DateWiseMissed()"></asp:CheckBox>
                      <div id="divddlDate">
                                    <asp:DropDownList ID="ddlDate" runat="server">
                                        <asp:ListItem>1</asp:ListItem>
                                        <asp:ListItem>2</asp:ListItem>
                                        <asp:ListItem>3</asp:ListItem>
                                        <asp:ListItem>4</asp:ListItem>
                                        <asp:ListItem>5</asp:ListItem>
                                        <asp:ListItem>6</asp:ListItem>
                                        <asp:ListItem>7</asp:ListItem>
                                        <asp:ListItem>8</asp:ListItem>
                                        <asp:ListItem>9</asp:ListItem>
                                        <asp:ListItem>10</asp:ListItem>
                                        <asp:ListItem>11</asp:ListItem>
                                        <asp:ListItem>12</asp:ListItem>
                                        <asp:ListItem>13</asp:ListItem>
                                        <asp:ListItem>14</asp:ListItem>
                                        <asp:ListItem>15</asp:ListItem>
                                        <asp:ListItem>16</asp:ListItem>
                                        <asp:ListItem>17</asp:ListItem>
                                        <asp:ListItem>18</asp:ListItem>
                                        <asp:ListItem>19</asp:ListItem>
                                        <asp:ListItem>20</asp:ListItem>
                                        <asp:ListItem>21</asp:ListItem>
                                        <asp:ListItem>22</asp:ListItem>
                                        <asp:ListItem>23</asp:ListItem>
                                        <asp:ListItem>24</asp:ListItem>
                                        <asp:ListItem>25</asp:ListItem>
                                        <asp:ListItem>26</asp:ListItem>
                                        <asp:ListItem>27</asp:ListItem>
                                        <asp:ListItem>28</asp:ListItem>
                                        <asp:ListItem>29</asp:ListItem>
                                        <asp:ListItem>30</asp:ListItem>
                                        <asp:ListItem>31</asp:ListItem>
                                    </asp:DropDownList>

                                </div>
                </td>
            </tr>
               
             
                  
                  
                  
                  
                  
                  
                  
                  
                  
                  
                  
                  
                   </table>
        </center>
           <table align ="right" >
           <tr align="center"> 
             <td align ="center">
                <span runat="server" id="levelset" style="border-style:none; font-family:Verdana; font-size:14px; border-color:#E0E0E0; color :#8A2EE6"><asp:LinkButton ID="lnk" ForeColor="#e0f3ff" runat="server" Text="." onclick="lnk_Click" Font-Underline="false"></asp:LinkButton></span>
             </td>
           </tr>
          </table>
              <br />
                    <table width="100%" align="center">
                     <tbody>
                    <tr>
                        <td style="width: 4%" />
                        <td align="left" style="width: 50%">
                             <asp:DropDownList ID="ddlFieldForce1" runat="server" CssClass="custom-select2 nice-select" Visible="false">
                                </asp:DropDownList>
                             <asp:Button ID="btnGo1" runat="server" CssClass="savebutton" Visible="false" Text="Go" OnClick="btnGo1_Click" />
                            <asp:Label ID="SearchBy" Font-Bold="true" runat="server" Text="SearchBy" ForeColor="Purple">
                            </asp:Label>
                            &nbsp;  
                            <asp:DropDownList ID="ddlFields" SkinID="ddlRequired" runat="server" CssClass="DropDownList"
                                AutoPostBack="true" OnSelectedIndexChanged="ddlFields_SelectedIndexChanged">
                                <asp:ListItem Selected="true" Value="">---Select---</asp:ListItem>                           
                                <asp:ListItem Value="StateName">State</asp:ListItem>
                           
                       
                            </asp:DropDownList> 
                            
                          
                            <asp:DropDownList ID="ddlSrc" runat="server" Visible="false" onfocus="this.style.backgroundColor='#E0EE9D'" 
                                SkinID="ddlRequired" TabIndex="4">
                            </asp:DropDownList>
                        <asp:Button ID="btnSearch" OnClick="btnSearch_Click" runat="server" Text="Go" Width="30px"  CssClass="BUTTON" Height="25px"  Visible="false" />
               

                           <%-- <asp:LinkButton  ID="btnSearch" OnClick="btnSearch_Click" runat="server" Text="Go" Width="30px" Height="25px"  Visible="false">
                            </asp:LinkButton>--%>
                         <%--   <asp:LinkButton ID="btnSearch" OnClick="btnSearch_Click" runat="server" Text="Go"></asp:LinkButton>--%>
                        </td>
                      
                    </tr>
                </tbody>
            </table>
           <table width="100%" align="center">
        <tbody>               
            <tr>
                <td colspan="2" align="center">
                    <asp:GridView ID="grdRelease" runat="server" Width="85%" HorizontalAlign="Center" 
                        AutoGenerateColumns="false"  EmptyDataText="No Records Found"   
                        GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt"
                        OnRowDataBound="grdSalesForce_RowDataBound">
                        <HeaderStyle Font-Bold="False" />
                        <SelectedRowStyle BackColor="BurlyWood"/>
                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                        <Columns>   
   <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="20px" ItemStyle-HorizontalAlign="Left" HeaderStyle-ForeColor="White">
                            <ItemTemplate>
                                <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>    
                         <asp:TemplateField HeaderText="" HeaderStyle-Width="100px" ItemStyle-HorizontalAlign="Center" HeaderStyle-ForeColor="White">
                          <HeaderTemplate >
                             <asp:CheckBox ID="chkAll" Text="Release All" runat="server" onclick = "checkAll(this);" />
                           </HeaderTemplate>
                            <ItemTemplate>                            
                                <asp:CheckBox ID="chkRelease" runat="server" />
                            </ItemTemplate>
                        </asp:TemplateField>         
                         
                           <asp:TemplateField HeaderText="Sf Code" Visible="false">
                                <ItemTemplate>
                                   
                                    <asp:Label ID="lblsf_code" runat="server" Text='<%#Eval("Sf_Code")%>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Employee Code"  HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                   
                                    <asp:Label ID="lblSfempid" runat="server" Text='<%#Eval("sf_emp_id")%>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="FieldForce Name" HeaderStyle-Width="210px" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                   
                                    <asp:Label ID="lblSfName" runat="server" Text='<%#Eval("Sf_Name")%>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="HQ" HeaderStyle-Width="120px" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:Label ID="lblHQ" runat="server" Text='<%# Eval("Sf_HQ") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                               <asp:TemplateField HeaderText="Designation" HeaderStyle-Width="80px" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:Label ID="lblDesi" runat="server" Text='<%# Eval("sf_Designation_Short_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                              <asp:TemplateField HeaderText="State" HeaderStyle-Width="200px" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:Label ID="lblstate" runat="server" Text='<%# Eval("StateName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                             <asp:TemplateField HeaderText="Last DCR Date" HeaderStyle-Width="100px" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:Label ID="lbllast_dcr" runat="server" Text='<%# Eval("last_dcr_date") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                              <asp:TemplateField HeaderText="Delayed / Missing Dates" HeaderStyle-Width="180px" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:Label ID="lblDate" runat="server" Text='<%# Eval("Delayed_Date") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Mode" HeaderStyle-Width="180px" Visible="false" HeaderStyle-ForeColor="White">
                                <ItemTemplate>
                                    <asp:Label ID="lblMode" runat="server" Text='<%# Eval("Mode") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                             <asp:TemplateField HeaderText="Delayed / Missing Dates" ItemStyle-HorizontalAlign="Left" Visible="false">
                                <ControlStyle Width="60%"></ControlStyle>
                                <ItemTemplate>
                                    <asp:Label ID="lblDelayed_Date" runat="server"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField> 
                        </Columns>
                           <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle"  />
                    </asp:GridView>
                </td> 
            </tr> 
        </tbody>
    </table>
    <br />
             <center>
    <table>
        <tr>
            <td>
               <asp:Button ID="btnSubmit" runat="server" Width="70px" Height="25px" Text="Release" OnClientClick="return validateCheckBoxes()" CssClass="BUTTON" Visible="false"
                     
                    onclick="btnSubmit_Click"/>

                    <asp:Button ID="btnSubmit_Back" runat="server" Width="90px" Height="25px" Text="Release Back" OnClientClick="return validateCheckBoxes()" CssClass="BUTTON" Visible="false"
                     
                    onclick="btnSubmit_Back_Click"/>
            </td>
        </tr>
    </table>
    </center>
      
             
                
                    
                      
                   
                          
                          
                         

            <%-- <asp:LinkButton  ID="btnSearch" OnClick="btnSearch_Click" runat="server" Text="Go" Width="30px" Height="25px"  Visible="false">
                            </asp:LinkButton>--%>
            <%--   <asp:LinkButton ID="btnSearch" OnClick="btnSearch_Click" runat="server" Text="Go"></asp:LinkButton>--%>
            <div class="loading" align="center">
                Loading. Please wait.<br />
                <br />
                <img src="../../Images/loader.gif" alt="" />
            </div>

        <script src="https://cdnjs.cloudflare.com/ajax/libs/select2/4.0.3/js/select2.full.min.js" type="text/javascript"></script>

        <script type="text/javascript" src="../../assets/js/datepicker/jquery-1.8.3.min.js"></script>
        <script type="text/javascript" src="../../assets/js/datepicker/bootstrap.min.js"></script>
        <link href="../../assets/css/datepicker/jquery-1.8.3.min.js" rel="stylesheet" />
        <link href="../../assets/css/datepicker/bootstrap-datepicker.css" rel="stylesheet" />
        <script type="text/javascript" src="../../assets/js/datepicker/bootstrap-datepicker.js"></script>
        <script type="text/javascript">
            $(function () {
                $('[id*=txtMonthYear]').datepicker({
                    changeMonth: true,
                    changeYear: true,
                    format: "M-yyyy",
                    viewMode: "months",
                    minViewMode: "months",
                    language: "tr"
                });
            });
        </script>
    </form>
</body>
</html>
