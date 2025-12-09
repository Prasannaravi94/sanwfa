<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CIP_Add_OLD.aspx.cs" Inherits="MasterFiles_MR_CIP_CIP_Add_OLD" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>CIP</title>
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            // alert("test");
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

                var sessionvalue = '<%= Session["div_code"] %>';
                if (sessionvalue = "46") {
                    if ($("#txtName").val() == "") { alert("Enter CIP Name."); $('#txtName').focus(); return false; }
                    var cls = $('#<%=ddlclass.ClientID%> :selected').text();
                    if (cls == "---Select---") { alert("Select Class."); $('#ddlclass').focus(); return false; }
                    var qual = $('#<%=ddlQual.ClientID%> :selected').text();
                    if (qual == "---Select---") { alert("Select Qualification."); $('#ddlQual').focus(); return false; }
                    var des = $('#<%=ddldesig.ClientID%> :selected').text();
                    if (des == "---Select---") { alert("Select Designation."); $('#ddldesig').focus(); return false; }
                    var dep = $('#<%=ddldepart.ClientID%> :selected').text();
                if (dep == "---Select---") { alert("Select Department."); $('#ddldepart').focus(); return false; }
                var branch = $('#<%=ddlbranch.ClientID%> :selected').text();
                if (branch == "---Select---") { alert("Select Applicable Branch."); $('#ddlbranch').focus(); return false; }
                var tarrif = $('#<%=ddltarriff.ClientID%> :selected').text();
                if (tarrif == "---Select---") { alert("Select Applicable Tariff."); $('#ddltarriff').focus(); return false; }
                var type = $('#<%=ddltype.ClientID%> :selected').text();
                if (type == "---Select---") { alert("Select Lead Type."); $('#ddltype').focus(); return false; }
                var stage = $('#<%=ddlstage.ClientID%> :selected').text();
                    if (stage == "---Select---") { alert("Select Lead Stage."); $('#ddlstage').focus(); return false; }
                    var source = $('#<%=ddlsource.ClientID%> :selected').text();
                if (source == "---Select---") { alert("Select Lead Source."); $('#ddlsource').focus(); return false; }
                var cat = $('#<%=ddlcategory.ClientID%> :selected').text();
                if (cat == "---Select---") { alert("Select Category."); $('#ddlcategory').focus(); return false; }
                if ($("#txtadd1").val() == "") { alert("Enter Address 1."); $('#txtadd1').focus(); return false; }

                if ($("#txtcontact").val() == "") { alert("Enter Contact Mobile No."); $('#txtcontact').focus(); return false; }
                    //if ($("#txtmail").val() == "") { alert("Enter Email."); $('#txtmail').focus(); return false; }
                    //if (terr == "---Select---") { alert("Select Territory."); $('#ddlTerritory').focus(); return false; } 
                if ($("#txtPin").val() == "") { alert("Enter The Pincode."); $('#txtPin').focus(); return false; }
                if ($("#txtcontact").val() == "") { alert("Enter The Mobile no."); $('#txtcontact').focus(); return false; }
                    // if ($('#chkboxLocation input:checked').length > 0) { return true; } else { alert('Select Institute Name/Hospital Name'); return false; }

            }
            else {
                if ($("#txtNamediv").val() == "") { alert("Enter CIP Name."); $('#txtNamediv').focus(); return false; }
                var clsdiv = $('#<%=ddlclassdiv.ClientID%> :selected').text();
                if (clsdiv == "---Select---") { alert("Select Class."); $('#ddlclassdiv').focus(); return false; }

                var desdiv = $('#<%=ddldesigdiv.ClientID%> :selected').text();
                if (desdiv == "---Select---") { alert("Select Designation."); $('#ddldesigdiv').focus(); return false; }
                if ($("#txtcontactdiv").val() == "") { alert("Enter Contact Mobile No."); $('#txtcontactdiv').focus(); return false; }
                var qualdiv = $('#<%=ddlQualdiv.ClientID%> :selected').text();
                if (qualdiv == "---Select---") { alert("Select Qualification."); $('#ddlQualdiv').focus(); return false; }
                    //if ($("#txtmail").val() == "") { alert("Enter Email."); $('#txtmail').focus(); return false; }
                if ($("#txtadd1div").val() == "") { alert("Enter Address 1."); $('#txtadd1div').focus(); return false; }
                var terrdiv = $('#<%=ddlTerritorydiv.ClientID%> :selected').text();
                if (terrdiv == "---Select---") { alert("Select Territory."); $('#ddlTerritorydiv').focus(); return false; }

                var depdiv = $('#<%=ddldepartdiv.ClientID%> :selected').text();
                if (depdiv == "---Select---") { alert("Select Department."); $('#ddldepartdiv').focus(); return false; }
                    // if ($('#chkboxLocation input:checked').length > 0) { return true; } else { alert('Select Institute Name/Hospital Name'); return false; }

            }
            });
        });



    </script>
    <script>
        function ValidateCheckBoxList() {

            var listItems = document.getElementById("chkboxLocation").getElementsByTagName("input");
            var itemcount = listItems.length;
            var iCount = 0;
            var isItemSelected = false;
            for (iCount = 0; iCount < itemcount; iCount++) {
                if (listItems[iCount].checked) {
                    isItemSelected = true;
                    break;
                }
            }
            if (!isItemSelected) {
                alert("Please select an Institute/Hospital Name.");
            }
            else {
                return true;
            }
            return false;
        }
    </script>



