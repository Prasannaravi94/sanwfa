<%@ Page Language="C#" AutoEventWireup="true" ValidateRequest="false" CodeFile="Mail_Head.aspx.cs" Inherits="MasterFiles_Mails_Mail_Head"
    EnableEventValidation="false" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Mail</title>
   
    <link href="../../css/bootstrap_new.min.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
    <script type="text/javascript" src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
    <script type="text/javascript" src="../../JsFiles/common.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
   
    <link type="text/css" rel="stylesheet" href="../../css/sfm_style.css" />
  
    <script type="text/javascript">
        function PrintGridData() {
           
            var prtGrid = document.getElementById('<%=pnlViewMailInbox.ClientID %>');
            prtGrid.border = 1;
            var prtwin = window.open('', 'PrintGridViewData', 'left=0,top=0,width=800,height=500,tollbar=0,scrollbars=1,status=0,resizable=yes');
            prtwin.document.write(prtGrid.outerHTML);
            prtwin.document.close();
            prtwin.focus();
            prtwin.print();
            prtwin.close();
        }

    </script>
    <script type="text/javascript" src="../../tinymce/jscripts/tiny_mce/tiny_mce.js"></script>
    <script type="text/javascript">
        $(window).load(function () {
            //$(".loader").delay(5000).fadeOut("slow");                      
        });
    </script>
    <script type="text/javascript">
        tinyMCE.init({
            mode: "textareas",
            theme: "advanced",
            plugins: "spellchecker,table,style,save,advhr,advimage,emotions,iespell,insertdatetime,preview,media,searchreplace,print,contextmenu,paste,directionality,fullscreen,visualchars,nonbreaking,xhtmlxtras,template,imagemanager,filemanager",
            theme_advanced_buttons1: "bold,italic,underline,strikethrough,|,justifyleft,justifycenter,justifyright,justifyfull,|,formatselect,fontselect,fontsizeselect,|,cut,copy,paste,pastetext,pasteword,|",
            theme_advanced_buttons2: "bullist,numlist,|,outdent,indent,blockquote,|,undo,redo,|,image,|,insertdate,inserttime,preview,|,forecolor,backcolor,|,hr,sub,sup,charmap,emotions,|,table",
            theme_advanced_buttons3: "",
            theme_advanced_buttons4: "",
            //theme_advanced_buttons1: "save,newdocument,|,bold,italic,underline,strikethrough,|,justifyleft,justifycenter,justifyright,justifyfull,|,styleselect,formatselect,fontselect,fontsizeselect",
            //theme_advanced_buttons2: "cut,copy,paste,pastetext,pasteword,|,search,replace,|,bullist,numlist,|,outdent,indent,blockquote,|,undo,redo,|,link,unlink,anchor,image,cleanup,help,code,|,insertdate,inserttime,preview,|,forecolor,backcolor",
            //theme_advanced_buttons3: "tablecontrols,|,hr,removeformat,visualaid,|,sub,sup,|,charmap,emotions,iespell,media,advhr,|,print,|,ltr,rtl,|,fullscreen",
            //theme_advanced_buttons4: "insertlayer,moveforward,movebackward,absolute,|,styleprops,spellchecker,|,cite,abbr,acronym,del,ins,attribs,|,visualchars,nonbreaking,template,blockquote,pagebreak,|,insertfile,insertimage",
            theme_advanced_toolbar_location: "top",
            theme_advanced_toolbar_align: "left",
            theme_advanced_statusbar_location: "bottom",
            theme_advanced_resizing: false,
            template_external_list_url: "js/template_list.js",
            external_link_list_url: "js/link_list.js",
            external_image_list_url: "js/image_list.js",
            media_external_list_url: "js/media_list.js"
        });
        function valid() {
            with (frmAddr) {
                if (txtAddr.value == '') { alert('Select the Fieldforce to whom to send'); txtAddr.focus(); return false; }
                if (txtSub.value == '') { alert('Enter Subject'); txtSub.focus(); return false; }
                if ( document.getElementById("txtMsg").value.length == 0) {

                    //confrm = confirm("Send this subject without text in the body?");
                    if (confrm == true) {
                        return true;
                    }
                    else {
                        txtMsg.focus();
                        return false;
                    }
                }
            }
        }
    </script>
    <%--<script type="text/javascript">
        function CCFunc(cc) {
            if (cc.id == "idCC") {
                //clearAddr(1);
                if (cc.childNodes[1].innerText == 'Remove Cc') {
                    cc.childNodes[1].innerText = 'Add Cc';
                    TrCC.style.display = 'none';
                    cc.childNodes[1].title = 'Add to CC';
                    return true;
                }
                if (cc.childNodes[1].innerText == 'Add Cc') {
                    cc.childNodes[1].innerText = 'Remove Cc';
                    cc.childNodes[1].title = 'Remove From CC';
                    TrCC.style.display = '';
                    return true;
                }
            }
            if (cc.id == "idBCC") {
                //clearAddr(2);
                if (cc.childNodes[1].innerText == 'Remove Bcc') {
                    cc.childNodes[1].innerText = 'Add Bcc';
                    TrBCC.style.display = 'none';
                    cc.childNodes[1].title = 'Add From BCC';
                    return true;
                }
                if (cc.childNodes[1].innerText == 'Add Bcc') {
                    cc.childNodes[1].innerText = 'Remove Bcc';
                    TrBCC.style.display = '';
                    cc.childNodes[1].title = 'Remove From BCC';
                    return true;
                }
            }
        }
    </script>--%>
    <%--<script type="text/javascript">
        function LimtCharacters(txtMsg, CharLength, indicator) {
            chars = txtMsg.value.length;
            document.getElementById(indicator).innerHTML = CharLength - chars;
            if (chars > CharLength) {
                txtMsg.value = txtMsg.value.substring(0, CharLength);
            }
        }
    </script>--%>
    <style type="text/css">                
        .img1
        {
            margin: 0px 0px 0px 0px;
            background: url("../../images/sendicon.gif") left center no-repeat;
            padding: 0em 1.2em;
            font: 8pt "tahoma";
            color: #336699;
            text-decoration: none;
            font-weight: normal;
            letter-spacing: 0px;
        }
        .gvBorder
        {
            border: 1px;
        }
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
        .pgr1
        {
            z-index: 1;
            left: 140px;
            top: 525px;
            position: absolute;
            width: 89%;
        }
        .CursorPointer
        {
            cursor: default;
        }
        .mGrid .pgr1
        {
            background: #A6A6D2;
        }
        .mGrid .pgr1 table
        {
            margin: 5px 0;
        }
        .mGrid .pgr1 td
        {
            border-width: 0;
            padding: 0 6px;
            text-align: left;
            border-left: solid 0px #666;
            font-weight: bold;
            color: Red;
            line-height: 12px;
        }
        .mGrid .pgr1 th
        {
            background: #A6A6D2;
        }
        .mGrid .pgr1 a
        {
            color: Blue;
            text-decoration: none;
        }
        .mGrid .pgr1 a:hover
        {
            color: White;
            text-decoration: none;
        }
        .imgBtnSrch
        {
            margin-bottom:-2%;
        }
        .deactive
        {
            visibility:hidden;           
        }
        /************************/
        .GridPager
        {
            margin-top:150px;
        }
        .GridPager a, .GridPager span
        {
            display: block;
            height: auto;
            min-width:20px;
            width: auto;
            margin-top:50px;
            margin-right:2px;
            font-weight: bold;
            text-align: center;
            text-decoration: none;
        }
        .GridPager a
        {
            background-color: #f5f5f5;
            color: #969696;
            border: 1px solid #969696;
        }
        .GridPager span
        {
            background-color: #A1DCF2;
            color: #000;            
            border: 1px solid #3AC0F2;
        }
        /********************************/
        .loader
        {
            background-color: rgba(0,0,0,0.95);
            height: 100%;
            width: 100%;
            position: fixed;
            z-index: 999;
            margin-top: 0px;
            top: 0px;
        }
        .loader-centered
        {
            position: absolute;
            left: 50%;
            top: 50%;
            height: 200px;
            width: 200px;
            margin-top: -100px;
            margin-left: -100px;
        }
        .object
        {
            width: 50px;
            height: 50px;
            background-color: rgba(255,255,255,0);
            margin-right: auto;
            margin-left: auto;
            border: 4px solid #FFF;
            left: 73px;
            top: 73px;
            position: absolute;
        }
        
        .square-one
        {
            -webkit-animation: first_object_animate 1s infinite ease-in-out;
            animation: first_object_animate 1s infinite ease-in-out;
        }
        .square-two
        {
            -webkit-animation: second_object 1s forwards, second_object_animate 1s infinite ease-in-out;
            animation: second_object 1s forwards, second_object_animate 1s infinite ease-in-out;
        }
        .square-three
        {
            -webkit-animation: third_object 1s forwards, third_object_animate 1s infinite ease-in-out;
            animation: third_object 1s forwards, third_object_animate 1s infinite ease-in-out;
        }
        /*
        @-webkit-keyframes second_object {
	        100% { width: 100px; height:100px; left: 48px; top: 48px; }
        }		
        @keyframes second_object {
	        100% { width: 100px; height:100px; left: 48px; top: 48px; }
        }
        @-webkit-keyframes third_object {
	        100% { width: 150px; height:150px; left: 23px; top: 23px;}
        }		
        @keyframes third_object {
	        100% { width: 150px; height:150px; left: 23px; top: 23px;}
        }

        @-webkit-keyframes first_object_animate {
          0% { -webkit-transform: perspective(100px); }
          50% { -webkit-transform: perspective(100px) rotateY(-180deg); }
          100% { -webkit-transform: perspective(100px) rotateY(-180deg) rotateX(-180deg); }
        }

        @keyframes first_object_animate {
	        0% { 
		        transform: perspective(100px) rotateX(0deg) rotateY(0deg);
		        -webkit-transform: perspective(100px) rotateX(0deg) rotateY(0deg); 
	        } 50% { 
		        transform: perspective(100px) rotateX(-180deg) rotateY(0deg);
		        -webkit-transform: perspective(100px) rotateX(-180deg) rotateY(0deg) ;
	        } 100% { 
		        transform: perspective(100px) rotateX(-180deg) rotateY(-180deg);
		        -webkit-transform: perspective(100px) rotateX(-180deg) rotateY(-180deg);
	        }
        }

        @-webkit-keyframes second_object_animate {
	        0% { -webkit-transform: perspective(200px); }
	        50% { -webkit-transform: perspective(200px) rotateY(180deg); }
	        100% { -webkit-transform: perspective(200px) rotateY(180deg) rotateX(180deg); }
        }	


        @keyframes second_object_animate {
	        0% { 
		        transform: perspective(200px) rotateX(0deg) rotateY(0deg);
		        -webkit-transform: perspective(200px) rotateX(0deg) rotateY(0deg); 
	        } 50% { 
		        transform: perspective(200px) rotateX(180deg) rotateY(0deg);
		        -webkit-transform: perspective(200px) rotateX(180deg) rotateY(0deg) ;
	        } 100% { 
		        transform: perspective(200px) rotateX(180deg) rotateY(180deg);
		        -webkit-transform: perspective(200px) rotateX(180deg) rotateY(180deg);
	        }
        }

        @-webkit-keyframes third_object_animate {
	        0% { -webkit-transform: perspective(300px); }
	        50% { -webkit-transform: perspective(300px) rotateY(-180deg); }
	        100% { -webkit-transform: perspective(300px) rotateY(-180deg) rotateX(-180deg); }
        }

        @keyframes third_object_animate {
	        0% { 
		        transform: perspective(300px) rotateX(0deg) rotateY(0deg);
		        -webkit-transform: perspective(300px) rotateX(0deg) rotateY(0deg); 
	        } 50% { 
		        transform: perspective(300px) rotateX(-180deg) rotateY(0deg);
		        -webkit-transform: perspective(300px) rotateX(-180deg) rotateY(0deg) ;
	        } 100% { 
		        transform: perspective(300px) rotateX(-180deg) rotateY(-180deg);
		        -webkit-transform: perspective(300px) rotateX(-180deg) rotateY(-180deg);
	        }
        }*/
    </style>
