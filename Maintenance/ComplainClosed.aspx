<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_ComplainClosed, App_Web_bdqgpstm" title="" culture="en-GB" %>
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
<span class="lnk2">Complaint Closed</span>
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
         <table style=" margin-top:30px; width:90%; font-size:12px;" cellpadding="1" cellspacing="0">
         <tr>
         <td colspan="2" align="left" style="padding-left:50px;">
             <asp:Label ID="lblView1Message" Font-Size="12px" ForeColor="Red" runat="server" Text=""></asp:Label>
             <asp:HiddenField ID="hdnRqId" runat="server" />
             </td>
         </tr>
     <tr valign="top">
     <td style=" width:15%;" align="left">Token No</td>
       
         <td style=" width:85%;" align="left">
       <asp:TextBox ID="txtToken" runat="server" Width="50%" Enabled="false" Font-Bold="true" ReadOnly="true"></asp:TextBox>
       <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtToken" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
         </td>
         
    </tr>
 <tr valign="top">
     <td style=" width:15%;" align="left">Barcode/Serial/Model</td>
       
         <td style=" width:85%;" align="left">
       <asp:TextBox ID="txtasstno" runat="server" Width="50%" Font-Bold="true" ReadOnly="true"></asp:TextBox>
       <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtasstno" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
         </td>
        
    </tr>  
    <tr valign="top">
     <td style=" width:15%;" align="left">Status</td>
       
         <td style=" width:85%;" align="left">
       <asp:TextBox ID="txtStatus" runat="server" Width="50%" Font-Bold="true" ReadOnly="true"></asp:TextBox>
      
         </td>
        
    </tr> 
     <tr valign="top">
     <td style=" width:15%;" align="left">Complaint Detail</td>
       
         <td style=" width:85%;" align="left">
        <asp:TextBox ID="txtRequest" runat="server"  ReadOnly="true"
        TextMode="MultiLine" Width="50%" Height="100px"></asp:TextBox>

        
         </td>
       
    </tr>
     <tr valign="top">
     <td style=" width:15%;" align="left">Closing Report</td>
       
         <td style=" width:85%;" align="left">
        <asp:TextBox ID="txtComment" runat="server" 
        TextMode="MultiLine" Width="50%" Height="100px"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtComment" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
        
         </td>
       
    </tr>
     <tr valign="top">
     <td style=" width:15%;" align="left">Image</td>
        
         <td style=" width:85%;" align="left">
         <asp:Image ID="imgpreview" runat="server" Width="300px" 
         Height="150px" style=" margin-top:5px;" />
         </td>
        
    </tr>
    <tr>
     <td style=" width:15%;" align="left">&nbsp;</td>
       
         <td style=" padding-top:30px; width:85%;" align="left">
             <asp:Button ID="btnClose" runat="server" Text="Close" Width="100px"  ValidationGroup="a"
                 onclick="btnClose_Click" />
              
                  <asp:UpdateProgress ID="UpdateProgress2" runat="server" AssociatedUpdatePanelID="UpdatePanel1" DynamicLayout="true">
    <ProgressTemplate >
        <div class="overlay"> 
        <img src="../images/wait.gif" alt="" width="100px" height="90px" />
    </div>
    </ProgressTemplate>
</asp:UpdateProgress> 
         </td>
       
    </tr>
   
    </table>
            </asp:View>
            </asp:MultiView>
          <SM:SMSMAIL ID="SmsMailApi" runat="server" /> 
            </ContentTemplate>
            </asp:UpdatePanel>
</asp:Content>

