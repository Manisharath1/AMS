<%@ page language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_PurchaseRegister, App_Web_yth34hfv" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<script language="javascript" type="text/javascript">
    function ValidateList(source, args) {
        var chkListModules = document.getElementById('<%= chkPaymentHead.ClientID %>');
        var chkListinputs = chkListModules.getElementsByTagName("input");
        for (var i = 0; i < chkListinputs.length; i++) {
            if (chkListinputs[i].checked) {
                args.IsValid = true;
                return;
            }
        }
        args.IsValid = false;
    }
</script>
 <style type="text/css">
    .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;}
.td1{ width:148px; padding-top:2px;}
.td2{ width:2px;}
.td3{ width:300px; padding-top:2px;}
.pnl{ margin-top:10px; margin-left:5px; padding:10px;}
.pnl2{ padding:15px;}
   .pnlPrint{ margin-top:100px; border:1px solid gray; text-align:left;}

</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MANAGEMENT</a></span>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Purchase Register</span>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
 <asp:UpdatePanel ID="UpdatePanel2" runat="server">
    <ContentTemplate>
     <ul class="action">
      
            <li>&nbsp;&nbsp;&nbsp;&nbsp;</li>
<li class="liRightBrd"><asp:ImageButton ID="lnkPrint" runat="server" ToolTip="Print"
            ImageUrl="~/images/print2.png" CssClass="fnt" onclick="lnkPrint_Click" /></li>
             <li class="liRightBrd"><asp:ImageButton ID="lnkUndo" runat="server" ToolTip="Back"
            ImageUrl="~/images/back.png" CssClass="fnt" onclick="lnkUndo_Click" /></li>
   <li class="liRightBrd"><asp:ImageButton ID="lnkView" runat="server" ToolTip="View"
            ImageUrl="~/images/view.png" CssClass="fnt" onclick="lnkView_Click" /></li>
   
</ul>
    </ContentTemplate>
     <Triggers>
      
      <asp:PostBackTrigger ControlID="lnkUndo" />
      <asp:PostBackTrigger ControlID="lnkPrint" />
      <asp:PostBackTrigger ControlID="lnkView" />
     </Triggers>
    </asp:UpdatePanel>

</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="RightPart" Runat="Server">
   <asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>
     <asp:MultiView ID="MultiView1" runat="server">
     <asp:View ID="View1" runat="server">
     <table style=" font-family:Times New Roman; width:100%;" cellpadding="0" cellspacing="0">
     <tr valign="top">
     <td style=" border-right:1px solid gray; width:30%;" align="left" valign="top" >
     
        
 
  <table style=" width:100%;" cellpadding="0" cellspacing="0">
   <tr valign="top">
   <td style=" width:100%;  padding-left:15px; padding-top:10px;" align="left">
  Select Financial Year :<asp:DropDownList ID="ddlYear" runat="server" 
        DataTextField="FYR_year" DataValueField="fyr_id" AutoPostBack="true"
        AppendDataBoundItems="true" Height="20px" Width="100px" 
           onselectedindexchanged="ddlYear_SelectedIndexChanged" >
        </asp:DropDownList>
   </td>
   </tr>
   <tr>
   <td style=" font-weight:bold; padding:1px; text-align:center;">Or</td>
   </tr>
  <tr valign="top">
 
  <td style=" width:100%;  padding-left:15px; padding-top:2px;" align="left">
 
   
        Installation Date  :
        <asp:TextBox ID="txtFromDate" runat="server" Width="60px" Font-Size="11px"></asp:TextBox>
                <asp:Image ID="Image1" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="14px"/>
             <asp:CalendarExtender ID="txtFromDate_CalendarExtender" runat="server"
               PopupButtonID="Image1" TargetControlID="txtFromDate" Format="dd/MM/yyyy">
        </asp:CalendarExtender> 
             
                                                &nbsp;to &nbsp;
           <asp:TextBox ID="txtToDate" runat="server" Width="60px" Font-Size="11px"></asp:TextBox>
                <asp:Image ID="Image2" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="14px"/>  
     
         <asp:CalendarExtender ID="CalendarExtender1" runat="server" 
                 PopupButtonID="Image2" TargetControlID="txtToDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
  
  
  </td>
   </tr>
   
       <tr>
       <td style=" font-size:14px; width:100%; padding-top:2px; padding-bottom:2px;  padding-left:15px;" align="left">
       <b>Select Payment Head:</b> 
       </td>
       </tr>
        <tr>
       <td style=" font-size:11px; width:100%;  padding-left:15px;" align="left">
      <div style=" padding-bottom:5px;text-align:left; vertical-align:top; float:left; width:100%; height:450px;">
  <div style=" font-family:Times New Roman; margin-bottom:5px; font-size:11px; width:95%; height:100%; overflow:auto;border-bottom:1px solid gray;
             border-right:1px solid gray;border-left:1px solid gray;border-top:1px solid gray;" >
        <asp:CheckBoxList ID="chkPaymentHead" runat="server" Width="100%" RepeatColumns="1" TabIndex="1">
        </asp:CheckBoxList></div>
