<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_ComplainStatus, App_Web_bdqgpstm" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" 
namespace="AjaxControlToolkit" tagprefix="asp" %>
<%@ Register TagPrefix="SM" Namespace="SM" 
 Assembly="App_Web_sm_smsmailapi.ascx.cdcab7d2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">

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
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Complaint Status</span>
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
             
        <div style=" float:left; width:90%; margin-left:50px; margin-top:20px;">
        <table cellpadding="0" cellspacing="0" width="100%">
        <tr>
        <td align="left" style=" width:50%;">
          <table style=" width:100%; font-size:12px;" cellpadding="1" cellspacing="0">
         <tr>
         <td colspan="2" align="left" style="padding-left:50px;">
             <asp:Label ID="lblView1Message" Font-Size="12px" ForeColor="Red" runat="server" Text=""></asp:Label>
             <asp:HiddenField ID="hdnUserId" runat="server" />
             </td>
         </tr>
     <tr valign="top">
     <td style=" width:15%;" align="left">Token No</td>
       
         <td style=" width:85%;" align="left">
       <asp:TextBox ID="txtToken" runat="server" Width="60%" Font-Bold="true" ></asp:TextBox>
             &nbsp;&nbsp;
      <asp:Button ID="btnCheck" runat="server" Text="Go" Width="40px"
                 onclick="btnCheck_Click" />
         </td>
         
    </tr>
 <tr valign="top">
     <td style=" width:15%;" align="left">Barcode/Serial/Model</td>
       
         <td style=" width:85%;" align="left">
       <asp:TextBox ID="txtasstno" runat="server" Width="80%" Font-Bold="true" ReadOnly="true" Height="20px" TextMode="MultiLine"></asp:TextBox>
       <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtasstno" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
         </td>
        
    </tr>  
     <tr valign="top">
     <td style=" width:15%;" align="left">Complaint Note</td>
       
         <td style=" width:85%;" align="left">
        <asp:TextBox ID="txtRequest" runat="server" ReadOnly="true"
        TextMode="MultiLine" Width="80%" Height="100px"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtRequest" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
        
         </td>
       
    </tr>
     <tr valign="top">
     <td style=" width:15%;" align="left">Image</td>
        
         <td style=" width:85%;" align="left">
         <asp:Image ID="imgpreview" runat="server" Width="80%" 
         Height="150px" style=" margin-top:5px;" />
         </td>
        
    </tr>
     <tr valign="top">
     <td style=" width:15%;" align="left">User</td>
        
         <td style=" width:85%;" align="left">
             <asp:Label ID="lbluser" runat="server" Font-Bold="true" Font-Size="15px" Text=""></asp:Label>
         </td>
        
    </tr>
     <tr valign="top">
     <td style=" width:15%;" align="left">Status</td>
        
         <td style=" width:85%;" align="left">
             <asp:Label ID="lblStatus" runat="server" Font-Bold="true" Font-Size="15px" Text=""></asp:Label>
         </td>
        
    </tr>
    <tr>
     <td style=" width:15%;" align="left">&nbsp;</td>
       
         <td style=" padding-top:30px; width:85%;" align="left">
             <asp:Button ID="btnRecomplain" runat="server" Text="Recomplain" Width="130px"  ValidationGroup="a"
                 onclick="btnRecomplain_Click" />
              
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
        </td>
        <td align="left" style=" cursor:default; width:50%; vertical-align:top;">
        <div style=" font-size:12px; float:left; vertical-align:top; margin:0; padding-left:5px; padding-top:5px;">
            Process Map :
<img src="../icon/sr.png" width="10px" height="10px" />&nbsp;&nbsp;<span>No Action</span>&nbsp;<img src="../icon/sg.png" width="10px" height="10px" />&nbsp;&nbsp;<span>Completed</span>&nbsp;<img src="../icon/sy.png" width="10px" height="10px" />&nbsp;&nbsp;<span>On 
            Process</span>
