<%@ WebHandler Language="C#" Class="BulkMsg" %>

using System;
using System.Web;
using System.IO;
using System.Text.RegularExpressions;
using System.Net;
using System.Net.Mail;
using System.Threading.Tasks;
//using SendGrid;
//using SendGrid.Helpers.Mail;

public class BulkMsg : IHttpHandler, System.Web.SessionState.IRequiresSessionState
{

    public void ProcessRequest(HttpContext context)
    {
        string objDivCode = "";
        objDivCode = context.Session["div_code"].ToString();
        try
        {
            var subject = HttpContext.Current.Request.Form["subjectData"].ToString();
            var content = HttpContext.Current.Request.Form["contentData"].ToString();
            var recipient = HttpContext.Current.Request.Form["recipientData"].ToString();

            if (objDivCode == "12" || objDivCode == "38" || objDivCode == "47")
            {
                if (context.Request.Files.Count > 0)
                {
                    string[] toMails = recipient.Split('^');
                    foreach (string toMail in toMails)
                    {
                        if (toMail != "")
                        {
                            if (IsValid(toMail))
                            {
                                string fromMail = "customercare@saneforce.com";
                                using (MailMessage mm = new MailMessage(fromMail, toMail))
                                {
                                    mm.Subject = subject;
                                    mm.Body = content;
                                    HttpPostedFile postedFile = context.Request.Files[0];
                                    HttpFileCollection UploadedFilesCollection = context.Request.Files;
                                    for (int i = 0; i < UploadedFilesCollection.Count; i++)
                                    {
                                        HttpPostedFile PostedFiles = UploadedFilesCollection[i];
                                        string fileName = Path.GetFileName(PostedFiles.FileName);
                                        if (fileName != "")
                                        {
                                            //PostedFiles.SaveAs(context.Server.MapPath("~/Uploads/") + fileName);
                                            mm.Attachments.Add(new System.Net.Mail.Attachment(PostedFiles.InputStream, fileName));
                                        }
                                    }

                                   mm.IsBodyHtml = true;
                                    SmtpClient smtp = new SmtpClient();
                                    smtp.Host = "smtp.sendgrid.net";
                                    //smtp.EnableSsl = true;
                                    NetworkCredential NetworkCred = new NetworkCredential("apikey", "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");

                                    smtp.UseDefaultCredentials = true;
                                    smtp.Credentials = NetworkCred;
                                    smtp.Port = 2525;
                                    smtp.Send(mm);
                                }
                            }
                        }
                    }
                }
                else
                {
                    string[] toMails = recipient.Split('^');
                    foreach (string toMail in toMails)
                    {
                        if (toMail != "")
                        {
                            if (IsValid(toMail))
                            {
                                string fromMail = "customercare@saneforce.com";
                                using (MailMessage mm = new MailMessage(fromMail, toMail))
                                {
                                    mm.Subject = subject;
                                    mm.Body = content;
                                    mm.IsBodyHtml = true;
                                    SmtpClient smtp = new SmtpClient();
                                    smtp.Host = "smtp.gmail.com";
                                    smtp.EnableSsl = true;
                                    NetworkCredential NetworkCred = new NetworkCredential(fromMail, "cc@321321");
                                    smtp.UseDefaultCredentials = true;
                                    smtp.Credentials = NetworkCred;
                                    smtp.Port = 587;
                                    smtp.Send(mm);
                                }
                            }
                        }
                    }
                }
            }
            else
            {
                if (context.Request.Files.Count > 0)
                {
                    string[] toMails = recipient.Split('^');
                    foreach (string toMail in toMails)
                    {
                        if (toMail != "")
                        {
                            if (IsValid(toMail))
                            {
                                string fromMail = "customercare@saneforce.com";
                                using (MailMessage mm = new MailMessage(fromMail, toMail))
                                {
                                    mm.Subject = subject;
                                    mm.Body = content;
                                    mm.Bcc.Add(fromMail);
                                    HttpPostedFile postedFile = context.Request.Files[0];
                                    HttpFileCollection UploadedFilesCollection = context.Request.Files;
                                    for (int i = 0; i < UploadedFilesCollection.Count; i++)
                                    {
                                        HttpPostedFile PostedFiles = UploadedFilesCollection[i];
                                        string fileName = Path.GetFileName(PostedFiles.FileName);
                                        if (fileName != "")
                                        {
                                            //PostedFiles.SaveAs(context.Server.MapPath("~/Uploads/") + fileName);
                                            mm.Attachments.Add(new Attachment(PostedFiles.InputStream, fileName));
                                        }
                                    }

                                    mm.IsBodyHtml = true;
                                    SmtpClient smtp = new SmtpClient();
                                    smtp.Host = "smtp.sendgrid.net";
                                    //smtp.EnableSsl = true;
                                    NetworkCredential NetworkCred = new NetworkCredential("apikey", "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");
                                    smtp.UseDefaultCredentials = true;
                                    smtp.Credentials = NetworkCred;
                                    smtp.Port = 2525;
                                    smtp.Send(mm);
                                }
                            }

                            //string plainTextContent = GetPlainTextFromHtml(content);

                            //Execute(toMail, subject, plainTextContent, content, context).Wait();
                            //var apiKey = Environment.GetEnvironmentVariable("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");
                            //var client = new SendGridClient(apiKey);
                            //string fromMail = "kitinfo@guficbio.com";
                            //var from = new EmailAddress(fromMail);
                            //var subject1 = subject;
                            //var to1 = new EmailAddress(toMail);
                            ////var plainTextContent1 = plainTextContent;
                            //var htmlContent1 = content;
                            //var msg = MailHelper.CreateSingleEmail(from, to1, subject1, "", htmlContent1);
                            //HttpPostedFile postedFile = context.Request.Files[0];
                            //HttpFileCollection UploadedFilesCollection = context.Request.Files;
                            //for (int i = 0; i < UploadedFilesCollection.Count; i++)
                            //{
                            //    HttpPostedFile PostedFiles = UploadedFilesCollection[i];
                            //    string fileName = Path.GetFileName(PostedFiles.FileName);
                            //    if (fileName != "")
                            //    {
                            //        //PostedFiles.SaveAs(context.Server.MapPath("~/Uploads/") + fileName);
                            //        System.IO.Stream fs = PostedFiles.InputStream;
                            //        System.IO.BinaryReader br = new System.IO.BinaryReader(fs);
                            //        var bytes = br.ReadBytes((Int32)fs.Length);
                            //        string base64String = Convert.ToBase64String(bytes, 0, bytes.Length);
                            //        var file = Convert.ToBase64String(bytes);
                            //        msg.AddAttachment(PostedFiles.FileName, file);
                            //    }
                            //}
                            //client.SendEmailAsync(msg);
                        }
                    }
                }
                else
                {
                    string[] toMails = recipient.Split('^');
                    foreach (string toMail in toMails)
                    {
                        if (toMail != "")
                        {
                            if (IsValid(toMail))
                            {
                                string fromMail = "customercare@saneforce.com";

                                using (MailMessage mm = new MailMessage(fromMail, toMail))
                                {
                                    mm.Subject = subject;
                                    mm.Body = content;
                                    mm.Bcc.Add(fromMail);
                                    mm.IsBodyHtml = true;
                                    SmtpClient smtp = new SmtpClient();
                                    smtp.Host = "smtp.sendgrid.net";
                                    smtp.EnableSsl = true;
                                    NetworkCredential NetworkCred = new NetworkCredential("apikey", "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");
                                    smtp.UseDefaultCredentials = true;
                                    smtp.Credentials = NetworkCred;
                                    smtp.Port = 2525;
                                    smtp.Send(mm);
                                }
                            }

                            //string plainTextContent = GetPlainTextFromHtml(content);

                            //var apiKey = Environment.GetEnvironmentVariable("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");
                            //var client = new SendGridClient(apiKey);
                            //string fromMail = "kitinfo@guficbio.com";
                            //var from = new EmailAddress(fromMail);
                            //var subject1 = subject;
                            //var to1 = new EmailAddress(toMail);
                            ////var plainTextContent1 = plainTextContent;
                            //var htmlContent1 = content;
                            //var msg = MailHelper.CreateSingleEmail(from, to1, subject1, "", htmlContent1);
                            //HttpPostedFile postedFile = context.Request.Files[0];
                            //HttpFileCollection UploadedFilesCollection = context.Request.Files;
                            //for (int i = 0; i < UploadedFilesCollection.Count; i++)
                            //{
                            //    HttpPostedFile PostedFiles = UploadedFilesCollection[i];
                            //    string fileName = Path.GetFileName(PostedFiles.FileName);
                            //    if (fileName != "")
                            //    {
                            //        //PostedFiles.SaveAs(context.Server.MapPath("~/Uploads/") + fileName);
                            //        System.IO.Stream fs = PostedFiles.InputStream;
                            //        System.IO.BinaryReader br = new System.IO.BinaryReader(fs);
                            //        var bytes = br.ReadBytes((Int32)fs.Length);
                            //        string base64String = Convert.ToBase64String(bytes, 0, bytes.Length);
                            //        var file = Convert.ToBase64String(bytes);
                            //        msg.AddAttachment(PostedFiles.FileName, file);
                            //    }
                            //}
                            //client.SendEmailAsync(msg);
                        }
                    }
                }
            }
        }
        catch (Exception ex)
        {
            throw ex;
        }
    }

