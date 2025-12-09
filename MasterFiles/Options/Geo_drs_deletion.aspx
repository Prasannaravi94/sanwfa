<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Geo_drs_deletion.aspx.cs" Inherits="MasterFiles_Options_Geo_drs_deletion" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Geo Tagg Drs Deletion</title>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <link type="text/css" rel="stylesheet" href="../../css/Grid.css" />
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

        });
    </script>

    <script type="text/javascript" language="javascript">
        function validateCheckBoxes() {
            var isValid = false;
            var gridView = document.getElementById('<%= Geodrs.ClientID %>');
            var validator = document.getElementById('RequiredFieldValidator1');
            for (var i = 1; i < gridView.rows.length; i++) {
                var inputs = gridView.rows[i].getElementsByTagName('input');
                if (inputs != null) {
                    if (inputs[0].type == "checkbox") {
                        if (inputs[0].checked) {
                            isValid = true;

                            if (confirm('Do you want to Delete the Selected Drs?')) {

                            }
                            else {
                                return false;
                            }
                            return true;

                            if (confirm('Do you want to Delete the Selected Drs?')) {
                                if (confirm('Are you sure?')) {
                                    ShowProgress();

                                    return true;

                                }
                                else {
                                    return false;
                                }
                            }
                            else {
                                return false;
                            }
                        }
                    }
                }
            }
            alert("Please Select at least one record.");

            return false;
        }
    </script>

    
    <script type="text/javascript" language="javascript">
        function validateCheckBoxesun() {
            var isValid = false;
            var gridView = document.getElementById('<%= GrdUnlst.ClientID %>');
            var validator = document.getElementById('RequiredFieldValidator1');
            for (var i = 1; i < gridView.rows.length; i++) {
                var inputs = gridView.rows[i].getElementsByTagName('input');
                if (inputs != null) {
                    if (inputs[0].type == "checkbox") {
                        if (inputs[0].checked) {
                            isValid = true;

                            if (confirm('Do you want to Delete the Selected Drs?')) {

                            }
                            else {
                                return false;
                            }
                            return true;

                            if (confirm('Do you want to Delete the Selected Drs?')) {
                                if (confirm('Are you sure?')) {
                                    ShowProgress();

                                    return true;

                                }
                                else {
                                    return false;
                                }
                            }
                            else {
                                return false;
                            }
                        }
                    }
                }
            }
            alert("Please Select at least one record.");

            return false;
        }
    </script>
    <script type="text/javascript" language="javascript">
        function validateCheckBoxeschem() {
            var isValid = false;
            var gridView = document.getElementById('<%= GrdChemist.ClientID %>');
              var validator = document.getElementById('RequiredFieldValidator1');
              for (var i = 1; i < gridView.rows.length; i++) {
                  var inputs = gridView.rows[i].getElementsByTagName('input');
                  if (inputs != null) {
                      if (inputs[0].type == "checkbox") {
                          if (inputs[0].checked) {
                              isValid = true;

                              if (confirm('Do you want to Delete the Selected Chemists?')) {

                              }
                              else {
                                  return false;
                              }
                              return true;

                              if (confirm('Do you want to Delete the Selected Chemists?')) {
                                  if (confirm('Are you sure?')) {
                                      ShowProgress();

                                      return true;

                                  }
                                  else {
                                      return false;
                                  }
                              }
                              else {
                                  return false;
                              }
                          }
                      }
                  }
              }
              alert("Please Select at least one record.");

              return false;
          }
    </script>
    <script type="text/javascript" language="javascript">
        function validateCheckBoxesStock() {
            var isValid = false;
            var gridView = document.getElementById('<%= GrdStockist.ClientID %>');
             var validator = document.getElementById('RequiredFieldValidator1');
             for (var i = 1; i < gridView.rows.length; i++) {
                 var inputs = gridView.rows[i].getElementsByTagName('input');
                 if (inputs != null) {
                     if (inputs[0].type == "checkbox") {
                         if (inputs[0].checked) {
                             isValid = true;

                             if (confirm('Do you want to Delete the Selected Stockists?')) {

                             }
                             else {
                                 return false;
                             }
                             return true;

                             if (confirm('Do you want to Delete the Selected Stockists?')) {
                                 if (confirm('Are you sure?')) {
                                     ShowProgress();

                                     return true;

                                 }
                                 else {
                                     return false;
                                 }
                             }
                             else {
                                 return false;
                             }
                         }
                     }
                 }
             }
             alert("Please Select at least one record.");

             return false;
         }
    </script>
    <script type="text/javascript" language="javascript">
        function validateCheckBoxesHos() {
            var isValid = false;
            var gridView = document.getElementById('<%= GrdHospital.ClientID %>');
             var validator = document.getElementById('RequiredFieldValidator1');
             for (var i = 1; i < gridView.rows.length; i++) {
                 var inputs = gridView.rows[i].getElementsByTagName('input');
                 if (inputs != null) {
                     if (inputs[0].type == "checkbox") {
                         if (inputs[0].checked) {
                             isValid = true;

                             if (confirm('Do you want to Delete the Selected Hospitals?')) {

                             }
                             else {
                                 return false;
                             }
                             return true;

                             if (confirm('Do you want to Delete the Selected Hospitals?')) {
                                 if (confirm('Are you sure?')) {
                                     ShowProgress();

                                     return true;

                                 }
                                 else {
                                     return false;
                                 }
                             }
                             else {
                                 return false;
                             }
                         }
                     }
                 }
             }
             alert("Please Select at least one record.");

             return false;
         }
    </script>
    <script type="text/javascript">
        function checkAllHos(objRef) {
            var GridView = objRef.parentNode.parentNode.parentNode;
            var inputList = GridView.getElementsByTagName("input");
            for (var i = 0; i < inputList.length; i++) {
                var row = inputList[i].parentNode.parentNode;
                if (inputList[i].type == "checkbox" && objRef != inputList[i]) {
                    if (objRef.checked) {

                        inputList[i].checked = true;
                    }
                    else {

                        inputList[i].checked = false;
                    }
                }
            }
        }
    </script>
    <script type="text/javascript">
        $(function () {
            var $txt = $('input[id$=txtNew]');
            var $ddl = $('select[id$=ddlFieldForce]');
            var $items = $('select[id$=ddlFieldForce] option');

            $txt.on('keyup', function () {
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
    <script type="text/javascript">
        function checkAll(objRef) {
            var GridView = objRef.parentNode.parentNode.parentNode;
            var inputList = GridView.getElementsByTagName("input");
            for (var i = 0; i < inputList.length; i++) {
                //Get the Cell To find out ColumnIndex
                var row = inputList[i].parentNode.parentNode;
                if (inputList[i].type == "checkbox" && objRef != inputList[i]) {
                    if (objRef.checked) {

                        inputList[i].checked = true;
                    }
                    else {

                        inputList[i].checked = false;
                    }
                }
            }
        }
    </script>
    <script type="text/javascript">
        function checkAllun(objRef) {
            var GridView = objRef.parentNode.parentNode.parentNode;
            var inputList = GridView.getElementsByTagName("input");
            for (var i = 0; i < inputList.length; i++) {
                //Get the Cell To find out ColumnIndex
                var row = inputList[i].parentNode.parentNode;
                if (inputList[i].type == "checkbox" && objRef != inputList[i]) {
                    if (objRef.checked) {

                        inputList[i].checked = true;
                    }
                    else {

                        inputList[i].checked = false;
                    }
                }
            }
        }
    </script>
    <script type="text/javascript">
        function checkAllchem(objRef) {
            var GridView = objRef.parentNode.parentNode.parentNode;
            var inputList = GridView.getElementsByTagName("input");
            for (var i = 0; i < inputList.length; i++) {
                //Get the Cell To find out ColumnIndex
                var row = inputList[i].parentNode.parentNode;
                if (inputList[i].type == "checkbox" && objRef != inputList[i]) {
                    if (objRef.checked) {

                        inputList[i].checked = true;
                    }
                    else {

                        inputList[i].checked = false;
                    }
                }
            }
        }
    </script>
    <script type="text/javascript">
        function checkAllStck(objRef) {
            var GridView = objRef.parentNode.parentNode.parentNode;
            var inputList = GridView.getElementsByTagName("input");
            for (var i = 0; i < inputList.length; i++) {
                //Get the Cell To find out ColumnIndex
                var row = inputList[i].parentNode.parentNode;
                if (inputList[i].type == "checkbox" && objRef != inputList[i]) {
                    if (objRef.checked) {

                        inputList[i].checked = true;
                    }
                    else {

                        inputList[i].checked = false;
                    }
                }
            }
        }
    </script>

    <script type="text/javascript">
        $(document).ready(function () {
            $('input:text:first').focus();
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

            $('#btnGo').click(function () {
                var type = $('#<%=ddlFieldForce.ClientID%> :selected').text();
               if (type == "--Select--") { alert("Select Fieldforce Name."); $('#ddlFieldForce').focus(); return false; }

           });
       });

    </script>
    <style type="text/css">
        .BUTTON {
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div id="Divid" runat="server"></div>
            <br />
            <br />
            <br />
            <center>
                <table>
                    <tr>

                        <td align="left" class="stylespc">
                            <asp:RadioButtonList ID="rdoFenceDel" AutoPostBack="true" runat="server" CssClass="PanelClass" RepeatDirection="Horizontal" Width="389px">
                                <asp:ListItem Value="1" Selected="True">Doctor</asp:ListItem>
                                <asp:ListItem Value="2">Chemist</asp:ListItem>
                                <asp:ListItem Value="3">Stockist</asp:ListItem>
                                <asp:ListItem Value="4">Hospital</asp:ListItem>
                                <asp:ListItem Value="5">Unlisted Doctor</asp:ListItem>
                            </asp:RadioButtonList>
                        </td>

                    </tr>

                </table>
                <table>



                    <tr style="height: 25px">
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblFF" runat="server" Text="FieldForce Name" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA"
                                ToolTip="Enter Text Here"></asp:TextBox>
                            <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired" Width="300px">
                            </asp:DropDownList>
                            <asp:Button ID="btnGo" runat="server" CssClass="BUTTON" Width="30px" Height="25px" Text="Go" OnClick="btnGo_Click" />
                        </td>

                    </tr>
                </table>
            </center>


            <br />
            <center>
                <%--<asp:Button ID="btnGo" runat="server" CssClass="BUTTON" Width="30px" Height="25px" Text="Go" onclick="btnGo_Click"  />--%>
            </center>
            <br />




            <br />
            <asp:Panel ID="PnlDrs" runat="server" Visible="false">
                <table width="100%" align="center">
                    <tbody>
                        <tr>
                            <td align="center">
                                <asp:GridView ID="Geodrs" runat="server" Width="85%" HorizontalAlign="Center"
                                    AutoGenerateColumns="false" EmptyDataText="No Records Found"
                                    GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt">
                                    <HeaderStyle Font-Bold="False" />
                                    <SelectedRowStyle BackColor="BurlyWood" />
                                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="20px" ItemStyle-HorizontalAlign="Left" HeaderStyle-ForeColor="White">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="" HeaderStyle-Width="100px" ItemStyle-HorizontalAlign="Center" HeaderStyle-ForeColor="White">
                                            <HeaderTemplate>
                                                <asp:CheckBox ID="chkAll" Text="Delete All" runat="server" onclick="checkAll(this);" />
                                            </HeaderTemplate>
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkRelease" runat="server" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Doctor Name" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbllstdrName" name="lbllstdrName" runat="server" Text='<%# Bind("listeddr_name") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Doctor Specialty" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbllstdrspec" name="lbllstdrspec" runat="server" Text='<%# Bind("Doc_Spec_ShortName") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Lat" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbl_lat" name="lbl_lat" runat="server" Text='<%# Bind("lat") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Long" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbl_long" name="lbl_long" runat="server" Text='<%# Bind("long") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="MapId" Visible="false">
                                            <ControlStyle Width="50%" CssClass="TEXTAREA"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="mapid" runat="server" Text='<%#   Bind("MapId") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Doctor_Code" Visible="false">
                                            <ControlStyle Width="50%" CssClass="TEXTAREA"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lblDR_Code" runat="server" Text='<%#   Bind("ListeddrCode") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>


                                    </Columns>
                                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                                </asp:GridView>
                            </td>
                        </tr>
                    </tbody>
                </table>

            </asp:Panel>
            <asp:Panel ID="PnlChemist" runat="server" Visible="false">
                <table width="100%" align="center">
                    <tbody>
                        <tr>
                            <td align="center">
                                <asp:GridView ID="GrdChemist" runat="server" Width="85%" HorizontalAlign="Center"
                                    AutoGenerateColumns="false" EmptyDataText="No Records Found"
                                    GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt">
                                    <HeaderStyle Font-Bold="False" />
                                    <SelectedRowStyle BackColor="BurlyWood" />
                                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="20px" ItemStyle-HorizontalAlign="Left" HeaderStyle-ForeColor="White">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="" HeaderStyle-Width="100px" ItemStyle-HorizontalAlign="Center" HeaderStyle-ForeColor="White">
                                            <HeaderTemplate>
                                                <asp:CheckBox ID="chkAllC" Text="Delete All" runat="server" onclick="checkAllchem(this);" />
                                            </HeaderTemplate>
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkReleasech" runat="server" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Chemists Name" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbllChemists_Name" name="lbllChemists_Name" runat="server" Text='<%# Bind("Chemists_Name") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Lat" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbl_lat" name="lbl_lat" runat="server" Text='<%# Bind("lat") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Long" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbl_long" name="lbl_long" runat="server" Text='<%# Bind("long") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="MapId" Visible="false">
                                            <ControlStyle Width="50%" CssClass="TEXTAREA"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="mapid" runat="server" Text='<%#   Bind("MapId") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Chemists Code" Visible="false">
                                            <ControlStyle Width="50%" CssClass="TEXTAREA"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lblChem_Code" runat="server" Text='<%#   Bind("Chemists_Code") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>


                                    </Columns>
                                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                                </asp:GridView>
                            </td>
                        </tr>
                    </tbody>
                </table>

            </asp:Panel>


            <asp:Panel ID="PnlStockist" runat="server" Visible="false">
                <table width="100%" align="center">
                    <tbody>
                        <tr>
                            <td align="center">
                                <asp:GridView ID="GrdStockist" runat="server" Width="85%" HorizontalAlign="Center"
                                    AutoGenerateColumns="false" EmptyDataText="No Records Found"
                                    GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt">
                                    <HeaderStyle Font-Bold="False" />
                                    <SelectedRowStyle BackColor="BurlyWood" />
                                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="20px" ItemStyle-HorizontalAlign="Left" HeaderStyle-ForeColor="White">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="" HeaderStyle-Width="100px" ItemStyle-HorizontalAlign="Center" HeaderStyle-ForeColor="White">
                                            <HeaderTemplate>
                                                <asp:CheckBox ID="chkAllStck" Text="Delete All" runat="server" onclick="checkAllStck(this);" />
                                            </HeaderTemplate>
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkReleasestk" runat="server" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Stockist Name" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbllStockist_Name" name="lbllStockist_Name" runat="server" Text='<%# Bind("Stockist_Name") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Lat" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbl_lat" name="lbl_lat" runat="server" Text='<%# Bind("lat") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Long" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbl_long" name="lbl_long" runat="server" Text='<%# Bind("long") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="MapId" Visible="false">
                                            <ControlStyle Width="50%" CssClass="TEXTAREA"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="mapid" runat="server" Text='<%#   Bind("MapId") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Stockist Code" Visible="false">
                                            <ControlStyle Width="50%" CssClass="TEXTAREA"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lblStockist_Code" runat="server" Text='<%#   Bind("Stockist_Code") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>


                                    </Columns>
                                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                                </asp:GridView>
                            </td>
                        </tr>
                    </tbody>
                </table>

            </asp:Panel>
            <asp:Panel ID="pnlHospital" runat="server" Visible="false">
                <table width="100%" align="center">
                    <tbody>
                        <tr>
                            <td align="center">
                                <asp:GridView ID="GrdHospital" runat="server" Width="85%" HorizontalAlign="Center"
                                    AutoGenerateColumns="false" EmptyDataText="No Records Found"
                                    GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt">
                                    <HeaderStyle Font-Bold="False" />
                                    <SelectedRowStyle BackColor="BurlyWood" />
                                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="20px" ItemStyle-HorizontalAlign="Left" HeaderStyle-ForeColor="White">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="" HeaderStyle-Width="100px" ItemStyle-HorizontalAlign="Center" HeaderStyle-ForeColor="White">
                                            <HeaderTemplate>
                                                <asp:CheckBox ID="chkAllHos" Text="Delete All" runat="server" onclick="checkAllHos(this);" />
                                            </HeaderTemplate>
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkReleasehos" runat="server" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Hospital Name" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbllHospital_Name" name="lbllStockist_Name" runat="server" Text='<%# Bind("Hospital_Name") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Lat" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbl_lat" name="lbl_lat" runat="server" Text='<%# Bind("lat") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Long" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbl_long" name="lbl_long" runat="server" Text='<%# Bind("long") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="MapId" Visible="false">
                                            <ControlStyle Width="50%" CssClass="TEXTAREA"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="mapid" runat="server" Text='<%#   Bind("MapId") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Hospital Code" Visible="false">
                                            <ControlStyle Width="50%" CssClass="TEXTAREA"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lblHospital_Code" runat="server" Text='<%#   Bind("Hospital_Code") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>


                                    </Columns>
                                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                                </asp:GridView>
                            </td>
                        </tr>
                    </tbody>
                </table>

            </asp:Panel>

            <asp:Panel ID="pnlUnlst" runat="server" Visible="false">
                <table width="100%" align="center">
                    <tbody>
                        <tr>
                            <td align="center">
                                <asp:GridView ID="GrdUnlst" runat="server" Width="85%" HorizontalAlign="Center"
                                    AutoGenerateColumns="false" EmptyDataText="No Records Found"
                                    GridLines="None" CssClass="mGrid" PagerStyle-CssClass="pgr" AlternatingRowStyle-CssClass="alt">
                                    <HeaderStyle Font-Bold="False" />
                                    <SelectedRowStyle BackColor="BurlyWood" />
                                    <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="20px" ItemStyle-HorizontalAlign="Left" HeaderStyle-ForeColor="White">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="" HeaderStyle-Width="100px" ItemStyle-HorizontalAlign="Center" HeaderStyle-ForeColor="White">
                                            <HeaderTemplate>
                                                <asp:CheckBox ID="chkAllun" Text="Delete All" runat="server" onclick="checkAllun(this);" />
                                            </HeaderTemplate>
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkReleaseUn" runat="server" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Unlisted Doctor Name" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbllstdrName" name="lbllstdrName" runat="server" Text='<%# Bind("unlisteddr_name") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Doctor Specialty" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbllstdrspec" name="lbllstdrspec" runat="server" Text='<%# Bind("Doc_Spec_ShortName") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Lat" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbl_lat" name="lbl_lat" runat="server" Text='<%# Bind("lat") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Long" HeaderStyle-Width="300px" HeaderStyle-ForeColor="white">
                                            <ControlStyle Width="90%"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <HeaderStyle BorderStyle="Solid" BorderWidth="1px"></HeaderStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lbl_long" name="lbl_long" runat="server" Text='<%# Bind("long") %>'></asp:Label></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="MapId" Visible="false">
                                            <ControlStyle Width="50%" CssClass="TEXTAREA"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="mapid" runat="server" Text='<%#   Bind("MapId") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Doctor_Code" Visible="false">
                                            <ControlStyle Width="50%" CssClass="TEXTAREA"></ControlStyle>
                                            <ItemStyle BorderStyle="Solid" BorderWidth="1px" HorizontalAlign="Left"></ItemStyle>
                                            <ItemTemplate>
                                                <asp:Label ID="lblDR_Code" runat="server" Text='<%#   Bind("unListeddrCode") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>


                                    </Columns>
                                    <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                                </asp:GridView>
                            </td>
                        </tr>
                    </tbody>
                </table>

            </asp:Panel>

            <br />
            <center>
                <table>
                    <tr>
                        <td>
                            <asp:Button ID="btnSubmit" runat="server" Width="90px" Height="25px" Text="Delete" OnClientClick="return validateCheckBoxes()" CssClass="BUTTON" Visible="false"
                                OnClick="btnSubmit_Click" />


                            <asp:Button ID="btnsubmitchemist" runat="server" Width="90px" Height="25px" Text="Delete" OnClientClick="return validateCheckBoxeschem()" CssClass="BUTTON" Visible="false" OnClick="btnsubmitchemist_Click" />


                            <asp:Button ID="btnSubmit1Stockist" runat="server" Width="90px" Height="25px" Text="Delete" OnClientClick="return validateCheckBoxesStock()" CssClass="BUTTON" Visible="false" OnClick="btnSubmit1Stockist_Click" />
                            <asp:Button ID="btnSubmit1Hospital" runat="server" Width="90px" Height="25px" Text="Delete" OnClientClick="return validateCheckBoxesHos()" CssClass="BUTTON" Visible="false" OnClick="btnSubmit1Hospital_Click" />
                            <asp:Button ID="btnSubmit1un" runat="server" Width="90px" Height="25px" Text="Delete" OnClientClick="return validateCheckBoxesun()" CssClass="BUTTON" Visible="false" 
                                OnClick="btnSubmit1un_Click" />

                        </td>
                    </tr>
                </table>
            </center>
            <div class="loading" align="center">
                Loading. Please wait.<br />
                <br />
                <img src="../../Images/loader.gif" alt="" />
            </div>
        </div>
    </form>
</body>
</html>