</div>
        <div style=" float:left; width:100%; margin-left:5px; margin-top:20px;" runat="server" id="divProcess">
       <table cellpadding="0" cellspacing="0" width="100%" style="text-align:left;">
        <tr>
        <td align="left" valign="top" style=" text-align:center; width:50px; padding:0;">
         <span style=" font-size:10px;">Register Complaint</span>
            <asp:ImageButton ID="lnkP1" Width="50px" Height="50px"
             runat="server" ImageUrl="~/icon/Rcircle.png" style="cursor:pointer;margin:0;"
             onclick="lnkP1_Click" />
           
        </td>
         <td align="left" valign="top" style=" width:35px; padding-top:40px;">
        <img src="../icon/line3.png" style=" margin:0;" width="30px" />
        </td>
         <td align="left" valign="top" style="text-align:center; width:50px; padding:0;">
         <span style=" font-size:10px;">JIE Verification</span>
         <asp:ImageButton ID="lnkP2" runat="server" ImageUrl="~/icon/Rcircle.png" Width="50px" Height="50px"
                 style=" cursor:pointer;margin:0;"
                 onclick="lnkP2_Click" />
        </td>
         <td align="left" valign="top" style=" width:35px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" width="30px" />
        </td>
         <td align="left" valign="top" style="text-align:center; cursor:pointer; width:50px; padding:0;">
         <span style=" font-size:10px;">EMC Verification</span>
         <asp:ImageButton ID="lnkP3" runat="server" 
         ImageUrl="~/icon/Rcircle.png"  Width="50px" Height="50px" style="cursor:pointer; margin:0;"
         onclick="lnkP3_Click" />
        </td>
         <td align="left" valign="top" style=" width:35px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" width="30px" />
        </td>
         <td align="left" valign="top" style=" width:50px; padding-top:10px;">
         <span style=" font-size:10px;">Call to SP</span>
            <asp:ImageButton ID="lnkP4" runat="server"
             ImageUrl="~/icon/Rcircle.png" style="cursor:pointer; margin:0;" Width="50px" Height="50px"
             onclick="lnkP4_Click" />
        </td>
         <td align="left" valign="top" style=" width:35px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" width="30px" />
        </td>
          <td align="left" valign="top" style=" width:50px; padding-top:10px;">
          <span style=" font-size:10px;">SP Visited</span>
            <asp:ImageButton ID="lnkP5" runat="server"
             ImageUrl="~/icon/Rcircle.png" style="cursor:pointer;margin:0;" Width="50px" Height="50px" 
             onclick="lnkP5_Click"/>
        </td>
       
        </tr>
        <tr>
        <td align="left" >
            &nbsp;
        </td>
         <td align="left">
             &nbsp;
        </td>
         <td align="left" >
             &nbsp;
        </td>
         <td align="left">
             &nbsp;
        </td>
         <td align="left">
             &nbsp;
        </td>
         <td align="left" >
             &nbsp;
        </td>
          <td align="left">
              &nbsp;
        </td>
         <td align="left" >
             &nbsp;
        </td>
         <td align="left" valign="top" style="padding-left:20px;">
            <img src="../icon/line4.png" style=" height:20px; margin:0;" /> 
        </td>
         <td align="left" valign="top">
              &nbsp;
        </td>
        </tr>
         <tr>
        <td align="left" valign="top" style=" text-align:center; width:50px; padding:0;">
         <span style=" font-size:10px;">Call for Installation</span>
         <asp:ImageButton ID="lnkP10" runat="server" ImageUrl="~/icon/Rcircle.png" style="cursor:pointer; margin:0;" Width="50px" Height="50px" 
         onclick="lnkP10_Click"/>
        </td>
         <td align="left" valign="top" style=" width:35px; padding-top:40px;">
        <img src="../icon/line3.png" style=" margin:0;" width="30px" />
        </td>
         <td align="left" valign="top" style="text-align:center; width:50px; padding:0;">
          <span style=" font-size:10px;">Order Received</span>
         <asp:ImageButton ID="lnkP9" runat="server" ImageUrl="~/icon/Rcircle.png" style="cursor:pointer; margin:0;" Width="50px" Height="50px"
          onclick="lnkP9_Click" />
        </td>
         <td align="left" valign="top" style=" width:35px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" width="30px" />
        </td>
         <td align="left" valign="top" style="text-align:center; width:50px; padding:0;">
        <span style=" font-size:10px; text-align:center;">Order Placed</span>
            <asp:ImageButton ID="lnkP8" runat="server" ImageUrl="~/icon/Rcircle.png" style="cursor:pointer; margin:0;" Width="50px" Height="50px" 
            onclick="lnkP8_Click" />
        </td>
         <td align="left" valign="top" style=" width:35px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" width="30px" />
        </td>
         <td align="left" valign="top" style="text-align:center; width:50px; padding:0;">
         <span style=" font-size:10px;">Indent Submitted</span>
            <asp:ImageButton ID="lnkP7" runat="server" ImageUrl="~/icon/Rcircle.png" style="cursor:pointer; margin:0;" Width="50px" Height="50px" 
            onclick="lnkP7_Click"/>
        </td>
         <td align="left" valign="top" style=" width:35px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" width="30px" />
        </td>
          <td align="left" valign="top" style="text-align:center; width:50px; padding:0;">
          <span style=" font-size:10px;">Report Verification</span>
            <asp:ImageButton ID="lnkP6" runat="server" 
            ImageUrl="~/icon/Rcircle.png" style="cursor:pointer; margin:0;" Width="50px" Height="50px" 
            onclick="lnkP6_Click"/>
        </td>
       
        </tr>
       
        
        
         <tr>
          <td align="left" valign="top" style=" padding-left:20px;">
            <img src="../icon/line4.png" style=" height:20px; margin:0;" /> 
        </td>
        <td align="left" >
            &nbsp;
        </td>
         <td align="left">
             &nbsp;
        </td>
         <td align="left" >
             &nbsp;
        </td>
         <td align="left">
             &nbsp;
        </td>
         <td align="left">
             &nbsp;
        </td>
         <td align="left" >
             &nbsp;
        </td>
          <td align="left">
              &nbsp;
        </td>
         <td align="left" >
             &nbsp;
        </td>
        
         <td align="left" valign="top">
              &nbsp;
        </td>
        </tr>
          <tr>
           <td align="left" valign="top" style="text-align:center;">
            <span style=" font-size:10px;">Installation report</span>
            <asp:ImageButton ID="lnkP11" runat="server" 
            ImageUrl="~/icon/Rcircle.png" style="cursor:pointer; margin:0;" Width="50px" Height="50px" 
            onclick="lnkP11_Click"/> 
        </td>
        <td align="left" valign="top" style=" width:35px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" width="30px" />
        </td>
         <td align="left" style="text-align:center;">
         <span style=" font-size:10px;">Payment for Spare</span>
            <asp:ImageButton ID="lnkP12" runat="server" 
            ImageUrl="~/icon/Rcircle.png" style="cursor:pointer; margin:0;" Width="50px" Height="50px" 
            onclick="lnkP12_Click"/>
        </td>
         <td align="left" valign="top" style=" width:35px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" width="30px" />
        </td>
         <td align="left" style="padding-top:0px;text-align:center;">
          <span style=" font-size:10px;">Complaint Closed</span>
            <asp:ImageButton ID="lnkP13" runat="server"
             ImageUrl="~/icon/Rcircle.png" 
             style="cursor:pointer; margin:0;"  Width="50px" Height="50px" 
             onclick="lnkP13_Click"/>
        </td>
         <td align="left">
             &nbsp;
        </td>
         <td align="left" >
             &nbsp;
        </td>
          <td align="left">
              &nbsp;
        </td>
         <td align="left" >
             &nbsp;
        </td>
        
         <td align="left" valign="top">
              &nbsp;
        </td>
        </tr>
       
        </table>
        </div>
        </td>
        </tr>
        </table>
       
    
    </div>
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
       <td><img src="../icon/ams-warning.png" alt="" /> </td>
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




