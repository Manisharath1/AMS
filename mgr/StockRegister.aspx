<%@ page language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_StockRegister, App_Web_yth34hfv" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
    .hidenColumn{ display:none;}
    .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;}
    .td4{ width:100px; padding-top:2px;}
.td1{ width:148px; padding-top:2px;}
.td2{ width:2px;}
.td3{ width:300px; padding-top:2px;}
.pnl{ margin-top:10px; margin-left:5px; padding:1px;}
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
<span class="lnk2"><a href="Default.aspx">MANAGEMENT</a></span>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Stock Register</span>

</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">

<asp:UpdatePanel ID="UpdatePanel2" runat="server">
    <ContentTemplate>
     <ul class="action">
	 <li class="liRightBrd"><asp:ImageButton ID="lnkPrint" runat="server" ToolTip="Print"
            ImageUrl="~/images/print2.png" CssClass="fnt" onclick="lnkPrint_Click" /></li>
             <li class="liRightBrd"><asp:ImageButton ID="lnkUndo" runat="server" ToolTip="Back"
            ImageUrl="~/images/back.png" CssClass="fnt" onclick="lnkUndo_Click" /></li>
   <li class="liRightBrd"><asp:ImageButton ID="lnkView" runat="server" ToolTip="View"
            ImageUrl="~/images/view.png" CssClass="fnt" onclick="lnkView_Click" /></li>
   
</ul>
    </ContentTemplate>
     <Triggers>
      <asp:PostBackTrigger ControlID="lnkPrint" />
        <asp:PostBackTrigger ControlID="lnkUndo" />
         <asp:PostBackTrigger ControlID="lnkView" />
     </Triggers>
    </asp:UpdatePanel>
