<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_Reopen, App_Web_bdqgpstm" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" 
namespace="AjaxControlToolkit" tagprefix="asp" %>
<%@ Register TagPrefix="SM" Namespace="SM" 
 Assembly="App_Web_sm_smsmailapi.ascx.cdcab7d2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
      .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;}
.td1{ width:20%; padding-left:10px; padding-top:2px;}
.td2{ width:1%;}
.td3{ width:64%;}
.pnl{ margin-top:10px; margin-left:5px; padding:10px;}
.pnl2{ padding:5px;}
.modalBackground
{
background-color: Gray;
filter: alpha(opacity=80);
opacity: 0.8;
z-index: 100;
}
    .overlay 
{
 position: absolute;
 background-color: white;
 top: 0px;
 left: 0px;
 width: 100%;
 height: 100%;
 opacity: 0.8;
 -moz-opacity: 0.8;
 filter: alpha(opacity=80);
 -ms-filter: "progid:DXImageTransform.Microsoft.Alpha(Opacity=80)";
 z-index: 10000;
}
 .overlay img{ margin-top:300px; margin-left:400px;}
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MAINTENANCE</a></span>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Complaint Reopen</span>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel2" runat="server">
    <ContentTemplate>
     <ul class="action">

              <li class="liRightBrd">
                <asp:ImageButton ID="lnkUndo" runat="server" ToolTip="Back"
            ImageUrl="~/images/back.png" CssClass="fnt" onclick="lnkUndo_Click" /></li>
   
</ul>
    </ContentTemplate>
     <Triggers>
      
         <asp:PostBackTrigger ControlID="lnkUndo" />
        
     </Triggers>
    </asp:UpdatePanel>
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="RightPart" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>
        <asp:MultiView ID="MultiView1" runat="server">
            <asp:View ID="View1" runat="server">
        <table style="  margin-top:30px; width:90%; font-size:12px;" cellpadding="1" cellspacing="0">
         <tr>
         <td colspan="2" align="left" style="padding-left:50px;">
             <asp:Label ID="lblView2Message" Font-Size="12px" ForeColor="Red" runat="server" Text=""></asp:Label>
              <asp:HiddenField ID="hdnRqId" runat="server" />
             </td>
         </tr>
     <tr valign="top">
     <td style=" width:15%;" align="left">Token No</td>
       
         <td style=" width:85%;" align="left">
       <asp:TextBox ID="txtReopenToken" runat="server" Width="50%" Enabled="false" Font-Bold="true" ReadOnly="true"></asp:TextBox>
       <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtReopenToken" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
         </td>
         
    </tr>
 <tr valign="top">
     <td style=" width:15%;" align="left">Barcode/Serial/Model</td>
       
         <td style=" width:85%;" align="left">
       <asp:TextBox ID="txtReopenAsstno" runat="server" Width="50%" Font-Bold="true" ReadOnly="true"></asp:TextBox>
       <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtReopenAsstno" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
         </td>
        
    </tr>  
     <tr valign="top">
     <td style=" width:15%;" align="left">Mail To</td>
        
         <td style=" width:85%;" align="left">
        <asp:TextBox ID="txtReopenMailId" runat="server" Width="50%" ReadOnly="true"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtReopenMailId" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
<asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtReopenMailId" ErrorMessage="*" 
                                     ValidationExpression="^((\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*)\s*[,]{0,1}\s*)+$" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>
         </td>
        
    </tr>
    <tr valign="top">
     <td style=" width:15%;" align="left">&nbsp;</td>
       
         <td style=" width:85%;" align="left">
         <b style=" color:Red;vertical-align:middle;">*</b>&nbsp;Multiple email id should be separeted by [ , ].
         </td>
         
    </tr>
    <tr valign="top">
     <td style=" width:15%;" align="left">CC </td>
      
         <td style=" width:85%;" align="left">
        <asp:TextBox ID="txtReopenCC" runat="server" Width="50%" Enabled="false"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtReopenCC" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
         </td>
        
    </tr>
     <tr valign="top">
     <td style=" width:15%;" align="left">Mobile no</td>
       
         <td style=" width:85%;" align="left">
        <asp:TextBox ID="txtReopenMobile" runat="server" Width="210px" ReadOnly="true"
        ></asp:TextBox>
 <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server"  Font-Size="11px"
  ControlToValidate="txtReopenMobile" ErrorMessage="*" 
  ValidationExpression="(([ \n]*[0-9]){10}[ \n]*,)*([ \n]*[0-9]){10}" 
   ValidationGroup="a"></asp:RegularExpressionValidator> 
         </td>
        
    </tr>
    <tr valign="top">
     <td style=" width:15%;" align="left">Complaint</td>
       
         <td style=" width:85%;" align="left">
        <asp:TextBox ID="txtReopenRequest" runat="server"  ReadOnly="true"
        TextMode="MultiLine" Width="50%" Height="100px"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtReopenRequest" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
         </td>
       
    </tr>
    <tr>
     <td style=" width:15%;" align="left">&nbsp;</td>
       
         <td style=" width:85%;" align="left">
          <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtReopenRequest" ErrorMessage="Maximum 500 characters allowed." 
                                     ValidationExpression="^[\s\S]{1,500}$" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>

         </td>
       
    </tr>
    <tr>
     <td style=" width:15%;" align="left">&nbsp;</td>
       
         <td style=" width:85%;" align="left">
             <asp:Button ID="btnReOpen" runat="server" Text="Reopen" Width="100px"  ValidationGroup="a"
                 onclick="btnReOpen_Click" />
               
                  <asp:UpdateProgress ID="UpdateProgress2" runat="server" AssociatedUpdatePanelID="UpdatePanel1" DynamicLayout="true">
    <ProgressTemplate >
        <div class="overlay"> 
        <img src="../images/wait.gif" alt="" width="100px" height="90px" />
    </div>
    </ProgressTemplate>
</asp:UpdateProgress> 
         </td>
       
    </tr>
     <tr>
     <td style=" width:15%;" align="left">&nbsp;</td>
       
         <td style=" width:85%;" align="left">
         
           <asp:Label ID="Label2" runat="server" Text=""></asp:Label>
         </td>
      
    </tr>
    </table>
            </asp:View>
            </asp:MultiView>
          <SM:SMSMAIL ID="SmsMailApi" runat="server" /> 
             <asp:Button ID="Button1" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender1" BackgroundCssClass="modalBackground" runat="server" TargetControlID="Button1" PopupControlID="pnlMessage"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlMessage" runat="server" 
 style="padding:10px 5px 5px 5px; background-color:#90A9F1;border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:10px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton5" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose_Click" /></div>
   
    <asp:Panel ID="Panel3" runat="server">
     <table style=" width:90%;" cellpadding="0" cellspacing="0">
  
    <tr valign="top">
     <td style=" font-family:Microsoft Sans Serif; padding:10px;" align="left">
       
            <table>
       <tr>
       <td><img src="../icon/ams-info.png" alt="" /> </td>
       <td style=" text-align:center; vertical-align:middle;">
        <asp:Label ID="lblPopupMessage" runat="server"  ForeColor="#990B04"
             Text="" Font-Size="12px" Font-Bold="true"></asp:Label>
       </td>
       </tr>
       </table>
         </td>
        
    </tr>
    </table>
    </asp:Panel>

</asp:Panel>
            </ContentTemplate>
            </asp:UpdatePanel>
</asp:Content>

