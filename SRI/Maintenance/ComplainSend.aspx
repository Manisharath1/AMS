<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_ComplainSend, App_Web_xrfagct4" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>
<%@ Register TagPrefix="SM" Namespace="SM" 
 Assembly="App_Web_sm_smsmailapi.ascx.cdcab7d2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<script type="text/javascript">
   
     function showpreview(input) {

         if (input.files && input.files[0]) {
             if (input.files[0].size > 1048576) {
                 document.getElementById('dvMsg').style.display = "block";
                 document.getElementById("ctl00_RightPart_imgpreview").src = "../images/difimg.jpg";
                 var upcon = document.getElementById('<%=FileUpload1.ClientID %>');
                 upcon.value = "";
                 return false;
             }
             else {
                 var reader = new FileReader();
                 reader.onload = function(e) {
                     $('#ctl00_RightPart_imgpreview').attr('src', e.target.result);
                 }
                 reader.readAsDataURL(input.files[0]);
                 document.getElementById('ctl00_RightPart_assetimg').value = input.files[0].name;
                 document.getElementById('dvMsg').style.display = "none";
                 return true;
             }
         }

     }

</script>
<style type="text/css">
     .brcd{ text-align:center; font-size:15px; font-weight:bold; width:100px; height:15px;}
     .hidenColumn{ display:none;}
    .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;}
.td1{ width:30%;}
.td2{ width:1%;}
.td3{ width:69%; padding-top:1px;}
.pnl{ margin-top:12px; margin-left:5px; padding:10px;}
.pnl2{ padding:5px;}

.modalBackground
{
background-color: Gray;
filter: alpha(opacity=80);
opacity: 0.8;
z-index: 100;}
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
 .overlay img{ margin-top:200px; margin-left:400px;}
</style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Register Complaint</span>

</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="RightPart" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
    <ContentTemplate>
    <asp:MultiView ID="MultiView1" runat="server">
        <asp:View ID="View1" runat="server">
        <table style=" font-size:11px; width:100%;" cellpadding="0" cellspacing="0">
      <tr valign="top">
     
      <td style=" width:60%" align="left">
 <table style=" width:100%;" cellpadding="0" cellspacing="0">
    <tr>
     <td class="td1" align="left">&nbsp;</td>
        <td  class="td2" align="left">&nbsp;</td>
         <td class="td3" align="left"></td>
         <td>&nbsp;</td>
    </tr>
  
   <tr>
     <td class="td1" align="left">&nbsp;</td>
        <td  class="td2" align="left">&nbsp;</td>
         <td colspan="2" align="left">
             <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
         </td>
         
    </tr>
    
   
     <tr valign="top">
     <td class="td1" align="right">Barcode</td>
        <td  class="td2" align="left"></td>
         <td align="left" colspan="2" style=" padding:1px;">
        <asp:TextBox ID="txtBarcode" runat="server" Width="230px" TabIndex="1"  AutoPostBack="true"
                 ontextchanged="txtBarcode_TextChanged"></asp:TextBox>

         </td>
        
    </tr>
     <tr valign="top">
     <td class="td1" align="right">Asset Name</td>
        <td  class="td2" align="left"></td>
         <td align="left" colspan="2" style=" padding:1px;">
        <asp:TextBox ID="txtAsset" runat="server" Width="230px" TabIndex="2"></asp:TextBox>

         </td>
        
    </tr>
    <tr>
      <td class="td1" align="right"></td>
       <td  class="td2" align="left"></td>
        <td align="left" class="td3" style=" padding-top:2px; padding-left:30px;">
        <b>OR</b>
        </td>
         <td>&nbsp;</td>
    </tr>
     <tr valign="top">
     <td class="td1" align="right">Installed Place </td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
       <asp:DropDownList ID="ddlInstallPlace" runat="server" DataTextField="cbn_number" DataValueField="cbn_id" TabIndex="3"
                      AppendDataBoundItems="True" Height="21px" Width="235px"
         >
                  </asp:DropDownList>

         </td>
         <td>&nbsp;</td>
    </tr>
     <tr valign="top">
     <td class="td1" align="right">&nbsp;</td>
        <td  class="td2" align="left">&nbsp;</td>
         <td class="td3" align="left" style=" padding-bottom:3px; font-size:13px;">
         <br />
        <b>Complained by : </b> 
         </td>
         <td>&nbsp;</td>
    </tr>
     <tr valign="top">
     <td class="td1" align="right">Name</td>
        <td  class="td2" align="left"></td>
         <td align="left" colspan="2" style=" padding:1px;">
        <asp:TextBox ID="txtcomplainBy" runat="server" Width="230px" TabIndex="4"></asp:TextBox>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
 ControlToValidate="txtcomplainBy" ValidationGroup="a"
              ErrorMessage="*"></asp:RequiredFieldValidator>
         </td>
        
    </tr>
     <tr valign="top">
     <td class="td1" align="right">Mobile No</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left" style=" padding-top:2px;">
        <asp:TextBox ID="txtMobile" runat="server" Width="230px" TabIndex="5"
         ></asp:TextBox>
             <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
              ControlToValidate="txtMobile" ValidationGroup="a"
              ErrorMessage="*"></asp:RequiredFieldValidator>
<asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtMobile" ErrorMessage="*" 
                                     ValidationExpression="(([ \n]*[0-9]){10}[ \n]*,)*([ \n]*[0-9]){10}" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>
         </td>
         <td>&nbsp;</td>
    </tr>
     <tr valign="top">
     <td class="td1" align="right">Mail To</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtMail" runat="server" Width="228px" TextMode="MultiLine" Height="30px" TabIndex="6"></asp:TextBox>
        &nbsp;
 
<asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtMail" ErrorMessage="*" 
                                     ValidationExpression="^((\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*)\s*[,]{0,1}\s*)+$" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>
         </td>
         <td>
        
        </td>
    </tr>
   <tr>
   <td colspan="4" style=" height:10px;">&nbsp;</td>
   </tr>
   
    <tr valign="top">
     <td class="td1" align="right">Request</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtRequest" runat="server" TabIndex="7"
        TextMode="MultiLine" Width="380px" Height="170px"></asp:TextBox>&nbsp;
 <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtRequest" 
                  ErrorMessage="*" ValidationGroup="a">
                  </asp:RequiredFieldValidator>
         </td>
         <td>&nbsp;&nbsp;
        
                  </td>
    </tr>
    <tr valign="top">
     <td class="td1" align="right">&nbsp;</td>
        <td  class="td2" align="left">&nbsp;</td>
         <td class="td3" align="left">
         <b style=" color:Red;vertical-align:middle;">*</b>&nbsp;Request should be within 500 
             characters.
         </td>
         <td>&nbsp;</td>
    </tr>
    <tr>
     <td class="td1" align="left">&nbsp;</td>
        <td  class="td2" align="left">&nbsp;</td>
         <td class="td3" align="left">
         <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtRequest" ErrorMessage="Maximum 500 characters allowed." 
                                     ValidationExpression="^[\s\S]{1,500}$" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>

         </td>
         <td>&nbsp;</td>
    </tr>
    <tr>
     <td class="td1" align="left">&nbsp;</td>
        <td  class="td2" align="left">&nbsp;</td>
         <td class="td3" align="left">
             <asp:Button ID="btnSend" runat="server" Text="Send" Width="100px"  ValidationGroup="a" TabIndex="8"
                 onclick="btnSend_Click" />
             &nbsp;&nbsp;&nbsp;
                 <asp:Button ID="btnReset" runat="server" Text="Reset" Width="100px" TabIndex="9"
                 onclick="btnReset_Click" />   
                  <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1" DynamicLayout="true">
    <ProgressTemplate >
        <div class="overlay"> 
        <img src="../images/wait.gif" alt="" width="100px" height="90px" />
    </div>
    </ProgressTemplate>
</asp:UpdateProgress> 
         </td>
         <td>&nbsp;</td>
    </tr>
    </table>
      </td>
      <td>
       <div style=" height:20px; width:100%;
               float:left; font-size:17px; font-weight:bold;
               color:Maroon; margin-bottom:5px; margin-top:5px;">
               Image of the Asset
               </div>
         
           <asp:UpdatePanel ID="UpdatePanel3" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div style=" padding-top:30px; border:2px solig gray;">
                <div style=" width:200px; border:1px solid gray; padding:3px; background-color:#D8CDCD;">
             <asp:FileUpload ID="FileUpload1" Font-Size="11px" accept=".png,.jpg,.jpeg,.gif"
              runat="server" onchange="showpreview(this);"/>
             </div>
            <asp:HiddenField ID="assetimg" runat="server" />
            <br />
             <asp:Image ID="imgpreview" runat="server" Width="200px" Height="150px" style=" margin-top:5px;" />
            <br />
              <div id="dvMsg" style=" font-size:13px; display:none; color:Red; padding:3px; width:190px;">
                  Maximum size allowed is 1 MB
             </div>  
                 
            </div>
            </ContentTemplate>
           <Triggers>
           <asp:PostBackTrigger ControlID="btnSend" />
         
           </Triggers>
            </asp:UpdatePanel>
          
      </td>
      </tr>
      </table>
        </asp:View> 
        <asp:View ID="View2" runat="server">
         <asp:Panel ID="Panel2" runat="server" 
         style=" margin-top:50px; padding:5px 5px 5px 5px; background-color:#DCE8EE;
             border:2px solid #669DB9;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;
             border-radius:4px; 
             font-size:10px; width:600px;">
     <table style=" width:90%;" cellpadding="0" cellspacing="0">
  <tr>
  <td style="padding-top:20px;" align="left">
  <h1 style=" margin:0; color:Green;"> Successfully Registered !</h1>
  </td>
  </tr>
    <tr valign="top">
    
     <td  align="left" style=" padding-left:60px; padding-top:5px;">
      
             <asp:Label ID="lblComplainMessage" runat="server" Font-Size="12px" Font-Bold="true"></asp:Label>
             <br />
             <br />
         </td>
        
    </tr>
    </table>
    </asp:Panel>
        </asp:View>
    </asp:MultiView>
<SM:SMSMAIL ID="SmsMailApi" runat="server" />

        <asp:Button ID="Button4" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender1" BackgroundCssClass="modalBackground" runat="server" TargetControlID="Button4" PopupControlID="pnlMessage"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlMessage" runat="server" 
 style="padding:10px 5px 5px 5px; background-color:#90A9F1;border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:12px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton5" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose_Click" /></div>
    
    <asp:Panel ID="Panel1" runat="server">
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