</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div id="Divid" runat="server">
            </div>

            <asp:Panel ID="pnlback" runat="server" HorizontalAlign="Right" Width="97%">
                <asp:Button ID="btnBack" CssClass="BUTTON" Height="25px" Width="60px" PostBackUrl="~/MasterFiles/MR/ListedDoctor/LstDoctorList.aspx" Text="Back" runat="server" />
            </asp:Panel>
            <asp:Panel ID="pnlsf" runat="server" HorizontalAlign="Right" CssClass="marRight">
                <asp:Label ID="lblTerrritory" runat="server" Visible="true" Font-Names="Tahoma"></asp:Label>
            </asp:Panel>

            <br />
            <asp:Panel ID="pnldiv" runat="server" HorizontalAlign="Right" Width="97%" Visible="false">
                <center>
            <table width="62%" border="0" cellpadding="5" cellspacing="5">
                
              
                <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblCIPNamediv" SkinID="lblMand"  runat="server" ><span style="Color:Red">*</span>CIP Name : </asp:Label>
                       
                    </td>
                      <td class="space" align="left">
                        <asp:TextBox ID="txtNamediv" runat="server" Width="300px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                            onkeypress="AlphaNumeric_NoSpecialChars(event)" onblur="this.style.backgroundColor='White'">
                        </asp:TextBox>
                    </td>
                    <td class="space" align="left">
                        <asp:Label ID="lbl_Classdiv" SkinID="lblMand"  runat="server" ><span style="Color:Red">*</span>Class : </asp:Label>
                    </td>
                    <td class="space" align="left">
                    <asp:DropDownList ID="ddlclassdiv" runat="server" width="100px" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </td>
                    </tr>
                 <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblDesignationdiv" SkinID="lblMand"  runat="server" ><span style="Color:Red">*</span>Designation : </asp:Label>
                    </td>
                     <td class="space" align="left">
                  <asp:DropDownList ID="ddldesigdiv" runat="server" width="100px" SkinID="ddlRequired">
                        </asp:DropDownList>
                     </td>
                      <td class="space" align="left">
                           <asp:Label ID="lbldeptdiv" SkinID="lblMand" runat="server" ><span style="Color:Red">*</span>Department :</asp:Label>
                    </td>
                     <td class="space" align="left">
                        <asp:DropDownList ID="ddldepartdiv" runat="server" width="100px" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </td>
                    </tr>
                
                 <tr>
                    <td class="space" align="left">
                        <asp:Label ID="lblQualdiv" runat="server" SkinID="lblMand" ><span style="Color:Red">*</span>Qualification :</asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:DropDownList ID="ddlQualdiv" runat="server" width="100px" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </td>
                    <td class="space" align="left">
                         <asp:Label ID="lbl_cntnodiv" SkinID="lblMand"  runat="server" ><span style="Color:Red">*</span>Contact Mobile No : </asp:Label>
                     </td>
                     <td class="space" align="left">
                          <asp:TextBox ID="txtcontactdiv" runat="server" Width="170px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                    onblur="this.style.backgroundColor='White'" onkeypress="CheckNumeric(event);"></asp:TextBox>
                         </td>
                     </tr>
               
                  <tr>
                        <td class="space" align="left">
                        <asp:Label ID="lbladd1div" SkinID="lblMand"  runat="server" ><span style="Color:Red">*</span>Address 1 : </asp:Label>
                        </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtadd1div" runat="server" Width="220px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                    onblur="this.style.backgroundColor='White'"></asp:TextBox>
                        </td>
                        <td class="space" align="left">
                          <asp:Label ID="lblemaildiv" runat="server" SkinID="lblMand" ><span style="Color:Red">*</span>Email ID </asp:Label>
                         </td>
                     <td class="space" align="left">
                           <asp:TextBox ID="txtmaildiv" runat="server" Width="170px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                    onblur="this.style.backgroundColor='White'"></asp:TextBox>
                         </td>
                     
                       </tr>
                <tr>
                    
                        <td class="space" align="left">
                        <asp:Label ID="lbladd3div" SkinID="lblMand"  runat="server" ><span style="Color:Red">*</span>Address 3 : </asp:Label>
                        </td>
                    <td class="space" align="left">
                        <asp:TextBox ID="txtadd3div" runat="server" Width="220px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                    onblur="this.style.backgroundColor='White'"></asp:TextBox>
                        </td>
                     <td>
                          <asp:Label ID="lbladd2div" SkinID="lblMand"  runat="server" ><span style="Color:Red">*</span>Address 2 : </asp:Label>
                          </td>
                      <td class="space" align="left">
                        <asp:TextBox ID="txtadd2div" runat="server" Width="220px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                    onblur="this.style.backgroundColor='White'"></asp:TextBox>
                        </td>
                   
                   </tr>
                 <tr>
                    <td>
                        <table id="tblterrdiv" runat="server" visible="false"><tr>
                    <td class="space" align="left">
                    </td>   <td class="space" align="left">
                    </td>
                     <td class="space" align="left">
                        <asp:Label ID="lblTerritorydiv" SkinID="lblMand" runat="server" ><span style="Color:Red">*</span>Territory </asp:Label>
                    </td>
                    <td class="space" align="left">
                        <asp:DropDownList ID="ddlTerritorydiv" runat="server" width="100px" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </td>
                            </tr></table>
                    </td>
                     
               </tr>
                   
                </table>
            </center>
                <center>
            <table width="62%">
                
                 <tr>
                   
                 <td class="space" align="left">
                        <asp:Label ID="lblinsnmediv" SkinID="lblMand" runat="server" ><span style="Color:Red">*</span>Institute Name/Hospital Name </asp:Label>
                    </td>
                     
                    </tr>
                 <tr>
                <td class="style71" align="left">
                    <asp:CheckBoxList ID="chkboxLocation" runat="server" DataTextField="HsptlName" CssClass="chkboxLocation"  
                        DataValueField="Hospital_Code" Font-Names="Verdana" Font-Bold ="true" ForeColor ="brown"    Font-Size="X-Small" RepeatColumns="2"
                        RepeatDirection="vertical" Width="800px">
                    </asp:CheckBoxList>
                </td>
            </tr>
                </table>
            </center>

                <br />

                <br></br>

            </asp:Panel>
            <br />

            <asp:Panel ID="pnlApex" runat="server" HorizontalAlign="Right" Width="100%" Visible="false">

                <center>
                <table width="85%" border="0" cellpadding="5" cellspacing="5">
                    <tr>
                        <td colspan="4" align="left" style="border: 1px solid; background-color: #7AA3CC;">
                            <asp:Label ID="lblHead" runat="server" Text="  CIP Profile" Font-Size="14px"
                                Font-Names="Verdana" ForeColor="White"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>&nbsp;
                        </td>
                        <td>&nbsp;
                        </td>
                    </tr>

                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblCIPName" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>CIP Name : </asp:Label>

                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtName" runat="server" Width="300px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                                onkeypress="AlphaNumeric_NoSpecialChars(event)" onblur="this.style.backgroundColor='White'">
                            </asp:TextBox>
                        </td>

                    </tr>
                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblGender" runat="server" SkinID="lblMand"><span style="Color:Red">*</span>Gender</asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:RadioButtonList ID="rdoGender" Font-Names="Verdana" Font-Size="11px" runat="server"
                                RepeatDirection="Horizontal" RepeatLayout="Flow">
                                <asp:ListItem Value="M" Text=" Male " Selected="True"></asp:ListItem>
                                <asp:ListItem Value="F" Text=" Female"></asp:ListItem>
                            </asp:RadioButtonList>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lblDOB" runat="server" SkinID="lblMand" Text="Date of Birth "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlDobDate" runat="server" SkinID="ddlRequired" Width="50">
                                <asp:ListItem Value="01" Text="DD"></asp:ListItem>
                                <asp:ListItem Value="1" Text="01"></asp:ListItem>
                                <asp:ListItem Value="2" Text="02"></asp:ListItem>
                                <asp:ListItem Value="3" Text="03"></asp:ListItem>
                                <asp:ListItem Value="4" Text="04"></asp:ListItem>
                                <asp:ListItem Value="5" Text="05"></asp:ListItem>
                                <asp:ListItem Value="6" Text="06"></asp:ListItem>
                                <asp:ListItem Value="7" Text="07"></asp:ListItem>
                                <asp:ListItem Value="8" Text="08"></asp:ListItem>
                                <asp:ListItem Value="9" Text="09"></asp:ListItem>
                                <asp:ListItem Value="10" Text="10"></asp:ListItem>
                                <asp:ListItem Value="11" Text="11"></asp:ListItem>
                                <asp:ListItem Value="12" Text="12"></asp:ListItem>
                                <asp:ListItem Value="13" Text="13"></asp:ListItem>
                                <asp:ListItem Value="14" Text="14"></asp:ListItem>
                                <asp:ListItem Value="15" Text="15"></asp:ListItem>
                                <asp:ListItem Value="16" Text="16"></asp:ListItem>
                                <asp:ListItem Value="17" Text="17"></asp:ListItem>
                                <asp:ListItem Value="18" Text="18"></asp:ListItem>
                                <asp:ListItem Value="19" Text="19"></asp:ListItem>
                                <asp:ListItem Value="20" Text="20"></asp:ListItem>
                                <asp:ListItem Value="21" Text="21"></asp:ListItem>
                                <asp:ListItem Value="22" Text="22"></asp:ListItem>
                                <asp:ListItem Value="23" Text="23"></asp:ListItem>
                                <asp:ListItem Value="24" Text="24"></asp:ListItem>
                                <asp:ListItem Value="25" Text="25"></asp:ListItem>
                                <asp:ListItem Value="26" Text="26"></asp:ListItem>
                                <asp:ListItem Value="27" Text="27"></asp:ListItem>
                                <asp:ListItem Value="28" Text="28"></asp:ListItem>
                                <asp:ListItem Value="29" Text="29"></asp:ListItem>
                                <asp:ListItem Value="30" Text="30"></asp:ListItem>
                                <asp:ListItem Value="31" Text="31"></asp:ListItem>
                            </asp:DropDownList>
                            <asp:DropDownList ID="ddlDobMonth" runat="server" SkinID="ddlRequired" Width="50">
                                <asp:ListItem Value="01" Text="MM"></asp:ListItem>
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
                            <asp:DropDownList ID="ddlDobYear" runat="server" SkinID="ddlRequired" Width="60">
                                <asp:ListItem Selected="True" Value="1900" Text="YYYY"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblclass" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>Class : </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlclass" runat="server" Width="100px" SkinID="ddlRequired">
                            </asp:DropDownList>
                        </td>

                        <td class="space" align="left">
                            <asp:Label ID="Label3" runat="server" SkinID="lblMand" Text="Work Anniversary Date "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlAnnDay" runat="server" SkinID="ddlRequired" Width="50">
                                <asp:ListItem Value="01" Text="DD"></asp:ListItem>
                                <asp:ListItem Value="1" Text="01"></asp:ListItem>
                                <asp:ListItem Value="2" Text="02"></asp:ListItem>
                                <asp:ListItem Value="3" Text="03"></asp:ListItem>
                                <asp:ListItem Value="4" Text="04"></asp:ListItem>
                                <asp:ListItem Value="5" Text="05"></asp:ListItem>
                                <asp:ListItem Value="6" Text="06"></asp:ListItem>
                                <asp:ListItem Value="7" Text="07"></asp:ListItem>
                                <asp:ListItem Value="8" Text="08"></asp:ListItem>
                                <asp:ListItem Value="9" Text="09"></asp:ListItem>
                                <asp:ListItem Value="10" Text="10"></asp:ListItem>
                                <asp:ListItem Value="11" Text="11"></asp:ListItem>
                                <asp:ListItem Value="12" Text="12"></asp:ListItem>
                                <asp:ListItem Value="13" Text="13"></asp:ListItem>
                                <asp:ListItem Value="14" Text="14"></asp:ListItem>
                                <asp:ListItem Value="15" Text="15"></asp:ListItem>
                                <asp:ListItem Value="16" Text="16"></asp:ListItem>
                                <asp:ListItem Value="17" Text="17"></asp:ListItem>
                                <asp:ListItem Value="18" Text="18"></asp:ListItem>
                                <asp:ListItem Value="19" Text="19"></asp:ListItem>
                                <asp:ListItem Value="20" Text="20"></asp:ListItem>
                                <asp:ListItem Value="21" Text="21"></asp:ListItem>
                                <asp:ListItem Value="22" Text="22"></asp:ListItem>
                                <asp:ListItem Value="23" Text="23"></asp:ListItem>
                                <asp:ListItem Value="24" Text="24"></asp:ListItem>
                                <asp:ListItem Value="25" Text="25"></asp:ListItem>
                                <asp:ListItem Value="26" Text="26"></asp:ListItem>
                                <asp:ListItem Value="27" Text="27"></asp:ListItem>
                                <asp:ListItem Value="28" Text="28"></asp:ListItem>
                                <asp:ListItem Value="29" Text="29"></asp:ListItem>
                                <asp:ListItem Value="30" Text="30"></asp:ListItem>
                                <asp:ListItem Value="31" Text="31"></asp:ListItem>
                            </asp:DropDownList>
                            <asp:DropDownList ID="ddlAnnMonth" runat="server" SkinID="ddlRequired" Width="50">
                                <asp:ListItem Value="01" Text="MM"></asp:ListItem>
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
                            <asp:DropDownList ID="ddlAnnYear" runat="server" SkinID="ddlRequired" Width="60">
                                <asp:ListItem Selected="True" Value="1900" Text="YYYY"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblQual" runat="server" SkinID="lblMand"><span style="Color:Red">*</span>Qualification :</asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlQual" runat="server" Width="100px" SkinID="ddlRequired">
                            </asp:DropDownList>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lblLeaddate" runat="server" SkinID="lblMand" Text="Lead Create Date "></asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlLeadDay" runat="server" SkinID="ddlRequired" Width="50">
                                <asp:ListItem Value="01" Text="DD"></asp:ListItem>
                                <asp:ListItem Value="1" Text="01"></asp:ListItem>
                                <asp:ListItem Value="2" Text="02"></asp:ListItem>
                                <asp:ListItem Value="3" Text="03"></asp:ListItem>
                                <asp:ListItem Value="4" Text="04"></asp:ListItem>
                                <asp:ListItem Value="5" Text="05"></asp:ListItem>
                                <asp:ListItem Value="6" Text="06"></asp:ListItem>
                                <asp:ListItem Value="7" Text="07"></asp:ListItem>
                                <asp:ListItem Value="8" Text="08"></asp:ListItem>
                                <asp:ListItem Value="9" Text="09"></asp:ListItem>
                                <asp:ListItem Value="10" Text="10"></asp:ListItem>
                                <asp:ListItem Value="11" Text="11"></asp:ListItem>
                                <asp:ListItem Value="12" Text="12"></asp:ListItem>
                                <asp:ListItem Value="13" Text="13"></asp:ListItem>
                                <asp:ListItem Value="14" Text="14"></asp:ListItem>
                                <asp:ListItem Value="15" Text="15"></asp:ListItem>
                                <asp:ListItem Value="16" Text="16"></asp:ListItem>
                                <asp:ListItem Value="17" Text="17"></asp:ListItem>
                                <asp:ListItem Value="18" Text="18"></asp:ListItem>
                                <asp:ListItem Value="19" Text="19"></asp:ListItem>
                                <asp:ListItem Value="20" Text="20"></asp:ListItem>
                                <asp:ListItem Value="21" Text="21"></asp:ListItem>
                                <asp:ListItem Value="22" Text="22"></asp:ListItem>
                                <asp:ListItem Value="23" Text="23"></asp:ListItem>
                                <asp:ListItem Value="24" Text="24"></asp:ListItem>
                                <asp:ListItem Value="25" Text="25"></asp:ListItem>
                                <asp:ListItem Value="26" Text="26"></asp:ListItem>
                                <asp:ListItem Value="27" Text="27"></asp:ListItem>
                                <asp:ListItem Value="28" Text="28"></asp:ListItem>
                                <asp:ListItem Value="29" Text="29"></asp:ListItem>
                                <asp:ListItem Value="30" Text="30"></asp:ListItem>
                                <asp:ListItem Value="31" Text="31"></asp:ListItem>
                            </asp:DropDownList>
                            <asp:DropDownList ID="ddlLeadMonth" runat="server" SkinID="ddlRequired" Width="50">
                                <asp:ListItem Value="01" Text="MM"></asp:ListItem>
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
                            <asp:DropDownList ID="ddlLeadYear" runat="server" SkinID="ddlRequired" Width="60">
                                <asp:ListItem Selected="True" Value="1900" Text="YYYY"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblDesignation" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>Designation : </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddldesig" runat="server" Width="100px" SkinID="ddlRequired">
                            </asp:DropDownList>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="Label1" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>Department :</asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddldepart" runat="server" Width="100px" SkinID="ddlRequired">
                            </asp:DropDownList>
                        </td>
                    </tr>


                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblbranch" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>Applicable Branch : </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlbranch" runat="server" Width="100px" SkinID="ddlRequired">
                            </asp:DropDownList>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lbltariff" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>Applicable Tariff :</asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddltarriff" runat="server" Width="100px" SkinID="ddlRequired">
                            </asp:DropDownList>
                        </td>
                    </tr>

                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lbltype" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>Lead Type : </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddltype" runat="server" Width="100px" SkinID="ddlRequired">
                            </asp:DropDownList>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lblstage" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>Lead Stage :</asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlstage" runat="server" Width="100px" SkinID="ddlRequired">
                            </asp:DropDownList>
                        </td>
                    </tr>

                    <tr>

                        <td class="space" align="left">
                            <asp:Label ID="lblsource" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>Lead Source : </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlsource" runat="server" Width="100px" SkinID="ddlRequired">
                            </asp:DropDownList>
                        </td>
                       
                          <td class="space" align="left">
                            <asp:Label ID="lblategory" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>Category :</asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlcategory" runat="server" Width="100px" SkinID="ddlRequired">
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblhos" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>Institute Name/Hospital Name : </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:DropDownList ID="ddlhos" runat="server" Width="250px" SkinID="ddlRequired" OnSelectedIndexChanged="ddlhos_SelectedIndexChanged" AutoPostBack="true">
                            </asp:DropDownList>
                        </td>
                          
                         <td class="space" align="left">
                            <asp:Label ID="lblTerr" SkinID="lblMand" runat="server"> Territoty (Zone-Subzone) :</asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lblterritoryName" runat="server" Width="300px" SkinID="MandTxtBox"></asp:Label>
                            <asp:Label ID="lblterritoryCode" runat="server" Width="100px" SkinID="MandTxtBox" Visible="false"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>&nbsp;
                        </td>
                        <td>&nbsp;
                        </td>
                    </tr>

                    <tr>
                        <td colspan="4" align="left" style="border: 1px solid; background-color: #7AA3CC;">
                            <asp:Label ID="lblHeadAddress" runat="server" ForeColor="White" Text=" Address Details  "
                                Font-Size="14px" Font-Names="Verdana"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>&nbsp;
                        </td>
                        <td>&nbsp;
                        </td>
                    </tr>
                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="Label2" SkinID="lblMand" runat="server"><span style="Color:Red">*</span>Address 1 : </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtadd1" runat="server" Width="300px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                                onblur="this.style.backgroundColor='White'"></asp:TextBox>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lbladd2" SkinID="lblMand" runat="server"> Address 2 : </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtadd2" runat="server" Width="300px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                                onblur="this.style.backgroundColor='White'"></asp:TextBox>
                        </td>

                    </tr>
                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="Label4" SkinID="lblMand" runat="server"> Address 3 : </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtadd3" runat="server" Width="300px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                                onblur="this.style.backgroundColor='White'"></asp:TextBox>
                        </td>

                        <td class="space" align="left">
                            <asp:Label ID="lblPin" runat="server" SkinID="lblMand"><span style="Color:Red">*</span>PIN Code</asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtPin" runat="server" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='LavenderBlush'"
                                onblur="this.style.backgroundColor='White'" Width="170px" onkeypress="CheckNumeric(event);"></asp:TextBox>
                        </td>


                    </tr>
                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lbl_cntno" SkinID="lblMand" runat="server"><span style="Color:Red">*</span> Mobile No : </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtcontact" runat="server" Width="170px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                                onblur="this.style.backgroundColor='White'" onkeypress="CheckNumeric(event);"></asp:TextBox>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lblaltno" SkinID="lblMand" runat="server"> Alternate No :</asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtaltno" runat="server" Width="170px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                                onblur="this.style.backgroundColor='White'" onkeypress="CheckNumeric(event);"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblemail" runat="server" SkinID="lblMand"> Email ID :</asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtmail" runat="server" Width="170px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                                onblur="this.style.backgroundColor='White'"></asp:TextBox>
                        </td>
                        <td class="space" align="left">
                            <asp:Label ID="lblcomm" runat="server" SkinID="lblMand"> Comments :</asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:TextBox ID="txtcomm" runat="server" Width="300px" SkinID="MandTxtBox" onfocus="this.style.backgroundColor='#E0EE9D'"
                                onblur="this.style.backgroundColor='White'"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="space" align="left">
                            <asp:Label ID="lblUpload" SkinID="lblMand" runat="server"> Document Upload : </asp:Label>
                        </td>
                        <td class="space" align="left">
                            <asp:FileUpload ID="FilUpImage" runat="server" />
                            <asp:Button ID="bt_upload" runat="server" EnableViewState="False" Width="80px" Height="25px"
                                CssClass="BUTTON" Text="Upload" OnClick="bt_upload_OnClick" Visible="false" />

                            <%-- <asp:FileUpload ID="FilUpImage" runat="server" />
                                <asp:Button ID="bt_upload" runat="server" EnableViewState="False" Width="80px" Height="25px"
                                    CssClass="BUTTON" Text="Upload" OnClick="bt_upload_OnClick" />
                                <asp:DataList ID="DataList1" runat="server" HorizontalAlign="Center">
                                    <ItemTemplate>
                                        <div>
                                            <asp:Image ID="imgHome" ImageUrl='<%# Eval("Visiting_Card") %>' Width="200px" ImageAlign="Top"
                                                runat="server" />
                                        </div>
                                    </ItemTemplate>
                                </asp:DataList>--%>
                        </td>
                    </tr>
                 <%--   <tr>
                        <asp:DataList ID="DataList1" runat="server" HorizontalAlign="Center">
                            <ItemTemplate>
                                <div>
                                    <asp:Image ID="imgHome" ImageUrl='<%# Eval("Document") %>' Width="200px" ImageAlign="Top"
                                        runat="server" />
                                </div>
                            </ItemTemplate>
                        </asp:DataList>
                  </tr>
                
                --%>
                 </table>
                     <%-- <center>
                         <div>
                        
                             <asp:GridView ID="gvDetails" runat="server" Width="50%" HorizontalAlign="Center"  
                        AutoGenerateColumns="false"  EmptyDataText="No Records Found" 
                        GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt">
                        <HeaderStyle Font-Bold="False" />
                        <SelectedRowStyle BackColor="BurlyWood"/>
                        <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                        <Columns>
                              <asp:BoundField DataField="Document" HeaderText="File Name" ItemStyle-HorizontalAlign="Left"/>
                              <asp:TemplateField ItemStyle-HorizontalAlign="Center" HeaderText="Download">
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkDownload" runat="server" Text="Download" OnClick="DownloadFile"
                            CommandArgument='<%# Eval("id") %>'></asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>

                            </Columns>
                                 </asp:GridView>
                                 </div>
                           </center>--%>
                  
         <asp:GridView ID="gvDetails" runat="server" AutoGenerateColumns="false" EmptyDataText = "No files uploaded">
    <Columns>
        <asp:BoundField DataField="Document" HeaderText="File Name" />
        <asp:TemplateField ItemStyle-HorizontalAlign="Center" HeaderText="Download">
            <ItemTemplate>
                <asp:LinkButton ID="lnkDownload" Text = "Download" CommandArgument = '<%# Eval("Document") %>' runat="server" OnClick = "DownloadFile_New"></asp:LinkButton>
            </ItemTemplate>
        </asp:TemplateField>
        </Columns>
    </asp:GridView>
          
            </center>
            </asp:Panel>
            <div align="center">

                <asp:Button ID="btnSubmit" runat="server" Width="80px" Height="25px" Text="Submit" OnClick="btnSave_Click" OnClientClick="return ValidateCheckBoxList()"
                    TabIndex="26" CssClass="BUTTON" Style="margin-right: 70px; margin-left: 0px;" />
            </div>
        </div>
    </form>
</body>
</html>
