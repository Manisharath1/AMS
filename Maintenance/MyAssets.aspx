<%@ page title="" language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_MyAssets, App_Web_bdqgpstm" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>
<%@ Register TagPrefix="SRI" Namespace="SRI" 
 Assembly="App_Web_smgrid.ascx.cdcab7d2" %>
 <%@ Register TagPrefix="SM" Namespace="SM" 
 Assembly="App_Web_sm_smsmailapi.ascx.cdcab7d2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">


<style type="text/css">
     .brcd{ text-align:center; font-size:15px; font-weight:bold; width:100px; height:15px;}
     .hidenColumn{ display:none;}
    .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;}
.td1{ width:20%;}
.td2{ width:1%;}
.td3{ width:79%; padding-top:1px;}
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
 .overlay img{ margin-top:150px; margin-left:200px;}
</style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
    <span class="lnk2">My Assets</span>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
    <asp:UpdatePanel ID="UpdatePanel2" runat="server">
<ContentTemplate>
<ul class="action">
      <li class="liRightBrd">
<asp:ImageButton ID="lnkprint" runat="server" ToolTip="Print"
            ImageUrl="~/images/print2.png" CssClass="fnt" onclick="lnkprint_Click" />
            </li>
             <li class="liRightBrd">
             <asp:ImageButton ID="lnkUndo" runat="server" ToolTip="Back"
            ImageUrl="~/images/back.png" CssClass="fnt" onclick="lnkUndo_Click" />
             </li>
             </ul>
