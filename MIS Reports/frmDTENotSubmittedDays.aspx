<%@ Page Language="C#" AutoEventWireup="true" CodeFile="frmDTENotSubmittedDays.aspx.cs" Inherits="MIS_Reports_frmDTENotSubmittedDays" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ Register Src="~/UserControl/pnlMenu.ascx" TagName="Menu" TagPrefix="ucl" %>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link type="text/css" rel="stylesheet" href="../css/style.css" />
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
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
   <%-- <script type="text/javascript">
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

                var mode = $('#<%=ddlmode.ClientID%> :selected').text();
                if (mode == "---Select---") { alert("Select Mode."); $('#ddlmode').focus(); return false; }

                var SName = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (SName == "---Select Clear---") { alert("Select Field Force Name."); $('#ddlFieldForce').focus(); return false; }




            });
        }); 
    </script>--%>
</head>
<body>
    <form id="form1" runat="server">
    <div>
     <div id="Divid" runat="server">
        </div>
         <center>
            <br />
            <table id="tblSFRpt" cellpadding="0" cellspacing="8">
                <tr>
                    <td align="left" class="lblSpace">
                        <asp:Label ID="lblDivision" runat="server" Visible="true" Text="Division Name " SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left">
                        <asp:DropDownList ID="ddlDivision" Visible="true" runat="server" SkinID="ddlRequired" OnSelectedIndexChanged="ddlDivision_SelectedIndexChanged" 
                            AutoPostBack="true">
                        </asp:DropDownList>
                    </td>
                </tr>
                
                <tr>
                    <td align="left">
                        <asp:Label ID="lblState" runat="server" Text="Field Force Name" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left">
                        <asp:DropDownList ID="ddlFFType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlFFType_SelectedIndexChanged"
                            SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="Alphabetical"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Team" Selected="True"></asp:ListItem>
                            <%--<asp:ListItem Value="2" Text="HQ"></asp:ListItem>--%>
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlAlpha" runat="server" AutoPostBack="true" Visible="false"
                             SkinID="ddlRequired">
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlFieldForce" runat="server" AutoPostBack="false" SkinID="ddlRequired">
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblMonth" runat="server" SkinID="lblMand" Text="Month"></asp:Label>
                    </td>
                    <td align="left">
                        <asp:DropDownList ID="ddlMonth" runat="server" SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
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
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblYear" runat="server" SkinID="lblMand" Text="Year"></asp:Label>
                    </td>
                    <td align="left">
                        <asp:DropDownList ID="ddlYear" runat="server" SkinID="ddlRequired">
                            <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                
            </table>
            <br />
           <asp:Button ID="btnSubmit" runat="server" Width="70px" Height="25px" Text="View"
                CssClass="BUTTON" onclick="btnSubmit_Click"  
                        />&nbsp&nbsp&nbsp
                <asp:LinkButton ID="btnExcel" BorderColor="Black" Visible="false" BorderWidth="1PX" BackColor="LightYellow" Text="Excel" OnClick="btnExcel_Click" runat="server" Style="text-align:center; width: 60px; height: 22px; text-decoration:none;color:Black"></asp:LinkButton>

        </center>
         <br />
        <br />
        <asp:GridView ID="GrdDoctor" runat="server" Width="90%" HorizontalAlign="Center"
                AutoGenerateColumns="false" PageSize="10" EmptyDataText="No Records Found" GridLines="Both"
                CssClass="mGrid" AlternatingRowStyle-CssClass="alt" OnRowCreated="GrdDoctor_RowCreated" OnRowDataBound="GrdDoctor_OnRowDataBound" ShowHeader="false">
                <FooterStyle HorizontalAlign="Center" />
                <Columns>                
                    <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Left" HeaderStyle-BackColor="#336277"
                        HeaderStyle-ForeColor="White">
                        <ControlStyle Width="10%"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="SF_Code" ItemStyle-HorizontalAlign="Left" HeaderStyle-BackColor="#336277"
                        HeaderStyle-ForeColor="White" Visible="false">
                        <ControlStyle Width="20%"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblSfCode" runat="server" Text='<%# Bind("Sf_Code") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Emp_Code" ItemStyle-HorizontalAlign="Left" HeaderStyle-BackColor="#336277"
                        HeaderStyle-ForeColor="White" Visible="true">
                        <ControlStyle Width="20%"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblUsrDfd_UserName" runat="server" Text='<%# Bind("sf_emp_id") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="FieldForce Name" ItemStyle-HorizontalAlign="Left"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="250px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblSf" runat="server" Text='<%# Bind("sf_name") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                   <asp:TemplateField HeaderText="HQ" ItemStyle-HorizontalAlign="Left"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="110px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblSf_HQ" runat="server" Text='<%# Bind("Sf_HQ") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Desig" ItemStyle-HorizontalAlign="Center"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="50px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lbldesig_color" runat="server" Text='<%# Bind("sf_Designation_Short_Name") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="sf_TP_Active_Dt" ItemStyle-HorizontalAlign="Left"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White" Visible="false">
                        <ControlStyle Width="70px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblsf_TP_Active_Dt" runat="server" Text='<%# Bind("sf_TP_Active_Dt") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    
                     <asp:TemplateField HeaderText="Joining_Date" ItemStyle-HorizontalAlign="Left"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="70px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblDOJ" runat="server" Text='<%# Bind("sf_joining_date") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                     <asp:TemplateField HeaderText="Resigned_Date" ItemStyle-HorizontalAlign="Left" 
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="70px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblResigned_Date" runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                     
                     <asp:TemplateField HeaderText="State_Name" ItemStyle-HorizontalAlign="Left"  
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="150px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblState_Name" runat="server" Text='<%# Bind("State_Name") %>'></asp:Label>
                        </ItemTemplate>
                       
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Reporting_Manager1" ItemStyle-HorizontalAlign="Left" 
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="150px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblReporting_Manager1" runat="server" Text='<%# Bind("Reporting_Manager1") %>'></asp:Label>
                        </ItemTemplate>
                       
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Reporting_Manager2" ItemStyle-HorizontalAlign="Left" 
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="158px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblReporting_Manager2" runat="server" Text='<%# Bind("Reporting_Manager2") %>'></asp:Label>
                        </ItemTemplate>                        
                    </asp:TemplateField>

                     
                    
                     <asp:TemplateField HeaderText="DCR Not Submit Days" ItemStyle-HorizontalAlign="Center"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="10%"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblDCR_Not_Submit" Visible="true" runat="server" Text='<%# Bind("DCR_Not_Submit") %>'></asp:Label>                            
                        </ItemTemplate>                       
                    </asp:TemplateField>  
                    
                    <asp:TemplateField HeaderText="TP Not Submit Days" ItemStyle-HorizontalAlign="Center"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="10%"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblTP_Not_Submit" Visible="false" runat="server" Text='<%# Bind("TP_Not_Submit") %>'></asp:Label>
                            <asp:Label ID="imgTP_Not_Submit" Font-Bold="true"  Visible="false" Text="Y" runat="server" />
                        </ItemTemplate>                       
                    </asp:TemplateField>                 

                    <asp:TemplateField HeaderText="MR" ItemStyle-HorizontalAlign="Center"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="10%"></ControlStyle>
                        <ItemTemplate>
                          <asp:Label ID="lblApplied" Visible="false" runat="server" Text='<%# Bind("MR") %>'></asp:Label>
                           <asp:Label ID="imgAdmin1" Font-Bold="true" Visible="true" Text="-" runat="server" />                           
                        </ItemTemplate>                        
                    </asp:TemplateField>

                   
                    <asp:TemplateField HeaderText="Manager" ItemStyle-HorizontalAlign="Center"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="10%"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="lblMR" Visible="false" runat="server" Text='<%# Bind("MGR") %>'></asp:Label>
                            <asp:Label ID="imgAdmin2" Font-Bold="true" Visible="true" Text="-" runat="server" />
                        </ItemTemplate>                       
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Admin" ItemStyle-HorizontalAlign="Center"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="10%"></ControlStyle>
                        <ItemTemplate>
                          <asp:Label ID="lblMGR" Visible="false" runat="server" Text='<%# Bind("Admin_Mgr") %>'></asp:Label>
                          <asp:Label ID="imgAdmin3" Font-Bold="true" Visible="true" Text="-" runat="server" />
                        </ItemTemplate>                        
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Last_DCR_Date" ItemStyle-HorizontalAlign="Left" Visible="false"
                        HeaderStyle-BackColor="#336277" HeaderStyle-ForeColor="White">
                        <ControlStyle Width="70px"></ControlStyle>
                        <ItemTemplate>
                            <asp:Label ID="Last_DCR_Date" runat="server" Text='<%# Bind("Last_DCR_Date") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>
                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                    VerticalAlign="Middle" />
            </asp:GridView>

        <div class="loading" align="center">
            Loading. Please wait.<br />
            <br />
            <img src="../../Images/loader.gif" alt="" />
        </div>
    </div>
    </form>
</body>
</html>
