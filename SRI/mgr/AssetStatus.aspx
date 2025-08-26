<%@ page title="" language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_AssetStatus, App_Web_h5it1foa" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
     .brcd{ text-align:center; font-size:15px; font-weight:bold; width:120px; height:20px;}
     .hidenColumn{ display:none;}
    .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;}
.td1{ width:35%;}
.td2{ width:1%;}
.td3{ width:64%; padding-top:1px;}
.pnl{ margin-top:10px; margin-left:5px; padding:10px;}
.pnl2{ padding:5px;}
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MANAGEMENT</a></span>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Status Review</span>

</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="RightPart" Runat="Server">
 <asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>
      <table style=" font-size:11px; width:100%;" cellpadding="0" cellspacing="0">
      <tr valign="top">
      <td colspan="2" align="left" style=" padding-top:5px; padding-left:40px;" >
       <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
     
      </td>
      </tr>
      <tr valign="top">
      <td style="padding-left:20px; width:30%" align="left">
      <table style=" width:100%;" cellpadding="0" cellspacing="0">
      <tr>
<td class="td1" align="left">Scan a Barcode</td>
  <td class="td2" align="left"></td>
<td class="td3" align="left" style=" padding-top:5px;">
    <asp:TextBox ID="txtBarcode" runat="server" CssClass="brcd"></asp:TextBox>&nbsp;
    <asp:Button ID="btnView" runat="server" Text="View" onclick="btnView_Click" />
 </td>
 </tr>
 <tr>
 <td class="td1" align="left">Packet No</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
       <asp:TextBox ID="txtPacketNo" runat="server" Width="90%" Font-Size="11px" ReadOnly="true"></asp:TextBox></td>
 </tr>
  <tr>
 <td class="td1" align="left">Asset Name</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
       <asp:TextBox ID="txtAssetName" runat="server" ReadOnly="true" TextMode="MultiLine" Height="50px" Width="90%" Font-Size="11px"></asp:TextBox></td>
 </tr>
  <tr>
 <td class="td1" align="left">Description</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
       <asp:TextBox ID="txtDescription" runat="server" ReadOnly="true" TextMode="MultiLine" Height="50px" Width="90%" Font-Size="11px"></asp:TextBox></td>
 </tr>
  <tr>
 <td class="td1" align="left">Available At</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
       <asp:TextBox ID="txtAvailableAt" runat="server" ReadOnly="true" Width="90%" Font-Size="11px"></asp:TextBox></td>
 </tr>
   <tr>
 <td class="td1" align="left">Indenter</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
       <asp:TextBox ID="txtIndenter" runat="server" TextMode="MultiLine" Height="50px" ReadOnly="true" Width="90%" Font-Size="11px"></asp:TextBox></td>
 </tr>
  <tr>
 <td class="td1" align="left">Asset Type</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
       <asp:TextBox ID="txtAssetType" runat="server" ReadOnly="true" Width="90%" Font-Size="11px"></asp:TextBox></td>
 </tr>
  <tr>
 <td class="td1" align="left">Base Value</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
       <asp:TextBox ID="txtBaseValue" runat="server" ReadOnly="true" Width="90%" Font-Size="11px"></asp:TextBox></td>
 </tr>
  <tr>
 <td class="td1" align="left">Depreciate Value</td>
  <td class="td2" align="left"></td>
   <td class="td3" align="left">
      
       <asp:TextBox ID="txtDepriciatePerc" runat="server" Width="60%" Font-Size="11px" ReadOnly="true"></asp:TextBox>
       <asp:TextBox ID="txtDepreciateAmt" runat="server" Width="25%" Font-Size="11px" ReadOnly="true"></asp:TextBox>
       </td>
 </tr>
   <tr>
 <td class="td1" align="left">Warranty Period</td>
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
      <td style=" width:70%" align="left">
<asp:GridView ID="grvBarcodeDetail" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="20" Width="100%"  
                onpageindexchanging="grvBarcodeDetail_PageIndexChanging" 
                 PagerSettings-Mode="NextPreviousFirstLast" PagerSettings-NextPageText="Next"
                  PagerSettings-PreviousPageText="Previous" 
               PagerSettings-FirstPageText="First" PagerSettings-LastPageText="Last" 
              PagerStyle-BorderStyle="NotSet" 
            >
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns> 
                                 <asp:BoundField DataField="trnsType" HeaderText="Transaction Name" 
                                        SortExpression="trnsType">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="Date" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}"
                                        ReadOnly="True" SortExpression="Date">
                                           <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField> 
                                        
                                   
                                    <asp:BoundField DataField="status" HeaderText="status" 
                                        SortExpression="status">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="Description" HeaderText="Description"  NullDisplayText="-"
                                   
                                        SortExpression="Description">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                  
                                   
                                </Columns>
                                <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" ForeColor="White" Font-Bold="True" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                                 <EmptyDataTemplate>
                   
                    <table style="width:100%;" cellpadding="0" cellspacing="0">
                 <tr style=" background-color:#CC5F9F; color:White;" valign="top">
                       <td style="width:25%;" align="left">Transaction Name</td>
                        <td style="width:10%;" align="left">Date</td>
                        <td style="width:15%;" align="left">Status</td>
                        <td style="width:50%;" align="left">Description</td>      
                             </tr>
                </table>
                   </EmptyDataTemplate>
                            </asp:GridView>
      </td>
      </tr>
      </table>
  
    </ContentTemplate>
    <Triggers>
    <asp:PostBackTrigger ControlID="btnView" />
    
    </Triggers>
    </asp:UpdatePanel>
</asp:Content>

