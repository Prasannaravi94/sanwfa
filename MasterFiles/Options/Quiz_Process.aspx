<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Quiz_Process.aspx.cs" Inherits="MasterFiles_Options_Quiz_Process" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Online Quiz - Processing Zone</title>
    <script src="https://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.7.js" type="text/javascript"></script>
    <script src="https://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/jquery-ui.js" type="text/javascript"></script>
    <link href="https://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.16/themes/humanity/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <link href="../../JScript/DateJs/dist/jquery-clockpicker.min.css" rel="stylesheet"
        type="text/css" />
    <link href="../../JScript/DateJs/assets/css/github.min.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        button:disabled,
        button[disabled]{
          border: 1px solid #999999;
          background-color: #cccccc;
          color: #666666;
        }
        .glow {
          color: #fff;
          text-align: center;
          -webkit-animation: glow 1s ease-in-out infinite alternate;
          -moz-animation: glow 1s ease-in-out infinite alternate;
          animation: glow 1s ease-in-out infinite alternate;
        }

        @-webkit-keyframes glow {
          from {
            text-shadow: 0 0 1px #fff, 0 0 2px #fff, 0 0 3px #e60073, 0 0 4px #e60073, 0 0 5px #e60073, 0 0 6px #e60073, 0 0 7px #e60073;
          }
  
          to {
            text-shadow: 0 0 2px #fff, 0 0 3px #ff4da6, 0 0 4px #ff4da6, 0 0 5px #ff4da6, 0 0 6px #ff4da6, 0 0 7px #ff4da6, 0 0 8px #ff4da6;
          }
        }
     </style>
    <script type="text/javascript">

        var j = jQuery.noConflict();
        j(document).ready(function () {
            j('#datepicker').datepicker({
                changeMonth: true,
                changeYear: true,
                yearRange: '2017:' + (new Date().getFullYear()+1).toString(),
                dateFormat: 'dd/mm/yy'
            });

            j("#datepicker").datepicker("setDate", new Date());

        });

        var j = jQuery.noConflict();
        j(document).ready(function () {
            j('#datepickerFrom').datepicker({
                changeMonth: true,
                changeYear: true,
                yearRange: '2017:' + (new Date().getFullYear()+1).toString(),
                dateFormat: 'dd/mm/yy'
            });

            //j("#datepickerFrom").datepicker("setDate", new Date());

        });
        var j = jQuery.noConflict();
        j(document).ready(function () {
            j('#datepickerTo').datepicker({
                changeMonth: true,
                changeYear: true,
                yearRange: '2017:' + (new Date().getFullYear()+1).toString(),
                dateFormat: 'dd/mm/yy'
            });

            //j("#datepickerTo").datepicker("setDate", new Date());

        });
    
    </script>
     <script type="text/javascript">
         function showDrop(select) {

             if (select.value == 0) {
                 document.getElementById('ddlFrom').style.display = "none";
                 document.getElementById('ddlTo').style.display = "none";
                 document.getElementById('lbljoin').style.display = "none";
                 document.getElementById('lblSt').style.display = "none";
                 document.getElementById('ddlst').style.display = "none";
                 document.getElementById('lblDesig').style.display = "none";
                 document.getElementById('ddlDesig').style.display = "none";
               //  document.getElementById('btngo').style.display = "none";
             }
             else if (select.value == 1) {
                 document.getElementById('ddlFrom').style.display = "block";
                 document.getElementById('ddlTo').style.display = "block";
                 document.getElementById('lbljoin').style.display = "block";
                 document.getElementById('lblSt').style.display = "block";
                 document.getElementById('ddlst').style.display = "block";
                 document.getElementById('lblDesig').style.display = "none";
                 document.getElementById('ddlDesig').style.display = "none";
               //  document.getElementById('btngo').style.display = "block";

             }

             else if (select.value == 2) {
                 document.getElementById('ddlFrom').style.display = "none";
                 document.getElementById('ddlTo').style.display = "none";
                 document.getElementById('lbljoin').style.display = "none";
                 document.getElementById('lblSt').style.display = "none";
                 document.getElementById('ddlst').style.display = "none";
                 document.getElementById('lblDesig').style.display = "block";
                 document.getElementById('ddlDesig').style.display = "block";

             }
         }
         function tochange()
         {
             var a = document.getElementById('datepickerFrom').value;
             var b = document.getElementById('datepickerTo').value;
             var from = a.split("/");
             var to = b.split("/");
            // var to = substring(b, 3, 2);
             var month_from = parseInt(from[1]);
             var month_to = parseInt(to[1]);            
             if(month_from!=month_to)
             {
                 alert('Process cannot be done for 2 months');
                 document.getElementById('datepickerTo').value = a;
             }
         }
    </script>
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script src="../../JScript/jquery.min.js" type="text/javascript"></script>
    <link href="../../JScript/DateJs/AlertCSS.css" rel="stylesheet" type="text/css" />
    <script src="../../JScript/DateJs/ValidationAlertJs.js" type="text/javascript"></script>    
 
    <script src="../../JScript/Service_CRM/Quiz_JS/AddQuiz_ProcessingJS.js" type="text/javascript"></script>
    <link href="../../JScript/Service_CRM/Crm_Dr_Css_Ob/Quiz_ProcessCSS.css" rel="stylesheet"
        type="text/css" />
  
  <%--  <script src="../../JScript/Add_QuizProcessing_JS.js" type="text/javascript"></script>--%>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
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
    <script type="text/javascript">

        //         function preventMultipleSubmissions() 
        //         {
        //             $('#btnProcess').prop('disabled', true);
        //         }
        //         window.onbeforeunload = preventMultipleSubmissions;
    </script>