    public bool IsValid(string emailaddress)
    {
        try
        {
            MailAddress m = new MailAddress(emailaddress);

            return true;
        }
        catch (FormatException)
        {
            return false;
        }
    }

    //private static void Main()
    //{
    //    Execute().Wait();
    //}

    //static async Task Execute(string to, string subject, string plainTextContent, string htmlContent, HttpContext context)
    //{
    //    var apiKey = Environment.GetEnvironmentVariable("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");
    //    var client = new SendGridClient(apiKey);
    //    string fromMail = "kitinfo@guficbio.com";
    //    var from = new EmailAddress(fromMail);
    //    var subject1 = subject;
    //    var to1 = new EmailAddress(to);
    //    var plainTextContent1 = plainTextContent;
    //    var htmlContent1 = htmlContent;
    //    var msg = MailHelper.CreateSingleEmail(from, to1, subject1, plainTextContent1, htmlContent1);
    //    HttpPostedFile postedFile = context.Request.Files[0];
    //    HttpFileCollection UploadedFilesCollection = context.Request.Files;
    //    for (int i = 0; i < UploadedFilesCollection.Count; i++)
    //    {
    //        HttpPostedFile PostedFiles = UploadedFilesCollection[i];
    //        string fileName = Path.GetFileName(PostedFiles.FileName);
    //        if (fileName != "")
    //        {
    //            //PostedFiles.SaveAs(context.Server.MapPath("~/Uploads/") + fileName);
    //            System.IO.Stream fs = PostedFiles.InputStream;
    //            System.IO.BinaryReader br = new System.IO.BinaryReader(fs);
    //            var bytes = br.ReadBytes((Int32)fs.Length);
    //            string base64String = Convert.ToBase64String(bytes, 0, bytes.Length);
    //            var file = Convert.ToBase64String(bytes);
    //            msg.AddAttachment(PostedFiles.FileName, file);
    //        }
    //    }
    //    var response = await client.SendEmailAsync(msg);
    //}

    //private string GetPlainTextFromHtml(string htmlString)
    //{
    //    string htmlTagPattern = "<.*?>";
    //    var regexCss = new Regex("(\\<script(.+?)\\)|(\\<style(.+?)\\)", RegexOptions.Singleline | RegexOptions.IgnoreCase);
    //    htmlString = regexCss.Replace(htmlString, string.Empty);
    //    htmlString = Regex.Replace(htmlString, htmlTagPattern, string.Empty);
    //    htmlString = Regex.Replace(htmlString, @"^\s+$[\r\n]*", "", RegexOptions.Multiline);
    //    htmlString = htmlString.Replace(" ", string.Empty);

    //    return htmlString;
    //}

    public bool IsReusable
    {
        get
        {
            return false;
        }
    }

}