</ContentTemplate>
 <Triggers>
      
      <asp:PostBackTrigger ControlID="lnkUndo" />
      <asp:PostBackTrigger ControlID="lnkPrint" />
    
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
        <asp:ListItem Value="2">Service Provider</asp:ListItem>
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
         <asp:GridView ID="GrvMyAsset" runat="server" AllowPaging="True"  Font-Size="11px"
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                DataKeyNames="ASST_ENTR_ID" ForeColor="#333333" 
                                GridLines="None"  
                                Width="100%" 
               
                onpageindexchanging="GrvMyAsset_PageIndexChanging" onrowediting="GrvMyAsset_RowEditing"
                 onrowdeleting="GrvMyAsset_RowDeleting"
                >
                 <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                 <asp:TemplateField HeaderText="Barcode">
                                     <ItemTemplate>
                                      
                                     <asp:LinkButton ID="lblbarcode" runat="server" CommandName="delete"  Text='<%# Bind("ASST_BRCD") %>'
                                       />
                                  
                                    </ItemTemplate>
                                     <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:TemplateField>
                                
                                  
                                   
                                    <asp:BoundField DataField="ASST_NAME" HeaderText="Asset Name"  NullDisplayText="" ReadOnly="true"
                                        SortExpression="ASST_NAME">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="asst_brnd_name" HeaderText="Brand Name" ReadOnly="true"
                                        SortExpression="asst_brnd_name">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="ASST_INST_PLACE_NAME" HeaderText="Installation Place" ReadOnly="true"
                                        SortExpression="ASST_INST_PLACE_NAME">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="wrnt_upto" HeaderText="Warranty Upto" DataFormatString="{0:dd/MMM/yyyy}" ReadOnly="true"
                                        SortExpression="wrnt_upto">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                  
                                    <asp:BoundField DataField="sp_name" HeaderText="Service Provider" ReadOnly="true"
                                        SortExpression="sp_name">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:TemplateField>
                                     <ItemTemplate>
                                      <asp:Label ID="lblsrvmail" runat="server"  Text='<%# Bind("SP_MAIL") %>'
                                         Visible="false" ></asp:Label>
                                         <asp:Button ID="btncomplain" runat="server" Text="Complain"
                                          Font-Size="11px" CommandName="edit" />
                                   
                                  
                                    </ItemTemplate>
                                     <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:TemplateField>
                                  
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
        <table style=" font-size:11px; width:100%; margin-left:10px; margin-top:5px;" cellpadding="0" cellspacing="0">
    
        <tr valign="top">
         <td align="left">
          <table style=" margin-top:5px; width:95%;" cellpadding="0" cellspacing="0">
           <tr valign="top">
        <td style=" width:70%;" align="left">
        <table style=" width:100%;" cellpadding="0" cellspacing="0">
         <tr>
         <td style=" width:25%;" align="left">Barcode</td>
         <td style=" width:2%;" align="left">:</td>
         <td style=" width:73%;" align="left"> 
         <asp:Label ID="lblBarcode" runat="server" Text="0" Font-Bold="true" Font-Size="15PX"></asp:Label>
          </td>
        </tr>
        <tr>
         <td style=" width:25%;" align="left">Asset Name</td>
         <td style=" width:2%;" align="left">:</td>
         <td style=" width:73%;" align="left"> <asp:Label ID="lblAssetName" runat="server" Text="Label"></asp:Label> </td>
        </tr>
        <tr>
         <td style=" width:25%;" align="left">Brand Name</td>
         <td style=" width:2%;" align="left">:</td>
         <td style=" width:73%;" align="left"> <asp:Label ID="lblBrand" runat="server" Text="Label"></asp:Label> </td>
        </tr>
        <tr>
         <td style=" width:25%;" align="left">Manufacturer</td>
         <td style=" width:2%;" align="left">:</td>
         <td style=" width:73%;" align="left"> <asp:Label ID="lblManufacturer" runat="server" Text="Label"></asp:Label> </td>
        </tr>
        <tr>
         <td style=" width:25%;" align="left">Asset Type</td>
         <td style=" width:2%;" align="left">:</td>
         <td style=" width:73%;" align="left"> <asp:Label ID="lblAssetType" runat="server" Text="Label"></asp:Label> </td>
        </tr>
        <tr>
         <td style=" width:25%;" align="left">Available At</td>
         <td style=" width:2%;" align="left">:</td>
         <td style=" width:73%;" align="left"> <asp:Label ID="lblAvailableAt" runat="server" Text="Label"></asp:Label> </td>
        </tr>
        </table>
        </td>
        <td style=" width:25%;" align="right">
        <table style=" width:70%;" cellpadding="0" cellspacing="0">
         <tr>
         <td colspan="3" style=" font-size:15px; text-align:left; ">
             <asp:LinkButton ID="lnkRegisterComplaint" runat="server" 
                 onclick="lnkRegisterComplaint_Click">Register Complaint</asp:LinkButton>
         </td>
         </tr>
         <tr valign="top">
         <td style=" width:100px;padding-top:5px;" align="right">Packet No :</td>
          <td style="padding-left:3px; width:100px;padding-top:5px;" align="left"> <asp:Label ID="lblPacket" runat="server" Text="0"></asp:Label></td>
          <td>&nbsp;</td>
         </tr>
        
       </table>
        </td>
        </tr>
        </table>
        </td>
        </tr>
        <tr valign="top">
        <td align="left">
          <table style="margin-top:10px; border:1px solid #cfcfcf; width:95%;" cellpadding="0" cellspacing="0">
          <tr>
          <td colspan="3"><b>Purchase Detail</b></td>
          </tr>
           <tr valign="top">
         <td style=" width:35%;" align="left">
         <table style="border:1px solid #cfcfcf; width:100%;" cellpadding="0" cellspacing="0">
         <tr>
         <td align="left" colspan="2" style=" border-bottom:1px solid #cfcfcf;">Order Price :<asp:Label ID="lblOrderPrice" runat="server" Text="0.00"></asp:Label></td>
         </tr>
          <tr>
         <td style=" border-bottom:1px solid #cfcfcf; border-bottom:1px solid #cfcfcf; border-right:1px solid #cfcfcf; width:70%;" align="left">Base Value [&nbsp;<asp:Label ID="lblCurrency" runat="server" Text="0.00"></asp:Label>&nbsp;]</td>
         <td style=" border-bottom:1px solid #cfcfcf; width:30%;" align="right"><asp:Label ID="lblBaseValue" runat="server" Text="0.00"></asp:Label></td>
         </tr>
          <tr>
         <td style=" border-bottom:1px solid #cfcfcf;border-right:1px solid #cfcfcf; width:70%;" align="left">Base Value in INR </td>
         <td style=" border-bottom:1px solid #cfcfcf; width:30%;" align="right"><asp:Label ID="lblNetCIP" runat="server" Text="0.00"></asp:Label></td>
         </tr>
         <tr>
         <td style=" border-bottom:1px solid #cfcfcf;border-right:1px solid #cfcfcf; width:70%;" align="left">Custom Duty</td>
         <td style=" border-bottom:1px solid #cfcfcf; width:30%;" align="right"><asp:Label ID="lblCustomDuty" runat="server" Text="0.00"></asp:Label></td>
         </tr>
         <tr>
         <td style=" border-bottom:1px solid #cfcfcf;border-right:1px solid #cfcfcf; width:70%;" align="left">ET</td>
         <td style=" border-bottom:1px solid #cfcfcf; width:30%;" align="right"><asp:Label ID="lblET" runat="server" Text="0.00"></asp:Label></td>
         </tr>
         <tr>
         <td style=" border-bottom:1px solid #cfcfcf;border-right:1px solid #cfcfcf; width:70%;" align="left">C & F Agent Commission</td>
         <td style=" border-bottom:1px solid #cfcfcf; width:30%;" align="right"><asp:Label ID="lblAgentCommission" runat="server" Text="0.00"></asp:Label></td>
         </tr>
         <tr>
         <td style=" border-bottom:1px solid #cfcfcf;border-right:1px solid #cfcfcf; width:70%;" align="left">Agency Commission</td>
         <td style=" border-bottom:1px solid #cfcfcf; width:30%;" align="right"><asp:Label ID="lblAgencyCommission" runat="server" Text="0.00"></asp:Label></td>
         </tr>
         <tr>
         <td style=" border-bottom:1px solid #cfcfcf;border-right:1px solid #cfcfcf; width:70%;" align="left">Other Charge</td>
         <td style=" border-bottom:1px solid #cfcfcf; width:30%;" align="right"><asp:Label ID="lblOtherChrg" runat="server" Text="0.00"></asp:Label></td>
         </tr>
        
          <tr>
         <td style="border-right:1px solid #cfcfcf; width:70%;" align="left">Total Purchase Value[INR]</td>
         <td style=" width:30%;" align="right"><asp:Label ID="lblPurchaseValue" runat="server" Text="0.00"></asp:Label></td>
         </tr>
         </table>
         </td>
          <td style=" width:2%;" align="left">&nbsp;</td>
          <td style=" width:58%;" align="left">
          <table style="border:1px solid #cfcfcf; width:100%;" cellpadding="0" cellspacing="0">
         <tr>
         <td style=" border-bottom:1px solid #cfcfcf;border-right:1px solid #cfcfcf; width:30%;" align="left">Order No & date</td>
         <td style=" border-bottom:1px solid #cfcfcf; width:70%;" align="left"><asp:Label ID="lblOrder" runat="server" Text="-"></asp:Label></td>
         </tr>
         <tr>
         <td style=" border-bottom:1px solid #cfcfcf;border-right:1px solid #cfcfcf; width:30%;" align="left">Invoice No & date</td>
         <td style=" border-bottom:1px solid #cfcfcf; width:70%;" align="left"><asp:Label ID="lblInvoice" runat="server" Text="-"></asp:Label></td>
         </tr>
         <tr>
         <td style=" border-bottom:1px solid #cfcfcf;border-right:1px solid #cfcfcf; width:30%;" align="left">Challan No & date</td>
         <td style=" border-bottom:1px solid #cfcfcf; width:70%;" align="left"><asp:Label ID="lblChallan" runat="server" Text="-"></asp:Label></td>
         </tr>
         <tr>
         <td style=" border-bottom:1px solid #cfcfcf;border-right:1px solid #cfcfcf; width:30%;" align="left">Receive date</td>
         <td style=" border-bottom:1px solid #cfcfcf; width:70%;" align="left"><asp:Label ID="lblReceivedate" runat="server" Text="-"></asp:Label></td>
         </tr>
         <tr>
         <td style=" border-bottom:1px solid #cfcfcf;border-right:1px solid #cfcfcf; width:30%;" align="left">Unpacking date</td>
         <td style="  border-bottom:1px solid #cfcfcf;width:70%;" align="left"><asp:Label ID="lblUnpacking" runat="server" Text="-"></asp:Label></td>
         </tr>
         <tr>
         <td style=" border-bottom:1px solid #cfcfcf;border-right:1px solid #cfcfcf; width:30%;" align="left">LC No & date</td>
         <td style=" border-bottom:1px solid #cfcfcf; width:70%;" align="left"><asp:Label ID="lblLC" runat="server" Text="-"></asp:Label></td>
         </tr>
         <tr>
         <td style=" border-bottom:1px solid #cfcfcf;border-right:1px solid #cfcfcf; width:30%;" align="left">Country</td>
         <td style=" border-bottom:1px solid #cfcfcf; width:70%;" align="left"><asp:Label ID="lblCountry" runat="server" Text="-"></asp:Label></td>
         </tr>
         <tr>
         <td style=" border-bottom:1px solid #cfcfcf;border-right:1px solid #cfcfcf; width:30%;" align="left">Warranty</td>
         <td style=" border-bottom:1px solid #cfcfcf; width:70%;" align="left"><asp:Label ID="lblWarranty" runat="server" Text="-"></asp:Label></td>
         </tr>
          <tr>
         <td style="border-right:1px solid #cfcfcf; width:30%;" align="left">Payment head</td>
         <td style=" width:70%;" align="left"><asp:Label ID="lblPaymenthead" runat="server" Text="-"></asp:Label></td>
         </tr>
         </table>
         </td>
         </tr>
        </table>
        </td>
        </tr>
         <tr valign="top">
        <td style="padding-top:10px; min-height:150px;" align="left">
        <b>Associate Assets</b>
         <asp:GridView ID="GrvSubAsset" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                 ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="20" Width="95%" 
               onpageindexchanging="GrvSubAsset_PageIndexChanging" 
                 PagerSettings-Mode="NextPreviousFirstLast" PagerSettings-NextPageText="Next"
                  PagerSettings-PreviousPageText="Previous" 
               PagerSettings-FirstPageText="First" PagerSettings-LastPageText="Last" PagerStyle-BorderStyle="NotSet">
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    <asp:BoundField DataField="SLNO" HeaderText="Sl" InsertVisible="False" 
                                        ReadOnly="True" SortExpression="SLNO" >
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="SUB_BRCD" HeaderText="Barcode" 
                                        SortExpression="SUB_BRCD">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   
                                    <asp:BoundField DataField="ITM_DESC" HeaderText="Particular" 
                                        SortExpression="ITM_DESC">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   
                                    <asp:BoundField DataField="WRNT_QTY" HeaderText="W.Qty" 
                                        SortExpression="WRNT_QTY" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>    
                                     <asp:BoundField DataField="WRNT_MMUNIT" HeaderText="W.Period" 
                                        SortExpression="WRNT_MMUNIT" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>   
                                     <asp:BoundField DataField="MDL_NO" HeaderText="Model No" 
                                        SortExpression="MDL_NO" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>   
                                     <asp:BoundField DataField="QTY" HeaderText="Qty" 
                                        SortExpression="QTY" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="right" />
                                        <ItemStyle HorizontalAlign="right" />
                                    </asp:BoundField>   
                                     <asp:BoundField DataField="ORD_AMT" HeaderText="Order Amount" 
                                        SortExpression="ORD_AMT" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="right" />
                                        <ItemStyle HorizontalAlign="right" />
                                    </asp:BoundField>   
                                    <asp:BoundField DataField="INVC_AMT" HeaderText="Invoice Amount" 
                                        SortExpression="INVC_AMT" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="right" />
                                        <ItemStyle HorizontalAlign="right" />
                                    </asp:BoundField>   
                                </Columns>
                                <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" Font-Bold="True" ForeColor="White" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                            </asp:GridView>    
        </td>
        </tr>
        
         <tr valign="top">
        <td style="padding-top:10px;" align="left">
        <b>Associate Free Assets</b>
        <table style="width:95%;" cellpadding="0" cellspacing="0">
        <tr valign="top">
         <td style=" width:33%;" align="left">
         <table style="border:1px solid gray; width:100%;" cellpadding="0" cellspacing="0">
         <tr valign="top">
         <td style=" border-right:1px solid gray; width:25%;" align="left">Supply Date</td>
         <td style=" width:75%;" align="left"><asp:Label ID="lblSupplydate" runat="server" Text="-"></asp:Label></td>
         </tr>
          <tr valign="top">
         <td style="border-right:1px solid gray; width:25%;" align="left">Receive by</td>
         <td style=" width:75%;" align="left"><asp:Label ID="lblfreereceiveby" runat="server" Text="-"></asp:Label></td>
         </tr>
          <tr valign="top">
         <td style="border-right:1px solid gray; width:25%;" align="left">Challan No</td>
         <td style=" width:75%;" align="left"><asp:Label ID="lblfreechallanno" runat="server" Text="-"></asp:Label></td>
         </tr>
          <tr valign="top">
         <td style="border-right:1px solid gray; width:25%;" align="left">Challan Date</td>
         <td style=" width:75%;" align="left"><asp:Label ID="lblfreechallandate" runat="server" Text="-"></asp:Label></td>
         </tr>
          <tr valign="top">
         <td style="border-right:1px solid gray; width:25%;" align="left">Invoice No</td>
         <td style=" width:75%;" align="left"><asp:Label ID="lblfreeinvoiceno" runat="server" Text="-"></asp:Label></td>
         </tr>
          <tr valign="top">
         <td style="border-right:1px solid gray; width:25%;" align="left">Invoice Date</td>
         <td style=" width:75%;" align="left"><asp:Label ID="lblfreeInvoicedate" runat="server" Text="-"></asp:Label></td>
         </tr>
         </table>
         </td>
          <td style=" width:2%;" align="left">&nbsp;</td>
           <td style=" width:60%;" align="left">
             <asp:GridView ID="grvFreeAsset" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                 ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="20" Width="100%" 
               
                 PagerSettings-Mode="NextPreviousFirstLast" PagerSettings-NextPageText="Next"
                  PagerSettings-PreviousPageText="Previous" 
               PagerSettings-FirstPageText="First" PagerSettings-LastPageText="Last" PagerStyle-BorderStyle="NotSet">
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    
                                    <asp:BoundField DataField="ITM_DTL" HeaderText="Particular" 
                                        SortExpression="ITM_DTL">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   
                                    <asp:BoundField DataField="QTY" HeaderText="Qty" 
                                        SortExpression="QTY">
                                        <HeaderStyle HorizontalAlign="right" />
                                        <ItemStyle HorizontalAlign="right" />
                                    </asp:BoundField>
                                   
                                    <asp:BoundField DataField="AMT" HeaderText="Amount" 
                                        SortExpression="AMT" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="right" />
                                        <ItemStyle HorizontalAlign="right" />
                                    </asp:BoundField>    
                                </Columns>
                                <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" Font-Bold="True" ForeColor="White" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                            </asp:GridView> 
           </td>
        </tr>
        </table>
         </td>
        </tr>
        
         <tr valign="top">
        <td style="padding-top:10px;" align="left">
        <b>Supplier & Service provider</b>
        <table style="border:1px solid gray; width:95%;" cellpadding="0" cellspacing="0">
        <tr valign="top">
         <td style="border-right:1px solid gray;border-bottom:1px solid gray; width:30%;" align="left">Supplier</td>
        <td style="border-bottom:1px solid gray; width:65%;" align="left"> <asp:Label ID="lblSupplier" runat="server" Text="-"></asp:Label></td>
        </tr>
        <tr valign="top">
         <td style="border-right:1px solid gray;border-bottom:1px solid gray; width:30%;" align="left">Indian agent</td>
        <td style="border-bottom:1px solid gray; width:65%;" align="left"> <asp:Label ID="lblIndianAgent" runat="server" Text="-"></asp:Label></td>
        </tr>
         <tr valign="top">
         <td style="border-right:1px solid gray; width:30%;" align="left">Service hub</td>
        <td style=" width:65%;" align="left"> <asp:Label ID="lblServicehub" runat="server" Text="-"></asp:Label></td>
        </tr>
        </table>
        </td>
        </tr>
         <tr valign="top">
        <td style="padding-top:10px;" align="left">
        <b>Installation Detail</b>
         <table style="border:1px solid gray; width:95%;" cellpadding="0" cellspacing="0">
        <tr valign="top">
         <td style="border-right:1px solid gray;border-bottom:1px solid gray; width:30%;" align="left">Date</td>
        <td style="border-bottom:1px solid gray; width:65%;" align="left"> <asp:Label ID="lblInstDate" runat="server" Text="-"></asp:Label></td>
        </tr>
        <tr valign="top">
         <td style="border-right:1px solid gray;border-bottom:1px solid gray; width:30%;" align="left">Place of Installation</td>
        <td style="border-bottom:1px solid gray; width:65%;" align="left"> <asp:Label ID="lblInstPlace" runat="server" Text="-"></asp:Label></td>
        </tr>
         <tr valign="top">
         <td style="border-right:1px solid gray; width:30%;" align="left">Serial Number</td>
        <td style=" width:65%;" align="left"> <asp:Label ID="lblInstSlno" runat="server" Text="-"></asp:Label></td>
        </tr>
        <tr valign="top">
         <td style="border-right:1px solid gray; width:30%;" align="left">Model Number</td>
        <td style=" width:65%;" align="left"> <asp:Label ID="lblinstModelNo" runat="server" Text="-"></asp:Label></td>
        </tr>
         <tr valign="top">
         <td style="border-right:1px solid gray; width:30%;" align="left">Indenter's Name</td>
        <td style=" width:65%;" align="left"> <asp:Label ID="lblinstIndenterName" runat="server" Text="-"></asp:Label></td>
        </tr>
         <tr valign="top">
         <td style="border-right:1px solid gray; width:30%;" align="left">Inst Rec/signed by</td>
        <td style=" width:65%;" align="left"> <asp:Label ID="lblInstRcvResignBy" runat="server" Text="-"></asp:Label></td>
        </tr>
         <%--<tr valign="top">
         <td style="border-right:1px solid gray; width:30%;" align="left">Remark</td>
        <td style=" width:65%;" align="left"> <asp:Label ID="lblinstRemark" runat="server" Text="-"></asp:Label></td>
        </tr>--%>
        <%--<tr valign="top">
         <td style="border-right:1px solid gray; width:30%;" align="left">Asset Holder</td>
        <td style=" width:65%;" align="left"> <asp:Label ID="lblAssetHolder" runat="server" Text="-"></asp:Label></td>
        </tr>--%>
        </table>
        </td>
        </tr>
         <tr valign="top">
        <td style="padding-top:10px;" align="left">
        <b>Depreciated value of the asset</b>
            <asp:CheckBox ID="chkDepr" runat="server" />
         <table style="border:1px solid gray; width:95%;" cellpadding="0" cellspacing="0">
         <tr valign="top">
         <td style="border-right:1px solid gray;border-bottom:1px solid gray;width:20%;" align="left">Purchase value[INR]</td>
         <td style="border-right:1px solid gray;border-bottom:1px solid gray;width:10%;" align="left">Period[Days]</td>
         <td style="border-right:1px solid gray;border-bottom:1px solid gray;width:10%;" align="left">Rate[%]</td>
         <td style="border-right:1px solid gray;border-bottom:1px solid gray;width:10%;" align="left">Rate[%] chargeable</td>
         <td style="border-right:1px solid gray;border-bottom:1px solid gray;width:10%;" align="left">No of Depr.</td>
         <td style="border-right:1px solid gray;border-bottom:1px solid gray;width:25%;" align="left">Depreciable value</td>
         <td style="border-bottom:1px solid gray;width:20%;" align="left">Current value</td>
         </tr>
         <tr valign="top">
         <td style="border-right:1px solid gray;width:20%;" align="left"><asp:Label ID="lblDeprPurchasevalue" runat="server" Text="0.00"></asp:Label></td>
         <td style="border-right:1px solid gray;width:10%;" align="left"><asp:Label ID="lblDeprPeriod" runat="server" Text="0"></asp:Label></td>
         <td style="border-right:1px solid gray;width:10%;" align="left"><asp:Label ID="lblDeprRate" runat="server" Text="0.00"></asp:Label></td>
         <td style="border-right:1px solid gray;width:10%;" align="left"><asp:Label ID="lblDeprRteChrg" runat="server" Text="0.00"></asp:Label></td>
         <td style="border-right:1px solid gray;width:10%;" align="left"><asp:Label ID="lblNoOfDepr" runat="server" Text="0.00"></asp:Label></td>
         <td style="border-right:1px solid gray;width:25%;" align="left"><asp:Label ID="lblDeprValue" runat="server" Text="0.00"></asp:Label></td>
         <td style="width:20%;" align="left"><asp:Label ID="lblDeprCurrentvalue" runat="server" Text="0.00"></asp:Label></td>
         </tr>
        </table>
        </td>
        </tr>
         <tr valign="top">
        <td style="padding-top:10px;" align="left">
        <b>Item Transaction Detail</b>
            <asp:CheckBox ID="chkTransaction" runat="server" />
         <asp:GridView ID="grvTransaction" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                 ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="20" Width="100%" 
               
                 PagerSettings-Mode="NextPreviousFirstLast" PagerSettings-NextPageText="Next"
                  PagerSettings-PreviousPageText="Previous" 
               PagerSettings-FirstPageText="First" PagerSettings-LastPageText="Last" PagerStyle-BorderStyle="NotSet">
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    
                                    <asp:BoundField DataField="trnsType" HeaderText="Transaction" 
                                        SortExpression="trnsType">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   
                                    <asp:BoundField DataField="Date" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}"
                                        SortExpression="Date">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   
                                    <asp:BoundField DataField="status" HeaderText="Available At" 
                                        SortExpression="status" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>  
                                     <asp:BoundField DataField="Description" HeaderText="Description" 
                                        SortExpression="Description" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>    
                                </Columns>
                                <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" Font-Bold="True" ForeColor="White" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                            </asp:GridView> 
        </td>
        </tr>
        <tr valign="top">
        <td style="padding-top:10px;" align="left">
             <table style="border:1px solid gray; width:95%;" cellpadding="0" cellspacing="0"> 
        <tr valign="top">
         <td style="border-right:1px solid gray;border-bottom:1px solid gray; width:20%;" align="left">Description</td>
        <td style="border-bottom:1px solid gray; width:75%;" align="left"> <asp:Label ID="lblDesc" runat="server" Text="-"></asp:Label></td>
        </tr>
         <tr valign="top">
         <td style="border-right:1px solid gray; width:20%;" align="left">Narration</td>
        <td style=" width:75%;" align="left"> <asp:Label ID="lblNarration" runat="server" Text="-"></asp:Label></td>
        </tr>
        </table>
        </td>
        </tr>
        </table>
         <asp:HiddenField ID="hdnBarcode" runat="server" />
          <asp:HiddenField ID="hdnCurrentId" runat="server" />
        </asp:View>
    </asp:MultiView>
    <SM:SMSMAIL ID="SmsMailApi" runat="server" />

             <asp:Button ID="Button4" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender1" BackgroundCssClass="modalBackground" runat="server" TargetControlID="Button4" PopupControlID="pnlMessage"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlMessage" runat="server" 
 style="padding:5px 5px 5px 5px; background-color:#90A9F1;border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:10px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton5" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose_Click" /></div>
    
    <asp:Panel ID="Panel1" runat="server">
     <table style=" width:90%;" cellpadding="0" cellspacing="0">
  
    <tr valign="top">
    <td style=" font-family:Microsoft Sans Serif; padding:10px;" align="left">
             <table>
       <tr>
       <td><img runat="server" id="imgInfo" src="../icon/ams-info.png" alt="" /> </td>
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
<asp:ModalPopupExtender ID="ModalPopupExtender2" BackgroundCssClass="modalBackground" runat="server" TargetControlID="Button5" PopupControlID="pnlComplain"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlComplain" runat="server" 
 style=" padding:15px 5px 5px 5px; background-color:#90A9F1; border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:12px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose2_Click" /></div>
   
    <asp:Panel ID="Panel8" runat="server">
     <table style=" width:90%;" cellpadding="0" cellspacing="0">
    
 <tr valign="top">
     <td class="td1" align="left">Barcode</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
       <asp:TextBox ID="txtBrcd" runat="server" Width="90%" Enabled="false" Font-Bold="true"></asp:TextBox>
       <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtBrcd" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
         </td>
        
    </tr>
    <tr valign="top">
     <td class="td1" align="left">Asset</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
       <asp:TextBox ID="txtasst" runat="server" Width="90%" Font-Bold="true"></asp:TextBox>
       <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtasst" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
         </td>
        
    </tr>
     <tr valign="top">
     <td class="td1" align="left">Mail To</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtTo" runat="server" Width="90%" TextMode="MultiLine" Height="40px" Enabled="false"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtTo" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
<asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtTo" ErrorMessage="*" 
                                     ValidationExpression="^((\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*)\s*[,]{0,1}\s*)+$" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>
         </td>
        
    </tr>

    <tr valign="top">
     <td class="td1" align="left">CC </td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtCC" runat="server" Width="90%" Enabled="false"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="txtCC" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
         </td>
         
    </tr>
    <tr valign="top">
     <td class="td1" align="left">Mobile No</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtMobile" runat="server" Width="210px" Enabled="false"
         ></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtMobile" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
<asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtMobile" ErrorMessage="*" 
                                     ValidationExpression="(([ \n]*[0-9]){10}[ \n]*,)*([ \n]*[0-9]){10}" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>
         </td>
         
    </tr>
    
    <tr valign="top">
     <td class="td1" align="left">Complaint</td>
        <td  class="td2" align="left"></td>
         <td class="td3" align="left">
        <asp:TextBox ID="txtRequest" runat="server" 
        TextMode="MultiLine" Width="90%" Height="100px"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtRequest" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
         </td>
        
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
    <tr>
     <td class="td1" align="left">&nbsp;</td>
        <td  class="td2" align="left">&nbsp;</td>
         <td class="td3" align="left">
             <asp:Button ID="btnSend" runat="server" Text="Send" Width="100px"  ValidationGroup="a"
                 onclick="btnSend_Click" />
             &nbsp;&nbsp;&nbsp;
                 <asp:Button ID="btnback" runat="server" Text="Back" Width="100px" 
                 onclick="btnback_Click" />   
                  <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1" DynamicLayout="true">
    <ProgressTemplate >
        <div class="overlay"> 
        <img src="../images/wait.gif" alt="" width="100px" height="90px" />
    </div>
    </ProgressTemplate>
</asp:UpdateProgress> 
         </td>
         
    </tr>
     <tr>
     <td class="td1" align="left">&nbsp;</td>
        <td  class="td2" align="left">&nbsp;</td>
         <td class="td3" align="left">
         
           <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
         </td>
         
    </tr>
    </table>
    </asp:Panel>

</asp:Panel>
</ContentTemplate>
    </asp:UpdatePanel>

</asp:Content>

