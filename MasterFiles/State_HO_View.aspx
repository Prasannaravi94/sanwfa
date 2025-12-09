<%@ Page Language="C#" AutoEventWireup="true" CodeFile="State_HO_View.aspx.cs" Inherits="MasterFiles_State_HO_View" %>

<%@ Register Src="~/UserControl/pnlMenu.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Statewise-Holiday-Fixation</title>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
   <script type="text/javascript" src="../../JScript/Multiselect_tp.js"></script>
    <link rel="stylesheet" href="css/bootstrap-multiselect.css" type="text/css">
    <script type="text/javascript" src="js/bootstrap-multiselect.js"></script>
    <script src="../../JScript/Multiselect_tp1.js"type="text/javascript"></script>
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
        function ValidateEmptyValue() {
            // Get The base and Child controls
            var index = 0;
         var rowscount = document.getElementById("<%= grdSubHoID.ClientID %>").rows.length;
         var TargetBaseControl = document.getElementById('<%=this.grdSubHoID.ClientID%>');
            var TargetChildControl1 = "ListBox1";
            // Get the all the control of the type Input in the basse contrl
            var inputList = TargetBaseControl.getElementsByTagName("input");
            // loop thorught the all textboxes

            var cnt = 0;
            var index = '';
            var index1 = '';
            var Count = 0;
            var validation = 0;
            var validationRej = 0;

            for (i = 2; i <= rowscount; i++) {
                if (i.toString().length == 1) {
                    index = cnt.toString() + i.toString();
                }
                else {

                    index = i.toString();
                }
                var chkapp = document.getElementById('grdSubHoID_ctl' + index + '_ListBox1');

                if (chkapp.value == '') {

                    var Statename = document.getElementById('grdSubHoID_ctl' + index + '_lbl_Name').innerHTML;
                    alert('Please Select ' + Statename + ' Weekoff');
                    //  $('#TxtSrch').focus();
                    return false;
                }
            }
        }
    </script>
    <script type="text/javascript">
        $('[id*=lstbox1]').multipleSelect();
        </script> 

    <link type="text/css" rel="stylesheet" href="../css/style.css" />
    <style type="text/css">
        .txt:focus {
            border-color: #56aff1;
            background-color: #fff4d8;
        }
    </style>
</head>
<body>
    <%--<script type="text/javascript">
        function ValidateEmptyValue() {

            var flag = true;
            var dropdowns = new Array(); //Create array to hold all the dropdown lists.
            var gridview = document.getElementById('<%=grdSubHoID.ClientID%>'); //GridView1 is the id of ur gridview.
            dropdowns = gridview.getElementsByTagName('select'); //Get all dropdown lists contained in GridView1.
            for (var i = 0; i < dropdowns.length; i++) {
                //alert('4');

                if (dropdowns.item(i).value == '-Select-') //If dropdown has no selected value
                {

                    dropdowns.item(i).focus();
                    //                    var myDropDown = document.getElementById("DropDownList1");
                    //                    var length = myDropDown.options.length;
                    //                    myDropDown.size = length;   
                    //                    var x = document.getElementById("DropDownList1");
                    //                    x.size = x.options.length; 
                    //                  

                    flag = false;
                    break; //break the loop as there is no need to check further.

                }
            }
            if (!flag) {
                alert('Select Weekoff');
            }
            return flag;
        }

    </script>--%>



    <form id="form1" runat="server">
        <div>
            <ucl:Menu ID="menu1" runat="server" />
            <br />
            <table width="92%">
                <tr>
                    <td align="right">
                        <asp:Label ID="Lbldivi" runat="server" SkinID="lblMand">Division Name</asp:Label>
                        <asp:DropDownList ID="ddlDivision" runat="server" SkinID="ddlRequired" AutoPostBack="true"
                            OnSelectedIndexChanged="ddlselectindex_1">
                        </asp:DropDownList>
                    </td>
                </tr>
            </table>
            <table align="center" style="width: 100%">
                <tbody>
                    <tr>
                        <td colspan="2" align="center">
                            <asp:GridView ID="grdSubHoID" DataKeyNames="State_Code" runat="server" Width="85%"
                                HorizontalAlign="Center" AutoGenerateColumns="false" EmptyDataText="No Records Found"
                                GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt"
                                OnRowDataBound="grdSubHoID_RowDataBound">
                                <HeaderStyle Font-Bold="false" />
                                <PagerStyle CssClass="pgr"></PagerStyle>
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-ForeColor="White">
                                        <ItemTemplate>
                                            <asp:Label ID="Label1" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="sf_code" Visible="false" HeaderStyle-ForeColor="White">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Text='<%#Eval("State_Code")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="StateName" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lbl_Name" runat="server" Text='<%# Bind("StateName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="ShortName" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lbl_UsrName" runat="server" Text='<%# Bind("ShortName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%-- <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Weekoff" ItemStyle-HorizontalAlign="Left">
                                    <ItemTemplate>
                                        <asp:DropDownList ID="DropDownList1" runat="server" CssClass=txt>
                                            <asp:ListItem>-Select-</asp:ListItem>
                                            <asp:ListItem Text="Sunday" Value="0"></asp:ListItem>
                                            <asp:ListItem Text="Monday" Value="1"></asp:ListItem>
                                            <asp:ListItem Text="Tuesday" Value="2"></asp:ListItem>
                                            <asp:ListItem Text="Wednesday" Value="3"></asp:ListItem>
                                            <asp:ListItem Text="Thursday" Value="4"></asp:ListItem>
                                            <asp:ListItem Text="Friday" Value="5"></asp:ListItem>
                                            <asp:ListItem Text="Saturday" Value="6"></asp:ListItem>
                                        </asp:DropDownList>
                                    </ItemTemplate>
                                </asp:TemplateField>--%>
                                    <asp:TemplateField HeaderStyle-ForeColor="white" HeaderText="Weekoff" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblwkof" runat="server" Text='<%# Bind("Holiday_Mode") %>' Visible="false"></asp:Label>
                                            <asp:ListBox ID="ListBox1" runat="server" class="btn btn-secondary dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" SelectionMode="Multiple" data-placeholder="--select--" CssClass="ddl" Width="150px" Height="200px">
                                                <asp:ListItem Text="Sunday" Value="0"></asp:ListItem>
                                                <asp:ListItem Text="Monday" Value="1"></asp:ListItem>
                                                <asp:ListItem Text="Tuesday" Value="2"></asp:ListItem>
                                                <asp:ListItem Text="Wednesday" Value="3"></asp:ListItem>
                                                <asp:ListItem Text="Thursday" Value="4"></asp:ListItem>
                                                <asp:ListItem Text="Friday" Value="5"></asp:ListItem>
                                                <asp:ListItem Text="Saturday" Value="6"></asp:ListItem>
                                            </asp:ListBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderWidth="2" Font-Bold="true" HorizontalAlign="Center" VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2" align="center">
                            <asp:Button ID="But_update" runat="server" Text="Update" OnClientClick="return ValidateEmptyValue()"
                                OnClick="But_update_Click" />
                        </td>
                    </tr>
                </tbody>
            </table>
            <div class="loading" align="center">
                Loading. Please wait.<br />
                <br />
                <img src="../Images/loader.gif" alt="" />
            </div>
            <link type="text/css" href="../css/multiple-select.css" rel="Stylesheet" />

            <script type="text/javascript" src="../JsFiles/multiple-select_2.js"></script>
            <script type="text/javascript">

                $('[id*=ListBox1]').multipleSelect({ includeSelectAllOption: true });
            </script>
        </div>
    </form>
</body>
</html>
