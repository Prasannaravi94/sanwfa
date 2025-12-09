<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TP_Lock.aspx.cs" Inherits="MasterFiles_MR_TP_Lock" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <style type="text/css">
#btnhome {
 background-color: lightgray;
 padding: .5em;
 -moz-border-radius: 5px;
 -webkit-border-radius: 5px;
 border-radius: 6px;
 color: green;
 font-family: 'Oswald';
 font-size: 20px;
 text-decoration: none;
 border: none;
}

#btnhome:hover {
 border: none;
 background: blue;
 color: white;
 box-shadow: 0px 0px 1px #777;
}
</style>
</head>
   
<body>
    <form id="form1" runat="server">
    <div>
        <br/>
        <br/>
        <table align="right">
            <tr>
                <td>
<asp:Button ID="btnhome" runat="server" Text="HOME" OnClick="btnhome_click"/>
                 </td>
             </tr>
            </table>
        <br/>
        <br/>
           <br/>
        <br/>
        <center>
           <div style="background-color:lightgreen;height:50px">
               <table cellpadding="5px" cellspacing="10px">
                   <tr>
                       <td>
               <asp:Label ID="lbltp" runat="server" Text="TP Entry Is Not Possible...Kindly Contact Your Administrator." Font-Size="20px" ForeColor="DarkGreen"></asp:Label>
                           </td>
                       </tr>
                   </table>
               </div>
            </center>
    
    </div>
    </form>
</body>
</html>
