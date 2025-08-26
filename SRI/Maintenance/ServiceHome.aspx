<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_ServiceHome, App_Web_ymv2ubgi" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" 
namespace="AjaxControlToolkit" tagprefix="asp" %>
 <%@ Register TagPrefix="SRI" Namespace="SRI" 
 Assembly="App_Web_smgrid.ascx.cdcab7d2" %>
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
     <asp:MultiView ID="MultiView1" runat="server">
     
     <asp:View ID="View1" runat="server">
          <div style=" font-size:12px; float:left; vertical-align:top; margin:0; padding-left:20px;  padding-top:10px; padding-bottom:5px;"><span style=" color:Red; font-weight:bold;">* &nbsp;</span>Complaint Status :
<img src="../images/r.png" width="10px" height="10px" />&nbsp;&nbsp;<span>Open</span>&nbsp;<img src="../images/g.png" width="10px" height="10px" />&nbsp;&nbsp;<span>Closed</span>&nbsp;<img src="../images/b.png" width="10px" height="10px" />&nbsp;&nbsp;<span>Action</span>
</div>
    <table style="font-family:Microsoft Sans Serif; width:100%;" cellpadding="0" cellspacing="0">
 <tr>
 <td style=" width:100%;" align="left">
  <asp:Panel ID="Panel1" runat="server" Width="100%">
  
 <SRI:smgrid  id="grid1" runat="server"></SRI:smgrid>

 <asp:GridView ID="GrvList" runat="server" AllowPaging="True" 
         AutoGenerateColumns="False" CellPadding="4"  Font-Size="12px"
                                 ForeColor="#333333"  DataKeyNames="rq_id"
                                GridLines="None" Width="100%" PageSize="10"                               
                  
             PagerStyle-BorderStyle="NotSet" onrowdatabound="GrvList_RowDataBound" 
          onrowdeleting="GrvList_RowDeleting" onrowediting="GrvList_RowEditing" 
          onrowupdating="GrvList_RowUpdating" onrowcancelingedit="GrvList_RowCancelingEdit" 
         >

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
                                   
                                   <asp:templatefield headertext="Date">
                                     <itemtemplate>   
                                         <asp:label id="lbldate" runat="server" text='<%# bind("rq_date") %>'></asp:label>                                  
                                    
                                         <asp:label id="label3" runat="server" text='<%# bind("e_time") %>'></asp:label>    
                                      
                                    </itemtemplate>
                                     <headerstyle horizontalalign="left" />
                                        <itemstyle horizontalalign="left" />
                                    </asp:templatefield>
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
                                    
                                    <asp:BoundField DataField="optuser" HeaderText="User" ReadOnly="true" HtmlEncode="false"
                                        SortExpression="optuser" NullDisplayText="">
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
                                         <asp:Label ID="lblstatus" runat="server"  Text='<%# Bind("rq_status") %>'
                                         Visible="false" ></asp:Label>
                                         <asp:Label ID="lblid" runat="server"  Text='<%# Bind("rq_id") %>'
                                         Visible="false" ></asp:Label>
                                 
                                    </ItemTemplate>
                                    <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:TemplateField>
                                   
                                     <asp:TemplateField HeaderText="Image">                   
                                     <ItemTemplate>
                                         <asp:ImageButton ID="ComplainImage" runat="server"  ImageUrl='<%#"ComplainImage.ashx?imgID="+ Eval("rq_id") %>'
                                          Height="30px" Width="50px"  CommandName="update" />
                                     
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
   
  </asp:Panel>
 </td>
 </tr>
 </table>
 
 </asp:View>
 </asp:MultiView>
 
 <asp:Button ID="Button4" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender5" BackgroundCssClass="modalBackground" 
runat="server" TargetControlID="Button4" PopupControlID="pnlImage"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlImage" runat="server" 
 style="padding:5px 5px 5px 5px; background-color:#8D8D92;border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:10px; width:400px; height:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton3" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose5_Click" /></div>
    <div style=" clear:both;">&nbsp;</div>
    <asp:Panel ID="Panel5" runat="server">
     <table style=" width:90%;" cellpadding="0" cellspacing="0">
  
    <tr valign="top">
     <td style=" width:90%; padding:10px;" align="center">
       
             <asp:Image ID="ComImage"  runat="server"
                                       Height="350px" Width="370px" />
         </td>
        
    </tr>
    </table>
    </asp:Panel>

</asp:Panel>



   <asp:Button ID="Button2" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender2" BackgroundCssClass="modalBackground" runat="server" TargetControlID="Button2" PopupControlID="pnlActionPopup"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlActionPopup" runat="server" 
 style="padding:7px 5px 5px 5px; background-color:White;border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:12px; width:400px; display:none;">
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
 style=" padding:5px 5px 5px 5px; background-color:White; border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:11px; width:500px; display:none;">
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
     <td class="td1" align="left">Asset Code</td>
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
             <asp:Image ID="Image1" runat="server" Width="70%" Height="150px" />
       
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





</ContentTemplate>

    </asp:UpdatePanel>

</asp:Content>

