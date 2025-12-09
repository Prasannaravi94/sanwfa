<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.master" AutoEventWireup="true" CodeFile="inputdelete.aspx.cs" Inherits="MasterFiles_ActivityReports_inputdelete" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style type="text/css">
        .ddl
        {
            border:1px solid #1E90FF;
           border-radius:4px;
            margin:2px;
         
            
                      -webkit-appearance: none; 
        width:230px;
       background-image:url('css/download%20(2).png');
            background-position:88px;
            background-position:88px;
            background-repeat:no-repeat;
            text-indent: 0.01px;/*In Firefox*/
            text-overflow: '';/*In Firefox*/
        }
        .dd
        {
            border:1px solid #1E90FF;
           border-radius:4px;
            margin:2px;
            width: 70px;
         
         
            
                     
         background-image:url('css/download%20(2).png');
            background-position:88px;
            background-repeat:no-repeat;
            text-indent: 0.01px;/*In Firefox*/
            text-overflow: '';/*In Firefox*/
        }
        .ddl1
        {
           
            border:1px solid #1E90FF;
             border-radius:5px;
                      -webkit-appearance: none; 
      width: 190px;
    height: 21px;
    font:bold;
         background-image:url('Images/arrow_sort_d.gif');
          
            background-repeat:no-repeat;
            text-indent: 0.01px;/*In Firefox*/
            text-overflow:
            
        }
        #effect
        {
            width: 180px;
            height: 160px;
            padding: 0.4em;
            position: relative;
            overflow: auto;
        }
        .textbox
        {
            width: 185px;
            height: 14px;
        }
        body
        {
            font-size: 62.5%;
        }
             td.stylespc
        {
            padding-bottom: 5px;
            padding-right: 5px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="Server">
<ucl:Menu ID="menu" runat="server" />
   <link type="text/css" href="../../css/Report.css" rel="Stylesheet" />
      <link type="text/css" href="../../css/multiple-select.css" rel="Stylesheet" />

    <script type="text/javascript" src="../../JsFiles/jquery.effects.core.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery.effects.blind.js"></script>
        <script type="text/javascript" src="../../JsFiles/multiple-select.js"></script>
    
    <script language="javascript" type="text/javascript">
        $(function () {
            $("#effect").hide();
            //run the currently selected effect
            function runEffect() {
                //get effect type from
                if (!($('#effect').is(":visible"))) {
                    //run the effect
                    $("#effect").show('blind', 200);
                }
                else {
                    $("#effect").hide('blind', 200);
                }
            };

            //set effect from select menu value
            $("#ddlArrow").click(function () {
                runEffect();
                return false;
            });


            $(document).click(function (e) { if (($('#effect').is(":visible"))) { $("#effect").hide('blind', 1000); } });

            $('#effect').click(function (e) {
                e.stopPropagation();
            });
        });

        function autoCompleteEx_ItemSelected(sender, args) {
            __doPostBack(sender.get_element().name, "");
        }

        function SubmitForm() {

            var     66666666666` = document.getElementById('<%=ddlYear.ClientID%>');
            var ddlMonth = document.getElementById('<%=ddlMonth.ClientID%>');

            if (ddlYear.selectedIndex == 0) {
                alert("Please select Year!!");
                ddlYear.focus();
                return false;
            }
            else if (ddlMonth.selectedIndex == 0) {
                alert("Please select Month!!");
                ddlMonth.focus();
                return false;
            }

            //document.getElementById('ctl00_MainContent_btnHdn').click();
            var clickButton = document.getElementById("<%= btnHdn.ClientID %>");

            var table = document.getElementById("<%= gvSampleProducts.ClientID %>");
            if (table != null) {
                var rowCount = table.rows.length;
                var prodVal = '';
                var prodName = '';
                for (var i = 1; i < rowCount; i++) {
                    var row = table.rows[i];

                    var label = row.getElementsByTagName('span');
                    //alert(chkbox[0].value);
                    var txt = row.getElementsByTagName('input');
                    //alert(txt[1].value);

                    if (txt[1].value == "") {
                        alert("Please Enter Quantity!!");
                        txt[1].focus();
                        return false;
                    }

                    if (prodVal == "") {

                        prodVal = txt[0].value + '|' + label[0].innerHTML + '|' + txt[1].value;
                        prodName = label[0].innerHTML + '(' + txt[1].value + ')';
                    }
                    else {
                        prodVal = prodVal + "," + txt[0].value + '|' + label[0].innerHTML + '|' + txt[1].value;
                        prodName = prodName + "," + label[0].innerHTML + '(' + txt[1].value + ')';
                    }
                    //chkbox[0].value = 0;
                    //txt[1].value = "";
                }

                document.getElementById("<%= hdnProdCode.ClientID %>").value = prodVal;
                document.getElementById("<%= hdnProdName.ClientID %>").value = prodName;
                //document.getElementById('lblProd').value = prodVal;

            }
            else {
                var table = document.getElementById("ctl00_MainContent_tbl");
                var rowCount = table.rows.length;

                for (var i = 0; i < rowCount; i++) {
                    var row = table.rows[i];
                    var chkbox = row.getElementsByTagName('select');
                    //alert(chkbox[0].value);
                    var txt = row.getElementsByTagName('input');
                    var lbl = row.getElementsByTagName('span');
                    //alert(chkbox);
                    if (txt[0].checked) {
                        if (txt[1].value == "") {
                            alert('Please Enter Quantity');
                            txt[1].focus();
                            return false;
                        }
                    }
                }
            }

            clickButton.click();
        }

        function Validate() {
            var lstFieldForce = document.getElementById('<%=ddlFieldForce.ClientID%>');
            var lstBaseLevel = document.getElementById('<%=ddlMR.ClientID%>');
            var ddlYear = document.getElementById('<%=ddlYear.ClientID%>');
            var ddlMonth = document.getElementById('<%=ddlMonth.ClientID%>');
            var rdoInput = document.getElementsByName('<%=rdoInput.ClientID%>');
            //var divInputs = document.getElementById('<%=divInputs.ClientID%>');
            //var btnSave = document.getElementById('<%=btnSave.ClientID%>');
            var rdoSelected = '';

            if (lstFieldForce.selectedIndex == -1) {
                alert("Please select FieldForce!!");
                lstFieldForce.focus();
                return false;
            }
            else if (lstBaseLevel.selectedIndex == -1) {
                alert("Please select BaseLevel!!");
                lstBaseLevel.focus();
                return false;
            }
            else if (ddlYear.selectedIndex == 0) {
                alert("Please select Year!!");
                ddlYear.focus();
                return false;
            }
            else if (ddlMonth.selectedIndex == 0) {
                alert("Please select Month!!");
                ddlMonth.focus();
                return false;
            }
        }

        function GetAllProducts() {
            var list = document.getElementById("<% =rdoInput.ClientID %>"); //Cleint ID of RadioButtonList
            var rdbtnLstValues = list.getElementsByTagName("input");

            var divInputs = document.getElementById('<%=divInputs.ClientID%>');

            //if (divProducts.length > 0) {
            divProducts.style.display = 'block';
            //}

            var Checkdvalue = '';
            for (var i = 0; i < rdbtnLstValues.length; i++) {
                if (rdbtnLstValues[i].checked) {
                    Checkdvalue = rdbtnLstValues[i].value;
                    break;
                }
            }
        }

        function ControlVisibility(control) {

            var chk = document.getElementById("ctl00_MainContent_chkNew" + control);
            var txt = document.getElementById("ctl00_MainContent_txtNew" + control);
            var objTextBox = document.getElementById("<%=txtInputs.ClientID%>");
            var hdnProdCode = document.getElementById("<%=hdnProdCode.ClientID%>");
            var hdnProdName = document.getElementById("<%=hdnGift.ClientID%>");

            if (chk.checked) {
                txt.style.display = "block";

                var table = document.getElementById("ctl00_MainContent_tbl");
                var rowCount = table.rows.length;
                objTextBox.value = "";
                for (var i = 0; i < rowCount; i++) {
                    var row = table.rows[i];
                    var chkbox = row.getElementsByTagName('select');
                    //alert(chkbox[0].value);
                    var txt = row.getElementsByTagName('input');
                    var lbl = row.getElementsByTagName('span');

                    if (txt[0].checked) {
                        // alert(txt[1].value);
                        if (objTextBox.value == "") {
                            objTextBox.value = lbl[0].innerHTML + "-" + txt[1].value;
                            hdnProdName.value = lbl[0].innerHTML + "-" + txt[1].value + "-" + txt[3].value;
                            hdnProdCode.value = txt[2].value + "-" + txt[1].value;
                        }
                        else {
                            objTextBox.value = objTextBox.value + "," + lbl[0].innerHTML + "-" + txt[1].value;
                            hdnProdName.value = hdnProdName.value + "," + lbl[0].innerHTML + "-" + txt[1].value + "-" + txt[3].value;
                            hdnProdCode.value = hdnProdCode.value + "," + txt[2].value + "-" + txt[1].value;
                        }
                    }
                    else {
                        objTextBox.value = objTextBox.value.replace(lbl[0].innerHTML + "-" + txt[1].value, "");
                        hdnProdName.value = hdnProdName.value.replace(lbl[0].innerHTML + "-" + txt[1].value + "-" + txt[3].value, "");
                        hdnProdCode.value = hdnProdCode.value.replace(txt[2].value + "-" + txt[1].value, "");
                    }
                }
                //this.SetValue();
            }
            else {
                txt.style.display = "none";
                var table = document.getElementById("ctl00_MainContent_tbl");
                var row = table.rows[control];
                var lbl = row.getElementsByTagName('span');
                var txt = row.getElementsByTagName('input');
                var txthdnProd = txt[2].value + "-" + txt[1].value;
                var txthdnProdName = lbl[0].innerHTML + "-" + txt[1].value + "-" + txt[3].value;
                var lblVal = lbl[0].innerHTML + "-" + txt[1].value;
                objTextBox.value = objTextBox.value.replace(lblVal + ",", "");
                objTextBox.value = objTextBox.value.replace("," + lblVal, "");
                objTextBox.value = objTextBox.value.replace(lblVal, "");
                objTextBox.value = objTextBox.value.replace(",,", ",");
                hdnProdCode.value = hdnProdCode.value.replace(txthdnProd + ",", "");
                hdnProdCode.value = hdnProdCode.value.replace("," + txthdnProd, "");
                hdnProdCode.value = hdnProdCode.value.replace(txthdnProd, "");
                hdnProdCode.value = hdnProdCode.value.replace(",,", ",");
                hdnProdName.value = hdnProdName.value.replace(txthdnProdName + ",", "");
                hdnProdName.value = hdnProdName.value.replace("," + txthdnProdName, "");
                hdnProdName.value = hdnProdName.value.replace(txthdnProdName, "");
                hdnProdName.value = hdnProdName.value.replace(",,", ",");
            }

            //alert(hdnProdName.value);
            this.addMultipleRows(hdnProdName.value);
        }

        function addMultipleRows(products) {
            var table = document.getElementById("<%= tblProductList.ClientID %>");
            var prodArray = products.split(',');

            var totalLength = table.rows.length - 1;
            this.deleteRow();
            //if (totalLength != prodArray.length) {
            for (var i = 0; i < prodArray.length; i++) {

                var prodVal = prodArray[i].split('-')
                var prodQty = '';
                var giftType = '';
                if (prodVal.length > 1) {
                    prodQty = prodVal[1];
                }

                if (prodVal.length > 2) {
                    giftType = prodVal[2];
                }
                addRow(prodVal[0], prodQty, giftType);
            }
            table.deleteRow(1);
            //}

        }

        function addRow(product, prodcount, newgiftType) {
            var table = document.getElementById("<%= tblProductList.ClientID %>");
            //alert(product);
            var rowCount = table.rows.length;
            var row = table.insertRow(rowCount);
            var colCount = table.rows[1].cells.length;
            for (var i = 0; i < colCount; i++) {
                var newcell = row.insertCell(i);

                newcell.innerHTML = table.rows[1].cells[i].innerHTML;
                //alert(newcell.childNodes);
                if (i == 0) {

                    //newcell.childNodes[1].innerText = product;
                    newcell.childNodes[1].innerHTML = product;
                    //alert("Test" + newcell.childNodes[1].innerText);
                }
                else if (i == 1) {
                    //newcell.childNodes[1].innerText = prodcount;
                    newcell.childNodes[1].innerHTML = prodcount;
                }
                else if (i == 2) {
                    //newcell.childNodes[1].innerText = newgiftType;
                    newcell.childNodes[1].innerHTML = newgiftType;
                }
            }
        }

        function deleteRow() {
            try {
                var table = document.getElementById("<%= tblProductList.ClientID %>");
                var rowCount = table.rows.length;
                for (var i = 2; i < rowCount; i++) {
                    var row = table.rows[i];

                    if (rowCount <= 1)
                    { break; }
                    table.deleteRow(i);
                    rowCount--;
                    i--;

                }
            } catch (e) {
                alert(e);
            }
        }
    
    </script>
    <script language="javascript" type="text/javascript">
            function ValidateDelete() {
            var lstFieldForce = document.getElementById('<%=ddlFieldForce.ClientID%>');
            var lstBaseLevel = document.getElementById('<%=ddlMR.ClientID%>');
            var ddlYear = document.getElementById('<%=ddlYear.ClientID%>');
            var ddlMonth = document.getElementById('<%=ddlMonth.ClientID%>');
            var rdoSelected = '';

            if (lstFieldForce.selectedIndex == 0) {
                alert("Please select FieldForce!!");
                lstFieldForce.focus();
                return false;
        }
         
         if (ddlYear.selectedIndex == 0) {
                alert("Please select Year!!");
                ddlYear.focus();
                return false;
        }
        else if (ddlMonth.selectedIndex == 0) {
                alert("Please select Month!!");
                ddlMonth.focus();
                return false;
        }
        else {
                return confirm('Do you want to delete Input(s)?') && confirm('Are you sure want to delete permanently?');
        }
        }
    </script>
    <center>
        <table>
            <tr>
                <td align="center" style="color: #8A2EE6; font-family: Verdana; font-weight: bold;
                    text-transform: capitalize; font-size: 14px; text-align: center;">
                    <asp:Label ID="lblHead" runat="server" Text="Input Despatch-Delete" Font-Underline="True"
                        Font-Bold="True" ></asp:Label>
                        </br>
                        </br>
                </td>
            </tr>
        </table>
    </center>
    <center>
        <table >
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="lblFieldForceName" runat="server" Text="FieldForce Name" 
                        SkinID="lblMand" ></asp:Label>
                </td>
                <td align="left">
                     <asp:DropDownList ID="ddlFieldForce" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlFieldForce_SelectedIndexChanged" CssClass="ddl"
                            SkinID="ddlRequired"></asp:DropDownList>
                    <asp:DropDownList ID="ddlFFType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlFFType_SelectedIndexChanged" Visible="False"
                            SkinID="ddlRequired">
                            <asp:ListItem Value="0" Text="Alphabetical"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Team" Selected="True"></asp:ListItem>
                        </asp:DropDownList>
                </td><td>
                        <asp:DropDownList ID="ddlAlpha" runat="server" AutoPostBack="true" 
                            OnSelectedIndexChanged="ddlAlpha_SelectedIndexChanged" SkinID="ddlRequired">
                        </asp:DropDownList>
                       
                        
                        <asp:DropDownList ID="ddlSF" runat="server" SkinID="ddlRequired" Visible="false">
                        </asp:DropDownList><td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td>
  
                  

                </td>
            </tr>
            <tr>
                <td align="left" class="stylespc">
                    <asp:Label ID="Label1" runat="server" Text="Base Level" SkinID="lblMand" Visible="False"
                        ></asp:Label>
                </td>
                <td class="stylespc" >
                     <asp:DropDownList ID="ddlMR" runat="server" SkinID="ddlRequired" CssClass="ddl" 
                         Visible="False"   >
                       
                        </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td class="stylespc">
                    <asp:Label ID="lblYear" runat="server" Text="Year" SkinID="lblMand"></asp:Label>
                </td >
                <td class="stylespc">
                    <asp:DropDownList ID="ddlYear" runat="server" SkinID="ddlRequired" class="dd">
                            <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td class="stylespc">
                    <asp:Label ID="lblMonth" runat="server" Text="Month" SkinID="lblMand"></asp:Label>
                </td>
                <td class="stylespc">
                    <asp:DropDownList ID="ddlMonth" runat="server" SkinID="ddlRequired" CssClass="dd">
                        <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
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
                <td class="style1"> <asp:Label ID="lnput" runat="server" Text="Input" SkinID="lblMand"></asp:Label></td>
                <td align="left" class="style1">
                    <asp:RadioButtonList ID="rdoInput" runat="server" RepeatDirection="Horizontal">
                   <%--     <asp:ListItem Value="Single" Text="Single Input wise" Selected="True"></asp:ListItem>--%>
                        <asp:ListItem Value="All" Text="All Input wise" Selected="True"></asp:ListItem>
                    </asp:RadioButtonList>
                &nbsp;<%--<asp:Button ID="btnGo" runat="server" Text="Go" CssClass="BUTTON" OnClick="btnGo_Click" OnClientClick="return Validate();" />--%>
                </br></td><tr align="center">
                   <td> <asp:Button ID="btnGo" runat="server" Text="Go" CssClass="BUTTON"  OnClick="btnGo_Click"  OnClientClick="return Validate();" />
                       &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                       <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="BUTTON" OnClick="btnDelete_Click" OnClientClick="return ValidateDelete()" />
                   <%--<asp:ImageButton ID="btnGo" runat="server" ImageUrl="~/Images/bt2.png"  Width="65px" Height="30px" OnClick="btnGo_Click"  OnClientClick="return Validate();" />--%>
                </td>
                 <td  align="left"  style="padding-bottom:15px;">
                    
                    <asp:LinkButton ID="LinkButton1" runat="server" Font-Bold="True" 
                        Font-Names="Aparajita" Font-Size="Medium" 
                        OnClientClick="Reset()" onclick="LinkButton1_Click">Clear List</asp:LinkButton>
                    <%--<asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/Images/bt2.png"  
                        Width="65px" Height="30px"   OnClientClick="return Reset();" 
                        />--%>
                </td>
            </tr>
            <tr>
                <td colspan="4" align="center">
                    <div id="divInputs" runat="server">
                        <table id="tblProducts" runat="server" width="60%" border="1" visible="false">
                            <tr>
                                <td align="left">
                                    <div class="demo">
                                        <div class="toggler">
                                            <span>
                                                <asp:TextBox ID="txtInputs" runat="server"  CssClass="dd" Width="180px"></asp:TextBox>
                                                <img id="ddlArrow" src="../../Images/down_arrow.jpg" style="margin-left: -23px; margin-bottom: -4px" />
                                            </span>
                                            <div id="effect" class="ui-widget-content">
                                                <asp:Panel ID="pnlList" runat="server" CssClass="dd" Width="180px" Style="white-space: nowrap;"  />
                                            </div>
                                        </div>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td align="center">
                                    <table id="tblProductList" runat="server" width="40%" border="1" class="mGrid">
                            <tr>
                                <td>
                                    Input
                                </td>
                                <td>
                                    Despatch Quantity
                                </td>
                                <td>
                                    Gift Type
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <span id="lblProduct" ></span>&nbsp;
                                </td>
                                <td>
                                    <span id="lblProductCount" ></span>
                                </td>
                                <td>
                                    <span id="lblGiftType" ></span>
                                </td>
                            </tr>
                        </table>
                                </td>
                            </tr>
                            </table>
                            <table align= "center">
                            <tr>&nbsp</tr>
                            <tr>
                                <td >
                                    <asp:DataList ID="gvSampleProducts" runat="server" AutoGenerateColumns="false" 
                                        Font-Size="9pt" HeaderStyle-BackColor="#0097AC" Width="110%" Height="173px"
                                       Visible="false"  BorderWidth="1px" BorderColor="black">
                                       <HeaderStyle  ForeColor="White"  BorderWidth="1px" BorderColor="black"  />
                                       <HeaderTemplate>
                                       
           
              <asp:Label ID="lblsln" Text="SL No" Font-Bold="true" Width="40px"  runat="server"></asp:Label>
                <asp:Label ID="lblgft" Text="Gift Name" Font-Bold="true" Width ="115px"  runat="server"></asp:Label>
                           <asp:Label ID="qty" runat="server" Text="Despatch Qty" Font-Bold="true" Width="88px"  ></asp:Label></HeaderTemplate>
                           <ItemStyle BackColor="White" ForeColor="Black" BorderWidth="1px" />
            <AlternatingItemStyle  />
            <ItemStyle  />  
             <AlternatingItemStyle BackColor="Gainsboro">
</AlternatingItemStyle>      
                                        <ItemTemplate>
                                          
                                             <asp:Label id="lblSLNO" runat="server"  Text='<%# (Container).ItemIndex+1 %>' Width="40px" ></asp:Label>
                                              
                                              
                                           
                                                    <asp:Label ID="lblInput" runat="server" Width="135px"  Text='<%# Eval("Gift_Name") %>' align="center "></asp:Label>
                                                  
                                               
                                            <asp:Label ID="txtQuantity" runat="server" Width="40px"  Text='<%# Eval("Despatch_Qty") %>'></asp:Label>
                                            
                                               <%--     <asp:TextBox ID="txtQuantity" runat="server" Width="40px"  Text='<%# Eval("Despatch_Qty") %>' ></asp:TextBox>--%>
                                                </ItemTemplate>
                                           
                                           
                                       
                                         
                                    </asp:DataList>
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
             <tr>&nbsp<td>
                <br />
                </td>
            </tr>
            <tr>
                <td colspan="4" align="center" style="padding-Right:90px;">
                    <asp:Button ID="btnSave" runat="server" Text="Save"   OnClientClick="SubmitForm();return false;" onclick="btnSave_Click"
                        CssClass="BUTTON" Visible="false" />

                         <%--<asp:ImageButton ID="btnSave" runat="server"   Width="65px" Height="30px" 
                        Visible="false" ImageUrl="~/Images/del.png"  
                        OnClientClick="SubmitForm();return false;" onclick="btnSave_Click" />--%>  
                    <asp:Button ID="btnHdn" runat="server" Text="Hidden" Style="display: none;" OnClick="btnSave_Click" />
                    <asp:HiddenField ID="hdnProdCode" runat="server"></asp:HiddenField>
                    <asp:HiddenField ID="hdnProdName" runat="server"></asp:HiddenField>
                    <asp:HiddenField ID="hdnGift" runat="server"></asp:HiddenField>
                    <asp:HiddenField ID="hdnInput" runat="server"></asp:HiddenField>
                </td>
            </tr>
        </table>
    </center>
    
    <link type="text/css" href="css/multiple-select.css" rel="Stylesheet" />
    <script type="text/javascript" src="JsFiles/multiple-select.js"></script>
    <%--<script type="text/javascript">
        $('[id*=lstFieldForce]').multipleSelect({
            onClose: function (event) {
                document.getElementById("<%= btnFieldForce.ClientID %>").click();
            }
        });

        $('[id*=lstBaseLevel]').multipleSelect();
    </script>
    --%>
    <script language="javascript" type="text/javascript">
        function GetSelectedValue() {

        }

        function ValidateProducts() {

            var txtInputs = document.getElementById("<%=txtInputs.ClientID%>");

            if (txtInputs.value == "") {
                alert("Please select Gifts!!");
                txtInputs.focus();
                return false;
            }
            else {
                var table = document.getElementById("ctl00_MainContent_tbl");
                var rowCount = table.rows.length;

                for (var i = 0; i < rowCount; i++) {
                    var row = table.rows[i];
                    var chkbox = row.getElementsByTagName('select');
                    //alert(chkbox[0].value);
                    var txt = row.getElementsByTagName('input');
                    var lbl = row.getElementsByTagName('span');
                    //alert(chkbox);
                    if (txt[0].checked) {
                        if (txt[1].value == "") {
                            alert('Please Enter Quantity');
                            txt[1].focus();
                            return false;
                        }
                    }
                }
            }

            document.getElementById('ctl00_MainContent_btnHdnProd').click();
        }
    </script>
</asp:Content>

