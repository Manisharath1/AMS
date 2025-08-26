<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_ComplainHistory, App_Web_bdqgpstm" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>
<%@ Register TagPrefix="SRI" Namespace="SRI" 
 Assembly="App_Web_smgrid.ascx.cdcab7d2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
    .hidenColumn{ display:none;}
    .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;}
.td1{ width:148px; padding-top:2px;}
.td2{ width:2px;}
.td3{ width:300px; padding-top:2px;}
.pnl{ margin-top:10px; margin-left:5px; padding:10px;}
.pnl2{ padding:5px;}
.modalBackground
{
background-color: Gray;
filter: alpha(opacity=80);
opacity: 0.8;
z-index: 100;
}
</style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MAINTENANCE</a></span>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Complaint History</span>

</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel2" runat="server">
    <ContentTemplate>
     <ul class="action">
	
          
    <li class="liRightBrd"><asp:ImageButton ID="lnkPrint" runat="server" ToolTip="Print"
            ImageUrl="~/images/print2.png" CssClass="fnt" onclick="lnkPrint_Click" /></li>
            
   <li class="liRightBrd"><asp:ImageButton ID="lnkView" runat="server" ToolTip="View"
            ImageUrl="~/images/view.png" CssClass="fnt" onclick="lnkView_Click" /></li>
              <li class="liRightBrd"><asp:ImageButton ID="lnkUndo" runat="server" ToolTip="Reload"
            ImageUrl="~/layout/refresh2.png" CssClass="fnt" onclick="lnkUndo_Click" /></li>
</ul>
    </ContentTemplate>
     <Triggers>
      <asp:PostBackTrigger ControlID="lnkPrint" />
        <asp:PostBackTrigger ControlID="lnkUndo" />
         <asp:PostBackTrigger ControlID="lnkView" />
     </Triggers>
    </asp:UpdatePanel>

</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="RightPart" Runat="Server">
    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>

    <asp:MultiView ID="MultiView1" runat="server">
        <asp:View ID="View1" runat="server">
        <div style=" width:100%; height:40px;">
    <div id="topsearch" style=" width:60%; height:90%; float:left; text-align:left; ">
       <table width="100%">
    <tr valign="top">
    <td style=" width:73%;"> 
        <asp:DropDownList ID="ddlCondition" runat="server" Height="25px">
        <asp:ListItem Value="0">Asset</asp:ListItem>
        <asp:ListItem Value="1">Barcode</asp:ListItem>
        <asp:ListItem Value="2">Serial No</asp:ListItem>
         <asp:ListItem Value="3">Model No</asp:ListItem>
          <asp:ListItem Value="4">Service Provider</asp:ListItem>
            <asp:ListItem Value="5">Installed Place</asp:ListItem>
        </asp:DropDownList>
        <asp:TextBox ID="txtSearch" runat="server" Height="20px"
          Width="70%"></asp:TextBox>&nbsp;
          
    </td>
    <td align="left">
     <asp:ImageButton ID="imgSearch" runat="server" ImageUrl="~/layout/search2.png" Height="30px"
            onclick="imgSearch_Click" />
       </td>
   
    </tr>
    </table>
       &nbsp; 
                                       
    </div>
    <div style=" width:40%; float:right; ">
  &nbsp;&nbsp;
      </div>                                
    </div>
 <SRI:smgrid  id="grid1" runat="server"></SRI:smgrid>
         <asp:GridView ID="GrvHistory" runat="server" Font-Size="11px"
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                DataKeyNames="RQ_ID" ForeColor="#333333" 
                                GridLines="None"  
                                Width="100%" 
               
                onrowdatabound="GrvComplain_RowDataBound" 
                               onrowcommand="GrvComplain_RowCommand" 
                              
               onrowediting="GrvComplain_RowEditing"  
                >
                 <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                 <asp:BoundField DataField="rq_no" HeaderText="Token no"  ReadOnly="true"
                                        SortExpression="rq_no" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left"  />
                                        <ItemStyle HorizontalAlign="left" Font-Bold="true" ForeColor="Maroon" Font-Size="13px" />
                                    </asp:BoundField>
                                  
                                    <asp:BoundField DataField="RQ_DATE" HeaderText=" Date" DataFormatString="{0:dd/MM/yyyy}" ReadOnly="true"
                                        SortExpression="RQ_DATE">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
     
                                    <asp:BoundField DataField="RQ_TEXT" HeaderText="Complaint" ReadOnly="true"
                                        SortExpression="RQ_TEXT" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    
                                     <asp:TemplateField HeaderText="Status">
                                     <ItemTemplate>
                                     <div style=" float:left; height:20px;">
                                     <table cellpadding="0" cellspacing="0" width="100%">
                                     <tr>
                                     <td> <asp:ImageButton ID="imgStatus" runat="server" 
                               ImageUrl="~/images/n.png" CommandName="edit" /> </td>
                                     <td style=" padding-left:5px;"> <asp:ImageButton ID="imgReopen" runat="server" 
                               ImageUrl="~/images/n.png" /></td>
                                     <td> <asp:Label ID="lblstatus" runat="server"  Text='<%# Bind("rq_status") %>'
                                         Visible="false" ></asp:Label>    
                                          <asp:Label ID="lblId" runat="server"  Text='<%# Bind("rq_id") %>'
                                         Visible="false" ></asp:Label></td>
                                     </tr>
                                     </table>
                                      
                               
                               
                               
                                     </div>
                                  
                                    </ItemTemplate>
                                  
                                    <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:TemplateField>
                                     <asp:BoundField DataField="USER_NAME" HeaderText="User" ReadOnly="true"
                                        SortExpression="USER_NAME" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   
                                       <asp:ButtonField ButtonType="Link" CommandName="show" 
                                        HeaderStyle-HorizontalAlign="Center" Text="More">
                                       <HeaderStyle HorizontalAlign="Center" />
                                       <ControlStyle Font-Underline="false" ForeColor="#3333CC" />
                                        <ItemStyle HorizontalAlign="Center" Font-Underline="false" />
                                    </asp:ButtonField>
                                  
                                </Columns>
                                <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" Font-Bold="True" ForeColor="White" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                                <EmptyDataTemplate>
                   
                    <table style="width:100%;" cellpadding="0" cellspacing="0">
                
                             <tr valign="top">
                             <td style=" width:50px;">&nbsp;</td>
                             <td style=" color:Red; text-align:left; padding-top:50px;font-size:14px;">
                              <b>Assets are not assign to this user .</b>
                              </td>
                              </tr>
                </table>
                   </EmptyDataTemplate>
                            </asp:GridView>
        </asp:View>
       <asp:View ID="View2" runat="server">
          <table style=" width:90%; margin-top:50px;" cellpadding="0" cellspacing="0">
        <tr>
        <td>
          <asp:Panel ID="Panel2" runat="server" Width="600px" Height="30px" BorderColor="Green" BorderWidth="1px" CssClass="pnl">
       
            <asp:Label ID="lblmsg" runat="server" Text=""></asp:Label>
           
        </asp:Panel>
        </td>
        </tr>
        </table>
         </asp:View>
    </asp:MultiView>


   <asp:Button ID="Button2" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender2" BackgroundCssClass="modalBackground" runat="server" TargetControlID="Button2" PopupControlID="pnlMessage"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlMessage" runat="server" 
 style="padding:5px 5px 5px 5px; background-color:#90A9F1;border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:10px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton5" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose2_Click" /></div>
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

 <asp:Button ID="Button3" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender3" BackgroundCssClass="modalBackground" runat="server" TargetControlID="Button3" PopupControlID="pnlActionPopup"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlActionPopup" runat="server" 
 style="padding:7px 5px 5px 5px; background-color:White;border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:12px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose3_Click" /></div>
    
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


  <asp:Button ID="Button4" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender4" BackgroundCssClass="modalBackground" 