<asp:Button ID="btnp2" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupP2" BackgroundCssClass="modalBackground" 
runat="server" TargetControlID="btnp2" PopupControlID="pnlp2"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlp2" runat="server" 
 style="padding:7px 5px 5px 5px; background-color:White;border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:12px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="closep2" runat="server" ImageUrl="~/images/close.png" OnClick="closep2_Click" /></div>
    
    <asp:Panel ID="Panel6" runat="server" BackColor="White">
             <table style=" width:98%;" cellpadding="0" cellspacing="0">
              <tr valign="top">
         <td align="left">
             Token No :
         </td>
         <td>&nbsp;</td>
    </tr>
     <tr valign="top">
    
         <td align="left">
       
<asp:Label ID="lblP2Token" runat="server" Text="" Font-Size="11px" Font-Bold="true"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
     
         <td align="left" style=" padding-bottom:3px;">
             Action :
         </td>
        
    </tr>
     <tr valign="top">
     
         <td align="left" style="width:100%; height:250px; padding-bottom:3px;">
         <div style=" width:100%; height:100%; overflow:auto;">
           <asp:DataList ID="DLactionList" runat="server" BackColor="White"  Width="100%"
       
        GridLines="Vertical" RepeatDirection="Vertical" 
        >
                    <ItemTemplate>
                    <table>
                      <tr>
                    <td> Date :</td>
                    <td>
                        <asp:Label ID="Label1" runat="server" Text='<%#Eval("date") %>'></asp:Label>
                         <asp:Label ID="Label5" runat="server" Text='<%#Eval("e_time","{0:hh:mm tt}") %>'></asp:Label></td>
                    </tr>
                    <tr>
                    <td> By :</td>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text='<%#Eval("user_name") %>'></asp:Label></td>
                    </tr>
                    <tr>
                    <td>Action :</td>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text='<%#Eval("ac_text") %>'></asp:Label></td>
                    </tr>
                    </table>   
                    </ItemTemplate>
                    <FooterStyle BackColor="#B5C7DE" ForeColor="#4A3C8C" />
                    <SelectedItemStyle BackColor="#CDB98A" Font-Bold="True" ForeColor="#F7F7F7" />
                    <AlternatingItemStyle BackColor="#ffffff" />
                    <ItemStyle BackColor="#DFD496" ForeColor="#4A3C8C" />
                    <HeaderStyle BackColor="#4A3C8C" Font-Bold="True" ForeColor="#F7F7F7" />
                </asp:DataList>
         </div>
      
         </td>
        
    </tr>
  </table>
            
            
        
    </asp:Panel>

