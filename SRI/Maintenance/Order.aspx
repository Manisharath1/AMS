<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_Order, App_Web_xrfagct4" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>
<%@ Register TagPrefix="SRI" Namespace="SRI" 
 Assembly="App_Web_smgrid.ascx.cdcab7d2" %>
 <%@ Register TagPrefix="SM" Namespace="SM" 
 Assembly="App_Web_sm_smsmailapi.ascx.cdcab7d2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

<style type="text/css">
    
    .hidenColumn{ display:none;}   
    
    .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;} 
.td1{ width:100px;}
.td2{ width:2px;}
.td3{ width:350px;}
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
<span class="lnk2">Order</span>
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
 <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
    <ContentTemplate>
      
     <asp:MultiView ID="MultiView1" runat="server">
     
        <asp:View ID="View1" runat="server">
        <table style=" font-size:12px; width:97%;" cellpadding="1" cellspacing="0">
        <tr>
        <td colspan="3" align="left" style=" padding-right:1px;">
        <div style=" background-color:#DCE2E8; float:right; width:400px; height:30px; margin-right:0px; padding-top:2px;">
&nbsp;Order.No :&nbsp;<asp:TextBox ID="txtOrderNo" runat="server" Width="100px" TabIndex="1"></asp:TextBox>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator4" ControlToValidate="txtOrderNo"
  runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>
 Date :&nbsp;<asp:TextBox ID="txtDate" runat="server" Width="100px" TabIndex="2"></asp:TextBox>
                <asp:Image ID="Image1" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="16px"/>
            <asp:CalendarExtender ID="txtDate_CalendarExtender" runat="server" 
                    PopupButtonID="Image1" TargetControlID="txtDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
          
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" ControlToValidate="txtDate"
                                                runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>      
        <asp:CompareValidator ID="CompareValidator10" runat="server"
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
       <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
       
       </td>
        </tr>
        <tr valign="top">
        <td colspan="3" align="left" style=" vertical-align:top;">
         <table style=" font-size:12px; width:100%;" cellpadding="0" cellspacing="0">
         <tr valign="top">
         <td align="left" style=" width:50%; vertical-align:top;">
         <table style=" vertical-align:top; font-size:12px; width:100%;" cellpadding="1" cellspacing="0">
          <tr>
       <td class="td1" align="left">Token No</td>
       <td colspan="2" align="left" style="padding:5px;">
       <asp:Label ID="lblTokenNo" runat="server" Text="" Font-Bold="true" Font-Size="18px"></asp:Label>
       
       </td>
        </tr>
          <tr>
        <td class="td1" align="left">Upload Order Copy</td>
       
        <td class="td3" align="left" style=" overflow:auto;">
          <asp:UpdatePanel ID="UpdatePanel3" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div style=" padding-top:10px; border:2px solig gray;">
               <div style=" width:200px; border:1px solid gray; padding:3px; background-color:#D8CDCD;">
             <asp:FileUpload ID="FileUpload1" Font-Size="11px" runat="server" TabIndex="3"/>
              <br />
                    <asp:Label ID="lblfileName" runat="server" Text="" Font-Bold="true"></asp:Label>
             </div>
            
            </div>
            </ContentTemplate>
           
            </asp:UpdatePanel>
              
            </td>
       
        </tr>
          <tr>
        <td class="td1" align="left">Supplier Name</td>
       
        <td class="td3" align="left" style=" overflow:auto;">
         <asp:TextBox ID="txtSupplier" TabIndex="4" 
         runat="server"  Width="80%"></asp:TextBox>
              
            </td>
       
        </tr>
         <tr>
        <td class="td1" align="left">Supplier Address</td>
       
        <td class="td3" align="left" style=" overflow:auto;">
         <asp:TextBox ID="txtAddress" TabIndex="5"  TextMode="MultiLine"
         runat="server" Height="50px" Width="80%"></asp:TextBox>
              
            </td>
       
        </tr>
         <tr>
        <td class="td1" align="left">Supplier Mail Id</td>
       
        <td class="td3" align="left" style=" overflow:auto;">
         <asp:TextBox ID="txtMailId" TabIndex="6"  TextMode="MultiLine"
         runat="server" Height="30px" Width="80%"></asp:TextBox>
              
            </td>
       
        </tr>
         <tr>
        <td class="td1" align="left">Description</td>
       
        <td class="td3" align="left" style=" overflow:auto;">
         <asp:TextBox ID="txtDescription" runat="server" TabIndex="7"
       TextMode="MultiLine" Width="80%" Height="50px" ></asp:TextBox> 
              
            </td>
       
        </tr>
      
         </table>
         </td>
          <td align="left" style=" width:50%; vertical-align:top;">
           <asp:UpdatePanel ID="UpdatePanel4" runat="server">
         <ContentTemplate>
      
      <div style=" overflow:auto; width:80%; float:left;">
      <table cellpadding="1" cellspacing="0" style=" width:90%;">
        <tr>
        <td style=" width:20%;" align="left">Spare Part Name</td>
       
        <td style=" width:80%;" align="left" style=" overflow:auto;">
         <asp:TextBox ID="txtPartsName" TabIndex="8" runat="server" Width="200px"></asp:TextBox>
              <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtPartsName" 
                  ErrorMessage="*" ValidationGroup="x"></asp:RequiredFieldValidator> 
            </td>
       
        </tr>
         
        <tr>
        <td style=" width:20%;" align="left">Qty</td>   
        <td style=" width:80%;" align="left">
            <asp:TextBox ID="txtQty" TabIndex="9" runat="server" Width="100px" ToolTip="Only number allowed"></asp:TextBox>
              <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtQty" 
                  ErrorMessage="*" ValidationGroup="x"></asp:RequiredFieldValidator>
          <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                            ControlToValidate="txtQty" ErrorMessage="*" 
                            ValidationExpression="^\d+$" 
                            ValidationGroup="x"></asp:RegularExpressionValidator> 
            </td>
        
        </tr>
        
         <tr>
        <td style=" width:20%;" align="left">Amount</td>   
        <td style=" width:80%;" align="left">
            <asp:TextBox ID="txtAmount" TabIndex="10" runat="server" Width="100px" ToolTip="Only number allowed"></asp:TextBox>
              <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtAmount" 
                  ErrorMessage="*" ValidationGroup="x"></asp:RequiredFieldValidator>
          <asp:RegularExpressionValidator ID="RegularExpressionValidator11" runat="server" 
                            ControlToValidate="txtAmount" ErrorMessage="*" 
                            ValidationExpression="^\d{1,10}(\.\d{1,2})?$" 
                            ValidationGroup="x"></asp:RegularExpressionValidator> 
            </td>
      
        </tr>
          <tr>
        <td class="td1" align="left"></td>   
        <td class="td3" align="left" style=" padding-bottom:5px; padding-top:2px;">
         <asp:Button ID="btnAdd" runat="server" Text="Add" Width="50px" TabIndex="11"  ValidationGroup="x"
                  Height="20px" ToolTip="Add"  onclick="btnAdd_Click"  />
                  <br />
            </td>
     
        </tr>
      </table>
      </div>
           <div style=" overflow:auto; width:80%; border:1px solid gray; vertical-align:top; margin-top:5px; min-height:100px;">
 <asp:GridView ID="grvPartsDetail" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="20" Width="100%"       
                onrowdeleting="grvPartsDetail_RowDeleting" 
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
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="itm_qty" HeaderText="Qty" 
                                        SortExpression="itm_qty">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="itm_amt" HeaderText="Amount" 
                                        SortExpression="itm_amt">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   
                                 
                                    <asp:TemplateField>
                                    <ItemTemplate>

                                    <asp:ImageButton ID="ImageButton1" runat="server" 
                                    ImageUrl="~/images/del2.png" CommandName="delete" ToolTip="Delete"
                                     OnClientClick="if(confirm('Are you sure you want to delete !')){return true;}else{return false;}" />      
                                    </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" Font-Bold="True" ForeColor="White" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                            </asp:GridView>