</head>
<body>
    <form id="form1" runat="server">
    <ucl:Menu ID="menu1" runat="server" />
     <br />
    <center>
        <table>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblFilter" runat="server">Filter By</asp:Label>
                </td>
                <td align="left" class="stylespc" colspan="2">
                    <select id="ddlwise" name="form_select" style="FONT-SIZE: xx-small; COLOR: #000000; padding: 1px 3px  0.2em; Height:24px;
    BORDER-TOP-STYLE: groove;    FONT-FAMILY: Verdana;    BORDER-RIGHT-STYLE: groove;    BORDER-LEFT-STYLE: groove;       BORDER-BOTTOM-STYLE: groove;
                        width: 80px;" onchange="showDrop(this)">
                        <option value="0">ALL</option>
                        <option value="1">DOJ</option>
                          <option value="2">Desig.</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblSt" runat="server">State</asp:Label>
                </td>
                <td align="left" class="stylespc"  colspan="2">
                    <asp:DropDownList ID="ddlst" runat="server" SkinID="ddlRequired">
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lbljoin" runat="server">DOJ Mnth & Yr</asp:Label>
                </td>
                <td align="left" class="stylespc">
                    <asp:DropDownList ID="ddlFrom" runat="server" SkinID="ddlRequired">
                        <asp:ListItem Value="0" Text="ALL"></asp:ListItem>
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
                <td align="left" class="stylespc">
                    <asp:DropDownList ID="ddlTo" runat="server" SkinID="ddlRequired">
                        <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
             <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblDesig" runat="server">Desig</asp:Label>
                </td>
                <td align="left" class="stylespc"  colspan="2">
                    <asp:DropDownList ID="ddlDesig" runat="server" SkinID="ddlRequired">
                    </asp:DropDownList>
                </td>
            </tr>
        </table>
        <br />
        <%-- <asp:Button ID="btngo" runat="server" Text="Go" />--%>
        <input type="button" id="btngo" value="Go" style="background-color: Yellow" />
        <asp:Label ID="Label1" class="glow" runat="server"></asp:Label>
    </center>
    <div style="width: 100%">
        <div style="margin-top: 20px;">
            <div class="UserDiv">
                <div class="TitleDiv">
                    <span>User List</span>
                </div>
                <div>
                    <div class="headercontainer">
                        <div class="tablecontainer">
                            <table id="tblUserList">
                            </table>
                        </div>
                    </div>
                </div>
                <div>
                    <input type="hidden" id="hdnSfCode" />
                </div>
            </div>
            <div class="ProcessDiv">
                <div class="TitleDiv">
                    <span>Process</span>
                </div>
                <div class="ProcessSub_Div">
                    <div style="height: 300px; margin-top: 5%">
                        <center>
                            <table id="tblProcess" style="width: 70%">
                                <tr>
                                    <td>
                                        <span id="lblTime">Time Limit</span>
                                    </td>
                                    <td>
                                        <div class="form-group">
                                            <div class="input-group clockpicker">
                                                <input type="text" class="form-control Textbox" id="txtTime" value="00:10" />
                                                <span class="input-group-addon"><span class="glyphicon glyphicon-time"></span></span>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <span id="lblProcessDate">Date</span>
                                    </td>
                                    <td>
                                        <input type="text" id="datepicker" class="Textbox" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <span id="lblType">Type</span>
                                    </td>
                                    <td>
                                        <select id="ddlType" class="dropDown">
                                            <option>Suffle</option>
                                            <option selected="selected">No Suffle</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <span id="lblNoOfAttempt">No Of Attempts</span>
                                    </td>
                                    <td>
                                        <select id="ddlNoOfAttempt" class="dropDown">
                                            <option selected="selected">1</option>
                                        <option >2</option>
                                            <%--    <option>3</option>--%>
                                        </select>
                                    </td>
                                </tr>
                                 <tr>
                                    <td>
                                        <span id="Span1">Process From Date</span>
                                    </td>
                                    <td>
                                        <input type="text" id="datepickerFrom" class="Textbox" runat="server" />
                                    </td>
                                </tr>
                                 <tr>
                                    <td>
                                        <span id="Span2">Process To Date</span>
                                    </td>
                                    <td>
                                        <input type="text" id="datepickerTo" class="Textbox" runat="server" onchange="tochange()"/>
                                    </td>
                                </tr>
                            </table>
                            <div style="margin-top: 3%">
                                <input type="submit" id="btnProcess" value="Process" class="ProcessBtn" runat="server" />
                                <%--<button class="btn btn-primary btn-lg" id="btnProcess" data-toggle="modal" data-target="#processing-modal">
                                <i class="glyphicon glyphicon-play"></i>Start Processing
                            </button>--%>
                            </div>

                            <%--<input type="submit" id="btnEx" value="Test"  class="ProcessBtn" />--%>

                        </center>
                    </div>
                </div>
            </div>
        </div>
        <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../../Images/loader.gif" alt="" />
        </div>
        <div id="loading" class="bar">
            <p>loading</p>
        </div>
    </div>
    </form>
    <script src="../../JScript/DateJs/assets/js/jquery.min.js" type="text/javascript"></script>
    <script src="../../JScript/DateJs/dist/jquery-clockpicker.min.js" type="text/javascript"></script>
    <script type="text/javascript">
        var k = jQuery.noConflict();
        k('.clockpicker').clockpicker()
	    .find('input').change(function () {
	        console.log(this.value);
	    });
   </script>
</body>
</html>
