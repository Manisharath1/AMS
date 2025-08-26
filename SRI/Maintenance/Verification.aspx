<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_Verification, App_Web_xrfagct4" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" 
namespace="AjaxControlToolkit" tagprefix="asp" %>
 <%@ Register TagPrefix="SRI" Namespace="SRI" 
 Assembly="App_Web_smgrid.ascx.cdcab7d2" %>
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
<span class="lnk2">Emc Verification</span>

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
    <table style="font-family:Microsoft Sans Serif; width:100%;" cellpadding="0" cellspacing="0">
 <tr>
 <td style=" width:100%;" align="left">
 <div style="width:100%; padding-left:50px; padding-top:5px; padding-bottom:5px;">
     <asp:Label ID="lblViewMessage1" runat="server" Font-Size="12px" ForeColor="Red" Text=""></asp:Label>
 </div>

 <SRI:smgrid  id="grid1" runat="server"></SRI:smgrid>

 <asp:GridView ID="GrvList" runat="server" AllowPaging="True" 
         AutoGenerateColumns="False" CellPadding="4"  Font-Size="12px"
                                 ForeColor="#333333"  DataKeyNames="rq_id"
                                GridLines="None" Width="100%" PageSize="10"                               
             
             PagerStyle-BorderStyle="NotSet"
             onrowcancelingedit="GrvList_RowCancelingEdit" 
             onrowdatabound="GrvList_RowDataBound" 
          onrowdeleting="GrvList_RowDeleting" onrowediting="GrvList_RowEditing"
          onrowupdating="GrvList_RowUpdating">
              
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                   <asp:TemplateField HeaderText="Token No">
                                     <ItemTemplate>                                     
                                     <asp:LinkButton ID="lblToken"  Font-Underline="false"
                                     runat="server" CommandName="edit"  Text='<%# Bind("rq_no") %>'
                                       />                            
                                    </ItemTemplate>
                                     <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:TemplateField> 
                                  
                                     <asp:TemplateField HeaderText="Complaint">
                                     <ItemTemplate>   
                                         <asp:Label ID="lblText" runat="server" Text='<%# Bind("rq_TEXT") %>'></asp:Label>                                  
                                    &nbsp;&nbsp;
                                     <asp:LinkButton ID="lblmore"  Font-Underline="false"
                                     runat="server" CommandName="cancel"  Text="More"
                                       />     
                                      
                                    </ItemTemplate>
                                     <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:TemplateField> 
                                      <asp:BoundField DataField="rq_frm" HeaderText="Asset No" 
                                        SortExpression="rq_frm" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="AMC_END_DATE" HeaderText="AMC Last Date" DataFormatString="{0:dd/MM/yyyy}" 
                                        SortExpression="AMC_END_DATE">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                      <asp:TemplateField HeaderText="Status">
                                     <ItemTemplate>
                                       <div style=" float:left; height:20px;">
                                     <table cellpadding="0" cellspacing="0" width="100%">
                                     <tr>
                                     <td>
                                      <asp:ImageButton ID="imgStatus" runat="server" 
                               ImageUrl="~/images/n.png" CommandName="delete" />  
                               
                                </td>
                                     <td style=" padding-left:5px;"> <asp:ImageButton ID="imgReopen" runat="server" 
                               ImageUrl="~/images/n.png" /></td>
                                     
                                     </tr>
                                     </table>
                                      
                               
                               
                               
                                     </div>   
                                  
                                   
                                    </ItemTemplate>
                                  
                                    <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:TemplateField>
                                  
                                    
                                     <asp:TemplateField>
                                    <ItemTemplate>
                                         <asp:Label ID="lblmail" runat="server"  Text='<%# Bind("sp_mail") %>'
                                         Visible="false" ></asp:Label>
                                          <asp:Label ID="lblContc" runat="server"  Text='<%# Bind("sp_contc") %>'
                                         Visible="false" ></asp:Label>
                                         <asp:Label ID="lblstatus" runat="server"  Text='<%# Bind("rq_status") %>'
                                         Visible="false" ></asp:Label>
                                         <asp:Label ID="lblid" runat="server"  Text='<%# Bind("rq_id") %>'
                                         Visible="false" ></asp:Label>
                                  <asp:Label ID="lblAssetCode" runat="server"  Text='<%# Bind("Value") %>'
                                         Visible="false" ></asp:Label> 
                                    </ItemTemplate>
                                    <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="">
                                     <ItemTemplate>
                             
                                         <asp:Button ID="Button3" runat="server" Font-Size="10px" Text="Action by EMC" CommandName="update" />
                                    </ItemTemplate>
                                  
                                    <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:TemplateField>
                                  
                                    
                                     </Columns>
                                <FooterStyle BackColor="#8A8686" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#CCCCCC" Font-Bold="True" ForeColor="White"
         HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#8A8686" Font-Bold="True" ForeColor="White" Font-Size="11px" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                                 <EmptyDataTemplate>
                             <table style="width:100%;" cellpadding="0" cellspacing="0">
                             <tr valign="top">
                             <td style=" width:50px;">&nbsp;</td>
                             <td style=" color:Red; text-align:left; padding-top:50px;">
                              <b>No Complaint</b>
                              </td>
                              </tr>
                              </table>
                             </EmptyDataTemplate>
                            </asp:GridView>
   
 </td>
 </tr>
 </table>
 
 </asp:View>
  <asp:View ID="View2" runat="server">
            <table cellpadding="0" cellspacing="0" style=" padding-left:10px; margin-top:10px; width:100%;">
           <tr>
           <td align="left" colspan="2" style=" padding-left:100px; padding-top:10px; padding-bottom:5px;">
               <asp:Label ID="lblView2Message" runat="server" Text="" Font-Size="12px" ForeColor="Red"></asp:Label>
               <asp:HiddenField ID="hdnId" runat="server" />
           </td>
           </tr>
            <tr>
            <td align="left" style=" border-right:solid 1px gray; padding-top:40px; width:50%;" valign="top">
             <table cellpadding="1" cellspacing="0" style=" width:100%; font-size:11px; font-family:Verdana;">
              <tr>
            <td align="left" class="td1">Token No</td>
             <td align="left" class="td3">
              <asp:TextBox ID="txtToken" runat="server"  Width="80%"
        ></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtToken" 
                  ErrorMessage="*" ValidationGroup="d"></asp:RequiredFieldValidator>
             </td>
            </tr>
             <tr>
            <td align="left" class="td1">Asset Code</td>
             <td align="left" class="td3">
              <asp:TextBox ID="txtAssetCode" runat="server"  Width="80%"
        ></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtAssetCode" 
                  ErrorMessage="*" ValidationGroup="d"></asp:RequiredFieldValidator>
             </td>
            </tr>
            <tr>
            <td align="left" class="td1">Action Note</td>
             <td align="left" class="td3">
              <asp:TextBox ID="txtaction" runat="server"  Width="80%"
        TextMode="MultiLine"  Height="150px"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtaction" 
                  ErrorMessage="*" ValidationGroup="d"></asp:RequiredFieldValidator>
             </td>
            </tr>
             <tr>
     <td class="td1" align="left">&nbsp;</td>
       
         <td align="left" class="td3">
         <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtaction" ErrorMessage="Maximum 500 characters allowed." 
                                     ValidationExpression="^[\s\S]{1,500}$" 
                                     ValidationGroup="d"></asp:RegularExpressionValidator>

         </td>
        
    </tr>
             <tr>
            <td align="left" class="td1">Date</td>
             <td align="left" class="td3">
              <asp:TextBox ID="txtDate" runat="server" Width="80px"></asp:TextBox>
                <asp:Image ID="Image1" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="16px"/>
             <asp:CalendarExtender ID="txtDate_CalendarExtender" runat="server"  PopupButtonID="Image1" TargetControlID="txtDate" Format="dd/MM/yyyy">
        </asp:CalendarExtender> 
        <asp:CompareValidator ID="CompareValidator10" runat="server"
    ControlToValidate="txtDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>      
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" ControlToValidate="txtDate"
                                                runat="server" ValidationGroup="d" ErrorMessage="*"></asp:RequiredFieldValidator>            
         
             </td>
            </tr>
             <tr>
            <td align="left" class="td1">Action Type</td>
             <td align="left" class="td3">
              <asp:Panel ID="Panel2" runat="server">
                
                  <asp:RadioButton ID="rdoAction" runat="server" GroupName="o" Text="Action" />
                   <asp:RadioButton ID="rdoRepair" runat="server" GroupName="o" Text="Repaired" />
             </asp:Panel>
             </td>
            </tr>
           
             <tr>
           <td align="left" class="td1">&nbsp;</td>
             <td align="left" style=" padding-top:10px;">
             <asp:Button ID="btnSave" runat="server" Text="Save" Width="120px"  ValidationGroup="d"
                 onclick="btnSave_Click" />
                  <asp:Button ID="btnBack" runat="server" Text="Back" Width="120px" 
                 onclick="btnBack_Click" />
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
            </td>
             <td align="left" style="width:50%; vertical-align:top;">
            <table style=" font-size:11px; width:90%;" cellpadding="0" cellspacing="0">
              <tr>
   <td style=" padding-left:50px; padding-top:5px;">
      <asp:Label ID="lblMailMessage" runat="server" Text="" ForeColor="Red"></asp:Label>
      </td></tr>
     <tr valign="top">
      <td style=" width:100%" align="left">
      <table style=" width:100%;" cellpadding="1" cellspacing="0">    
       
     <tr valign="top">
     <td class="td1" align="left">&nbsp;</td>
      <td  class="td2" align="left"></td>
    <td class="td3" align="left" style=" padding-bottom:10px; font-size:15px;font-weight:bold;">
    Mail to Vendor 
    </td>
    </tr>
    <tr valign="top">
     <td class="td1" align="left">Mail Id</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtTo" runat="server" TextMode="MultiLine" Height="40px"
         Width="90%"  ></asp:TextBox>
         <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtTo" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
<asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtTo" ErrorMessage="*" 
                                     ValidationExpression="^((\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*)\s*[,]{0,1}\s*)+$" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>
          </td>
    </tr> 
  
     <tr valign="top">
     <td class="td1" align="left">CC</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtcc" runat="server"
         Width="90%"  ReadOnly="true"></asp:TextBox>
          <asp:RequiredFieldValidator ID="RequiredFieldValidator8"
           runat="server" ControlToValidate="txtcc" 
                  ErrorMessage="*" ValidationGroup="a">
  </asp:RequiredFieldValidator>
  </td>
    </tr> 
    <tr valign="top">
     <td class="td1" align="left">Mobile No</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtMobile" runat="server"  Width="90%"
          ></asp:TextBox>

<asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtMobile" ErrorMessage="*" 
                                     ValidationExpression="(([ \n]*[0-9]){10}[ \n]*,)*([ \n]*[0-9]){10}" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>
         </td>
        
    </tr>
  
     <tr valign="top">
     <td class="td1" align="left">Complaint Detail</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtRequest" runat="server" TextMode="MultiLine" Height="100px"
         Width="90%" ></asp:TextBox>&nbsp;
         <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtRequest" 
                  ErrorMessage="*" ValidationGroup="a">
                  </asp:RequiredFieldValidator>
          </td>
    </tr> 
     <tr valign="top">
     <td class="td1" align="right">&nbsp;</td>
        <td  class="td2" align="left">&nbsp;</td>
         <td class="td3" align="left">
         <b style=" color:Red;vertical-align:middle;">*</b>&nbsp;Request should be within 500 characters.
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
        
    </tr>
     <tr valign="top">
     <td class="td1" align="left"></td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:Button ID="btnSend" runat="server" Text="Send" Width="100px"  ValidationGroup="a"
                 onclick="btnSend_Click" />
         
          </td>
    </tr> 
       </table>
      </td></tr>   
   </table>
            </td>
            </tr>
            </table>
           
            </asp:View>
 </asp:MultiView>
  <SM:SMSMAIL ID="SmsMailApi" runat="server" />
   <asp:Button ID="Button2" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender2" BackgroundCssClass="modalBackground" runat="server" TargetControlID="Button2" PopupControlID="pnlActionPopup"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlActionPopup" runat="server" 
 style="padding:7px 5px 5px 5px; background-color:White;border:1px solid E2A7A0;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:12px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose_Click" /></div>
    
    <asp:Panel ID="Panel4" runat="server" BackColor="White">
             <table style=" width:90%;" cellpadding="0" cellspacing="0">
              <tr valign="top">
         <td align="left">
       Token No :
         </td>
         <td>&nbsp;</td>
    </tr>
     <tr valign="top">
    
         <td align="left">
       
