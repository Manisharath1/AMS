<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_Payment, App_Web_bdqgpstm" title="Untitled Page" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" 
namespace="AjaxControlToolkit" tagprefix="asp" %>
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
 .overlay img{ margin-top:50px; margin-left:300px;}
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MAINTENANCE</a></span>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Payment for Spare</span>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
 <asp:UpdatePanel ID="UpdatePanel2" runat="server">
    <ContentTemplate>
     <ul class="action">
     <li class="liRightBrd"><asp:ImageButton ID="lnkLast" runat="server" ToolTip="Last"
            ImageUrl="~/images/goLast.png" CssClass="fnt" 
            onclick="lnkLast_Click"/></li>
            <li class="liRightBrd"><asp:ImageButton ID="lnkNext" runat="server" ToolTip="Next"
            ImageUrl="~/images/goNext.png" CssClass="fnt" onclick="lnkNext_Click" /></li>
	<li class="liRightBrd"><asp:ImageButton ID="lnkPrevious" runat="server" ToolTip="Previous"
            ImageUrl="~/images/goPrevious.png" CssClass="fnt" 
            onclick="lnkPrevious_Click"/></li>
	 <li class="liRightBrd"><asp:ImageButton ID="lnkFirst" runat="server" ToolTip="First"
            ImageUrl="~/images/goFirst.png" CssClass="fnt" 
            onclick="lnkFirst_Click"/></li>
            <li>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</li>
    <li class="liRightBrd"><asp:ImageButton ID="lnkprint" runat="server" ToolTip="Print"
            ImageUrl="~/images/print2.png" CssClass="fnt" onclick="lnkprint_Click" /></li>
	<li class="liRightBrd"><asp:ImageButton ID="lnkSave" runat="server"  ValidationGroup="a" ToolTip="Save"
            ImageUrl="~/images/save2.png" CssClass="fnt" onclick="lnkSave_Click" /></li>
	<li class="liRightBrd"><asp:ImageButton ID="lnkUndo" runat="server" ToolTip="Back"
            ImageUrl="~/images/back.png" CssClass="fnt" onclick="lnkUndo_Click" /></li>
            
	 <li class="liRightBrd"><asp:ImageButton ID="lnkprint2" runat="server" ToolTip="Print"
            ImageUrl="~/images/print2.png" CssClass="fnt" onclick="lnkprint2_Click" /></li>
<li><asp:ImageButton ID="lnkcancel" runat="server" ImageUrl="~/images/cancel.png" CssClass="fnt"  
	 onclick="lnkcancel_Click" ToolTip="Cancel"></asp:ImageButton></li>
<li><asp:ImageButton ID="lnkNew" runat="server" ImageUrl="~/images/add.png" CssClass="fnt"  
	 onclick="lnkNew_Click" ToolTip="Add"></asp:ImageButton></li>
