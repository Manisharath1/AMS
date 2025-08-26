<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_CallforService, App_Web_bdqgpstm" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" 
namespace="AjaxControlToolkit" tagprefix="asp" %>
<%@ Register TagPrefix="SRI" Namespace="SRI" 
 Assembly="App_Web_smgrid.ascx.cdcab7d2" %>
 <%@ Register TagPrefix="SM" Namespace="SM" 
 Assembly="App_Web_sm_smsmailapi.ascx.cdcab7d2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<script language="javascript" type="text/javascript">
    function CustomValidator1_SeverValidate(sender, args) {
        if (args.Value != "0")
            args.IsValid = true;
        else
            args.IsValid = false;
    }
    function CustomValidator2_SeverValidate(sender, args) {
        if (args.Value != "0")
            args.IsValid = true;
        else
            args.IsValid = false;
    }
</script>
<style type="text/css">
    
    .hidenColumn{ display:none;}
    .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;}
.td1{ width:100px; padding-top:2px;}
.td2{ width:2px;}
.td3{ width:350px; padding-top:2px;}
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
<span class="lnk2">Call to SP</span>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
 <asp:UpdatePanel ID="UpdatePanel2" runat="server">
    <ContentTemplate>
     <ul class="action">
     <li class="liRightBrd"><asp:ImageButton ID="lnkLast" runat="server" ToolTip="Last"
            ImageUrl="~/images/goLast.png" CssClass="fnt" 
            onclick="lnkLast_Click"/></li>
            <li class="liRightBrd"><asp:ImageButton ID="lnkNext" runat="server" ToolTip="Next"
            ImageUrl="~/images/goNext.png" CssClass="fnt" onclick="lnkNext_Click" /></li>
	<li class="liRightBrd"><asp:ImageButton ID="lnkPrevious" runat="server" ToolTip="Previous"
            ImageUrl="~/images/goPrevious.png" CssClass="fnt" 
            onclick="lnkPrevious_Click"/></li>
	 <li class="liRightBrd"><asp:ImageButton ID="lnkFirst" runat="server" ToolTip="First"
            ImageUrl="~/images/goFirst.png" CssClass="fnt" 
            onclick="lnkFirst_Click"/></li>
            <li>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</li>
    <li class="liRightBrd"><asp:ImageButton ID="lnkprint" runat="server" ToolTip="Print"
            ImageUrl="~/images/print2.png" CssClass="fnt" onclick="lnkprint_Click" /></li>
	<li class="liRightBrd"><asp:ImageButton ID="lnkSave" runat="server"  ValidationGroup="a" ToolTip="Save"
            ImageUrl="~/images/save2.png" CssClass="fnt" onclick="lnkSave_Click" /></li>
	<li class="liRightBrd"><asp:ImageButton ID="lnkUndo" runat="server" ToolTip="Back"
            ImageUrl="~/images/back.png" CssClass="fnt" onclick="lnkUndo_Click" /></li>
            
	 <li class="liRightBrd"><asp:ImageButton ID="lnkprint2" runat="server" ToolTip="Print"
            ImageUrl="~/images/print2.png" CssClass="fnt" onclick="lnkprint2_Click" /></li>
<li><asp:ImageButton ID="lnkcancel" runat="server" ImageUrl="~/images/cancel.png" CssClass="fnt"  
	 onclick="lnkcancel_Click" ToolTip="Cancel"></asp:ImageButton></li>
<li><asp:ImageButton ID="lnkNew" runat="server" ImageUrl="~/images/add.png" CssClass="fnt"  
	 onclick="lnkNew_Click" ToolTip="Add"></asp:ImageButton></li>
