<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TP_View_Report.aspx.cs" Inherits="MasterFiles_Temp_TP_View_Report" %>

<%@ Register Src ="~/UserControl/MenuUserControl.ascx" TagName ="Menu" TagPrefix="ucl" %>
<%@ Register Src ="~/UserControl/MGR_Menu.ascx" TagName ="Menu1" TagPrefix="ucl" %>
<%@ Register Src ="~/UserControl/MR_Menu.ascx" TagName ="Menu2" TagPrefix="ucl" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>TP View Report</title>
     <style type="text/css">
        #tblTpRpt
        {
          
        }  
        
   </style>
    
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />

     <script type="text/javascript">
         var popUpObj;
         function showModalPopUp(sfcode, fmon, fyr, level, sf_name) {
             //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
             popUpObj = window.open("rpt_TP_View.aspx?sf_code=" + sfcode + "&cur_month=" + fmon + "&cur_year=" + fyr + "&level=-1" + "&sf_name=" + sf_name,
    "_blank",
    "toolbar=no," +
    "scrollbars=yes," +
    "location=no," +
    "statusbar=no," +
    "menubar=no," +
    "addressbar=no," +
    "resizable=yes," +
    "width=800," +
    "height=600," +
    "left = 0," +
    "top=0"
    );
             popUpObj.focus();
             // LoadModalDiv();
         }
</script>
  <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>

