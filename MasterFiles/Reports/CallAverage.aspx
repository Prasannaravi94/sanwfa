<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CallAverage.aspx.cs" Inherits="Reports_CallAverage" %>

<%@ Register Src ="~/UserControl/MGR_Menu.ascx" TagName ="Menu1" TagPrefix="ucl" %>
<%@ Register Src ="~/UserControl/MR_Menu.ascx" TagName ="Menu2" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/pnlMenu.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Call Average</title>
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
     <script type="text/javascript">
         var popUpObj;
         function showModalPopUp(sfcode, fmon, fyr, To_Month, To_Year, sf_name, div_Code, ChkMgr, checkVacant, Mode) {
             //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
             popUpObj = window.open("rptCallAverage.aspx?sf_code=" + sfcode + "&frm_month=" + fmon + "&frm_year=" + fyr + "&To_Month=" + To_Month + "&To_Year=" + To_Year + "&sf_name=" + sf_name + "&div_Code=" + div_Code + "&ChkMgr=" + ChkMgr + "&chkVacant=" + checkVacant + "&Mode=" + Mode,
    "ModalPopUp",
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


         function showModalAppDash(sfcode, txtEffFrom, txtEffTo, sf_name, div_Code, fieldforcewise) {
             //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
             popUpObj = window.open("rptAppDashboard.aspx?sfCode=" + sfcode + "&txtEffFrom=" + txtEffFrom + "&txtEffTo=" + txtEffTo + "&sf_name=" + sf_name + "&div_Code=" + div_Code + "&fieldforcewise=" + fieldforcewise,
    "ModalPopUp",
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
             //LoadModalDiv();

             $(popUpObj.document.body).ready(function () {

                 //  var ImgSrc = "../E-Report_DotNet/Images/loading/loading47.gif";

                 //  var ImgSrc = "http://i.imgur.com/KUJoe.gif";

                 var ImgSrc = "https://s1.postimg.org/4lrs9op8hr/source.gif"

                 // var ImgSrc = "https://s9.postimg.org/lr9knv0of/loading_Square.gif";


                 $(popUpObj.document.body).append('<div><p style="color:red; width:180px; margin:0 auto;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:600px; height: 400px;position: fixed;top: 10%;left: 15%;"  alt="" /></div>');

                 // $(popUpObj.document.body).append('<div><p>Loading Please Wait ....</p></div><div class="preload"> <img src="http://i.imgur.com/KUJoe.gif" style=" width: 100px; height: 100px;position: fixed;top: 50%;left: 50%;"></div>');
             });
         }

            var popUpObjMon;
        function showModalPopUp_MonthWise(sfcode, fmon, fyr, To_Month, To_Year, sf_name, div_Code, ChkMgr, chkVacant, Mode) {
            //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
            popUpObjMon = window.open("rpt_Call_Average_View_MonthWise.aspx?sf_code=" + sfcode + "&frm_month=" + fmon + "&frm_year=" + fyr + "&To_Month=" + To_Month + "&To_Year=" + To_Year + "&sf_name=" + sf_name + "&div_Code=" + div_Code + "&ChkMgr=" + ChkMgr + "&chkVacant=" + chkVacant + "&Mode=" + Mode,
                "ModalPopUp",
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
            popUpObjMon.focus();
            // LoadModalDiv();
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
        var popUpObj;
        function showModalPopUp_Half(sfcode, fmon, fyr, To_Month, To_Year, sf_name, div_Code, ChkMgr, checkVacant, Mode) {
        
            //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
            popUpObj = window.open("rptCallAverage_Halfday.aspx?sf_code=" + sfcode + "&frm_month=" + fmon + "&frm_year=" + fyr + "&To_Month=" + To_Month + "&To_Year=" + To_Year + "&sf_name=" + sf_name + "&div_Code=" + div_Code + "&ChkMgr=" + ChkMgr + "&chkVacant=" + checkVacant + "&Mode=" + Mode,
   "ModalPopUp"
   //"toolbar=no," +
   //"scrollbars=yes," +
   //"location=no," +
   //"statusbar=no," +
   //"menubar=no," +
   //"addressbar=no," +
   //"resizable=yes," +
   //"fullscreen=yes,"+
   ////"width=800," +
   ////"height=600," +
   //"left = 0," +
   //"top=0"
   );
            popUpObj.focus();
            // LoadModalDiv();

            }
        
        
    </script>
    <script type="text/javascript">
        var popUpObj;
        function showModalPopUp1_Half(sfcode, fmon, fyr, To_Month, To_Year, sf_name, div_Code, ChkMgr, checkVacant,  Mode) {
            //alert('popup1');
                //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
            popUpObj = window.open("rptCallAverage_Halfday.aspx?sf_code=" + sfcode + "&frm_month=" + fmon + "&frm_year=" + fyr + "&To_Month=" + To_Month + "&To_Year=" + To_Year + "&sf_name=" + sf_name + "&div_Code=" + div_Code + "&ChkMgr=" + ChkMgr + "&chkVacant=" + checkVacant + "&Mode=" + Mode,
   "ModalPopUp"
   //"toolbar=no," +
   //"scrollbars=yes," +
   //"location=no," +
   //"statusbar=no," +
   //"menubar=no," +
   //"addressbar=no," +
   //"resizable=yes," +
   //"fullscreen=yes,"+
   ////"width=800," +
   ////"height=600," +
   //"left = 0," +
   //"top=0"
   );
                popUpObj.focus();
                // LoadModalDiv();

    }
        </script>

    
</head>
<body>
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

            var ddlDivisionName = $('#<%=ddlDivision.ClientID%> :selected').text();
            if (ddlDivisionName == "--Select--") { alert("Select Division."); $('#ddlDivision').focus(); return false; }
            var grp = $('#<%=ddlOption.ClientID%> :selected').text();
            if (grp == "---Select---") { alert("Select Mode."); $('#ddlOption').focus(); return false; }
            var grpFieldForce = $('#<%=ddlFieldForce.ClientID%> :selected').text();
            if (grpFieldForce == "---Select---") { alert("Select Field Force."); $('#ddlFieldForce').focus(); return false; }
            var Month = $('#<%=ddlMonth.ClientID%> :selected').text();
            if (Month == "---Select---") { alert("Select Month."); $('#ddlMonth').focus(); return false; }
            var Year = $('#<%=ddlYear.ClientID%> :selected').text();
            if (Year == "---Select---") { alert("Select Year."); $('#ddlYear').focus(); return false; }
            var FrmMonth = $('#<%=ddlFrmMonth.ClientID%> :selected').text();
            if (FrmMonth == "---Select---") { alert("Select From Month."); $('#ddlFrmMonth').focus(); return false; }
            var FrmYear = $('#<%=ddlFrmYear.ClientID%> :selected').text();
            if (FrmYear == "---Select---") { alert("Select From Year."); $('#ddlFrmYear').focus(); return false; }
            var ToMonth = $('#<%=ddlToMonth.ClientID%> :selected').text();
            if (ToMonth == "---Select---") { alert("Select To Month."); $('#ddlToMonth').focus(); return false; }
            var ToMonth = $('#<%=ddlToYear.ClientID%> :selected').text();
            if (ToMonth == "---Select---") { alert("Select To Year."); $('#ddlToYear').focus(); return false; }

            if (grp == "Periodically All Field Force") {
                var chkMgr = document.getElementById("chkMgr");
                var checkMgr = 1;
                if (chkMgr.checked) {
                    checkMgr = 0;
                }
            }
            if (grp == 'Date Wise' || grp == 'Date Wise(With out Approval)') {
                if ($('[id$=txtEffFrom]').val().length == 0)
                { alert("Select Effective From Date."); $('#txtEffFrom').focus(); return false; }
            }

            var chkVacant = document.getElementById("chkWOVacant");
            var checkVacant = 0;
            if (chkVacant.checked) {
                checkVacant = 1;
            }

            var chkHalf = document.getElementById("ChkHalfDay");
            var checkHalf = 0;
            if (chkHalf.checked) {
                checkHalf = 1;
            }

            if (grpFieldForce != '') {
                var ddlFieldForceValue = document.getElementById('<%=ddlFieldForce.ClientID%>').value;
            }

            if (Month != '') {
                var ddlMonth = document.getElementById('<%=ddlMonth.ClientID%>').value;
            }
            if (Year != '') {
                var ddlYear = document.getElementById('<%=ddlYear.ClientID%>').value;
            }
            if (FrmMonth != '') {
                var ddlFrmMonth = document.getElementById('<%=ddlFrmMonth.ClientID%>').value;
            }
            if (FrmYear != '') {
                var ddlFrmYear = document.getElementById('<%=ddlFrmYear.ClientID%>').value;
            }
            if (ToMonth != '') {
                var ddlToMonth = document.getElementById('<%=ddlToMonth.ClientID%>').value;
            }
            //alert(ddlFrmMonth)


            if (FrmYear != '') {
                var ddlToYear = document.getElementById('<%=ddlToYear.ClientID%>').value;
            }


            var ddlOption = document.getElementById('<%=ddlOption.ClientID%>').value;

            if (ddlDivisionName != '') {
                var ddlDivision = document.getElementById('<%=ddlDivision.ClientID%>').value;
            }

            if (grp == 'Date Wise' || grp == 'Date Wise(for App Approval)') {
                if (txtEffFrom != '') {
                    var txtEffFrom = document.getElementById('<%=txtEffFrom.ClientID%>').value;
                    var txtEffTo = document.getElementById('<%=txtEffTo.ClientID%>').value;
                }
            }

            if (grp == 'APP - Dashboard') {
                if ($('[id$=txtEffFrom]').val().length == 0)
                { alert("Select From Date."); $('#txtEffFrom').focus(); return false; }

                if ($('[id$=txtEffTo]').val().length == 0)
                { alert("Select To Date."); $('#txtEffTo').focus(); return false; }
            }


             var div_code;
            var sf_type = '<%=Session["sf_type"] %>';

            if (sf_type == 1 || sf_type == 2) {
                div_code = '<%=Session["div_code"] %>';
            }
            else {
                div_code = '<%=Session["div_code"] %>';
                if (div_code.includes(",")) {
                    div_code = div_code.substring(0, div_code.length - 1)
                }
            }
            if (sf_type == 1) {
                ddlFieldForceValue = '<%= Session["sf_code"] %>';
            }
            if (sf_type == 1 || sf_type == 2) {
                if (grp == "MonthWise") {
                    if (checkHalf == 0) {
                        showModalPopUp_MonthWise(ddlFieldForceValue, ddlMonth, ddlYear, 0, 0, grpFieldForce, div_code, 1, checkVacant, grp)

                    }
                    else {
                        showModalPopUp1_Half(ddlFieldForceValue, ddlMonth, ddlYear, 0, 0, grpFieldForce, div_code, 1, checkVacant, grp)
                    }
                    //showModalPopUp(ddlFieldForceValue, ddlMonth, ddlYear, 0, 0, grpFieldForce, ddlDivision,1,checkVacant, grp)
                }
                else if (grp == "Periodically") {
                    if (checkHalf == 0) {
                        showModalPopUp(ddlFieldForceValue, ddlFrmMonth, ddlFrmYear, ddlToMonth, ddlToYear, grpFieldForce, div_code, 1, checkVacant, grp)
                    }
                    else {
                        showModalPopUp_Half(ddlFieldForceValue, ddlFrmMonth, ddlFrmYear, ddlToMonth, ddlToYear, grpFieldForce, div_code, 1, checkVacant, grp)
                    }
                    //showModalPopUp(ddlFieldForceValue, ddlFrmMonth, ddlFrmYear, ddlToMonth, ddlToYear, grpFieldForce, ddlDivision,1,checkVacant, grp)
                }
                else if (grp == "Periodically All Field Force") {
                    if (checkHalf == 0) {
                        showModalPopUp(ddlFieldForceValue, ddlFrmMonth, ddlFrmYear, ddlToMonth, ddlToYear, grpFieldForce, div_code, checkMgr, checkVacant, grp)
                    }
                    else {
                        showModalPopUp_Half(ddlFieldForceValue, ddlFrmMonth, ddlFrmYear, ddlToMonth, ddlToYear, grpFieldForce, div_code, checkMgr, checkVacant, grp)
                    }
                    //showModalPopUp(ddlFieldForceValue, ddlFrmMonth, ddlFrmYear, ddlToMonth, ddlToYear, grpFieldForce, ddlDivision,checkMgr,checkVacant, grp)
                }

                else if (grp == "APP - Dashboard") {

                    var txtEffFrom = document.getElementById('<%=txtEffFrom.ClientID%>').value;
                    var txtEffTo = document.getElementById('<%=txtEffTo.ClientID%>').value;

                    var fieldforcewise = 0;
                    var chk_fieldforce = document.getElementById("chk_fieldforce");
                    if (chk_fieldforce.checked) {
                        fieldforcewise = 1;
                    }

                    showModalAppDash(ddlFieldForceValue, txtEffFrom, txtEffTo, grpFieldForce, div_code, fieldforcewise)
                }
                else if (grp == "Date Wise" || grp == 'Date Wise(for App Approval)') {
                    if (checkHalf == 0) {
                        showModalPopUp(ddlFieldForceValue, txtEffFrom, txtEffTo, 0, 0, grpFieldForce, div_code, 1, checkVacant, grp)
                    }
                    else {
                        showModalPopUp_Half(ddlFieldForceValue, txtEffFrom, txtEffTo, 0, 0, grpFieldForce, div_code, 1, checkVacant, grp)
                    }
                    // showModalPopUp(ddlFieldForceValue, txtEffFrom, txtEffTo, 0, 0, grpFieldForce, ddlDivision, 1,checkVacant, grp)



                }
            }

             else {

                
               if (grp == "MonthWise") {
                    if (checkHalf == 0) {
                        showModalPopUp_MonthWise(ddlFieldForceValue, ddlMonth, ddlYear, 0, 0, grpFieldForce, ddlDivision, 1, checkVacant, grp)

                    }
                    else {
                        showModalPopUp1_Half(ddlFieldForceValue, ddlMonth, ddlYear, 0, 0, grpFieldForce, ddlDivision, 1, checkVacant, grp)
                    }
                }
                //if (grp == "MonthWise") {

                //    showModalPopUp_MonthWise(ddlFieldForceValue, ddlMonth, ddlYear, 0, 0, grpFieldForce, ddlDivision, 1, checkVacant, grp)
                //}
                else if (grp == "Periodically") {

                    showModalPopUp(ddlFieldForceValue, ddlFrmMonth, ddlFrmYear, ddlToMonth, ddlToYear, grpFieldForce, ddlDivision, 1, checkVacant, grp)
                }
                else if (grp == "Periodically All Field Force") {

                    showModalPopUp(ddlFieldForceValue, ddlFrmMonth, ddlFrmYear, ddlToMonth, ddlToYear, grpFieldForce, ddlDivision, checkMgr, checkVacant, grp)
                }
                else if (grp == "Date Wise" || grp == 'Date Wise(for App Approval)') {

                    showModalPopUp(ddlFieldForceValue, txtEffFrom, txtEffTo, 0, 0, grpFieldForce, ddlDivision, 1, checkVacant, grp)
                }

            }
       


        });
//        $('[id$=txtEffFrom]').change(function () {

//            if ($(this).val().length > 2) {
//                date = $(this).val();
//                var efftodate = '';
//                var emon = 0;
//                var edate = 0;
//                var eyear = 0;
//                var todate = $(this).val().split('/');
//                if (todate[0] == '01') {
//                    if (todate[1] == '02')
//                        edate = '28';
//                    else
//                        edate = '30';
//                }
//                else
//                    edate = parseInt(todate[0]) - 1;

//                var evardate = edate.toString();

//                if (evardate.length == 1)
//                    evardate = '0' + evardate;
//                if (todate[0] != '01') {
//                    if (todate[1] != '12') {
//                        emon = parseInt(todate[1]) + 1;

//                        var evarmon = emon.toString();

//                        if (evarmon.length == 1)
//                            evarmon = '0' + evarmon;
//                        efftodate = evardate + '/' + evarmon + '/' + todate[2];
//                    }
//                    else {
//                        emon = 1;
//                        var evarmon = emon.toString();

//                        if (evarmon.length == 1)
//                            evarmon = '0' + evarmon;
//                        eyear = parseInt(todate[2]) + 1;
//                        efftodate = evardate + '/' + evarmon + '/' + eyear;
//                    }
//                }
//                else
//                    efftodate = evardate + '/' + todate[1] + '/' + todate[2];
//                $('[id$=txtEffTo]').val(efftodate);

//            }
//        });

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
    <form id="form1" runat="server">
    <div>
        <div>
        <div id="Divid" runat="server"></div>
            <%--<ucl:Menu ID="Menu1" runat="server" />--%>
        </div>
        <br />
        <asp:Label ID="Lblmain" runat="server" Text="Call Average" SkinID="lblMand" Visible="false"></asp:Label>
        <center>
            <table>
                <tr>
                    <td align="left" class="stylespc" width="120px">
                        <asp:Label ID="lblDivision" runat="server" Text="Division Name " SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlDivision" runat="server" SkinID="ddlRequired" OnSelectedIndexChanged="ddlDivision_SelectedIndexChanged"
                            AutoPostBack="true">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="Label1" runat="server" Text="Mode" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlOption" runat="server" AutoPostBack="true" SkinID="ddlRequired"
                            OnSelectedIndexChanged="ddlOption_SelectedIndexChanged1">
                            <asp:ListItem >---Select---</asp:ListItem>
                            <asp:ListItem >MonthWise</asp:ListItem>
                            <asp:ListItem >Periodically</asp:ListItem>
                            <asp:ListItem >Periodically All Field Force</asp:ListItem>   
                            <%--<asp:ListItem >Date Wise</asp:ListItem>   --%> 
                            <asp:ListItem >Date Wise</asp:ListItem> 
                            <asp:ListItem >Date Wise(for App Approval)</asp:ListItem>       
                           <%--  <asp:ListItem >APP - Dashboard</asp:ListItem>             --%>
                        </asp:DropDownList>
                        <asp:CheckBox ID="chkMgr" Visible="false" Text="Managers" AutoPostBack="true" 
                        runat="server" />
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblFilter" runat="server" Text="Filed Force Name " SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                     <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA" Visible="false"
            ToolTip="Enter Text Here"></asp:TextBox>
            <asp:LinkButton ID="linkcheck" runat="server" 
                            onclick="linkcheck_Click">
                          <img src="../../Images/Selective_Mgr.png" />
                            </asp:LinkButton>
                        <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired" Visible="false" Width="250px" >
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

                <asp:Panel ID="pnlMonthly" Visible="false" runat="server">
                 <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblMonth" runat="server" Text="Month" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:DropDownList ID="ddlMonth" runat="server" SkinID="ddlRequired">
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
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblYear" runat="server" SkinID="lblMand" Text="Year"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:DropDownList ID="ddlYear" runat="server" Width="80px" SkinID="ddlRequired">
                                <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                   
                </asp:Panel>
                <asp:Panel ID="pnlPeriodically" Visible="false" runat="server">
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblFrmMoth" runat="server" Text="From Month" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:DropDownList ID="ddlFrmMonth" runat="server" SkinID="ddlRequired">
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
                            <asp:Label ID="Label2" runat="server" SkinID="lblMand" Text="From Year"></asp:Label>
                            <asp:DropDownList ID="ddlFrmYear" runat="server" Width="80px" SkinID="ddlRequired">
                                <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="Label4" runat="server" SkinID="lblMand" Text="To Month"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:DropDownList ID="ddlToMonth" runat="server" SkinID="ddlRequired">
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
                            <asp:Label ID="lblToYear" runat="server" Text="To Year" SkinID="lblMand"></asp:Label>
                            <span style="margin-left:14px"></span>
                            <asp:DropDownList ID="ddlToYear" runat="server" Width="80px" SkinID="ddlRequired">
                                <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td align="left">
                        </td>
                        <td align="left">
                        </td>
                    </tr>
                </asp:Panel>
                <asp:Panel ID="pnlDateWise" Visible="false" runat="server">
                 <tr>
                      <td align="left" >
                         <asp:Label ID="lblfrom" runat="server" SkinID="lblMand" Text="From Date" ></asp:Label>
                    </td>
                    <td align="left" >
                        <asp:TextBox ID="txtEffFrom" runat="server" SkinID="MandTxtBox" onkeypress="Calendar_enter(event);" ></asp:TextBox>
                        <asp:CalendarExtender ID="CalendarExtender" Format="dd/MM/yyyy" TargetControlID="txtEffFrom"
                            runat="server" />
                    </td>
                </tr>
                <tr>
                    <td align="left"> 
                        <asp:Label ID="lblto" runat="server" SkinID="lblMand" Text="To Date"  ></asp:Label>
                    </td>
                   <td align="left" class="stylespc">
                        <asp:TextBox ID="txtEffTo" runat="server" SkinID="MandTxtBox"  Enabled ="true" ></asp:TextBox>
                       <asp:CalendarExtender ID="CalendarExtender1" Format="dd/MM/yyyy" TargetControlID="txtEffTo"
                            runat="server" />
                    </td>
                </tr>

                     <tr>
                <td></td>
                <td align="left" class="stylespc">
                 <asp:CheckBox ID="chk_fieldforce" runat="server" Text="  Fieldforcewise" Visible="false" />
                </td>
                </tr>
                
                </asp:Panel>
                 <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblWOVacant"  Text="With Vacants" runat="server" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:CheckBox ID="chkWOVacant"   runat="server" />
                    </td>
                </tr> 
                                  <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="Label3"  Text="Half Day Work" runat="server" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                       <asp:CheckBox ID="ChkHalfDay" runat="server" Text="" />
                    </td>
                </tr> 

            </table>
            <br />
            <asp:Button ID="btnSubmit" runat="server" Width="70px" Height="25px" Text="View" Enabled="false" OnClick="btnSubmit_Click1" 
                CssClass="btnnew" />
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