<asp:CustomValidator runat="server" ID="cvDemoList"
  ClientValidationFunction="ValidateDemoList"
  ErrorMessage="Select a Payment Head ." ValidationGroup="a"></asp:CustomValidator>
  
 </div>
       </td>
       </tr>
  </table>
     
 
     </td>
      <td style=" width:70%;" align="left" valign="top" >
       <div style=" width:100%; height:35px;">
    <div style=" width:65%; float:left; text-align:left; padding-left:10px;">
     <h4>LIST OF EQUIPMENT </h4>
    </div>
    <div style=" width:30%; float:right; ">
    <table cellpadding="0" cellspacing="0">
    <tr>
    <td style=" padding-bottom:3px;"><asp:Label ID="lblPageNumber" runat="server" Text="-" Font-Bold="true" ForeColor="Black"></asp:Label></td>
    <td style=" padding-top:3px;"> <asp:ImageButton ID="btnprev" runat="server" OnClick="btnprev_Click"  /></td>
    <td style=" padding-top:3px;"> <asp:ImageButton ID="btnnext" runat="server" OnClick="btnnext_Click" /></td>
    </tr>
    </table>
      </div>   
      <div style="clear:both;"></div>                             
    </div>
       <div style=" width:100%;margin-top:2px; margin-bottom:2px; margin-left:10px;">
         
         <asp:Label ID="lblMessage" runat="server" Text="" ForeColor="Red"></asp:Label>
                                
    </div>
       <div style=" width:100%;height:450px;  border:solid 1px green; float:left; margin-top:5px; margin-left:10px;">
           <div style="font-family:Times New Roman;width:100%;height:100%;overflow:auto;">
          
              <asp:GridView ID="grvPurchaseRegis" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                ForeColor="#333333"  Font-Size="11px" PageSize="20"
                                GridLines="None"   ShowFooter="true"
                                  Width="100%" 
                                          onrowdatabound="grvPurchaseRegis_RowDataBound"     
                                            onpageindexchanging="grvPurchaseRegis_PageIndexChanging"  
                                              
                                                >
                                                  <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                              <Columns>
                                              <asp:TemplateField>
                                              <HeaderTemplate>
                                              <table cellpadding="0" cellspacing="0" >
                                             
                                              <tr>
                                               <td align="left" style=" font-size:11px; width:3%; ">
                                               Sl</td>
                                              <td align="left" style=" font-size:11px; width:15%; ">
                                               Item</td>
                                               <td align="left" style=" font-size:11px; width:5%; ">
                                               Qty.</td>
                                               <td align="left" style=" font-size:11px; width:15%; ">
                                               Company/ Supplier/ Agent</td>
                                              <td align="left" style="font-size:11px; width:15%; ">
                                              P.O. No. & Date</td>
                                              <td align="left" style="font-size:11px; width:7%; ">
                                               Value as per P.O./ Invoice</td>
                                               <td align="left" style="font-size:11px; width:5%; ">
                                               Date of Receipt</td>
                                               <td align="left" style="font-size:11px; width:5%; ">
                                               Date of Inst</td>
                                             
                                              <td align="left" style="font-size:11px; width:30%; ">
                                               Remarks/ (User’s/ Indenter’s Name)</td>
                                              </tr>
                                               <tr>
                                                 <td align="left" style=" width:3%; ">
                                              <asp:CheckBox ID="chkSl" runat="server" /></td>
                                              <td align="left" style=" width:17%; ">
                                              <asp:CheckBox ID="chkAsset" runat="server" /></td>
                                               <td align="left" style=" width:5%; ">
                                              <asp:CheckBox ID="chkQty" runat="server" /></td>
                                               <td align="left" style=" width:25%;  ">
                                                <asp:CheckBox ID="chkSupplier" runat="server" /></td>
                                               <td align="left" style=" width:15%;  ">
                                               <asp:CheckBox ID="chkOrder" runat="server" /></td>
                                               <td align="left" style=" width:10%;">
                                               <asp:CheckBox ID="chkINR" runat="server" /></td>
                                                <td align="left" style=" width:5%;  ">
                                               <asp:CheckBox ID="chkReceipt" runat="server" /></td> 
                                               <td align="left" style=" width:5%; ">
                                               <asp:CheckBox ID="chkInstallation" runat="server" /></td>
                                               <td align="left" style=" width:15%;  ">
                                               <asp:CheckBox ID="chkIndenter" runat="server" /></td>
                                               
                                               
                                               
                                              </tr>
                                              </table>
                                              </HeaderTemplate>
                                              <ItemTemplate>
                                               <table cellpadding="0" cellspacing="0">
                                              <tr>
                                              <td align="left" style=" padding-left:3px; width:3%; ">
                                               <asp:Label ID="lblslno" runat="server" Text=' <%# Container.DataItemIndex + 1 %>'></asp:Label>
                                             
                                              </td>
                                              <td align="left" style=" padding-left:3px; width:17%; ">
                                               <asp:Label ID="lblasst" runat="server" Text='<%# Bind("asst_name") %>'></asp:Label>
                                             
                                              </td>
                                               <td align="left" style=" padding-left:3px; width:5%; ">
                                               <asp:Label ID="lblqty" runat="server" Text='<%# Bind("qty") %>'></asp:Label>
                                             
                                              </td>
                                               <td align="left" style="padding-left:3px; width:25%; ">
                                              <asp:Label ID="Label4" runat="server" Text='<%# Bind("Supplier") %>'></asp:Label>
                                              </td>
                                              <td align="left" style="padding-left:3px; width:15%;">
                                              <asp:Label ID="Label1" runat="server" Text='<%# Bind("Order") %>'></asp:Label>
                                              </td>
                                              <td align="left" style="padding-left:3px; width:10%;">
                                              <asp:Label ID="Label2" runat="server" Text='<%# Bind("inr") %>'></asp:Label>
                                              </td>
                                              <td align="left" style="padding-left:3px; width:5%; ">
                                              <asp:Label ID="Label3" runat="server" Text='<%# Bind("receiptDt", "{0:dd/MM/yyyy}") %>'></asp:Label>
                                              </td>
                                             
                                              <td align="left" style="padding-left:3px; width:5%; ">
                                               <asp:Label ID="Label5" runat="server" Text='<%# Bind("instDt", "{0:dd/MM/yyyy}") %>'></asp:Label>
                                              </td>
                                              <td align="left" style="padding-left:3px; width:15%; ">
                                               <asp:Label ID="Label6" runat="server" Text='<%# Bind("inden") %>'></asp:Label>
                                              </td>   
                                              </tr>
                                              </table>
                                              </ItemTemplate>
                                              </asp:TemplateField>
                                            
                                 
                                              </Columns>
                                               <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" ForeColor="White" Font-Bold="True" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                                              </asp:GridView>
         
         </div>
          </div>
     
                            
       <asp:HiddenField ID="hdnfrm" runat="server" />
              <asp:HiddenField ID="hdnto" runat="server" />
             
      </td>
     </tr>
     </table>
     
    
          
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
    </ContentTemplate>
    <Triggers>
    <asp:PostBackTrigger ControlID="btnprev" />
     <asp:PostBackTrigger ControlID="btnnext" />
    </Triggers>
    </asp:UpdatePanel>

</asp:Content>

