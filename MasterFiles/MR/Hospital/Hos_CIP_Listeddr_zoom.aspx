
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Hos_CIP_Listeddr_zoom.aspx.cs" Inherits="MasterFiles_MR_Hospital_Hos_CIP_Listeddr_zoom" %>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
     <link type="text/css" rel="stylesheet" href="../../../css/Report.css" />
          <script type="text/javascript" src="//ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>


    <script src="../../../JsFiles/jquery-1.10.1.js"  type="text/javascript"></script>
<%--      <link type="text/css" rel="stylesheet" href="../../../css/style.css" />  
       <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />--%>
     <script src="//code.jquery.com/jquery-3.4.1.js"></script>
 <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-multiselect/0.9.16/css/bootstrap-multiselect.css">
 
    <script src="//ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>


    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <link href="../../../css/bootstrap.min.css"
        rel="stylesheet" type="text/css" />


    <title></title>
    <link type="text/css" rel="stylesheet" href="../../../css/style.css" />  
       <link type="text/css" rel="stylesheet" href="../../../css/Grid.css" />
     <style type="text/css">
             table {
    border-collapse: collapse;
}
table {
    border: 1px solid black;
}
table td {
    align: center;
}
 .center-button {
            display: flex;
            justify-content: center;
        }
 .container {
        text-align: center;
        margin-top: 50px; 
    }

    .btn-primary {
        padding: 10px 20px; 
        background-color: #007bff; 
        color: white; 
        border: none; 
        border-radius: 5px; 
        cursor: pointer; 
    }
</style>

   
    <%-- <script>
         $(document).ready(function () {
             $("#test").CreateMultiCheckBox({ width: '230px', defaultText: 'Select Below', height: '250px' });
         });
     </script>--%>
      <script type="text/javascript" src="../../../JsFiles/jquery-1.10.1.js"></script>
    <script type="text/javascript" src="../../../JsFiles/CommonValidation.js"></script>
     <script type="text/javascript">
         $(document).ready(function () {            
             $('#btnsave').click(function () {

                 var sf = $('#<%=ListBox1.ClientID%> :selected').text();
                if (sf == "") {
                     alert("Select Hospital");
                     $('#ListBox1').focus();
                     return false;
                 }


            });
        });
    </script>
    <script type="text/javascript">
        function Linkbtnclass_Click(drcode, drname) {
             event.preventDefault();
            //alert(drcode);
            //alert(drname);
            var table = document.getElementById('popupContainer');
            table.style.display = 'block';
            $('#hidedrcode').val(drcode);
             const labelValue1 = document.getElementById("label1").innerText;
             label1.innerText = "Hospital Selection " ;
            
            var dr = drname;
            const labelValue = document.getElementById("label2").innerText;
            label2.innerText = "DoctorsName: " + dr;


        }  
 
</script>
    
