<%@ Page Language="C#" AutoEventWireup="true" CodeFile="rptLeave_Card.aspx.cs" Inherits="MIS_Reports_rptLeave_Card" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link type="text/css" rel="stylesheet" href="../css/Report.css" />
    <script src="../JsFiles/jquery-1.10.1.js" type="text/javascript"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script language="Javascript">
        function RefreshParent() {
            window.opener.document.getElementById('form1').click();
            window.close();
        }
    </script>
    <script type="text/javascript">
        $(function () {
            $('#btnExcel').click(function () {
                var url = 'data:application/vnd.ms-excel,' + encodeURIComponent($('#pnlContents').html())
                location.href = url
                return false
            })
        })
    </script>
    <style type="text/css">
        .box
        {
            background: #FFFFFF;
            border: 2px solid #FC8EAC;
            border-radius: 8px;
        }
        
        .box2
        {
            background: #FFFFFF;
            border: 2px solid #7E8D29;
            border-radius: 8px;
        }
        
      .Grid {background-color: #fff; margin: 5px 0 10px 0; border: solid 1px #525252; border-collapse:collapse; font-family:Calibri; color: #474747;}

.Grid td {

      padding: 2px;

      border: solid 1px #c1c1c1; }

.Grid th  {

      padding : 4px 2px;

      color: black;

      background: #CEE578 url(Images/grid-header.png) repeat-x top;

      border-left: solid 1px #525252;

      font-size: 0.9em; }

.Grid .alt {

      background: #fcfcfc url(Images/grid-alt.png) repeat-x top; }

.Grid .pgr {background: #CEE578 url(Images/grid-pgr.png) repeat-x top; }

.Grid .pgr table { margin: 3px 0; }

.Grid .pgr td { border-width: 0; padding: 0 6px; border-left: solid 1px #666; font-weight: bold; color: #fff; line-height: 12px; }  

.Grid .pgr a { color: Gray; text-decoration: none; }

.Grid .pgr a:hover { color: #000; text-decoration: none; }
        table {  
    color: #333;
    font-family: Helvetica, Arial, sans-serif;
    width: 80%; 
    border-collapse: 
    collapse; border-spacing: 0; 
}

td, th {  
   /* No more visible border */
    height: 30px; 
    transition: all 0.3s;  /* Simple transition for hover effect */
}

th {  
    background: #DFDFDF;  /* Darken header a bit */
    font-weight: bold;
}

td {  
   
    text-align: left;
}

/* Cells in even rows (2,4,6...) are one color */        
tr:nth-child(even) td { background: #F1F1F1; }   

/* Cells in odd rows (1,3,5...) are another (excludes header cells)  */        

/* Hover cell effect! */
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <br />
        <center>
        <asp:Panel ID="pnlbutton" runat="server">
        
            <table width="100%">
                <tr>
                    <td width="40%">
                    </td>
                 
                    <td width="40%" align="left">
                        <asp:Label ID="lblccp" runat="server" Text="Leave Card" Font-Size="18px" Font-Underline="true"
                            Font-Bold="true" ForeColor="Magenta"></asp:Label>
                    </td>
                   
                    <td align="right" >
                        <table >
                            <tr>
                                <td >
                                    <asp:Button ID="btnPrint" runat="server" Text="Print" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                        OnClick="btnPrint_Click" />
                                </td>
                                <td >
                                    <asp:Button ID="btnExcel" runat="server" Text="Excel" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px" />
                                </td>
                                <td >
                                    <asp:Button ID="btnClose" runat="server" Text="Close" Font-Names="Verdana" Font-Size="10px"
                                        BorderColor="Black" BorderStyle="Solid" BorderWidth="1" Height="25px" Width="60px"
                                        OnClientClick="RefreshParent();" OnClick="btnClose_Click" />
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
            <br />
        </asp:Panel>
        </center>
        <center>
            <asp:Panel ID="pnlContents" runat="server">
                <table width="70%">
                    <tr>
                        
                        <td>
                            <table class="blueTable">
                                <thead>
                                    <tr>
                                        <th class="style1" colspan="2">
                                            Employee Details
                                        </th>
                                    </tr>
                                </thead>
                                <tfoot>
                                </tfoot>
                                <tbody>

                                 <tr>
                                        <td>
                                        <div style="border:2px; color:#FC8EAC">
                                            <asp:Label ID="Label3" runat="server" Text="Division Name" Font-Bold="true" ForeColor="#004225"></asp:Label>
                                            </div>
                                        </td>
                                        <td>
                                            <asp:Label ID="lbl_div" runat="server" Font-Bold="true" ForeColor="#800020"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                        <div style="border:2px; color:#FC8EAC">
                                            <asp:Label ID="Label2" runat="server" Text="EMP Code" Font-Bold="true" ForeColor="#004225"></asp:Label>
                                            </div>
                                        </td>
                                        <td>
                                            <asp:Label ID="empcode" runat="server" Font-Bold="true" ForeColor="#800020"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:Label ID="Label4" Text="EMP Name" runat="server" Font-Bold="true" ForeColor="#004225"></asp:Label>
                                        </td>
                                        <td>
                                            <asp:Label ID="name" runat="server" Font-Bold="true" ForeColor="#800020"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:Label ID="Label5" Text="HQ" runat="server" Font-Bold="true" ForeColor="#004225"></asp:Label>
                                        </td>
                                        <td>
                                            <asp:Label ID="hq" runat="server" Font-Bold="true" ForeColor="#800020"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:Label ID="Label7" Text="Designation" runat="server" Font-Bold="true" ForeColor="#004225"></asp:Label>
                                        </td>
                                        <td>
                                            <asp:Label ID="desg" runat="server" Font-Bold="true" ForeColor="#800020"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:Label ID="Label9" Text="User Status" runat="server" Font-Bold="true" ForeColor="#004225"></asp:Label>
                                        </td>
                                        <td>
                                            <asp:Label ID="status" runat="server" Font-Bold="true" ForeColor="#800020"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:Label ID="Label11" Text="DOJ" runat="server" Font-Bold="true" ForeColor="#004225"></asp:Label>
                                        </td>
                                        <td>
                                            <asp:Label ID="doj" runat="server" Font-Bold="true" ForeColor="#800020"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:Label ID="Label13" Text="DOC" runat="server" Font-Bold="true" ForeColor="#004225"></asp:Label>
                                        </td>
                                        <td>
                                            <asp:Label ID="doc" runat="server" Font-Bold="true" ForeColor="#800020"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                        <td>
                            <div>
                                <asp:Label ID="lblelig" Text="Leave Eligibility" runat="server" Font-Bold="true"
                                    ForeColor="#C36241" Font-Size="16px"></asp:Label>
                            </div>
                            <table class="blueTable">
                                <thead>
                                    <tr>
                                        <th class="style1">
                                            PL
                                        </th>
                                        <th class="style1">
                                            SL
                                        </th>
                                        <th class="style1">
                                            CL
                                        </th>
                                    </tr>
                                </thead>
                                <tfoot>
                                </tfoot>
                                <tbody>
                                    <tr>
                                        <td>
                                            <asp:Label ID="pl" runat="server" Font-Bold="true" ForeColor="#FF007F"></asp:Label>
                                        </td>
                                        <td>
                                            <asp:Label ID="sl" runat="server" Font-Bold="true" ForeColor="#FF007F"></asp:Label>
                                        </td>
                                        <td>
                                            <asp:Label ID="cl" runat="server" Font-Bold="true" ForeColor="#FF007F"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                            <br />
                            <br />

                              <div>
                                <asp:Label ID="Label1" Text="Leave Balance" runat="server" Font-Bold="true"
                                    ForeColor="#C36241" Font-Size="16px"></asp:Label>
                            </div>
                            <table class="blueTable">
                                <thead>
                                    <tr>
                                        <th class="style1">
                                            PL
                                        </th>
                                        <th class="style1">
                                            SL
                                        </th>
                                        <th class="style1">
                                            CL
                                        </th>
                                    </tr>
                                </thead>
                                <tfoot>
                                </tfoot>
                                <tbody>
                                    <tr>
                                        <td>
                                            <asp:Label ID="plbal" runat="server" Font-Bold="true" ForeColor="#FF007F"></asp:Label>
                                        </td>
                                        <td>
                                            <asp:Label ID="slbal" runat="server" Font-Bold="true" ForeColor="#FF007F"></asp:Label>
                                        </td>
                                        <td>
                                            <asp:Label ID="clbal" runat="server" Font-Bold="true" ForeColor="#FF007F"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                    </tr>
                </table>
                <br />
                <br />
                <table align="center" width="90%" class="box">
                    <tr>
                        <td align="center" style="display: inline;">
                            <div align="center" >
                                <asp:Label ID="lblpl" Text="PL" Font-Bold="true" runat="server" Font-Size="16px"
                                    ForeColor="#728C00"></asp:Label>
                            </div>
                            <asp:GridView ID="grdpl" runat="server" Width="100%" HorizontalAlign="Center" AutoGenerateColumns="false"
                                RowStyle-Wrap="false" GridLines="None" OnRowDataBound="grdpl_RowDataBound" HeaderStyle-Wrap="false" ShowFooter="true"
                                CssClass="mGrid" AlternatingRowStyle-CssClass="alt" EmptyDataText="No Records Found">
                                <HeaderStyle Font-Bold="False" />
                                <PagerStyle CssClass="pgr"></PagerStyle>
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                    <asp:TemplateField HeaderText="Applied Date" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblapplied_date" runat="server" Text='<%#  Eval("applied_date") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="From Date" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblFrom_Date" runat="server" Text='<%#  Eval("From_Date") %>'></asp:Label>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="To Date" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTo_Date" runat="server" Text='<%#  Eval("To_Date") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Remarks/<br>Reason" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblReason" runat="server" Text='<%#  Eval("Reason") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Leave Count" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblNo_of_Days" runat="server" Text='<%#  Eval("No_of_Days") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Approved Date" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblApproved_date" runat="server" Text='<%#  Eval("Approved_date") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Approved By" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblApproved_By" runat="server" Text='<%#  Eval("Approved_By") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" BorderStyle="Solid"
                                    BorderWidth="2" Font-Bold="True" ForeColor="Black" Height="5px" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                        
                        <td align="center" style="display: inline">
                            <div align="center" >
                                <asp:Label ID="lblal" Text="SL" Font-Bold="true" runat="server" ForeColor="#DE5D83"
                                    Font-Size="16px"></asp:Label>
                            </div>
                            <asp:GridView ID="grdsl" runat="server" Width="100%" HorizontalAlign="Center" HeaderStyle-Wrap="false"
                                RowStyle-Wrap="false" EmptyDataText="No Records Found" AutoGenerateColumns="false" ShowFooter="true"
                                GridLines="None" CssClass="mGrid" OnRowDataBound="grdsl_RowDataBound" AlternatingRowStyle-CssClass="alt">
                                <HeaderStyle Font-Bold="False" />
                                <PagerStyle CssClass="pgr"></PagerStyle>
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                    <asp:TemplateField HeaderText="Applied Date" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblapplied_date" runat="server" Text='<%#  Eval("applied_date") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="From Date" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblFrom_Date" runat="server" Text='<%#  Eval("From_Date") %>'></asp:Label>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="To Date" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTo_Date" runat="server" Text='<%#  Eval("To_Date") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Remarks/<br>Reason" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblReason" runat="server" Text='<%#  Eval("Reason") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Leave Count" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblNo_of_Days" runat="server" Text='<%#  Eval("No_of_Days") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Approved Date" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblApproved_date" runat="server" Text='<%#  Eval("Approved_date") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Approved By" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblApproved_By" runat="server" Text='<%#  Eval("Approved_By") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" BorderStyle="Solid"
                                    BorderWidth="2" Font-Bold="True" ForeColor="Black" Height="5px" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                        <td>
                        </td>
                        <td align="center" style="display: inline">
                            <div align="center" >
                                <asp:Label ID="lblcl" Text="CL" runat="server" Font-Bold="true" ForeColor="#79443B"
                                    Font-Size="16px"></asp:Label>
                            </div>
                            <asp:GridView ID="grdcl" runat="server" Width="100%" HorizontalAlign="Center" HeaderStyle-Wrap="false"
                                RowStyle-Wrap="false" EmptyDataText="No Records Found" AutoGenerateColumns="false" ShowFooter="true"
                                GridLines="None" CssClass="mGrid" OnRowDataBound="grdcl_RowDataBound" AlternatingRowStyle-CssClass="alt">
                                <HeaderStyle Font-Bold="False" />
                                <PagerStyle CssClass="pgr"></PagerStyle>
                                <SelectedRowStyle BackColor="BurlyWood" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                                <Columns>
                                    <asp:TemplateField HeaderText="Applied Date" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblapplied_date" runat="server" Text='<%#  Eval("applied_date") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="From Date" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblFrom_Date" runat="server" Text='<%#  Eval("From_Date") %>'></asp:Label>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="To Date" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTo_Date" runat="server" Text='<%#  Eval("To_Date") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Remarks/<br>Reason" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblReason" runat="server" Text='<%#  Eval("Reason") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Leave Count" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblNo_of_Days" runat="server" Text='<%#  Eval("No_of_Days") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Approved Date" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblApproved_date" runat="server" Text='<%#  Eval("Approved_date") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Approved By" HeaderStyle-HorizontalAlign="left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblApproved_By" runat="server" Text='<%#  Eval("Approved_By") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataRowStyle BackColor="AliceBlue" BorderColor="Black" BorderStyle="Solid"
                                    BorderWidth="2" Font-Bold="True" ForeColor="Black" Height="5px" HorizontalAlign="Center"
                                    VerticalAlign="Middle" />
                            </asp:GridView>
                        </td>
                    </tr>
                </table>
            </asp:Panel>
        </center>
    </div>
    </form>
</body>
</html>
