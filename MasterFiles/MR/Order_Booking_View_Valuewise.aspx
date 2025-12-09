<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Order_Booking_View_Valuewise.aspx.cs" Inherits="MasterFiles_MR_Order_Booking_View_Valuewise" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Order Booking Valuewise </title>
       <link href="https://fonts.googleapis.com/css?family=Roboto:300,400,500,700,900&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="../../assets/css/font-awesome.min.css" />
    <link rel="stylesheet" href="../../assets/css/bootstrap.min.css" />
    <link rel="stylesheet" href="../../assets/css/style.css" />

     <style type="text/css">
        #tblTpRpt
        {
          
        }  
        
   </style>

    <style>
    .custom-margin-bottom {
        margin-bottom: 10px;
    }
</style>
    
    <script type="text/javascript">
        var popUpObj;
        function showModalPopUp(sfcode, fmon, fyr, sf_name, mode,Value ) {
            //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
            popUpObj = window.open("rptOrder_Booking_View_valuewise.aspx?sfcode=" + sfcode + "&FMonth=" + fmon + "&FYear=" + fyr + "&sf_name=" + sf_name + "&mode=" + mode
              + "&Value=" + Value ,

   "ModalPopUp"//,
   //"toolbar=no," +
   //"scrollbars=yes," +
   //"location=no," +
   //"statusbar=no," +
   //"menubar=no," +
   //"addressbar=no," +
   //"resizable=yes," +
   //"width=800," +
   //"height=600," +
   //"left = 0," +
   //"top=0"
   );
            popUpObj.focus();
            // LoadModalDiv();
            return false;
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
            $('#btnGo').click(function () {
                var SName = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (SName == "---Select Clear---") { alert("Select Field Force Name."); $('#ddlFieldForce').focus(); return false; }

              var Value = $('#<%=Drpmode.ClientID%> :selected').text();
                if (Value == "--Select--") { alert("Select Mode."); $('#Drpmode').focus(); return false; }


                var mode1 = $('#<%=ddlstockist.ClientID%> :selected').text();
                if (mode1 == "--Select--") { alert("Select Type."); $('#ddlstockist').focus(); return false; }


              


                //var mode1 = $('#<%=Drpmode.ClientID%> :selected').text();

              <%--  var stockist_name = $('#<%=ddlstockist.ClientID%> :selected').text();
                if (stockist_name == "---Select---") { alert("Select Stockist Name."); $('#ddlstockist').focus(); return false; }--%>
                 

                var FMonth = $('#<%=ddlMonth.ClientID%> :selected').text();
                if (FMonth == "---Select---") { alert("Select Month."); $('#ddlMonth').focus(); return false; }
                var FYear = $('#<%=ddlYear.ClientID%> :selected').text();
                if (FYear == "---Select---") { alert("Select Year."); $('#ddlYear').focus(); return false; }

                var sfcode = document.getElementById('<%=ddlFieldForce.ClientID%>').value;
                var Year1 = document.getElementById('<%=ddlYear.ClientID%>').value;
                var Month1 = document.getElementById('<%=ddlMonth.ClientID%>').value;
                var sf_name = document.getElementById('<%=ddlFieldForce.ClientID%>').text;
                
               var Value = document.getElementById('<%=Drpmode.ClientID%>').value; 




                showModalPopUp(sfcode, Month1, Year1, SName,mode1,Value);


            });
        });
    </script>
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
    <style type="text/css">
        .box {
            border-radius: 8px;
            marquee-direction: backwards;
            box-shadow: 6px 6px 5px #888888;
        }

        .bodycolor {
            background: none !important;
            background-color: #fafdff !important;
        }
    </style>
    <link href="../../assets/css/select2.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/css/bootstrap-select.min.css" />
    <script type="text/javascript">
        $(document).ready(function () {
            $("[id*=ddlFieldForce]").select2();
            $("[id*=ddlstockist]").select2();
            

        });
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <div id="Divid" runat="server"></div>
        <center>
        <br />
           
       <table id="tblTpRpt" cellpadding="3" cellspacing="3" >
          
              
            <tr >
                <td align="left" class="stylespc" style="padding-bottom: 10px;">
                    <asp:Label ID="lblFF" runat="server" SkinID="lblMand" Text="FieldForce Name"></asp:Label>
                </td>
                <td align="left" style="padding-bottom: 20px;">
                    <asp:DropDownList ID="ddlFieldForce" runat="server" AutoPostBack="true" Height="25px"
                        onselectedindexchanged="ddlFieldForce_SelectedIndexChanged" SkinID="lblMand">
                        
                    </asp:DropDownList>
                     <asp:DropDownList ID="ddlSF" runat="server" SkinID="ddlRequired" Visible="false" CssClass="ddl">
                            </asp:DropDownList>

                </td>
            </tr>

            <tr >
                <td align="left" class="stylespc" style="padding-bottom: 10px;">
           <asp:Label ID="Value" runat="server" Text="Mode" CssClass="label"></asp:Label>
                    </td>
                <td align="left" class="stylespc" style="padding-bottom: 20px;"> 
                            <asp:DropDownList ID="Drpmode" runat="server" Height="25px" width="208px" SkinID="lblMand" OnSelectedIndexChanged="Drpmode_SelectedIndexChanged" AutoPostBack="true">
                              
                                 <asp:ListItem Value="0" Selected="True" Text="--Select--"></asp:ListItem>
                                 <asp:ListItem Value="1"  Text="Primary"></asp:ListItem>
                                    <asp:ListItem Value="2" Text="Secondary"></asp:ListItem>
                                
                            </asp:DropDownList>
                      </td>

                 </tr>


            <tr>
               
                <td align="left">
            <asp:Label ID="lblstockist" runat="server" Text="Type" CssClass="label"></asp:Label>
                      </td>
                    <td align="left" style="padding-bottom: 20px;">
                            <asp:DropDownList ID="ddlstockist" runat="server" Height="25px" SkinID="lblMand" Width="203px">
                                <asp:ListItem Value="0" Selected="True" Text="--Select--"></asp:ListItem>
                                
                            </asp:DropDownList>
                    </td>
              
            </tr>
           
            <tr >
                <td align="left" >
                    <asp:Label ID="lblMonth" runat="server" SkinID="lblMand" Text="Month"></asp:Label>
                </td>
                <td align="left" style="padding-bottom: 20px;">
                    <asp:DropDownList ID="ddlMonth" runat="server"  Height="25px" SkinID="lblMand" Width="207px">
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
                <td align="left" >
                    <asp:Label ID="lblYear" runat="server" SkinID="lblMand" Text="Year"></asp:Label>
                </td>
               
                <td align="left" style="padding-bottom: 20px;">
                    <asp:DropDownList ID="ddlYear" runat="server" Height="25px"  SkinID="lblMand" Width="207px">
                     <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>                
                    </asp:DropDownList>
                </td>               
            </tr>
           
        </table>
        

             <asp:Button ID="btnGo" runat="server" Width="70px" Height="25px" Text="View"  CssClass="BUTTON" />

        <%--<asp:Table ID="tbl" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both" Width="80%">
        </asp:Table>--%>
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