</asp:Content>
<asp:Content ID="Content6" ContentPlaceHolderID="RightPart" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>
     <asp:MultiView ID="MultiView1" runat="server">
     <asp:View ID="View1" runat="server">
      <div style=" width:100%; height:40px;">
    <div style=" padding:5px; width:80%; float:left; text-align:left; ">
    <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
     
                            
    </div>
    <div style=" width:20%; float:right; ">
    <table>
    <tr>
    <td style=" padding-bottom:3px;"><asp:Label ID="lblPageNumber" runat="server" Text="-" Font-Bold="true" ForeColor="Black"></asp:Label></td>
    <td style=" padding-top:3px;"> <asp:ImageButton ID="btnprev" runat="server" OnClick="btnprev_Click"  /></td>
    <td style=" padding-top:3px;"> <asp:ImageButton ID="btnnext" runat="server" OnClick="btnnext_Click" /></td>
    </tr>
    </table>
      </div>                                
    </div>

  <table style=" width:90%; margin-top:0px;" cellpadding="0" cellspacing="0">
   <tr valign="top">
        <td class="td1" align="left">
            <asp:LinkButton ID="lnkDetail" runat="server" onclick="lnkDetail_Click">Group View</asp:LinkButton>
           
            </td>
       <td colspan="3" align="right">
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
  </table>
           <div style=" width:100%; min-height:500px; overflow:auto; border:solid 1px green; float:left; margin-top:5px;">
          <asp:GridView ID="GrvStock" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                 ForeColor="#333333"  Font-Size="11px" DataKeyNames="asst_id" 
                                GridLines="None"  
                                 PageSize="20" Width="100%"  
                onrowdatabound="GrvStock_RowDataBound"                  
                onpageindexchanging="GrvStock_PageIndexChanging" 
                onrowcommand="GrvStock_RowCommand">
                <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                   
                                    <asp:BoundField DataField="ASST_NAME" HeaderText="Asset" 
                                        SortExpression="ASST_NAME">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="STK" HeaderText="Total Stock" 
                                        SortExpression="STK">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                   
                                    
                                    <asp:BoundField DataField="DMG" HeaderText="Damage" 
                                        SortExpression="DMG">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="STKLESS" HeaderText="Stock Less" 
                                        SortExpression="STKLESS" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                   
                                     <asp:BoundField DataField="BAL" HeaderText="Balance" 
                                        SortExpression="BAL" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                   
                                     <asp:BoundField DataField="BaseValue" HeaderText="Base Value" 
                                        SortExpression="BaseValue" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                      <asp:BoundField DataField="asst_id" HeaderText="id" ItemStyle-CssClass="hidenColumn"
                                        SortExpression="asst_id" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="Center" Width="1px" CssClass="hidenColumn" />
                                        <ItemStyle HorizontalAlign="Center" Width="1px" />
                                    </asp:BoundField>
                                     <asp:ButtonField ButtonType="Link" CommandName="show" 
                                        HeaderStyle-HorizontalAlign="Center" Text="Asset Detail">
                                       <HeaderStyle HorizontalAlign="Center" />
                                       <ControlStyle Font-Underline="True" ForeColor="#3333CC" />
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
           
          </div>
           <table style=" font-size:11px; width:90%; margin-top:0px;" cellpadding="0" cellspacing="0">
           <tr>
           <td class="td4" align="left">Total Stock</td>
           <td class="td2" align="left">:</td>
           <td align="left">
               <asp:Label ID="lbltotStock" runat="server" Text="0" Font-Size="13px" Font-Bold="true" ForeColor="DarkBlue"></asp:Label></td>
          
            <td class="td4" align="left">Total Damage</td>
           <td class="td2" align="left">:</td>
           <td align="left">
               <asp:Label ID="lbltotDamage" runat="server" Text="0" Font-Size="13px" Font-Bold="true" ForeColor="DarkBlue"></asp:Label></td>
           <td class="td4" align="left">Total Stock Less</td>
           <td class="td2" align="left">:</td>
           <td align="left">
               <asp:Label ID="lbltotStockLess" runat="server" Text="0" Font-Size="13px" Font-Bold="true" ForeColor="DarkBlue"></asp:Label></td>
           <td class="td4" align="left">Balance</td>
           <td class="td2" align="left">:</td>
           <td align="left">
               <asp:Label ID="lbltotBalance" runat="server" Text="0" Font-Size="13px" Font-Bold="true" ForeColor="DarkBlue"></asp:Label></td>
          
           </tr>
            <tr>
           <td class="td4" align="left">Total Basevalue</td>
           <td class="td2" align="left">:</td>
           <td class="td3" align="left" colspan="10">
               <asp:Label ID="lbltotBasevalue" runat="server" Text="0" Font-Size="13px" Font-Bold="true" ForeColor="DarkBlue"></asp:Label></td>
           <td>&nbsp;</td>
           </tr>
           </table>
     </asp:View>
         <asp:View ID="View2" runat="server">
          <table style=" width:90%; margin-top:0px;" cellpadding="0" cellspacing="0">
           <tr>
        <td class="td1" align="left" style=" padding-top:10px;padding-bottom:10px;">
            <asp:LinkButton ID="lnkBack" runat="server" onclick="lnkBack_Click">Back</asp:LinkButton></td>
       <td colspan="3" align="right">
        <table>
    <tr>
    <td style=" padding-bottom:3px;"><asp:Label ID="lblGroupPageNumber" runat="server" Text="-" Font-Bold="true" ForeColor="Black"></asp:Label></td>
    <td style=" padding-top:3px;"> <asp:ImageButton ID="btnprev2" runat="server" OnClick="btnprev_Click"  /></td>
    <td style=" padding-top:3px;"> <asp:ImageButton ID="btnnext2" runat="server" OnClick="btnnext_Click" /></td>
    </tr>
    </table>
       </td>
       </tr>
          </table>
         <asp:GridView ID="grvGroup" runat="server" PageSize="20"
                            CellPadding="4"  ForeColor="#333333"  Font-Size="11px"
                                GridLines="None" 
                                               Width="100%"  AutoGenerateColumns="False" 
                                               
                                               onpageindexchanging="grvGroup_PageIndexChanging"
                                               onrowdatabound="grvGroup_RowDataBound"
                                                  AllowPaging="True">
                                                  <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />
                                                  <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                              <Columns>
                                               <asp:BoundField DataField="ASST_ENTR_DATE"
                                                HeaderText="Date" 
                                        SortExpression="ASST_ENTR_DATE">
                                        <HeaderStyle HorizontalAlign="left" Width="20%" />
                                        <ItemStyle HorizontalAlign="left" Width="20%" />
                                    </asp:BoundField>
                                    
                                     <asp:BoundField DataField="ASST_NAME" HeaderText="Asset" 
                                        SortExpression="ASST_NAME">
                                        <HeaderStyle HorizontalAlign="left" Width="55%"/>
                                        <ItemStyle HorizontalAlign="left" Width="55%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="QTY" HeaderText="Qty" 
                                        SortExpression="QTY">
                                        <HeaderStyle HorizontalAlign="Center" Width="10%"/>
                                        <ItemStyle HorizontalAlign="Center" Width="10%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="AMT" HeaderText="Amount" 
                                        SortExpression="AMT">
                                        <HeaderStyle HorizontalAlign="Center" Width="15%" />
                                        <ItemStyle HorizontalAlign="Center" Width="15%" />
                                    </asp:BoundField>
                                              </Columns>
                                               <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" Font-Bold="True" ForeColor="White" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                                              </asp:GridView>
         
         </asp:View>
         <asp:View ID="View3" runat="server">
           <table style=" width:90%; margin-top:50px;" cellpadding="0" cellspacing="0">
        <tr>
        <td>
          <asp:Panel ID="Panel3" runat="server" Width="600px" Height="30px" BorderColor="Green" BorderWidth="1px" CssClass="pnl">
       
            <asp:Label ID="lblmsg" runat="server" Text=""></asp:Label>
           
        </asp:Panel>
        </td>
        </tr>
        </table>
         </asp:View>
     </asp:MultiView>
      <asp:Button ID="Button1" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender1" BackgroundCssClass="modalBackground" runat="server" TargetControlID="Button1" PopupControlID="pnlpopup"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlpopup" runat="server" 
 style=" background-color:White; border:1px solid E2A7A0;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:10px; width:800px; height:550px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="btnPopupClose" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose_Click" /></div>
    <asp:Panel ID="Panel2" runat="server">
    <table runat="server" style=" width:100%;"  cellpadding="0" cellspacing="0">