</ul>
    </ContentTemplate>
    <Triggers>
    
      <asp:PostBackTrigger ControlID="lnkNew" />
       <asp:PostBackTrigger ControlID="lnkcancel" />
     <asp:PostBackTrigger ControlID="lnkprint2" />
     
      <asp:PostBackTrigger ControlID="lnkSave" />
      <asp:PostBackTrigger ControlID="lnkprint" />  
     <asp:PostBackTrigger ControlID="lnkUndo" />
     
     <asp:PostBackTrigger ControlID="lnkFirst" />
     <asp:PostBackTrigger ControlID="lnkPrevious" />
     <asp:PostBackTrigger ControlID="lnkNext" />
     <asp:PostBackTrigger ControlID="lnkLast" />
    </Triggers>
    
    </asp:UpdatePanel>
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="RightPart" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>
        <asp:MultiView ID="MultiView1" runat="server">
            <asp:View ID="View1" runat="server">
            <table cellpadding="0" cellspacing="0" style="width:100%; text-align:center; margin-top:20px;">
           
     <tr>
        
       <td align="left" style=" padding-left:20px;">
         <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
        </td>
        </tr>
            <tr>
            <td>
            <asp:GridView ID="GrvList" runat="server" AllowPaging="True" 
         AutoGenerateColumns="False" CellPadding="4"  Font-Size="12px"
                                 ForeColor="#333333"  
                                GridLines="None" Width="100%" PageSize="10"                               
                  onpageindexchanging="GrvList_PageIndexChanging"
                   onrowcommand="GrvList_RowCommand" 
                   
             PagerStyle-BorderStyle="NotSet" 
       >

                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                 <asp:BoundField DataField="pmd_id" HeaderText="id" 
                                    HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"  
                                        SortExpression="pmd_id" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="PMD_NO" HeaderText="Voucher No"  HtmlEncode="false"
                                        SortExpression="PMD_NO">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="RQ_NO" HeaderText="Token No"  HtmlEncode="false"
                                        SortExpression="RQ_NO">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="PMD_DATE" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}"
                                        SortExpression="PMD_DATE">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="PMD_STATUS" HeaderText="Status"  HtmlEncode="false"
                                        SortExpression="PMD_STATUS">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   <asp:BoundField DataField="ord_id" HeaderText="id" 
                                    HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"  
                                        SortExpression="ord_id" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                               
                                     <asp:BoundField DataField="ord_po_no" HeaderText="Order No" 
                                        SortExpression="ord_po_no" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     
                                     
                                    
                                     <asp:BoundField DataField="RQ_ID" HeaderText="RQ" 
                                      HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"  
                                        ReadOnly="True" SortExpression="RQ_ID" >
                                         <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:ButtonField ButtonType="Link" CommandName="show" 
                                        HeaderStyle-HorizontalAlign="Center" Text="Edit">
                                       <HeaderStyle HorizontalAlign="Center" />
                                       <ControlStyle Font-Underline="false" ForeColor="#3333CC" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:ButtonField>
                                    
                                     <asp:ButtonField ButtonType="Link" CommandName="change" 
                                        HeaderStyle-HorizontalAlign="Center" Text="Delete">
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
             <asp:HiddenField ID="hdnPmdId" runat="server" />
             
               <asp:HiddenField ID="hdnFyr" runat="server" />
               <asp:HiddenField ID="hdnvrno" runat="server" />
            </td>
            </tr>
            </table>
            </asp:View>
             <asp:View ID="View2" runat="server">
            <table cellpadding="0" cellspacing="0" style=" padding-left:10px; margin-top:10px; width:100%;">
             <tr>
        <td colspan="3" align="left" style=" padding-right:1px;">
        <div style=" background-color:#DCE2E8; float:right; width:400px; height:30px; margin-right:0px; padding-top:2px;">
&nbsp;Voucher.No :&nbsp;<asp:TextBox ID="txtVoucherNo" runat="server" Width="100px"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator4" ControlToValidate="txtVoucherNo"
  runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>
  Date :&nbsp;<asp:TextBox ID="txtDate" runat="server" Width="100px"></asp:TextBox><asp:Image ID="Image2" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="16px"/>
            <asp:CalendarExtender ID="CalendarExtender1" runat="server" 
                    PopupButtonID="Image1" TargetControlID="txtDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
          
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" ControlToValidate="txtDate"
                                                runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>      
        <asp:CompareValidator ID="CompareValidator1" runat="server"
    ControlToValidate="txtDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>                    
