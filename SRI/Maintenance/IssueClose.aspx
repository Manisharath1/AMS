<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_IssueClose, App_Web_ymv2ubgi" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" 
namespace="AjaxControlToolkit" tagprefix="asp" %>
 <%@ Register TagPrefix="SRI" Namespace="SRI" 
 Assembly="App_Web_smgrid.ascx.cdcab7d2" %>
 <%@ Register TagPrefix="SM" Namespace="SM" 
 Assembly="App_Web_sm_smsmailapi.ascx.cdcab7d2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
 <style type="text/css">
      .hidenColumn{ display:none;}  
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
 .overlay img{ margin-top:300px; margin-left:350px;}
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MAINTENANCE</a></span>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Complaint Closed</span>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="RightPart" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>
        <asp:MultiView ID="MultiView1" runat="server">
            <asp:View ID="View1" runat="server">       
            <table style="font-family:Microsoft Sans Serif; width:100%;" cellpadding="0" cellspacing="0">
 <tr>
 <td style=" width:100%;" align="left">
 <div style="width:100%; padding-left:50px; padding-top:2px; padding-bottom:2px;">
     <asp:Label ID="lblViewMessage1" runat="server" Font-Size="12px" ForeColor="Red" Text=""></asp:Label>
 </div>
  <SRI:smgrid  id="grid1" runat="server"></SRI:smgrid>

 <asp:GridView ID="GrvList" runat="server" AllowPaging="True" 
         AutoGenerateColumns="False" CellPadding="4" Font-Size="12px"
         ForeColor="#333333"  DataKeyNames="rq_id"
         GridLines="None" Width="100%" PageSize="10"                           
         PagerStyle-BorderStyle="NotSet" onrowcommand="GrvList_RowCommand"  
         onrowdeleting="GrvList_RowDeleting">
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                      <asp:BoundField DataField="rq_id" HeaderText="id" 
                                       HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"  
                                        SortExpression="rq_id" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField> 
                                     <asp:BoundField DataField="rq_no" HeaderText="Token No" 
                                        SortExpression="rq_no" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField> 
                                     <asp:BoundField DataField="rq_text" HeaderText="Complaint" 
                                        SortExpression="rq_text" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>       
                                     <asp:BoundField DataField="rq_status" HeaderText="Complaint Status" 
                                        SortExpression="rq_status" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>         
                                     
                                  
                                      <asp:TemplateField>
                                    <ItemTemplate>     
                                     
                                            <asp:LinkButton ID="lnkClose"  Font-Underline="false"
                                     runat="server" CommandName="delete"  Text='Closed'
                                     OnClientClick="if(confirm('Are you sure you want to close this complaint. !')){return true;}else{return false;}"
                                       />                
                                    </ItemTemplate>
                                    <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:TemplateField>  
                                      <asp:ButtonField ButtonType="Link" CommandName="open" 
                                        HeaderStyle-HorizontalAlign="Center" Text="Reopen">
                                       <HeaderStyle HorizontalAlign="Center" />
                                       <ControlStyle Font-Underline="false" ForeColor="#3333CC" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:ButtonField>
                                 
                                     </Columns>
                                <FooterStyle BackColor="#8A8686" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#CCCCCC" Font-Bold="True" ForeColor="White"
                                HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#8A8686" Font-Bold="True" ForeColor="White" Font-Size="11px" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                                 <EmptyDataTemplate>
                            
                             </EmptyDataTemplate>
                            </asp:GridView>
 </td>
 </tr>
 </table>          
            </asp:View>
            <asp:View ID="View2" runat="server">
         <table style=" margin-top:30px; width:90%; font-size:12px;" cellpadding="1" cellspacing="0">
         <tr>
         <td colspan="2" align="left" style="padding-left:50px;">
             <asp:Label ID="lblView2Message" Font-Size="12px" ForeColor="Red" runat="server" Text=""></asp:Label></td>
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
 <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtReopenMobile" ErrorMessage="*" 
                                     ValidationExpression="(([ \n]*[0-9]){10}[ \n]*,)*([ \n]*[0-9]){10}" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>         
         </td>
        
    </tr>
    <tr valign="top">
     <td style=" width:15%;" align="left">Complaint Detail</td>
       
         <td style=" width:85%;" align="left">
        <asp:TextBox ID="txtReopenRequest" runat="server" 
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
             &nbsp;&nbsp;&nbsp;
                 <asp:Button ID="btnback" runat="server" Text="Back" Width="100px" 
                 onclick="btnback_Click" />   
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
            <asp:View ID="View3" runat="server">
             <table style=" margin-top:30px; width:90%; font-size:12px;" cellpadding="1" cellspacing="0">
         <tr>
         <td colspan="2" align="left" style="padding-left:50px;">
             <asp:Label ID="lblView3Message" Font-Size="12px" ForeColor="Red" runat="server" Text=""></asp:Label></td>
         </tr>
     <tr valign="top">
     <td style=" width:15%;" align="left">Token No</td>
       
         <td style=" width:85%;" align="left">
       <asp:TextBox ID="txtTokenForClosed" runat="server" Width="50%" Font-Bold="true" ReadOnly="true"></asp:TextBox>
       <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtTokenForClosed" 
                  ErrorMessage="*" ValidationGroup="b"></asp:RequiredFieldValidator>
         </td>
         
    </tr>
    <tr valign="top">
     <td style=" width:15%;" align="left">Barcode/Serial/Model</td>
       
         <td style=" width:85%;" align="left">
       <asp:TextBox ID="txtClosedAsset" runat="server" Width="50%" Font-Bold="true" ReadOnly="true"></asp:TextBox>
       <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtClosedAsset" 
                  ErrorMessage="*" ValidationGroup="b"></asp:RequiredFieldValidator>
         </td>
        
    </tr> 
      <tr valign="top">
     <td style=" width:15%;" align="left">Mail To</td>
        
         <td style=" width:85%;" align="left">
        <asp:TextBox ID="txtCloseUserMailId" runat="server" Width="50%" ReadOnly="true"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="txtCloseUserMailId" 
                  ErrorMessage="*" ValidationGroup="b"></asp:RequiredFieldValidator>
<asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtCloseUserMailId" ErrorMessage="*" 
                                     ValidationExpression="^((\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*)\s*[,]{0,1}\s*)+$" 
                                     ValidationGroup="b"></asp:RegularExpressionValidator>
         </td>
        
    </tr>
   
    <tr valign="top">
     <td style=" width:15%;" align="left">CC </td>
      
         <td style=" width:85%;" align="left">
        <asp:TextBox ID="txtClosecc" runat="server" Width="50%" Enabled="false"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txtClosecc" 
                  ErrorMessage="*" ValidationGroup="b"></asp:RequiredFieldValidator>
         </td>
        
    </tr>
     <tr valign="top">
     <td style=" width:15%;" align="left">Mobile No</td>
       
         <td style=" width:85%;" align="left">
        <asp:TextBox ID="txtCloseUserMobile" runat="server" Width="210px" ReadOnly="true"
         ></asp:TextBox>
  <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server"  Font-Size="11px"
  ControlToValidate="txtCloseUserMobile" ErrorMessage="*" 
  ValidationExpression="(([ \n]*[0-9]){10}[ \n]*,)*([ \n]*[0-9]){10}" 
   ValidationGroup="a"></asp:RegularExpressionValidator>         
         </td>
        
    </tr>
    <tr valign="top">
     <td style=" width:15%;" align="left">Remark</td>
       
         <td style=" width:85%;" align="left">
        <asp:TextBox ID="txtClosedReason" runat="server" 
        TextMode="MultiLine" Width="50%" Height="100px"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" ControlToValidate="txtClosedReason" 
                  ErrorMessage="*" ValidationGroup="b"></asp:RequiredFieldValidator>
         </td>
       
    </tr>
     <tr>
     <td style=" width:15%;" align="left">&nbsp;</td>
       
         <td style=" width:85%;" align="left">
             <asp:Button ID="btnClosed" runat="server" Text="Closed" Width="100px"  ValidationGroup="b"
                 onclick="btnClosed_Click" />
             &nbsp;&nbsp;&nbsp;
                 <asp:Button ID="btnBack2" runat="server" Text="Back" Width="100px" 
                 onclick="btnBack2_Click" />   
             <asp:HiddenField ID="hdnClosedId" runat="server" />
              <asp:HiddenField ID="hdnToUser" runat="server" />
                  <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1" DynamicLayout="true">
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
    <Triggers>
    <asp:PostBackTrigger ControlID="GrvList" />
    </Triggers>
    </asp:UpdatePanel>
</asp:Content>

