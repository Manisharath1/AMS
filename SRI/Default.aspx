<%@ page language="C#" autoeventwireup="true" inherits="_Default, App_Web__rzl2yip" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Asset Management System</title>
    <link rel="shortcut icon" type="image/x-icon" href="favicon.ico" />
     <link href="newindex.css" rel="stylesheet" type="text/css" />
            <link href="css/st1.css" rel="stylesheet" type="text/css" />
  <script type="text/javascript">
           window.history.forward();
           function noBack()
           { window.history.forward(); }     </script>
      <style type="text/css">
     .staticPanel {  
	             width:450px; 
	             height:30px; 
                 background-color:White; 
	             border: solid 2px #4485F5;  
	             
	              vertical-align:middle;
	              
	        }
	        
	        .modalBackground
{
background-color: fff;
filter: alpha(opacity=80);
opacity: 0.8;
z-index: 100;
}  
     </style>
</head>
<body>
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
     <center>
<div id="mainDiv">
    <div id="header">
    <div id="headerL">
    <div id="title">&nbsp;
    
   
</div>

</div>
<div id="headerR">
<div id="Rtitle">&nbsp;</div>
</div>
 <div class="clear"></div>
  
    </div>
  
    <div id="pagebody">
     <div id="bodypart1">
     <div id="asset">
     
           <div id="tab">
           <center>
            <div style=" z-index:1;">
             <asp:Panel ID="Panel1" runat="server" CssClass="staticPanel">
                 <div id="topsearch" style=" width:100%; height:100%; float:left; text-align:left; ">
    <table width="100%" cellpadding="0" cellspacing="0">
    <tr valign="top">
    <td style=" width:88%;"> 
        <asp:TextBox ID="txtSearch" runat="server" Height="83%" BorderColor="White" BorderStyle="None" AutoPostBack="true"
          Width="100%" ontextchanged="txtSearch_TextChanged"></asp:TextBox>
    </td>
    <td style=" padding-top:7px; padding-right:3px;">
        <asp:ImageButton ID="imgBtnAdvance" runat="server"  ImageUrl="~/images/arrow.png"
            onclick="imgBtnAdvance_Click" />
  
    </td>
    <td>
        <asp:ImageButton ID="imgSearch" runat="server" ImageUrl="~/layout/search2.png"  Height="94%" onclick="imgSearch_Click"
            /></td>
   
    </tr>
    </table>
    &nbsp; 
                                       
    </div>

                </asp:Panel>
           </div>
           <div style=" z-index:2;">
            <table cellpadding="0" cellspacing="0" width="100%">
          <tr valign="top">
          <td align="left" style=" width:50%; padding-left:20px; padding-top:20px;">
           <table cellpadding="0" cellspacing="0" width="100%">
           <tr>
           <td><span>MANAGEMENT</span></td>
           
           </tr>
           <tr>
           <td>
            <p style=" padding-top:5px;">
    Data entry of detail of assets and barcode generation.
    Calculates depreciation value. Search an asset.
     Provides reports of stock register & asset register.
     </p>
           </td>
           </tr>
            <tr>
           <td style=" padding-top:15px;">
           <span>MAINTENANCE</span>
           </td>
           
           </tr>
            <tr>
           <td>
            <p style=" padding-top:5px;">
    Manage the Annual Maintenance Contract.
     Renew expired contracts. 
    Maintain detail of services hubs of assets. 
    Reports about expiry of AMC. 
 
     </p>
           </td>
           </tr>
           <tr>
           <td style=" padding-top:15px;"><span>My Assets</span></td>
           </tr>
           <tr>
           <td>
            <p style=" padding-top:5px;">
  Know details of assets issued in your name.Write
  complain and track its status.Take a printout of the list of your assets.
    
     </p>
           </td>
           </tr>
           </table>
          </td>
          <td align="right" style=" padding-top:20px;width:50%;">
          <table cellpadding="0" cellspacing="0">
          <tr>
          <td align="right" style="border-left:solid 1px gray; width:230px;">
           <table id="tblLog" cellpadding="0" cellspacing="0" style=" width:200px; height:260px;" >
          <tr>
          <td align="center" style=" padding-top:80px;">
          <table cellpadding="0" cellspacing="0">
          <tr>
          <td align="center" style="padding:1px;">
           <asp:TextBox ID="txtUserID" runat="server"
     Width="150px" Font-Size="12px" TabIndex="1" ValidationGroup="a"></asp:TextBox>
          </td>
          </tr>
          <tr>
          <td align="center" style="padding-top:10px;">
           <asp:TextBox ID="txtPassword" runat="server" Width="150px" Font-Size="12px"
           TabIndex="2" TextMode="Password" ValidationGroup="a"></asp:TextBox>
          </td>
          </tr>
          <tr>
          <td align="center" style="padding-top:10px;">
           <asp:Button ID="btnlogin" runat="server" ValidationGroup="a"
            TabIndex="4" Text="Sign in" Width="100px"  Height="25px"
            Font-Size="13px" onclick="btnlogin_Click" />
          </td>
          </tr>
          <tr>
          <td align="center" style="padding-top:10px;">
           <asp:LinkButton ID="lnkForgotpassword"  
        PostBackUrl="~/ForgotPassword.aspx" runat="server"
         ForeColor="#020750" Font-Bold="true"  Font-Size="11px">Forgot your password ?</asp:LinkButton>
          </td>
          </tr>
          <tr>
          <td align="center" style="padding:1px; height:35px;">
          
      
  <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
    Font-Size="11px"
      ControlToValidate="txtUserID" ErrorMessage="Mention your User ID" ForeColor="#E55952"
      ValidationGroup="a"></asp:RequiredFieldValidator><br />
       <asp:RequiredFieldValidator ID="RequiredFieldValidator3" 
       runat="server" Font-Size="11px"
        ControlToValidate="txtPassword" ErrorMessage="Mention your Password" ForeColor="#E55952"
       ValidationGroup="a"></asp:RequiredFieldValidator><br />
       
        <asp:Label ID="Label1" runat="server" ForeColor="#8E0303" Font-Size="11px"
         Text="Wrong UserID or Password" Visible="False"></asp:Label>
          </td>
          </tr>
          </table>
          </td>
          </tr>
          </table>
          </td>
          </tr>
          </table>
          </td>
          </tr>
     </table>
     </div>
           </center>
          
    
     </div>
      <div class="clear"></div>

    
 </div>


     </div>
     
     
    </div>
   
     <div id="footer">
   <div id="Dftrhr"><hr /></div>