</asp:Panel>


<asp:Button ID="btnp4" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupP4" BackgroundCssClass="modalBackground" 
runat="server" TargetControlID="btnp4" PopupControlID="pnlp4"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlp4" runat="server" 
 style="padding:7px 5px 5px 5px; background-color:White;border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:12px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton7" runat="server" ImageUrl="~/images/close.png" OnClick="closep4_Click" /></div>
    
    <asp:Panel ID="Panel9" runat="server" BackColor="White">
             <table style=" width:98%;" cellpadding="0" cellspacing="0">
              <tr valign="top">
         <td align="left">
             Token No :
         </td>
         <td>&nbsp;</td>
    </tr>
     <tr valign="top">
    
         <td align="left">
       
<asp:Label ID="lblP4Token" runat="server" Text="" Font-Size="11px" Font-Bold="true"></asp:Label>

         </td>
        
    </tr>
    
     <tr valign="top">
     
         <td align="left" style="width:100%; height:200px; padding-bottom:3px;">
         <div style=" width:100%; height:100%; overflow:auto;">
           <asp:DataList ID="DLserviceCall" runat="server" BackColor="White"  Width="100%"
       
        GridLines="Vertical" RepeatDirection="Vertical" 
        >
                    <ItemTemplate>
                    <table>
                      <tr>
                    <td> Date :</td>
                    <td>
                        <asp:Label ID="Label1" runat="server" Text='<%#Eval("date") %>'></asp:Label>
                        <asp:Label ID="Label5" runat="server" Text='<%#Eval("e_time","{0:hh:mm tt}") %>'></asp:Label>
                        </td>
                    </tr>
                    <tr>
                    <td> Service Provider :</td>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text='<%#Eval("sp_name") %>'></asp:Label></td>
                    </tr>
                     <tr>
                    <td>Mail Id :</td>
                    <td>
                        <asp:Label ID="Label6" runat="server" Text='<%#Eval("sc_mail_to") %>'></asp:Label></td>
                    </tr>
                     <tr>
                    <td>Contact No :</td>
                    <td>
                        <asp:Label ID="Label7" runat="server" Text='<%#Eval("sms_no") %>'></asp:Label></td>
                    </tr>
                    <tr>
                    <td>Complaint Detail :</td>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text='<%#Eval("sc_desc") %>'></asp:Label></td>
                    </tr>
                    </table>   
                    </ItemTemplate>
                    <FooterStyle BackColor="#B5C7DE" ForeColor="#4A3C8C" />
                    <SelectedItemStyle BackColor="#CDB98A" Font-Bold="True" ForeColor="#F7F7F7" />
                    <AlternatingItemStyle BackColor="#ffffff" />
                    <ItemStyle BackColor="#DFD496" ForeColor="#4A3C8C" />
                    <HeaderStyle BackColor="#4A3C8C" Font-Bold="True" ForeColor="#F7F7F7" />
                </asp:DataList>
         </div>
      
         </td>
        
    </tr>
  </table>
            
            
        
    </asp:Panel>

