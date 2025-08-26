<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_Setting, App_Web_ymv2ubgi" title="Untitled Page" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="RightPart" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
<ContentTemplate>
 <div style=" margin-top:50px;">
  
   <table cellpadding="0" cellspacing="0" style=" border :1px solid gray; width:700px;">
   <tr>
   <td style=" padding:20px;">
   <table width="100%" cellpadding="0" cellspacing="0">
   <tr><td colspan="2" style=" font-size:15px; font-weight:bold; border-bottom:1px solid gray;">Mail Setting</td></tr>
   <tr>
   <td style=" width:20%;"></td>
   <td style=" padding-top:10px; width:80%;" align="left"></td>
   </tr>
    <tr>
   <td align="left" style=" font-size:12px;">Mail id of CMS </td>
   <td align="left"><asp:TextBox ID="txtCommitteeMailId" runat="server" Width="300px" TextMode="MultiLine" Height="20"></asp:TextBox> 
   
    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                ControlToValidate="txtCommitteeMailId" ErrorMessage="*" ValidationGroup="y"></asp:RequiredFieldValidator>
                 <asp:RegularExpressionValidator ID="RegularExpressionValidator6" runat="server" 
                            ControlToValidate="txtCommitteeMailId" ErrorMessage="Use a valid Mail Id." Font-Size="11px"
                            
                ValidationExpression="^((\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*)\s*[,]{0,1}\s*)+$" 
                ValidationGroup="y"></asp:RegularExpressionValidator>
   </td>
   </tr>
    <tr>
   <td align="left" style=" font-size:12px;">CC </td>
   <td align="left"><asp:TextBox ID="txtCCMailId" runat="server" Width="300px" TextMode="MultiLine" Height="20"></asp:TextBox> 
   
    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ControlToValidate="txtCCMailId" ErrorMessage="*" ValidationGroup="y"></asp:RequiredFieldValidator>
                 <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                            ControlToValidate="txtCCMailId" ErrorMessage="Use a valid Mail Id." Font-Size="11px"
                            
                ValidationExpression="^((\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*)\s*[,]{0,1}\s*)+$" 
                ValidationGroup="y"></asp:RegularExpressionValidator>
   </td>
   </tr>
    <tr>
   <td align="left" style=" font-size:12px;">Mobile No for SMS </td>
   <td align="left"><asp:TextBox ID="txtMobileNo" runat="server" Width="300px" TextMode="MultiLine" Height="20"></asp:TextBox> 
   
    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ControlToValidate="txtMobileNo" ErrorMessage="*" ValidationGroup="y"></asp:RequiredFieldValidator>
                 <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"  Font-Size="11px"
                            ControlToValidate="txtMobileNo" ErrorMessage="Use a valid 10 digit Mobile No." 
                            
                ValidationExpression="(([ \n]*[0-9]){10}[ \n]*,)*([ \n]*[0-9]){10}"
                ValidationGroup="y"></asp:RegularExpressionValidator>
   </td>
   </tr>
    <tr>
   <td></td>
   <td align="left" >  <b style=" color:Red;vertical-align:middle; font-size:12px;">*</b>&nbsp;Use [,] for multiple mobile no.</td>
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
     <asp:Button ID="btnsave" runat="server" Text="Save"  Width="100px" Font-Size="12px" ValidationGroup="y"
        onclick="btnsave_Click" />
   </td></tr>
   </table>
 

   </div>
   </ContentTemplate>
<Triggers>
<asp:AsyncPostBackTrigger ControlID="btnsave" />
</Triggers>
</asp:UpdatePanel>
</asp:Content>