</head>
<body id="bdy" runat="server">
    <form id="frmAddr" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <div id="divMain" runat="server">
        <table id="tblLeft" style="position: absolute; border-collapse: collapse; width: 100%;"
            border="0">
            <tr>
                <td valign="top" nowarp colspan="2" style="color: yellow; font-weight: bold; height: 100%;
                    vertical-align: middle;">
                    <div class="row" style="background-image: url('BgImgs/bghdr3.png'); width: 101.1%;
                        background-size: cover; background-position: center; background-repeat: no-repeat;">
                        <%--<div class="col-sm-3 col-xs-6" style="float: left; margin: 0.8% 0 0 1%; display:none;">
                            <asp:Label ID="Label2" Font-Size="X-Small" Text="Welcome " runat="Server"></asp:Label>
                            <asp:Label ID="lblSfNames" Font-Size="Smaller" runat="Server"></asp:Label>
                        </div>--%>
                        <div class="col-sm-3 col-xs-6" style="text-align: left; margin-left:1%;">
                            <div id="divBtnHome" runat="server" style="margin-top:1%; margin-bottom:0.5%;">
                                <span>
                                    <asp:LinkButton ID="btnHome" CssClass="btn btn-success" Text="" Font-Underline="false"
                                        Font-Bold="true" ForeColor="White" runat="server" OnClick="btnHome_Click">
                                        <img src="BgImgs/home.png" id="imgHome" runat="server" class="img-rounded" style="border: 1px solid grey;"
                                            alt="Viewed Mails" width="25" height="25" />
                                        &nbsp;<asp:Label ID="lblGoHome" Text="Go to Home" runat="server" />
                                    </asp:LinkButton></span></div></div><div class="col-sm-3 col-xs-6" style="text-align: right; margin-left:3%;">
                            <div class="dropdown" style="margin-top: 1.5%">
                                <asp:DropDownList CssClass="btn btn-danger dropdown-toggle" runat="server" ID="ddlTheme"
                                    AutoPostBack="true" OnSelectedIndexChanged="ddlTheme_OnSelectedIndexChanged">
                                    <asp:ListItem Text="--Themes--" Value="0" />
                                    <asp:ListItem Text="Theme1" Value="1" />
                                    <asp:ListItem Text="Theme2" Value="2" />
                                    <asp:ListItem Text="Theme3" Value="3" />
                                    <asp:ListItem Text="Theme4" Value="4" />
                                    <asp:ListItem Text="Theme5" Value="5" />
                                    <asp:ListItem Text="Theme6" Value="6" />
                                    <asp:ListItem Text="Theme7" Value="7" />
                                    <asp:ListItem Text="Theme8" Value="8" />
                                    <asp:ListItem Text="Theme9" Value="9" />
                                    <asp:ListItem Text="Theme10" Value="10" />
                                    <asp:ListItem Text="Theme11" Value="11" />
                                    <asp:ListItem Text="Theme12" Value="12" />
                                    <asp:ListItem Text="Theme13" Value="13" />
                                    <asp:ListItem Text="Theme14" Value="14" />
                                    <asp:ListItem Text="Theme15" Value="15" />
                                    <asp:ListItem Text="Theme16" Value="16" />
                                    <asp:ListItem Text="Theme17" Value="17" />
                                    <asp:ListItem Text="Theme18" Value="18" />
                                    <asp:ListItem Text="Theme19" Value="19" />
                                    <asp:ListItem Text="Theme20" Value="20" />
                                    <asp:ListItem Text="Theme21" Value="21" />
                                    <asp:ListItem Text="Theme22" Value="22" />
                                    <asp:ListItem Text="Theme23" Value="23" />
                                    <asp:ListItem Text="Theme24" Value="24" />
                                    <asp:ListItem Text="Theme25" Value="25" />
                                </asp:DropDownList>
                                <%--<asp:Button ID="Button1" CssClass="btn btn-danger" Text="ok" runat="server" />--%>
                            </div>
                        </div>                        
                            <div class="btn-group img-rounded" style="float: right; margin-right: 7px; background-color: #993333;">
                                <asp:LinkButton ID="LinkButton2" runat="server" class="btn dropdown-toggle" data-toggle="dropdown"
                                    aria-haspopup="true" aria-expanded="false">
                                    <span>
                                        <img src="~/Images/User-Profile.png" runat="server" id="imgSF" style="border: 2px solid wheat;"
                                            width="28" height="28" class="img-circle" alt="image" /><asp:Label ID="lblSfName"
                                                Font-Bold="true" Font-Italic="true" ForeColor="LightBlue" runat="server" />
                                    </span>&nbsp; <span class="caret"></span>
                                </asp:LinkButton><ul class="dropdown-menu btn-warning">
                                    <li><a style="background-color: transparent;"><%--<span class="glyphicon glyphicon-picture"></span>--%>
                                        <asp:Button Text="Edit Photo" ID="btnProfilePhoto" OnClick="btnProfilePhoto_Click" Font-Size="Small" BackColor="Transparent" BorderColor="Transparent" runat="server" /></a><%--<a href="../../index.aspx" style="background-color: transparent;"><span class="glyphicon glyphicon-picture">
                                    </span>&nbsp;Change Photo</a>--%></li>
                                    <li><a href="../../index.aspx" style="background-color: transparent;"><%--<span class="glyphicon glyphicon-log-out">
                                    </span>--%>&nbsp;Logout</a></li></ul></div></div></td></tr><tr>
                <td valign="top" style="width: 17%; padding-left: 4%;">
                    <br />
 Folders<asp:LinkButton ID="lnk" OnClick="btnHome_Click" runat="server" Text=" " Style="text-decoration: none;"></asp:LinkButton>List</span></b><br />
                    <br />
                    <span>
                        <asp:LinkButton ID="btnCompose" CssClass="btn btn-default" Text="" runat="server"
                            Font-Bold="true" ForeColor="Black" Font-Underline="false" OnClick="btnCompose_Onclick"> <img src="BgImgs/mail_compose.png" class="img-rounded" style="border: 1px solid grey;"
                                alt="Compose" width="25px" height="25px" />&nbsp;<asp:Label ID="lblCmps" Text="Compose"
                                    runat="server" /></asp:LinkButton></span><br />
                    <span class="btn">
                        <asp:LinkButton ID="btnInbox" runat="server" OnClick="btnInbox_Click" Font-Bold="true"
                            ForeColor="White" Font-Underline="false"> <img src="BgImgs/mail_inbox.png" alt="Inbox" width="25px" height="25px" class="img-rounded"
                                style="border: 1px solid grey;" />&nbsp;<asp:Label Text="Inbox" ID="lblInboxCnt"
                                    runat="server" /></asp:LinkButton></span><br />
                    <span class="btn">
                        <asp:LinkButton ID="btnSentItem" Text="" runat="server" Font-Bold="true" ForeColor="White"
                            Font-Underline="false" OnClick="btnSentItem_Click"> <img src="BgImgs/mail_outbox.png" class="img-rounded" style="border: 1px solid grey;"
                                alt="Sent Mails" width="25px" height="25px" />&nbsp;<asp:Label ID="lblSent" Text="Sent Mails"
                                    runat="server" /></asp:LinkButton></span><br />
                    <span class="btn">
                        <asp:LinkButton ID="btnView" Text="" runat="server" Font-Bold="true" ForeColor="White"
                            Font-Underline="false" OnClick="btnView_Click"> <img src="BgImgs/mail_read.png" class="img-rounded" style="border: 1px solid grey;"
                                alt="Viewed Mails" width="25px" height="25px" />&nbsp;<asp:Label ID="lblViewed" Text="Viewed Mails"
                                    runat="server" /></asp:LinkButton></span><br />
                    <span class="btn">
                        <asp:LinkButton ID="btnTrash" Visible="false" Text="" runat="server" Font-Bold="true"
                            ForeColor="White" Font-Underline="false"> <img src="BgImgs/trash.ico" class="img-rounded" style="border: 1px solid grey;" alt="Trash Mails"
                                width="25px" height="25px" />&nbsp;<asp:Label ID="Label7" Text="Trash Mails" runat="server" /></asp:LinkButton></span><br />
                    <br />
                    <asp:Panel ID="pnlMoveFolder" runat="server" Height="500px">
                        <asp:GridView ID="grdClickFolder" runat="server" AutoGenerateColumns="False" OnRowCommand="grdClickFolder_RowCommand"
                            OnRowDataBound="grdClickFolder_RowDataBound" Font-Names="Verdana" Font-Size="12pt"
                            Width="100%" HeaderStyle-CssClass="Hprint" EmptyDataRowStyle-Font-Bold="true"
                            AllowPaging="True" GridLines="None">
                            <Columns>
                                <asp:TemplateField HeaderStyle-Width="1%" ItemStyle-HorizontalAlign="center">
                                    <ItemTemplate>
                                        <asp:Image ID="imgFolder" ImageUrl="~/Images/Closed.ICO" Width="16px" Height="16px"
                                            runat="server" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField>
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lnkbtnFolder" Style="text-decoration: none; color: White; font-family: Times New Roman;"
                                            CommandName="Folder" runat="server" Text='<% #Eval("Move_MailFolder_Name") %>'>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                        </asp:LinkButton></ItemTemplate></asp:TemplateField><asp:TemplateField>
                                    <ItemTemplate>
                                        <asp:Label ID="lblslNo" runat="server" Visible="false" Text='<% #Eval("Move_MailFolder_Name") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </asp:Panel>
                </td>
                <td style="vertical-align: top; width: 82%; padding: 0.8% 0% 0 1%;">
                    <asp:Panel ID="pnlInbox" runat="server">
                        <div class="DcrDispHPadFix" style="border-width: 1px; width: 98%">
                            <table width="100%" id="tmp" align="Center">
                                <tr>
                                    <td class='print' id='tdDel' width="5%" nowrap style="cursor: hand; border-style: solid;
                                        padding-left: 3%; border-width: 0px; border: 1;" valign='middle' title='Delete the Selected Mail(s)'>
                                        <div runat="server" id="divBtnDelete" visible="false">
                                            <span>
                                                <asp:LinkButton ID="btnDelete" CssClass="btn btn-default btn-sm" Text="" Font-Underline="false"
                                                    Font-Bold="true" ForeColor="black" runat="server" OnClick="btnDelete_Onclick">
                                                    <img src="../../images/transparent.ico" id="img1" runat="server" class="img-rounded"
                                                        style="border: 1px solid grey;" alt="Delete the Selected Mail(s)" width="18"
                                                        height="18" />
                                                    &nbsp;<asp:Label ID="Label4" Text="Delete" runat="server" /></asp:LinkButton></span></div></td><td class='print' width="15px" style='text-align: center' valign='middle'>
                                        | </td><td class='print' id='tdrply' width="5%" nowrap style="cursor: hand; border-style: solid;
                                        border-width: 0px;" valign='middle' title='Reply to a Current Read Mail' onclick="val='rly';RlyFun();">
                                        <div runat="server" id="divBtnReply" visible="false">
                                            <span>
                                                <asp:LinkButton ID="btnReply" CssClass="btn btn-default btn-sm" Text="" Font-Underline="false"
                                                    Font-Bold="true" ForeColor="black" runat="server" OnClick="btnReply_Onclick">
                                                    <img src="../../images/ReplyIcon.gif" id="img2" runat="server" class="img-rounded"
                                                        style="border: 1px solid grey;" alt="Reply to sender" width="18" height="18" />
                                                    &nbsp;<asp:Label ID="Label5" Text="Reply" runat="server" /></asp:LinkButton></span></div></td><td class='print' width="15px" style='text-align: center;' valign='middle'>
                                        | </td><td class='print' id='tdrplyAll' width="10%" nowrap style='cursor: hand; border-style: solid;
                                        border-width: 0px; width: 60px;' valign='middle' title='Forward  To a Current Read Mail'
                                        onclick="val='rlyAll';RlyFun();">
                                        <div runat="server" id="divBtnForward" visible="false">
                                            <span>
                                                <asp:LinkButton ID="btnForward" CssClass="btn btn-default btn-sm" Text="" Font-Underline="false"
                                                    Font-Bold="true" ForeColor="black" runat="server" OnClick="btnForward_Onclick">
                                                    <img src="../../images/ForwardIcon.jpg" id="img3" runat="server" class="img-rounded"
                                                        style="border: 1px solid grey;" alt="Reply to sender" width="18" height="18" />
                                                    &nbsp;<asp:Label ID="Label6" Text="Forward" runat="server" /></asp:LinkButton></span></div></td><td class='print' width="15px" style='text-align: center' valign='middle'>
                                        | </td><td class='print' id="Td1" width="15%" runat="server" style='cursor: hand; border-style: solid;
                                        border-width: 0px;' valign='middle' title='Selected Mail(s) Move To Folder'>
                                        <div>
                                            <span>
                                                <img src="../../images/Closed.ico" id="img4" runat="server" alt="Reply to sender"
                                                    width="25" height="25" />
                                                &nbsp;<asp:Label ID="Lab7" Text="Move To " Font-Bold="true" runat="server" />
                                                <asp:DropDownList ID="ddlMoved" runat="server" Width="80px" Height="20px" Enabled="false"
                                                    BackColor="Gray" OnSelectedIndexChanged="ddlMoved_OnSelectedIndexChanged" AutoPostBack="true">
                                                </asp:DropDownList>
                                            </span>
                                        </div>
                                    </td>
                                    <td class='print' width="15px" id="tdCls0" style='text-align: center' valign='middle'>
                                        | </td><td class="print" width="30%" style="text-align: center;">
                                        <div>
                                            <span>
                                                <asp:Label ID="lblSubjectSearch" Text="Search " Font-Bold="true" runat="server"></asp:Label><asp:TextBox
                                                    ID="txtboxSearch" runat="server" Width="120" Enabled="false" Height="100%"></asp:TextBox><asp:ImageButton
                                                        ID="imgSearch" CssClass="imgBtnSrch" runat="server" Width="20" Height="20" OnClick="imgSearch_Click"
                                                        ImageUrl="../../images/Search.png" />
                                            </span>
                                        </div>
                                    </td>
                                    <td class='print' width="15px" id="td4" style='text-align: center' valign='middle'>
                                        | </td><td class="print" style="width: 20%; text-align: left">
                                        <div id="tdDate" style="margin-left: 15px">
                                            <asp:DropDownList ID="ddlMon" OnSelectedIndexChanged="ddlMon_OnSelectedIndex" Width="80px"
                                                Height="20px" AutoPostBack="true" Style="background: #E2E1E0;"
                                                CssClass="DropDownList" runat="server">
                                                <asp:ListItem Text="January" Value="1"></asp:ListItem><asp:ListItem Text="February" Value="2"></asp:ListItem><asp:ListItem Text="March" Value="3"></asp:ListItem><asp:ListItem Text="April" Value="4"></asp:ListItem><asp:ListItem Text="May" Value="5"></asp:ListItem><asp:ListItem Text="June" Value="6"></asp:ListItem><asp:ListItem Text="July" Value="7"></asp:ListItem><asp:ListItem Text="August" Value="8"></asp:ListItem><asp:ListItem Text="September" Value="9"></asp:ListItem><asp:ListItem Text="October" Value="10"></asp:ListItem><asp:ListItem Text="November" Value="11"></asp:ListItem><asp:ListItem Text="December" Value="12"></asp:ListItem></asp:DropDownList>&nbsp;&nbsp; <asp:DropDownList ID="ddlYr" AutoPostBack="true" OnSelectedIndexChanged="ddlYr_OnSelectedIndex"
                                                Width="60px" Style="background: #E2E1E0;" CssClass="DropDownList"
                                                Height="20px" runat="server">
                                            </asp:DropDownList>
                                        </div>
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </asp:Panel>
                    <table id="divInboxList" runat="server" style="width: 98%; min-height:400px; height:auto; max-height:95%;">
                        <tr>
                            <td height="60%" valign="top" class="gvGrid" style="background-color: White; padding: 0 1% 2% 1%;">
                                <asp:GridView ID="gvInbox" runat="server" AutoGenerateColumns="False" OnRowDataBound="gvInbox_RowDataBound"
                                    Width="98%" Height="95%" HeaderStyle-CssClass="Hprint" EmptyDataRowStyle-Font-Bold="true"
                                    GridLines="None" OnRowCommand="gvInbox_RowCommand" AllowPaging="True" PageSize="15"
                                    HeaderStyle-BackColor="#ededea" CssClass="mGrid" HeaderStyle-HorizontalAlign="Left"
                                    OnPageIndexChanging="gvInbox_OnPageIndexChanging" PagerStyle-CssClass="pgr" EmptyDataText="No Mail(s)...">
                                    <HeaderStyle BorderWidth="1" />
                                    <RowStyle Height="20px" />
                                    <PagerSettings Mode="NumericFirstLast" Position="Bottom" Pagebuttoncount="10" LastPageText="Last" FirstPageText="First" />
                                    <Columns>
                                        <asp:TemplateField HeaderStyle-Width="1%" ItemStyle-HorizontalAlign="center">
                                            <HeaderTemplate>
                                                <asp:CheckBox ID="cbSelectAll" runat="server" AutoPostBack="true" OnCheckedChanged="cbSelectAll_OnCheckedChanged"
                                                    Style="margin: 2px" />
                                            </HeaderTemplate>
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkId" runat="server" AutoPostBack="true" OnCheckedChanged="chkId_OnCheckedChanged"
                                                    Style="margin: 2px" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField ItemStyle-HorizontalAlign="Left" ItemStyle-Width="35%" HeaderText="From"
                                            HeaderStyle-Width="35%" ItemStyle-CssClass="print" SortExpression="From_Name"
                                            HeaderStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblMail_From" runat="server" Text='<% #Eval("From_Name") %>'
                                                    Visible="false" />
                                                <asp:LinkButton ID="lnk_MailFrom" ForeColor="Black" Font-Underline="false" runat="server" Text='<% #Eval("From_Name") %>'
                                                    CommandArgument='<%# Eval("Trans_sl_No") %>' CommandName="ViewMail" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField ItemStyle-HorizontalAlign="Left" ItemStyle-Width="45%" HeaderText="Subject"
                                            HeaderStyle-Width="45%" ItemStyle-CssClass="print" SortExpression="Mail_Subject"
                                            HeaderStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblMail_subject" runat="server" Text='<% #Eval("Mail_subject") %>'
                                                    Visible="false" />
                                                <asp:LinkButton ID="lnk_MailSub" runat="server" Text='<% #Eval("Mail_subject") %>'
                                                    CommandArgument='<%# Eval("Trans_sl_No") %>' CommandName="ViewMail" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField ItemStyle-HorizontalAlign="Left" ItemStyle-Width="17%" HeaderText="Date"
                                            HeaderStyle-Width="17%" ItemStyle-CssClass="print" SortExpression="Mail_Sent_Time"
                                            HeaderStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblMail_Date" runat="server" Text='<% #Eval("Mail_Sent_Time") %>'
                                                    Visible="false" />
                                                <asp:LinkButton ID="lnk_MailDate" ForeColor="Black" Font-Underline="false" runat="server" Text='<% #Eval("Mail_Sent_Time") %>'
                                                    CommandArgument='<%# Eval("Trans_sl_No") %>' CommandName="ViewMail" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderImageUrl="~/Images/Attachment.gif" HeaderStyle-Width="20%"
                                            ItemStyle-Width="3%">
                                            <ItemTemplate>
                                                <asp:Image ID="imgAttach" runat="server" ImageUrl="~/Images/Attachment.gif" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblView" Visible="false" runat="server" Text='<% #Eval("Mail_Attachement") %>'></asp:Label></ItemTemplate></asp:TemplateField><asp:BoundField DataField="Trans_sl_No" ItemStyle-HorizontalAlign="Left" HeaderStyle-Width='30%'
                                            Visible="false" ItemStyle-CssClass="print" />
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblslNo" runat="server" Visible="false" Text='<% #Eval("Trans_sl_No") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:HiddenField ID="hdnslNo" runat="server" Value='<% #Eval("Trans_sl_No") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                    <PagerStyle HorizontalAlign="Right" CssClass="GridPager" />
                                    <FooterStyle BackColor="#DDEEFF" />
                                    <EmptyDataRowStyle Font-Size="9pt" ForeColor="Red" Font-Names="Verdana" />
                                </asp:GridView>
                            </td>
                        </tr>
                    </table>
                    <asp:Panel ID="pnlViewMail" runat="server" Width="98%" Style="background-color: lightgray; padding-bottom: 2%;">
                        <table id="Table1" style="width: 100%; margin: 0px; min-height:400px; height:auto; max-height:95%;">
                            <tr>
                                <td height="50%" valign="top" style="padding: 0 1% 2% 1%;">
                                    <asp:GridView ID="grdView" runat="server" AutoGenerateColumns="False" OnRowDataBound="grdView_RowDataBound"
                                        HeaderStyle-CssClass="Hprint" EmptyDataRowStyle-Font-Bold="true" AllowPaging="True"
                                        OnRowCommand="grdView_RowCommand" PageSize="15" HeaderStyle-BackColor="#ededea"
                                        CssClass="" OnPageIndexChanging="grdView_PageIndexChanging" HeaderStyle-HorizontalAlign="Left"
                                        PagerStyle-CssClass="pgr" EmptyDataText="No Mail(s)..." GridLines="None">
                                        <HeaderStyle BorderWidth="1" />
                                        <PagerSettings Mode="NumericFirstLast" Position="Bottom" Pagebuttoncount="10" LastPageText="Last" FirstPageText="First" />
                                        <Columns>
                                            <asp:TemplateField HeaderStyle-Width='1%' ItemStyle-HorizontalAlign="center" HeaderStyle-HorizontalAlign="Left">
                                                <HeaderTemplate>
                                                    <asp:CheckBox ID="cbSelectAll" runat="server" AutoPostBack="true" OnCheckedChanged="grdViewcbSelectAll_OnCheckedChanged"
                                                        Style="margin: 2px" />
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="chkId" runat="server" AutoPostBack="true" OnCheckedChanged="grdViewchkId_OnCheckedChanged"
                                                        Style="margin: 2px" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="From" HeaderStyle-Width='35%'
                                                ItemStyle-CssClass="print" SortExpression="From_Name" HeaderStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblMail_From" runat="server" Text='<% #Eval("From_Name") %>'
                                                        Visible="false" />
                                                    <asp:LinkButton ID="lnk_ViewMailFrom" Font-Underline="false" ForeColor="Black" runat="server" Text='<% #Eval("From_Name") %>'
                                                        CommandArgument='<%# Eval("Trans_sl_No") %>' CommandName="ViewMail" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="Subject" HeaderStyle-Width='45%'
                                                ItemStyle-CssClass="print" SortExpression="Mail_Subject" HeaderStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblMail_subject" runat="server" Text='<% #Eval("Mail_subject") %>'
                                                        Visible="false" />
                                                    <asp:LinkButton ID="lnk_MailSub" runat="server" Text='<% #Eval("Mail_subject") %>'
                                                        CommandArgument='<%# Eval("Trans_sl_No") %>' CommandName="ViewMail" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="Date" HeaderStyle-Width='17%'
                                                ItemStyle-CssClass="print" SortExpression="Mail_Sent_Time" HeaderStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblMail_Date" runat="server" Text='<% #Eval("Mail_Sent_Time") %>'
                                                        Visible="false" />
                                                    <asp:LinkButton ID="lnk_ViewMailDate" ForeColor="Black" Font-Underline="false" runat="server" Text='<% #Eval("Mail_Sent_Time") %>'
                                                        CommandArgument='<%# Eval("Trans_sl_No") %>' CommandName="ViewMail" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderImageUrl="~/Images/Attachment.gif" HeaderStyle-Width="3%" HeaderStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:Image ID="imgAttach" runat="server" ImageUrl="~/Images/Attachment.gif" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Trans_sl_No" ItemStyle-HorizontalAlign="Left" HeaderStyle-Width='30%'
                                                Visible="false" ItemStyle-CssClass="print" HeaderStyle-HorizontalAlign="Left" />
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblslNo" runat="server" Visible="false" Text='<% #Eval("Trans_sl_No") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:HiddenField ID="hdnslNo" runat="server" Value='<% #Eval("Trans_sl_No") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                        <PagerStyle HorizontalAlign="Right" CssClass="GridPager" />
                                        <FooterStyle BackColor="#DDEEFF" />
                                        <EmptyDataRowStyle Font-Size="9pt" ForeColor="Red" Font-Names="Verdana" />
                                    </asp:GridView>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                    <asp:Panel ID="pnlSent" runat="server" Width="98%" Style="height: 70%; background-color: wheat;">
                        <table id="Table2" style="border-top-width: thick; border-top-color: White; width: 98%;
                            margin-left: 1%; height: auto; min-height:400px; max-height:95%;">
                            <tr align="left">
                                <td valign="top" style="padding: 0 1% 2% 1%;">
                                    <asp:GridView ID="grdSent" runat="server" AutoGenerateColumns="False" OnRowDataBound="grdSent_RowDataBound"
                                        HeaderStyle-CssClass="Hprint" EmptyDataRowStyle-Font-Bold="true" AllowPaging="True"
                                        Width="100%" OnRowCommand="grdSent_RowCommand" PageSize="15" CssClass="mGrid"
                                        HeaderStyle-BackColor=" #ededea" HeaderStyle-HorizontalAlign="Left" EmptyDataText="No Mail(s)..."
                                        PagerStyle-CssClass="pgr" HeaderStyle-Font-Size="7pt" HeaderStyle-Font-Names="Verdana"
                                        OnPageIndexChanging="grdSent_PageIndexChanging" GridLines="None">
                                        <HeaderStyle BorderWidth="1" />
                                        <PagerStyle CssClass="pgr" Font-Size="6pt" />
                                        <PagerSettings Mode="NumericFirstLast" Position="Bottom" Pagebuttoncount="10" LastPageText="Last" FirstPageText="First" />
                                        <Columns>
                                            <asp:TemplateField HeaderStyle-Width='1%' ItemStyle-HorizontalAlign="center">
                                                <HeaderTemplate>
                                                    <asp:CheckBox ID="cbSelectAll" runat="server" AutoPostBack="true" OnCheckedChanged="grdcbSelectAll_OnCheckedChanged"
                                                        Style="margin: 2px" />
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="chkId" runat="server" AutoPostBack="true" OnCheckedChanged="grdchkId_OnCheckedChanged"
                                                        Style="margin: 2px" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField ItemStyle-HorizontalAlign="Left"
                                                HeaderText="To" HeaderStyle-Width="35%" ItemStyle-Width="35%" ItemStyle-CssClass="print"
                                                SortExpression="Mail_Sf_Name" HeaderStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblSF_Code" runat="server" Text='<%# Eval("Mail_Sf_Name") %>'
                                                        Visible="false" />
                                                    <asp:LinkButton ID="lnk_SentMailTo" Font-Underline="false" ForeColor="Black" runat="server" Text='<% #Eval("To_SFName") %>'
                                                        CommandArgument='<%# Eval("Trans_sl_No") %>' CommandName="ViewMail" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField ItemStyle-HorizontalAlign="Left"
                                                HeaderText="Subject" HeaderStyle-Width="45%" ItemStyle-Width="45%" ItemStyle-CssClass="print"
                                                SortExpression="Mail_Subject" HeaderStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblMail_subject" runat="server" Text='<% #Eval("Mail_subject") %>'
                                                        Visible="false" />
                                                    <asp:LinkButton ID="lnk_MailSub" runat="server" Text='<% #Eval("Mail_subject") %>'
                                                        CommandArgument='<%# Eval("Trans_sl_No") %>' CommandName="ViewMail" />
                                                </ItemTemplate>
                                            </asp:TemplateField> 
                                            <asp:TemplateField ItemStyle-HorizontalAlign="Left"
                                                HeaderText="Date" HeaderStyle-Width="17%" ItemStyle-Width="17%" ItemStyle-CssClass="print"
                                                SortExpression="Mail_Sent_Time" HeaderStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblMail_Date" runat="server" Text='<% #Eval("Mail_Sent_Time") %>'
                                                        Visible="false" />
                                                    <asp:LinkButton ID="lnk_SentMailDate" Font-Underline="false" ForeColor="Black" runat="server" Text='<% #Eval("Mail_Sent_Time") %>'
                                                        CommandArgument='<%# Eval("Trans_sl_No") %>' CommandName="ViewMail" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderImageUrl="~/Images/Attachment.gif" HeaderStyle-Width="3%"
                                                ItemStyle-Width="3%" HeaderStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:Image ID="imgAttach" runat="server" ImageUrl="~/Images/Attachment.gif" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblslNo" runat="server" Visible="false" Text='<% #Eval("Trans_sl_No") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Trans_sl_No" ItemStyle-HorizontalAlign="Left" HeaderStyle-Width="30%"
                                                Visible="false" ItemStyle-CssClass="print" />
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:HiddenField ID="hdnslNo" runat="server" Value='<% #Eval("Trans_sl_No") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                        <PagerStyle HorizontalAlign="Right" CssClass="GridPager" />
                                        <FooterStyle BackColor="#DDEEFF" />
                                        <EmptyDataRowStyle Font-Size="9pt" ForeColor="Red" Font-Names="Verdana" />
                                    </asp:GridView>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                    <asp:Panel ID="pnlFolder" runat="server" Width="100%" Style="margin-left: 0px;">
                        <table id="Table4" style="border-top-style: solid; border-top-width: thick; border-top-color: White;
                            background-color: lightcyan; width: 98%; padding-left: 4px; min-height:400px; height:auto; max-height:95%;">
                            <tr>
                                <td height="50%" valign="top" style="padding: 0 1% 2% 1%;">
                                    <asp:GridView ID="grdFolder" runat="server" AutoGenerateColumns="False" OnRowDataBound="grdFolder_RowDataBound"
                                        Width="100%" height="98%" HeaderStyle-CssClass="Hprint" EmptyDataRowStyle-Font-Bold="true"
                                        OnRowCommand="grdFolder_RowCommand" AllowPaging="True" PageSize="20" HeaderStyle-BackColor="#ededea"
                                        OnPageIndexChanging="grdFolder_PageIndexChanging" HeaderStyle-HorizontalAlign="Left"
                                        EmptyDataText="No Mail(s)..." GridLines="None">
                                        <HeaderStyle BorderWidth="1" />
                                        <PagerSettings Mode="NumericFirstLast" Position="Bottom" Pagebuttoncount="10" LastPageText="Last" FirstPageText="First" />
                                        <Columns>
                                            <asp:TemplateField HeaderStyle-Width='1%' HeaderStyle-VerticalAlign="Middle" ItemStyle-HorizontalAlign="center">
                                                <HeaderTemplate>
                                                    <asp:CheckBox ID="cbSelectAll" runat="server" AutoPostBack="true" OnCheckedChanged="grdFoldercbSelected_OnCheckedChanged" />
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="chkId" AutoPostBack="true" runat="server" OnCheckedChanged="grdFoldercbChkId_OnCheckedChanged" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField ItemStyle-HorizontalAlign="Left"
                                                HeaderText="From" HeaderStyle-Width="35%" ItemStyle-Width="35%" ItemStyle-CssClass="print"
                                                SortExpression="From_Name" HeaderStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblSF_Code" runat="server" Text='<%# Eval("From_Name") %>'
                                                        Visible="false" />
                                                    <asp:LinkButton ID="lnk_SentMailTo" Font-Underline="false" ForeColor="Black" runat="server" Text='<% #Eval("From_Name") %>'
                                                        CommandArgument='<%# Eval("Trans_sl_No") %>' CommandName="ViewMail" />
                                                </ItemTemplate>
                                            </asp:TemplateField>                                          
                                            <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="Subject" HeaderStyle-Width='45%'
                                                ItemStyle-CssClass="print" SortExpression="Mail_Subject" HeaderStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblMail_subject" runat="server" Text='<% #Eval("Mail_subject") %>'
                                                        Visible="false" />
                                                    <asp:LinkButton ID="lnk_MailSub" runat="server" Text='<% #Eval("Mail_subject") %>'
                                                        CommandArgument='<%# Eval("Trans_sl_No") %>' CommandName="ViewMail" />
                                                </ItemTemplate>
                                            </asp:TemplateField>  
                                            <asp:TemplateField ItemStyle-HorizontalAlign="Left"
                                                HeaderText="Date" HeaderStyle-Width="17%" ItemStyle-Width="17%" ItemStyle-CssClass="print"
                                                SortExpression="Mail_Sent_Time" HeaderStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblMail_Date" runat="server" Text='<% #Eval("Mail_Sent_Time") %>'
                                                        Visible="false" />
                                                    <asp:LinkButton ID="lnk_SentMailDate" Font-Underline="false" ForeColor="Black" runat="server" Text='<% #Eval("Mail_Sent_Time") %>'
                                                        CommandArgument='<%# Eval("Trans_sl_No") %>' CommandName="ViewMail" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderStyle-HorizontalAlign="Left" HeaderStyle-Width="3%" HeaderImageUrl="~/Images/Attachment.gif">
                                                <ItemTemplate>
                                                    <asp:Image ID="imgAttach" runat="server" ImageUrl="~/Images/Attachment.gif" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Trans_sl_No" ItemStyle-HorizontalAlign="Left" HeaderStyle-Width='30%'
                                                Visible="false" ItemStyle-CssClass="print" />
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblslNo" runat="server" Visible="false" Text='<% #Eval("Trans_sl_No") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:HiddenField ID="hdnslNo" runat="server" Value='<% #Eval("Trans_sl_No") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                        <PagerStyle HorizontalAlign="Right" CssClass="GridPager" />
                                        <%--<PagerStyle Font-Names="Verdana" ForeColor="Black" VerticalAlign="Bottom" BackColor="AliceBlue" BorderColor="Black"
                                            BorderStyle="Solid" BorderWidth="1" Font-Size="Large" CssClass="GridPager" />--%>
                                        <FooterStyle BackColor="#DDEEFF" />
                                        <EmptyDataRowStyle Font-Size="9pt" ForeColor="Red" Font-Names="Verdana" />
                                    </asp:GridView>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                    <asp:Panel ID="pnlCompose" runat="server" Style="width: 98%;">
                        <div class="DcrDispHPadFix" style="border-width: 0px; margin: 0px; width: 100%; border-style: solid;
                            padding: 5px 1% 5px 1%; border-color: #f7fff8;">
                            <table align="Center">
                                <tr style="background-color: lightseablue;">
                                    <td class='print' nowrap style="cursor: hand; border-style: solid; border-width: 0px;
                                        width: 18%; height: 18px; text-align: center;" valign='middle' title='Clear a New Mail'>
                                        <div runat="server" id="div1" visible="true">
                                            <span>
                                                <asp:LinkButton ID="lnkClear" CssClass="btn btn-primary btn-xs" Text="" Font-Underline="false"
                                                    Font-Bold="true" ForeColor="black" runat="server" OnClick="lnkClear_Click">
                                                    <img src="../../images/Writemail.ico" id="img6" runat="server" alt="Clear All" width="18" height="18" />
                                                    &nbsp;<asp:Label ID="Label10" ForeColor="White" Text="Clear All" runat="server" />
                                                
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                </asp:LinkButton></span></div></td><td class='print' style="width: 10px; text-align: center; height: 18px;" valign='middle'>
                                        | </td><td nowrap style="border-style: solid; text-align:center; border-width: 0px; width: 18%; height: 18px;"
                                        title='Send a Composed Mail'>                                        
                                        <div runat="server" id="divBtnSend" visible="true">
                                            <span>
                                                <asp:LinkButton ID="ImgBtnSend" CssClass="btn btn-primary btn-xs" Text="" Font-Underline="false"
                                                    Font-Bold="true" ForeColor="black" runat="server" OnClientClick="return valid()" OnClick="lnkBtnSend_Click">
                                                    <img src="../../images/sendicon.gif" id="img5" runat="server" alt="Send Mail" width="18" height="18" />
                                                    &nbsp;<asp:Label ID="Label9" ForeColor="White" Text="Send" runat="server" />
                                                
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                </asp:LinkButton></span></div></td><td class='print' nowrap style="width: 20px; text-align: center; height: 18px;" valign='middle'>
                                        | </td><td class='print' nowrap style="cursor: hand; border-style: solid; border-width: 0px; text-align:center;
                                        width: 20%; height: 18px;" valign='middle' title='Add/Remove Cc'>
                                        <div runat="server" id="div3" visible="true">
                                            <span>
                                                <asp:LinkButton ID="LinkButton3" CssClass="btn btn-primary btn-xs" Text="" Font-Underline="false"
                                                    Font-Bold="true" ForeColor="black" runat="server" OnClick="lnkRemoveCC_Click">
                                                    <img src="../../images/CcIconNew.jpg" id="img7" runat="server" alt="Add/Remove CC" width="18" height="18" />
                                                    &nbsp;<asp:Label ID="lnkRemoveCC" ForeColor="White" Text="Remove CC" runat="server" />
                                                
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                </asp:LinkButton></span></div></td><td class='print' nowrap style="width: 20px; text-align: center; height: 18px;" valign='middle'>
                                        | </td><td class='print' nowrap style="cursor: hand; border-style: solid; border-width: 0px;
                                        width: 20%; height: 18px; text-align:center;" valign='middle' title='Add/Remove Bcc'>
                                        <div runat="server" id="div4" visible="true">
                                            <span>
                                                <asp:LinkButton ID="LinkButton4" CssClass="btn btn-primary btn-xs" Text="" Font-Underline="false"
                                                    Font-Bold="true" ForeColor="black" runat="server" OnClick="imgRemoveBCC_Click">
                                                    <img src="../../images/CcIconNew.jpg" id="img8" runat="server" alt="Add/Remove BCC" width="18" height="18" />
                                                    &nbsp;<asp:Label ID="imgRemoveBCC" ForeColor="White" Text="Remove BCC" runat="server" />
                                                
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                </asp:LinkButton></span></div></td><td class='print' nowrap style="width: 20px; text-align: center; height: 18px;" valign='middle'>
                                        | </td><td class='print' style="width: 20%; height: 18px; text-align:center;">
                                        <div runat="server" id="div5" visible="true">
                                            <span>
                                                <asp:LinkButton ID="btnMsgDiscard" CssClass="btn btn-primary btn-xs" Text="" Font-Underline="false"
                                                    Font-Bold="true" ForeColor="black" runat="server" OnClick="btnMsgDiscard_Click">
                                                    <img src="../../images/transparent.ico" id="img9" runat="server" alt="Discard Message" width="18" height="18" />
                                                    &nbsp;<asp:Label ID="Label11" ForeColor="White" Text="Discard Message" runat="server" />
                                                
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                </asp:LinkButton></span></div></td></tr><tr>
                                    <td colspan="5">
                                        <table border="0" style="margin-top:5px;" cellpadding="0" width="90%" cellspacing="0">
                                            <tr>
                                                <td style="background-color: wheat; text-align: right;">
                                                    <img src="../../Images/Attachment.gif" alt="Attachment" />
                                                </td>
                                                <td style="background-color: wheat; text-align: left;" nowrap>
                                                    <asp:Label ID="Label8" Text="Attach Files Here :" Font-Bold="true" ForeColor="DarkBlue"
                                                        runat="server" />
                                                </td>
                                                <td colspan="3" style="background-color: wheat; text-align: left;">
                                                    <asp:GridView ID="grdAttchmentFiles" runat="server" ShowFooter="true" AutoGenerateColumns="false"
                                                        GridLines="None" OnRowCreated="grdAttchmentFiles_RowCreated">
                                                        <Columns>
                                                            <%--<asp:BoundField DataField="RowNumber" HeaderText="S.No" />--%>
                                                            <%--<asp:TemplateField  HeaderText="Header 3">  
                                                            <ItemTemplate>  
                                                                <asp:Label ID="lblUpldFiles" runat="server" />
                                                            </ItemTemplate>  
                                                            </asp:TemplateField>--%>
                                                            <asp:TemplateField>
                                                                <ItemTemplate>
                                                                    <asp:FileUpload ID="upldFiles" runat="server" />
                                                                    <asp:Label ID="lblFileAttach" Text='<%# Eval("Original_Name") %>' Visible="false"
                                                                        runat="server" />
                                                                    <asp:HiddenField ID="hdnAttachFile" Value='<%# Eval("New_File_Name") %>' runat="server" />
                                                                </ItemTemplate>
                                                                <FooterStyle HorizontalAlign="Right" />
                                                                <FooterTemplate>
                                                                    <asp:Button ID="btnNewFile" runat="server" Text="More Files" OnClick="btnNewFile_Click" />
                                                                </FooterTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField>
                                                                <ItemTemplate>
                                                                    <asp:LinkButton ID="lnkRemoveAttach" runat="server" OnClick="lnkRemoveAttach_Click">Remove
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                                    </asp:LinkButton></ItemTemplate></asp:TemplateField></Columns></asp:GridView></td></tr></table></td></tr></table></div><asp:UpdatePanel ID="updPanelCompose" runat="server" UpdateMode="Conditional">
                            <ContentTemplate>
                                <div style="border-width: 2px; border-style: solid; border-color: White; padding-left: 3%;"
                                    class="DcrDispHPadFix">
                                    <table width="100%" align="center">
                                        <tr>
                                            <td class="print">
                                                To &nbsp; &nbsp; &nbsp; &nbsp; </td><td align="right">
                                                : </td><td width="65px">
                                                <asp:TextBox ID="txtAddr" runat="server" ReadOnly="true" Width="300px" CssClass="TextBox"
                                                    Height="15px"></asp:TextBox></td><td>
                                                <asp:Panel ID="lblAddr" runat="server" Width="100%">
                                                    <span class='itemImage1'>
                                                        <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                                            <ContentTemplate>
                                                                <table>
                                                                    <tr>
                                                                        <td>
                                                                            <asp:Button ID="imgAddressBook" runat="server" Height="20px" Width="24px" UseSubmitBehavior="false"
                                                                                Style="background-image: url(../../images/Address_Book_Icon.gif); border: 0"
                                                                                OnClick="imgAddressBook_Click" />
                                                                            </span>
                                                                        </td>
                                                                        <td style="width:100%;margin-right:40px;margin-top:0px">
                                                                            <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel3">
                                                                                <ProgressTemplate>
                                                                                   <img id="Img22" alt="" src="~/Images/loading/loading19.gif" style="height:20px;margin-top:0px"  runat="server" /><span
                                                                                        style="font-family: Verdana; color: Green; font-weight: bold;">Please Wait....</span></ProgressTemplate></asp:UpdateProgress></td></tr></table></ContentTemplate></asp:UpdatePanel></asp:Panel></td><td width="50%">
                                            </td>
                                        </tr>
                                        <tr id="TrCC" runat="server">
                                            <td class="print">
                                                Cc </td><td align="Right">
                                                : </td><td>
                                                <asp:TextBox ID="txtAddr1" ReadOnly="true" runat="server" Width="300px" CssClass="TextBox"
                                                    Height="15px"></asp:TextBox></td><td>
                                                <asp:Panel ID="lblAddr2" runat="server" Width="50px">
                                                    <span class='itemImage1'>
                                                        <asp:Button ID="imgComposeCC" runat="server" Height="20px" Width="24px" UseSubmitBehavior="false"
                                                            Style="background-image: url(../../images/Address_Book_Icon.gif); border: 0"
                                                            OnClick="imgComposeCC_Click" />
                                                    </span>
                                                </asp:Panel>
                                            </td>
                                            <td width="50%">
                                            </td>
                                        </tr>
                                        <tr id="TrBCC" runat="server">
                                            <td class="print">
                                                Bcc </td><td align="Right">
                                                : </td><td>
                                                <asp:TextBox ID="txtAddr2" ReadOnly="true" runat="server" Width="300px" CssClass="TextBox"
                                                    Height="15px"></asp:TextBox></td><td>
                                                <asp:Panel ID="lblAddr3" runat="server" Width="150px">
                                                    <span class='itemImage1'>
                                                        <asp:Button ID="imgComposeBCC" runat="server" Height="20px" Width="24px" UseSubmitBehavior="false"
                                                            Style="background-image: url(../../images/Address_Book_Icon.gif); border: 0"
                                                            OnClick="imgComposeBCC_Click" />
                                                    </span>
                                                </asp:Panel>
                                            </td>
                                            <td width="50%">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="print">
                                                Subject </td><td align="Right">
                                                : </td><td>
                                                <asp:TextBox ID="txtSub" runat="server" MaxLength="1000" Width="300px" Height="15px"></asp:TextBox></td><td colspan="2">
                                                <div id="divAttach" style="display:none;">
                                                    <asp:Image ID="imgAtt" ImageUrl="~/images/Attachment.gif" runat="server" /><asp:Label
                                                        ID="lblFileName" runat="server" Text=""></asp:Label><asp:Label ID="lblAttachment"
                                                            runat="server"></asp:Label><asp:LinkButton CssClass="print" SkinID="dfs" ID="lbFileDel"
                                                                runat="server" Text="Remove"></asp:LinkButton></div><asp:HiddenField ID="hidAttPath" runat="server" />
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                            </ContentTemplate>
                            <Triggers>
                                <asp:AsyncPostBackTrigger ControlID="btnaddressclose" EventName="Click" />
                            </Triggers>
                        </asp:UpdatePanel>
                        <table width="100%" align="left">
                            <tr>
                                <td colspan="2" style="background-color: White;">
                                    <div align="center" style="margin-top: 10px;">
                                        <asp:TextBox ID="txtMsg" Style="border: 1px solid;" SkinID="txtArea" onDrag="return true;"
                                            onDrop="return true;" name="excel_data" TextMode="MultiLine" BorderWidth="1"
                                            onpaste="return LimtCharacters(this,5000,'lblCount')" MaxLength="5000" Height="330px"
                                            Width="95%" runat="server" onKeyDown="return LimtCharacters(this,5000,'lblCount')">
                                        </asp:TextBox></div><div class="container-fluid" style="width: 80%; height: 15px; margin-top: 10px;"
                                        align="left">
                                        <div class="row">
                                            <div class="col-xs-4" align="right">
                                                <asp:Label ID="Label1" Font-Bold="true" Text="Insert Image to Above" runat="server" />
                                            </div>
                                            <div class="col-xs-3" align="left">
                                                <asp:FileUpload ID="fileUpld" runat="server" />
                                            </div>
                                            <div class="col-xs-4" align="left">
                                                <asp:Button Text="Add Image" ID="btnAddImg" runat="server" OnClick="btnAddImg_Click" />
                                            </div>
                                        </div>
                                    </div>
                                    <br />
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>
            </tr>
        </table>
    </div>
    <asp:UpdatePanel ID="updPnlAddress" runat="server">
        <ContentTemplate>
            <asp:Panel ID="pnlpopup" runat="server" BackColor="AliceBlue" Height="480px" MinWidth="700px" Width="70%"
                Style="left: 19%; top: 10%; position: absolute;" BorderStyle="Solid" BorderWidth="1">
                <div style="border-collapse: collapse; width: 100%;" class="HeaderPrint">
                    <table border='0' style='border-collapse: collapse; width: 100%; height: 100%'>
                        <tr>
                            <td class='print Header' style='width: 100%'>
                                &nbsp;<span class='itemImage1'> <img alt='Address Book' src="../../Images/Address_Book_Icon.gif" /></span>Address
                                Book </td><td class='print Header'>
                                <asp:Button ID="btnaddressclose" runat="server" Style="text-align: left" Height="20px"
                                    BackColor="Yellow" Font-Bold="true" Text="X" UseSubmitBehavior="false" OnClick="imgAddressClose_Click" />
                            </td>
                        </tr>
                    </table>
                </div>
                <table align="center">
                    <tr align="center">
                        <td align="right">
                            <asp:Label ID="lblSearch" CssClass="Hprint" runat="server" Text="Search By" ForeColor="Navy"
                                Font-Bold="true"></asp:Label></td><td align="left">
                            <asp:RadioButtonList ID="rdoadr" runat="server" CssClass="Hprint" Height="25px" RepeatDirection="Horizontal"
                                AutoPostBack="true" OnSelectedIndexChanged="rdoadr_SelectedIndexChanged">
                                <asp:ListItem Value="0" Text="Designation" Selected="True"></asp:ListItem><asp:ListItem Value="1" Text="Field Force"></asp:ListItem><asp:ListItem Value="2" Text="State Name"></asp:ListItem></asp:RadioButtonList></td></tr></table><table border="0" class="Hprint">
                    <tr>
                        <td valign="top" align="left">
                            <asp:Label ID="Label3" runat="server" Text="Designation" ForeColor="Navy" Font-Bold="true"></asp:Label><asp:CheckBox
                                ID="chkLevelAll" runat="server" Style="margin-left: 20px" Text="All" AutoPostBack="true"
                                OnCheckedChanged="chkLevelAll_CheckedChanged" />
                        </td>
                        <td>
                            <asp:CheckBox ID="chkMR" AutoPostBack="true" Visible="false" Text="MR" OnCheckedChanged="chkMR_OnCheckChanged"
                                runat="server" CellPadding="1" CellSpacing="1" RepeatDirection="Horizontal">
                            </asp:CheckBox>
                        </td>
                        <td align="left">
                            <asp:CheckBoxList ID="chkDesgn" AutoPostBack="true" OnSelectedIndexChanged="chkDesgn_OnSelectedIndexChanged"
                                runat="server" CellPadding="1" CellSpacing="1" RepeatDirection="Horizontal">
                            </asp:CheckBoxList>
                        </td>
                    </tr>
                </table>
                <table width="100%" class="Hprint">
                    <tr>
                        <td>
                            <asp:Label ID="lblFF" Visible="false" runat="server" Text="Field Force" CssClass="Hprint"
                                ForeColor="Navy" Font-Bold="true"></asp:Label>&nbsp; <asp:DropDownList ID="ddlFFType" Visible="false" runat="server" Style="margin-left: 30px"
                                AutoPostBack="true" OnSelectedIndexChanged="ddlFFType_SelectedIndexChanged" Width="15%">
                                <asp:ListItem Value="0" Text="---Select---" Enabled="false"></asp:ListItem>
                                <asp:ListItem Value="2" Text="Team" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="3" Text="Sub Division" Enabled="true" ></asp:ListItem></asp:DropDownList>
                                <asp:DropDownList ID="ddlAlpha" runat="server" AutoPostBack="true" Visible="false"
                                OnSelectedIndexChanged="ddlAlpha_SelectedIndexChanged" Width="6%">
                            </asp:DropDownList>
                            <asp:DropDownList ID="ddlFieldForce" Visible="false" runat="server" OnSelectedIndexChanged="ddlFieldForce_SelectedIndexChanged"
                                AutoPostBack="true" Width="40%">
                            </asp:DropDownList>
                            <asp:DropDownList ID="ddlSF" runat="server" Visible="false">
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr style="height: 10px">
                        <td>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lblSelectedCount" runat="server" Text="SelectedValue"></asp:Label></td></tr></table><table width="100%" class="Hprint">
                    <tr>
                        <td>
                            <asp:Label ID="lblStateName" Visible="false" runat="server" Text="State Name" CssClass="Hprint"
                                ForeColor="Navy" Font-Bold="true"></asp:Label>&nbsp; <asp:DropDownList ID="ddlState" Visible="false" runat="server" OnSelectedIndexChanged="ddlState_SelectedIndexChanged"
                                AutoPostBack="true" Width="40%">
                            </asp:DropDownList>                            
                        </td>
                    </tr>
                    <tr style="height: 10px">
                        <td>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="Label12" runat="server" Text="SelectedValue"></asp:Label></td></tr></table><table width="100%" style="width: 100%; height: 350px; margin-top: 5px" cellpadding="0"
                    cellspacing="0" class="Hprint">
                    <tr>
                        <td style="border-top-style: solid; border-width: thin" valign="top">
                            <div style="height: 350px; overflow: auto;">
                                <asp:CheckBoxList ID="chkFF" runat="server">
                                </asp:CheckBoxList>
                                <asp:GridView ID="gvFF" runat="server" AutoGenerateColumns="False" EmptyDataRowStyle-Font-Bold="true"
                                    GridLines="None" HeaderStyle-BackColor="#ededea" HeaderStyle-CssClass="Hprint"
                                    HeaderStyle-HorizontalAlign="Left" OnRowDataBound="grdFF_RowDataBound" Width="100%">
                                    <Columns>
                                        <asp:TemplateField HeaderStyle-Width="1%" ItemStyle-HorizontalAlign="center">
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkSf" runat="server" AutoPostBack="true" OnCheckedChanged="gvFF_OnCheckedChanged"
                                                    Style="margin: 2px" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderStyle-HorizontalAlign="Left" HeaderStyle-Width="230px" HeaderText="FieldForce Name">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSf_Name" runat="server" Text='<% #Eval("sf_name") %>' Width="230px"></asp:Label></ItemTemplate></asp:TemplateField><asp:TemplateField HeaderStyle-HorizontalAlign="Left" HeaderText="Designation">
                                            <ItemTemplate>
                                                <asp:Label ID="lblDesignation_Short_Name" runat="server" Text='<% #Eval("Designation_Short_Name") %>'
                                                    Width="60px"></asp:Label></ItemTemplate></asp:TemplateField><asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblsf_mail" runat="server" Text='<% #Eval("sf_mail") %>' Visible="false"></asp:Label></ItemTemplate></asp:TemplateField><asp:TemplateField HeaderStyle-HorizontalAlign="Left" HeaderText="HQ">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSf_HQ" runat="server" Text='<% #Eval("Sf_HQ") %>'></asp:Label></ItemTemplate></asp:TemplateField><asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblBackcolor" runat="server" Text='<% #Eval("des_color") %>' Visible="false"></asp:Label></ItemTemplate></asp:TemplateField><asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblsf_color" runat="server" Text='<% #Eval("sf_color") %>' Visible="false"></asp:Label></ItemTemplate></asp:TemplateField><asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblDesignation_Code" runat="server" Text='<% #Eval("Designation_Code") %>'
                                                    Visible="false"></asp:Label></ItemTemplate></asp:TemplateField><asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblsf_Code" Visible="false" runat="server" Text='<% #Eval("sf_Code") %>'></asp:Label></ItemTemplate></asp:TemplateField><asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblsf_Type" runat="server" Text='<% #Eval("sf_Type") %>' Visible="false"></asp:Label></ItemTemplate></asp:TemplateField><asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblState" runat="server" Text='<% #Eval("State_Code") %>' Visible="false"></asp:Label></ItemTemplate></asp:TemplateField>
                                                <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblsubdivision_code" runat="server" Text='<% #Eval("subdivision_code") %>' Visible="false"></asp:Label></ItemTemplate>
                                        </asp:TemplateField>
                                                </Columns><EmptyDataRowStyle Font-Names="Verdana" Font-Size="9pt" ForeColor="Red" />

                                </asp:GridView>
                            </div>
                        </td>
                    </tr>
                </table>
            </asp:Panel>
        </ContentTemplate>
    </asp:UpdatePanel>
    <asp:Panel runat="server" Visible="false" ID="pnlProfile_Img" BackColor="LightGray" Height="100px" Width="400px" 
        Style="left: 21%; top: 25%; position: absolute;" BorderStyle="Solid" BorderWidth="1">
        <div style="border-collapse: collapse; width: 100%; margin:5%; text-align:center;">            
            <asp:FileUpload ID="upldProfile_Img" runat="server" />
            <asp:Button Text="Update" ID="btnPhoto_Upld" CssClass="btn btn-sm btn-success" runat="server" OnClick="btnPhoto_Upld_Click" />
            <asp:Button ID="btnPhoto_Cncl" Text="Cancel" CssClass="btn btn-sm btn-warning" runat="server" OnClick="btnPhoto_Cncl_Click" />
        </div>
    </asp:Panel>
    <%--<asp:Panel ID="PnlAttachment" Visible="false" runat="server" BackColor="AliceBlue" Height="200px"
        Width="600px" Style="left: 21%; top: 45%; position: absolute;" BorderStyle="Solid"
        BorderWidth="1">
        <div style="border-collapse: collapse; width: 100%;" class="HeaderPrint">
            <table border='0' style='border-collapse: collapse; width: 100%; height: 100%'>
                <tr>
                    <td class='print Header' style='width: 100%'>
                        &nbsp;<span class='itemImage1'><img alt='Address Book' src="../../Images/Address_Book_Icon.gif" /></span>Address
                        Book
                    </td>
                    <td class='print Header'>
                        <asp:ImageButton ID="ImgAttachment" runat="server" ImageUrl="../../images/close.gif"
                            OnClick="ImgAttachment_Click" />
                    </td>
                </tr>
            </table>
        </div>
        <div style="border-collapse: collapse; width: 100%; margin-top: 20px">
            <table border='1' style='border-collapse: collapse; width: 100%; height: 100%'>
                <tr>
                    <td>
                        <asp:FileUpload ID="FileUpload1" runat="server" AllowMultiple="true" />
                    </td>
                </tr>
                <tr align="right">
                    <td>
                        <asp:Button ID="btnUpload" Text="Attachment" runat="server" OnClick="btn_Go" />
                    </td>
                </tr>
            </table>
        </div>
    </asp:Panel>--%>
    <asp:Panel ID="pnlViewInbox" runat="server" BackColor="Transparent" Height="60%"
        Width="82%" Style="padding: 4% 1.6% 2% 0%; font-size: 10pt; font-family: Verdana;
        float: right; position: relative;">
        <div style="border-collapse: collapse; width: 100%;" class="HeaderPrint">
            <table border='0' style='border-collapse: collapse; width: 100%; height: 100%'>
                <tr>
                    <td class='print Header' style='width: 100%'>
                        &nbsp;<span class='itemImage1'><img alt='Address Book' src="../../Images/Address_Book_Icon.gif" /></span> View Mail Details </td><td class='print Header'>
                        <asp:Button ID="btnimgViewMail" runat="server" Height="20px" Width="20px" Text="X"
                            UseSubmitBehavior="false" OnClick="imgViewMail_Click" />
                    </td>
                </tr>
            </table>
        </div>
        <div class="DcrDispHPadFix" style="border-width: 0px; width: 100%; padding-left: 10%;">
            <table width="100%" height="20px" id="Table3" align="Center" border="0" cellpadding="0"
                cellspacing="0">
                <tr>
                    <td class='print'>
                    </td>
                    <td class='print' id='td2' width="8%" style="cursor: hand; border-style: solid; border-width: 0px;"
                        valign='middle' title='Delete the Selected Mail(s)'>
                        <div id="divDelete" style="width:75px"  onclick='return MoveFlder(0)'>
                            <asp:LinkButton Style="background: url('../../images/transparent.ico') left center no-repeat;
                                text-decoration: none; padding: 0em 1.3em;" ID="imgbtnDeleteViewMail" Font-Names="Verdana"
                                ForeColor="#004000" Font-Size="10px" runat="server" OnClick="imgbtnDeleteViewMail_Click">&nbsp;&nbsp; Delete</asp:LinkButton></div></td><td class='print' width="3%" style='text-align: center' valign='middle'>
                        | </td><td class='print' id='td3' width="8%" style="border-style: solid; border-width: 0px;"
                        valign='middle' title='Reply to a Current Read Mail'>
                        <asp:LinkButton Style="cursor: hand; background: url('../../images/ReplyIcon.gif') left center no-repeat;
                            text-decoration: none; padding: 0em 1.3em;" ID="imgbtnReplyViewMail" Font-Names="Verdana"
                            ForeColor="#004000" Font-Size="10px" runat="server" OnClick="imgbtnReplyViewMail_Click">
                                                            &nbsp;&nbsp; Reply</asp:LinkButton></td><td class='print' width="3%" style='text-align: center' valign='middle'>
                        | </td><td id='td5' class='print' width="7%" nowrap style="cursor: hand; border-style: solid;
                        border-width: 0px;" valign='middle' title='Forward  To a Current Read Mail'>
                        <asp:LinkButton Style="cursor: hand; background: url('../../images/ForwardIcon_New.jpg') left center no-repeat;
                            text-decoration: none; padding: 0em 1.3em;" ID="imgbtnFwdViewMail" Font-Names="Verdana"
                            ForeColor="#004000" Font-Size="10px" runat="server" OnClick="imgbtnFwdViewMail_Click">
                                                            &nbsp;&nbsp;Forward</asp:LinkButton></td><td class='print' width="3%" style='text-align: center' valign='middle'>
                        | </td><td class='print' width="3%" id="td7" style='display: none; text-align: center' valign='middle'>
                        | </td><td class='print' style='cursor: hand; border-style: solid;  border-width: 0px;
                        width: 70px;' valign='middle' onclick='tkPrn()' id='Td8' title='Print Mail'>
                        <span class='itemImage' style="width: 70px">
                           <asp:LinkButton Style="cursor: hand; background: url('../../images/print.gif') left center no-repeat;
                            text-decoration: none; padding: 0em 1.3em;" ID="LinkButton1" Font-Names="Verdana"
                            ForeColor="#004000" Font-Size="10px" runat="server" OnClientClick="PrintGridData()" >
                                                            &nbsp;&nbsp; Print</asp:LinkButton></span></td><td class='print' id="td9" width="3%" style='display: none; text-align: center' valign='middle'>
                        | </td><td class='print' id="td10" width="5%" runat="server" nowrap style='cursor: hand;
                        border-style: solid; border-width: 0px; width: 90px;' valign='middle' title='Close The Current Window'>
                        <asp:LinkButton Style="cursor: hand; background: url('../../images/New.gif') left center no-repeat;
                            text-decoration: none; padding: 0em 1.3em;" ID="lnkBtnMailClose" Font-Names="Verdana"
                            ForeColor="#004000" Font-Size="10px" runat="server" OnClick="imgViewMail_Click">
                                                            &nbsp;&nbsp; Close</asp:LinkButton></td><td class="print" style="width: 80%; text-align: left">
                        <div id="Div2">
                            &nbsp;&nbsp; </div></td></tr></table></div><asp:Panel ID="pnlViewMailInbox" runat="server" BackColor="lightseagreen" Height="100%"
            Width="100%" Style="" BorderStyle="Solid" BorderWidth="1">
            <table width="98%" cellpadding="0" cellspacing="0" style="height: 13%; margin-left: 2%;">
                <tr style="width: 50px">
                    <td style="width: 75px">
                        <asp:Label ID="lblFrom" runat="server" Text="&nbsp;From" Font-Size="X-Small"></asp:Label></td><td width="10px">
                        : </td><td>
                        <asp:Label ID="lblViewFrom" runat="server" Font-Size="X-Small"></asp:Label></td></tr><tr style="width: 50px">
                    <td style="width: 25px">
                        <asp:Label ID="lblTo" runat="server" Text="&nbsp;To" Font-Size="X-Small"></asp:Label></td><td width="10px">
                        : </td><td>
                        <asp:Label ID="lblViewTo" runat="server" Font-Size="X-Small"></asp:Label></td></tr><tr style="width: 50px">
                    <td style="width: 25px">
                        <asp:Label ID="lblCc" runat="server" Text="&nbsp;Cc " Font-Size="X-Small"></asp:Label></td><td width="10px">
                        : </td><td>
                        <asp:Label ID="lblViewCC" runat="server" Font-Size="X-Small"></asp:Label></td></tr><tr style="width: 50px">
                    <td style="width: 25px">
                        <asp:Label ID="lblSubject" runat="server" Text="&nbsp;Subject" Font-Size="X-Small"></asp:Label></td><td width="10px">
                        : </td><td>
                        <asp:Label ID="lblViewSub" runat="server" Font-Size="X-Small"></asp:Label></td></tr><tr style="width: 50px">
                    <td style="width: 25px">
                        <asp:Label ID="lblSentDate" runat="server" Text="&nbsp;Sent Date" Font-Size="X-Small"></asp:Label></td><td width="10px">
                        : </td><td>
                        <asp:Label ID="lblViewSent" runat="server" Font-Size="X-Small"></asp:Label></td></tr><tr>
                    <td colspan="2" align="right">
                        <asp:Image ID="imgViewAttach" runat="server" Visible="false" ImageUrl="~/Images/Attachment.gif" />
                    </td>
                    <td>
                        <asp:PlaceHolder ID="plcHldr_Attachments" runat="server" />
                    </td>
                </tr>
            </table>
            <div style="background-color: White; padding: 1% 2% 3% 2%; min-height:350px; height:auto; max-height:95%;">
                <span style="white-space: pre-line;">
                    <asp:Label Text="" ID="lblMailBody" runat="server" />
                    <%--<asp:TextBox  SkinID="txtArea" onDrag="return false;" onDrop="return false;"
                        name="txtMsg" TextMode="MultiLine" Enabled="false" onpaste="return MaxLenOnPaste(5000)" MaxLength="5000"
                        Height="400px" Width="100%" runat="server"></asp:TextBox>--%>
                </span>
            </div>
        </asp:Panel>
    </asp:Panel>
    </form>
    <%--<div class="loader" runat="server" id="divLoading">
	    <div class="loader-centered">
		    <div class="object square-one"></div>
		    <div class="object square-two"></div>
		    <div class="object square-three"></div>
	    </div>
    </div>--%>
</body>
</html>