<asp:Label ID="lbltiketlabel" runat="server" Text="" Font-Size="11px" Font-Bold="true"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
     
         <td align="left" style=" padding-bottom:3px;">
       Action  :
         </td>
        
    </tr>
     <tr valign="top">
     
         <td align="left" style=" padding-bottom:3px;">
        <asp:DataList ID="DataList1" runat="server" BackColor="White"  Width="100%"
       
        GridLines="Vertical" RepeatDirection="Vertical" 
        >
                    <ItemTemplate>
                    <table>
                    <tr>
                    <td> By :</td>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text='<%#Eval("user_name") %>'></asp:Label></td>
                    </tr>
                    <tr>
                    <td>Action :</td>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text='<%#Eval("text") %>'></asp:Label></td>
                    </tr>
                    </table>   
                    </ItemTemplate>
                    <FooterStyle BackColor="#B5C7DE" ForeColor="#4A3C8C" />
                    <SelectedItemStyle BackColor="#738A9C" Font-Bold="True" ForeColor="#F7F7F7" />
                    <AlternatingItemStyle BackColor="#F7F7F7" />
                    <ItemStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" />
                    <HeaderStyle BackColor="#4A3C8C" Font-Bold="True" ForeColor="#F7F7F7" />
                </asp:DataList>
         </td>
        
    </tr>
  </table>
            
            
        
    </asp:Panel>

