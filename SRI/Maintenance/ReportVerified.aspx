<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_ReportVerified, App_Web_xrfagct4" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" 
namespace="AjaxControlToolkit" tagprefix="asp" %>
<%@ Register TagPrefix="SRI" Namespace="SRI" 
 Assembly="App_Web_smgrid.ascx.cdcab7d2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
     .hidenColumn{ display:none;}
      .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;}
.td1{ width:20%; padding-left:10px; padding-top:2px;}
.td2{ width:1%;}
.td3{ width:64%;}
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
 .overlay img{ margin-top:50px; margin-left:300px;}
    </style>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MAINTENANCE</a></span>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Report Verification</span>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">

<asp:UpdatePanel ID="UpdatePanel2" runat="server">
    <ContentTemplate>
     <ul class="action">

              <li class="liRightBrd">
                <asp:ImageButton ID="lnkUndo" runat="server" ToolTip="Back"
            ImageUrl="~/images/back.png" CssClass="fnt" onclick="lnkUndo_Click" /></li>
   
</ul>
    </ContentTemplate>
     <Triggers>
      
         <asp:PostBackTrigger ControlID="lnkUndo" />
        
     </Triggers>
    </asp:UpdatePanel>
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="RightPart" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
    <ContentTemplate>
    <asp:MultiView ID="MultiView1" runat="server">
      <asp:View ID="View1" runat="server">
       <SRI:smgrid  id="grid1" runat="server"></SRI:smgrid>

         <asp:GridView ID="GrvList" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                DataKeyNames="VV_ID" ForeColor="#333333"  Font-Size="11px"
                                GridLines="None"  
                                 PageSize="10" Width="100%" 
                               
                onrowdatabound="GrvList_RowDataBound" onrowediting="GrvList_RowEditing" 
               
                >
                <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />

                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    <asp:BoundField DataField="VV_ID" HeaderText="ID" 
                                      HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"  
                                        ReadOnly="True" SortExpression="VV_ID" >
                                         <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="VV_NO" HeaderText="Report No"  ReadOnly="true"
                                        SortExpression="VV_NO">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="VV_DATE" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}" ReadOnly="true"
                                        SortExpression="VV_DATE">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    
                                    <asp:BoundField DataField="SP_NAME" HeaderText="Service Provider" ReadOnly="true"
                                        SortExpression="SP_NAME">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                     <asp:BoundField DataField="rpthead" HeaderText="Report Name" ReadOnly="true"
                                        SortExpression="rpthead">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="RQ_NO" HeaderText="Token No"  HtmlEncode="false" ReadOnly="true"
                                        SortExpression="RQ_NO">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                  
                                     
                                     <asp:TemplateField>
                                     <ItemTemplate>
                                           <asp:HyperLink ID="HyperLink2" runat="server" Font-Underline="false"
                                           NavigateUrl='<%# Eval("vv_id", "../Maintenance/GetFile.aspx?ID={0}") %>'
                                           Text="Download"></asp:HyperLink>
                                            
                                            <asp:Label ID="lblRqId" runat="server"  Text='<%# Bind("rq_id") %>'
                                         Visible="false" ></asp:Label>
                                          <asp:Label ID="lblvr" runat="server"  Text='<%# Bind("vr") %>'
                                         Visible="false" ></asp:Label>
                                     </ItemTemplate>
                                     </asp:TemplateField>
                                     
                                     <asp:TemplateField>
                                     <ItemTemplate>
                                         <asp:LinkButton ID="lnkStatus" runat="server"
                                          Font-Underline="false" Font-Bold="true" Font-Size="13px"
                                          CommandName="edit">Verify</asp:LinkButton>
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
            <asp:HiddenField ID="hdnid" runat="server" />
              <asp:HiddenField ID="hdnFyr" runat="server" />
        </asp:View>
       
        <asp:View ID="View2" runat="server">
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
           <asp:View ID="View3" runat="server">
            <table cellpadding="0" cellspacing="0" style=" padding-left:10px; margin-top:10px; width:100%;">
           <tr>
           <td align="left" colspan="2" style=" padding-left:100px;">
               <asp:Label ID="lblView3Message" runat="server" Text="" Font-Size="12px" ForeColor="Red"></asp:Label>
               <asp:HiddenField ID="hdnRqId" runat="server" />
           </td>
           </tr>
            <tr>
            <td align="left" style=" width:50%;" valign="top">
             <table cellpadding="1" cellspacing="0" style=" width:100%; font-size:11px; font-family:Verdana;">
              <tr>
            <td align="left" class="td1">Token No</td>
             <td align="left" class="td3">
              <asp:TextBox ID="txtToken" runat="server"  Width="80%" ReadOnly="true"
        ></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtToken" 
                  ErrorMessage="*" ValidationGroup="d"></asp:RequiredFieldValidator>
             </td>
            </tr>
             <tr>
            <td align="left" class="td1">Asset Code</td>
             <td align="left" class="td3">
              <asp:TextBox ID="txtAssetCode" runat="server"  Width="80%"
        ></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtAssetCode" 
                  ErrorMessage="*" ValidationGroup="d"></asp:RequiredFieldValidator>
             </td>
            </tr>
            <tr>
            <td align="left" class="td1">Comment</td>
             <td align="left" class="td3">
              <asp:TextBox ID="txtaction" runat="server"  Width="80%"
        TextMode="MultiLine"  Height="100px"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtaction" 
                  ErrorMessage="*" ValidationGroup="d"></asp:RequiredFieldValidator>
             </td>
            </tr>
              <tr>
     <td class="td1" align="left">&nbsp;</td>    
         <td class="td3" align="left">
         <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtaction" ErrorMessage="* Maximum 500 characters allowed." 
                                     ValidationExpression="^[\s\S]{1,500}$" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>

         </td>
        
    </tr>
             <tr>
            <td align="left" class="td1">Date</td>
             <td align="left" class="td3">
              <asp:TextBox ID="txtDate" runat="server" Width="80px"></asp:TextBox>
                <asp:Image ID="Image1" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="16px"/>
             <asp:CalendarExtender ID="txtDate_CalendarExtender" runat="server"  PopupButtonID="Image1" TargetControlID="txtDate" Format="dd/MM/yyyy">
        </asp:CalendarExtender> 
        <asp:CompareValidator ID="CompareValidator10" runat="server"
    ControlToValidate="txtDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>      
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" ControlToValidate="txtDate"
                                                runat="server" ValidationGroup="d" ErrorMessage="*"></asp:RequiredFieldValidator>            
         
             </td>
            </tr>
             <tr>
           <td align="left" class="td1">&nbsp;</td>
             <td align="left" style=" padding-top:10px;">
             <asp:Button ID="btnSave" runat="server" Text="Save" Width="120px"  ValidationGroup="d"
                 onclick="btnSave_Click" />
                  <asp:Button ID="btnBack" runat="server" Text="Back" Width="120px" 
                 onclick="btnBack_Click" />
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
             <td align="left" style="width:50%; vertical-align:top;">
            &nbsp;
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
 style="padding:5px 5px 5px 5px; background-color:#DCE8EE;border:5px solid #669DB9;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:10px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton5" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose_Click" /></div>
    <div style=" clear:both;">&nbsp;</div>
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
  <asp:PostBackTrigger ControlID="GrvList" />
  </Triggers>
    </asp:UpdatePanel>
</asp:Content>

