<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_OrderReceive, App_Web_bdqgpstm" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>
<%@ Register TagPrefix="SRI" Namespace="SRI" 
 Assembly="App_Web_smgrid.ascx.cdcab7d2" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
    
    .hidenColumn{ display:none;}   
    .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;} 
.td1{ width:100px; padding-top:2px;}
.td2{ width:2px;}
.td3{ width:350px; padding-top:2px;}
.pnl{ margin-top:10px; margin-left:5px; padding:10px;}
.pnl2{ padding:5px;}

</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MAINTENANCE</a></span>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Order Receive</span>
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
        <table style=" font-size:12px; width:97%;" cellpadding="0" cellspacing="0">
        <tr>
        <td colspan="3" align="left" style=" padding-right:1px;">
        <div style=" background-color:#DCE2E8; float:right; width:400px; height:30px; margin-right:0px; padding-top:2px;">
&nbsp;Receive.No :&nbsp;<asp:TextBox ID="txtReceiveNo" runat="server" Width="100px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator4" ControlToValidate="txtReceiveNo"
  runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>Date :&nbsp;<asp:TextBox ID="txtDate" runat="server" Width="100px"></asp:TextBox><asp:Image ID="Image1" runat="server" ImageUrl="~/images/dateimage.bmp"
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
          <asp:UpdatePanel ID="UpdatePanel4" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
         <table style=" vertical-align:top; font-size:12px; width:100%;" cellpadding="0" cellspacing="0">
          
        <tr>
         <td class="td1" align="left">Order No</td>
         
           <td class="td3" align="left">
          
            <asp:DropDownList ID="ddlord" runat="server" DataTextField="ord_po_no" DataValueField="ord_id" 
                      AppendDataBoundItems="true" Height="20px" Width="150px"
                       AutoPostBack="true" onselectedindexchanged="ddlord_SelectedIndexChanged"
                      
                      >
                  </asp:DropDownList>
                 
           </td>
        </tr>
          <tr>
        <td class="td1" align="left">Supplier Name</td>
       
        <td class="td3" align="left" style=" overflow:auto;">
         <asp:TextBox ID="txtSupplier" TabIndex="1" 
         runat="server" CssClass="txt" Width="80%"></asp:TextBox>
              
            </td>
       
        </tr>
         <tr>
        <td class="td1" align="left">Supplier Address</td>
       
        <td class="td3" align="left" style=" overflow:auto;">
         <asp:TextBox ID="txtAddress" TabIndex="1"  TextMode="MultiLine"
         runat="server" Height="50px" Width="80%"></asp:TextBox>
              
            </td>
       
        </tr>
          <tr>
        <td class="td1" align="left">Supplier Mail Id</td>
       
        <td class="td3" align="left" style=" overflow:auto;">
         <asp:TextBox ID="txtMailId" TabIndex="2"  TextMode="MultiLine"
         runat="server" Height="30px" Width="80%"></asp:TextBox>
              
            </td>
       
        </tr>
       <tr>
       <td colspan="2" align="left">
        <span style=" font-size:13px;color:Maroon;">Spare Parts Detail</span>
           <div style=" overflow:auto; width:100%; border:1px solid gray; vertical-align:top; margin-top:5px; min-height:100px;">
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
       </td>
       </tr>
         </table>
          
                   </ContentTemplate>
        <%-- <Triggers>
       
         <asp:PostBackTrigger ControlID="ddlord" />
         </Triggers>--%>
            </asp:UpdatePanel>
         </td>
          <td align="left" style=" width:50%; vertical-align:top;">
     
           <table style=" font-size:12px; width:100%;" cellpadding="0" cellspacing="0">
             <tr>
       <td class="td1" align="left">Token No</td>
       <td colspan="2" align="left" style="padding:5px;">
       <asp:Label ID="lblTokenNo" runat="server"
        Text="" Font-Bold="true" Font-Size="18px"></asp:Label>
       
       </td>
        </tr>
         <tr>
        <td class="td1" align="left">Upload Challan Copy</td>
       
        <td class="td3" align="left" style=" overflow:auto;">
         
                <div style=" padding-top:10px; border:2px solig gray;">
               <div style=" width:250px; border:1px solid gray; padding:3px; background-color:#D8CDCD;">
             <asp:FileUpload ID="FileUpload1" Font-Size="11px" runat="server"/>
              <br />
                    <asp:Label ID="lblfileName" runat="server" Text="" Font-Bold="true"></asp:Label>
             </div>
         
           
            </div>
           
              
            </td>
       
        </tr>
          <tr>
        <td class="td1" align="left">Description</td>
       
        <td class="td3" align="left" style=" overflow:auto;">
         <asp:TextBox ID="txtDescription" runat="server" TabIndex="5"
       TextMode="MultiLine" Width="80%" Height="50px" ></asp:TextBox> 
              
            </td>
       
        </tr>
       
           </table>
          </td>
         </tr>
        </table>
        </td>
        </tr>
       
        
       
        </table>
        </asp:View>
        <asp:View ID="View2" runat="server">
       <SRI:smgrid  id="grid1" runat="server"></SRI:smgrid>

         <asp:GridView ID="GrvOrderReceive" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                DataKeyNames="ORC_ID" ForeColor="#333333"  Font-Size="11px"
                                GridLines="None"  
                                 PageSize="10" Width="100%" 
                               
                onrowcommand="GrvOrderReceive_RowCommand" 
               
                >
                <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />

                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    <asp:BoundField DataField="ORC_ID" HeaderText="ID" 
                                      HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"  
                                        ReadOnly="True" SortExpression="ORC_ID" >
                                         <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="ORC_NO" HeaderText="Receive No" 
                                        SortExpression="ORC_NO">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="ORD_NO" HeaderText="Order No" 
                                        SortExpression="ORD_NO">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="ORC_DATE" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}"
                                        SortExpression="ORC_DATE">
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
                                    <asp:BoundField DataField="RQ_ID" HeaderText="RQ" 
                                      HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"  
                                        ReadOnly="True" SortExpression="RQ_ID" >
                                         <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:TemplateField>
                                     <ItemTemplate>
                                           <asp:HyperLink ID="HyperLink2" runat="server" Font-Underline="false"
                                           NavigateUrl='<%# Eval("orc_id", "../Maintenance/GetChallanCopy.aspx?ID={0}") %>'
                                           Text="Challan Copy"></asp:HyperLink>
                                           
                                     </ItemTemplate>
                                     </asp:TemplateField>
                                    <asp:ButtonField ButtonType="Link" CommandName="show" 
                                        HeaderStyle-HorizontalAlign="Center" Text="Edit">
                                       <HeaderStyle HorizontalAlign="Center" />
                                       <ControlStyle Font-Underline="false" ForeColor="#3333CC" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:ButtonField>
                                   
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
               <asp:HiddenField ID="hdnRqId" runat="server" />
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
  <asp:PostBackTrigger ControlID="GrvOrderReceive" />
  </Triggers>
    </asp:UpdatePanel>

</asp:Content>