</asp:Panel>

<asp:Button ID="btnp5" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupP5" BackgroundCssClass="modalBackground" 
runat="server" TargetControlID="btnp5" PopupControlID="pnlp5"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlp5" runat="server" 
 style="padding:7px 5px 5px 5px; background-color:White;border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:12px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton8" runat="server" ImageUrl="~/images/close.png" OnClick="closep5_Click" /></div>
    
    <asp:Panel ID="Panel10" runat="server" BackColor="White">
             <table style=" width:98%;" cellpadding="0" cellspacing="0">
              <tr valign="top">
         <td align="left">
             Token No :
         </td>
         <td>&nbsp;</td>
    </tr>
     <tr valign="top">
    
         <td align="left">
       
<asp:Label ID="lblP5Token" runat="server" Text="" Font-Size="11px" Font-Bold="true"></asp:Label>

         </td>
        
    </tr>
    
     <tr valign="top">
     
         <td align="left" style="width:100%; height:200px; padding-bottom:3px;">
         <div style=" width:100%; height:100%; overflow:auto;">
           <asp:DataList ID="DLvendorVisit" runat="server" BackColor="White"  Width="100%"
       
        GridLines="Vertical" RepeatDirection="Vertical" 
        >
                    <ItemTemplate>
                    <table>
                      <tr>
                    <td> Date :</td>
                    <td>
                        <asp:Label ID="Label1" runat="server" Text='<%#Eval("date") %>'></asp:Label>
                        <asp:Label ID="Label5" runat="server" Text='<%#Eval("e_time","{0:hh:mm tt}") %>'></asp:Label>
                        </td>
                    </tr>
                    <tr>
                    <td> Service Provider :</td>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text='<%#Eval("sp_name") %>'></asp:Label></td>
                    </tr>
                     <tr>
                    <td> Contract Type:</td>
                    <td>
                        <asp:Label ID="Label6" runat="server" Text='<%#Eval("vv_typ") %>'></asp:Label></td>
                    </tr>
                     
                    <tr>
                    <td>Complaint Detail :</td>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text='<%#Eval("vv_desc") %>'></asp:Label></td>
                    </tr>
                    </table>   
                    </ItemTemplate>
                    <FooterStyle BackColor="#B5C7DE" ForeColor="#4A3C8C" />
                    <SelectedItemStyle BackColor="#CDB98A" Font-Bold="True" ForeColor="#F7F7F7" />
                    <AlternatingItemStyle BackColor="#ffffff" />
                    <ItemStyle BackColor="#DFD496" ForeColor="#4A3C8C" />
                    <HeaderStyle BackColor="#4A3C8C" Font-Bold="True" ForeColor="#F7F7F7" />
                </asp:DataList>
         </div>
      
         </td>
        
    </tr>
  </table>
            
            
        
    </asp:Panel>

</asp:Panel>



<asp:Button ID="btnp7" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupP7" BackgroundCssClass="modalBackground" 
runat="server" TargetControlID="btnp7" PopupControlID="pnlp7"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlp7" runat="server" 
 style="padding:7px 5px 5px 5px; background-color:White;border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:12px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton10" runat="server" ImageUrl="~/images/close.png" OnClick="closep7_Click" /></div>
    
    <asp:Panel ID="Panel12" runat="server" BackColor="White">
             <table style=" width:98%;" cellpadding="0" cellspacing="0">
              <tr valign="top">
         <td align="left">
             Token No :
         </td>
         <td>
         <asp:Label ID="lblP7Token" runat="server" Text="" Font-Size="15px" Font-Bold="true"></asp:Label>
