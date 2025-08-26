<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_ComplainHub, App_Web_xrfagct4" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>
<%@ Register TagPrefix="SM" Namespace="SM" 
 Assembly="App_Web_sm_smsmailapi.ascx.cdcab7d2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
 <style type="text/css">
    .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;}
.td1{ width:148px; padding-top:2px;}
.td2{ width:2px;}
.td3{ width:300px; padding-top:2px;}
.pnl{ margin-top:10px; margin-left:5px; padding:10px;}
.pnl2{ padding:15px;}
   .pnlPrint{ margin-top:100px; border:1px solid gray; text-align:left;}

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
<span class="lnk2"><a href="#">MAINTENANCE</a></span>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Quick Search</span>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
 <asp:UpdatePanel ID="UpdatePanel2" runat="server">
    <ContentTemplate>
     <ul class="action">
      <li class="liRightBrd">
     <asp:LinkButton Visible="false" ID="lnkRangePrint" runat="server" CssClass="lnk" onclick="lnkRangePrint_Click" ToolTip="Range Print" ForeColor="Wheat">Range Print</asp:LinkButton>
            </li>
            <li>&nbsp;&nbsp;&nbsp;&nbsp;</li>
<li class="liRightBrd"><asp:ImageButton ID="lnkPrint" runat="server" ToolTip="Print"
            ImageUrl="~/images/print2.png" CssClass="fnt" onclick="lnkPrint_Click" /></li>
             <li class="liRightBrd"><asp:ImageButton ID="lnkUndo" runat="server" ToolTip="Back"
            ImageUrl="~/images/back.png" CssClass="fnt" onclick="lnkUndo_Click" /></li>
   <%--<li class="liRightBrd"><asp:ImageButton ID="lnkView" runat="server" ToolTip="View"
            ImageUrl="~/images/view.png" CssClass="fnt" onclick="lnkView_Click" /></li>
   --%>
</ul>
    </ContentTemplate>
     <Triggers>
      
      <asp:PostBackTrigger ControlID="lnkUndo" />
      <asp:PostBackTrigger ControlID="lnkPrint" />
      <asp:PostBackTrigger ControlID="lnkRangePrint" />
     </Triggers>
    </asp:UpdatePanel>

</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="RightPart" Runat="Server">
 <asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>
      
     <asp:MultiView ID="MultiView1" runat="server">
         <asp:View ID="View1" runat="server">
             <table style=" font-size:12px; width:100%;" cellpadding="0" cellspacing="0">
      <tr valign="top">
      <td colspan="2" align="left" style=" padding-left:40px; padding-top:10px;" >
      <asp:Label ID="lblSearchErrorMessage" runat="server" Text=""></asp:Label>
     
      </td>
      </tr>
      <tr valign="top">
      <td style="padding-left:20px; width:35%" align="left">
      <table style=" width:100%;" cellpadding="0" cellspacing="0">
      <tr>
     
      <td colspan="3" align="left" style=" font-size:15px; color:Maroon;"><u><b>Search Criteria :</b></u></td>
      </tr>
      
      <tr>
<td class="td1" align="left">Barcode</td>
  <td class="td2" align="left"></td>
