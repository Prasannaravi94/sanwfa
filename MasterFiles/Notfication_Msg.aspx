<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Notfication_Msg.aspx.cs" Inherits="Notfication_Msg" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Notification Message</title>

    <link href="JScript/BootStrap/dist/css/bootstrap.css" rel="stylesheet" type="text/css" />
    <link href="JScript/DateJs/AlertCSS.css" rel="stylesheet" type="text/css" />
    <script src="JScript/DateJs/ValidationAlertJs.js" type="text/javascript"></script>
    <link href="/../netdna.bootstrapcdn.com/bootstrap/3.2.0/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="/../cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/css/bootstrap-select.min.css" />
    <script type="text/javascript" src="//ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
  
    <script type="text/javascript">
        $(document).ready(function () {

            var ddlVal = $("#ddlwise").val();
            if (ddlVal == "1") {
                $("#desig").css("display", "block");
                $("#state").css("display", "none");
                $("#sub").css("display", "none");
                $("#field").css("display", "none");
            }
            else if (ddlVal == "2") {
                $("#desig").css("display", "none");
                $("#state").css("display", "block");
                $("#sub").css("display", "none");
                $("#field").css("display", "none");
               
            }
            else if (ddlVal == "3") {
                $("#desig").css("display", "none");
                $("#state").css("display", "none");
                $("#sub").css("display", "block");
                $("#field").css("display", "none");
               
            }
            else if (ddlVal == "4") {
                $("#desig").css("display", "none");
                $("#state").css("display", "none");
                $("#sub").css("display", "none");
                $("#field").css("display", "block");
            }
            else {
                $("#desig").css("display", "none");
                $("#state").css("display", "none");
                $("#sub").css("display", "none");
                $("#field").css("display", "block");
                 }
        });


        $(function () {
            $("#ddlwise").change(function () {
                var ddlVal = $("#ddlwise").val();
                if (ddlVal == "1") {
                    $("#desig").css("display", "block");
                    $("#state").css("display", "none");
                    $("#sub").css("display", "none");
                    $("#field").css("display", "none");
                }
                else if (ddlVal == "2") {
                    $("#desig").css("display", "none");
                    $("#state").css("display", "block");
                    $("#sub").css("display", "none");
                    $("#field").css("display", "none");
                  
                }
                else if (ddlVal == "3") {
                    $("#desig").css("display", "none");
                    $("#state").css("display", "none");
                    $("#sub").css("display", "block");
                    $("#field").css("display", "none");

                }
                else if (ddlVal == "4") {
                    $("#desig").css("display", "none");
                    $("#state").css("display", "none");
                    $("#sub").css("display", "none");
                    $("#field").css("display", "block");

                }
                else {
                    $("#desig").css("display", "none");
                    $("#state").css("display", "none");
                    $("#sub").css("display", "none");
                    $("#field").css("display", "block");
                   
                }
            });
        });
       
    </script>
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
            $('#btnSubmit').click(function () {
            
                if ($("#txtmsg").val() == "") { alert("Enter Notification Message."); $('#txtmsg').focus(); return false; }
                var SpeIgnore = /^[^\"\\']+$/;
if (SpeIgnore.test($("#txtmsg").val()) == false) { alert("Notification Message should allow other special character. Except Backslash, single quotes and double quotes."); $('#txtmsg').focus(); return false; }
                if ($("#txtEffFrom").val() == "") { alert("Enter Effective From."); $('#txtEffFrom').focus(); return false; }
                if ($("#txtEffTo").val() == "") { alert("Enter Effective To."); $('#txtEffTo').focus(); return false; }

            });
          
           
        });
    </script>



<style type="text/css">
body
{
    
    font-size: 12pt;
}
.Grid th
{
    color: #fff;
    background-color: #A6A6D2;
   
}
/* CSS to change the GridLines color */
.Grid, .Grid th, .Grid td
{
    font-size: small; font-family:Calibri;
    font-weight:bold;
    border:1px solid ;
}
.GridHeader
 {
            text-align:center !important;   
 }

.hover {
    cursor: text;
}
</style>
     <%--  <script type="text/javascript">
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
          
    </script>--%>


  

    
