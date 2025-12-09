<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Input_Despatch_Upload_Ack.aspx.cs" Inherits="MasterFiles_Options_Input_Despatch_Upload_Ack" %>

<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Input Despatch Upload</title>
    <style type="text/css">
        td.stylespc {
            padding-bottom: 5px;
            padding-right: 5px;
        }
    </style>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
    <script type="text/javascript" src="../JsFiles/CommonValidation.js"></script>
    <script type="text/javascript" src="../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript">

        $(document).ready(function () {
            document.getElementById('<%= grdPrimary.ClientID %>').style.display = 'none';
         });
    </script>

</head>
<body>
    <form id="form1" runat="server">
        <div>
            <ucl:Menu ID="menu1" runat="server" />
            <br />
            <center>
                <asp:Panel ID="pnlSalesForce" Width="90%" runat="server">
                    <table cellpadding="5px" cellspacing="5px" style="border: 1px solid Black; background-color: White; height: 350px" width="60%">
                        <tr>
                            <td>
                                <br />
                            </td>
                        </tr>
                        <tr>

                            <td align="center" class="stylespc">

                                <table align="center" width="400px">
                                    <tr>
                                        <td>
                                            <asp:Label ID="lblMoth" runat="server" SkinID="lblMand"><span style="color:Red">*</span>Month</asp:Label>
                                        </td>
                                        <td>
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
                                        <td>
                                            <asp:Label ID="lblToYear" runat="server" SkinID="lblMand"><span style="color:Red">*</span> Year</asp:Label>

                                        </td>
                                        <td>
                                            <asp:DropDownList ID="ddlYear" runat="server">
                                                <asp:ListItem Selected="True" Value="0" Text="---Select---"></asp:ListItem>
                                            </asp:DropDownList>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:Label ID="lblExcel" runat="server" SkinID="lblMand"><span style="color:Red">*</span>Excel file</asp:Label>

                                        </td>
                                        <td>
                                            <asp:FileUpload ID="FlUploadcsv" runat="server" />

                                        </td>
                                    </tr>
                                    <tr>
                                        <td></td>
                                        <td>
                                            <asp:RadioButtonList ID="rdochksave" runat="server" RepeatDirection="Horizontal">
                                                <asp:ListItem Value="1" Enabled ="false" id="listval1">OverWite with Existing Records</asp:ListItem>
                                                <asp:ListItem Value="0" Selected="true">Only Insert</asp:ListItem>
                                            </asp:RadioButtonList></td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr><td><center><asp:Button ID="Button1" runat="server" CssClass="savebutton" Text="Upload" OnClick="btnUpload_Click" /></center></td></tr>
                   <tr><td> <div class="single-des clearfix" style="margin-left: 20px">
                <asp:Label ID="lblExc" runat="server" Text="Excel Format File"></asp:Label>
                <asp:LinkButton ID="lnkDownload" runat="server" ForeColor="Blue" Text="Download Here" OnClick="lnkDownload_Click"> 
                </asp:LinkButton>
            </div</td></tr>
                         </table>
                </asp:Panel>
            </center>
            <br />
            
           
            <br />
            <div class="row justify-content-center">
                <div class="col-lg-12">
                    <div class="designation-reactivation-table-area clearfix">
                        <div class="display-table clearfix">
                            <div class="table-responsive">
                                <asp:Panel ID="pnlprimary" runat="server" Visible="false">
                                    <center>
                                        <img src="../../Images/arrowdown1.gif" height="80px" alt="" />


                                        <h2 style="color: Red; font-weight: bold; font-size: x-large">Not Uploaded List</h2>
                                        <div class="single-des clearfix">
                                            <asp:GridView ID="grdPrimary" runat="server" Width="100%"
                                                CssClass="table" HeaderStyle-ForeColor="White" HeaderStyle-BackColor="Teal" PagerStyle-CssClass="gridview1" AlternatingRowStyle-CssClass="alt">

                                                <Columns>
                                                </Columns>
                                                <EmptyDataRowStyle CssClass="no-result-area" />
                                            </asp:GridView>
                                            <asp:Label ID="Label2" runat="server" Text="Download Not Uploaded List" CssClass="label"></asp:Label>
                                            <asp:LinkButton ID="lnlnot" runat="server"
                                                Text="Download Here" OnClick="lnlnot_Click"> 
                                            </asp:LinkButton>
                                        </div>
                                    </center>
                                </asp:Panel>


                                <br />
                                <br />
                                <br />
                                 <table style="margin-left: 20px">

                                        <tr>
                                            <td><b><u><font color="Blue">Input Upload Instruction</font></u></b></td>
                                        </tr>
                                        <tr>
                                            <td>1. &nbsp; Click the "Download Here" link in the Screen and Download the Excel file for "Input - Upload".</td>
                                        </tr>
                                        <tr>
                                            <td>2. &nbsp; After Downloading the Excel, the Mandatory Field is marked as "Yellow" Color in the Relevant Column.</td>
                                        </tr>
                                        <tr>
                                            <td>3. &nbsp; The User has to Fill the Employee ID, Input Code and Input Qty (Qty. will be Numeric).</td>
                                        </tr>
                                        <tr>
                                            <td>4. &nbsp; Employee Code is Available in the "Field Force Master" and Input Code is Available in the "Input Master".</td>
                                        </tr>
                                        <tr>
                                            <td>5. &nbsp; The User should Upload the "Inputs / Gifts / Product Reminders" on Monthwise. For Single Month Multiple times also can Upload.</td>
                                        </tr>
                                        <tr>
                                            <td>6. &nbsp; For the Particular Month, if User want to Upload again for overwriting the Existing Records, kindly select the Mode as "Overwrite with Existing Records".</td>
                                        </tr>
                                        <tr>
                                            <td>7. &nbsp; For the Particular Month, if User want to Update Extra Records without disturbing the Previous Records, Kindly Select the Mode as "Only Insert".</td>
                                        </tr>
                                        <tr>
                                            <td>8. &nbsp; Wrong Uploaded Records are downloaded with the link of "Not Uploaded List" in the Bottom of the Screen. </td>
                                        </tr>
                                        <tr>
                                            <td>9. &nbsp; If all the Filled Records are Perfect in the Excel File, then only Upload will happen on a "Successful" basis.</td>
                                        </tr>
                                    </table>
                                <%--<table style="margin-left: 20px">

                                    <tr>
                                        <td><b><u><font color="Blue">Sample Upload Instruction</font></u></b></td>
                                    </tr>
                                    <tr>
                                        <td>1. &nbsp; Click the "Download Here" link in the Screen and Download the Excel file for "Sample - Upload".</td>
                                    </tr>
                                    <tr>
                                        <td>2. &nbsp; After Downloading the Excel, the Mandatory Field is marked as "Yellow" Color in the Relevant Column.</td>
                                    </tr>
                                    <tr>
                                        <td>3. &nbsp; The User has to Fill the Employee ID, Sample ERP Code and Despatch Qty (Qty. will be Numeric).</td>
                                    </tr>
                                    <tr>
                                        <td>4. &nbsp; Employee Code is Available in the "Field Force Master" and Sample ERP Code is Available in the "Product Master".</td>
                                    </tr>
                                    <tr>
                                        <td>5. &nbsp; The User should Upload the samples on Monthwise. For Single Month Multiple times also can Upload.</td>
                                    </tr>
                                    <tr>
                                        <td>6. &nbsp; For the Particular Month, if User want to Upload again for overwriting the Existing Records, kindly select the Mode as "Overwrite with Existing Records".</td>
                                    </tr>
                                    <tr>
                                        <td>7. &nbsp; For the Particular Month, if User want to Update Extra Records without disturbing the Previous Records, Kindly Select the Mode as "Only Insert".</td>
                                    </tr>
                                    <tr>
                                        <td>8. &nbsp; Wrong Uploaded Records are downloaded with the link of "Not Uploaded List" in the Bottom of the Screen. </td>
                                    </tr>
                                    <tr>
                                        <td>9. &nbsp; If all the Filled Records are Perfect in the Excel File, then only Upload will happen on a "Successful" basis.</td>
                                    </tr>
                                </table>--%>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
