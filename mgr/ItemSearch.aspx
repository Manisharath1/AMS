<%@ page language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_ItemSearch, App_Web_ux5ucxmp" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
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
<span class="lnk2">Item Search</span>
  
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
         <div style=" width:100%; height:40px;">
    <div style=" width:80%; float:left; text-align:left; padding-left:50px; padding-top:10px; ">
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

  <table style=" width:90%; margin-top:1px;" cellpadding="0" cellspacing="0">
        <tr valign="top">
        <td colspan="3" align="left">
        <table cellpadding="0" cellspacing="0" style=" width:100%; font-size:14px;">
        <tr>
        <td align="left" style=" width:7%;">Asset  Name</td>
        <td align="left" style=" width:1%;">:</td>
        <td align="left" style=" width:16%;">
        <asp:DropDownList ID="ddlAsset" runat="server" 
        DataTextField="asst_name" DataValueField="asst_id" AutoPostBack="true"
        AppendDataBoundItems="true" Height="20px" Width="200px" >
        </asp:DropDownList>
        </td>
         <td align="left" style=" width:5%;"></td> 
        <td align="right" style=" width:30%;">
        Date  :
        <asp:TextBox ID="txtFromDate" runat="server" Width="80px" Font-Size="11px"></asp:TextBox>
                <asp:Image ID="Image1" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="14px"/>
             <asp:CalendarExtender ID="txtFromDate_CalendarExtender" runat="server"
               PopupButtonID="Image1" TargetControlID="txtFromDate" Format="dd/MM/yyyy">
        </asp:CalendarExtender> 
             
                                                &nbsp;to &nbsp;
           <asp:TextBox ID="txtToDate" runat="server" Width="80px" Font-Size="11px"></asp:TextBox>
                <asp:Image ID="Image2" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="14px"/>  
     
         <asp:CalendarExtender ID="CalendarExtender1" runat="server" 
                 PopupButtonID="Image2" TargetControlID="txtToDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
          
        </td>
        <td align="left"></td>       
        </tr>
        </table>
        
        </td>
       <td align="right"></td>
        </tr>
        
  </table>
           <div style=" width:100%;height:450px;  border:solid 1px green; float:left; margin-top:5px; margin-left:10px;">
           <div style="width:100%;height:100%;overflow:auto;">
              <asp:GridView ID="grvAssetRegis" runat="server" PageSize="20"
                            CellPadding="4"  ForeColor="#333333"  Font-Size="11px" Font-Names="Verdana"
                                GridLines="None" 
                                               Width="100%"  AutoGenerateColumns="False" 
                                              
                                               onpageindexchanging="grvAssetRegis_PageIndexChanging"
                                               onrowdatabound="grvAssetRegis_RowDataBound"
                                                  AllowPaging="True">
                                                  <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                              <Columns>
                                              <asp:TemplateField>
                                              <HeaderTemplate>
                                              <table cellpadding="0" cellspacing="0" >
                                             
                                              <tr>
                                              <td align="left" style=" font-size:11px; width:10%; ">
                                               Barcode</td>
                                              <td align="left" style="font-size:11px; width:10%; ">
                                              Order No/Date</td>
                                              <td align="left" style="font-size:11px; width:15%; ">
                                               Installation Detail</td>
                                              <td align="left" style="font-size:11px; width:7%; ">
                                               Indenter(s)</td>
                                              <td align="left" style="font-size:11px; width:24%; ">
                                               Supplier</td>
                                              <td align="left" style="font-size:11px; width:10%; ">
                                               Service Provider</td>
                                              <td align="left" style="font-size:11px; width:24%; ">
                                              Description</td>   
                                              </tr>
                                               <tr>
                                              <td align="left" style=" width:10%; ">
                                              <asp:CheckBox ID="chkBarcode" runat="server" /></td>
                                               <td align="left" style=" width:10%;  ">
                                               <asp:CheckBox ID="chkOrder" runat="server" /></td>
                                               <td align="left" style=" width:15%; ">
                                               <asp:CheckBox ID="chkInstallation" runat="server" /></td>
                                               <td align="left" style=" width:7%;  ">
                                               <asp:CheckBox ID="chkIndenter" runat="server" /></td>
                                                <td align="left" style=" width:24%;  ">
                                                <asp:CheckBox ID="chkSupplier" runat="server" /></td>
                                                <td align="left" style=" width:10%;  ">
                                               <asp:CheckBox ID="chkService" runat="server" /></td> 
                                               <td align="left" style=" width:24%;">
                                               <asp:CheckBox ID="chkDescription" runat="server" /></td>
                                              </tr>
                                              </table>
                                              </HeaderTemplate>
                                              <ItemTemplate>
                                               <table cellpadding="0" cellspacing="0">
                                              <tr>
                                              <td align="left" style=" padding-left:3px; width:10%; ">
                                               <asp:Label ID="lblbrcd" runat="server" Text='<%# Bind("ASST_BRCD") %>'></asp:Label>
                                             
                                              </td>
                                              <td align="left" style="padding-left:3px; width:10%;">
                                              <asp:Label ID="Label1" runat="server" Text='<%# Bind("ORDER") %>'></asp:Label>
                                              </td>
                                              <td align="left" style="padding-left:3px; width:15%;">
                                              <asp:Label ID="Label2" runat="server" Text='<%# Bind("ASST_INST_DTL") %>'></asp:Label>
                                              </td>
                                              <td align="left" style="padding-left:3px; width:7%; ">
                                              <asp:Label ID="Label3" runat="server" Text='<%# Bind("inden") %>'></asp:Label>
                                              </td>
                                              <td align="left" style="padding-left:3px; width:24%; ">
                                              <asp:Label ID="Label4" runat="server" Text='<%# Bind("suplr") %>'></asp:Label>
                                              </td>
                                              <td align="left" style="padding-left:3px; width:10%; ">
                                               <asp:Label ID="Label5" runat="server" Text='<%# Bind("SP_NAME") %>'></asp:Label>
                                              </td>
                                              <td align="left" style="padding-left:3px; width:24%; ">
                                               <asp:Label ID="Label6" runat="server" Text='<%# Bind("desc") %>'></asp:Label>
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