</ul>
    </ContentTemplate>
    <Triggers>
    
      <asp:PostBackTrigger ControlID="lnkNew" />
       <asp:PostBackTrigger ControlID="lnkcancel" />
     <asp:PostBackTrigger ControlID="lnkprint2" />
     
      <asp:PostBackTrigger ControlID="lnkSave" />
      <asp:PostBackTrigger ControlID="lnkprint" />  
     <asp:PostBackTrigger ControlID="lnkUndo" />
     
     <asp:PostBackTrigger ControlID="lnkFirst" />
     <asp:PostBackTrigger ControlID="lnkPrevious" />
     <asp:PostBackTrigger ControlID="lnkNext" />
     <asp:PostBackTrigger ControlID="lnkLast" />
    </Triggers>
    
    </asp:UpdatePanel>

</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="RightPart" Runat="Server">
 <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
    <ContentTemplate>
      
     <asp:MultiView ID="MultiView1" runat="server">
     
        <asp:View ID="View1" runat="server">
         <table cellpadding="0" cellspacing="0" style=" padding-left:50px; margin-top:10px; width:100%;">
          <tr>
           <td align="left" style="padding:5px; width:50%;" valign="top">
          <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
           </td>
            <td align="right" style=" width:50%;" valign="top">
             <div style=" background-color:#DCE2E8; float:right; width:65%; height:30px; margin-right:0px; padding-top:4px;">
&nbsp;Sl.No :&nbsp;<asp:TextBox ID="txtSlNo" runat="server" Width="100px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator4" 
 ControlToValidate="txtSlNo"
  runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>Date :&nbsp;<asp:TextBox ID="txtDate" runat="server" Width="100px"></asp:TextBox><asp:Image ID="Image1" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="16px"/>
            <asp:CalendarExtender ID="txtDate_CalendarExtender" runat="server" 
                    PopupButtonID="Image1" TargetControlID="txtDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
          
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" ControlToValidate="txtDate"
                                                runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>      
        <asp:CompareValidator ID="CompareValidator10" runat="server"
    ControlToValidate="txtDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>                    