<td class="td3" align="left" style=" padding-top:5px;">
    <asp:TextBox ID="txtBarcode" runat="server" Width="90%" TabIndex="1"></asp:TextBox>&nbsp;
 </td>
 </tr>
  <tr><td colspan="3" style=" height:10px;">&nbsp;</td></tr>
 <tr>
 <td class="td1" align="left">Asset Group</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
     <asp:DropDownList ID="ddlAssetGroup" runat="server" DataTextField="agrp_name" DataValueField="agrp_id" 
                      AppendDataBoundItems="true" Height="20px" Width="90%" 
                       AutoPostBack="true" TabIndex="2"
        onselectedindexchanged="ddlAssetGroup_SelectedIndexChanged">
                  </asp:DropDownList>

   </td>
 </tr>
  <tr>
 <td class="td1" align="left">Asset Name</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
       <asp:DropDownList ID="ddlAsset" runat="server" DataTextField="asst_name"
  DataValueField="asst_id" TabIndex="3"
                      AppendDataBoundItems="true" Height="20px" Width="90%">
                  </asp:DropDownList>
   </td>
 </tr>
 <tr><td colspan="3" style=" height:10px;">&nbsp;</td></tr>
   <tr>
 <td class="td1" align="left">Indenter</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
   
   <asp:DropDownList ID="ddlIndenter" runat="server" DataTextField="user_name" DataValueField="user_id" 
                      AppendDataBoundItems="true" Height="20px" Width="90%" TabIndex="4">
                  </asp:DropDownList>
  </td>
 </tr>
  <tr>
 <td class="td1" align="left">Installation Place</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
      <asp:DropDownList ID="ddlInstallPlace" runat="server" DataTextField="cbn_number" DataValueField="cbn_id"
                      AppendDataBoundItems="true" Height="20px" Width="90%" TabIndex="7">
                  </asp:DropDownList>
      
   </td>
 </tr>
 <tr><td colspan="3" style=" height:10px;">&nbsp;</td></tr>
  <tr>
 <td class="td1" align="left">Order No</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
       <asp:TextBox ID="txtOrderNo" runat="server"  Width="100%"  TabIndex="5"></asp:TextBox></td>
 </tr>
  <tr>
 <td class="td1" align="left">Invoice No</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
       <asp:TextBox ID="txtInvoiceNo" runat="server"  Width="100%" TabIndex="6"></asp:TextBox></td>
 </tr>
  
   <tr><td colspan="3" style=" height:10px;">&nbsp;</td></tr>
 <tr>
<td class="td1" align="left">&nbsp;</td>
  <td class="td2" align="left">&nbsp;</td>
   <td class="td3" align="left">
    <asp:Button ID="btnSearch" runat="server" Text="Search" onclick="btnSearch_Click" TabIndex="8" />
        <asp:Button ID="btnrefresh" runat="server" Text="Refresh" onclick="btnrefresh_Click" TabIndex="9" />

</td>
 </tr>
        </table>
      </td>
      <td style=" padding-left:20px;  padding-top:10px; width:65%; height:500px;" align="left">
      <div style=" width:100%;height:100%; overflow:auto;">
     
<asp:GridView ID="grvBarcodeList" runat="server" AllowPaging="True"  ShowFooter="true"
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="15" Width="90%"  
                onpageindexchanging="grvBarcodeList_PageIndexChanging" 
                 onrowdeleting="grvBarcodeList_RowDeleting"
                  onrowediting="grvBarcodeList_RowEditing"
            >
             <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />
               
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns> 
                                 <asp:TemplateField HeaderText="Barcode">
                                     <ItemTemplate>                            
                                     <asp:LinkButton ID="lblbarcode" runat="server" CommandName="edit"  Text='<%# Bind("asst_brcd") %>'
                                       />  
                                    </ItemTemplate>
                                     <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:TemplateField>
                               
                                     <asp:BoundField DataField="asst_name" HeaderText="Asset Name"  ReadOnly="true"
                                        SortExpression="asst_name">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="ASST_INST_INDER_NAME" HeaderText="Indenter" ReadOnly="true"
                                        SortExpression="ASST_INST_INDER_NAME">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="ASST_INST_PLACE_NAME" HeaderText="Installation Place" ReadOnly="true"
                                        SortExpression="ASST_INST_PLACE_NAME">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                              <asp:TemplateField>
                                     <ItemTemplate>
                                     
                                         <asp:Button ID="btncomplain" runat="server" Text="Complain"
                                          Font-Size="11px" CommandName="delete" />
                                   
                                  
                                    </ItemTemplate>
                                     <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:TemplateField>

                                   
                                </Columns>
                                <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" ForeColor="White" Font-Bold="True" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                                 <EmptyDataTemplate>
                                  <table style="width:100%;" cellpadding="0" cellspacing="0">
                
                             <tr valign="top">
                             <td style=" width:50px;">&nbsp;</td>
                             <td style=" color:Red; text-align:left; padding-top:50px;font-size:14px;">
                              &nbsp;
                              </td>
                              </tr>
                </table>

                   </EmptyDataTemplate>
                            </asp:GridView>
  </div>
      </td>
      </tr>
      </table>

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
         <tr valign="top">
         <td style=" width:100px;" align="right">Packet No :</td>
          <td style="padding-left:3px; width:100px;" align="left"> <asp:Label ID="lblPacket" runat="server" Text="0"></asp:Label></td>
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
         <asp:GridView ID="GrvSubAsset" runat="server" AllowPaging="true"
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                 ForeColor="#333333" 
                                GridLines="None"  
                                Width="95%"  PageSize="20"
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
             <asp:GridView ID="grvFreeAsset" runat="server" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                 ForeColor="#333333" 
                                GridLines="None"  
                                Width="100%" 
               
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
         <asp:GridView ID="grvTransaction" runat="server" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                 ForeColor="#333333" 
                                GridLines="None"  
                                 Width="100%" 
               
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
         <asp:View ID="View3" runat="server">
         <asp:Panel ID="pnlPrintSetup" runat="server" BackColor="White" CssClass="pnlPrint"
         style="border:1px solid E2A7A0;-moz-border-radius:4px;
         -webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px;
          font-size:10px; width:300px;">
        <div style=" float:right; width:30px;">
    <asp:ImageButton ID="btnPrintPopupClose" runat="server" ImageUrl="~/images/close.png" OnClick="btnPrintPopupClose_Click" /></div>
    <table id="Table1" runat="server" width="100%" style="border:Solid 1px #667989;" cellpadding="0" cellspacing="0">
    <tr style="background-color:#667989">
