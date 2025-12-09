<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Admin_Bulk_Messaging.aspx.cs" Inherits="MasterFiles_Options_Admin_Bulk_Messaging" %>


<%@ Register Src="~/UserControl/MenuUserControl.ascx" TagName="Menu" TagPrefix="ucl" %>
<%@ Register Src="~/UserControl/MGR_Menu.ascx" TagName="Menu1" TagPrefix="ucl1" %>
<%@ Register Src="~/UserControl/MR_Menu.ascx" TagName="Menu2" TagPrefix="ucl2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Bulk Messaging</title>
    <%--<link type="text/css" rel="stylesheet" href="../../../css/style.css" />--%>
    <link href="../../assets/css/style.css" rel="stylesheet" />
    <link id="cssMenu" runat="server" rel="stylesheet" />
    <link rel="icon" href="../../Images/favicon.ico" />
    <link href="../../css/bootstrap-4.3.1-dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="../../css/jquery.dataTables.min.css" rel="stylesheet" />
    <link href="../../css/fixedColumns.dataTables.min.css" rel="stylesheet" />
    <link href="../../css/responsive.dataTables.min.css" rel="stylesheet" />
    <link href="../../css/select.dataTables.min.css" rel="stylesheet" />
    <link href="../../css/buttons.dataTables.min.css" rel="stylesheet" />
    <link type="text/css" rel="stylesheet" href="../../css/bootstrap-select.min.css" />
    <link rel="stylesheet" type="text/css" href="../../css/daterangepicker.css" />
    <link href="../../css/Font-Awesome-4.7.0/css/font-awesome.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../../css/jquery-confirm.min.css" />
    <link href="../../css/Msg/editor.css" rel="stylesheet" />
    <link href="../../css/Msg/Msg.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <input id="MSG_SfCode" type="hidden" value='<%= Session["sf_code"] %>' />
        <input id="MSG_SfType" type="hidden" value='<%= Session["sf_type"] %>' />
        <input id="MSG_DivCode" type="hidden" value='<%= Session["div_code"] %>' />
        <div id="Divid" runat="server">
        </div>
        <br />
        <div class="container home-section-main-body position-relative clearfix">
            <div class="row">
                <div class="col-sm-12">
                    <div class="pull-right">
                        <a href="#" class="help" title="Help" data-toggle='modal' data-target='#modelHelp'>Help&nbsp;<i class="fa fa-question-circle"></i></a>
                    </div>
                </div>
            </div>
            <div class="row d-flex justify-content-center">
                <div class="btn-group btn-toggle">
                    <button id="btnMessage" class="btn btn-primary" data-toggle="collapse" data-target="dvMsg" style="display: none";>Message</button>
                    <button id="btnMail" class="btn btn-light" data-toggle="collapse" data-target="dvMail">Mail</button>
                    <button id="btnWhatsApp" class="btn btn-light" data-toggle="collapse" data-target="dvWP" style="display: none";>WhatsApp</button>
                </div>
            </div>
            <div id="dvMsg">
                <br />
                <div class="row">
                    <div class="col-lg-12">
                        <div class="designation-area clearfix">
                            <div class="single-des clearfix">
                                <asp:Label ID="lblMsg" runat="server" Width="100%" CssClass="label">Enter Message Content <span style="color:red">*</span></asp:Label>
                                <textarea id="txtEditorMSG" maxlength='160' runat="server"></textarea>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div id="dvMail">
                <br />
                <div class="row">
                    <div class="col-lg-12">
                        <div class="designation-area clearfix">
                            <button id="btnResetForm" class="btn btn-primary" style="display: none;"></button>
                            <asp:Label ID="lblSubject" runat="server" Width="100%" CssClass="label">Enter Subject line</asp:Label>
                            <input type="text" class="form-control" runat="server" width="100%" maxlength="70" id="txtSubject" />
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-lg-12">
                        <div class="designation-area clearfix">
                            <div class="single-des clearfix">
                                <asp:Label ID="lblMail" runat="server" Width="100%" CssClass="label">Enter Mail Content <span style="color:red">*</span></asp:Label>
                                <textarea id="txtEditorMail" runat="server"></textarea>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-lg-12">
                        <div class="designation-area clearfix">
                            <div class="single-des clearfix">
                                <asp:Label ID="lblAttachment" runat="server" Width="100%" CssClass="label">Attachment(s) </asp:Label>
                                <div class="custom-file">
                                    <input type="file" class="custom-file-input" runat="server" id="FileUpload" multiple="multiple" />
                                    <label class="custom-file-label" for="FileUpload">Select File(s) for attachment</label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div id="dvWP">
                <br />
                <div class="row">
                    <div class="col-lg-12">
                        <div class="designation-area clearfix">
                            <div class="single-des clearfix">
                                <asp:Label ID="lblWA" runat="server" Width="100%" CssClass="label">Enter Message Content </asp:Label>
                                <textarea id="txtEditorWA" runat="server"></textarea>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-lg-12">
                        <div class="designation-area clearfix">
                            <div class="single-des clearfix">
                                <asp:Label ID="lblImage" runat="server" Width="100%" CssClass="label">Attachment(s) </asp:Label>
                                <div class="custom-file">
                                    <input type="file" class="custom-file-input" runat="server" id="WAFile" accept="image/jpg, image/jpeg, image/png, application/msword, application/vnd.ms-excel, text/plain, application/pdf" multiple="multiple" />
                                    <label class="custom-file-label" for="WAFile">Select File(s) for attachment</label>
                                </div>
                            </div>
                            <%--<div class="single-des clearfix">
                                <asp:Label ID="lblImage" runat="server" Width="100%" CssClass="label">Attachment(s) </asp:Label>
                                <div class="custom-file">
                                    <input type="file" class="custom-file-input" runat="server" id="WAImage" accept="image/*" multiple="multiple" />
                                    <label class="custom-file-label" for="WAImage">Select Image(s) for attachment</label>
                                </div>
                            </div>
                            <div class="single-des clearfix">
                                <div class="custom-file">
                                    <input type="file" class="custom-file-input" runat="server" id="WAVideo" accept="video/*" multiple="multiple" />
                                    <label class="custom-file-label" for="WAVideo">Select Video(s) for attachment</label>
                                </div>
                            </div>
                            <div class="single-des clearfix">
                                <div class="custom-file">
                                    <input type="file" class="custom-file-input" runat="server" id="WADocs" accept="application/msword, application/vnd.ms-excel, application/vnd.ms-powerpoint,text/plain, application/pdf" multiple="multiple" />
                                    <label class="custom-file-label" for="WADocs">Select Document(s) for attachment</label>
                                </div>
                            </div>--%>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-lg-12">
                    <asp:Label ID="lblRecipient" runat="server" Width="100%" CssClass="label">Select Recipient(s) </asp:Label>
                </div>
            </div>
            <div class="row">
                <br />
                <div class="col-lg-12">
                    <div class="designation-area clearfix">
                        <div class="single-des clearfix">
                            <asp:Label ID="lblMode" runat="server" CssClass="label">Mode:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</asp:Label>
                            <div class="custom-control custom-radio custom-control-inline">
                                <input type="radio" class="custom-control-input" id="rdModeDoc" name="grpMode" checked />
                                <label class="custom-control-label" for="rdModeDoc">Doctors</label>
                            </div>
                            <%--<div class="custom-control custom-radio custom-control-inline">
                                <input type="radio" class="custom-control-input" id="rdModeFF" name="grpMode" />
                                <label class="custom-control-label" for="rdModeFF">Option 2</label>
                            </div>
                            <div class="custom-control custom-radio custom-control-inline">
                                <input type="radio" class="custom-control-input" id="defaultGroupExample3" name="grpMode" />
                                <label class="custom-control-label" for="defaultGroupExample3">Option 3</label>
                            </div>--%>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row">
                <br />
                <div class="col-lg-6">
                    <div class="designation-area clearfix">
                        <div class="single-des clearfix">
                            <asp:Label ID="lblFieldForceName" runat="server" Width="100%" CssClass="label">FieldForce Name <span style="color:red">*</span></asp:Label>
                            <asp:DropDownList ID="ddlFieldForce" Width="100%" runat="server" CssClass="selectpicker" data-live-search="true">
                            </asp:DropDownList>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6">
                    <br />
                    <div class="designation-area clearfix pull-right">
                        <div class="single-des clearfix">
                            <a href="#" class="Recipient" title="Recipient(s)" data-toggle='modal' style="font-weight: bold; font-size: 16px;" data-target='#modelSelection'><span id="spCount">(0)</span> Recipient(s) Selected &nbsp;</a>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row">
                <br />
                <div class="col-lg-12">
                    <div id="grdDoctors"></div>
                    <div class="w-100 designation-submit-button text-center clearfix">
                        <br />
                        <input type="button" id="btnSend" runat="server" value="Send" class="btn btn-primary" />
                    </div>
                </div>
            </div>
        </div>
        <div class="modal fade" id="modelHelp" tabindex="-1" role="dialog" aria-labelledby="lblHelp" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal">
                            <span aria-hidden="true" class="">×   </span><span class="sr-only">Close</span>
                        </button>
                        <h4 class="modal-title" id="lblHelp">Help</h4>
                    </div>
                    <div class="modal-body1">
                        <p style="font-weight: 200;">Search:</p>
                        <ul class="list-unstyled">
                            <li>For Multiple Value Search Use Vertical Bar Symbol '|' (without quotes) between keywords
                                    <ul>
                                        <li>For Ex: KEYWORD1|KEYWORD2</li>
                                    </ul>
                                <br />
                            </li>
                            <li>For Exact Keyword Match use Caret Symbol '^' (without quotes) at the start of the Keyword
                                    <ul>
                                        <li>For Ex: ^KEYWORD1</li>
                                    </ul>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
        <div class="modal" id="modelSelection" tabindex="-1" role="dialog">
            <div class="modal-dialog modal-xl" role="document">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Selection List</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="container-fluid">
                            <div class="row">
                                <br />
                                <div class="col-lg-12">
                                    <div id="grdSelection"></div>
                                    <div class="w-100 designation-submit-button text-center clearfix">
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <%--<button type="button" class="btn btn-secondary" data-dismiss="modal">
                            Cancel</button>
                        <button type="button" id="btnSave" class="btn btn-primary">
                            Update</button>--%>
                    </div>
                </div>
            </div>
        </div>
    </form>
    <script src="../../JsFiles/jquery-3.4.1.js"></script>
    <script src="../../JsFiles/jquery-ui.js"></script>
    <script src="../../assets/js/popper.min.js"></script>
    <script src="../../css/bootstrap-4.3.1-dist/js/bootstrap.min.js"></script>
    <script src="../../JsFiles/jquery.dataTables.min.js"></script>
    <script src="../../JsFiles/dataTables.fixedColumns.min.js"></script>
    <script src="../../JsFiles/dataTables.responsive.min.js"></script>
    <script src="../../JsFiles/dataTables.select.min.js"></script>
    <script src="../../JsFiles/dataTables.buttons.min.js"></script>
    <script type="text/javascript" src="../../JsFiles/bootstrap-select.min.js"></script>
    <script type="text/javascript" src="../../JsFiles/moment.min.js"></script>
    <script type="text/javascript" src="../../JsFiles/daterangepicker.min.js"></script>
    <script type="text/javascript" src="../../JsFiles/jquery-confirm.min.js"></script>
    <script src="../../JsFiles/Msg/editor.js"></script>
    <script src="../../JsFiles/Msg/dist/bs-custom-file-input.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/1.6.4/js/buttons.print.min.js"></script>
    <script src="../../JsFiles/Msg/BulkMsg.js"></script>
    <div class="container">
        <div class="row">
            <div id="loader" style="display: none">
                <div class="dot">
                </div>
                <div class="dot">
                </div>
                <div class="dot">
                </div>
                <div class="dot">
                </div>
                <div class="dot">
                </div>
                <div class="dot">
                </div>
                <div class="dot">
                </div>
                <div class="dot">
                </div>
                <div class="lading">
                </div>
            </div>
        </div>
    </div>
</body>
</html>