<script type="text/javascript">
    $(function () {
        var $txt = $('input[id$=txtNew]');
        var $ddl = $('select[id$=ddlFieldForce]');
        var $items = $('select[id$=ddlFieldForce] option');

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

    <script type="text/javascript">
        $(function () {
            var $txt = $('input[id$=txtBase]');
            var $ddl = $('select[id$=ddlMR]');
            var $items = $('select[id$=ddlMR] option');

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

    <script type="text/javascript" language="javascript">

        function MyFunc(hypLevel, ddlFF, ddlMon, ddlYr) {
            var hypLevel = document.getElementById(hypLevel);
            var ddlFF = document.getElementById(ddlFF);
            var ddlMon = document.getElementById(ddlMon);
            var ddlYr = document.getElementById(ddlYr);
            //hypLevel.href =

        }    
    </script>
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
            $('#btnSubmit').click(function () {

                var ddlMRName = $('#<%=ddlMR.ClientID%> :selected').text();
                var Name;
                var FieldForce = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (FieldForce == "---Select Clear---") { alert("Select FieldForce Name."); $('#ddlFieldForce').focus(); return false; }
                var TMonth = $('#<%=ddlMonth.ClientID%> :selected').text();
                if (TMonth == "---Select---") { alert("Select Month."); $('#ddlMonth').focus(); return false; }
                if (FieldForce == "admin" && ddlMRName == "---Select---") { alert("Select FieldForce Name."); $('#ddlFieldForce').focus(); return false; }
                if (ddlMRName != '') {

                    var ddlMR = document.getElementById('<%=ddlMR.ClientID%>').value;
                    ddlMRName = $('#<%=ddlMR.ClientID%> :selected').text();
                    Name = ddlMRName;
                }
               

                var ddlFieldForceValue = document.getElementById('<%=ddlFieldForce.ClientID%>').value;

                var ddlMonth = document.getElementById('<%=ddlMonth.ClientID%>').value;

                var ddlYear = document.getElementById('<%=ddlYear.ClientID%>').value;


                if (ddlMR != -1 && ddlMR != 0 && ddlMRName != '') {
                    
                    showModalPopUp(ddlMR, ddlMonth, ddlYear, -1, ddlMRName);
                }
                else {
                    
                    showModalPopUp(ddlFieldForceValue, ddlMonth, ddlYear, -1, FieldForce);
                }

            });
        }); 
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <div id="Divid" runat="server"></div>
         <asp:Label ID="Lblmain" runat="server" SkinID="lblMand" Text="Tour Plan" Visible="false"></asp:Label>
        <center>
        <br />
       <table id="tblTpRpt" cellpadding="3" cellspacing="3">
          <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblDivision" Visible="false" runat="server" SkinID="lblMand" Text="Division "></asp:Label>
                    </td>
                    <td align="left">
                        <asp:DropDownList ID="ddlDivision" runat="server" SkinID="ddlRequired"
                            OnSelectedIndexChanged="ddlDivision_SelectedIndexChanged" Width="350" AutoPostBack="true">
                        </asp:DropDownList>
                    </td>
                </tr>
           <tr>
               <td align="left" class="stylespc" width="120px">
                   <asp:Label ID="lblFilterby" runat="server" SkinID="lblMand" Text="Filter by"></asp:Label>
               </td>
               <td align="left">
                   <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA"
                           ToolTip="Enter Text Here" AutoPostBack="true" OnTextChanged="txtNew_TextChanged"></asp:TextBox>
                   <asp:DropDownList ID="ddlFieldForce" Width="240px" AutoPostBack="true" SkinID="ddlRequired" OnSelectedIndexChanged="ddlFieldForce_SelectedIndexChanged" runat="server">
                   </asp:DropDownList>
                  <%-- <asp:DropDownList ID="ddlFilterbyColor" runat="server" Visible="false" SkinID="ddlRequired"></asp:DropDownList>--%>
               </td>
           </tr>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblFF" runat="server" SkinID="lblMand" Text="FieldForce Name"></asp:Label>
                </td>
                <td align="left">
                    <asp:DropDownList ID="ddlFFType" runat="server" AutoPostBack="true" Visible="false"
                        onselectedindexchanged="ddlFFType_SelectedIndexChanged" SkinID="ddlRequired">
                        <asp:ListItem Value="0" Text="---Select---" Selected="True"></asp:ListItem>
                        <asp:ListItem Value="1" Text="Alphabetical" ></asp:ListItem>
                    </asp:DropDownList>
                     <asp:DropDownList ID="ddlAlpha" runat="server" AutoPostBack="true" Visible="false"
                         SkinID="ddlRequired">                         
                    </asp:DropDownList>
                    <asp:TextBox ID="txtBase" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA"
                           ToolTip="Enter Text Here"></asp:TextBox>
                    <asp:DropDownList ID="ddlMR" runat="server" Width="250px" AutoPostBack="false" SkinID="ddlRequired">
                    </asp:DropDownList>
                    <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired"></asp:DropDownList>
                </td>
            </tr>

            <%--<tr>
               <td>
                   <asp:Label ID="lblDivision" runat="server" Text="Division"></asp:Label>
               </td>
               <td align="left">
                   <asp:DropDownList ID="ddlDivision" Width="110px" SkinID="ddlRequired" runat="server">
                   </asp:DropDownList>
               </td>
           </tr>--%>

           
            <tr >
                <td align="left" class="stylespc">
                    <asp:Label ID="lblMonth" runat="server" SkinID="lblMand" Text="Month"></asp:Label>
                </td>
                <td align="left">
                    <asp:DropDownList ID="ddlMonth" runat="server" Width="80px" SkinID="ddlRequired">
                        <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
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
                </td>
            </tr>
            <tr >
                <td align="left" class="stylespc">
                    <asp:Label ID="lblYear" runat="server" SkinID="lblMand" Text="Year"></asp:Label>
                </td>
               
                <td align="left">
                    <asp:DropDownList ID="ddlYear" runat="server" Width="80px" SkinID="ddlRequired">
                     <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>                
                    </asp:DropDownList>
                </td>               
            </tr>
            <tr >
                <td align="left" class="stylespc">
                    <asp:CheckBox id="chkConsolidate" runat="server" Visible="false" Text="Consolidate" Font-Size="11px"  Font-Names="Verdana" AutoPostBack="true"
                        oncheckedchanged="chkConsolidate_CheckedChanged" />
                </td>
                <td id="hypConsolidate" runat="server" align="left">

              <%--  <asp:HyperLink ID="hypLevel1" runat="server" Text="Level1" NavigateUrl="javascript:MyFunc();" ></asp:HyperLink>
                    <asp:HyperLink ID="hypLevel2" runat="server" Text="Level2" NavigateUrl="#"></asp:HyperLink>
                    <asp:HyperLink ID="hypLevel3" runat="server" Text="Level3" NavigateUrl="#"></asp:HyperLink>
                    <asp:HyperLink ID="hypLevel4" runat="server" Text="Level4" NavigateUrl="#"></asp:HyperLink>--%>
                                
                    <asp:RadioButtonList ID="rdoHypLevel" runat="server"  RepeatDirection="Horizontal" Visible="false">
                        <asp:ListItem Text="Level1" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Level2" Value="2"></asp:ListItem>
                        <asp:ListItem Text="Level3" Value="3"></asp:ListItem>
                        <asp:ListItem Text="Level4" Value="4"></asp:ListItem>
                    </asp:RadioButtonList>    
                </td>
            </tr>
        </table>
          <asp:Button ID="btnSubmit" runat="server" Width="70px" Height="25px" Text="View" CssClass="BUTTON" OnClick="btnSubmit_Click1"
                         />
        <asp:Table ID="tbl" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both" Width="80%">
        </asp:Table>
        </center>          
      <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../../Images/loader.gif" alt="" />
        </div>
    </div>
    </form>
</body>
</html>