</asp:Panel>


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


  <asp:Button ID="Button5" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender4" BackgroundCssClass="modalBackground" 
runat="server" TargetControlID="Button5" PopupControlID="pnlDetail"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlDetail" runat="server" 
 style=" padding:5px 5px 5px 5px; background-color:White; border:1px solid E2A7A0;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:11px; width:500px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose4_Click" /></div>
   
    <asp:Panel ID="Panel8" runat="server">
     <table style=" width:90%;" cellpadding="0" cellspacing="0">
     <tr><td style=" padding-left:50px; padding-top:5px;">
      <asp:Label ID="lblpopMsg" runat="server" Text="" ForeColor="Red"></asp:Label>
      </td></tr>
      <tr valign="top">
      <td style=" width:100%" align="left">
      <table style=" width:100%;" cellpadding="1" cellspacing="0">
        
     <tr valign="top">
     <td class="td1" align="left">Token No</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
             <asp:Label ID="lbltiket" runat="server" Text="" Font-Bold="true"></asp:Label>
         </td>
    </tr>
 <tr valign="top">
     <td class="td1" align="left">Barcode</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
       <asp:TextBox ID="txtBrcd" runat="server" Width="90%" ReadOnly="true"></asp:TextBox>
         </td>
    </tr>
    <tr valign="top">
     <td class="td1" align="left">Asset Name</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtasset" runat="server"  TextMode="MultiLine" Height="20px"
         Width="90%"  ReadOnly="true"></asp:TextBox> </td>
    </tr> 
    <tr valign="top">
     <td class="td1" align="left">Brand Name</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtbrnd" runat="server"  ReadOnly="true"
         Width="90%"></asp:TextBox> </td>
    </tr> 
     <tr valign="top">
     <td class="td1" align="left">Available At</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtavailable" runat="server" ReadOnly="true"
         Width="90%"></asp:TextBox> </td>
    </tr> 
     <tr valign="top">
     <td class="td1" align="left">Asset Type</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txttype" runat="server" ReadOnly="true"
         Width="90%"></asp:TextBox> </td>
    </tr> 
     <tr valign="top">
     <td class="td1" align="left">Warranty up to</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtWrntUpto" runat="server" ReadOnly="true"
         Width="90%"></asp:TextBox> </td>
    </tr> 
     <tr valign="top">
     <td class="td1" align="left">Service Provider</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtsrv" runat="server" ReadOnly="true" TextMode="MultiLine" Height="50px"
         Width="90%"></asp:TextBox> </td>
    </tr> 
      <tr valign="top">
     <td class="td1" align="left">Complaint</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtComplain" runat="server" ReadOnly="true" TextMode="MultiLine" Height="150px"
         Width="90%"></asp:TextBox> </td>
    </tr> 
     <tr valign="top">
     <td class="td1" align="left">Complaint Status</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtComStatus" runat="server" ReadOnly="true"
         Width="90%"></asp:TextBox> </td>
    </tr> 
     <tr valign="top">
     <td class="td1" align="left">Complaint Image</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
             <asp:Image ID="Image2" runat="server" Width="70%" Height="150px" />
       
        </td>
    </tr>
    <tr>
    <td align="left" colspan="3" style=" height:5px;"></td>     
    </tr>
      </table>
      </td>
    
      </tr>
    </table>
    </asp:Panel>

