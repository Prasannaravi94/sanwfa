<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Common_Hospitals_List.aspx.cs"
    Inherits="MasterFiles_Common_Chemists_Common_Chemists_List" %>

<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>ADDITION HOSPITAL LIST</title>
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
    <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />
    <link href="../../css/chosen.css" rel="stylesheet" type="text/css" />
    <script src="../../JsFiles/jquery.min.js" type="text/javascript"></script>
    <style type="text/css">
        .aclass
        {
            border: 1px solid lighgray;
        }
        .aclass
        {
            width: 50%;
        }
        .aclass tr td
        {
            background: White;
            font-weight: bold;
            color: Black;
            border: 1px solid black;
            border-collapse: collapse;
        }
        .aclass th
        {
            border: 1px solid black;
            border-collapse: collapse;
            background: LightBlue;
        }
        .lbl
        {
            color: Red;
        }
        
        
        .space
        {
            padding: 8px 8px;
        }
        .sp
        {
            padding-left: 11px;
        }
        
        .style6
        {
            padding: 3px 3px;
            height: 28px;
        }
        .marRight
        {
            margin-right: 35px;
        }
        
        .boxshadow
        {
            -moz-box-shadow: 3px 3px 5px #535353;
            -webkit-box-shadow: 3px 3px 5px #535353;
            box-shadow: 3px 3px 5px #535353;
        }
        .roundbox
        {
            -moz-border-radius: 6px 6px 6px 6px;
            -webkit-border-radius: 6px;
            border-radius: 6px 6px 6px 6px;
        }
        .grd
        {
            border: 1;
            border-color: Black;
        }
        .roundbox-top
        {
            -moz-border-radius: 6px 6px 0 0;
            -webkit-border-radius: 6px 6px 0 0;
            border-radius: 6px 6px 0 0;
        }
        .roundbox-bottom
        {
            -moz-border-radius: 0 0 6px 6px;
            -webkit-border-radius: 0 0 6px 6px;
            border-radius: 0 0 6px 6px;
        }
        .gridheader, .gridheaderbig, .gridheaderleft, .gridheaderright
        {
            padding: 6px 6px 6px 6px;
            background: #003399 url(images/vertgradient.png) repeat-x;
            text-align: center;
            font-weight: bold;
            text-decoration: none;
            color: khaki;
        }
        
        .gridheaderleft
        {
            text-align: left;
        }
        .gridheaderright
        {
            text-align: right;
        }
        .gridheaderbig
        {
            font-size: 135%;
        }
        .gridview1
        {
            background-color: #336699;
            border-style: none;
            padding: 2px;
            margin: 2% auto;
        }
          .blink_me {
            -webkit-animation-name: blinker;
            -webkit-animation-duration: 1s;
            -webkit-animation-timing-function: linear;
            -webkit-animation-iteration-count: infinite;
            -moz-animation-name: blinker;
            -moz-animation-duration: 1s;
            -moz-animation-timing-function: linear;
            -moz-animation-iteration-count: infinite;
            animation-name: blinker;
            animation-duration: 1s;
            animation-timing-function: linear;
            animation-iteration-count: infinite;
        }
          @-moz-keyframes blinker {
            0% {
                opacity: 1.0;
            }

            50% {
                opacity: 0.0;
            }

            100% {
                opacity: 1.0;
            }
        }

        @-webkit-keyframes blinker {
            0% {
                opacity: 1.0;
            }

            50% {
                opacity: 0.0;
            }

            100% {
                opacity: 1.0;
            }
        }

        @keyframes blinker {
            0% {
                opacity: 1.0;
            }

            50% {
                opacity: 0.0;
            }

            100% {
                opacity: 1.0;
            }
        }

        .gridview1 a
        {
            margin: auto 1%;
            border-style: none;
            border-radius: 50%;
            background-color: #444;
            padding: 5px 7px 5px 7px;
            color: #fff;
            text-decoration: none;
            -o-box-shadow: 1px 1px 1px #111;
            -moz-box-shadow: 1px 1px 1px #111;
            -webkit-box-shadow: 1px 1px 1px #111;
            box-shadow: 1px 1px 1px #111;
        }
        .gridview1 a:hover
        {
            background-color: #1e8d12;
            color: #fff;
        }
        .gridview1 td
        {
            border-style: none;
        }
        .gridview1 span
        {
            background-color: #ae2676;
            color: #fff;
            -o-box-shadow: 1px 1px 1px #111;
            -moz-box-shadow: 1px 1px 1px #111;
            -webkit-box-shadow: 1px 1px 1px #111;
            box-shadow: 1px 1px 1px #111;
            border-radius: 50%;
            padding: 5px 7px 5px 7px;
        }
        .mGridImg1
        {
            width: 100%; /*background:url(menubg.gif) center center repeat-x;*/
            background: white;
        }
        .mGridImg1 td
        {
            padding: 2px;
            border-color: Black;
            background: F2F1ED;
            font-size: small;
            font-family: Calibri;
        }
        
        .mGridImg1 th
        {
            padding: 4px 2px;
            color: white;
            background: #336699;
            border-color: Black;
            border-left: solid 1px Black;
            border-right: solid 1px Black;
            border-top: solid 1px Black;
            border-bottom: solid 1px Black;
            font-weight: normal;
            font-size: small;
            font-family: Calibri;
        }
        .mGridImg1 .pgr
        {
            background: #336699;
        }
        .mGridImg1 .pgr table
        {
            margin: 5px 0;
        }
        .mGridImg1 .pgr td
        {
            border-width: 0;
            text-align: left;
            padding: 0 6px;
            border-left: solid 1px #666;
            font-weight: bold;
            color: Red;
            line-height: 12px;
        }
        .mGridImg1 .pgr a
        {
            color: White;
            text-decoration: none;
        }
        .mGridImg1 .pgr a:hover
        {
            color: #000;
            text-decoration: none;
        }
    </style>
    <style type="text/css">
        .WaterMarkedTextBox
        {
            height: 16px;
            line-height: 25px;
            width: 268px;
            padding: 2px 2 2 2px;
            border: 1px solid #BEBEBE;
            background-color: #F0F8FF;
            color: gray;
            font-size: 8pt;
            text-align: center;
        }
        .WaterMarkedTextBox1
        {
            height: 16px;
            width: 268px;
            padding: 2px 2 2 2px;
            border: 1px solid #BEBEBE;
            background-color: #F0F8FF;
            color: Red;
            font-size: 8pt;
            text-align: center;
        }
    </style>
    <script language="javascript" type="text/javascript">
        function Focus(objname, waterMarkText) {
            obj = document.getElementById(objname);
            obj.value = "";
            obj.style.background = "#F0F8FF";
            obj.style.fontWeight = "normal";
            if (obj.value == waterMarkText) {
                obj.value = "";
                obj.className = "WaterMarkedTextBox";
                if (obj.value == "User Name" || obj.value == "" || obj.value == null) {
                    obj.style.color = "gray";
                }
            }
        }
        function Blur(objname, waterMarkText) {
            obj = document.getElementById(objname);
            if (obj.value == "") {
                obj.value = waterMarkText;
                obj.className = "WaterMarkedTextBox";
                obj.style.color = "gray";
                obj.style.size = "12px";
            }

        }
        //        function Minimum(obj, min) {
        //            if (obj.value.length < min) {
        //                alert('Please Enter Minimum 6 Characters');
        //                obj.value = "";
        //                obj.className = "WaterMarkedTextBox1";
        //            }
        //        }
    </script>
    <script type="text/javascript">
        function openWindow(C_Hospital_Code, type) {
            var mrcode = $("#hdnSfCode").val();
            var mode = $("#hdnMode").val();
            //   window.open('Common_Doctor_Updation_FDC.aspx?Code=' + code, 'open_window', ' width=640, height=480, left=0, top=0');
            var popUpObj;
            //  var randomnumber = Math.floor((Math.random() * 100) + 1);

            //popUpObj = window.open("VisitDetailsReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
            popUpObj = window.open("Common_Hospital_Add_Ex.aspx?C_Hospital_Code=" + C_Hospital_Code + "&type=" + 1 + "&Mrcode=" + mrcode + "&Mode=" + mode,
            //"ModalPopUp" + randomnumber,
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
            //
            $(popUpObj.document.body).ready(function () {
                var ImgSrc = "https://s3.postimg.org/d8ztbxaub/loading14.gif"
                // var ImgSrc = "https://s3.postimg.org/x2mwp52dv/loading1.gif"
                $(popUpObj.document.body).append('<div><p style="color:orange;">Loading Please Wait.....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:350px; height: 300px;position: fixed;top: 20%;left: 30%;"  alt="" /></div>');
            });
        }
       


    </script>
        <link type="text/css" rel="stylesheet" href="../../css/Grid.css" />
    <link type="text/css" rel="stylesheet" href="../../css/style.css" />
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
     <script type="text/javascript">
         $(document).ready(function () {
             $('#btnSearch').click(function () {
                 //var txt = document.getElementById("txtChemist");
                 if ($("#txtHospital").val() == "HospitalName") {
                     alert("Please Enter Hospitals Name"); $('#txtHospital').focus(); return false;
                 }

                 //if ($("#txtChemist").val() != "ChemistName") {
                 //    if ($("#txtChemist").val().length < 3) {

                 //        alert("Please Enter Minimum 4 Characters"); $('#txtChemist').focus(); return false;
                 //    }
                 //    else
                 //if ($("#cboCountry").val() == "AreaName" || $("#cboCountry").val() == null) {
                 //        alert("Please Select Area Name"); $('#cboCountry').focus(); return false;
                 //    }
                 //}

             });
             $('#btnRef').click(function () {
                 if ($("#txtRef").val() == "") {
                     alert("Please Enter Ref No"); $('#txtRef').focus(); return false;
                 }
             });
             $('#btnAdd').click(function () {
                 var div_code = $("#hdndivCode").val();
                 if ($("#txtName").val() == "") { alert("Enter Hospital Name."); $('#txtName').focus(); return false; }


                 if ($("#txtcontact").val() == "") { alert("Enter Contact Name."); $('#txtcontact').focus(); return false; }

                 var terr = $('#<%=ddlterr.ClientID%> :selected').text();
                 if (terr == "---Select---") { alert("Select Aear Cluster Name."); $('#ddlterr').focus(); return false; }

               <%--  var area = $('#<%=ddlarea.ClientID%> :selected').text();
                 if (area == "---Select---") { alert("Select Aear Name."); $('#ddlarea').focus(); return false; }--%>
              

             });
         }); 

    </script>
     <link href="//netdna.bootstrapcdn.com/bootstrap/3.2.0/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/css/bootstrap-select.min.css" />
       
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="Menu1" runat="server" />
        <br />
        <asp:HiddenField runat="server" ID="hdndivCode" />
    </div>
    <center>
        <asp:Panel runat="server" ID="pnl" Width="200px" BackColor="Yellow">
            <asp:RadioButton ID="rdoNew" runat="server" Text="New" Font-Size="14px" AutoPostBack="true"
                ForeColor="Red" Font-Bold="true" GroupName="Multi" OnCheckedChanged="rdoNew_CheckedChanged" />
            &nbsp;&nbsp;
            <asp:RadioButton ID="rdoEx" Font-Size="14px" Checked="true" AutoPostBack="true" ForeColor="Red"
                runat="server" Text="Existing" Font-Bold="true" GroupName="Multi" OnCheckedChanged="rdoEx_CheckedChanged" />
        </asp:Panel>
    </center>
    <br />
    <asp:Panel ID="pnlexist" runat="server">
        <center>
            <div class="roundbox boxshadow" style="width: 50%; border: solid 2px steelblue;">
                <div class="gridheaderleft" style="background: pink; color: Black">
                    Search By <span style="float: right">
                        <asp:Button ID="btnSearch" OnClick="btnSearch_Click" runat="server" BackColor="LightBlue"
                            Text="Search" Width="60px" Height="25px"></asp:Button>
                        <asp:Button ID="btnClear" OnClick="btnClear_Click" runat="server" BackColor="LightGreen"
                            Text="Clear" Width="60px" Height="25px"></asp:Button>
                    </span>
                </div>
                <div class="boxcontenttext" style="background: White;">
                    <div id="pnlPreviewSurveyData">
                        <br />
                        <table>
                            <tr>
                                <td align="left" class="stylespc">
                                    <asp:TextBox ID="txtHospital" runat="server" BorderColor="BlueViolet" onfocus="Focus(this.id,'Hospitals Name')"
                                        onblur="Blur(this.id,'HospitalName');" Width="160px" Height="35px" Font-Names="verdana"
                                        Font-Size="12px" CssClass="WaterMarkedTextBox" Text="HospitalName"></asp:TextBox>
                                         &nbsp;&nbsp;&nbsp;&nbsp;
                                </td>
                               
                                <td align="left" class="stylespc">
                                    <asp:TextBox ID="txtMob" runat="server" BorderColor="BlueViolet" onfocus="Focus(this.id,'Mobile')"
                                        onblur="Blur(this.id,'Mobile')" Width="160px" Height="35px" onkeypress="fnAllowNumeric(event);"
                                        CssClass="WaterMarkedTextBox" Font-Names="verdana" Font-Size="12px" MaxLength="10"
                                        Text="Mobile"></asp:TextBox>
                                         &nbsp;&nbsp;&nbsp;&nbsp;
                                </td>
                                 
                                <td align="left" class="stylespc">
                                
                                     <div class="row-fluid">
                            <asp:DropDownList ID="cboCountry" data-live-search="true"  onblur="Blur(this.id,'AreaName')"
                                        onfocus="Focus(this.id,'AreaName')" class="selectpicker" runat="server" SkinID="ddlRequired" Width="250px">
                            </asp:DropDownList>
                            </div>
                                </td>
                            </tr>
                            <tr>
                            <td>
                            <br />
                            </td>
                            </tr>
                        </table>
                    </div>
                </div>
                 </div>
                  <br />
                <asp:Label ID="lblRef" runat="server" Text="Ref No Search"></asp:Label>
                &nbsp;
                <asp:TextBox ID="txtRef" runat="server" SkinID="MandTxtBox" onkeypress="CheckNumeric(event);"></asp:TextBox>
                &nbsp;
                <asp:Button ID="btnRef" runat="server" Text="Go" Width="30px" Height="25px" BackColor="LightBlue"
                    OnClick="btnRef_Click" />
        </center>
        

    </asp:Panel>
    <br />
    <center>
    <asp:HiddenField runat="server" ID="hdnSfCode" />
                                <asp:HiddenField runat="server" ID="hdnMode" />
                                <asp:GridView ID="grdHsptl" runat="server" Width="85%" HorizontalAlign="Center"
                                    EmptyDataText="No Records Found" AutoGenerateColumns="false" GridLines="None"
                                    OnPageIndexChanging="grdHsptl_PageIndexChanging" AllowPaging="true" CssClass="mGridImg"
                                    AlternatingRowStyle-CssClass="alt" AllowSorting="True" PageSize="50">
                                    <PagerStyle CssClass="gridview1"></PagerStyle>
                                    <HeaderStyle Font-Bold="False" />
                                    <SelectedRowStyle BackColor="BurlyWood" />
                                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-ForeColor="White">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSNo" runat="server" Text='<%#  (grdHsptl.PageIndex * grdHsptl.PageSize) +((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Ref No.">
                                            <ItemTemplate>
                                                <asp:Label ID="lblcom" runat="server" Text='<%#Eval("Unique_No")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Common Hospitals Name" ItemStyle-HorizontalAlign="Left"
                                            HeaderStyle-ForeColor="White">
                                            <ItemTemplate>
                                                <asp:Label ID="lblHsptlName" runat="server" Text='<%#Eval("C_Hospital_Name")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                       
                                        <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="Mobile" HeaderStyle-ForeColor="White">
                                            <ItemTemplate>
                                                <asp:Label ID="lblMob" runat="server" Text='<%# Bind("C_Hospital_Mobile") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="Area Name" HeaderStyle-ForeColor="White">
                                            <ItemTemplate>
                                                <asp:Label ID="lblCity" runat="server" Text='<%# Bind("C_Territory_Name") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="PinCode" HeaderStyle-ForeColor="White">
                                            <ItemTemplate>
                                                <asp:Label ID="lblPin" runat="server" Text='<%# Bind("C_Pincode") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                     
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <%--     <a href="#" onclick='openWindow("<%# Eval("C_Doctor_Code") %>");'>Click here to Add</a>--%>
                                                <asp:LinkButton ID="lnkcount" runat="server" C_Hospital_Code="False" Text='Send to Approval'
                                                    OnClientClick='<%# "return openWindow(\"" + Eval("C_Hospital_Code") + "\",\"" +  Eval("C_Hospital_Code")  + "\");" %>'>
                                                </asp:LinkButton>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                        VerticalAlign="Middle" />
                                </asp:GridView>
    </center>

        <asp:Panel ID="pnlNew" runat="server" Width="100%">
                <center>
                    <div class="roundbox boxshadow" style="width: 50%; border: solid 2px steelblue;">
                        <div class="gridheaderleft">
                            Hospital Details
                        </div>
                        <div class="boxcontenttext" style="background: White;">
                            <div id="Div1">
                                <br />
                                <table>
                                    <tr>
                                        <td valign="top">
                                            <table>
                                                <tr>
                                                    <td class="space" align="left">
                                                        <asp:Label ID="lblName" Font-Names="Verdana" Font-Bold="true" Font-Size="14px" Width="180px"
                                                            runat="server"><span style="Color:Red">*</span>Hospitals Name </asp:Label>
                                                    </td>
                                                    <td>
                                                        :
                                                    </td>
                                                    <td class="space" align="left">
                                                        <asp:TextBox ID="txtName" runat="server" Width="300px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                                                            onblur="this.style.backgroundColor='White'"></asp:TextBox>
                                                    </td>
                                                </tr>
                                              
                                               
                                                <tr>
                                                    <td class="space" align="left">
                                                        <asp:Label ID="lblAddress" runat="server" Font-Names="Verdana" Font-Bold="true" Font-Size="14px">Address </asp:Label>
                                                    </td>
                                                    <td>
                                                        :
                                                    </td>
                                                    <td class="space" align="left">
                                                        <asp:TextBox ID="txtAddress1" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                                                            onblur="this.style.backgroundColor='White'" Width="300px"></asp:TextBox>
                                                    </td>
                                                </tr>
                                                <%-- <tr>
                                                    <td class="space" align="left">
                                                        <asp:Label ID="Label1" runat="server" Font-Names="Verdana" Font-Bold="true" Font-Size="14px"><span style="Color:Red">*</span>Contact Person </asp:Label>
                                                    </td>
                                                    <td>
                                                        :
                                                    </td>
                                                    <td class="space" align="left">
                                                        <asp:TextBox ID="txtcontact" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                                                            onblur="this.style.backgroundColor='White'" Width="300px"></asp:TextBox>
                                                    </td>
                                                </tr>--%>
                                               
                                                <tr>
                                                    <td class="space" align="left">
                                                        <asp:Label ID="lblMobile" runat="server" Font-Names="Verdana" Font-Bold="true" Font-Size="14px">Mobile No</asp:Label>
                                                    </td>
                                                    <td>
                                                        :
                                                    </td>
                                                    <td class="space" align="left">
                                                        <asp:TextBox ID="txtMobile" onkeypress="CheckNumeric(event);" runat="server" SkinID="MandTxtBox"
                                                            onfocus="this.style.backgroundColor='LavenderBlush'" onkeyup="nospaces(this)"
                                                            onblur="this.style.backgroundColor='White'" Width="200px" MaxLength="10"></asp:TextBox>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="space" align="left">
                                                        <asp:Label ID="Label7" runat="server" Font-Names="Verdana" Font-Bold="true" Font-Size="14px">Mail ID</asp:Label>
                                                    </td>
                                                    <td>
                                                        :
                                                    </td>
                                                    <td class="space" align="left">
                                                        <asp:TextBox ID="txtMail" runat="server" Width="200px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                                                            onblur="this.style.backgroundColor='White'"></asp:TextBox>
                                                    </td>
                                                </tr>
                                                 <tr>
                                                    <td class="space" align="left">
                                                        <asp:Label ID="lblH" runat="server" Font-Names="Verdana" Font-Bold="true" Font-Size="14px"><span style="Color:Red">*</span>Area Cluster Name</asp:Label>
                                                    </td>
                                                    <td>
                                                        :
                                                    </td>
                                                    <td class="space" align="left">
                                                     <div class="row-fluid">
                                                        <asp:DropDownList ID="ddlterr" class="selectpicker"  data-live-search="true"  Style="width: 200px; height: 60px" 
                                                            runat="server" SkinID="ddlRequired">
                                                        </asp:DropDownList>
                                                        </div>
                                                    </td>
                                                </tr>
                                                   <tr>
                                                    <td class="space" align="left">
                                                   
                                                        <asp:Label ID="lblCa" runat="server" Font-Names="Verdana" Font-Bold="true" Font-Size="14px">Area Name</asp:Label>
                                                     
                                                    </td>
                                                    <td>
                                                        :
                                                    </td>
                                                    <td class="space" align="left">
                                                      <div class="row-fluid">
                                                        <asp:DropDownList runat="server" ID="ddlarea" class="selectpicker"  data-live-search="true"  Style="width: 200px;
                                                            height: 60px">
                                                        </asp:DropDownList>
                                                        </div>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="space" align="left">
                                                   
                                                        <asp:Label ID="Label2" runat="server" Font-Names="Verdana" Font-Bold="true" Font-Size="14px">Class</asp:Label>
                                                     
                                                    </td>
                                                    <td>
                                                        :
                                                    </td>
                                                    <td class="space" align="left">
                                                      <div class="row-fluid">
                                                        <asp:DropDownList runat="server" ID="ddlClass" class="selectpicker"  data-live-search="true"  Style="width: 200px;
                                                            height: 60px" >
                                                        </asp:DropDownList>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                      
                                    </tr>
                                </table>
                                <br />
                                <asp:Button ID="btnAdd" runat="server" Text="Submit" BackColor="LightBlue" Width="70px"
                                    OnClick="btnAdd_Click" />
                                <br />
                                <br />
                            </div>
                        </div>
                    </div>
                </center>
            </asp:Panel>
      <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.2/js/bootstrap.min.js"></script>
  <script src="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/js/bootstrap-select.min.js"></script>
    </form>
</body>
</html>
