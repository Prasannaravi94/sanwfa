<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Product_Priority_Wise.aspx.cs" Inherits="MIS_Reports_Product_Priority_Wise" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Product Prioritywise Analysis</title>
<link type="text/css" rel="Stylesheet" href="../css/rptMissCall.css" />
    <link type="text/css" rel="stylesheet" href="../css/Grid.css" />
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
    <script type="text/javascript">
        var popUpObj;
        function showModalPopUp(sfcode, fmon, fyr, tmon, tyr, ddlprod, prd_name, SName) {
            //popUpObj = window.open("VisitDetailsReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
            popUpObj = window.open("rptProduct_Priority_Wise.aspx?sfcode=" + sfcode + "&FMonth=" + fmon + "&FYear=" + fyr + "&TMonth=" + tmon + "&TYear=" + tyr + "&Prod=" + ddlprod + "&Prod_Name=" + prd_name + "&sf_name=" + SName,
    "ModalPopUp",
    "toolbar=no," +
    "scrollbars=yes," +
    "location=no," +
    "statusbar=no," +
    "menubar=no," +
    "addressbar=no," +
    "resizable=yes," +
    "width=900," +
    "height=600," +
    "left = 0," +
    "top=0"
    );
            popUpObj.focus();
            //LoadModalDiv();

            $(popUpObj.document.body).ready(function () {

                //  var ImgSrc = "../E-Report_DotNet/Images/loading/loading47.gif";

                //  var ImgSrc = "http://i.imgur.com/KUJoe.gif";

                var ImgSrc = "https://s9.postimg.org/95yy2iikf/triangle_square_animation_ook.gif"

                // var ImgSrc = "https://s9.postimg.org/lr9knv0of/loading_Square.gif";


                $(popUpObj.document.body).append('<div><p style="color:red; width:180px; margin:0 auto;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:600px; height: 400px;position: fixed;top: 10%;left: 15%;"  alt="" /></div>');

                // $(popUpObj.document.body).append('<div><p>Loading Please Wait ....</p></div><div class="preload"> <img src="http://i.imgur.com/KUJoe.gif" style=" width: 100px; height: 100px;position: fixed;top: 50%;left: 50%;"></div>');
            });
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
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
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
    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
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
            $('#btnGo').click(function () {
                var SName = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (SName == "---Select Clear---") { alert("Select Field Force Name."); $('#ddlFieldForce').focus(); return false; }
                var prd_name = $('#<%=ddlprod.ClientID%> :selected').text();
                if (prd_name == "---Select the Product---") { alert("Select the Product."); $('#ddlprod').focus(); return false; }
                var FMonth = $('#<%=ddlFMonth.ClientID%> :selected').text();
                if (FMonth == "---Select---") { alert("Select From Month."); $('#ddlFMonth').focus(); return false; }
                var FYear = $('#<%=ddlFYear.ClientID%> :selected').text();
                if (FYear == "---Select---") { alert("Select From Year."); $('#ddlFYear').focus(); return false; }
                var TMonth = $('#<%=ddlTMonth.ClientID%> :selected').text();
                if (TMonth == "---Select---") { alert("Select To Month."); $('#ddlTMonth').focus(); return false; }
                var TYear = $('#<%=ddlTYear.ClientID%> :selected').text();
                if (TYear == "---Select---") { alert("Select To Year."); $('#ddlTYear').focus(); return false; }

                //                var TYear = $('#<%=ddlMR.ClientID%> :selected').text();
                //                if (TYear == "---Select---") { alert("Select Baselevel."); $('#ddlMR').focus(); return false; }

                // var SName = $('#<%=ddlMR.ClientID%> :selected').text();
                //if (SName == "---Select---") { alert("Select Base Level."); $('#ddlMR').focus(); return false; }
                var ddlprod = document.getElementById('<%=ddlprod.ClientID%>').value;

                if (ddlprod != -1) {

                    var sfcode = document.getElementById('<%=ddlFieldForce.ClientID%>').value;
                    var Year1 = document.getElementById('<%=ddlFYear.ClientID%>').value;
                    var Month1 = document.getElementById('<%=ddlFMonth.ClientID%>').value;
                    var Year2 = document.getElementById('<%=ddlTYear.ClientID%>').value;
                    var Month2 = document.getElementById('<%=ddlTMonth.ClientID%>').value;

                    //                    if (Month1 > Month2 && Year1 == Year2) {
                    //                        alert("To Month must be greater than From Month"); return false;
                    //                    }
                    //                    else if (Year1 > Year2) {
                    //                        alert("To Year must be greater than From Year"); return false;
                    //                    }
                    //                    else {
                    //                        if (Year1 <= Year2) {
                    showModalPopUp(sfcode, Month1, Year1, Month2, Year2, ddlprod, prd_name, SName);

                    //                        }
                    //                    }
                }
                else {
                    var ddlMR = document.getElementById('<%=ddlMR.ClientID%>').value;


                    if (ddlMR != 0) {

                        var ddlMR_name = $('#<%=ddlMR.ClientID%> :selected').text();

                        var sfcode = document.getElementById('<%=ddlFieldForce.ClientID%>').value;
                        var Year1 = document.getElementById('<%=ddlFYear.ClientID%>').value;
                        var Month1 = document.getElementById('<%=ddlFMonth.ClientID%>').value;
                        var Year2 = document.getElementById('<%=ddlTYear.ClientID%>').value;
                        var Month2 = document.getElementById('<%=ddlTMonth.ClientID%>').value;

                        //                        if (Month1 > Month2 && Year1 == Year2) {
                        //                            alert("To Month must be greater than From Month"); return false;
                        //                        }
                        //                        else if (Year1 > Year2) {
                        //                            alert("To Year must be greater than From Year"); return false;
                        //                        }
                        //                        else {
                        //                            if (Year1 <= Year2) {
                        showModalPopUp(ddlMR, Month1, Year1, Month2, Year2, ddlprod, prd_name, ddlMR_name);

                        //                            }
                        //                        }
                    }
                    else {
                        var sfcode = document.getElementById('<%=ddlFieldForce.ClientID%>').value;
                        var Year1 = document.getElementById('<%=ddlFYear.ClientID%>').value;
                        var Month1 = document.getElementById('<%=ddlFMonth.ClientID%>').value;
                        var Year2 = document.getElementById('<%=ddlTYear.ClientID%>').value;
                        var Month2 = document.getElementById('<%=ddlTMonth.ClientID%>').value;

                        //                        if (Month1 > Month2 && Year1 == Year2) {
                        //                            alert("To Month must be greater than From Month"); return false;
                        //                        }
                        //                        else if (Year1 > Year2) {
                        //                            alert("To Year must be greater than From Year"); return false;
                        //                        }
                        //                        else {
                        //                            if (Year1 <= Year2) {
                        showModalPopUp(sfcode, Month1, Year1, Month2, Year2, ddlprod, prd_name, SName);

                        //                            }
                        //                        }

                    }

                }


            });
        }); 
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
      <div id="Divid" runat="server">
        </div>
  
        <center >
           <br />
             <table >
               <tr>
                   <td align="left" class="stylespc" width="120px">
                        <asp:Label ID="lblFF" runat="server" SkinID="lblMand" Text="Fieldforce Name"></asp:Label>
                    </td>
                    <td align="left">
                        <%--<asp:DropDownList ID="ddlFFType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlFFType_SelectedIndexChanged"
                            SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="Alphabetical"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Team" Selected="True"></asp:ListItem>
                        </asp:DropDownList>--%>
                       <%-- <asp:DropDownList ID="ddlAlpha" runat="server" AutoPostBack="true" Visible="false"
                            OnSelectedIndexChanged="ddlAlpha_SelectedIndexChanged" SkinID="ddlRequired">
                        </asp:DropDownList>--%>
                        <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA" Visible="false"
            ToolTip="Enter Text Here"></asp:TextBox>
            <asp:LinkButton ID="linkcheck" runat="server" 
                            onclick="linkcheck_Click">
                          <img src="../Images/Selective_Mgr.png" />
                            </asp:LinkButton>
                        <asp:DropDownList ID="ddlFieldForce" runat="server" Width="300px" SkinID="ddlRequired" Visible="false" >
                            
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlSF" runat="server" SkinID="ddlRequired" Visible="false">
                        </asp:DropDownList>
                    </td>
                    <td>
                    
                          <div id="testImg" runat="server">
                                            <img id="Img1" alt="" src="~/Images/loading/loading19.gif" style="height:20px;" runat="server" /><span
                                                style="font-family: Verdana; color: Red; font-weight: bold; ">Loading Please Wait...</span>
                           </div>
                    </td>
               </tr>
               <tr>
                   <td align="left" class="stylespc" width="120px">
                        <asp:Label ID="lblprod" runat="server" SkinID="lblMand" Text="Product Name"></asp:Label>
                    </td>
                    <td align="left">
                     <asp:DropDownList ID="ddlprod" runat="server" AutoPostBack="true" SkinID="ddlRequired" 
                         onselectedindexchanged="ddlprod_SelectedIndexChanged"  >
                      <%--<asp:ListItem Value="0" Text ="All Product"></asp:ListItem>--%>
                     </asp:DropDownList>
                    </td>
               </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblMR" runat="server" Text="Base Level" SkinID="lblMand" Visible="false"></asp:Label>
                    </td>
                    <td align="left">
                        <asp:DropDownList ID="ddlMR" runat="server" SkinID="ddlRequired" Visible="false">
                        </asp:DropDownList>
                    </td>
                </tr>
               <tr>
                     <td align="left" class="stylespc">
                        <asp:Label ID="lblFMonth" runat="server" SkinID="lblMand" Text="From Month"></asp:Label>
                    </td>
                    <td align="left">
                        <asp:DropDownList ID="ddlFMonth" runat="server" SkinID="ddlRequired">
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
                        <asp:Label ID="lblFYear" runat="server" SkinID="lblMand" Text="From Year" Width="60"></asp:Label>
                       
                        <asp:DropDownList ID="ddlFYear" runat="server"  SkinID="ddlRequired"
                            Width="60">
                        </asp:DropDownList>
                    </td>
               </tr>
               <tr>
                   <td align="left" class="stylespc">
                        <asp:Label ID="lblTMonth" runat="server" SkinID="lblMand" Text="To Month"></asp:Label>
                    </td>
                    <td align="left">
                        <asp:DropDownList ID="ddlTMonth" runat="server" SkinID="ddlRequired">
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
                        <asp:Label ID="lblTYear" runat="server" SkinID="lblMand" Text="To Year" Width="60"></asp:Label>
                       
                        <asp:DropDownList ID="ddlTYear" runat="server" SkinID="ddlRequired"
                            Width="60">
                        </asp:DropDownList>
                    </td>
               </tr>

             </table>
             <br />
             <br />
              <asp:Button ID="btnGo" runat="server" Width="40px" Height="25px" Text="View" CssClass="BUTTON" Enabled="false"
             />
        </center>

    </div>
    </form>
</body>
</html>
