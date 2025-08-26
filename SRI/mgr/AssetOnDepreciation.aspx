<%@ page language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_AssetOnDepreciation, App_Web_h5it1foa" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
    .hidenColumn{ display:none;}
    .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;}
.td1{ width:148px; padding-top:2px;}
.td2{ width:2px;}
.td3{ width:300px; padding-top:2px;}
.pnl{ margin-top:10px; margin-left:5px; padding:10px;}
.pnl2{ padding:5px;}
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MANAGEMENT</a></span>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Asset on Depreciation</span>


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
  
        <tr>
        <td class="td1" align="left">&nbsp;</td>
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
          <asp:GridView ID="GrvBarcode" runat="server"
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                 ForeColor="#333333"  Font-Size="12px"
                                GridLines="None"  
                                  Width="100%" 
                 AllowPaging="true" PageSize="20"
               onrowdatabound="GrvBarcode_RowDataBound" 
                   onpageindexchanging="GrvBarcode_PageIndexChanging">
                   <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />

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
                                     <asp:BoundField DataField="asst_name" HeaderText="Asset" 
                                        SortExpression="asst_name" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="DEPR_PERIOD" HeaderText="Period [Days]" 
                                        SortExpression="DEPR_PERIOD">
                                        <HeaderStyle HorizontalAlign="right" />
                                        <ItemStyle HorizontalAlign="right" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="DEPR_PRCNT" HeaderText="Rate [%]" 
                                        SortExpression="DEPR_PRCNT">
                                        <HeaderStyle HorizontalAlign="right" />
                                        <ItemStyle HorizontalAlign="right" />
                                    </asp:BoundField>
                                    
                                    <asp:BoundField DataField="BaseValue" HeaderText="Base Value" 
                                        SortExpression="BaseValue">
                                        <HeaderStyle HorizontalAlign="right" />
                                        <ItemStyle HorizontalAlign="right" />
                                    </asp:BoundField>
                                   
                                     <asp:BoundField DataField="rate_chrg" HeaderText="Rate [%] Chrg" 
                                        SortExpression="rate_chrg" NullDisplayText=""> 
                                        <HeaderStyle HorizontalAlign="right" />
                                        <ItemStyle HorizontalAlign="right" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="DEPR_AMT" HeaderText="Depr Amount" 
                                        SortExpression="DEPR_AMT" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="right" />
                                        <ItemStyle HorizontalAlign="right" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="CUR_VAL" HeaderText="Current Value" 
                                        SortExpression="CUR_VAL" NullDisplayText="">
                                        <HeaderStyle HorizontalAlign="right" />
                                        <ItemStyle HorizontalAlign="right" />
                                    </asp:BoundField>
                                    
                                  
                                   
                                </Columns>
                                <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" ForeColor="White" Font-Bold="True" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                            </asp:GridView>
          </div>
     
                            
       <asp:HiddenField ID="hdnid" runat="server" />
              <asp:HiddenField ID="hdnFyr" runat="server" />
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
    </asp:UpdatePanel>
</asp:Content>

