<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ModeofTravel_Setup.aspx.cs" Inherits="MasterFiles_ModeofTravel_Setup" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Mode of Travel - Setup</title>
    <link type="text/css" rel="Stylesheet" href="../css/style.css" />

</head>
<body>
<script type="text/javascript">
    function ShowHideTextBox(ddlId) {
        var ddl = document.getElementById(ddlId.id);

        if (ddl.value == "FA")  //your condition
        {
            document.getElementById('txtfixed_amt').style.display = 'none';
            document.getElementById('txtfixed_amt1').style.display = 'none';
            document.getElementById('txtfixed_amt2').style.display = 'none';
        }
        else {
            document.getElementById('txtfixed_amt').style.display = '';
            document.getElementById('txtfixed_amt1').style.display = '';
            document.getElementById('txtfixed_amt2').style.display = '';

        }
    }
    </script>
    <form id="form1" runat="server">
    <div>
        <ucl:Menu ID="menu1" runat="server" />
        <br />
        <center>
            <table width="90%" >
              
                <tr>
                    <td height="20px">
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <asp:Label ID="lblSelect" Text="Select the Designation" ForeColor="Red" Font-Size="Large"
                            runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="center" colspan="2">
                        <asp:GridView ID="grdWTAllowance" Width="39%" runat="server" AutoGenerateColumns="false"
                            BorderStyle="Solid" CssClass="mGrid" AlternatingRowStyle-CssClass="alt" GridLines="None" ShowHeader="false" 
                         OnRowCreated="grvMergeHeader_RowCreated" OnRowDataBound="grdWTAllowance_RowDataBound" > 
                              <HeaderStyle Font-Bold="true" />
                                <PagerStyle CssClass="pgr"></PagerStyle>
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="7%">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSNo" runat="server" Text='<%# ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Mode Type" HeaderStyle-Width="50%" ItemStyle-HorizontalAlign="Left">
                                    <ItemTemplate>
                                        <asp:Label forecolor="red" font-size="9pt" style="white-space:pre" font-name="Lucida Console" tooltip="Mode Of Travel Types"  ID="lblWorktype_Name" runat="server" Text='<%# Eval("Mode_Type")%>'></asp:Label>
                                           <asp:HiddenField ID="Mode_ID" runat="server" Value='<%# Bind("Mode_ID") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                               
                                <asp:TemplateField HeaderText="Automatic(HQ)" HeaderStyle-Width="90%" ItemStyle-HorizontalAlign="Center" >
                                    <ItemTemplate  >
                                        <asp:CheckBox ID="chkAHQ"  Width="50px"   runat="server"   OnCheckedChanged="chkAHQ_CheckedChanged" AutoPostBack="false" ></asp:CheckBox>
                                         <asp:HiddenField ID="EditHQ" runat="server" Value='<%# Bind("Edit_HQ") %>' />
                                    </ItemTemplate>

                                </asp:TemplateField>
                                  <asp:TemplateField HeaderText="Automatic(EX)" HeaderStyle-Width="90%" ItemStyle-HorizontalAlign="Center" >
                                    <ItemTemplate  >
                                         <asp:CheckBox ID="chkAEX"  Width="50px"  runat="server"  OnCheckedChanged="chkAHQ_CheckedChanged" AutoPostBack="false" ></asp:CheckBox>
                                         <asp:HiddenField ID="EditEX" runat="server" Value='<%# Bind("Edit_EX") %>' />
                                    </ItemTemplate>

                                </asp:TemplateField>
                                  <asp:TemplateField HeaderText="Automatic(OS)" HeaderStyle-Width="90%" ItemStyle-HorizontalAlign="Center" >
                                    <ItemTemplate  >
                                         <asp:CheckBox ID="chkAOS"  Width="50px"  runat="server"  OnCheckedChanged="chkAHQ_CheckedChanged" AutoPostBack="false" ></asp:CheckBox>
                                         <asp:HiddenField ID="EditOS" runat="server" Value='<%# Bind("Edit_OS") %>' />
                                    </ItemTemplate>

                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Editable(HQ)" HeaderStyle-Width="90%" ItemStyle-HorizontalAlign="Center" >
                                    <ItemTemplate  >
                                         <asp:CheckBox ID="EdiHQ"  Width="50px"  runat="server"  OnCheckedChanged="chkAHQ_CheckedChanged" AutoPostBack="false" ></asp:CheckBox>
                                         <asp:HiddenField ID="AutoHQ" runat="server" Value='<%# Bind("Auto_HQ") %>' />
                                    </ItemTemplate>

                                </asp:TemplateField>
                           
                                  <asp:TemplateField HeaderText="Editable(EX)" HeaderStyle-Width="90%" ItemStyle-HorizontalAlign="Center" >
                                    <ItemTemplate  >
                                        <asp:CheckBox ID="EdiEX"  Width="50px"  runat="server"  OnCheckedChanged="chkAHQ_CheckedChanged" AutoPostBack="false" ></asp:CheckBox>
                                         <asp:HiddenField ID="AutoEX" runat="server" Value='<%# Bind("Auto_EX") %>' />
                                    </ItemTemplate>

                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Editable(OS)" HeaderStyle-Width="90%" ItemStyle-HorizontalAlign="Center" >
                                    <ItemTemplate  >
                                        <asp:CheckBox ID="EdiOS"  Width="50px"  runat="server"  OnCheckedChanged="chkAHQ_CheckedChanged" AutoPostBack="false" ></asp:CheckBox>
                                         <asp:HiddenField ID="AutoOS" runat="server" Value='<%# Bind("Auto_OS") %>' />
                                    </ItemTemplate>

                                </asp:TemplateField>


                            </Columns>

                        </asp:GridView>
                    </td>
                </tr>
                <tr>
                <td></td>
                </tr>
                <tr>
                <td Height="13"></td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <asp:Button ID="btnSave" Text="Save" Width="70px" CssClass="BUTTON" runat="server"
                            OnClick="btnSave_Click" />
                    </td>
                </tr>
            </table>
        </center>
           <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../Images/loader.gif" alt="" />
        </div>
    </div>
    </form>
</body>
                                <script type="text/javascript">
                                    function terr_onchange($e) {
                                        alert("ssss");
                                        //alert($e);
                                        //InitializeVariables();
                                        if ($e.value == "OS") {
                                            //alert(lblError);
                                            var txt = document.getElementById("txtfixed_amt");
                                            alert(txt);
                                            //txt.visible = true;
                                            //alert("ttt111");
                                        }
                                    }

                                    function terr_onchange11(txt) {


                                        if (txt.value == null || isNaN(txt.value)) {
                                            lblError.style.visibility = "visible";
                                        }
                                    }
</script>
</html>