</div>
        </td>
        </tr>
        
         <tr>
       <td class="td1" align="left">&nbsp;</td>
       <td colspan="2" align="left" style="padding:5px;">
       <asp:Label ID="lblView2Message" runat="server" Text="" Font-Size="12px"></asp:Label>
       <asp:HiddenField ID="hdnRqId" runat="server" />
       
       </td>
        </tr>
            <tr valign="top">
        <td colspan="3" align="left" style=" vertical-align:top;">
         <table style=" font-size:12px; width:100%;" cellpadding="0" cellspacing="0">
         <tr>
            <td align="left" style=" width:50%;" valign="top">
             <table cellpadding="1" cellspacing="0" style=" width:100%; font-size:11px; font-family:Verdana;">
              <tr>
            <td align="left" class="td1">Token No</td>
             <td align="left" class="td3">
             <asp:Label ID="lblTokenNo" runat="server" Text="" Font-Bold="true" Font-Size="18px"></asp:Label>
             </td>
            </tr>
               <tr>
            <td align="left" class="td1" valign="top">Status</td>
             <td align="left" class="td3">
              <asp:Panel ID="Panel2" runat="server">
                  <asp:RadioButtonList ID="rdoOption" runat="server" RepeatDirection="Vertical">
                   <asp:ListItem Value="Succeeded" Selected="True">Installation succeeded</asp:ListItem>
                  <asp:ListItem Value="NotApproved">Not approved for payment</asp:ListItem>
                  <asp:ListItem Value="Approved">Payment Approved</asp:ListItem>
                  
                    <asp:ListItem Value="Observation">On the Observation</asp:ListItem>
                     <asp:ListItem Value="Incomplete">Incomplete</asp:ListItem>
                  </asp:RadioButtonList>  
             </asp:Panel>
             </td>
            </tr>
            <tr>
            <td align="left" class="td1">Comment</td>
             <td align="left" class="td3">
              <asp:TextBox ID="txtaction" runat="server"  Width="80%"
        TextMode="MultiLine"  Height="100px"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtaction" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
             </td>
            </tr>
            <tr>
        <td class="td1" align="left">Purchase department mail id</td>
       
        <td class="td3" align="left">
         <asp:TextBox ID="txtMailId" TabIndex="2"  TextMode="MultiLine"
         runat="server" Height="30px" Width="80%"></asp:TextBox>
              
            </td>
       
        </tr> 
        
          
            
            </table>
            </td>
             <td align="left" style="width:50%; vertical-align:top;">
                 <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                 <ContentTemplate>
                  <table cellpadding="0" cellspacing="0" width="100%">
                    <tr valign="top">
    <td align="left">
      <b>Order No :</b>
         </td>
         <td align="left">
         <asp:DropDownList ID="ddlOrder" runat="server" DataTextField="ord_po_no" DataValueField="ord_id" 
                      AppendDataBoundItems="true" Height="20px" Width="150px" onselectedindexchanged="ddlOrder_SelectedIndexChanged"
                      AutoPostBack="true"
                      
                      >
                  </asp:DropDownList>

         </td>
        
    </tr>
                <tr valign="top">
    <td align="left">
      <b> Date/Time :</b>
         </td>
         <td align="left">
        <asp:Label ID="lblOrderDate" runat="server" Text="-----" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
    <td align="left">
     <b> Supplier :</b>
         </td>
         <td align="left">
        <asp:Label ID="lblSupplier" runat="server" Text="-----" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
    <td align="left">
     &nbsp;
         </td>
         <td align="left">
        <asp:Label ID="lblSuplrAddress" runat="server" Text="-----" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
    <td align="left">
     &nbsp;
         </td>
         <td align="left">
        <asp:Label ID="lblSupplierMail" runat="server" Text="-----" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
    <tr valign="top">
    <td align="left">
    <b> Description</b>
         </td>
         <td align="left">
        <asp:Label ID="lblDesc" runat="server" Text="-----" Font-Size="11px"></asp:Label>

         </td>
        
    </tr>
     <tr valign="top">
    <td align="left">
      &nbsp;
         </td>
         <td align="left">
         <asp:HyperLink ID="HyperLink2" runat="server"
         
          Text="View Order Copy"></asp:HyperLink>
         </td>
        
    </tr>
     <tr valign="top">
     
         <td colspan="2" align="left" style=" padding-bottom:3px;">
       <b>Spare Parts  :</b>
       
       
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
                 </ContentTemplate>
                 </asp:UpdatePanel>
            
           
            </td>
            </tr>
         </table>
         </td>
        </tr>
            
            </table>
           
            </asp:View>
             <asp:View ID="View3" runat="server">
          <table style=" width:90%; margin-top:50px;" cellpadding="0" cellspacing="0">
        <tr>
        <td>
          <asp:Panel ID="Panel1" runat="server" Width="600px" Height="30px" BorderColor="Green" BorderWidth="1px" CssClass="pnl">
       
            <asp:Label ID="lblmsg" runat="server" Text=""></asp:Label>
           <br />
            <asp:LinkButton ID="lnkback" runat="server" onclick="lnkback_Click">Back</asp:LinkButton>

        </asp:Panel>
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

