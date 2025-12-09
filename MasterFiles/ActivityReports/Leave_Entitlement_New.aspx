<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Leave_Entitlement_New.aspx.cs"
    Inherits="MasterFiles_ActivityReports_Leave_Entitlement" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Leave Entitlement</title>
    <link type="text/css" rel="Stylesheet" href="../css/rptMissCall.css" />
    <link type="text/css" rel="stylesheet" href="../css/Grid.css" />
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
    <script type="text/javascript">
        var popUpObj;
        function showModalPopUp(sfcode, fmon, fyr, tmon, tyr, prod) {
            //popUpObj = window.open("VisitDetailsReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
            popUpObj = window.open("dcview.aspx?sfcode=" + sfcode + " &sfname=" + sfname + "&FMonth=" + fmon + "&FYear=" + fyr + "&TMonth=" + tmon + "&TYear=" + tyr + "&Prod=" + prod,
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
            $('#btnGo').click(function () {
                var SName = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (SName == "---Select Clear---") { alert("Select Field Force Name."); $('#ddlFieldForce').focus(); return false; }

                var FYear = $('#<%=ddlFYear.ClientID%> :selected').text();
                if (FYear == "---Select---") { alert("Select From Year."); $('#ddlFYear').focus(); return false; }





            });
        }); 
    </script>
    <style type="text/css">
        .ddl
        {
            border: 1px solid #1E90FF;
            border-radius: 4px;
            margin: 2px;
            background-image: url('css/download%20(2).png');
            background-position: 88px;
            background-position: 88px;
            background-repeat: no-repeat;
            text-indent: 0.01px; /*In Firefox*/
        }
        .dd
        {
            border: 1px solid #1E90FF;
            border-radius: 4px;
            margin: 2px;
            background-image: url('css/download%20(2).png');
            background-position: 88px;
            background-repeat: no-repeat;
            text-indent: 0.01px; /*In Firefox*/
        }
        .ddl1
        {
            border: 1px solid #1E90FF;
            border-radius: 5px;
            width: 190px;
            height: 21px;
            font: bold;
            background-image: url('Images/arrow_sort_d.gif');
            background-repeat: no-repeat;
            text-indent: 0.01px; /*In Firefox*/
        }
    </style>
 <style type="text/css">
        .mGrid
        {
            width: 100%;
            background-color: #fff;
            margin: 5px 0 10px 0;
            border: solid 1px #525252;
            border-collapse: collapse;
        }
        .mGrid td
        {
            padding: 2px;
            border: solid 1px #c1c1c1;
        }
        .mGrid th
        {
            padding: 4px 2px;
            color: #fff;
            background: #424242 url(grd_head.png) repeat-x top;
            border-left: solid 1px #525252;
            font-size: 0.9em;
        }
        .mGrid .alt
        {
            background: #fcfcfc url(grd_alt.png) repeat-x top;
        }
        .mGrid .pgr
        {
            background: #424242 url(grd_pgr.png) repeat-x top;
        }
        .mGrid .pgr table
        {
            margin: 5px 0;
        }
        .mGrid .pgr td
        {
            border-width: 0;
            padding: 0 6px;
            border-left: solid 1px #666;
            font-weight: bold;
            color: #fff;
            line-height: 12px;
        }
        .mGrid .pgr a
        {
            color: #666;
            text-decoration: none;
        }
        .mGrid .pgr a:hover
        {
            color: #000;
            text-decoration: none;
        }
     .visibility {
         display:none;
        /*visibility:hidden;*/
        /*visibility:visible;
        display:none;
        display:inline;*/
     }
     .display {
         display:table-cell;
     }
    </style>

