<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ListedDR_Add_Approval.aspx.cs" Inherits="MasterFiles_MGR_ListedDR_Add_Approval" %>
<%--<%@ Register Src ="~/UserControl/MGR_Menu.ascx" TagName ="Menu" TagPrefix="ucl" %>--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Listed Doctor Addition - Approval</title>
 <link type="text/css" rel="stylesheet" href="../../css/Grid.css" />
     <link type="text/css" rel="stylesheet" href="../../css/style.css" />
      <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>
      <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
       <script type="text/javascript">
           function checkAll(objRef) {
               var GridView = objRef.parentNode.parentNode.parentNode;
               var inputList = GridView.getElementsByTagName("input");
               for (var i = 0; i < inputList.length; i++) {
                   //Get the Cell To find out ColumnIndex
                   var row = inputList[i].parentNode.parentNode;
                   if (inputList[i].type == "checkbox" && objRef != inputList[i]) {
                       if (objRef.checked) {
                           //If the header checkbox is checked
                           //check all checkboxes
                           //and highlight all rows
                           //row.style.backgroundColor = "aqua";
                           inputList[i].checked = true;
                       }
                       else {
                           //If the header checkbox is checked
                           //uncheck all checkboxes
                           //and change rowcolor back to original 
                           //                    if (row.rowIndex % 2 == 0) {
                           //                        //Alternating Row Color
                           //                        row.style.backgroundColor = "#C2D69B";
                           //                    }
                           //                    else {
                           //                        row.style.backgroundColor = "white";
                           //                    }
                           inputList[i].checked = false;
                       }
                   }
               }
           }
    </script>
       <script language="javascript" type="text/javascript">

        function validateTextBox() {
            // Get The base and Child controls
            var index = 0;

            var rowscount = document.getElementById("<%= grdDoctor.ClientID %>").rows.length;
            var TargetBaseControl = document.getElementById('<%=this.grdDoctor.ClientID%>');

            var TargetChildControl1 = "txtRemarks";
            var TargetChildControlCheck = "chkRjtDCR";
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
                var chkapp = document.getElementById('grdDoctor_ctl' + index + '_txtRemarks');
                var chkrej = document.getElementById('grdDoctor_ctl' + index + '_chkListedDR');
               // var chkApprove = document.getElementById('grdDoctor_ctl' + index + '_chkAppDCR');


                if (chkrej.checked) {
                    if (chkapp.value == "") {

                        if (validation == 0) {
                            alert('Enter Reason For Rejection');
                            // $('#txtRemarks').focus();
                            $('#' + chkapp.id).focus();
                           // $(chkapp).focus();
                            //document.getElementById('grdDoctor_ctl' + index + '_TextBox1').style.visibility = "visible";
                          //  document.getElementById('grdDoctor_ctl' + index + '_txtReason').style.backgroundColor = "#ffdab9";
                        }
                        else {
                           // document.getElementById('grdDoctor_ctl' + index + '_TextBox1').style.visibility = "hidden";
                          //  document.getElementById('grdDoctor_ctl' + index + '_txtReason').style.backgroundColor = "#FFFFFF";
                        }
                        validation = validation + 1;
                    }
                }

               
                    //if (chkApprove.checked) {
                    //    if (chkapp.value == "") {
                    //        if (validationRej == 0) {
                    //            alert('Enter Reason For Approve!');
                    //            document.getElementById('grdDoctor_ctl' + index + '_TextBox1').style.visibility = "visible";
                    //            //  $('#TxtSrch').focus();                    
                    //            $(chkapp).focus();
                    //          //  document.getElementById('grdDoctor_ctl' + index + '_txtReason').style.backgroundColor = "#ffdab9";
                    //        }
                    //        else {
                    //            document.getElementById('grdDoctor_ctl' + index + '_TextBox1').style.visibility = "hidden";
                    //           // document.getElementById('grdDoctor_ctl' + index + '_txtReason').style.backgroundColor = "#FFFFFF";
                    //        }
                    //        validationRej = validationRej + 1;
                    //    }
                    //}
               

                if ( !chkrej.checked) {
                   // document.getElementById('grdDoctor_ctl' + index + '_TextBox1').style.visibility = "hidden";
                    document.getElementById('grdDoctor_ctl' + index + '_txtRemarks').style.backgroundColor = "#FFFFFF";
                }
            }
            if (validationRej > 0 || validation > 0) {
                return false;
            }

        }          
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
   <%--  <ucl:Menu ID="menu1" runat="server" /> --%>
   <br />
    <div style="margin-left:90%">
    <asp:ImageButton ID="btnBack" ImageUrl="~/Images/back3.jpg" runat="server" OnClick="btnBack_Click" /> 

     </div>    
        <br />
       
        <table width="100%" align="center">
            <tbody>
                <tr>
                    <td colspan="2" align="center">
                        <asp:GridView ID="grdDoctor" runat="server" Width="85%" HorizontalAlign="Center" EmptyDataText="No Records Found"
                            AutoGenerateColumns="false" GridLines="None" CssClass="mGridImg" AlternatingRowStyle-CssClass="alt" 
                            OnRowCreated="grdDoctor_RowCreated"  OnRowDataBound="grdDoctor_RowDataBound" 
                            AllowSorting="True" OnSorting="grdDoctor_Sorting">
                            <HeaderStyle Font-Bold="False" />
                            <SelectedRowStyle BackColor="BurlyWood" />
                            <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center">
                                    <HeaderTemplate>
                                        <asp:CheckBox ID="chkAll" runat="server" Text="  Select All" onclick="checkAll(this);" />
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <asp:CheckBox ID="chkListedDR" runat="server" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="S.No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Listed Doctor Code" Visible="false">
                                    <ItemTemplate>
                                        <asp:Label ID="lblDocCode" runat="server" Text='<%#Eval("ListedDrCode")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Listed Doctor Name" HeaderStyle-ForeColor="Black">
                                    <ItemTemplate>
                                        <asp:Label ID="lblDocName" runat="server" Text='<%#Eval("ListedDr_Name")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                      <asp:TemplateField HeaderText="Deactivated Date" HeaderStyle-ForeColor="Black" Visible="false">
                                    <ItemTemplate>
                                        <asp:Label ID="lblDeact_Date" runat="server" Text='<%#Eval("ListedDr_Deactivate_Date")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Speciality" HeaderStyle-ForeColor="Black">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSpl" runat="server" Text='<%# Bind("Doc_Special_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Category" HeaderStyle-ForeColor="Black">
                                    <ItemTemplate>
                                        <asp:Label ID="lblcat" runat="server" Text='<%# Bind("Doc_Cat_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Qualification" HeaderStyle-ForeColor="Black">
                                    <ItemTemplate>
                                        <asp:Label ID="lblQua" runat="server" Text='<%# Bind("Doc_QuaName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Class" HeaderStyle-ForeColor="Black">
                                    <ItemTemplate>
                                        <asp:Label ID="lblCls" runat="server" Text='<%# Bind("Doc_ClsName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Territory" HeaderStyle-ForeColor="Black">
                                    <ItemTemplate>
                                        <asp:Label ID="lblterr" runat="server" Text='<%# Bind("territory_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Vistingcard View" ItemStyle-HorizontalAlign="Left"
                                                HeaderStyle-ForeColor="Black" Visible="false">
                                                <ControlStyle></ControlStyle>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblImgpath" runat="server" Text='<%# Bind("visiting_card") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField HeaderText="Visiting Card" ItemStyle-HorizontalAlign="Left"  Visible="true"
                                                HeaderStyle-ForeColor="Black">

                                                <ItemStyle Width="90px" HorizontalAlign="Center" />
                                                <ItemTemplate>
                                                    <asp:Image ID="Image1" Width="25px" Height="25px" runat="server" class="gridImages"
                                                        ImageUrl='<%#Eval("visiting_card") %>' />
                                                    <div id="tooltip" style="display: none;">
                                                        <table>
                                                            <tr>
                                                                <td>
                                                                    <asp:Image ID="imgUserName" Width="490px" Height="150px" ImageUrl='<%#Eval("visiting_card") %>'
                                                                        runat="server" />
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                 <asp:TemplateField SortExpression="Reject_Reason" ItemStyle-Width="120px" HeaderText="Reason for Rejection"
                                    HeaderStyle-ForeColor="Black" ItemStyle-HorizontalAlign="Left">
                                  
                                    
                                    <ItemTemplate>
                                        <asp:TextBox ID="txtRemarks" runat="server" SkinID="TxtBxAllowSymb" MaxLength="50" Width="230px" Text='<%# Bind("Reject_Reason") %>'></asp:TextBox>
                                        <asp:Label ID="txtRemarkslbl" runat="server" Text='<%# Bind("Reject_Reason") %>'></asp:Label>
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
        <asp:Button ID="btnApprove" runat="server" CssClass="BUTTON" Text="Approve - Add Lst Drs" Width="170px" OnClick="btnApprove_Click" />&nbsp;
       <asp:Button ID="btnReject" runat="server" CssClass="BUTTON" Text="Reject" Width="70px" OnClick="btnReject_Click" OnClientClick="javascript:return validateTextBox();"  />
        </center>
  
    </form>
</body>
</html>