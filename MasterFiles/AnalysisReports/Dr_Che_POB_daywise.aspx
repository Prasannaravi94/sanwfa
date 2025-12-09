<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Dr_Che_POB_daywise.aspx.cs" Inherits="MasterFiles_AnalysisReports_Mgr_Coverage" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
<title>Rx/POB Details</title>
<style type="text/css">
    .padding
    {
        padding:3px;
    }
    .chkboxLocation label 
    {  
        padding-left: 5px; 
    }
    td.stylespc
    {
        padding-bottom:5px;
        padding-right :5px;
    }
</style>
<script type="text/javascript">
    var popUpObj;

    function showModalPopUp(sfcode, fmon, fyr, sf_name, prdvalue, prdname, vacant, mode) {
        //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
        popUpObj = window.open("rpt_Dr_Che_POB_Daywise.aspx?sf_code=" + sfcode + "&Frm_Month=" + fmon + "&Frm_year=" + fyr + " &sf_name=" + sf_name + " &prdvalue=" + prdvalue + " &prdname=" + prdname + " &vacant=" + vacant + " &mode=" + mode,
            "ModalPopUp",
            "toolbar=no," +
            "scrollbars=yes," +
            "location=no," +
            "statusbar=no," +
            "menubar=no," +
            "addressbar=no," +
            "resizable=yes," +
            "width=800," +
            "height=600," +
            "left = 0," +
            "top=0"
            );
        popUpObj.focus();
        $(popUpObj.document.body).ready(function () {

            //  var ImgSrc = "../E-Report_DotNet/Images/loading/loading47.gif";
            //  var ImgSrc = "http://i.imgur.com/KUJoe.gif";
            var ImgSrc = "http://s11.postimg.org/47q6jab8j/konlang.gif"
            $(popUpObj.document.body).append('<div><p style="color:red;">Loading Please Wait ....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:500px; height: 300px;position: fixed;top: 20%;left: 30%;"  alt="" /></div>');
            // $(popUpObj.document.body).append('<div><p>Loading Please Wait ....</p></div><div class="preload"> <img src="http://i.imgur.com/KUJoe.gif" style=" width: 100px; height: 100px;position: fixed;top: 50%;left: 50%;"></div>');
        });
    }
</script>