</div>
            </td>
          </tr>
           <tr>
           <td align="left" style=" width:50%;" valign="top">
            <table style=" font-size:12px; width:97%;" cellpadding="0" cellspacing="0">
      
         <tr>
       <td class="td1" align="left">Token No</td>
       <td colspan="2" align="left" style="padding:5px;">
       <asp:Label ID="lblTokenNo" runat="server" Text="" Font-Bold="true" Font-Size="18px"></asp:Label>
       
       </td>
        </tr>
        <tr>
        <td class="td1" align="left">Service Provider</td>
       
        <td class="td3" align="left">
         <asp:DropDownList ID="ddlProviderName" runat="server" DataTextField="sp_name" DataValueField="sp_id" 
                      AppendDataBoundItems="true" Height="20px" Width="150px"
                       AutoPostBack="true" onselectedindexchanged="ddlProviderName_SelectedIndexChanged"
                      
                      >
                  </asp:DropDownList>
                   <asp:CustomValidator ID="CustomValidator2" runat="server" 
                   ControlToValidate="ddlProviderName" ValidateEmptyText="true"  Font-Size="11px"
                   ClientValidationFunction="CustomValidator2_SeverValidate" 
                   ErrorMessage="Select a Provider" ValidationGroup="a">
                  </asp:CustomValidator>      
            </td>
        <td>  </td>
        </tr>
        <tr>
        <td class="td1" align="left">Mail Id</td>
       
        <td class="td3" align="left">
            <asp:TextBox ID="txtmailid" runat="server" Width="300px" Font-Names="Microsoft Sans Serif"
             TextMode="MultiLine" Height="30px" ></asp:TextBox>&nbsp;   
             <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtmailid" ErrorMessage="*" 
                                     ValidationExpression="^((\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*)\s*[,]{0,1}\s*)+$" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>        
            </td>
        <td>  </td>
        </tr>
        
         <tr>
        <td class="td1" align="left">Phone No</td>
       
        <td class="td3" align="left">
            <asp:TextBox ID="txtPhone" runat="server"
             Width="300px"></asp:TextBox>&nbsp;
                    
            </td>
        <td>  </td>
        </tr>
        
         <tr>
        <td class="td1" align="left">Contract Type</td>
       
        <td class="td3" align="left">
            <asp:RadioButtonList ID="rdoType" runat="server" RepeatDirection="Horizontal">
                 <asp:ListItem Value="Contractual">Contract</asp:ListItem>
                 <asp:ListItem Value="Noncontract" Selected="True">Noncontract</asp:ListItem>
                 </asp:RadioButtonList>          
            </td>
        <td>  </td>
        </tr>
         <tr>
        <td class="td1" align="left">Registered to Visit</td>
       
        <td class="td3" align="left">
            <asp:TextBox ID="txtNoofVisit" runat="server" Width="150px" ReadOnly="true"></asp:TextBox>            
            </td>
        <td>  </td>
        </tr>
         <tr>
        <td class="td1" align="left">Already Visited</td>
       
        <td class="td3" align="left">
            <asp:TextBox ID="txtAlteadyVisit" runat="server" Width="150px" ReadOnly="true"></asp:TextBox>            
            </td>
        <td>  </td>
        </tr>
          <tr>
        <td class="td1" align="left">Complaint Detail</td>   
        <td colspan="2" align="left" style=" padding-top:2px;">
      <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Width="300px" Height="80px"></asp:TextBox> 
      <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtDescription" 
                  ErrorMessage="*" ValidationGroup="a">
                  </asp:RequiredFieldValidator>
            </td>
     
        </tr>
       <tr valign="top">
     <td class="td1" align="right">&nbsp;</td>
        
         <td colspan="2" align="left">
         <b style=" color:Red;vertical-align:middle;">*</b>&nbsp;Complaint should be within 500 characters.
         </td>
        
    </tr>
       <tr>
     <td class="td1" align="left">&nbsp;</td>
       
         <td colspan="2" align="left">
         <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtDescription" ErrorMessage="Maximum 500 characters allowed." 
                                     ValidationExpression="^[\s\S]{1,500}$" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>

         </td>
        
    </tr>
        </table>
           </td>
           <td align="left" style=" width:50%;" valign="top">
            <table cellpadding="0" cellspacing="0" width="100%">
             <tr>
        <td align="left" colspan="3" style=" font-size:13px;
          color:Maroon;">Asset Detail</td>  
        </tr>
         <tr>
        <td align="left" colspan="3">
         <asp:UpdatePanel ID="UpdatePanel4" runat="server">
         <ContentTemplate>
             <asp:Panel ID="pnlDetail" runat="server">
            
             <div style="vertical-align:top; float:left; width:97%; height:25px; padding-top:2px;">

&nbsp;Particular&nbsp;
 <asp:DropDownList ID="ddlOption" runat="server" Width="90px">
                 <asp:ListItem Value="0">Select One</asp:ListItem>
                 <asp:ListItem Value="ASST_BRCD">Barcode</asp:ListItem>
                 <asp:ListItem Value="ASST_INST_SL_NO">Serial Number</asp:ListItem>
                 <asp:ListItem Value="ASST_MDL_NO">Model Number</asp:ListItem>
                
                 </asp:DropDownList>
&nbsp;
Description&nbsp;
                <asp:TextBox ID="txtValue" runat="server" Width="150px"></asp:TextBox>
              &nbsp;<asp:Button ID="btnAdd" runat="server" Text="Add" Width="50px"  ValidationGroup="x"
                  Height="20px" ToolTip="Add"  onclick="btnAdd_Click"  />
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator2" 
                   ControlToValidate="txtValue"
  runat="server" ValidationGroup="x" ErrorMessage="*"></asp:RequiredFieldValidator>
                
</div>
 </asp:Panel>
<div class="clear"></div>
<div> 
<asp:Label ID="lblView1Message" runat="server" Text="" 
Font-Size="12px" ForeColor="Red"></asp:Label>
 </div>
