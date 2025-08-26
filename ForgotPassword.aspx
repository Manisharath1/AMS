<%@ page language="C#" autoeventwireup="true" inherits="ForgotPassword, App_Web_cxfvq1jy" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Asset Management System</title>
    <link rel="shortcut icon" type="image/x-icon" href="favicon.ico" />
     <link href="newindex.css" rel="stylesheet" type="text/css" />

</head>
<body>
    <form id="form1" runat="server">
     <center>
    <div id="mainDiv">
    <div id="header">
    <div id="headerL">
   <div id="title" style="background:left url(images/logo.png) no-repeat;">&nbsp;
<asp:HyperLink ID="HyperLink1" runat="server" 
        NavigateUrl="~/Default.aspx" Height="100%" Width="100%"></asp:HyperLink>
</div>
</div>
<div id="headerR">
<div id="Rtitle">&nbsp;</div>

</div>
 <div class="clear"></div>
 
    </div>
    <div id="contain">
   <div id="forgotPwd">
   <center>
   <table cellpadding="0" cellspacing="0" style=" border :1px solid gray; width:600px;">
   <tr>
   <td style=" padding:20px;">
   <table width="100%" cellpadding="0" cellspacing="0">
   <tr><td colspan="2" style=" font-size:15px; font-weight:bold; border-bottom:1px solid gray;">Reset your Password</td></tr>
   <tr>
   <td style=" width:20%;"></td>
   <td style=" padding-top:10px; width:80%;" align="left">Enter your Login Id</td>
   </tr>
    <tr>
   <td> </td>
   <td><asp:TextBox ID="txtLoginId" runat="server" Width="200px"></asp:TextBox> </td>
   </tr>
   <tr>
   <td></td>
   <td> <asp:Label ID="lblmessage" runat="server" 
        Text="" ForeColor="Red" Font-Size="12px"></asp:Label>  </td>
   </tr>
   </table>
   </td>
   </tr>
   <tr style=" background-color:Silver;"><td align="right" style=" padding-right:20px; height:40px;">
     <asp:Button ID="btnsave" runat="server" Text="Reset"  Width="100px" Font-Size="12px"
        onclick="btnsave_Click" />
   </td></tr>
   </table>
   </center>

   </div>
    </div>

     <div id="footer">
     <div id="ftrhr"><hr /></div>
<div id="ftrcontain">A Product of &nbsp; <a href="http://sagacityinfotech.co.in" target="_blank">
            Sagacity Infotech Pvt Ltd .</a></div>
           
</div>
    </div>
    </center>
    </form>
</body>
</html>