</head>
<body>
    <form id="form1" runat="server">
    <div>
        <div id="Divid" runat="server">
        </div>
        <center>
            <%--<asp:UpdatePanel ID="updatepanel4" runat="server">
              <ContentTemplate>--%>
            <br />
            <table width="50%">
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblFF" runat="server" SkinID="lblMand" Text="Fieldforce Name"></asp:Label>
                    </td>
                    <td align="left">
                        <%--<asp:DropDownList ID="ddlFFType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlFFType_SelectedIndexChanged"
                            CssClass="ddl" SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="Alphabetical"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Team" Selected="True"></asp:ListItem>
                        </asp:DropDownList>--%>
                        <%--<asp:DropDownList ID="ddlAlpha" runat="server" AutoPostBack="true" Visible="false"
                            CssClass="ddl" OnSelectedIndexChanged="ddlAlpha_SelectedIndexChanged" SkinID="ddlRequired">
                        </asp:DropDownList>--%>
                        <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA"
            ToolTip="Enter Text Here"></asp:TextBox>
                        <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired" Width="300px" CssClass="ddl">
                            <asp:ListItem Value="0" Text="Select FeildForce"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlSF" runat="server" SkinID="ddlRequired" Visible="false"
                            CssClass="ddl">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td height="9">
                    </td>
                        <tr>
                            <td align="left" class="stylespc">
                                <asp:Label ID="lblFYear" runat="server" SkinID="lblMand" Text=" Year" Width="60px"></asp:Label>
                            </td>
                            <td align="left">
                                <asp:DropDownList ID="ddlFYear" runat="server" SkinID="ddlRequired" CssClass="ddl"
                                    Width="60">
                                </asp:DropDownList>
                            </td>
                        </tr>
            </table>
            <table width="50%">
                <tr>
                    <td height="9">
                    </td>
                        <tr align="Center">
                            <td>
                                <asp:Button ID="btnGo" runat="server" Width="70px" Height="25px" Text="View" CssClass="BUTTON"
                                    OnClick="btnGo_Click" />
                            </td>
                        </tr>
            </table>
        </center>
        <br />
        <br />
        <center>
         <%--   <asp:DataList ID="DataList1" runat="server" RepeatColumns="1" GridLines="Both" HeaderStyle-BackColor="#0097AC"
                HeaderStyle-BorderStyle="Solid" HeaderStyle-BorderColor="Black" HeaderStyle-BorderWidth="1px"
                Width="68%" Font-Size="8pt" HeaderStyle-Font-Size="16px" HeaderStyle-Font-Names="Andalus"
                HeaderStyle-Height="24px" AlternatingItemStyle-BorderStyle="Groove" Font-Names="Segoe UI Semibold"
                Font-Bold="True">
                <AlternatingItemStyle BorderStyle="Solid" BackColor="#EFF7EA" />
                <HeaderStyle BackColor="#0097AC" BorderColor="Black" BorderStyle="Solid" BorderWidth="1px"
                    Height="10px" />
                <HeaderTemplate>
                    <table width="100%">
                        <tr>
                            <td>
                                <asp:Label ID="Label1" Text="S.No" Font-Bold="true" Width="40px" Height="30px" runat="server"></asp:Label>
                            </td>
                            <td>
                                <asp:Label ID="lblDocVisit" Text="Field Force Name" Font-Bold="true" Width="149px"
                                    runat="server"></asp:Label>
                            </td>
                            <td>
                                <asp:Label ID="lblsln" Text="HQ" Font-Bold="true" Width="107px" runat="server"></asp:Label>
                            </td>
                            <td>
                                <asp:Label ID="lblunit" Text="Designation" Font-Bold="true" Width="120px" runat="server"></asp:Label>
                            </td>
                            <td>
                                <asp:Label ID="Label3" runat="server" Text="Employee Code" Font-Bold="true" Width="149px"></asp:Label>
                            </td>
                            <td colspan="4" align="center" style="border: 1px solid #00CCFF" width="170px">
                                <asp:Label ID="leavetype" runat="server" Text="Leave Type"></asp:Label>
                            </td>
                        </tr>
                        <tr align="Right">
                            <td>
                                &nbsp;
                            </td>
                            <td>
                                &nbsp;
                            </td>
                            <td>
                                &nbsp;
                            </td>
                            <td>
                                &nbsp;
                            </td>
                            <td>
                                &nbsp;
                            </td>
                            <td align="Center" bgcolor="#D6E9C6">
                                <asp:Label ID="qty" runat="server" Text="CL" Font-Bold="true"></asp:Label>
                            </td>
                            <td align="Center" bgcolor="#D6E9C6">
                                <asp:Label ID="Valuehead" runat="server" Text="PL" Font-Bold="true"></asp:Label>
                            </td>
                            <td align="Center" bgcolor="#D6E9C6">
                                <asp:Label ID="SALEHEAD" runat="server" Text="SL" Font-Bold="true"></asp:Label>
                            </td>
                            <td align="Center" bgcolor="#D6E9C6">
                                <asp:Label ID="lopid" runat="server" Text="LOP" Font-Bold="true"></asp:Label>
                            </td>
                        </tr>
                    </table>
                </HeaderTemplate>
                <ItemStyle BackColor="White" ForeColor="Black" BorderWidth="2px" />
                <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                <ItemTemplate>
                    <table class="table1 Item" width="100%">
                        <tr align="left">
                            <td>
                                <asp:Label ID="lblSLNO" runat="server" Width="50px" Text='<%# Container.ItemIndex+1 %>'></asp:Label>
                            </td>
                            <td>
                                <asp:Label ID="feildforcename" runat="server" Width="175px" Text='<%# Eval("Sf_Name") %>'></asp:Label>
                            </td>
                            <td>
                                <asp:Label ID="Label1" runat="server" Width="95px" Text='<%# Eval("sf_hq") %>'></asp:Label>
                            </td>
                            <td>
                                <asp:Label ID="Label2" runat="server" Width="115px" Text='<%# Eval("Designation_Short_Name") %>'></asp:Label>
                            </td>
                            <td>
                                <asp:Label ID="CL" runat="server" Width="145px" Text='<%# Eval("sf_emp_id") %>'></asp:Label>
                            </td>
                            <asp:HiddenField ID="HiddenField1" runat="server" Value='<%# Eval("SF_Code") %>' />
                            <td>
                                <asp:TextBox ID="clcount" runat="server" Width="35px" Height="25Px" class="ddl"></asp:TextBox>
                            </td>
                            <td>
                                <asp:TextBox ID="plcount" runat="server" Width="35px" Height="25Px" MaxLength="3"
                                    class="ddl"></asp:TextBox>
                            </td>
                            <td>
                                <asp:TextBox ID="slcount" runat="server" Width="35px" Height="25Px" class="ddl"></asp:TextBox>
                            </td>
                            <td>
                                <asp:TextBox ID="lopcount" runat="server" Width="35px" Height="25Px" class="ddl"></asp:TextBox>
                            </td>
                        </tr>
                    </table>
                    <table>
                        <tr>
                            <td>
                            </td>
                        </tr>
                    </table>
                </ItemTemplate>
                <FooterTemplate>
                    <br></br>
                    <br></br>
                    <asp:Label Style="padding-left: 400px;" Visible='<%#bool.Parse((DataList1.Items.Count==0).ToString())%>'
                        runat="server" ID="lblNoRecord" Text="No Record Found!" Font-Bold="True" Font-Size="18px"
                        ForeColor="#009999"></asp:Label>
                </FooterTemplate>
                <SelectedItemStyle Font-Names="Andalus" />
            </asp:DataList>--%>

                 <asp:GridView ID="grdLeave" runat="server" GridLines="Both" HeaderStyle-BackColor="#0097AC"
                HeaderStyle-Font-Bold="true" AutoGenerateColumns="false" OnRowCreated="grdLeave_RowCreated"
                HeaderStyle-BorderStyle="Solid" HeaderStyle-BorderColor="#EFF7EA" HeaderStyle-BorderWidth="1px"
                ShowHeader="false" EmptyDataText="No Records Found" Width="80%" Font-Size="8pt"
                HeaderStyle-Font-Size="16px" HeaderStyle-Font-Names="Andalus" CssClass="mGrid" OnRowDataBound="grdLeave_RowDataBound"
                HeaderStyle-Height="24px" AlternatingItemStyle-BorderStyle="Groove" Font-Names="Segoe UI Semibold"
                Font-Bold="True">
                <AlternatingRowStyle BorderStyle="Solid" BackColor="#EFF7EA" />
                <HeaderStyle BackColor="#0097AC" BorderColor="Black" BorderStyle="Solid" BorderWidth="1px"
                    Height="10px" />
                <Columns>
                    <asp:TemplateField HeaderText="S.No">
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:Label ID="lblSNo" runat="server" Text='<%# ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Field Force Name">
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:Label ID="feildforcename" runat="server" Text='<%# Eval("Sf_Name") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="sf_code" Visible="false">
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:Label ID="labelsf_code" runat="server" Text='<%# Eval("SF_Code") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="HQ">
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("sf_hq") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Designation">
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("sf_Designation_Short_Name") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Employee Code">
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:Label ID="lblsf_emp_id" runat="server" Text='<%# Eval("sf_emp_id") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                     <asp:TemplateField HeaderText="Date of Joining">
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:Label ID="lbldate_joining" runat="server" Text='<%# Eval("sf_joining_date") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Bal 1"  >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px"  />
                        <ItemTemplate>
                            <asp:Label ID="bal1" runat="server" Width="35px" Height="25Px"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Bal 2" >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px"  />
                        <ItemTemplate>
                            <asp:Label ID="bal2" runat="server" Width="35px" Height="25Px"></asp:Label>                            
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Bal 3" >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:Label ID="bal3" runat="server" Width="35px" Height="25Px"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Bal 4" >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:Label ID="bal4" runat="server" Width="35px" Height="25Px"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Bal 5" >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:Label ID="bal5" runat="server" Width="35px" Height="25Px"></asp:Label>
                        </ItemTemplate>
                 </asp:TemplateField>
                          <asp:TemplateField HeaderText="Bal 6" >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px"  />
                        <ItemTemplate>
                            <asp:Label ID="bal6" runat="server" Width="35px" Height="25Px"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                       <asp:TemplateField HeaderText="Bal 7"  >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:Label ID="bal7" runat="server" Width="35px" Height="25Px"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                       <asp:TemplateField HeaderText="Bal 8" >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px"  />
                        <ItemTemplate>
                            <asp:Label ID="bal8" runat="server" Width="35px" Height="25Px"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>






                    <asp:TemplateField HeaderText="Type1" >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:TextBox ID="count1" runat="server" Width="35px" Height="25Px" class="ddl"></asp:TextBox>
                            <asp:HiddenField ID="hidd1" runat="server" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Type2" >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:TextBox ID="count2" runat="server" Width="35px" Height="25Px" MaxLength="10"
                                class="ddl"></asp:TextBox>
                              <asp:HiddenField ID="hidd2" runat="server" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Type3" >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:TextBox ID="count3" runat="server" Width="35px" Height="25Px" class="ddl"></asp:TextBox>
                             <asp:HiddenField ID="hidd3" runat="server" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Type4" >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:TextBox ID="count4" runat="server" Width="35px" Height="25Px" class="ddl"></asp:TextBox>
                             <asp:HiddenField ID="hidd4" runat="server" />
                        </ItemTemplate>
                    </asp:TemplateField>
                     <asp:TemplateField HeaderText="Type5" >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:TextBox ID="count5" runat="server" Width="35px" Height="25Px" class="ddl"></asp:TextBox>
                             <asp:HiddenField ID="hidd5" runat="server" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Type6" >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:TextBox ID="count6" runat="server" Width="35px" Height="25Px" class="ddl"></asp:TextBox>
                             <asp:HiddenField ID="hidd6" runat="server" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Type7" >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:TextBox ID="count7" runat="server" Width="35px" Height="25Px" class="ddl"></asp:TextBox>
                             <asp:HiddenField ID="hidd7" runat="server" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Type8" >
                        <ItemStyle BorderColor="#0097AC" BorderStyle="Solid" BorderWidth="1px" />
                        <ItemTemplate>
                            <asp:TextBox ID="count8" runat="server" Width="35px" Height="25Px" class="ddl"></asp:TextBox>
                             <asp:HiddenField ID="hidd8" runat="server" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                    VerticalAlign="Middle" />
            </asp:GridView>
        </center>
        <br />
        <center>
            <asp:Button ID="submit1" runat="server" Text="Final Submit" Width="90px" Height="25px"
                CssClass="BUTTON" Font-Names="Andalus" OnClick="submit1_Click" /></center>
    </div>
    </form>
</body>
</html>
