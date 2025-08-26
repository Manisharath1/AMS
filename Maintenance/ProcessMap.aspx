<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_ProcessMap, App_Web_ieosloca" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" 
namespace="AjaxControlToolkit" tagprefix="asp" %>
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
 .overlay img{ margin-top:50px; margin-left:300px;}
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MAINTENANCE</a></span>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Service Hub</span>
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
     <div style=" float:left; vertical-align:top; margin:0; padding-left:50px; padding-top:5px; padding-bottom:5px;">
         Process Map :
<img src="../icon/sr.png" width="10px" height="10px" />&nbsp;&nbsp;<span>No Action</span>&nbsp;<img src="../icon/sg.png" width="10px" height="10px" />&nbsp;&nbsp;<span>Completed</span>&nbsp;<img src="../icon/sy.png" width="10px" height="10px" />&nbsp;&nbsp;<span>On 
         Process</span>
</div>
  <div style=" width:70%; float:left; text-align:left; vertical-align:top; margin:0; 
      padding-left:50px; padding-top:5px; padding-bottom:5px;">
  <span style=" font-size:20px; color:Black; font-weight:bold;">TOKEN NO </span>
      <asp:Label ID="lblToken" runat="server" Text="" Font-Bold="true" Font-Size="20px" ForeColor="Black"></asp:Label>
<br />
</div>
<div style=" float:left; width:780px; margin-left:50px;">
       <table cellpadding="0" cellspacing="0" width="100%" style=" text-align:left; margin-top:20px;">
        <tr>
        <td align="left" valign="top" style=" text-align:center; width:100px; padding:0;">
         <span style=" font-size:12px;">Register Complaint</span>
            <asp:ImageButton ID="lnkP1" runat="server" ImageUrl="~/icon/Rcircle.png"
             onclick="lnkP1_Click" style=" margin:0;" />
           
        </td>
         <td align="left" valign="top" style=" width:70px; padding-top:40px;">
        <img src="../icon/line3.png" style=" margin:0;" />
        </td>
         <td align="left" valign="top" style="text-align:center; width:100px; padding:0;">
         <span style=" font-size:12px;">JIE Verification</span>
         <asp:ImageButton ID="lnkP2" runat="server" ImageUrl="~/icon/Rcircle.png" 
                 style=" margin:0;" onclick="lnkP2_Click" />
        </td>
         <td align="left" valign="top" style=" width:70px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" />
        </td>
         <td align="left" valign="top" style="text-align:center; width:100px; padding:0;">
         <span style=" font-size:12px;">EMC Verification</span>
         <asp:ImageButton ID="lnkP3" runat="server" onclick="lnkP3_Click" ImageUrl="~/icon/Rcircle.png" style=" margin:0;" />
        </td>
         <td align="left" valign="top" style=" width:70px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" />
        </td>
         <td align="left" valign="top" style="text-align:center; width:100px; padding:0;">
         <span style=" font-size:12px;">Call to SP</span>
            <asp:ImageButton ID="lnkP4" runat="server" onclick="lnkP4_Click" ImageUrl="~/icon/Rcircle.png" style=" margin:0;" />
        </td>
         <td align="left" valign="top" style=" width:70px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" />
        </td>
          <td align="left" valign="top" style="text-align:center; width:100px; padding:0;">
          <span style=" font-size:12px;">SP Visited</span>
            <asp:ImageButton ID="lnkP5" runat="server" onclick="lnkP5_Click" ImageUrl="~/icon/Rcircle.png" style=" margin:0;" />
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
         <td align="left" valign="top" style="padding-left:40px;">
            <img src="../icon/line4.png" style=" height:40px; margin:0;" /> 
        </td>
         <td align="left" valign="top">
              &nbsp;
        </td>
        </tr>
         <tr>
        <td align="left" valign="top" style=" text-align:center; width:100px; padding:0;">
         <span style=" font-size:12px;">Call for Installation</span>
         <asp:ImageButton ID="lnkP10" runat="server" onclick="lnkP10_Click" ImageUrl="~/icon/Rcircle.png" style=" margin:0;" />
        </td>
         <td align="left" valign="top" style=" width:70px; padding-top:40px;">
        <img src="../icon/line3.png" style=" margin:0;" />
        </td>
         <td align="left" valign="top" style="text-align:center; width:100px; padding:0;">
          <span style=" font-size:12px;">Order Received</span>
         <asp:ImageButton ID="lnkP9" runat="server" onclick="lnkP9_Click" ImageUrl="~/icon/Rcircle.png" style=" margin:0;" />
        </td>
         <td align="left" valign="top" style=" width:70px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" />
        </td>
         <td align="left" valign="top" style="text-align:center; width:100px; padding:0;">
        <span style=" font-size:12px;">Order Placed</span>
            <asp:ImageButton ID="lnkP8" runat="server" onclick="lnkP8_Click" ImageUrl="~/icon/Rcircle.png" style=" margin:0;" />
        </td>
         <td align="left" valign="top" style=" width:70px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" />
        </td>
         <td align="left" valign="top" style="text-align:center; width:100px; padding:0;">
         <span style=" font-size:12px;">Indent Submitted</span>
            <asp:ImageButton ID="lnkP7" runat="server" onclick="lnkP7_Click" ImageUrl="~/icon/Rcircle.png" style=" margin:0;" />
        </td>
         <td align="left" valign="top" style=" width:70px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" />
        </td>
          <td align="left" valign="top" style="text-align:center; width:100px; padding:0;">
          <span style=" font-size:12px;">Report Verification</span>
            <asp:ImageButton ID="lnkP6" runat="server" onclick="lnkP6_Click" ImageUrl="~/icon/Rcircle.png" style=" margin:0;" />
        </td>
       
        </tr>
       
        
        
         <tr>
          <td align="left" valign="top" style=" padding-left:40px;">
            <img src="../icon/line4.png" style=" height:40px; margin:0;" /> 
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
            <span style=" font-size:12px;">Installation report</span>
            <asp:ImageButton ID="lnkP11" runat="server" onclick="lnkP11_Click" ImageUrl="~/icon/Rcircle.png" style=" margin:0;" /> 
        </td>
        <td align="left" valign="top" style=" width:70px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" />
        </td>
         <td align="left" style="text-align:center;">
         <span style=" font-size:12px;">Payment for Spare</span>
            <asp:ImageButton ID="lnkP12" runat="server" onclick="lnkP12_Click" ImageUrl="~/icon/Rcircle.png" style=" margin:0;" />
        </td>
         <td align="left" valign="top" style=" width:70px; padding-top:40px;">
          <img src="../icon/line3.png" style=" margin:0;" />
        </td>
         <td align="left" style="text-align:center;">
          <span style=" font-size:12px;">Complaint Closed</span>
            <asp:ImageButton ID="lnkP13" runat="server" onclick="lnkP13_Click" ImageUrl="~/icon/Rcircle.png" style=" margin:0;" />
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
             <asp:Button ID="btnReOpen" runat="server" Text="Reopen" Width="100px" 
                 onclick="btnReOpen_Click" />
                 <br />
                 <br />
         </td>
        
    </tr>
  </table>
            
            
        
    </asp:Panel>

</asp:Panel>


    </ContentTemplate>

    </asp:UpdatePanel>
</asp:Content>

