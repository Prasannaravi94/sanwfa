<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Listeddr_View_Period.aspx.cs" Inherits="MasterFiles_AnalysisReports_Listeddr_View_Period" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Listed Doctor Visit - Periodically</title>
      <style type="text/css">
         .padding
        {
            padding:3px;
        }
          .chkboxLocation label 
{  
    padding-left: 5px; 
}
    td.stylespc
        {
            padding-bottom:5px;
            padding-right :5px;
        }
    </style>

      <script type="text/javascript">
          var popUpObj;
         
          function showModalPopUp(sfcode, fmon, fyr, tyear, tmonth, sf_name) {
              //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
              popUpObj = window.open("rpt_Listeddr_Period.aspx?sf_code=" + sfcode + "&Frm_Month=" + fmon + "&Frm_year=" + fyr + " &To_year=" + tyear + " &To_Month=" + tmonth + " &sf_name=" + sf_name,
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
              $(popUpObj.document.body).ready(function () {

                  var ImgSrc = "https://s18.postimg.org/84jvcfa3d/loading_18_ook.gif"


                  $(popUpObj.document.body).append('<div><p style="color:red;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:100px; height: 100px;position: fixed;top: 10%;left: 10%;"  alt="" /></div>');


              });
              // LoadModalDiv();
          }
          function showModalPopUp_MGR(sfcode, fmon, fyr, tyear, tmonth, sf_name) {
              //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
              popUpObj = window.open("rpt_Listeddr_Period_MGR.aspx?sf_code=" + sfcode + "&Frm_Month=" + fmon + "&Frm_year=" + fyr + " &To_year=" + tyear + " &To_Month=" + tmonth + " &sf_name=" + sf_name,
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
              $(popUpObj.document.body).ready(function () {

                  var ImgSrc = "https://s12.postimg.org/bfrm3leql/load3.gif"


                  $(popUpObj.document.body).append('<div class="preload"> <img src="' + ImgSrc + '"  style=" width:200px; height: 200px;position: fixed;top: 10%;left: 10%;"  alt="" /></div>');


              });
              // LoadModalDiv();
          }
          function showModalPopUp_MGR_Hospital(sfcode, fmon, fyr, tyear, tmonth, sf_name) {
              //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
              popUpObj = window.open("rpt_Hospital_Period_MGR.aspx?sf_code=" + sfcode + "&Frm_Month=" + fmon + "&Frm_year=" + fyr + " &To_year=" + tyear + " &To_Month=" + tmonth + " &sf_name=" + sf_name,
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
              $(popUpObj.document.body).ready(function () {

                  var ImgSrc = "https://s12.postimg.org/bfrm3leql/load3.gif"


                  $(popUpObj.document.body).append('<div class="preload"> <img src="' + ImgSrc + '"  style=" width:200px; height: 200px;position: fixed;top: 10%;left: 10%;"  alt="" /></div>');


              });
              // LoadModalDiv();
          }


          function showModalPopUp_Deact(sfcode, fmon, fyr, tyear, tmonth, sf_name) {
              //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
              popUpObj = window.open("rpt_Lstdr_Deact.aspx?sf_code=" + sfcode + "&Frm_Month=" + fmon + "&Frm_year=" + fyr + " &To_year=" + tyear + " &To_Month=" + tmonth + " &sf_name=" + sf_name,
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
              $(popUpObj.document.body).ready(function () {

                  var ImgSrc = "https://s13.postimg.org/vw4gwxhaf/load5.gif"


                  $(popUpObj.document.body).append('<div class="preload"> <img src="' + ImgSrc + '"  style=" width:350px; height: 200px;position: fixed;top: 10%;left: 10%;"  alt="" /></div>');


              });
          }
          function showModalPopUp_Rem(sfcode, fmon, fyr, sf_name) {
              //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
              popUpObj = window.open("rpt_Lstdr_Remarks.aspx?sf_code=" + sfcode + "&Frm_Month=" + fmon + "&Frm_year=" + fyr + " &sf_name=" + sf_name,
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
              $(popUpObj.document.body).ready(function () {

                  var ImgSrc = "https://s4.postimg.org/4rkbyy91p/Preloader_9.gif"


                  $(popUpObj.document.body).append('<div><p style="color:red;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:100px; height: 100px;position: fixed;top: 10%;left: 10%;"  alt="" /></div>');


              });

          }
          function showModalPopUp_Drwise(sfcode, fmon, fyr, sf_name) {
              //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
              popUpObj = window.open("rpt_lstdrwise_Remarks.aspx?sf_code=" + sfcode + "&Frm_Month=" + fmon + "&Frm_year=" + fyr + " &sf_name=" + sf_name,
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
              $(popUpObj.document.body).ready(function () {

                  var ImgSrc = "https://s13.postimg.org/vw4gwxhaf/load5.gif"


                  $(popUpObj.document.body).append('<div class="preload"> <img src="' + ImgSrc + '"  style=" width:350px; height: 200px;position: fixed;top: 10%;left: 10%;"  alt="" /></div>');


              });
          }
          function showModalPopUp_CoreMap(sfcode, fmon, fyr, tyear, tmonth, sf_name) {
              //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
              popUpObj = window.open("rpt_Listeddr_CoreMap.aspx?sf_code=" + sfcode + "&Frm_Month=" + fmon + "&Frm_year=" + fyr + " &To_year=" + tyear + " &To_Month=" + tmonth + " &sf_name=" + sf_name,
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
              $(popUpObj.document.body).ready(function () {
                  var ImgSrc = "https://s4.postimg.org/4rkbyy91p/Preloader_9.gif"


                  $(popUpObj.document.body).append('<div><p style="color:red;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:100px; height: 100px;position: fixed;top: 10%;left: 10%;"  alt="" /></div>');


              });
          }
          function showModalPopUp_Camp(sfcode, fmon, fyr, tyear, tmonth, sf_name) {
              //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
              popUpObj = window.open("rpt_Listeddr_Period_Camp.aspx?sf_code=" + sfcode + "&Frm_Month=" + fmon + "&Frm_year=" + fyr + " &To_year=" + tyear + " &To_Month=" + tmonth + " &sf_name=" + sf_name,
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
              $(popUpObj.document.body).ready(function () {
                  var ImgSrc = "https://s4.postimg.org/4rkbyy91p/Preloader_9.gif"


                  $(popUpObj.document.body).append('<div><p style="color:red;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:100px; height: 100px;position: fixed;top: 10%;left: 10%;"  alt="" /></div>');


              });
          }
          function showModalPopUp_CipVisit(sfcode, fmon, fyr, tyear, tmonth, sf_name) {
            popUpObj = window.open("rpt_CIPVisit_Period.aspx?sf_code=" + sfcode + "&Frm_Month=" + fmon + "&Frm_year=" + fyr + " &To_year=" + tyear + " &To_Month=" + tmonth + " &sf_name=" + sf_name,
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
            $(popUpObj.document.body).ready(function () {

                var ImgSrc = "https://s12.postimg.org/bfrm3leql/load3.gif"


                $(popUpObj.document.body).append('<div class="preload"> <img src="' + ImgSrc + '"  style=" width:200px; height: 200px;position: fixed;top: 10%;left: 10%;"  alt="" /></div>');


            });
    // LoadModalDiv();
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

            var Name = $('#<%=ddlMR.ClientID%> :selected').text();
            if (Name == "---Select---") { alert("Select Base Leavel Name."); $('#ddlMR').focus(); return false; }

            var FieldForce = $('#<%=ddlFieldForce.ClientID%> :selected').text();
            if (FieldForce == "---Select Clear---") { alert("Select FieldForce Name."); $('#ddlFieldForce').focus(); return false; }

            var FYear = $('#<%=ddlFrmYear.ClientID%> :selected').text();
            if (FYear == "---Select---") { alert("Select From Year."); $('#ddlFrmYear').focus(); return false; }
            var FMonth = $('#<%=ddlFrmMonth.ClientID%> :selected').text();
            if (FMonth == "---Select---") { alert("Select From Month."); $('#ddlFrmMonth').focus(); return false; }

            var TYear = $('#<%=ddlToYear.ClientID%> :selected').text();
            if (TYear == "---Select---") { alert("Select From Year."); $('#ddlToYear').focus(); return false; }
            var TMonth = $('#<%=ddlToMonth.ClientID%> :selected').text();
            if (TMonth == "---Select---") { alert("Select From Month."); $('#ddlToMonth').focus(); return false; }
            var Type = $('#<%=ddlmode.ClientID%> :selected').text();
            if (Type == "---Select---") { alert("Select Mode."); $('#ddlmode').focus(); return false; }



            var FieldForcecode = document.getElementById('<%=ddlFieldForce.ClientID%>').value;
            var Year1 = document.getElementById('<%=ddlFrmYear.ClientID%>').value;
            var Month1 = document.getElementById('<%=ddlFrmMonth.ClientID%>').value;


            var sType = document.getElementById('<%=ddlmode.ClientID%>').value;
            //            if (Month1 > Month2 && Year1 == Year2) {

            //                alert("To Month must be greater than From Month"); return false;
            //            }
            //            else if (Year1 > Year2) {
            //                alert("To Year must be greater than From Year"); return false;
            //            }


            if (sf_Code != -1 && sf_Code != 0 && Name != '') {
                var sf_Code = document.getElementById('<%=ddlMR.ClientID%>').value;
                if (sType == "0") {
                    var Year2 = document.getElementById('<%=ddlToYear.ClientID%>').value;
                    var Month2 = document.getElementById('<%=ddlToMonth.ClientID%>').value;
                    showModalPopUp(sf_Code, Month1, Year1, Year2, Month2, Name);
                }
                else if (sType == "1") {
                    var Year2 = document.getElementById('<%=ddlToYear.ClientID%>').value;
                    var Month2 = document.getElementById('<%=ddlToMonth.ClientID%>').value;
                    showModalPopUp_MGR(sf_Code, Month1, Year1, Year2, Month2, Name);
                }
                else if (sType == "2") {
                    var Year2 = document.getElementById('<%=ddlToYear.ClientID%>').value;
                    var Month2 = document.getElementById('<%=ddlToMonth.ClientID%>').value;
                    showModalPopUp_Deact(sf_Code, Month1, Year1, Year2, Month2, Name);
                }
                else if (sType == "3") {
                    showModalPopUp_Rem(sf_Code, Month1, Year1, Name);
                }
                else if (sType == "4") {
                    showModalPopUp_Drwise(sf_Code, Month1, Year1, Name);
                }
                else if (sType == "5") {
                    var Year2 = document.getElementById('<%=ddlToYear.ClientID%>').value;
                    var Month2 = document.getElementById('<%=ddlToMonth.ClientID%>').value;
                    showModalPopUp_CoreMap(sf_Code, Month1, Year1, Year2, Month2, Name);
                }
                else if (sType == "6") {
                    var Year2 = document.getElementById('<%=ddlToYear.ClientID%>').value;
                    var Month2 = document.getElementById('<%=ddlToMonth.ClientID%>').value;
                    showModalPopUp_Camp(sf_Code, Month1, Year1, Year2, Month2, Name);
                }
                  else if (sType == "7") {
                    var Year2 = document.getElementById('<%=ddlToYear.ClientID%>').value;
                    var Month2 = document.getElementById('<%=ddlToMonth.ClientID%>').value;
                    showModalPopUp_MGR_Hospital(sf_Code, Month1, Year1, Year2, Month2, Name);
                }
                else if (sType == "9") {
                    var Year2 = document.getElementById('<%=ddlToYear.ClientID%>').value;
                    var Month2 = document.getElementById('<%=ddlToMonth.ClientID%>').value;
                    showModalPopUp_CipVisit(sf_Code, Month1, Year1, Year2, Month2, Name);
                }
            }
            else {
                //  showModalPopUp(FieldForcecode, Month1, Year1, Year2, Month2, FieldForce);

                if (sType == "0") {
                    var Year2 = document.getElementById('<%=ddlToYear.ClientID%>').value;
                    var Month2 = document.getElementById('<%=ddlToMonth.ClientID%>').value;
                    showModalPopUp(FieldForcecode, Month1, Year1, Year2, Month2, FieldForce);
                }
                else if (sType == "1") {
                    var Year2 = document.getElementById('<%=ddlToYear.ClientID%>').value;
                    var Month2 = document.getElementById('<%=ddlToMonth.ClientID%>').value;
                    showModalPopUp_MGR(FieldForcecode, Month1, Year1, Year2, Month2, FieldForce);
                }
                else if (sType == "2") {
                    var Year2 = document.getElementById('<%=ddlToYear.ClientID%>').value;
                    var Month2 = document.getElementById('<%=ddlToMonth.ClientID%>').value;
                    showModalPopUp_Deact(FieldForcecode, Month1, Year1, Year2, Month2, FieldForce);
                }
                else if (sType == "3") {
                    showModalPopUp_Rem(FieldForcecode, Month1, Year1, FieldForce);
                }
                else if (sType == "4") {
                    showModalPopUp_Drwise(FieldForcecode, Month1, Year1, FieldForce);
                }
                else if (sType == "5") {
                    var Year2 = document.getElementById('<%=ddlToYear.ClientID%>').value;
                    var Month2 = document.getElementById('<%=ddlToMonth.ClientID%>').value;
                    showModalPopUp_CoreMap(FieldForcecode, Month1, Year1, Year2, Month2, FieldForce);
                }
                else if (sType == "6") {
                    var Year2 = document.getElementById('<%=ddlToYear.ClientID%>').value;
                    var Month2 = document.getElementById('<%=ddlToMonth.ClientID%>').value;
                    showModalPopUp_Camp(FieldForcecode, Month1, Year1, Year2, Month2, FieldForce);
                }
                 else if (sType == "7") {
                    var Year2 = document.getElementById('<%=ddlToYear.ClientID%>').value;
                    var Month2 = document.getElementById('<%=ddlToMonth.ClientID%>').value;
                     showModalPopUp_MGR_Hospital(FieldForcecode, Month1, Year1, Year2, Month2, FieldForcecode);
                }

            }
        });
    }); 
    </script>
</head>
<body>
    <form id="form1" runat="server">
      <div id="Divid" runat="server">
        </div>
        <asp:Label ID="Lblmain" Visible="False" runat="server" SkinID="lblMand" Text="Doctorwise Periodically"></asp:Label> 
        <center>
            <table cellpadding="0" cellspacing="5">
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
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblFF" runat="server" SkinID="lblMand" Text="FieldForce Name"></asp:Label>
                    </td>
                    <td align="left">
                        <asp:DropDownList ID="ddlFFType" runat="server" SkinID="ddlRequired" AutoPostBack="true"
                            OnSelectedIndexChanged="ddlFFType_SelectedIndexChanged">
                            <asp:ListItem Value="0" Text="Alphabetical"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Team" Selected="True"></asp:ListItem>
                            <%--<asp:ListItem Value="2" Text="HQ"></asp:ListItem>--%>
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlAlpha" runat="server" AutoPostBack="true" Visible="false"
                            OnSelectedIndexChanged="ddlAlpha_SelectedIndexChanged" SkinID="ddlRequired">
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlFieldForce" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlFieldForce_SelectedIndexChanged"
                            SkinID="ddlRequired">
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlSF" runat="server" SkinID="ddlRequired" Visible="false">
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
                        <asp:Label ID="Label1" runat="server" SkinID="lblMand" Text="From Year"></asp:Label>
                        <asp:DropDownList ID="ddlFrmYear" runat="server" SkinID="ddlRequired">
                            <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lbltomon" runat="server" SkinID="lblMand" Text="To Month"></asp:Label>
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
                        <span style="margin-left: 14px"></span>
                        <asp:DropDownList ID="ddlToYear" runat="server"  SkinID="ddlRequired">
                            <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
               
                <tr>
                    <td align="left" >
                        <asp:Label ID="lblmode" runat="server" SkinID="lblMand" 
                             Text="Mode"></asp:Label>
                    </td>
              
                    <td align="left">
                       <asp:DropDownList ID="ddlmode" runat="server" SkinID="ddlRequired" 
                            onselectedindexchanged="ddlmode_SelectedIndexChanged" AutoPostBack="true">
                       <asp:ListItem Value="0">Visit - Based on Baselevel</asp:ListItem>
                       <asp:ListItem Value="1">Visit - Based on Baselevels/Managers</asp:ListItem>
                       <asp:ListItem Value="2">Visit - Based on Deactivate Drs</asp:ListItem>
                       <asp:ListItem Value="3">Visit (Daywise Remarks)</asp:ListItem>
                           <asp:ListItem Value="4">Visit (Listed Drwise Remarks)</asp:ListItem>
                             <asp:ListItem Value="5">Visit (Core Doctor Mapwise)</asp:ListItem>
                              <asp:ListItem Value="6">Visit (Campaignwise)</asp:ListItem>
                               <asp:ListItem Value="7">Visit - Based on Baselevels/Managers-(Hospital)</asp:ListItem>
                                <asp:ListItem Value="9">Visit - Based on CIP</asp:ListItem>
                       </asp:DropDownList>
                       
                    </td>
                </tr>
            </table>
            <br />
            <br />
            <asp:Button ID="btnSubmit" runat="server" Width="60px" Height="25px" Text="View" CssClass="BUTTON" OnClick="btnSubmit_Click1"
                 />
            <asp:Table ID="tbl" runat="server" BorderStyle="Solid" BorderWidth="1" GridLines="Both"
                Width="60%">
            </asp:Table>
        </center>
        <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../../Images/loader.gif" alt="" />
        </div>
  
    </form>
</body>
</html>