<div class="clear"></div>
<div style=" overflow:auto; width:97%; border:1px solid gray; vertical-align:top; margin-top:5px; min-height:200px;">
 <asp:GridView ID="grvAssetDetail" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="20" Width="100%"       
                onrowdeleting="grvAssetDetail_RowDeleting" 
                onpageindexchanging="grvAssetDetail_PageIndexChanging" 
                 PagerSettings-Mode="NextPreviousFirstLast" 
                 PagerSettings-NextPageText="Next"
                  PagerSettings-PreviousPageText="Previous" 
               PagerSettings-FirstPageText="First" 
               PagerSettings-LastPageText="Last" 
               PagerStyle-BorderStyle="NotSet">
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns> 
                                       
                                    <asp:BoundField DataField="Field" HeaderText="Particular" 
                                        SortExpression="Field">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="Value" HeaderText="Description"
                                        ReadOnly="True" SortExpression="Value">
                                           <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                         </asp:BoundField> 
                                   <asp:BoundField DataField="Vid" HeaderText="Value"
                                    HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"  
                                        ReadOnly="True" SortExpression="Vid">
                                           <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                         </asp:BoundField> 
                                    <asp:TemplateField>
                                    <ItemTemplate>

                                    <asp:ImageButton ID="ImageButton1" runat="server" 
                                    ImageUrl="~/images/del2.png" CommandName="delete" ToolTip="Delete"
                                     OnClientClick="if(confirm('Are you sure you want to delete !')){return true;}else{return false;}" />      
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
</div>
     
         </ContentTemplate>
         <Triggers>
         <asp:AsyncPostBackTrigger  ControlID="btnAdd"/>
         <asp:PostBackTrigger ControlID="grvAssetDetail" />

         </Triggers>
         </asp:UpdatePanel>
        </td>
        </tr>
            </table>
           </td>
           </tr>
        </table>
       
        </asp:View>
        <asp:View ID="View2" runat="server">
       <SRI:smgrid  id="grid1" runat="server"></SRI:smgrid>

         <asp:GridView ID="GrvList" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                DataKeyNames="SC_ID" ForeColor="#333333"  Font-Size="11px"
                                GridLines="None"  
                                 PageSize="10" Width="100%" 
                               
                onrowcommand="GrvList_RowCommand" 
               
                >
                <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />

                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    <asp:BoundField DataField="SC_ID" HeaderText="ID" 
                                      HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"  
                                        ReadOnly="True" SortExpression="SC_ID" >
                                         <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="SC_SL" HeaderText="Serial No" 
                                        SortExpression="SC_SL">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   <asp:BoundField DataField="SC_DATE" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}"
                                        SortExpression="SC_DATE">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    
                                    <asp:BoundField DataField="SP_NAME" HeaderText="Service Provider" 
                                        SortExpression="SP_NAME">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   <asp:BoundField DataField="SC_DESC" HeaderText="Complaint"  HtmlEncode="false"
                                        SortExpression="SC_DESC">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="RQ_NO" HeaderText="Token No"  HtmlEncode="false"
                                        SortExpression="RQ_NO">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:ButtonField ButtonType="Link" CommandName="show" 
                                        HeaderStyle-HorizontalAlign="Center" Text="Edit">
                                       <HeaderStyle HorizontalAlign="Center" />
                                       <ControlStyle Font-Underline="True" ForeColor="#3333CC" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:ButtonField>
                                    <asp:TemplateField>
                                    <ItemTemplate>
                                  
                                      <asp:Label ID="lblRqId" runat="server" Text='<%# Bind("RQ_ID") %>' Visible="false"></asp:Label>
                                     <asp:Label ID="lblfyr" runat="server" Text='<%# Bind("FYR_ID") %>' Visible="false"></asp:Label>
  
    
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
               <asp:HiddenField ID="hdnRqId" runat="server" />
        </asp:View>
         <asp:View ID="View3" runat="server">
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
    </asp:MultiView>
     <SM:SMSMAIL ID="SmsMailApi" runat="server" />
    <asp:Button ID="Button1" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender1" BackgroundCssClass="modalBackground" runat="server" TargetControlID="Button1" PopupControlID="pnlMessage"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlMessage" runat="server" 
 style="padding:10px 5px 5px 5px; background-color:#90A9F1;border:1px solid #000;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:10px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton5" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose_Click" /></div>
   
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