runat="server" TargetControlID="Button4" PopupControlID="pnlDetail"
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
     <td class="td1" align="left">Complaint Image</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
             <asp:Image ID="Image1" runat="server" Width="70%" Height="150px" />
       
        </td>
    </tr> 
    
    <tr>
    <td align="left" colspan="3" style=" padding:5px;">
    
     <span style=" font-size:13px;color:Maroon;">Spare Parts Detail</span>
           <div style=" overflow:auto; width:96%; border:1px solid gray; vertical-align:top; margin-top:5px; min-height:100px;">
 <asp:GridView ID="grvPartsDetail" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="20" Width="100%"       
               
                onpageindexchanging="grvPartsDetail_PageIndexChanging" 
                 PagerSettings-Mode="NextPreviousFirstLast" 
                 PagerSettings-NextPageText="Next"
                  PagerSettings-PreviousPageText="Previous" 
               PagerSettings-FirstPageText="First" 
               PagerSettings-LastPageText="Last" 
               PagerStyle-BorderStyle="NotSet">
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns> 
                                 
                                     <asp:BoundField DataField="parts_name" HeaderText="Spare Parts" 
                                        SortExpression="parts_name">
                                        <HeaderStyle HorizontalAlign="left" Width="50%" />
                                        <ItemStyle HorizontalAlign="left" Width="50%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="itm_qty" HeaderText="Qty" 
                                        SortExpression="itm_qty">
                                        <HeaderStyle HorizontalAlign="left" Width="25%" />
                                        <ItemStyle HorizontalAlign="left" Width="25%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="itm_amt" HeaderText="Amount" 
                                        SortExpression="itm_amt">
                                        <HeaderStyle HorizontalAlign="left" Width="25%" />
                                        <ItemStyle HorizontalAlign="left" Width="25%" />
                                    </asp:BoundField>
                                   
                                 
                                </Columns>
                                <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" Font-Bold="True" ForeColor="White" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                            </asp:GridView>
</div>
          
    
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

