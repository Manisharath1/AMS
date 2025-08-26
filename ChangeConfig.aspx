<%@ page language="C#" autoeventwireup="true" inherits="ChangeConfig, App_Web_cxfvq1jy" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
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
   <div id="config">
   <table width="100%" style="font-size:11px;">
   <tr><td colspan="3" align="left"><u><b>Server Configuration</b></u></td></tr>
   <tr>
   <td align="left" style=" width:20%;"  >Server Name</td>
   <td align="left" style=" width:1%;">&nbsp;</td>
   <td align="left" style=" width:79%;"> 
      <asp:TextBox ID="txtServer" runat="server"  Width="200px" Font-Size="12px" TabIndex="1" ValidationGroup="a"></asp:TextBox>
       <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"  Font-Size="12px"
      ControlToValidate="txtServer" ErrorMessage="Please Enter Server Name" 
      ValidationGroup="a"></asp:RequiredFieldValidator>
   </td>
   </tr>
   <tr>
   <td align="left" style=" width:20%;"  >SQL Authenticated Password for User Sa</td>
   <td align="left" style=" width:1%;">&nbsp;</td>
   <td align="left" style=" width:79%;"> 
   <asp:TextBox ID="txtPassword" runat="server" Width="200px" Font-Size="12px"
           TabIndex="2" TextMode="Password" ValidationGroup="a"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" Font-Size="12px"
        ControlToValidate="txtPassword" ErrorMessage="Please Enter Server Password" 
       ValidationGroup="a"></asp:RequiredFieldValidator>
   </td>
   </tr>

   <tr valign="top">
   <td style=" width:130px;" align="left">
     </td>
   <td style=" width:130px;" align="left">
 
   </td>
   <td align="left">
            <asp:Button ID="btnConfig" runat="server" TabIndex="3" Text="Ok" Width="60px" Font-Size="12px" ValidationGroup="a" onclick="btnConfig_Click" />

     
     </td>
   </tr>
   <tr valign="top">
   <td colspan="3" style=" padding-left:30px;">
   <asp:Label ID="Label1" runat="server" ForeColor="Red" Font-Size="11px"
         Text="Wrong Server or Password" Visible="False"></asp:Label>
   </td>
   </tr>
   </table>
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