<div id="ftrcontain">A Product of &nbsp; <a href="http://sagacityinfotech.co.in" target="_blank">
            Sagacity Infotech Pvt Ltd .</a></div>
           
</div>
    </div>    
    </center>
    <asp:Button ID="Button1" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender1" runat="server" TargetControlID="Button1" PopupControlID="pnlSearch"
 BackgroundCssClass="modalBackground">
</asp:ModalPopupExtender>
<asp:Panel ID="pnlSearch" runat="server" 
 style=" font-size:15px; font-weight:bold; font-family:Calibri; color:#5C5959;
     padding:5px 5px 5px 5px; background-color:White;
      border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; width:500px; display:none;">
 
    
      <table style=" width:100%;" cellpadding="1" cellspacing="0">
        
     <tr valign="top">
     <td>
     <div style=" float:left; padding-left:5px; padding-top:10px;">Search</div>
     <div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/layout/close2.jpg" OnClick="btnPopupClose_Click" /></div>
  
     </td>
    </tr>
    <tr>
    <td align="left"  style=" height:15px;"></td>     
    </tr>
 <tr valign="top">
     <td style=" padding-left:25px;" align="left">Barcode</td>
       
    </tr>
    <tr valign="top">
    <td style=" padding-left:5px;" align="left">
       <asp:TextBox ID="txtBrcd" runat="server" Width="98%" TabIndex="1" ></asp:TextBox>
         </td>
    </tr>
    <tr valign="top">
     <td style=" padding-left:25px;" align="left">Group Name</td>
       
    </tr>
    <tr valign="top">
    <td style=" padding-left:5px;" align="left">
       <asp:DropDownList ID="ddlAssetGroup" runat="server" DataTextField="agrp_name" DataValueField="agrp_id" 
                      AppendDataBoundItems="true" Height="20px" Width="98%" 
                       AutoPostBack="true" TabIndex="2"
        onselectedindexchanged="ddlAssetGroup_SelectedIndexChanged">
                  </asp:DropDownList>
         </td>
    </tr>
    <tr valign="top">
     <td style=" padding-left:25px;" align="left">Asset Name</td>
        </tr> 
        <tr> 
         <td style=" padding-left:5px;" align="left">
       <asp:DropDownList ID="ddlAsset" runat="server" DataTextField="asst_name"
  DataValueField="asst_id" TabIndex="3"
                      AppendDataBoundItems="true" Height="20px" Width="98%">
                  </asp:DropDownList>
         </td>
    </tr> 
   <tr valign="top">
     <td style=" padding-left:25px;" align="left">Indenter</td>
        </tr> 
        <tr> 
         <td style=" padding-left:5px;" align="left">
         <asp:DropDownList ID="ddlIndenter" runat="server" DataTextField="user_name" DataValueField="user_id" 
                      AppendDataBoundItems="true" Height="20px" Width="98%" TabIndex="4">
                  </asp:DropDownList>
          </td>
    </tr> 
    <tr valign="top">
     <td style=" padding-left:25px;" align="left">Place of Installation</td>
        </tr> 
        <tr> 
         <td style=" padding-left:5px;" align="left">
        <asp:DropDownList ID="ddlInstallPlace" runat="server" DataTextField="cbn_number" DataValueField="cbn_id"
                      AppendDataBoundItems="true" Height="20px" Width="98%" TabIndex="5">
                  </asp:DropDownList>
          </td>
    </tr> 
    <tr valign="top">
     <td style=" padding-left:25px;" align="left">Order No</td>
        </tr> 
        <tr> 
         <td style=" padding-left:5px;" align="left">
        <asp:TextBox ID="txtOrder" runat="server" TabIndex="6"
         Width="98%" ></asp:TextBox> </td>
    </tr> 
    <tr valign="top">
     <td style=" padding-left:25px;" align="left">Invoice No</td>
        </tr> 
        <tr> 
         <td style=" padding-left:5px;" align="left">
        <asp:TextBox ID="txtInvoice" runat="server" TabIndex="7"
         Width="98%" ></asp:TextBox> </td>
    </tr> 
    <tr>
    <td align="left"  style=" height:25px;">
   
    </td>     
    </tr>
    <tr valign="top">
     <td style=" padding-left:5px;" align="left">
      <asp:ImageButton ID="imgBullionSearch" runat="server" TabIndex="8"
     ImageUrl="~/layout/search2.png" onclick="imgBullionSearch_Click" />
     <div style=" float:right; text-align:right;">
     Create filter with this search >>
     </div>
     </td>
        </tr>
         <tr>
     <td style=" padding-left:5px;">
      <asp:Label ID="lblpopMsg" runat="server" Text="" ForeColor="Red"></asp:Label>
      </td>
      </tr>
      </table>
       
</asp:Panel>

    </form>
</body>
</html>
