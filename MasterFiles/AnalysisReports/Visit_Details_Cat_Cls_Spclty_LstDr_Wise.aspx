<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Visit_Details_Cat_Cls_Spclty_LstDr_Wise.aspx.cs"
    Inherits="MasterFiles_AnalysisReports_Coverage_Analysis" %>

<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>
<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Category/Class/Speciality & Listed Doctor Wise Visit Details</title>
    <link href="../../css/Font-Awesome-4.7.0/css/font-awesome.css" rel="stylesheet" />
    <style type="text/css">
        .padding
        {
            padding: 3px;
        }

        .chkboxLocation label
        {
            padding-left: 5px;
        }

        td.stylespc
        {
            padding-bottom: 5px;
            padding-right: 5px;
        }
    </style>
     <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript">
        var popUpObj;

        function showModalPopUp(sfcode, fmon, fyr, sf_name, ddMdINDEX,hide) {
            var cbValue = "";
            var cbTxt = "";
            var toYear = "";
            var toMonth = "";

            if (ddMdINDEX != 4) {
                if (ddMdINDEX != 6) {
                    var CHK = document.getElementById("<%=cbSpeciality.ClientID%>");
                    var checkbox = CHK.getElementsByTagName("input");
                    var label = CHK.getElementsByTagName("label");
                    for (var i = 0; i < checkbox.length; i++) {
                        if (checkbox[i].checked) {
                            //alert("Selected = " + label[i].innerHTML);                    
                            cbTxt += label[i].innerHTML + ",";
                            //alert(cbValue);
                        }
                    }

                    var checked_checkboxes = $("[id*=cbSpeciality] input:checked");
                    var message = "";
                    checked_checkboxes.each(function () {
                        //var value = $(this).parent().attr('cbValue');
                        //var text = $(this).closest("td").find("label").html();
                        //message += "Text: " + text + " Value: " + value;
                        //message += "\n";
                        cbValue += $(this).parent().attr('cbValue') + ",";
                    });
                    //alert(message);                
                }
                else if (ddMdINDEX === 6) {
                var frmYear = $('#<%=ddlYearTo.ClientID%> :selected').text();
                var frmMonth = $('#ddlMonth').find(":selected").index();
                toYear = $('#<%=ddlYear.ClientID%> :selected').text();
                toMonth = $('#ddlMonthTo').find(":selected").index();
                var mnth = frmMonth, yr = parseInt(frmYear), validate = '', tmp = '';

                while (yr <= parseInt(toYear)) {
                    if (validate != (toMonth.toString() + "_" + toYear)) {
                        if (mnth < 10) {
                            tmp = "0" + mnth.toString();
                        }
                        else
                            tmp = mnth.toString();

                        cbValue += tmp + "_" + yr.toString() + ",";
                        validate = mnth.toString() + "_" + yr.toString();
                        mnth++;
                        if (mnth === 13) {
                            mnth = 1;
                            yr += 1;
                        }
                    }
                    else {
                        break;
                    }
                }

            }


            }
            else if (ddMdINDEX === 4) {
                var frmYear = $('#<%=ddlYearTo.ClientID%> :selected').text();
                var frmMonth = $('#ddlMonth').find(":selected").index();
                toYear = $('#<%=ddlYear.ClientID%> :selected').text();
                toMonth = $('#ddlMonthTo').find(":selected").index();
                var mnth = frmMonth, yr = parseInt(frmYear), validate = '', tmp = '';

                while (yr <= parseInt(toYear)) {
                    if (validate != (toMonth.toString() + "_" + toYear)) {
                        if (mnth < 10) {
                            tmp = "0" + mnth.toString();
                        }
                        else
                            tmp = mnth.toString();

                        cbValue += tmp + "_" + yr.toString() + ",";
                        validate = mnth.toString() + "_" + yr.toString();
                        mnth++;
                        if (mnth === 13) {
                            mnth = 1;
                            yr += 1;
                        }
                    }
                    else {
                        break;
                    }
                }
            }
            
            
        toYear = $('#<%=ddlYear.ClientID%> :selected').text();
            toMonth = $('#ddlMonthTo').find(":selected").index();

            var url = '';
            if (ddMdINDEX != 0) {
                switch (ddMdINDEX) {
                    case 4:
                        url = "Visit_Details_ListedDr_Report.aspx";
                        break;
                    case 6:
                        url = "Visit_Details_CIP_Report.aspx";
                        break;
                    default:
                        url = "Visit_Details_Cat_Cls_Spclty_Report.aspx";
                        break;
                }
            }
            var randomnumber = Math.floor((Math.random() * 100) + 1);
            //popUpObj = window.open("MissedCallReport_Level1.aspx?sfcode=" + sfcode + "&cmon=" + cmon + "&cyr=" + cy,
            popUpObj = window.open(url + "?sf_code=" + sfcode + "&FMonth=" + fmon + "&Fyear=" + fyr + "&TMonth=" + toMonth + "&Tyear=" + toYear + "&sf_name=" + sf_name + "&cbVal=" + cbValue + "&cbTxt=" + cbTxt + "&cMode=" + ddMdINDEX + "&hidecheck=" + hide,
                "ModalPopUp" + randomnumber,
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
            //
            $(popUpObj.document.body).ready(function () {
                var ImgSrc = "https://s3.postimg.org/h5u7rfuvn/08_spinner.gif"
                $(popUpObj.document.body).append('<div><p style="color:blue;margin-top:10%;margin-left:40%;">Loading Please Wait....</p></div><div class="preload"> <img src="' + ImgSrc + '"  style=" width:310px; height: 300px;position: fixed;top: 20%;left: 30%;"  alt="" /></div>');
            });
        }
    </script>
    <script type="text/javascript" src="../../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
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

               // alert("hi");


                var Name = $('#<%=ddlFieldForce.ClientID%> :selected').text();
                if (Name == "---Select---") { alert("Select Fieldforce Name."); $('#ddlFieldForce').focus(); return false; }
                //var BaseLvlName = $('#<%=ddlBaseLvl.ClientID%> :selected').text();
                //if (BaseLvlName == "---Select---") { alert("Select Base Level Name."); $('#ddlBaseLvl').focus(); return false; }
                var Year = $('#<%=ddlYear.ClientID%> :selected').text();
                if (Year == "---Select---") { alert("Select Year."); $('#ddlYear').focus(); return false; }
                var Month = $('#<%=ddlMonth.ClientID%> :selected').text();
                if (Month == "---Select---") { alert("Select Month."); $('#ddlMonth').focus(); return false; }
                var Mode = $('#<%=ddlMode.ClientID%> :selected').text();
                if (Mode == "---Select---") { alert("Select Mode."); $('#ddlMode').focus(); return false; }

                var sf_Code = document.getElementById('<%=ddlFieldForce.ClientID%>').value;
                //var mr_Code = document.getElementById('<%=ddlBaseLvl.ClientID%>').value;
                var Year1 = document.getElementById('<%=ddlYearTo.ClientID%>').value;
                var Month1 = document.getElementById('<%=ddlMonth.ClientID%>').value;
                var ddMdINDEX = $('#ddlMode').find(":selected").index();
                if (Hidecheck.checked) {
                    var hide = '1';
                }
                else {
                    var hide = '0';
                }
                if (ddMdINDEX != 0) {
                    if (ddMdINDEX != 4) {
                        if (ddMdINDEX != 6) {
                            var iCount = 0;
                            var CHK = document.getElementById("<%=cbSpeciality.ClientID%>");
                            var checkbox = CHK.getElementsByTagName("input");
                            var label = CHK.getElementsByTagName("label");
                            for (var i = 0; i < checkbox.length; i++) {
                                if (checkbox[i].checked) {
                                    iCount++;
                                }
                            }
                        }
                        if (iCount === 0) {
                            alert("Select valid Checkbox...");
                            return false;
                        }
                    }
                    var frmYear = $('#<%=ddlYearTo.ClientID%> :selected').text();
                    var frmMonth = $('#ddlMonth').find(":selected").index();
                    var toYear = $('#<%=ddlYear.ClientID%> :selected').text();
                    var toMonth = $('#ddlMonthTo').find(":selected").index();
                    var mnth = frmMonth, yr = parseInt(frmYear), validate = '', tmp = '';
                    if ((frmMonth <= toMonth && parseInt(frmYear) === parseInt(toYear)) || (parseInt(frmYear) < parseInt(toYear) && (frmMonth <= toMonth || frmMonth >= toMonth))) {
                        showModalPopUp(sf_Code, Month1, Year1, Name, ddMdINDEX,hide);
                    }
                    else {
                        alert("Select Valid Month & Year...");
                        return false;
                    }
                }
            });
            $('#Allchckbx').click(function () {
                debugger
                if (Allchckbx.checked) {
                    var CHK = document.getElementById("<%=cbSpeciality.ClientID%>");
                    var checkbox = CHK.getElementsByTagName("input");
                    var label = CHK.getElementsByTagName("label");
                    for (var i = 0; i < checkbox.length; i++) {
                        //cbSpeciality.SetItemChecked(i, true);
                        checkbox[i].checked = true;
                    }
                }
                else {
                    var CHK = document.getElementById("<%=cbSpeciality.ClientID%>");
                    var checkbox = CHK.getElementsByTagName("input");
                    var label = CHK.getElementsByTagName("label");
                    for (var i = 0; i < checkbox.length; i++) {
                        checkbox[i].checked = false;
                    }

                }
            });
        });
    </script>
    <script type="text/javascript">
        /* $(document).ready(
        function(){
        $(":checkbox").click(countChecked)});
        
        function countChecked() {
        var n = $("input:checked").length;
        //alert(n);
        if (n == 1) {
        $(':checkbox:not(:checked)').prop('disabled', true);
        }
        else {
        $(':checkbox:not(:checked)').prop('disabled', false);
        }
        }*/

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
        $(document).ready(function () {
            $("#testImg").hide();
            $('#linkcheck').click(function () {
                window.setTimeout(function () {
                    $("#testImg").show();
                }, 500);
            })
        });
        function showLoader(loaderType) {
            if (loaderType == "Search1") {
                document.getElementById("loaderSearchddlSFCode").style.display = '';
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div id="Divid" runat="server">
            </div>
            <br />
            <center>
                <table>
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblFilter" runat="server" Text="Filed Force Name" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <%--<asp:DropDownList ID="ddlFFType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlFFType_SelectedIndexChanged"
                            SkinID="ddlRequired" Visible="false">
                            <asp:ListItem Value="0" Text="Alphabetical"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Team" Selected="True"></asp:ListItem>
                        </asp:DropDownList>--%>
                            <%--<asp:DropDownList ID="ddlAlpha" runat="server" AutoPostBack="true" Visible="false"
                            OnSelectedIndexChanged="ddlAlpha_SelectedIndexChanged" SkinID="ddlRequired">
                        </asp:DropDownList>--%>

                            <asp:TextBox ID="txtNew" runat="server" SkinID="MandTxtBox" Width="100px" CssClass="TEXTAREA" Visible="false"
                                ToolTip="Enter Text Here"></asp:TextBox>

                            <asp:LinkButton ID="linkcheck" runat="server"
                                OnClick="linkcheck_Click">
                          <img src="../../Images/Selective_Mgr.png" />
                            </asp:LinkButton>

                            <asp:DropDownList ID="ddlFieldForce" runat="server" SkinID="ddlRequired" Visible="false" OnSelectedIndexChanged="ddlFieldForce_SelectedIndexChanged">
                            </asp:DropDownList>
                            <asp:DropDownList ID="ddlSF" runat="server" Visible="false" SkinID="ddlRequired">
                            </asp:DropDownList>
                        </td>
                        <td style="display: none; color: red; font-weight: bold;" id="testImg">
                            <ul class="fa-ul">
                                <li><i class="fa-li fa fa-refresh fa-spin"></i>Loading Please Wait...</li>
                            </ul>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label Text="Select Mode " SkinID="lblMand" Visible="true" runat="server" />
                        </td>
                        <td align="left" class="stylespc">
                            <asp:DropDownList runat="server" Visible="true" ID="ddlMode" SkinID="ddlRequired"
                                AutoPostBack="true" onchange="showLoader('Search1')" OnSelectedIndexChanged="ddlMode_SelectedIndexChanged">
                                <asp:ListItem Text="---Select---" Value="0" />
                                <asp:ListItem Text="Category" Value="1" />
                                <asp:ListItem Text="Speciality" Value="2" />
                                <asp:ListItem Text="Class" Value="3" />
                                <asp:ListItem Text="Listed Doctor" Value="4" />
                                <asp:ListItem Text="Campaign" Value="5" />
                                  <asp:ListItem Text="CIP" Value="6" />
                                 <asp:ListItem Text="CIP Category" Value="7" />
                            </asp:DropDownList>
                            <asp:DropDownList runat="server" Visible="false" ID="ddlBaseLvl" SkinID="ddlRequired">
                            </asp:DropDownList>
                        </td>
                        <td style="display: none; color: red; font-weight: bold;" id="loaderSearchddlSFCode">
                            <ul class="fa-ul">
                                <li><i class="fa-li fa fa-refresh fa-spin"></i>Loading...</li>
                            </ul>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblMoth" runat="server" Text="From Month & Year" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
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
                            <asp:DropDownList ID="ddlYearTo" runat="server" Width="80px" SkinID="ddlRequired">
                                <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" class="stylespc">
                            <asp:Label ID="lblToYear" runat="server" Text="To Month & Year" SkinID="lblMand"></asp:Label>
                        </td>
                        <td align="left" class="stylespc">
                            <asp:DropDownList ID="ddlMonthTo" runat="server" SkinID="ddlRequired">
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
                            <asp:DropDownList ID="ddlYear" runat="server" Width="80px" SkinID="ddlRequired">
                                <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>                      
                      <td><asp:Label ID="Label2" Text="Hide" runat="server"></asp:Label></td>   
                        <td><asp:CheckBox ID="Hidecheck" runat="server" /></td>     
                    </tr>
                    <tr>
                        <td colspan="2">
                            <asp:Label ID="lblMode" Font-Bold="true" Text="" SkinID="lblMand" runat="server" />
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <asp:CheckBox ID="Allchckbx" runat="server" />
                            <asp:Label ID="lblmatrix" Text="Select All" runat="server"></asp:Label>
                            <asp:CheckBoxList runat="server" ID="cbSpeciality" RepeatDirection="Horizontal" CellSpacing="10"
                                RepeatColumns="10">
                            </asp:CheckBoxList>
                        </td>
                    </tr>
                </table>
                <br />
                <asp:Button ID="btnSubmit" runat="server" Width="70px" Height="25px" Text="View" Enabled="false"
                    BackColor="LightBlue" />
                <%--onclick="btnSubmit_Click" />--%>
            </center>
        </div>
        <%--  <script type="text/javascript">
        function openWin()
        {
            x=document.getElementById("<%=ddlFieldForce.ClientID%>");
            mn=document.getElementById("<%=ddlMonth.ClientID%>").value;
            yr = document.getElementById("<%=ddlYear.ClientID%>").value;
            sf=x.value;
            sfn=x.options[x.selectedIndex].text;
            window.open('rptCoverage_Analysis.aspx?sf_code='+sf+'&FMonth=' + mn +'&Fyear=' + Yr+ '&sf_name=' + sfn,null,'resizable=yes,toolbar=no,scrollbars=yes,menubar=no,status=no,width=500,height=600,left=0,top=0');
        
        }
    </script>--%>
    </form>
</body>
</html>