</td>
    </tr>
     <tr valign="top">
    <td align="left">
        Quotation No :
         </td>
         <td align="left">
        <asp:Label ID="lblQuotation" runat="server" Text="" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
      <tr valign="top">
    <td align="left">
        Date/Time :
         </td>
         <td align="left">
        <asp:Label ID="lblDate" runat="server" Text="" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
    <td align="left">
        &nbsp;
         </td>
         <td align="left">
         <asp:HyperLink ID="HyperLink1" runat="server"
         
          Text="Download Quotation File"></asp:HyperLink>
         </td>
        
    </tr>
     <tr valign="top">
     
         <td colspan="2" align="left" style=" padding-bottom:3px;">
             Spare Parts :
       
       
         </td>
        
    </tr>
     <tr valign="top">
     
         <td colspan="2" align="left" style="width:100%; height:250px; padding-bottom:3px;">
         <div style=" width:100%; height:100%; overflow:auto;">
           <asp:DataList ID="DLSpareParts" runat="server" BackColor="White"  Width="100%"
       
        GridLines="Vertical" RepeatDirection="Vertical" 
        >
                    <ItemTemplate>
                    <table>
                      <tr>
                    <td> Parts Name :</td>
                    <td>
                        <asp:Label ID="Label1" runat="server" Text='<%#Eval("PARTS_NAME") %>'></asp:Label>
                      </td>
                    </tr>
                    <tr>
                    <td> Qty :</td>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text='<%#Eval("ITM_QTY") %>'></asp:Label></td>
                    </tr>
                    <tr>
                    <td>Amount :</td>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text='<%#Eval("ITM_AMT") %>'></asp:Label></td>
                    </tr>
                     <tr>
                    <td>Remark :</td>
                    <td>
                        <asp:Label ID="Label8" runat="server" Text='<%#Eval("ITM_DESC") %>'></asp:Label></td>
                    </tr>
                    </table>   
                    </ItemTemplate>
                    <FooterStyle BackColor="#B5C7DE" ForeColor="#4A3C8C" />
                    <SelectedItemStyle BackColor="#CDB98A" Font-Bold="True" ForeColor="#F7F7F7" />
                    <AlternatingItemStyle BackColor="#ffffff" />
                    <ItemStyle BackColor="#DFD496" ForeColor="#4A3C8C" />
                    <HeaderStyle BackColor="#4A3C8C" Font-Bold="True" ForeColor="#F7F7F7" />
                </asp:DataList>
         </div>
      
         </td>
        
    </tr>
  </table>
            
            
        
    </asp:Panel>

</asp:Panel>


<asp:Button ID="btnp8" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupP8" BackgroundCssClass="modalBackground" 
runat="server" TargetControlID="btnp8" PopupControlID="pnlp8"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlp8" runat="server" 
 style="padding:10px 5px 5px 5px; background-color:White;border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:12px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton11" runat="server" ImageUrl="~/images/close.png" OnClick="closep8_Click" /></div>
    
    <asp:Panel ID="Panel13" runat="server" BackColor="White">
             <table style=" width:98%;" cellpadding="0" cellspacing="0">
             <tr>
             <td colspan="2" align="left" style=" padding-bottom:10px;">
             <asp:Label ID="lblP8Title" runat="server" Text="" Font-Size="15px" Font-Bold="true"></asp:Label>
             
             </td>
             </tr>
              <tr valign="top">
         <td align="left" style=" width:25%;">
             Token No :
         </td>
         <td>
         <asp:Label ID="lblP8Token" runat="server" Text="" Font-Size="15px" Font-Bold="true"></asp:Label>
