<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptResigned_User_Status1.aspx.cs" Inherits="MasterFiles_rptResigned_User_Status1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
        <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>            
    <link type="text/css" rel="stylesheet" href="../css/style.css"/>

    <script type="text/javascript">
        var popUpObj;
        function showModalPopUp(sfcode, month, year, level,sf_Name) {
            popUpObj = window.open("Report/rptTPView.aspx?sf_code=" + sfcode + "&cur_month=" + month + "&cur_year=" + year + "&level=" + level + "&sf_name=" + sf_Name,
     "_blank",
    "ModalPopUp," +
    "toolbar=no," +
    "scrollbars=yes," +
    "location=no," +
    "statusbar=no," +
    "menubar=no," +
    "addressbar=no," +
    "resizable=yes," +
    "width=700," +
    "height=500," +
    "left = 0," +
    "top=0"
    );
            popUpObj.focus();
            //LoadModalDiv();
            $(popUpObj.document.body).ready(function () {
                //var ImgSrc = "https://s3.postimg.org/d8ztbxaub/loading14.gif"
                var ImgSrc = "https://s3.postimg.org/x2mwp52dv/loading1.gif"
                $(popUpObj.document.body).append('<div><p style="color:orange;">Loading Please Wait.....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:350px; height: 300px;position: fixed;top: 20%;left: 30%;"  alt="" /></div>');
            });      
        }

        function showModal(sfcode, month, year,sf_Name) {
            popUpObj = window.open("Reports/Rpt_DCR_View.aspx?sf_code=" + sfcode + "&cur_month=" + month + "&cur_year=" + year + "&Mode=  Detailed View" + "&sf_name=" + sf_Name,
     "_blank",
    "ModalPopUp," +
    "toolbar=no," +
    "scrollbars=yes," +
    "location=no," +
    "statusbar=no," +
    "menubar=no," +
    "addressbar=no," +
    "resizable=yes," +
    "width=700," +
    "height=500," +
    "left = 0," +
    "top=0"
    );
            popUpObj.focus();
            //LoadModalDiv();
            $(popUpObj.document.body).ready(function () {
                //var ImgSrc = "https://s3.postimg.org/d8ztbxaub/loading14.gif"
                var ImgSrc = "https://s3.postimg.org/x2mwp52dv/loading1.gif"
                $(popUpObj.document.body).append('<div><p style="color:orange;">Loading Please Wait.....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:350px; height: 300px;position: fixed;top: 20%;left: 30%;"  alt="" /></div>');
            });      
        }
        function show(sfcode, month, year, month, year, sf_Name, Detailed) {
            popUpObj = window.open("LeaveResigned.aspx?sfcode=" + sfcode + "&FMonth=" + month + "&FYear=" + year + "&TMonth=" + month + "&TYear=" + year + "&sf_name=" + sf_Name + "&Detailed=" + Detailed,
     "_blank",
    "ModalPopUp," +
    "toolbar=no," +
    "scrollbars=yes," +
    "location=no," +
    "statusbar=no," +
    "menubar=no," +
    "addressbar=no," +
    "resizable=yes," +
    "width=700," +
    "height=500," +
    "left = 0," +
    "top=0"
    );
            popUpObj.focus();
            //LoadModalDiv();
            $(popUpObj.document.body).ready(function () {
                //var ImgSrc = "https://s3.postimg.org/d8ztbxaub/loading14.gif"
                var ImgSrc = "https://s3.postimg.org/x2mwp52dv/loading1.gif"
                $(popUpObj.document.body).append('<div><p style="color:orange;">Loading Please Wait.....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:350px; height: 300px;position: fixed;top: 20%;left: 30%;"  alt="" /></div>');
            });      
        }
    

   
    </script>
    <script language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
    </script>
    <style type="text/css">
        .rptCellBorder
        {
            border: 1px solid;
            border-color :#999999;
        }
        
        .remove  
  {
    text-decoration:none;
  }
    </style>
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
            $('#btnSubmit').click(function () {
                var SName = $('#<%=ddlMonth.ClientID%> :selected').text();
                if (SName == "---Select---") { alert("Select Month  / Year."); $('#ddlMonth').focus(); return false; }


                var ddlmonthyear = document.getElementById('<%=ddlMonth.ClientID%>').value;


                var str = ddlmonthyear;

                var a1 = new Array();

                a1 = str.split("-");

                var month1 = a1[0];
                var year1 = a1[1];

                var sf_Name = $('#<%=lblsf_Name.ClientID%>').text();
                var sfcode = $('#<%=lblsfcode.ClientID%>').text();
                var tp_DCR = $('#<%=lbltpdcr.ClientID%>').text();
                var month = $('#<%=lblmonth.ClientID%>').text();
                var year = $('#<%=lblyear.ClientID%>').text();

                if (tp_DCR == 'TP') {
                    showModalPopUp(sfcode, month1, year1, -1, sf_Name);
                }
                else if (tp_DCR == 'DCR') {
                    showModal(sfcode, month1, year1, sf_Name);
                }
                else if (tp_DCR == 'Leave') {
                    show(sfcode, month1, year1,month1, year1, sf_Name,0);
                }


            });
        }); 
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
     <center>
            <br />
            <table >

            <tr>
              <td width="20%"></td>
                    <td width="100%" align="center" >
                    <asp:Label ID="lblHead" Text="TP View for Resigned User"  Font-Bold="true" Font-Size="16px" ForeColor="#794044"  Font-Underline="true"
                runat="server"></asp:Label>
                    </td>
            </tr>
            </table>
            <br />
            <table>
         
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="Label1" runat="server" SkinID="lblMand" Text="Month  / Year"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlMonth" runat="server" SkinID="ddlRequired" Width="100">                        
                        </asp:DropDownList>
                    </td>
                </tr>

                 <tr>
                 <td align="left" class="stylespc" width="120px" style="display:none">
                        <asp:Label ID="lblsf_Name" runat="server" SkinID="lblMand" ></asp:Label>
                         <asp:Label ID="lblsfcode" runat="server" SkinID="lblMand" ></asp:Label>
                         <asp:Label ID="lbltpdcr" runat="server" SkinID="lblMand" ></asp:Label>
                          <asp:Label ID="lblmonth" runat="server" SkinID="lblMand" ></asp:Label>
                           <asp:Label ID="lblyear" runat="server" SkinID="lblMand" ></asp:Label>
                    </td>
                </tr>
            
         
            </table>
            <br />
            <asp:Button ID="btnSubmit" runat="server" CssClass="BUTTON" Text="View" Width="70px"
                Height="25px" OnClick="btnSubmit_Click" />
                <br />
                <br />

                <asp:Label ID="lblnorecords" runat="server" Visible="false" Font-Bold="true" Font-Size="14px"  Text ="No Records Found For Selected Month and Year"></asp:Label>
            
            <div class="loading" align="center">
                Loading. Please wait.<br />
                <br />
                <img src="../../Images/loader.gif" alt="" />
            </div>
        </center>
    </div>
    </form>
</body>
</html>

