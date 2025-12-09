<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Unique_Hsptl_View_admin.aspx.cs"
    Inherits="MasterFiles_Common_Chemists_Unique_Chem_View_admin" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    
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
            padding: 6px 6px;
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
              border-left: solid 1px Black;
            border-right: solid 1px Black;
            border-top: solid 1px Black;
            border-bottom: solid 1px Black;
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
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />
    <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />
     <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
        <link href="../../css/chosen.css" rel="stylesheet" type="text/css" />
    <script src="../../JsFiles/jquery.min.js" type="text/javascript"></script>
    <script type="text/javascript">
        function validate() {
            var txtreject = document.getElementById('<%=txtreject.ClientID %>').value;
            if (txtreject == "") {
                alert("Please Enter the Reason");
                document.getElementById('<%=txtreject.ClientID %>').focus();
                return false;
            }

            if (confirm('Do you want to Reject?')) {
                return true;
            }
            else {
                return false;
            }
        }
    </script>
     <script src="../../JsFiles/jquery-1.4.1.min.js" type="text/javascript"></script>
    <script type="text/javascript" src="http://code.jquery.com/jquery-1.10.2.js"></script>
    <script src="../../JsFiles/jquery.tooltip.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(function () {
            $(".gridImages").tooltip({
                track: true,
                delay: 0,
                showURL: false,
                fade: 100,
                bodyHandler: function () {
                    return $($(this).next().html());
                },
                showURL: false
            });
        })
    </script>
    
    <script type="text/javascript">
        $(document).ready(function () {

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
                            $('#btnAdd').focus();
                        }
                    }
                }
            });
            $("input:text").on("keypress", function (e) {
                if (e.which === 32 && !this.value.length)
                    e.preventDefault();
            });
            $('#btnApprove').click(function () {
                if ($("#txtName").val() == "") { alert("Enter Doctor Name."); $('#txtName').focus(); return false; }

            

                var Hq = $('#<%=ddlterr.ClientID%> :selected').text();
                if (Hq == "---Select---") { alert("Select Area Cluster Name."); $('#ddlterr').focus(); return false; }


               

               // if ($('#FilUpImage').val() == "") { alert("Please Select Visiting Card."); $('#FilUpImage').focus(); return false; }

            });

        }); 
    </script>
       <link href="//netdna.bootstrapcdn.com/bootstrap/3.2.0/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/css/bootstrap-select.min.css" />
</head>
<body onunload="window.opener.location=window.opener.location;">
    <form id="form1" runat="server">s
    <br />
    <div>
        <center>
            <h2 style="color: Blue; font-weight: bold; text-decoration: underline">
                New Unique Hospital Approval - View</h2>
            <br />
            <asp:Panel ID="pnlNew" runat="server" Width="100%">
                <center>
                    <div class="roundbox boxshadow" style="width: 70%; border: solid 2px steelblue;">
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
                                                 <tr>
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
                                                </tr>
                                               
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
                                                   
                                                        <asp:Label ID="lblCa" runat="server" Font-Names="Verdana" Font-Bold="true" Font-Size="14px"><span style="Color:Red">*</span>Area Name</asp:Label>
                                                     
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
                                            </table>
                                        </td>
                                      
                                    </tr>
                                </table>
                             
                                <br />
                                <br />
                                <%--   <asp:Button ID="btnAdd" runat="server" Text="Submit" BackColor="LightBlue" Width="70px"
                                    OnClick="btnAdd_Click" />--%>
                                <br />
                                <br />
                            </div>
                        </div>
                    </div>
                </center>
            </asp:Panel>
        </center>
        <br />
        <center>
            <asp:Button ID="btnApprove" runat="server" CssClass="BUTTON" Text="Approve - New Unique Hospital"
                Width="230px" BackColor="LightBlue" OnClick="btnApprove_Click" />&nbsp;
            <asp:Button ID="btnReject" runat="server" CssClass="BUTTON" Text="Reject" Width="70px"
                BackColor="LightBlue" OnClick="btnReject_Click" />
            <asp:Label ID="lblRejectReason" Text="Reject Reason : " Visible="false" SkinID="lblMand"
                runat="server"></asp:Label>
            &nbsp;
            <asp:TextBox ID="txtreject" runat="server" TextMode="MultiLine" BorderStyle="Solid"
                BorderColor="Gray" Visible="false" Height="70px" Width="350px"></asp:TextBox>
            &nbsp
            <asp:Button ID="btnSubmit" CssClass="BUTTON" Width="140px" BackColor="LightBlue"
                runat="server" Visible="false" OnClientClick="return validate();" Text="Confirm Reject"
                OnClick="btnSubmit_Click" />
        </center>
    </div>
    <br />
    <asp:Panel ID="Panel1" runat="server" Width="100%">
        <center>
            <div class="roundbox boxshadow" style="width: 70%; border: solid 2px steelblue;">
                <div class="gridheaderleft">
                    Search Result
                </div>
                <div class="boxcontenttext" style="background: White;">
                    <div id="Div2">
                        <center>
                            <table width="100%" align="center">
                                <tbody>
                                    <tr>
                                        <td align="center">
                                          <asp:GridView ID="grdChem" runat="server" Width="85%" HorizontalAlign="Center"
                                    EmptyDataText="No Records Found" AutoGenerateColumns="false" GridLines="None"
                                    AllowPaging="true" CssClass="mGridImg1"
                                    AlternatingRowStyle-CssClass="alt" AllowSorting="True" PageSize="50">
                                    <PagerStyle CssClass="gridview1"></PagerStyle>
                                    <HeaderStyle Font-Bold="False" />
                                    <SelectedRowStyle BackColor="BurlyWood" />
                                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-ForeColor="White">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSNo" runat="server" Text='<%#  (grdChem.PageIndex * grdChem.PageSize) +((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Ref No.">
                                            <ItemTemplate>
                                                <asp:Label ID="lblcom" runat="server" Text='<%#Eval("C_Chemist_Code")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Common Hospitals Name" ItemStyle-HorizontalAlign="Left"
                                            HeaderStyle-ForeColor="White">
                                            <ItemTemplate>
                                                <asp:Label ID="lblChemName" runat="server" Text='<%#Eval("C_Chemist_Name")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                       
                                        <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="Mobile" HeaderStyle-ForeColor="White">
                                            <ItemTemplate>
                                                <asp:Label ID="lblMob" runat="server" Text='<%# Bind("C_Chemist_Mobile") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="Area Name" HeaderStyle-ForeColor="White">
                                            <ItemTemplate>
                                                <asp:Label ID="lblCity" runat="server" Text='<%# Bind("C_Area_Name") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField ItemStyle-HorizontalAlign="Left" HeaderText="PinCode" HeaderStyle-ForeColor="White">
                                            <ItemTemplate>
                                                <asp:Label ID="lblPin" runat="server" Text='<%# Bind("C_Pincode") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                     
                                       
                                    </Columns>
                                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                        BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                        VerticalAlign="Middle" />
                                </asp:GridView>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </center>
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
