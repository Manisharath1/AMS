<%@ page title="" language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_TransactionLog, App_Web_yth34hfv" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<script language="javascript" type="text/javascript">
    function CustomValidator1_SeverVa  AjaxControlToolkit.Accordion menucon = (AjaxControlToolkit.Accordion)Master.FindControl("Accordion1");
            menucon.SelectedIndex = 3;lidate(sender,args)
      {
         if(args.Value!="0")  
            args.IsValid = true;
        else
            args.IsValid = false;
    }
   
</script>
<style type="text/css">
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
<span class="lnk2">Transaction Log</span>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel2" runat="server">
    <ContentTemplate>
     <ul class="action">
	
    <li class="liRightBrd"><asp:ImageButton ID="lnkPrint" runat="server" ToolTip="Print"
            ImageUrl="~/images/print2.png" CssClass="fnt" onclick="lnkPrint_Click" /></li>
<li class="liRightBrd"><asp:ImageButton ID="lnkView" runat="server"  ValidationGroup="a" ToolTip="Open"
            ImageUrl="~/images/view.png" CssClass="fnt" onclick="lnkView_Click" /></li>
</ul>
    </ContentTemplate>
     <Triggers>
      <asp:PostBackTrigger ControlID="lnkPrint" />
     </Triggers>
    </asp:UpdatePanel>
</asp:Content>
<asp:Content ID="Content6" ContentPlaceHolderID="RightPart" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>  
     <asp:MultiView ID="MultiView1" runat="server">
        <asp:View ID="View1" runat="server">
        <table style=" width:90%; margin-top:0px;" cellpadding="0" cellspacing="0">
         <tr valign="top">
       
       <td colspan="3" align="left" style=" padding:5px;">
       <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
       
       </td>
       <td class="td1" align="left">&nbsp;</td>
        </tr>
        <tr>
        <td colspan="3" align="left" style=" width:30%;">
        <table cellpadding="0" cellspacing="0" style=" width:100%; font-size:11px;">
        <tr>
        <td align="left" style=" width:20%;">Module Name</td>
        <td align="left" style=" width:1%;">:</td>
        <td align="left" style=" width:25%;">
        <asp:DropDownList ID="ddlModule" runat="server" DataTextField="module_name" DataValueField="module_id" 
                      AppendDataBoundItems="true" Height="20px" Width="150px"   AutoPostBack="true" Font-Size="11px"
                >
                  </asp:DropDownList> 
                  </td>
                   <td align="left" style=" width:15%; padding-left:5px;">Operation </td>
        <td align="left" style=" width:1%;">:</td>
        <td align="left" style=" width:35%;">
        <asp:DropDownList ID="ddlOperation" runat="server" AutoPostBack="True" Width="80px" Font-Size="11px">
         <asp:ListItem>Select One</asp:ListItem>  
         <asp:ListItem>Insert</asp:ListItem>
         <asp:ListItem>Update</asp:ListItem>
         <asp:ListItem>Deleted</asp:ListItem>
            </asp:DropDownList>
                 
           
        </td>
         <td align="left" style=" width:10%;">
          <asp:CustomValidator ID="CustomValidator1" runat="server" ControlToValidate="ddlOperation" ValidateEmptyText="true"
                   ClientValidationFunction="CustomValidator1_SeverValidate" ErrorMessage="Select a Operation" ValidationGroup="a">
                  </asp:CustomValidator>
           
         </td>
        <td align="left"></td>
       
        </tr>
        </table>
        </td>
       <td align="right" style=" font-size:11px;">Date  :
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
       <asp:GridView ID="GrvTransactionLog" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                               ForeColor="#333333"  Font-Size="11px"
                                GridLines="None"  
                                 PageSize="20" Width="100%" 
               onpageindexchanging="GrvTransactionLog_PageIndexChanging"
               onrowdatabound="GrvTransactionLog_RowDataBound" 
               >
                <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                  <asp:BoundField DataField="trns_date" HeaderText="Date" 
                                         SortExpression="trns_date" >
                                    <HeaderStyle HorizontalAlign="Center" />
                                    <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                        
                      <asp:BoundField DataField="module_name" HeaderText="Module name" HeaderStyle-HorizontalAlign="Left"
                         ItemStyle-HorizontalAlign="Center">
                        <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                        <ItemStyle HorizontalAlign="Center"></ItemStyle>
                    </asp:BoundField>
                      <asp:BoundField DataField="USER_NAME" HeaderText="User Name" 
                                        SortExpression="USER_NAME">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                              
                                    <asp:BoundField DataField="TRNS_REF_VOUCHER" HeaderText="Ref VoucherNo"
                                        ReadOnly="True" SortExpression="TRNS_REF_VOUCHER" >
                                    <HeaderStyle HorizontalAlign="Center" />
                                    <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="IMP_FLD_NAME" HeaderText="Working Field" 
                                        SortExpression="IMP_FLD_NAME">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="IMP_FLD_VALUE" HeaderText="Working FieldValue" 
                                        SortExpression="IMP_FLD_VALUE">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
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
        </asp:View>
    </asp:MultiView>
    </ContentTemplate>
  
    </asp:UpdatePanel>
</asp:Content>