</head>
<body>
    <form id="form1" runat="server">
          <script type="text/javascript">
              function checkAll() {
                  var grid = document.getElementById('<%= grdnotify.ClientID %>');
                  if (grid != null) {
                      var inputList = grid.getElementsByTagName("input");
                      var cnt = 0;
                      var counter = 0;
                      var index = '';
                      var chkall = document.getElementById('grdnotify_ctl01_checkAll');

                      for (i = 2; i < inputList.length + 1; i++) {
                          if (i.toString().length == 1) {
                              index = cnt.toString() + i.toString();
                          }
                          else {
                              index = i.toString();
                          }
                          var chkapp = document.getElementById('grdnotify_ctl' + index + '_chkSf');


                          if (chkall.checked) {

                              chkapp.checked = true;

                             
                              $("#<%=grdnotify.ClientID%> input[id*='checkAll']:checkbox").each(function (index) {
                                  if ($(this).is(':checked'))

                                        counter++;
                                   
                                });
                             

                          }

                          else {
                              chkapp.checked = false;
                          }
                      }
                      document.getElementById('lblfieldcnt').textContent = "No.Of fieldforce Selected:";
                      document.getElementById('lblSelectedCount').textContent = counter;
                      
                     // alert(counter);
                  }
              }
              function checkapp() {
                  var grid = document.getElementById('<%= grdnotify.ClientID %>');

                    if (grid != null) {

                        var inputList = grid.getElementsByTagName("input");

                        var cnt = 0;
                        var counter2 = 0;
                        var index = '';

                        for (i = 2; i < inputList.length+1; i++) {

                            if (i.toString().length == 1) {
                                index = cnt.toString() + i.toString();
                            }
                            else {

                                index = i.toString();
                            }

                            var chkapp = document.getElementById('grdnotify_ctl' + index + '_chkSf');
                            var chkall = document.getElementById('grdnotify_ctl01_checkAll');

                            if (chkapp.checked) {

                                        counter2++;

                            }
                            else {

                                chkall.checked = false;
                            }
                        }

                        document.getElementById('lblfieldcnt').textContent = "No.Of fieldforce Selected:";
                        document.getElementById('lblSelectedCount').textContent =  counter2;
                        
                    }
                }
        </script>
          <script type="text/javascript">
            function showModalPopUp() {
            
            popUpObj = window.open("preview_link.aspx?",
    "ModalPopUp",
    "toolbar=no," +
    "scrollbars=yes," +
    "location=no," +
    "statusbar=no," +
    "menubar=no," +
    "addressbar=no," +
    "resizable=yes," +
    "width=700," +
    "height=700," +
    "left = 0," +
    "top=100"
    );
            popUpObj.focus();
            //LoadModalDiv();
        }

            function showModalPopUpDelete() {

                popUpObj = window.open("NotificationMsg_delete.aspx?",
        "ModalPopUp",
        "toolbar=no," +
        "scrollbars=yes," +
        "location=no," +
        "statusbar=no," +
        "menubar=no," +
        "addressbar=no," +
        "resizable=yes," +
        "width=700," +
        "height=700," +
        "left = 0," +
        "top=100"
        );
                popUpObj.focus();
                //LoadModalDiv();
            }
    </script>
         <script type="text/javascript">
             $(document).ready(function () {
                 $('#lnkpreview').click(function () {
               
                showModalPopUp();
                 });
                 $('#lnkdeleteMsg').click(function () {

                     showModalPopUpDelete();
                 });
        });
    </script>
        <div>
            <ucl:Menu ID="menu1" runat="server" />
            <br />
          <div align="center">
            <U>  <asp:Label ID="lblhead" runat="server" Text="Notification Message" ForeColor="#9933FF" Font-Size="Medium" Font-Bold="true" Width="400px"></asp:Label></U>
              </div>
            <br/>
            <table align ="left" style="width: 9px" >
           <tr align="center"> 
            <%-- <td align ="center">
                <span runat="server" id="Span1" style="border-style:none; font-family:Verdana; font-size:14px; border-color:#E0E0E0; color :#8A2EE6"><asp:LinkButton ID="lnk2" ForeColor="#e0f3ff" runat="server" Text="." onclick="lnk2_Click" Font-Underline="false"></asp:LinkButton></span>
             </td>--%>
           </tr>
          </table>
             <table align ="right" >
           <tr align="center"> 
            <%-- <td align ="center">
                <span runat="server" id="levelset" style="border-style:none; font-family:Verdana; font-size:14px; border-color:#E0E0E0; color :#8A2EE6"><asp:LinkButton ID="lnk" ForeColor="#e0f3ff" runat="server" Text="." onclick="lnk_Click" Font-Underline="false"></asp:LinkButton></span>
             </td>--%>
           </tr>
          </table>
            <center>
                <table>
                    <tr>
                        <td>
                           <%-- <span>Filter<asp:LinkButton ID="lnk" ForeColor="white" Font-Underline="false" runat="server"
                                            Text="o" OnClick="lnk_Click" style="cursor: auto;">.</asp:LinkButton>By</span>--%>
                            <asp:Label ID="lblselect" runat="server" Text="Filter By"></asp:Label>
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlwise" runat="server" SkinID="ddlRequired">
                        <asp:ListItem Text="--Select--" Value="0" ></asp:ListItem>
                        <asp:ListItem Text="Designtion Wise" Value="1" ></asp:ListItem>
                        <asp:ListItem Text="State" Value="2"></asp:ListItem>
                                 <asp:ListItem Text="Sub DivisionWise" Value="3"></asp:ListItem>
                                 <asp:ListItem Text="FieldForce (Team Wise)" Value="4" Selected="True"></asp:ListItem>
                    </asp:DropDownList>
                         
                        </td>
                        <td style="width: 10px"></td>
                        <td style="border: none" align="left">
                            <div class="row-fluid" id="desig">
                                <asp:ListBox ID="lstDesig" runat="server" SelectionMode="Multiple" CssClass="ddl" Width="150px" OnCheckedChanged="chkLevelAll_CheckedChanged">
                                </asp:ListBox>

                            </div>
                        </td>
                        <td style="border: none" align="left">
                            <div class="row-fluid" id="state">
                                <asp:ListBox ID="lstState" runat="server" SelectionMode="Multiple" CssClass="ddl" Width="150px">
                                </asp:ListBox>
                            </div>
                        </td>
                        <td style="border: none" align="left">
                            <div class="row-fluid" id="sub">
                                <asp:ListBox ID="lstsubdiv" runat="server" SelectionMode="Multiple" CssClass="ddl" Width="150px">
                                </asp:ListBox>
                            </div>
                        </td>
                        <td style="border: none" align="left">
                            <div id="field">
                                <asp:DropDownList ID="lstfieldforce" runat="server" SkinID="ddlRequired" Width="400px">
                                </asp:DropDownList>
                                 </div>
                        </td>
                        <td style="width:5px">
                            </td>
                        <td>
                           <asp:Button ID="btngo" runat="server" Text="GO" BackColor="LightBlue" OnClick="btn_goclick"/>
                          
                        </td>
                         <td style="width:50px">
                            </td>
                         <td>
                           <asp:LinkButton ID="lnkpreview" runat="server" Text="Preview" ForeColor="Green" OnClick="btnlink_click"></asp:LinkButton>
                                &nbsp;&nbsp;
                             <asp:LinkButton ID="lnkdeleteMsg" runat="server" Text="Delete" ForeColor="red"></asp:LinkButton>
                        </td>
                       
                              
                  
                    </tr>
                   
                    
                </table>
               
            </center>
            <br/>
         <table>
             <tr>
                        <td style="padding-left: 250px";>
                            <asp:Label ID="lblfieldcnt" runat="server" ForeColor="Brown" Font-Bold="true"></asp:Label>
                            <asp:Label ID="lblSelectedCount" runat="server" ForeColor="Red" Font-Bold="true"></asp:Label>
                            </td>
                        </tr>
             </table>
            <br/>
            <center>
                <table width="70%" >
                    <tr>
                        <td >
                            <asp:GridView ID="grdnotify" runat="server" AutoGenerateColumns="False" EmptyDataRowStyle-Font-Bold="true"
                                    GridLines="None" HeaderStyle-BackColor="#ededea" HeaderStyle-CssClass="Hprint"  CssClass="Grid"
                                    HeaderStyle-HorizontalAlign="Left" Width="100%" BorderWidth="2px" EmptyDataText="No Records Found">
                                    <Columns>
                                       <asp:TemplateField HeaderStyle-Width="5%" ItemStyle-HorizontalAlign="center" >
                                               <HeaderTemplate> 
                                    <asp:CheckBox ID="checkAll" runat="server" onclick="checkAll(this);" 
                                        />
                                        </HeaderTemplate>
                                            <ItemTemplate >
                                                <asp:CheckBox ID="chkSf" runat="server" onclick="checkapp(this);"  
                                                    Style="margin: 2px" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                           <asp:TemplateField Visible="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblsf_Code" Visible="false" runat="server" Text='<% #Eval("sf_Code") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderStyle-HorizontalAlign="center" HeaderStyle-Width="300px" HeaderText="FieldForce Name" >
                                            <ItemTemplate>
                                                <asp:Label ID="lblSf_Name" runat="server" Text='<% #Eval("sf_name") %>' Width="230px"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderStyle-HorizontalAlign="center" HeaderText="Designation" HeaderStyle-Width="100px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblDesignation_Short_Name" runat="server" Text='<% #Eval("Designation_Short_Name") %>'
                                                    Width="60px"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    
                                        <asp:TemplateField HeaderStyle-HorizontalAlign="center" HeaderText="HQ" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSf_HQ" runat="server" Text='<% #Eval("Sf_HQ") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                       <asp:TemplateField HeaderStyle-HorizontalAlign="center" HeaderText="State" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblstate" runat="server" Text='<% #Eval("StateName") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField Visible="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblBackcolor" runat="server" Text='<% #Eval("des_color") %>' Visible="false"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                         <asp:TemplateField HeaderStyle-HorizontalAlign="center" HeaderText="Sub Div" HeaderStyle-Width="150px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblsub" runat="server" Text='<% #Eval("sub") %>' ></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        </Columns>
                                <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" BorderStyle="Solid"
                                            BorderWidth="2" Font-Bold="True" ForeColor="Black" Height="5px" HorizontalAlign="Center"
                                            VerticalAlign="Middle" />
                                </asp:GridView>
                            </td>
                        </tr>
                     <tr>
                      <td height="20px"></td>
                    </tr>
                     <tr>
                      <%-- <td valign="middle" style="vertical-align: middle;" align="left" class="stylespc">
                        <asp:Label ID="lblnotif" runat="server" Text="Notification Message :" Font-Bold="true" ForeColor="MediumVioletRed" Visible="false"></asp:Label>
                    </td>--%>
                         <td valign="middle" style="vertical-align: middle;" align="left" class="stylespc">                         
                             <span runat="server" class="hover" id="Span3" style="font-family:Verdana; font-size:8pt;"   Visible="false"                      
                            >Notificati<a href="Options/TPSetup.aspx" style="color:#696d6e;text-decoration:none;color:black">o</a>n Message :</span>
                    </tr>
                    <tr>
                         <td valign="top" align="left" class="stylespc">
                        <asp:TextBox ID="txtmsg" runat="server" TextMode="MultiLine" Height="100px" Width="100.5%" Visible="false" ></asp:TextBox>
                    </td>
                    </tr>
                     <tr>
                    <td>
                     <table>
                       <tr>
                        <td align="left" width="50%">
                
                        <asp:Label ID="lbleffeFrom" runat="server"  SkinID="lblMand" Text ="Effective From" Visible="false"></asp:Label>

                 
                     </td>  
                     <td align="left">
                     
                        <asp:TextBox ID="txtEffFrom" runat="server" SkinID="MandTxtBox" onkeypress="Calendar_enter(event);" Visible="false"></asp:TextBox>
                        <asp:CalendarExtender ID="CalendarExtender1" Format="dd/MM/yyyy" TargetControlID="txtEffFrom"
                            runat="server"></asp:CalendarExtender>
                     </td>  
                       </tr>
                       <tr>
                        <td align="left">
              
                        <asp:Label ID="lblEffTo" runat="server"  SkinID="lblMand" Text ="Effective To" Visible="false"></asp:Label>
                    
                   
                     </td> 
                     <td align="left">
                                  <asp:TextBox ID="txtEffTo" runat="server" SkinID="MandTxtBox" onkeypress="Calendar_enter(event);" Visible="false"></asp:TextBox>
                      <asp:CalendarExtender ID="CalendarExtender2" Format="dd/MM/yyyy" TargetControlID="txtEffTo"
                            runat="server"></asp:CalendarExtender>
                           
                     </td>     
                    <%-- <td align="left">
                      <asp:CompareValidator ID="cmpVal1" ControlToCompare="txtEffFrom" 
         ControlToValidate="txtEffTo" Type="Date" Operator="GreaterThanEqual"   
         ErrorMessage="*Effective From date should not be greater than Effective To date" runat="server"></asp:CompareValidator>
                     </td> --%>
                       </tr>
                     </table>
                    </td>
                    </tr>
                    </table>
                <table align ="right" >
           <tr align="center"> 
             <%--<td align ="center">
                <span runat="server" id="Span2" style="border-style:none; font-family:Verdana; font-size:14px; border-color:#E0E0E0; color :#8A2EE6">
                    <asp:LinkButton ID="linkthree" ForeColor="#e0f3ff" runat="server" Text="." onclick="lnk3_Click" Font-Underline="false"></asp:LinkButton></span>
             </td>--%>
           </tr>
          </table>
                </center>
            <br/>
            <center>
                <table>
                    <tr>
                        <td>
                            <asp:Button ID="btnSubmit" runat="server" Text="Submit" BackColor="LightBlue" Visible="false" 
                                OnClick="btnSubmit_Click" />
                            </td>
                        </tr>
                    </table>
                </center>
        </div>
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
        <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.2/js/bootstrap.min.js"></script>
        <script src="//cdnjs.cloudflare.com/ajax/libs/bootstrap-select/1.6.3/js/bootstrap-select.min.js"></script>
        <link type="text/css" href="../css/multiple-select.css" rel="Stylesheet" />
        <script type="text/javascript" src="../JsFiles/multiple-select_2.js"></script>
        <script type="text/javascript">

            $('[id*=lstDesig]').multipleSelect();
            $('[id*=lstState]').multipleSelect();
            $('[id*=lstsubdiv]').multipleSelect();
           

        </script>
    </form>
</body>
</html>