<script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
<script type="text/javascript">
    function linkrefer(alpha) {
        debugger
        //var eles = [];
        var CHK = document.getElementById("<%=chksample.ClientID%>");
        var inputs = CHK.getElementsByTagName("input");
        var label = CHK.getElementsByTagName("label");
        for (var i = 0; i < inputs.length; i++) {
            if (label[i].innerHTML.indexOf(alpha) == 0) {
                if (inputs[i].checked == true) {
                    inputs[i].checked = false;
                }
                else {
                    inputs[i].checked = true;
                }
                //eles.push(inputs[i]);
            }       
        }

        var count = 0;
        var CH = document.getElementById("<%=chksample.ClientID%>");
        var chkboxes = CH.getElementsByTagName("input");
        var labl = CH.getElementsByTagName("label");       
        for (var i = 0; i < chkboxes.length; i++) {
            if (chkboxes[i].checked == true) {
                count += 1;
            }
        }
        document.getElementById('length').innerHTML = 'Selected Products - ' + count;
        document.getElementById('length').style = 'color:Red';

        //for (var i = 0; i < checkbox.length; i++) {
        //    if (checkbox[i].checked) {
        //        prdname += label[i].innerHTML + ",";
        //    }
        //}
        //checkboxes[i].checked = true;

        //var eles = $(":input[name^='" + alpha + "']");
    }
     function linkrefer2(alpha2) {
            debugger
            //var eles = [];
            var CHK = document.getElementById("<%=chksample.ClientID%>");
            var inputs = CHK.getElementsByTagName("input");
            var label = CHK.getElementsByTagName("label");
            //add loop
            for (var c = 0; c < inputs.length; c++) {
                inputs[c].checked = false;
            }
            var catcode = alpha2.split(',');
            for (var j = 0; j < catcode.length; j++) {
                for (var i = 0; i < inputs.length; i++) {
                    var k = label[i].parentElement.attributes[0].value.split('~');
                    if (k[0] == catcode[j]) {
                        if (inputs[i].checked == true) {
                            inputs[i].checked = false;
                        } else {
                            inputs[i].checked = true;
                        }
                        
                    }
                    //else { inputs[i].checked = false; }
                    console.log(label[i].parentElement.attributes[0].value+'-'+catcode[j]);
                    //if (label[i].innerHTML.indexOf(alpha) == 0) {
                    //if (inputs[i].checked == true) {
                    //    inputs[i].checked = false;
                    //}
                    //else {
                    //    inputs[i].checked = true;
                    //}
                    //eles.push(inputs[i]);
                }
            }



            var count = 0;
            var CH = document.getElementById("<%=chksample.ClientID%>");
            var chkboxes = CH.getElementsByTagName("input");
            var labl = CH.getElementsByTagName("label");
            for (var i = 0; i < chkboxes.length; i++) {
                if (chkboxes[i].checked == true) {
                    count += 1;
                }
            }
            document.getElementById('length').innerHTML = 'Selected Products - ' + count;
            document.getElementById('length').style = 'color:Red';

            //for (var i = 0; i < checkbox.length; i++) {
            //    if (checkbox[i].checked) {
            //        prdname += label[i].innerHTML + ",";
            //    }
            //}
            //checkboxes[i].checked = true;

            //var eles = $(":input[name^='" + alpha + "']");
        }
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

        $('#chkAll').click(function () {
            debugger
            var CHK = document.getElementById("<%=chksample.ClientID%>");
            var checkboxes = CHK.getElementsByTagName("input");
            //var eles = $(":input[name^='q1_']");
            var label = CHK.getElementsByTagName("label");
            if (chkAll.checked) {
                for (var i = 0; i < checkboxes.length; i++) {
                    checkboxes[i].checked = true;
                }
            } else {
                for (var i = 0; i < checkboxes.length; i++) {
                    checkboxes[i].checked = false;
                }
            }

            var count = 0;
            var CH = document.getElementById("<%=chksample.ClientID%>");
            var chkboxes = CH.getElementsByTagName("input");
            var labl = CH.getElementsByTagName("label");       
            for (var i = 0; i < chkboxes.length; i++) {
                if (chkboxes[i].checked == true) {
                    count += 1;
                }
            }
            document.getElementById('length').innerHTML = 'Selected Products - ' + count;
            document.getElementById('length').style = 'color:Red';
        })
        $('#chksample').click(function () {
            var count = 0;
            var CH = document.getElementById("<%=chksample.ClientID%>");
            var chkboxes = CH.getElementsByTagName("input");
            var labl = CH.getElementsByTagName("label");       
            for (var i = 0; i < chkboxes.length; i++) {
                if (chkboxes[i].checked == true) {
                    count += 1;
                }
            }
            document.getElementById('length').innerHTML = 'Selected Products - ' + count;
            document.getElementById('length').style = 'color:Red';
        })

        $('#btnSubmit').click(function () {

            var Name = $('#<%=ddlFieldForce.ClientID%> :selected').text();
            if (Name == "---Select---") { alert("Select Fieldforce Name."); $('#ddlFieldForce').focus(); return false; }
            var FYear = $('#<%=ddlFrmYear.ClientID%> :selected').text();
            if (FYear == "---Select---") { alert("Select From Year."); $('#ddlFrmYear').focus(); return false; }
            var FMonth = $('#<%=ddlFrmMonth.ClientID%> :selected').text();
            if (FMonth == "---Select---") { alert("Select From Month."); $('#ddlFrmMonth').focus(); return false; }
            var mode = $('#<%=ddlmode.ClientID%> :selected').text();
            if (mode == "---Select---") { alert("Select Mode"); $('#ddlmode').focus(); return false; }

            var sf_Code = document.getElementById('<%=ddlFieldForce.ClientID%>').value;
            var Year1 = $('#<%=ddlFrmYear.ClientID%> :selected').text();
            var Month1 = $('#ddlFrmMonth').find(":selected").index();
            var Fmode = document.getElementById('<%=ddlmode.ClientID%>').value;

            var mnth = Month1, yr = parseInt(Year1), validate = '', tmp = '';
           
            if (Fmode == "1") {
                var prdname = "";
                var prdvalue = "";
                //brand checkbox
                if ($('#chksample input:checked').length <= 0) {
                    alert("Select atleast one Speciality");
                    return false;
                }

                var CHK = document.getElementById("<%=chksample.ClientID%>");
                var checkbox = CHK.getElementsByTagName("input");
                var label = CHK.getElementsByTagName("label");

                for (var i = 0; i < checkbox.length; i++) {
                    if (checkbox[i].checked) {
                        prdname += label[i].innerHTML + ",";
                        var z = checkbox[i].parentElement.attributes[0].value.split('~');
                        prdvalue += z[1] + ",";
                    }
                }
                //var checked_checkboxes = $("[id*=chksample] input:checked");
                //checked_checkboxes.each(function () {
                //    //var a = cbValue;
                //    prdvalue += $(this).parent().attr('cbValue') + ",";
                //});

                if (chkAll.checked) {
                    prdvalue = 0;
                    prdname = 'All';
                }
                //to check if above 200 is selected
                var count = 0;
                var CH = document.getElementById("<%=chksample.ClientID%>");
                var chkboxes = CH.getElementsByTagName("input");
                var labl = CH.getElementsByTagName("label");       
                for (var i = 0; i < chkboxes.length; i++) {
                    if (chkboxes[i].checked == true) {
                        count += 1;
                    }
                }
                if (count > 200)
                {
                    alert("Select Max of 200 Products");
                    return false;
                }
                //to clear checkbox
                var CHK = document.getElementById("<%=chksample.ClientID%>");
                var checkboxes = CHK.getElementsByTagName("input");
                var label = CHK.getElementsByTagName("label");
                for (var i = 0; i < checkboxes.length; i++) {
                    checkboxes[i].checked = false;
                }               
            }
            else {
                var prdname = "0";
                var prdvalue = "0";
            }
            if (chkDetail.checked) {
                var vacant = 0;
            }
            else {
                vacant = 1;
            }
                        
            showModalPopUp(sf_Code, Month1, Year1, Name, prdvalue, prdname, vacant,Fmode);
            //if ((Month1 <= Month2 && parseInt(Year1) === parseInt(Year2)) || (parseInt(Year1) < parseInt(Year2) && (Month1 <= Month2 || Month1 >= Month2))) {
            //    if (mode == "1" || mode == "2") {
            //        showModalPopUp(sf_Code, Month1, Year1, Name, mode);
            //    }
            //}
            //else {
            //    alert("Select Valid Month & Year...");
            //    return false;
            //}
        });
    });
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
  <div id="Divid" runat="server">
        </div>
               <script type="text/javascript" src="//ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
            <link href="../../css/bootstrap.min.css" rel="stylesheet" type="text/css" />
            <script type="text/javascript" src="../../JsFiles/bootstrap-3.0.3.min.js"></script>
            <link href="../../css/bootstrap-multiselect.css" rel="stylesheet" type="text/css" />
            <script src="../../JsFiles/bootstrap-multiselect.js" type="text/javascript"></script>
            <script type="text/javascript">
                $(function () {
                    $('[id*=ddlproductCategory]').multiselect({
                        enableFiltering: true,
                        maxHeight: 250,
                        enableCaseInsensitiveFiltering: true,
                        includeSelectAllOption: true,
                        buttonWidth: '250px'
                    });
                });
            </script>
    <br />
    <center>
          <table>
               
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblFilter" runat="server" Text="Field Force Name" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlFieldForce" runat="server"  SkinID="ddlRequired">
                       <%--     <asp:ListItem Selected="True">---Select---</asp:ListItem>--%>
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td align="left" style="padding-bottom:10px;padding-right :10px;">
                        <asp:Label ID="lblmonth" runat="server" Text="Month" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" style="padding-bottom:10px;padding-right :10px;">
                        <asp:DropDownList ID="ddlFrmMonth" runat="server" SkinID="ddlRequired">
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
                        <asp:Label ID="Label3" runat="server" SkinID="lblMand" Text="Year"></asp:Label>
                        <asp:DropDownList ID="ddlFrmYear" runat="server" SkinID="ddlRequired">
                            <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                        </asp:DropDownList>
                         <asp:CheckBox ID="chkDetail" runat="server" Checked="true" />
                        <asp:Label ID="Label5" runat="server" SkinID="lblMand" Text="Without Vacant"></asp:Label>                    
                    </td>

                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="Label2" runat="server" Text="Mode" SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                        <asp:DropDownList ID="ddlmode" runat="server" SkinID="ddlRequired" AutoPostBack="true" OnSelectedIndexChanged="ddlmode_SelectedIndexChanged">
                            <asp:ListItem Value="0" Text="---Select---"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Productwise"></asp:ListItem>
                            <asp:ListItem Value="2" Text="Datewise"></asp:ListItem>                           
                        </asp:DropDownList>
                    </td>
                </tr>
                  <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="CatHeader" runat="server" Text="Product Category" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:ListBox ID="ddlproductCategory" runat="server" SelectionMode="Multiple"></asp:ListBox>
                            <asp:Button ID="buttongo" runat="server" Width="70px" Height="25px" Text="Go" OnClick="btnGo_Click"
                                BackColor="LightBlue" />
                        </td>
                    </tr>
                <tr>
                    <td align="left" style="padding-bottom:10px;padding-right :10px;">
                        <asp:Label ID="Label4" runat="server" Text="Month" SkinID="lblMand" Visible="false"></asp:Label>
                    </td>
                    <td align="center" class="stylespc">
                        <asp:Label ID="length" runat="server" Text="" SkinID="lblMand"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="left" style="padding-bottom:10px;padding-right :10px;">
                        <asp:Label ID="Label1" runat="server" Text="Month" SkinID="lblMand" Visible="false"></asp:Label>
                    </td>
                    <td align="center" class="stylespc">
                        <asp:DataList ID="dlAlpha" RepeatDirection="Horizontal" OnItemCommand="dlAlpha_ItemCommand"
                        runat="server" HorizontalAlign="Center" AlternatingItemStyle-ForeColor="Red">
                        <SeparatorTemplate>
                        </SeparatorTemplate>
                        <ItemTemplate>
                            &nbsp
                            <asp:LinkButton ID="lnkbtnAlpha" ForeColor="Black" Font-Names="Calibri" Font-Size="14px"
                                runat="server" CommandArgument='<%#bind("val") %>' Text='<%#bind("Product_Detail_Name") %>'>
                            </asp:LinkButton>
                        </ItemTemplate>
                        </asp:DataList>
                    </td>
                </tr>
                <tr>
                    <td align="left" class="stylespc">
                        <asp:Label ID="lblmode" runat="server"  SkinID="lblMand"></asp:Label>
                    </td>
                    <td align="left" class="stylespc">
                         <asp:CheckBox ID="chkAll" runat="server" Text="Select/Deselect All"/>
                    </td>
                </tr>                
                <tr>
                  <td colspan="2" align="left">    <%--style="padding-top: 2%;"--%>                   
                        <asp:CheckBoxList ID="chksample" CssClass="chkboxLocation" CellPadding="10" RepeatColumns="4" Font-Bold="true" Font-Names="Verdana" Font-Size="11px" RepeatDirection="vertical" runat="server">
                        </asp:CheckBoxList>
                    </td>
                </tr>
                               
              
            </table>
            <br />
            <asp:Button ID="btnSubmit" runat="server" Width="70px" Height="25px" Text="View"
                BackColor="LightBlue"  />
       <%--     &nbsp
            <asp:Button ID="btnClear" runat="server" Width="70px" Height="25px" Text="Clear"
                CssClass="btnnew" OnClick="btnClear_Click" />--%>
        </center>
  
    </div>
    </form>
</body>
</html>
