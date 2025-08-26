<%@ WebHandler Language="C#" Class="ComplainImage" %>

using System;
using System.Web;
using System.Data.SqlClient;
using System.Configuration;
public class ComplainImage : IHttpHandler {
    
    public void ProcessRequest (HttpContext context) {
        SqlDataReader rdr = null;
        SqlConnection conn = null;
        SqlCommand selcmd = null;
        try
        {
            conn = new SqlConnection(ConfigurationManager.ConnectionStrings["con"].ConnectionString);
            selcmd = new SqlCommand("select file_data from vw_ASM_RQ_SEND where rq_id=" + context.Request.QueryString["imgID"], conn);
            conn.Open();
            rdr = selcmd.ExecuteReader();
            while (rdr.Read())
            {
                if (rdr["file_data"] != DBNull.Value)
                {
                    context.Response.ContentType = "image/jpg";
                    context.Response.BinaryWrite((byte[])rdr["file_data"]);
                }
            }
            rdr.Close();
        }
        finally
        {
            conn.Close();
        }  
        //context.Response.ContentType = "text/plain";
       // context.Response.Write("Hello World");
    }
 
    public bool IsReusable {
        get {
            return false;
        }
    }

}