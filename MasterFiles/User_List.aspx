<%@ Page Language="C#" AutoEventWireup="true" CodeFile="User_List.aspx.cs" Inherits="MasterFiles_User_List" %>

<%@ Register Src="~/UserControl/pnlMenu.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User List</title>
    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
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
         td.stylespc
        {
            padding-bottom:5px;
            padding-right :5px;
        }
         .marright
        {
            margin-left:85%;
        }
        .btnnew
        {}
    </style>
     <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script src="../../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script type="text/javascript" language="javascript">
        $(function () {
            $('#btnExcel').click(function () {
                var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                location.href = url
                return false
            })
        })
    </script>
      <script type="text/javascript">
          function PrintGridData() {

              var prtGrid = document.getElementById('<%=grdSalesForce.ClientID %>');

              prtGrid.border = 1;
              var prtwin = window.open('', 'PrintGridViewData', 'left=0,top=0,width=800,height=500,tollbar=0,scrollbars=1,status=0,resizable=yes');
              prtwin.document.write(prtGrid.outerHTML);
              prtwin.document.close();
              prtwin.focus();
              prtwin.print();
              prtwin.close();
          }

</script>
    <script type="text/javascript">
function view_Data(v_Act_Code) {
    window.open("Approval_Reporting.aspx?sf_code=" + v_Act_Code, 'ViewChange',
'height=440,width=650,left=150,top=150,screenX=0,screenY=100');

return false;
}

