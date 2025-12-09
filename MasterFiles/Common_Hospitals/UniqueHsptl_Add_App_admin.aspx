<%@ Page Language="C#" AutoEventWireup="true" CodeFile="UniqueHsptl_Add_App_admin.aspx.cs" Inherits="MasterFiles_UniqueChem_Add_App_admin" %>
<%--<%@ Register Src ="~/UserControl/MGR_Menu.ascx" TagName ="Menu" TagPrefix="ucl" %>--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>New Unique Hospitals - Approval</title>
 <link type="text/css" rel="stylesheet" href="../../css/Grid.css" />
     <link type="text/css" rel="stylesheet" href="../../css/style.css" />
    
     <script src="../../JsFiles/jquery-1.4.1.min.js" type="text/javascript"></script>
      <script type="text/javascript">
          function openWindow(C_Hospital_Code, Hospitals_Code) {
              var mrcode = $("#hdnSfCode").val();
              var mode = $("#hdnMode").val();
              //   window.open('Common_Doctor_Updation_FDC.aspx?Code=' + code, 'open_window', ' width=640, height=480, left=0, top=0');
              if (mode == "Existing") {
//                  var popUpObj;
//                  var randomnumber = Math.floor((Math.random() * 100) + 1);

                  //popUpObj = window.open("VisitDetailsReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
                  popUpObj = window.open("../Common_Hospitals/Common_Hospital_Add_Ex.aspx?C_Hospital_Code=" + C_Hospital_Code + "&Hospitals_Code=" + Hospitals_Code + "&Mrcode=" + mrcode + "&Mode=" + mode,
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
              else if (mode == "New") {
                  var popUpObj;
                  //  var randomnumber = Math.floor((Math.random() * 100) + 1);

                  //popUpObj = window.open("VisitDetailsReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
                  popUpObj = window.open("Unique_Hsptl_View_admin.aspx?C_Hospital_Code=" + C_Hospital_Code + "&Hospitals_Code=" + Hospitals_Code + "&Mrcode=" + mrcode + "&type=" + 1,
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

          }

</script>
   <script type="text/javascript">
        function checkAll() {
            var grid = document.getElementById('<%= grdChem.ClientID %>');
            if (grid != null) {
                var inputList = grid.getElementsByTagName("input");
                var cnt = 0;
                var index = '';
                var chkall = document.getElementById('grdChem_ctl01_chkAll');
   
                for (i = 2; i <= inputList.length; i++) {
                    if (i.toString().length == 1) {
                        index = cnt.toString() + i.toString();
                    }
                    else {
                        index = i.toString();
                    }
                    var chkapp = document.getElementById('grdChem_ctl' + index + '_chkAppDCR');
                 
                    if (chkall.checked) {
                        chkapp.checked = true;
                       

                      
                    }
                    else {
                        chkapp.checked = false;

                       
                    }
               
                }
            }
        }
          function checkapp() {
            var grid = document.getElementById('<%= grdChem.ClientID %>');

            if (grid != null) {

                var inputList = grid.getElementsByTagName("input");
 
                var chkall = document.getElementById('grdChem_ctl01_chkAll');
                var cnt = 0;
                var index = '';
                var Count = 0;
                var CountVisi = 0;

                for (i = 2; i < inputList.length; i++) {

                    if (i.toString().length == 1) {
                        index = cnt.toString() + i.toString();
                    }
                    else {

                        index = i.toString();
                    }


                    var chkapp = document.getElementById('grdChem_ctl' + index + '_chkAppDCR');
          


                    if (chkapp.checked) {

                    

                        CountVisi = CountVisi + 1;
                    }

                    else {
                        Count = Count + 1;
                    }

             

                    if (Count > 0) {
                        chkall.checked = false;
                    }
                    else {
                        chkall.checked = true;
                    }
                  
                }
            }
        }
        </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
 <%-- <ucl:Menumas ID="menumas" runat="server" /> --%>
     <br />
  
          <div style="margin-left:90%">
    <asp:ImageButton ID="btnBack" ImageUrl="~/Images/back3.jpg" runat="server" OnClick="btnBack_Click" /> 

     </div>    
        <br />

        <table width="100%" align="center">
            <tbody>
                <tr>
                    <td colspan="2" align="center">
                      <asp:HiddenField runat="server" ID="hdnSfCode" />
                      <asp:HiddenField runat="server" ID="hdnMode" />
                        <asp:GridView ID="grdChem" runat="server" Width="85%" HorizontalAlign="Center" EmptyDataText="No Records Found"
                            AutoGenerateColumns="false" GridLines="None" CssClass="mGridImg" AlternatingRowStyle-CssClass="alt" 
                            OnRowCreated="grdChem_RowCreated"  OnRowDataBound="grdChem_RowDataBound" 
                            AllowSorting="True" >
                            <HeaderStyle Font-Bold="False" />
                            <SelectedRowStyle BackColor="BurlyWood" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                              <asp:TemplateField HeaderText="Approve" ItemStyle-HorizontalAlign="Center">
                                    <HeaderTemplate>
                                        <asp:CheckBox ID="chkAll" runat="server" Text="  Approve All" onclick="checkAll(this);" />
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <asp:CheckBox ID="chkAppDCR" runat="server" onclick="checkapp(this); " />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="S.No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Hospital Code" Visible="false">
                                    <ItemTemplate>
                                        <asp:Label ID="lblChemCode" runat="server" Text='<%#Eval("Hospitals_Code")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Common Hsptl Code" Visible="false">
                                    <ItemTemplate>
                                        <asp:Label ID="lblCommon" runat="server" Text='<%#Eval("C_Hospital_Code")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Hospital Name" >
                                    <ItemTemplate>
                                        <asp:Label ID="lblChemName" runat="server" Text='<%#Eval("Hospitals_Name")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                    
                                 
                                <asp:TemplateField HeaderText="Mobile" >
                                    <ItemTemplate>
                                        <asp:Label ID="lblMob" runat="server" Text='<%# Bind("Hospitals_Mobile") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <%-- <asp:TemplateField HeaderText="Contact Person" >
                                    <ItemTemplate>
                                        <asp:Label ID="lblCont" runat="server" Text='<%# Bind("Hospitals_Contact") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>--%>
                           
                                <asp:TemplateField HeaderText="Territory" >
                                    <ItemTemplate>
                                        <asp:Label ID="lblterr" runat="server" Text='<%# Bind("territory_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                   <asp:TemplateField>
                                    <ItemTemplate>
                                                 <%--       <a href="#" onclick='openWindow("<%# Eval("C_Doctor_Code") %>");'>Detail View</a>--%>
                                                       <asp:LinkButton ID="lnkcount" runat="server" CausesValidation="False" Text='Click Here to Approve'
                                         OnClientClick='<%# "return openWindow(\"" + Eval("C_Hospital_Code") + "\",\"" +  Eval("Hospitals_Code")  + "\");" %>' >
                                        </asp:LinkButton>

                                    </ItemTemplate>
                                    </asp:TemplateField>
                            </Columns>
                             <EmptyDataRowStyle ForeColor="Black" BackColor="AliceBlue" Height="5px" BorderColor="Black" BorderStyle="Solid" BorderWidth="2" Font-Bold="True" HorizontalAlign="Center" VerticalAlign="Middle" />
                        </asp:GridView>
                    </td>
                </tr>
            </tbody>
        </table>

  </div>
  <br />
    <center>
        
        <asp:Button ID="btnApprove" runat="server"  BackColor="LightBlue" Text="Approve - Unique Hospitals" Width="180px" Height="25px" 
            onclick="btnApprove_Click" />&nbsp;&nbsp;
  </center>
  
    </form>
</body>
</html>