<td style=" padding-left:10px; height:2%; color:White; font-weight:bold; font-size:larger" align="center">Date Range</td>
</tr>
<tr>
<td style=" padding-left:10px; padding-top:10px;">
     <asp:TextBox ID="txtFromDate" runat="server" Width="80px" Font-Size="11px"></asp:TextBox>
                <asp:Image ID="Image1" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="14px"/>
             <asp:CalendarExtender ID="txtFromDate_CalendarExtender" runat="server" 
              PopupButtonID="Image1" TargetControlID="txtFromDate" Format="dd/MM/yyyy">
        </asp:CalendarExtender> 
             
                                                &nbsp;&nbsp;&nbsp;to &nbsp;&nbsp;&nbsp;
           <asp:TextBox ID="txtToDate" runat="server" Width="80px" Font-Size="11px"></asp:TextBox>
                <asp:Image ID="Image2" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="14px"/>  
     
         <asp:CalendarExtender ID="CalendarExtender1" runat="server" 
                 PopupButtonID="Image2" TargetControlID="txtToDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
          
          
</td>
</tr>
<tr>
<td style=" padding-left:10px; height:5px;">&nbsp;
</td>
</tr>
<tr>
<td align="left" style="padding-left:10px;">
  <asp:Button ID="btnRangeprint" CommandName="Save" runat="server" Text="Print" onclick="btnRangeprint_Click"/>
</td>
</tr>
<tr>
<td style=" padding-left:10px; height:5px;">&nbsp;
</td>
</tr>
    </table>
        </asp:Panel>
        
         </asp:View>
         
         <asp:View ID="View4" runat="server">
          <table style=" font-size:11px; width:100%;" cellpadding="0" cellspacing="0">
      <tr valign="top">
     
      <td style="padding-left:20px; width:60%" align="left">
 <table style=" width:100%;" cellpadding="1" cellspacing="0">  
   
   <tr>
     <td style=" width:40px;" align="left">&nbsp;</td>
       
         <td colspan="2" align="left">
             <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
         </td>
         
    </tr>
     <tr valign="top">
     <td style=" padding-left:10px; width:40px;" align="left">Mail To</td>
       
         <td  colspan="2" align="left">
        <asp:TextBox ID="txtSendTo" runat="server" Width="300px" TextMode="MultiLine" Height="20px" Enabled="false"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtSendTo" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
<asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtSendTo" ErrorMessage="*121" 
                                     ValidationExpression="^((\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*)\s*[,]{0,1}\s*)+$" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>
         </td>
        
    </tr>
  
    <tr valign="top">
     <td style=" padding-left:10px; width:40px;" align="left">CC </td>
       
         <td colspan="2" align="left">
        <asp:TextBox ID="txtCC2" runat="server" Width="300px" Enabled="false"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtCC2" 
                  ErrorMessage="Required" ValidationGroup="a">
  </asp:RequiredFieldValidator>
         </td>
        
    </tr>
     <tr valign="top">
     <td style=" padding-left:10px; width:40px;" align="left">Mobile No</td>
      
         <td colspan="2" align="left">
        <asp:TextBox ID="txtMobile" runat="server" Width="300px" Enabled="false"
         ></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtMobile" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
<asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtMobile" ErrorMessage="*" 
                                     ValidationExpression="(([ \n]*[0-9]){10}[ \n]*,)*([ \n]*[0-9]){10}" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>
         </td>
        
    </tr>
     
    <tr valign="top">
     <td style=" padding-left:10px; width:40px;" align="left">Complain</td>
        
         <td colspan="2" align="left">
        <asp:TextBox ID="txtComplainNarration" runat="server"
        TextMode="MultiLine" Width="300px" Height="100px"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtComplainNarration" 
                  ErrorMessage="Required" ValidationGroup="a"></asp:RequiredFieldValidator>
         </td>
        
    </tr>
    <tr>
     <td style=" width:40px;" align="left">&nbsp;</td>
       
         <td colspan="2" align="left">
         <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtComplainNarration" ErrorMessage="Maximum 500 characters allowed." 
                                     ValidationExpression="^[\s\S]{1,500}$" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>

         </td>
        
    </tr>
    <tr>
     <td style=" width:40px;"  align="left">&nbsp;</td>
       
         <td colspan="2" align="left">
             <asp:Button ID="btnComplainSend" runat="server" Text="Send" Width="100px"  ValidationGroup="a"
                 onclick="btnComplainSend_Click" />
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
    </table>
      </td>
       <td style="padding-top:20px; width:40%" align="left">
      <table style=" width:100%;" cellpadding="0" cellspacing="0">
          
      <tr>
      <td class="td1" align="left">Barcode</td>
  <td class="td2" align="left"></td>
<td class="td3" align="left" style=" padding-top:5px;">
    <asp:TextBox ID="txtBarcodeForMail" runat="server" ReadOnly="true" Width="90%" Font-Size="11px"></asp:TextBox>
   
 </td>
 </tr>

  <tr>
 <td class="td1" align="left">Asset Name</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left" style=" padding-top:5px;">
       <asp:TextBox ID="txtAssetName" runat="server"
        TextMode="MultiLine" Height="50px" Width="90%" Font-Size="11px"></asp:TextBox></td>
 </tr>
  <tr>
 <td class="td1" align="left">Brand Name</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
       <asp:TextBox ID="txtBrandName" runat="server" ReadOnly="true" Width="90%" Font-Size="11px"></asp:TextBox></td>
 </tr>
  <tr>
 <td class="td1" align="left">Available At</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
       <asp:TextBox ID="txtAvailableAt" runat="server" ReadOnly="true" Width="90%" Font-Size="11px"></asp:TextBox></td>
 </tr>
  <tr>
 <td class="td1" align="left">Asset Type</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
       <asp:TextBox ID="txtAssetType" runat="server" ReadOnly="true" Width="90%" Font-Size="11px"></asp:TextBox></td>
 </tr>
   <tr>
 <td class="td1" align="left">Warranty Upto</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
       <asp:TextBox ID="txtWarranty" runat="server" Width="90%" Font-Size="11px" ReadOnly="true"></asp:TextBox></td>
 </tr>
    <tr>
 <td class="td1" align="left">Service Provider</td>
  <td class="td2" align="left">:</td>
   <td class="td3" align="left">
       <asp:TextBox ID="txtServiceProvider" runat="server" ReadOnly="true" TextMode="MultiLine" Width="90%" Height="50px" Font-Size="11px"></asp:TextBox>

   </td>
 </tr>
      </table>
      </td>
      </tr>
      </table>
         </asp:View>
    </asp:MultiView>
 <SM:SMSMAIL ID="SmsMailApi" runat="server" />
        
         <asp:Button ID="Button4" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender2" runat="server" TargetControlID="Button4" PopupControlID="pnlMessage"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlMessage" runat="server" 
 style="padding:10px 5px 5px 5px; background-color:#90A9F1;border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:10px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton5" runat="server" ImageUrl="~/images/close.png" OnClick="btnPrintPopupClose_Click" /></div>
   
   <asp:Panel ID="Panel3" runat="server">
     <table style=" width:90%;" cellpadding="0" cellspacing="0">
  
    <tr valign="top">
     <td style=" font-family:Microsoft Sans Serif; padding:10px;" align="left">
       
             <table>
       <tr>
       <td></td>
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
      <asp:PostBackTrigger ControlID="btnRangeprint" />
      <asp:PostBackTrigger ControlID="grvBarcodeList" />
     </Triggers>
    </asp:UpdatePanel>
  
</asp:Content>

