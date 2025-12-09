<%@ WebHandler Language="C#" Class="FileUploadHandler" %>

using System;
using System.Web;

public class FileUploadHandler : IHttpHandler {
    
    public void ProcessRequest (HttpContext context) {


        String DirNm = context.Request.Form("dirnm");
            context.Response.Write("Dir:"+DirNm+" File Name");
        HttpFileCollection files = context.Request.Files;
        string strAlrFile = "";
        for (int i = 0; i < files.Count; i++)
        {
            HttpPostedFile file = files[i];
              string filePath = context.Server.MapPath("~/Edetailing_files/EI/download/" + file.FileName);
              if (System.IO.File.Exists(filePath))
              {
                  strAlrFile += file.FileName +',';
              }
              else
              {
                  string fname = context.Server.MapPath("~/Edetailing_files/EI/download/" + file.FileName);
                  file.SaveAs(fname);
              }
        }

        if (strAlrFile.Length > 0)
        {           
            context.Response.Write("Dir:"+DirNm+"  File "+ strAlrFile + "This are files are already Exit");
        }
        else
        {
            context.Response.Write("Dir:"+DirNm+" :File Uploaded Successfully");
        } 
    }
 
    public bool IsReusable {
        get {
            return false;
        }
    }

}