</td>
    </tr>
     <tr valign="top">
    <td align="left" style=" width:25%;">
        Order No :
         </td>
         <td align="left">
        <asp:Label ID="lblOrderNo" runat="server" Text="" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
      <tr valign="top">
    <td align="left" style=" width:25%;">
        Date/Time :
         </td>
         <td align="left">
        <asp:Label ID="lblOrderDate" runat="server" Text="" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
    <td align="left" style=" width:25%;">
        Supplier Details :
         </td>
         <td align="left">
        <asp:Label ID="lblSupplier" runat="server" Text="" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
    <td align="left" style=" width:25%;">
        &nbsp;
         </td>
         <td align="left">
        <asp:Label ID="lblSuplrAddress" runat="server" Text="" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
    <td align="left" style=" width:25%;">
        &nbsp;
         </td>
         <td align="left">
        <asp:Label ID="lblSupplierMail" runat="server" Text="" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
    <td align="left" style=" width:25%;">
        Comment :
         </td>
         <td align="left">
        <asp:Label ID="lblDesc" runat="server" Text="" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
     <tr>
             <td colspan="2" align="left" style=" padding-bottom:10px;">
                 <asp:Panel ID="pnlPayment" runat="server" Width="100%">
                 <table cellpadding="0" cellspacing="0" Width="100%">
                  <tr valign="top">
    <td align="left" style=" width:25%;">
        Payment Status :
         </td>
         <td align="left">
        <asp:Label ID="lblPaymentStatus" runat="server" Text="" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
                 
     <tr valign="top">
    <td align="left" style=" width:25%;">
        Payment mail to :
         </td>
         <td align="left">
        <asp:Label ID="lblPaymentMailTo" runat="server" Text="" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
                 </table>
                 </asp:Panel>
             
             </td>
             </tr>
   
     <tr valign="top">
    <td align="left">
        &nbsp;
         </td>
         <td align="left">
         <asp:HyperLink ID="HyperLink2" runat="server"
         
          Text="Download Order Copy"></asp:HyperLink>
         </td>
        
    </tr>
     <tr valign="top">
     
         <td colspan="2" align="left" style=" padding-bottom:3px;">
             Spare Parts :
       
       
         </td>
        
    </tr>
     <tr valign="top">
     
         <td colspan="2" align="left" style="width:100%; height:250px; padding-bottom:3px;">
         <div style=" width:100%; height:100%; overflow:auto;">
           <asp:DataList ID="DLorderParts" runat="server" BackColor="White"  Width="100%"
       
        GridLines="Vertical" RepeatDirection="Vertical" 
        >
                    <ItemTemplate>
                    <table>
                      <tr>
                    <td> Parts Name :</td>
                    <td>
                        <asp:Label ID="Label1" runat="server" Text='<%#Eval("PARTS_NAME") %>'></asp:Label>
                      </td>
                    </tr>
                    <tr>
                    <td> Qty :</td>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text='<%#Eval("ITM_QTY") %>'></asp:Label></td>
                    </tr>
                    <tr>
                    <td>Amount :</td>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text='<%#Eval("ITM_AMT") %>'></asp:Label></td>
                    </tr>
                    
                    </table>   
                    </ItemTemplate>
                    <FooterStyle BackColor="#B5C7DE" ForeColor="#4A3C8C" />
                    <SelectedItemStyle BackColor="#CDB98A" Font-Bold="True" ForeColor="#F7F7F7" />
                    <AlternatingItemStyle BackColor="#ffffff" />
                    <ItemStyle BackColor="#DFD496" ForeColor="#4A3C8C" />
                    <HeaderStyle BackColor="#4A3C8C" Font-Bold="True" ForeColor="#F7F7F7" />
                </asp:DataList>
         </div>
      
         </td>
        
    </tr>
  </table>
            
            
        
    </asp:Panel>

</asp:Panel>


<asp:Button ID="btnp9" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupP9" BackgroundCssClass="modalBackground" 
runat="server" TargetControlID="btnp9" PopupControlID="pnlp9"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlp9" runat="server" 
 style="padding:10px 5px 5px 5px; background-color:White;border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:12px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/close.png" OnClick="closep9_Click" /></div>
    
    <asp:Panel ID="Panel7" runat="server" BackColor="White">
             <table style=" width:98%;" cellpadding="0" cellspacing="0">
             <tr>
             <td colspan="2" align="left" style=" padding-bottom:10px;">
             <asp:Label ID="lblopTitle" runat="server" Text="" Font-Size="15px" Font-Bold="true"></asp:Label>
             
             </td>
             </tr>
              <tr valign="top">
         <td align="left" style=" width:25%;">
             Token No :
         </td>
         <td>
         <asp:Label ID="lblP9Token" runat="server" Text="" Font-Size="15px" Font-Bold="true"></asp:Label>
</td>
    </tr>
     <tr valign="top">
    <td align="left" style=" width:25%;">
        Asset Code :
         </td>
         <td align="left">
        <asp:Label ID="lblClosedAssetCode" runat="server" Text="" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
      <tr valign="top">
    <td align="left" style=" width:25%;">
        Date/Time :
         </td>
         <td align="left">
        <asp:Label ID="lblClosedDate" runat="server" Text="" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
    <td align="left" style=" width:25%;">
        Complaint Status :
         </td>
         <td align="left">
        <asp:Label ID="lblComplainStatus" runat="server" Text="" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
    <td align="left" style=" width:25%;">
        Complaint
         </td>
         <td align="left">
        <asp:Label ID="lblCloseComplain" runat="server" Text="" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
    <td align="left" style=" width:25%;" runat="server" id="tdRC">
        Closing Report
         </td>
         <td align="left">
        <asp:Label ID="lblClosedReason" runat="server" Text="" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
    <td align="left" style=" width:25%;">
   
         </td>
         <td align="left">
            
               
         </td>
        
    </tr>
  </table>   
    </asp:Panel>
</asp:Panel>


            </ContentTemplate>
          
            </asp:UpdatePanel>
</asp:Content>