</asp:Panel>

 <asp:Button ID="Button4" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender3" BackgroundCssClass="modalBackground" runat="server" TargetControlID="Button4" PopupControlID="pnlActionDelete"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlActionDelete" runat="server" 
 style="padding:7px 5px 5px 5px; background-color:White;border:1px solid E2A7A0;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:12px; width:550px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="btnPopupClose5" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose5_Click" /></div>
    
    <asp:Panel ID="Panel5" runat="server" BackColor="White">
             <table style=" width:95%;" cellpadding="0" cellspacing="0">
              <tr valign="top">
         <td align="left">
             <asp:Label ID="lblDeleteMessage" Font-Size="13px" runat="server" Text="" ForeColor="Red"></asp:Label>
         </td>
         <td>&nbsp;</td>
    </tr>
              <tr valign="top">
         <td align="left">
             Token No :
         </td>
         <td>&nbsp;</td>
    </tr>
     <tr valign="top">
    
         <td align="left">
       
<asp:Label ID="lblTokenForDelete" runat="server" Text="" Font-Size="13px" Font-Bold="true"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
     
         <td align="left" style=" padding-bottom:3px;">
             Action :
         </td>
        
    </tr>
     <tr valign="top">
     
         <td align="left" style=" padding-bottom:3px;">
        <asp:DataList ID="DLdelete" runat="server" BackColor="White"  Width="100%"
        DataKeyField="id"
        GridLines="Vertical" RepeatDirection="Vertical" ondeletecommand="DLdelete_DeleteCommand" 
        >
                    <ItemTemplate>
                    <table cellpadding="0" cellspacing="0" width="100%">
                    <tr>
                    <td align="left" style=" width:10%;padding-top:3px;padding-left:3px;"> By :</td>
                    <td align="left" style=" width:70%;padding-top:3px;padding-left:3px;">
                        <asp:Label ID="Label2" runat="server" Text='<%#Eval("user_name") %>'></asp:Label></td>
                        <td align="left" style=" width:20%;padding-top:3px;">
                            <asp:LinkButton ID="lnkDeleteAction" runat="server" CommandName="delete">Delete Action</asp:LinkButton>
                        </td>
                    </tr>
                   
                    <tr>
                    <td align="left" style=" width:10%; padding-top:3px;padding-left:3px;">Action :</td>
                    <td align="left" colspan="2" style="padding-top:3px;padding-left:3px;">
                        <asp:Label ID="Label4" runat="server" Text='<%#Eval("text") %>'></asp:Label></td>
                    </tr>
                     <tr><td colspan="3" style=" height:5px;">&nbsp;</td></tr>
                    </table>   
                    </ItemTemplate>
                    <FooterStyle BackColor="#B5C7DE" ForeColor="#4A3C8C" />
                    <SelectedItemStyle BackColor="#A7DCD9" Font-Bold="True" ForeColor="#F7F7F7" />
                    <AlternatingItemStyle BackColor="#F7F7F7" />
                    <ItemStyle BackColor="#A7DCD9" ForeColor="#000" />
                    <HeaderStyle BackColor="#4A3C8C" Font-Bold="True" ForeColor="#F7F7F7" />
                </asp:DataList>
         </td>
        
    </tr>
  </table>
       <asp:Label ID="lblRqIdForDelete" runat="server" Text="" Font-Size="11px" Font-Bold="true" Visible="false"></asp:Label>
<asp:Label ID="lblRqStatusForDelete" runat="server" Text="" Font-Size="11px" Font-Bold="true" Visible="false"></asp:Label>
     
            
        
    </asp:Panel>

</asp:Panel>

</ContentTemplate>
  <Triggers>
    <asp:PostBackTrigger ControlID="btnBack" />
    <asp:PostBackTrigger ControlID="GrvList" />
    </Triggers>
    </asp:UpdatePanel>
<div style=" float:left; vertical-align:top; margin:0; padding-left:20px; padding-top:250px; padding-bottom:5px;"><span style=" color:Red; font-weight:bold;">* &nbsp;</span>Complaint Status :
<img src="../images/r.png" />&nbsp;&nbsp;<span>Open</span>&nbsp;<img src="../images/g.png" />&nbsp;&nbsp;<span>Closed</span>&nbsp;<img src="../images/b.png" />&nbsp;&nbsp;<span>Action</span>
</div>
</asp:Content>

