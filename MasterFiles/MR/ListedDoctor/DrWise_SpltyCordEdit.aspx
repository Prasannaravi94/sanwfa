<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DrWise_SpltyCordEdit.aspx.cs" Inherits="MasterFiles_MR_ListedDoctor_DrWise_SpltyCordEdit" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Speciality Coordinator Email ID</title>
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
    <style type="text/css">
        .modal
        {
            position: fixed;
            top: 0;
            left: 0;
            background-color: black;
            z-index: 99;
            opacity: 0.8;
            filter: alpha(opacity=80);
            -moz-opacity: 0.8;
            min-height: 100%;
            width: 100%;
        }
        .loading
        {
            font-family: Arial;
            font-size: 10pt;
            border: 5px solid #67CFF5;
            width: 200px;
            height: 100px;
            display: none;
            position: fixed;
            background-color: White;
            z-index: 999;
        }
    </style>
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
    <script type="text/javascript" src="/JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="/JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            //   $('input:text:first').focus();
            $('input:text').bind("keydown", function (e) {
                var n = $("input:text").length;
                if (e.which == 13) { //Enter key
                    e.preventDefault(); //to skip default behavior of the enter key
                    var curIndex = $('input:text').index(this);

                    if ($('input:text')[curIndex].value == '') {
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
			if($("#txtSplty_Cord_EmailID1").val()!=""){
                if (!(/^([a-zA-Z0-9_.-])+@(([a-zA-Z0-9-])+.)+([a-zA-Z0-9]{2,4})+$/).test($("#txtSplty_Cord_EmailID1").val())) {
                    alert('Please provide a valid Speciality Coordinator email address');
                    $('#txtSplty_Cord_EmailID1').focus();
                    return false;
                }
				}
				if($("#txtSplty_Cord_EmailID2").val()!=""){
                if (!(/^([a-zA-Z0-9_.-])+@(([a-zA-Z0-9-])+.)+([a-zA-Z0-9]{2,4})+$/).test($("#txtSplty_Cord_EmailID2").val())) {
                    alert('Please provide a valid Sales Coordinator email address 1');
                    $('#txtSplty_Cord_EmailID2').focus();
                    return false;
                }
				}
				if($("#txtSplty_Cord_EmailID3").val()!=""){
                if (!(/^([a-zA-Z0-9_.-])+@(([a-zA-Z0-9-])+.)+([a-zA-Z0-9]{2,4})+$/).test($("#txtSplty_Cord_EmailID3").val())) {
                    alert('Please provide a valid Sales Coordinator email address 2');
                    $('#txtSplty_Cord_EmailID3').focus();
                    return false;
                }
				}
				if($("#txtSplty_Cord_EmailID4").val()!=""){
                if (!(/^([a-zA-Z0-9_.-])+@(([a-zA-Z0-9-])+.)+([a-zA-Z0-9]{2,4})+$/).test($("#txtSplty_Cord_EmailID4").val())) {
                    alert('Please provide a valid Sales Coordinator email address 3');
                    $('#txtSplty_Cord_EmailID4').focus();
                    return false;
                }
				}
				if($("#txtSplty_Cord_EmailID5").val()!=""){
                if (!(/^([a-zA-Z0-9_.-])+@(([a-zA-Z0-9-])+.)+([a-zA-Z0-9]{2,4})+$/).test($("#txtSplty_Cord_EmailID5").val())) {
                    alert('Please provide a valid Sales Coordinator email address 4');
                    $('#txtSplty_Cord_EmailID5').focus();
                    return false;
                }
				}
				if($("#txtSplty_Cord_EmailID6").val()!=""){
                if (!(/^([a-zA-Z0-9_.-])+@(([a-zA-Z0-9-])+.)+([a-zA-Z0-9]{2,4})+$/).test($("#txtSplty_Cord_EmailID6").val())) {
                    alert('Please provide a valid Sales Coordinator email address 5');
                    $('#txtSplty_Cord_EmailID6').focus();
                    return false;
                }}
                return true;
            });
            $('#btnSave').click(function () {
                if ($("#txtSplty_Cord_EmailID1").val() != "") {
                    if (!(/^([a-zA-Z0-9_.-])+@(([a-zA-Z0-9-])+.)+([a-zA-Z0-9]{2,4})+$/).test($("#txtSplty_Cord_EmailID1").val())) {
                        alert('Please provide a valid Speciality Coordinator email address');
                        $('#txtSplty_Cord_EmailID1').focus();
                        return false;
                    }
                }
                if ($("#txtSplty_Cord_EmailID2").val() != "") {
                    if (!(/^([a-zA-Z0-9_.-])+@(([a-zA-Z0-9-])+.)+([a-zA-Z0-9]{2,4})+$/).test($("#txtSplty_Cord_EmailID2").val())) {
                        alert('Please provide a valid Sales Coordinator email address 1');
                        $('#txtSplty_Cord_EmailID2').focus();
                        return false;
                    }
                }
                if ($("#txtSplty_Cord_EmailID3").val() != "") {
                    if (!(/^([a-zA-Z0-9_.-])+@(([a-zA-Z0-9-])+.)+([a-zA-Z0-9]{2,4})+$/).test($("#txtSplty_Cord_EmailID3").val())) {
                        alert('Please provide a valid Sales Coordinator email address 2');
                        $('#txtSplty_Cord_EmailID3').focus();
                        return false;
                    }
                }
                if ($("#txtSplty_Cord_EmailID4").val() != "") {
                    if (!(/^([a-zA-Z0-9_.-])+@(([a-zA-Z0-9-])+.)+([a-zA-Z0-9]{2,4})+$/).test($("#txtSplty_Cord_EmailID4").val())) {
                        alert('Please provide a valid Sales Coordinator email address 3');
                        $('#txtSplty_Cord_EmailID4').focus();
                        return false;
                    }
                }
                if ($("#txtSplty_Cord_EmailID5").val() != "") {
                    if (!(/^([a-zA-Z0-9_.-])+@(([a-zA-Z0-9-])+.)+([a-zA-Z0-9]{2,4})+$/).test($("#txtSplty_Cord_EmailID5").val())) {
                        alert('Please provide a valid Sales Coordinator email address 4');
                        $('#txtSplty_Cord_EmailID5').focus();
                        return false;
                    }
                }
                if ($("#txtSplty_Cord_EmailID6").val() != "") {
                    if (!(/^([a-zA-Z0-9_.-])+@(([a-zA-Z0-9-])+.)+([a-zA-Z0-9]{2,4})+$/).test($("#txtSplty_Cord_EmailID6").val())) {
                        alert('Please provide a valid Sales Coordinator email address 5');
                        $('#txtSplty_Cord_EmailID6').focus();
                        return false;
                    }
                }
                return true;
            });
        });
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
        <br />
        <center>
            <table border="0" cellpadding="3" cellspacing="3" id="tblDocCatDtls" align="center"
                >
                       <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="Label5" runat="server" SkinID="lblMand" 
                            Height="19px" Width="200px">Name of the person</asp:Label>
                    </td>
                     <td align="left" class="stylespc">
                        <asp:TextBox ID="txtNamePerson" SkinID="MandTxtBox" TabIndex="1" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" runat="server"  Width="260px" MaxLength="50">
                        </asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblSplty_Cord_EmailID1" runat="server" SkinID="lblMand" 
                            Height="19px" Width="200px">Speciality Coordinator Mail ID</asp:Label>
                    </td>
                     <td align="left" class="stylespc">
                        <asp:TextBox ID="txtSplty_Cord_EmailID1" SkinID="MandTxtBox" TabIndex="1" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" runat="server"  Width="260px" MaxLength="50">
                        </asp:TextBox>
                    </td>
                </tr>
                <tr>
                     <td align="left" class="stylespc">
                        <asp:Label ID="lblSplty_Cord_EmailID2" runat="server" SkinID="lblMand" 
                            Height="18px" Width="200px">Sales Coordinator Mail ID 1</asp:Label>
                    </td>
                    <td align="left"class="stylespc">
                        <asp:TextBox ID="txtSplty_Cord_EmailID2" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" TabIndex="2" runat="server" Width="260px"
                            MaxLength="120">
                        </asp:TextBox>
                    </td>
                </tr>
                 <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="Label1" runat="server" SkinID="lblMand" 
                            Height="19px" Width="200px">Sales Coordinator Mail ID 2</asp:Label>
                    </td>
                     <td align="left" class="stylespc">
                        <asp:TextBox ID="txtSplty_Cord_EmailID3" SkinID="MandTxtBox" TabIndex="1" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" runat="server" Width="260px" MaxLength="50" >
                        </asp:TextBox>
                    </td>
                </tr>
                <tr>
                     <td align="left" class="stylespc">
                        <asp:Label ID="Label2" runat="server" SkinID="lblMand" 
                            Height="18px" Width="200px">Sales Coordinator Mail ID 3</asp:Label>
                    </td>
                    <td align="left"class="stylespc">
                        <asp:TextBox ID="txtSplty_Cord_EmailID4" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" TabIndex="2" runat="server" Width="260px"
                            MaxLength="120" >
                        </asp:TextBox>
                    </td>
                </tr>
                   <tr>
                     <td align="left" class="stylespc">
                        <asp:Label ID="Label3" runat="server" SkinID="lblMand" 
                            Height="18px" Width="200px">Sales Coordinator Mail ID 4</asp:Label>
                    </td>
                    <td align="left"class="stylespc">
                        <asp:TextBox ID="txtSplty_Cord_EmailID5" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" TabIndex="2" runat="server" Width="260px"
                            MaxLength="120" >
                        </asp:TextBox>
                    </td>
                </tr>
                   <tr>
                     <td align="left" class="stylespc">
                        <asp:Label ID="Label4" runat="server" SkinID="lblMand" 
                            Height="18px" Width="200px">Sales Coordinator Mail ID 5</asp:Label>
                    </td>
                    <td align="left"class="stylespc">
                        <asp:TextBox ID="txtSplty_Cord_EmailID6" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onblur="this.style.backgroundColor='White'" TabIndex="2" runat="server" Width="260px"
                            MaxLength="120" >
                        </asp:TextBox>
                    </td>
                </tr>
            </table>
            <br />
            <asp:Button ID="btnSubmit" runat="server" TabIndex="3" CssClass="BUTTON" Width="60px" Height="25px" Text="Update" OnClick="btnSubmit_Click" />
            <asp:Button ID="btnSave" runat="server" TabIndex="3" CssClass="BUTTON" Width="60px" Height="25px" Text="Save" OnClick="btnSave_Click" />
        </center>
        <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../Images/loader.gif" alt="" />
        </div>
    </div>
    </form>
</body>
</html>