</div>
          </ContentTemplate>
         <Triggers>
         <asp:AsyncPostBackTrigger  ControlID="btnAdd"/>
        
         </Triggers>
         </asp:UpdatePanel>
          </td>
         </tr>
        </table>
        </td>
        </tr>
       
        
       
        </table>
        </asp:View>
        <asp:View ID="View2" runat="server">
       <SRI:smgrid  id="grid1" runat="server"></SRI:smgrid>

         <asp:GridView ID="GrvOrder" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                DataKeyNames="ORD_ID" ForeColor="#333333"  Font-Size="11px"
                                GridLines="None"  
                                 PageSize="10" Width="100%" 
                               
                onrowcommand="GrvOrder_RowCommand" 
               
                >
                <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />

                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    <asp:BoundField DataField="ORD_ID" HeaderText="ID" 
                                      HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"  
                                        ReadOnly="True" SortExpression="ORD_ID" >
                                         <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="ORD_PO_NO" HeaderText="Order No" 
                                        SortExpression="ORD_PO_NO">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="ord_date" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}"
                                        SortExpression="ord_date">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    
                                     <asp:BoundField DataField="TOT_QTY" HeaderText="Qty" 
                                        SortExpression="TOT_QTY">
                                        <HeaderStyle HorizontalAlign="RIGHT" />
                                        <ItemStyle HorizontalAlign="RIGHT" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="TOT_amt" HeaderText="Amount" 
                                        SortExpression="TOT_amt">
                                        <HeaderStyle HorizontalAlign="RIGHT" />
                                        <ItemStyle HorizontalAlign="RIGHT" />
                                    </asp:BoundField>
                                   <asp:BoundField DataField="RQ_NO" HeaderText="Token No"  HtmlEncode="false"
                                        SortExpression="RQ_NO">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:ButtonField ButtonType="Link" CommandName="show" 
                                        HeaderStyle-HorizontalAlign="Center" Text="Edit">
                                       <HeaderStyle HorizontalAlign="Center" />
                                       <ControlStyle Font-Underline="false" ForeColor="#3333CC" />
                                        <ItemStyle HorizontalAlign="Center" Font-Underline="false" />
                                    </asp:ButtonField>
                                    
                                     <asp:TemplateField>
                                     <ItemTemplate>
                                           <asp:HyperLink ID="HyperLink2" runat="server" Font-Underline="false"
                                           NavigateUrl='<%# Eval("ord_id", "../Maintenance/GetOrderCopy.aspx?ID={0}") %>'
                                           Text="Order Copy"></asp:HyperLink>
                                           
                                     </ItemTemplate>
                                     </asp:TemplateField>
                                </Columns>
                                <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" Font-Bold="True" ForeColor="White" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                            </asp:GridView>
            <asp:HiddenField ID="hdnid" runat="server" />
              <asp:HiddenField ID="hdnFyr" runat="server" />
               <asp:HiddenField ID="hdnOrderNo" runat="server" />
                <asp:HiddenField ID="hdnRqId" runat="server" />
                <asp:HiddenField ID="hdnPoNo" runat="server" />
        </asp:View>
         <asp:View ID="View3" runat="server">
          <table style=" width:90%; margin-top:50px;" cellpadding="0" cellspacing="0">
        <tr>
        <td>
          <asp:Panel ID="Panel2" runat="server" Width="600px" Height="30px" BorderColor="Green" BorderWidth="1px" CssClass="pnl">
       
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
       <td><img runat="server" id="imgMessage" src="../icon/ams-info.png" alt="" /> </td>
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
  <asp:PostBackTrigger ControlID="GrvOrder" />
  </Triggers>
    </asp:UpdatePanel>

</asp:Content>

