<%@ page title="" language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_StockVerification, App_Web_h5it1foa" culture="en-GB" %>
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
<script type="text/javascript">
    function showdata(input) {

        if (input.files && input.files[0]) {



            document.getElementById('<%= lnkView.ClientID %>').click();
        }

    }

</script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MANAGEMENT</a></span>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Stock Verification</span>

</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel2" runat="server">
    <ContentTemplate>
     <ul class="action">
     <li class="liRightBrd"><asp:LinkButton ID="lnkMisMatchPrint" runat="server" ForeColor="White" ToolTip="Print Mismatch"
              onclick="lnkMisMatchPrint_Click">Print differentiate </asp:LinkButton></li>
              <li>&nbsp;&nbsp;&nbsp;</li>
	<li class="liRightBrd"><asp:ImageButton ID="lnkPrint" runat="server" ToolTip="Print"
            ImageUrl="~/images/print2.png" CssClass="fnt" onclick="lnkPrint_Click" /></li>
             <li class="liRightBrd"><asp:ImageButton ID="lnkUndo" runat="server" ToolTip="Back"
            ImageUrl="~/images/back.png" CssClass="fnt" onclick="lnkUndo_Click" /></li>
   <li class="liRightBrd"><asp:ImageButton ID="lnkView" runat="server" ToolTip="Open" style=" display:none;"
            ImageUrl="~/images/open3.png" CssClass="fnt" onclick="lnkView_Click" /></li>
   
</ul>
    </ContentTemplate>
     <Triggers>
      <asp:PostBackTrigger ControlID="lnkPrint" />
      <asp:PostBackTrigger ControlID="lnkUndo" />
      <asp:PostBackTrigger ControlID="lnkView" />
      <asp:PostBackTrigger ControlID="lnkMisMatchPrint" />   
     </Triggers>
    </asp:UpdatePanel>
</asp:Content>
<asp:Content ID="Content6" ContentPlaceHolderID="RightPart" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>
     <asp:MultiView ID="MultiView1" runat="server">
     <asp:View ID="View1" runat="server">
         <div style=" width:100%; height:40px;">
    <div style=" width:80%; float:left; text-align:left; padding:5px; ">
     <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
                            
    </div>
    <div style=" width:20%; float:right; ">
   
      </div>                                
    </div>

  <table style=" width:90%; margin-top:1px;" cellpadding="0" cellspacing="0">
        <tr valign="top">
        <td align="left">
         <asp:FileUpload ID="FileUpload1" runat="server" Width="190px" Font-Bold="true"  onchange="showdata(this);"/>
      
        </td>
       <td align="right">
       
           <asp:Button ID="btnvarify" runat="server" Text="Varify" Width="80px" OnClick="btnvarify_Click" />
                                             
        
        </td>
        </tr>
        
  </table>
           <div style=" width:100%; min-height:500px; overflow:auto; border:solid 1px green; float:left; margin-top:5px; padding-top:20px;">
                   <asp:GridView ID="GrvAsset" runat="server" AllowPaging="True"  Font-Size="14px"
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4"  ShowFooter="true"
                                DataKeyNames="ASST_brcd" ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="20" Width="97%" 
                 onrowdatabound="GrvAsset_RowDataBound"                 
               
                onpageindexchanging="GrvAsset_PageIndexChanging" 
               
                 >
                 <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />

                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    <asp:BoundField DataField="ASST_brcd" HeaderText="Barcode"
                                        ReadOnly="True" SortExpression="ASST_brcd">
                                         <HeaderStyle HorizontalAlign="left" Width="18%" />
                                        <ItemStyle HorizontalAlign="left" Width="18%" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="ASST_name" HeaderText="Asset Name" 
                                        SortExpression="ASST_name">
                                        <HeaderStyle HorizontalAlign="left" Width="37%" />
                                        <ItemStyle HorizontalAlign="left" Width="37%" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="pp_name" HeaderText="Current Location" 
                                        SortExpression="pp_name">
                                        <HeaderStyle HorizontalAlign="left" Width="15%"/>
                                        <ItemStyle HorizontalAlign="left" Width="15%" />
                                    </asp:BoundField> 
                                    <asp:BoundField DataField="op_name" HeaderText="Installation Place" 
                                        SortExpression="op_name">
                                        <HeaderStyle HorizontalAlign="left" Width="15%" />
                                        <ItemStyle HorizontalAlign="left" Width="15%" />
                                    </asp:BoundField>
                                       
                                  <asp:BoundField DataField="remark" HeaderText="Remark" 
                                         
                                        SortExpression="remark">
                                        <HeaderStyle HorizontalAlign="left" Width="15%" />
                                        <ItemStyle HorizontalAlign="left" Width="15%" />
                                    </asp:BoundField>
                                   
                                 
                                 <asp:BoundField DataField="sta" HeaderText="" 
                                          HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        SortExpression="sta">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                       <asp:BoundField DataField="cbn" HeaderText="" 
                                          HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        SortExpression="cbn">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                </Columns>
                                <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White"  Font-Size="12px" />
                                <PagerStyle BackColor="#667989" ForeColor="White" Font-Bold="True" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White"
                                 Font-Size="12px" Font-Names="Verdana" 
                                 HorizontalAlign="Left"/>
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