</script>
 <script type="text/javascript">
     function OpenPop(url, newname, settings, sf_code, sf_name, designation_short_name, sf_hq, Reporting_To_SF) {
         window.open(url + "?sf_code=" + sf_code + "&sf_name=" + sf_name + "&designation_short_name=" + designation_short_name + "&sf_hq=" + sf_hq + "&Reporting_To_SF=" + Reporting_To_SF, newname, settings);
         return false;
     }
    </script>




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

                var divi = $('#<%=ddlDivision.ClientID%> :selected').text();
                if (divi == "--Select--") { alert("Select Division Name."); $('#ddlDivision').focus(); return false; }
                var Field = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (Field == "---Select Clear---") { alert("Select Field Force Name."); $('#ddlFieldForce').focus(); return false; }
                var Field = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (Field == "") { alert("Select Field Force Name."); $('#ddlFieldForce').focus(); return false; }
                var State = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (State == "---Select State---") { alert("Select State Name."); $('#ddlFieldForce').focus(); return false; }


            });
        }); 
    </script>
    <script type="text/javascript">

          function OpenNewWindow() {

              //   window.open("DoctorBirthday_View.aspx", "List", "scrollbars=true, resizable=yes,width=700,height=500");

              window.open('UserList_NewWindow.aspx', null, 'height=800, width=600,left=0,top=0, status=no, resizable=yes, scrollbars=yes, toolbar=no,location=no, menubar=no,pnllnk.style.visibility = "hidden";');

              return false;
              
          }

    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <div id="Divid" runat="server">
        </div>
        <center>
            <table cellpadding="1" cellspacing="1" >
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblDivision" runat="server" Text="Division Name " SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlDivision" runat="server" SkinID="ddlRequired" OnSelectedIndexChanged="ddlDivision_SelectedIndexChanged"
                            AutoPostBack="true">
                        </asp:DropDownList>
                    </td>
                </tr>
                  <tr>
                 <td align="left" class="stylespc">
                        <asp:Label ID="lblsubdiv" runat="server" Text="Subdivision Name " SkinID="lblMand"></asp:Label>
                    </td>
                <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlsubdiv" runat="server" SkinID="ddlRequired" 
                           >
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblFilter" runat="server" Text="FieldForce Name" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlFFType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlFFType_SelectedIndexChanged"
                            SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="Alphabetical"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Team" Selected="True"></asp:ListItem>
                            
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlAlpha" runat="server" AutoPostBack="true" Visible="false"
                            OnSelectedIndexChanged="ddlAlpha_SelectedIndexChanged" SkinID="ddlRequired">
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired"
                            OnSelectedIndexChanged="ddlFieldForce_SelectedIndexChanged">
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired">
                        </asp:DropDownList>&nbsp;
						<asp:Button ID="btnGo" runat="server" Text="Go" Width="35px" Height="25px" OnClick="btnGo_Click"
                            CssClass="btnnew" /> &nbsp;
   <asp:ImageButton ID="imgNew" runat="server" BorderStyle="Solid" Visible="false" BorderColor="Red" Width="18px" ImageUrl="~/Images/new window.png" OnClientClick="return OpenNewWindow() ;" />
                    </td>
                    
                </tr>             
                   
                   
            </table>
            <center>
             <asp:CheckBox ID="chkVacant" Text=" Without - Vacant (For Mgr's Only)" Font-Size="Medium" Font-Names="Calibri"
                            ForeColor="Red" Checked="true" runat="server" /> &nbsp;
               
             <asp:CheckBox ID="chkBase" Text="Including Vacant - Base Level" Font-Size="Small" Font-Names="Calibri"
                            ForeColor="Red" Checked="true" runat="server" /> &nbsp;
                               
                        
                               </center>
        
                         <asp:CheckBox ID="chkdoctor" Text=" Without - Dr Count" Font-Size="Medium" Font-Names="Calibri"
                            ForeColor="Red" Checked="true" runat="server" /> &nbsp;  
                           
                             <asp:Button ID="btnmgrgo" runat="server" Text="Go" Width="35px" Height="25px" OnClick="btnmgrgo_Click"
                            CssClass="btnnew" />
                            </center>
        <br />
            <center>
                  <asp:LinkButton ID="btnexceldown" runat="server" Font-Size="Medium" Font-Bold="true" 
                                Text="Download Excel" OnClick="btnExcelDownload_Click" />
                  </center>
            <br />
                 <asp:Panel ID="pnlprint" runat="server" CssClass="marright" Visible="false"  > 
 <%--  <input type="button" id="btnPrint" value="Print" style="width:60px;height:25px; background-color:LightBlue; "    />--%>
    <asp:LinkButton ID="lnkPrint" ToolTip="Print" runat="server" OnClientClick="PrintGridData()" >
     <asp:Image ID="Image3" runat="server" ImageUrl="~/Images/Print.GIF" ToolTip="Print"  Width="20px" style="border-width: 0px;" />
   </asp:LinkButton>
   <asp:LinkButton ID="btnExcel" ToolTip="Pdf" runat="server"  OnClientClick="RefreshParent();">
     <asp:Image ID="Image2" runat="server" ImageUrl="~/Images/excel_Img.png" ToolTip="Excel"  Width="20px" style="border-width: 0px;" />
   </asp:LinkButton>
   <asp:LinkButton ID="imgpdf" ToolTip="Pdf" runat="server"  OnClick="btnPDF_Click">
     <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/Pdf_Img.jpg" ToolTip="Pdf"  Width="20px" style="border-width: 0px;" />
   </asp:LinkButton>
  </asp:Panel>
            <table width="100%" align="center">
                <tbody>
                    <tr>
                        <td colspan="2" align="center">
                        <asp:Panel ID="pnlContents" runat="server">
                        
                            <asp:GridView ID="grdSalesForce" runat="server" Width="95%" HorizontalAlign="Center"
                                EmptyDataText="No Records Found" AutoGenerateColumns="false" OnRowDataBound="grdSalesForce_RowDataBound"
                                BorderStyle="Solid" BorderWidth="1" GridLines="Both" Wrap="true" CssClass="mGrid" AlternatingRowStyle-CssClass="alt">
                                <HeaderStyle Font-Bold="False" />
                                <RowStyle Wrap="false" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                    <asp:TemplateField HeaderText="sf_code"  HeaderStyle-ForeColor="White">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSF_Code" runat="server" Text='<%# Bind("Sf_code") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
			                        <asp:TemplateField HeaderText="Drs Count" HeaderStyle-ForeColor="White" HeaderStyle-Font-Size="12px" HeaderStyle-Width="80px" ItemStyle-HorizontalAlign="Center">
			                                <ItemTemplate>
			                                    <%--<asp:Label ID="lblDrsCnt" runat="server" Font-Size="12px" Font-Bold="true" Width="10%" Font-Names="sans-serif" Forecolor="Red" Text='<%# Bind("Lst_drCount") %>' ></asp:Label>--%>
                                                <asp:HyperLink ID="lblDrsCnt" Target="_blank" runat="server" NavigateUrl='<%# String.Format("~/MasterFiles/Reports/rptMRStatus.aspx?sf_code={0}&sf_name={1}&type={2}&status={3}", Eval("Sf_code"), Eval("Sf_Name"),2,0) %>' Text='<%# Bind("Lst_drCount") %>' />
			                                </ItemTemplate>
			                        </asp:TemplateField>
                                    <asp:TemplateField HeaderText="HQ" HeaderStyle-ForeColor="White" HeaderStyle-Font-Size="12px" ItemStyle-HorizontalAlign="Left">
                                        <HeaderStyle Width="200px" />
                                        <ItemTemplate>
                                            <asp:Label ID="lblPlace" runat="server" Font-Size="10px" Font-Names="Verdana" Forecolor="#000000" Text='<%# Bind("sf_hq") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                        <asp:TemplateField HeaderText="State Name" HeaderStyle-ForeColor="White" HeaderStyle-Font-Size="12px" ItemStyle-HorizontalAlign="Left">
                                        <HeaderStyle Width="130px" />
                                        <ItemTemplate>
                                            <asp:Label ID="lblState" runat="server" Font-Size="10px" Font-Names="Verdana" Forecolor="#000000" Text='<%# Bind("StateName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="FieldForce Name"  HeaderStyle-ForeColor="White" HeaderStyle-Font-Size="12px" ItemStyle-HorizontalAlign="Left">
                                        <HeaderStyle Width="380px" />
                                        <ItemTemplate>
                                            <asp:Label ID="lblFieldForce" runat="server" Font-Size="10px" Font-Names="Verdana" Forecolor="#000000" Text='<%# Bind("Sf_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="DOJ" HeaderStyle-ForeColor="White" HeaderStyle-Font-Size="12px" ItemStyle-HorizontalAlign="Left">
                                        <HeaderStyle Width="100px" />
                                        <ItemTemplate>
                                            <asp:Label ID="lblDOJ" runat="server" Font-Size="10px" Font-Names="Verdana" Forecolor="#000000" Text='<%# Bind("Sf_Joining_Date") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Employee ID" HeaderStyle-ForeColor="White" HeaderStyle-Font-Size="12px" ItemStyle-HorizontalAlign="Left">
                                        <HeaderStyle Width="100px" />
                                        <ItemTemplate>
                                            <asp:Label ID="lblsf_emp_id" runat="server" Font-Size="10px" Font-Names="Verdana" Forecolor="#000000" Text='<%# Bind("sf_emp_id") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Designation" HeaderStyle-ForeColor="White" HeaderStyle-Font-Size="12px" ItemStyle-HorizontalAlign="Left">
                                        <HeaderStyle Width="120px" />
                                        <ItemTemplate>
                                            <asp:Label ID="lblDesignation" runat="server" Font-Size="10px" Font-Names="Verdana" Forecolor="#000000" Text='<%# Bind("Designation_Short_Name") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Reporting" HeaderStyle-ForeColor="White" HeaderStyle-Font-Size="12px" ItemStyle-HorizontalAlign="Left">
                                        <HeaderStyle Width="250px" />
                                        <ItemTemplate>
                                            <asp:Label ID="lblTPReporting" runat="server" Font-Size="10px" Font-Names="Verdana" Forecolor="#000000" Text='<%# Bind("Reporting_To_SF") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                      <asp:TemplateField HeaderText="Category" HeaderStyle-ForeColor="White" HeaderStyle-Font-Size="12px" ItemStyle-HorizontalAlign="Left">
                                        <HeaderStyle Width="250px" />
                                        <ItemTemplate>
                                            <asp:Label ID="lblcategory" runat="server" Font-Size="10px" Font-Names="Verdana" Forecolor="#000000" Text='<%# Bind("category") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="User Name" HeaderStyle-ForeColor="White" HeaderStyle-Font-Size="12px" ItemStyle-HorizontalAlign="Left">
                                        <HeaderStyle Width="120px" />
                                        <ItemTemplate>
                                            <asp:Label ID="lblUserName" Width="120px" runat="server" Font-Size="8pt" Font-Names="Verdana" Forecolor="#000000" Style="font-weight:700" Text='<%# Bind("UsrDfd_UserName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Password" HeaderStyle-ForeColor="White" HeaderStyle-Font-Size="12px" ItemStyle-HorizontalAlign="Left">
                                        <HeaderStyle Width="120px" />
                                        <ItemTemplate>
                                            <asp:Label ID="lblPassword" runat="server" Font-Size="8pt" Font-Names="Verdana" Forecolor="#000000" Style="font-weight:700" Text='<%# Bind("sf_password") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Status" HeaderStyle-ForeColor="White" HeaderStyle-Font-Size="12px" ItemStyle-HorizontalAlign="Left">
                                        <HeaderStyle Width="80px" />
                                        <ItemStyle HorizontalAlign="Center" />
                                        <ItemTemplate>

                                        <asp:LinkButton ID="lblS" runat="server" Font-Size="10px" Font-Underline="false" Font-Names="Verdana" Forecolor="#000000"
                         OnClientClick='<%#  String.Format("return OpenPop(\"{0}\",\"{1}\",\"{2}\",\"{3}\",\"{4}\",\"{5}\",\"{6}\",\"{7}\")","Approval_Reporting.aspx","newWindow","scrollbars=yes,resizable=yes, width=550, height=550", Eval("sf_code").ToString().Trim(), Eval("sf_name"),Eval("designation_short_name"),Eval("sf_hq"),Eval("Reporting_To_SF")) %>'
                        Text='<%# Bind("sf_Tp_Active_flag") %>'> 

                                        <%--    <asp:LinkButton ID="lblS" runat="server" Font-Size="10px" Font-Underline="false" Font-Names="Verdana" Forecolor="#000000"
                                            OnClientClick='<%#string.Format("return view_Data(\"{0}\");",
  DataBinder.Eval(Container.DataItem, "sf_code")) %>'
                                               Text='<%# Bind("sf_Tp_Active_flag") %>'>--%>
                                          
                                             </asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Color" Visible="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblBackColor" runat="server" Font-Size="10px" Font-Names="Verdana" Forecolor="#000000" Text='<%# Bind("desig_color") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Type" Visible="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSFType" runat="server" Font-Size="10px" Font-Names="sans-serif" Forecolor="#000000" Text='<%# Bind("sf_type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     
                                </Columns>
                                <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black"
                                    BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                            </asp:GridView>
                            </asp:Panel>
                        </td>
                    </tr>
                </tbody>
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
</html