<tr valign="top">
<td align="left" style=" padding:10px; height:500px;">
 <div style=" width:100%; height:100%;overflow:auto; float:left;">
    <asp:GridView ID="GrvBarcode" runat="server"
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                 ForeColor="#333333"  Font-Size="11px"
                                GridLines="None"  
                                  Width="100%" 
                
               
                 PagerSettings-Mode="NextPreviousFirstLast" PagerSettings-NextPageText="Next"
                  PagerSettings-PreviousPageText="Previous" 
               PagerSettings-FirstPageText="First" PagerSettings-LastPageText="Last" PagerStyle-BorderStyle="NotSet">
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    <asp:BoundField DataField="ASST_ENTR_DATE" HeaderText="Date" 
                                        ReadOnly="True" SortExpression="ASST_ENTR_DATE" >
                                         <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="ASST_BRCD" HeaderText="Barcode" 
                                        SortExpression="ASST_BRCD">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="DEPR_PERIOD" HeaderText="Depr Period" 
                                        SortExpression="DEPR_PERIOD">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="DEPR_PRCNT" HeaderText="Depr [%]" 
                                        SortExpression="DEPR_PRCNT">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                    
                                    <asp:BoundField DataField="BaseValue" HeaderText="Base Value" 
                                        SortExpression="BaseValue">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="NO_OF_DEPR" HeaderText="No of Depr.." 
                                        SortExpression="NO_OF_DEPR" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="rate_chrg" HeaderText="Rate Chrg" 
                                        SortExpression="rate_chrg" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="DEPR_AMT" HeaderText="Depr Amount" 
                                        SortExpression="DEPR_AMT" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="CUR_VAL" HeaderText="Current Value" 
                                        SortExpression="CUR_VAL" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="STATUS" HeaderText="Status" 
                                        SortExpression="STATUS" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="INDEN" HeaderText="Indenter" 
                                        SortExpression="INDEN" NullDisplayText="">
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
     </div>
</td>
</tr>
<tr>
<td>
   
</td></tr>
</table>
    </asp:Panel>

</asp:Panel>

    </ContentTemplate>
    <Triggers>
    <asp:PostBackTrigger ControlID="lnkDetail" />
     <asp:PostBackTrigger ControlID="GrvStock" />
    </Triggers>
    </asp:UpdatePanel>
</asp:Content>

