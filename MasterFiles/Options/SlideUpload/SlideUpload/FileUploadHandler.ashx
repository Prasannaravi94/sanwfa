<%@ WebHandler Language="C#" Class="FileUploadHandler" %>

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.Services;
using System.Web.UI.WebControls;
using Bus_EReport;
using System.Web.Script.Services;
using System.Data;
using System.IO;

public class FileUploadHandler : IHttpHandler, System.Web.SessionState.IRequiresSessionState
{
    
    public void ProcessRequest (HttpContext context) {
        HttpFileCollection files = context.Request.Files;
        Product prd = new Product();
        DataSet ds = new DataSet();
        string Div_Code = "";
        string Div_Name = "";
        
        Div_Code = context.Session["div_code"].ToString();
        Div_Name = context.Session["Division_SName"].ToString();

        string strFile = context.Session["ImageNameGet"].ToString();
        string[] ArySesValue = strFile.Split(',');
        
        ds = prd.GetFileFolderPath(Div_Code);
        string strAlrFile = "";

        foreach (string file1 in context.Request.Files)
        //for (int i = 0; i < str.Length; i++)
        {
            HttpPostedFile file = context.Request.Files[file1.ToString()];   
            foreach (string st in ArySesValue)
            {
                string[] stchk = file.FileName.Split('.');
                string[] stsp = st.Split('&');
                if (stsp[0].Contains(stchk[0]))
                {
                    string filePath = context.Server.MapPath("~/Edetailing_files/" + Div_Name + "/download/" + st.Replace("&", "_"));
                    if (System.IO.File.Exists(filePath))
                    {
                        strAlrFile += st + ',';
                    }
                    else
                    {
                        string[] strSplitName = file.FileName.Split('.');
                        //string fname = context.Server.MapPath("~/Edetailing_files/KS/download/" + strSplitName[0] + "_" + DateTime.Now.ToString("dd_MM_yyyy_HH_mm_ss") + "." + strSplitName[1]);
                        string fname = context.Server.MapPath("~/Edetailing_files/" + Div_Name + "/download/" + st.Replace("&", "_"));
                        file.SaveAs(fname);
                    }
                }
            }


        }

        if (strAlrFile.Length > 0)
        {           
            context.Response.Write("File "+ strAlrFile + "This are files are already Exit");
        }
        else
        {
            context.Response.Write("File Uploaded Successfully");
        }
       
    }
 
    public bool IsReusable {
        get {
            return false;
        }
    }

}