</head>
<body>
    <form id="form1" runat="server">
        <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
     <link href="../../../css/bootstrap.min.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="../../../JsFiles/bootstrap-3.0.3.min.js"></script>
    <link href="../../../css/bootstrap-multiselect.css"
        rel="stylesheet" type="text/css" />
    <script src="../../../JsFiles/bootstrap-multiselect.js"
        type="text/javascript"></script>

                    <div align="center">
                        <br />
                        <br />
                        <br />
                        <asp:Label ID="lblHead" runat="server" Text="UnMapped Doctor Count"  
                            Font-Bold="True " Font-Names="Verdana" Font-Size="10pt"></asp:Label> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </div>
                        <br />
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; <asp:Label ID="Label1" runat="server" Font-Bold="true" ForeColor="Black"
                                            Text="Field Force Name:" Font-Size="10pt"></asp:Label> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;
                        
                            <asp:Label ID="Label2" runat="server" Font-Bold="true" ForeColor="Black"
                                            Text="HQ:" Font-Size="10pt"></asp:Label>  &nbsp;        
                  
                          <asp:Label ID="lblHQ" runat="server" Font-Bold="True" Font-Size="10pt"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;

                             <asp:Label ID="Label6" runat="server" Font-Bold="true" ForeColor="Black"
                                            Text="Designation:" Font-Size="10pt"></asp:Label>&nbsp;
        
                          <asp:Label ID="lblDesgination" runat="server" Font-Bold="True" Font-Size="10pt"></asp:Label>
                             
                                       <asp:HiddenField ID="hidedrcode" runat="server" />
             <br/>
           <%--   <asp:Label ID="typecnt" runat="server" SkinID ="lblMand" Font-Names="Verdana" Font-Bold="True"  Font-Size="9pt"
                  Text="UnMapped List Dr Count" >
                            </asp:Label> --%>
                       <%--<asp:Label ID="txtname" runat="server" Text="" Font-Underline="True"
                            Font-Bold="True" Font-Names="Verdana" Font-Size="11pt"></asp:Label>--%>
                   
                  
       
        <div align="center">
               
                <asp:GridView ID="GridView1" runat="server" Width="70%" HorizontalAlign="Center" EmptyDataText="No Records Found"
                                AutoGenerateColumns="false" GridLines="None" CssClass="mGrid" AlternatingRowStyle-CssClass="alt" 
                               AllowSorting="True" RowStyle-Wrap="false" OnRowDataBound="Grd_HoscipLstdr_View_RowDataBound">
                                <HeaderStyle Font-Bold="False" />
                                <AlternatingRowStyle CssClass="alt"></AlternatingRowStyle>
                    <Columns>  
                   <asp:TemplateField HeaderText="S.No">
                                      <ItemTemplate>
                                            <asp:Label ID="lblSNo" runat="server" Text='<%#  ((GridViewRow)Container).RowIndex + 1 %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                        <asp:TemplateField HeaderText="dr code" ItemStyle-HorizontalAlign="Left" Visible="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lbldr_code" runat="server" Width="120px" Text='<%#Eval("listeddrcode")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>  
                                    <asp:TemplateField HeaderText="Listed Doctor Name" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblprd_code" runat="server" CssClass="doctorname" Width="120px" Text='<%#Eval("ListedDr_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField> 

                         <asp:TemplateField HeaderText="Qualification" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblqua" runat="server" Width="120px" Text='<%#Eval("Doc_Qua_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField> 


                        <asp:TemplateField HeaderText="Speciality" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblprd_spl" runat="server" Width="120px" Text='<%#Eval("Doc_Spec_ShortName")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField> 
                        <asp:TemplateField HeaderText="Category" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblprd_cat" runat="server" Width="120px" Text='<%#Eval("Doc_Cat_ShortName")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField> 
                        <asp:TemplateField HeaderText="Class" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblprd_class" runat="server" Width="120px" Text='<%#Eval("Doc_Class_ShortName")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField> 
                         <asp:TemplateField HeaderText="Terroritry" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblprd_ter" runat="server" Width="120px" Text='<%#Eval("Territory_Name")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField> 




                    </Columns>  
                    <FooterStyle BackColor="#99CCCC" ForeColor="#003399" />  
                    <HeaderStyle BackColor="#003399" Font-Bold="True" ForeColor="#CCCCFF" />  
                    <PagerStyle BackColor="#99CCCC" ForeColor="#003399" HorizontalAlign="Left" />  
                    <RowStyle BackColor="White" ForeColor="#003399" />  
                    <SelectedRowStyle BackColor="#009999" Font-Bold="True" ForeColor="#CCFF99" />  
                    <SortedAscendingCellStyle BackColor="#EDF6F6" />  
                    <SortedAscendingHeaderStyle BackColor="#0D4AC4" />  
                    <SortedDescendingCellStyle BackColor="#D6DFDF" />  
                    <SortedDescendingHeaderStyle BackColor="#002876" />  
                </asp:GridView>  
            </div>
      
           <br />
           <br /> 
  
           <br />

<%-- <asp:ModalPopupExtender Id="mpe" PopupControl Id="panel1" runat="server"></asp:ModalPopupExtender>--%>
<div class="container" id="popupContainer" style="display: none">
    <div class="row" style="display: flex; justify-content: center;">
        <div class="col-md-6" style="background-color: #d0ecfd" >
 
            <div style="padding: 10px 15px">
                <div class="form-group row">
                    <p class="text-center">
                        <asp:Label ID="label4" Text="Listed Doctor - Hospital Tagging" Font-Names="Verdana" Font-Bold="True"  Font-Size="12px" runat="server" BackColor="White"></asp:Label>
                    </p>
                </div>
                <div class="form-group row">
                    <asp:Label ID="label5" Text=" Listed Doctor Name:" Font-Size="12px" Font-Names="Verdana" Font-Bold="True" CssClass="col-sm-6 col-form-label" runat="server"></asp:Label>
                    <div class="col-sm-6">
                        <label class="doctor-name-holder"></label>
                    </div>
                </div>
                <div class="form-group row">
                    <asp:Label ID="Label3" Text="Select Hospital:" runat="server" Font-Size="12px" Font-Names="Verdana" Font-Bold="True" CssClass="col-sm-6 col-form-label"></asp:Label>
                    <div class="col-sm-6">
                        <asp:ListBox ID="ListBox1" runat="server" CssClass="form-control" SelectionMode="Multiple" Width="250px"></asp:ListBox>
                    </div>
                </div>
                <div class="form-group row">
                    <div class="centre-button">
                        <asp:Button ID="btnsave" Text="Update" CssClass="btn btn-primary" Font-Bold="True" runat="server" Font-Size="12px" Font-Names="Verdana" OnClick="btnUpdate_Click1"></asp:Button>
                    </div>
                </div>
            </div>

        </div>
    </div>

</div>


<script type="text/javascript">
   $(function () {
   
        $('.doctorname a').click(function (event) {
            event.preventDefault(); // Prevent the default action of the link
            $('#GridView1 tr').css('background-color','white' );  
            $(this).closest('tr').css('background-color','#FFC0D9');

            $('#popupContainer .doctor-name-holder').html($(this).html());
            $('#popupContainer').show();
        });

    
        $('#ListBox1').multiselect({
            enableFiltering: true,
            enableCaseInsensitiveFiltering: true,
            maxHeight: 250,
            includeSelectAllOption: true,
            buttonWidth: '200px' 
        });
    });
</script>
   
    </form>
</body>
</html>
