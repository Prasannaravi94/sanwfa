<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Statusview_Prd_Camp.aspx.cs" Inherits="MIS_Reports_Statusview_Prd_Camp" %>


<%@ Register Src="~/UserControl/pnlMenu.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Status View</title>
<link type="text/css" rel="Stylesheet" href="../../css/rptMissCall.css" />
    <link type="text/css" rel="stylesheet" href="../../css/Grid.css" />
       <link type="text/css" rel="stylesheet" href="../../css/style.css" />
        <style>
  
        .NoRecord
        {
            font-size:10pt;
            font-weight:bold;
            color:Black;
            background-color:White;          
                       
        }
       .button-container {
    position: relative;
    height: 100%;
}

.button-container .btnExcel {
    position: absolute;
    bottom: 5px;
    right: 5px;
}


        
    </style>

    <script type="text/javascript">
        var popUpObj;
            function showModalPopUp(sfcode, sf_name, sf_short, sf_hq) {
           popUpObj = window.open("Doctor_Prod_Map_Details.aspx?sfcode=" + sfcode + "&sf_name=" + sf_name + "&sf_short=" + sf_short + "&sf_hq=" + sf_hq,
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
        }

        var popUpObj5;
        function showModalPopUp5(sfcode, sf_name, sf_short, sf_hq) {
            popUpObj5 = window.open("Listeddr_Chemists_Map.aspx?sfcode=" + sfcode + "&sf_name=" + sf_name + "&sf_short=" + sf_short + "&sf_hq=" + sf_hq,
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
            popUpObj5.focus();
            //LoadModalDiv();
        }

 var popUpObj1;
        function showModalPopUp1(sfcode, sf_name) {
            //popUpObj1 = window.open("VisitDetailsReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
            popUpObj1 = window.open("Core_drs_details.aspx?sfcode=" + sfcode + "&sf_name=" + sf_name,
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
            popUpObj1.focus();
            //LoadModalDiv();
        }
   
  var popUpObj2;
        function showModalPopUp3(sfcode, sf_name, sf_short, sf_hq) {
            //popUpObj = window.open("VisitDetailsReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
            popUpObj2 = window.open("geo_drs_details.aspx?sfcode=" + sfcode + "&sf_name=" + sf_name + "&sf_short=" + sf_short + "&sf_hq=" + sf_hq,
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
            popUpObj2.focus();
            //LoadModalDiv();
        }

        var popUpObj3;
        function showModalPopUp2(sfcode, sf_name) {
            popUpObj3 = window.open("rptHospital_Listeddr_Map.aspx?sfcode=" + sfcode + "&sf_name=" + sf_name,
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
            popUpObj3.focus();
            //LoadModalDiv();
        }

        var popUpObjchm;
        function showModalPopUpchm(sfcode, sf_name, sf_short, sf_hq) {
            //popUpObj = window.open("VisitDetailsReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
            popUpObjchm = window.open("geo_chm_details.aspx?sfcode=" + sfcode + "&sf_name=" + sf_name + "&sf_short=" + sf_short + "&sf_hq=" + sf_hq,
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
            popUpObjchm.focus();
            //LoadModalDiv();
        }


        var popUpObjstk;
        function showModalPopUpstk(sfcode, sf_name, sf_short, sf_hq) {
            //popUpObj = window.open("VisitDetailsReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
            popUpObjstk = window.open("geo_stk_details.aspx?sfcode=" + sfcode + "&sf_name=" + sf_name + "&sf_short=" + sf_short + "&sf_hq=" + sf_hq,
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
            popUpObjstk.focus();
            //LoadModalDiv();
        }

        var popUpObjhos;
        function showModalPopUpHos(sfcode, sf_name, sf_short, sf_hq) {
            popUpObjhos = window.open("Geo_Hos_Details.aspx?sfcode=" + sfcode + "&sf_name=" + sf_name + "&sf_short=" + sf_short + "&sf_hq=" + sf_hq,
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
            popUpObjhos.focus();

        }

        var popUpObjunlist;
        function showModalPopUpUnlisted(sfcode, sf_name, sf_short, sf_hq) {
            popUpObjhos = window.open("Geo_Unlisted_Details.aspx?sfcode=" + sfcode + "&sf_name=" + sf_name + "&sf_short=" + sf_short + "&sf_hq=" + sf_hq,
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
            popUpObjunlist.focus();

        }


        var popUpObjGeoTag;
        function showModalPopUpGeoTag(sfcode, sf_name, sf_short, sf_hq, div, mode) {
            popUpObjGeoTag = window.open("Geo_ShowMap.aspx?sfcode=" + sfcode + "&sf_name=" + sf_name + "&sf_short=" + sf_short + "&sf_hq=" + sf_hq + "&Div_Code=" + div + "&Mode=" + mode,
    "ModalPopUp",
    "toolbar=no," +
    "scrollbars=yes," +
    "location=no," +
    "statusbar=no," +
    "menubar=no," +
    "addressbar=no," +
    "resizable=yes," +
    "width=" + screen.availWidth + "," +
    "height=" + screen.availHeight + "," +
    "left = 0," +
    "top=0"
    );
            popUpObjGeoTag.focus();
            //LoadModalDiv();
        }
        var popUpObjVC;
        function showModalPopUp_VC(sfcode, sf_name, sf_short, sf_hq, Div_code, flg) {
            popUpObjVC = window.open("Statusview_VisitCard_view.aspx?sfcode=" + sfcode + "&sf_name=" + sf_name + "&sf_short=" + sf_short + "&Div_code=" + Div_code + "&sf_hq=" + sf_hq + "&flg=" + flg,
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
            $('#btnGo').click(function () {

                var mode = $('#<%=ddlmode.ClientID%> :selected').text();
                if (mode == "---Select---") { alert("Select Mode."); $('#ddlmode').focus(); return false; }

                var SName = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (SName == "---Select Clear---") { alert("Select Field Force Name."); $('#ddlFieldForce').focus(); return false; }

             


            });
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
        $(function () {
            $('#btnExcel').click(function () {
                var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                location.href = url
                return false
            })
        })
    </script>
    <script type="text/javascript">
        function PrintPanel() {
            var panel = document.getElementById("<%=pnlContents.ClientID %>");
            var printWindow = window.open('', '', 'height=400,width=800');
            printWindow.document.write('<html><head>');
            printWindow.document.write('</head><body >');
            printWindow.document.write(panel.innerHTML);
            printWindow.document.write('</body></html>');
            printWindow.document.close();
            setTimeout(function () {
                printWindow.print();
            }, 500);
            return false;
        }
    </script>

   
</head>
<body>
    <form id="form1" runat="server">
    <div>
       <div id="Divid" runat="server">
        </div>
       <br />
         <center >
           <table >

              <tr>
                   <td align="left" class="lblSpace">
                        <asp:Label ID="lblDivision" runat="server" Text="Division Name " SkinID="lblMand"></asp:Label>
                    </td>
                  <td align="left">
                        <asp:DropDownList ID="ddlDivision" runat="server" SkinID="ddlRequired" OnSelectedIndexChanged="ddlDivision_SelectedIndexChanged"
                            AutoPostBack="true" 
                            >
                        </asp:DropDownList>
                    </td>
                </tr>

             <tr>
                <td align="left" class="stylespc" width="120px">
                    <asp:Label ID="lblmode" runat="server" SkinID="lblMand" Text="Select the Mode"></asp:Label>
                </td>

                <td align="left">
                     <asp:DropDownList ID="ddlmode" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlRequired_SelectedIndexChanged"

                            SkinID="ddlRequired" >
                            <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
                            <asp:ListItem Value="8" Text="Doctor Business Valuewise - Status"></asp:ListItem>
                            <asp:ListItem Value="5" Text="Geo - Tagged drs - Status"></asp:ListItem>
                            <asp:ListItem Value="7" Text="Hospital - Listed Doctor Map"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Listed Doctor - Product Map"></asp:ListItem>
                            <asp:ListItem Value="6" Text="Listed Doctor - Chemist Map"></asp:ListItem>
                            <asp:ListItem Value="2" Text="Listed Doctor - Campaign Map"></asp:ListItem>
                            <asp:ListItem Value="3" Text="Manager - Core Drs Map"></asp:ListItem>
                            <asp:ListItem Value="9" Text="RCPA Entry - Status"></asp:ListItem>
                            <asp:ListItem Value="4" Text="SFC - Updation"></asp:ListItem>
                           <asp:ListItem Value="11" Text="Visiting Card/Registration Number - Status"></asp:ListItem>
                     </asp:DropDownList>
                </td>            
             </tr>
           <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblFilter" runat="server" Text="Filed Force Name" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                    <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px"  CssClass="TEXTAREA" Visible="false"
                  ToolTip="Enter Text Here"></asp:TextBox>

                  <asp:LinkButton ID="linkcheck" runat="server" 
                            onclick="linkcheck_Click">
                          <img src="../Images/Selective_Mgr.png" />
                            </asp:LinkButton>

                        <asp:DropDownList ID="ddlFieldForce" runat="server" Width="300px" Visible="false"  SkinID="ddlRequired">
                            <asp:ListItem Selected="True">---Select---</asp:ListItem>
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </td>

                    <td>                   
                      <div id="testImg">
                        <img id="Img1" alt="" src="~/Images/loading/loading19.gif" style="height:20px;" runat="server" /><span
                            style="font-family: Verdana; color: Red; font-weight: bold; ">Loading Please Wait...</span>
                     </div>
                    </td>
                </tr>

           </table>
           <br />
            <asp:Button ID="btnGo" runat="server" Width="70px" CssClass="btnnew" Height="25px" Text="View" OnClick="btnGo_Click" />
             <asp:LinkButton ID="linkDetail" Text="All" runat="server" ForeColor="#6B8E23" Visible="false" CssClass="blink_me"
                                            Font-Bold="true" Font-Names="Verdana" OnClick="linkDetail_Click"></asp:LinkButton>
          <%--  <asp:Button ID="btnGo" runat="server" Width="40px" Height="25px" Text="View" CssClass="BUTTON"
                OnClick="btnGo_Click" />--%>


         <td valign="bottom" align="right">
    <asp:Button ID="btnExcel" runat="server" Text="Excel" CssClass="btnExcel"
        Font-Names="Verdana" Font-Size="10px" BorderColor="Black" BorderStyle="Solid"
        BorderWidth="1" Height="25px" Width="60px" Visible="false" />
</td>




         </center>
         <br />
         <br />
         <center>
    <asp:Panel ID="pnlContents" runat="server">
        <asp:Table ID="tbl" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both" Width="75%" />
        <asp:Label ID="lblNoRecord" runat="server" Width="60%" ForeColor="Black" BackColor="AliceBlue" Visible="false" Height="20px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True">
            No Records Found
        </asp:Label>
        <asp:GridView ID="GrdFixation_Geo" runat="server" Width="90%" HorizontalAlign="Center" AutoGenerateColumns="true" EmptyDataText="No Records Found" GridLines="Both"
            OnRowDataBound="GrdFixation_Geo_RowDataBound" CssClass="mGrid" ShowFooter="false" AlternatingRowStyle-CssClass="alt" ShowHeader="False" OnRowCreated="GrdFixation_Geo_RowCreated">
            <FooterStyle HorizontalAlign="Center" />
            <HeaderStyle Font-Bold="False" />
            <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
        </asp:GridView>
    </asp:Panel>
</center>
          </asp:Panel>

        <br />
            <div class="loading" align="center">
                Loading. Please wait.<br />
                <br />
                <img src="../../Images/loader.gif" alt="" />
            </div>
       
    </div>
    </form>
</body>
</html>
