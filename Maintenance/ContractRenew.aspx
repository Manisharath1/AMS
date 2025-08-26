<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_ContractRenew, App_Web_ieosloca" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>
<%@ Register TagPrefix="SRI" Namespace="SRI" 
 Assembly="App_Web_smgrid.ascx.cdcab7d2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<script type="text/javascript">
    function showpreview(input) {

        if (input.files && input.files[0]) {

            var reader = new FileReader();
            reader.onload = function(e) {
                $('#ctl00_RightPart_imgpreview').attr('src', e.target.result);
            }
            reader.readAsDataURL(input.files[0]);
            document.getElementById('ctl00_RightPart_assetimg').value = input.files[0].name;
        }

    }

</script>
 <script language="javascript" type="text/javascript">
    function CustomValidator1_SeverValidate(sender,args)
      {
         if(args.Value!="0")  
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
.td1{ width:148px; padding-top:2px;}
.td2{ width:2px;}
.td3{ width:300px; padding-top:2px;}
.pnl{ margin-top:10px; margin-left:5px; padding:10px;}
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
<span class="lnk2"><a href="Default.aspx">MAINTENANCE</a></span>
 
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Contract Renew</span>
 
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
<asp:Content ID="Content5" ContentPlaceHolderID="RightPart" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>
     <asp:MultiView ID="MultiView1" runat="server">
     <asp:View ID="View1" runat="server">
  <SRI:smgrid  id="grid1" runat="server"></SRI:smgrid>
     <asp:GridView ID="GrvContract" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                DataKeyNames="AMC_ID" ForeColor="#333333"  Font-Size="11px"
                                GridLines="None"  
                                 PageSize="10" Width="100%" 
                                 
                onrowcommand="GrvContract_RowCommand" 
                
                 
                 >
                 <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />

                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    <asp:BoundField DataField="AMC_ID" HeaderText="ID" 
                                      HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"  
                                        ReadOnly="True" SortExpression="AMC_ID" >
                                         <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="CNTRC_NO" HeaderText="Regd No" 
                                        SortExpression="CNTRC_NO">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>     
                                    <asp:BoundField DataField="SP_NAME" HeaderText="Service Provider" 
                                        SortExpression="SP_NAME">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="AMC_START_DATE" HeaderText="Start Date" DataFormatString="{0:dd/MM/yyyy}"
                                        SortExpression="AMC_START_DATE">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    
                                     <asp:BoundField DataField="AMC_END_DATE" HeaderText="End Date" DataFormatString="{0:dd/MM/yyyy}"
                                        SortExpression="AMC_END_DATE">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField> 
                                    
                                    <asp:ButtonField ButtonType="Link" CommandName="show" 
                                        HeaderStyle-HorizontalAlign="Center" Text="Renew">
                                       <HeaderStyle HorizontalAlign="Center" />
                                       <ControlStyle Font-Underline="True" ForeColor="#3333CC" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:ButtonField>
                                    <asp:TemplateField>
                                    <ItemTemplate>
                                  
                                     
                                  
    <asp:Label ID="lblprovider" runat="server" Text='<%# Bind("AMC_SP_ID") %>' Visible="false"></asp:Label>
    
                                    </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="">                   
                                     <ItemTemplate>
                                            <asp:HyperLink ID="HyperLink2" runat="server" Font-Underline="false" Target="_blank"
                                           NavigateUrl='<%# Eval("AMC_ID", "../Maintenance/GetContract.aspx?ID={0}") %>'
                                           Text="Contract Copy"></asp:HyperLink>
                                     </ItemTemplate>
                                      <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" Font-Underline="false" />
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
          <asp:Panel ID="Panel3" runat="server" Width="600px" Height="30px" BorderColor="Green" BorderWidth="1px" CssClass="pnl">
       
            <asp:Label ID="lblmsg" runat="server" Text=""></asp:Label>
           
        </asp:Panel>
        </td>
        </tr>
        </table>
         </asp:View>
         <asp:View ID="View3" runat="server">
          <table style=" font-size:12px; width:97%;" cellpadding="0" cellspacing="0">
        <tr>
        <td colspan="3" align="left" style=" padding-right:1px;">
        <div style=" background-color:#DCE2E8; float:right; width:400px; height:30px; margin-right:0px; padding-top:2px;">
&nbsp;Contract.No :&nbsp;<asp:TextBox ID="txtRenewNo" runat="server" Width="100px"></asp:TextBox>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtRenewNo"
  runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>
 Date :&nbsp;<asp:TextBox ID="txtRenewDate" runat="server" Width="100px"></asp:TextBox>
                <asp:Image ID="Image1" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="16px"/>
            <asp:CalendarExtender ID="CalendarExtender1" runat="server" 
                    PopupButtonID="Image1" TargetControlID="txtRenewDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
          
            <asp:RequiredFieldValidator ID="RequiredFieldValidator7" ControlToValidate="txtRenewDate"
                                                runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>      
        <asp:CompareValidator ID="CompareValidator1" runat="server"
    ControlToValidate="txtRenewDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>                    
</div>
        </td>
        </tr>
         <tr>
       <td class="td1" align="left">&nbsp;</td>
       <td colspan="2" align="left" style="padding:5px;">
       <asp:Label ID="lblRenewMessageView3" runat="server" Text=""></asp:Label>
       
       </td>
        </tr>
        <tr valign="top">
         <td colspan="3" align="left" style=" vertical-align:top;">
          <table style=" font-size:12px; width:100%;" cellpadding="0" cellspacing="0">
          <tr valign="top">
           <td align="left" style=" width:70%; vertical-align:top;">
           <table style=" vertical-align:top; font-size:12px; width:100%;" cellpadding="0" cellspacing="0">
                 <tr>
        <td class="td1" align="left">Service Provider</td>
       
        <td class="td3" align="left">
         <asp:DropDownList ID="ddlRenewProvider" runat="server" DataTextField="sp_name" DataValueField="sp_id" 
                      AppendDataBoundItems="true" Height="20px" Width="150px">
                  </asp:DropDownList>
                   <asp:CustomValidator ID="CustomValidator3" runat="server" 
                   ControlToValidate="ddlRenewProvider" ValidateEmptyText="true"  Font-Size="11px"
                   ClientValidationFunction="CustomValidator2_SeverValidate" 
                   ErrorMessage="Select a Provider" ValidationGroup="a">
                  </asp:CustomValidator>      
            </td>
        <td>  </td>
        </tr>
          <tr>
        <td class="td1" align="left">Start Date</td>     
        <td class="td3" align="left">
             <asp:TextBox ID="txtStartDate" runat="server"></asp:TextBox>
                <asp:Image ID="Image2" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="16px"/>
             <asp:CalendarExtender ID="txtStartDate_CalendarExtender" runat="server"  PopupButtonID="Image2" TargetControlID="txtStartDate" Format="dd/MM/yyyy">
        </asp:CalendarExtender> 
       <asp:CompareValidator ID="CompareValidator2" runat="server"
    ControlToValidate="txtStartDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>
            
            <asp:RequiredFieldValidator ID="RequiredFieldValidator8" ControlToValidate="txtStartDate"
                                                runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>            
         
        </td>
        <td>
         &nbsp;
               
        </td>
        </tr>
         <tr>
        <td class="td1" align="left">End Date</td>  
        <td class="td3" align="left">
          
         <asp:TextBox ID="txtEndDate" runat="server"></asp:TextBox>
                <asp:Image ID="Image4" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="16px"/>  
     
         <asp:CalendarExtender ID="CalendarExtender2" runat="server" 
                 PopupButtonID="Image4" TargetControlID="txtEndDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
         <asp:CompareValidator ID="CompareValidator3" runat="server"
    ControlToValidate="txtEndDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator9" ControlToValidate="txtEndDate" ValidationGroup="a"
                                                runat="server"  ErrorMessage="*"></asp:RequiredFieldValidator>                   
       
        </td>
        <td>
         &nbsp;
        </td>
        </tr>
       <tr>
        <td class="td1" align="left">No of Visit</td>   
        <td class="td3" align="left">
            <asp:TextBox ID="txtNoofVisit" runat="server" CssClass="txt" Width="100px"></asp:TextBox>
              <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtNoofVisit" 
                  ErrorMessage="Required" ValidationGroup="a"></asp:RequiredFieldValidator>
          <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                            ControlToValidate="txtNoofVisit" ErrorMessage="Only number allowed" 
                            ValidationExpression="^\d+$" 
                            ValidationGroup="a"></asp:RegularExpressionValidator> 
            </td>
        
        </tr>
        
         <tr>
        <td class="td1" align="left">Amount</td>   
        <td class="td3" align="left">
            <asp:TextBox ID="txtRenewAmount" runat="server" CssClass="txt" Width="100px"></asp:TextBox>
              <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ControlToValidate="txtRenewAmount" 
                  ErrorMessage="Required" ValidationGroup="a"></asp:RequiredFieldValidator>
          <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" 
                            ControlToValidate="txtRenewAmount" ErrorMessage="Only number allowed" 
                            ValidationExpression="^\d{1,10}(\.\d{1,2})?$" 
                            ValidationGroup="a"></asp:RegularExpressionValidator> 
            </td>
        <td> </td>
        </tr>
          <tr>
        <td class="td1" align="left">Description</td>   
        <td colspan="2" align="left" style=" padding-top:2px;">
      <asp:TextBox ID="txtRenewDesc" runat="server" TextMode="MultiLine" Width="200px" Height="50px" CssClass="bigtxt"></asp:TextBox> 
            </td>
     
        </tr>
        <tr>
        <td align="left" colspan="3" style=" font-size:13px; text-decoration:underline;
          color:Maroon;">Asset Detail</td>  
        </tr>
        <tr>
        <td align="left" colspan="3">
         <asp:UpdatePanel ID="UpdatePanel4" runat="server">
         <ContentTemplate>
             <div style="vertical-align:top; float:left; width:90%; height:25px; padding-top:2px;">

&nbsp;Particular&nbsp;
 <asp:DropDownList ID="ddlOption" runat="server">
                 <asp:ListItem Value="0">Select One</asp:ListItem>
                 <asp:ListItem Value="ASST_BRCD">Barcode</asp:ListItem>
                 <asp:ListItem Value="ASST_INST_SL_NO">Serial Number</asp:ListItem>
                 <asp:ListItem Value="ASST_MDL_NO">Model Number</asp:ListItem>
                
                 </asp:DropDownList>
&nbsp;&nbsp;
Value&nbsp;&nbsp;
                <asp:TextBox ID="txtValue" runat="server"></asp:TextBox>
              &nbsp;<asp:Button ID="btnAdd" runat="server" Text="Add" Width="50px"  ValidationGroup="x"
                  Height="20px" ToolTip="Add"  onclick="btnAdd_Click"  />
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator11" 
                   ControlToValidate="txtValue"
  runat="server" ValidationGroup="x" ErrorMessage="*"></asp:RequiredFieldValidator>
                
</div>
<div class="clear"></div>
<div> 
<asp:Label ID="lblView1Message" runat="server" Text="" 
Font-Size="12px" ForeColor="Red"></asp:Label>
 </div>
<div class="clear"></div>
<div style=" overflow:auto; width:50%; border:1px solid gray; vertical-align:top; margin-top:5px; min-height:100px;">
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
                                
                                    <asp:BoundField DataField="Value" HeaderText="Value"
                                        ReadOnly="True" SortExpression="Value">
                                           <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                         </asp:BoundField> 
                                        
                                    <asp:BoundField DataField="Field" HeaderText="Field" 
                                        SortExpression="Field">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="FLD_NO" HeaderText="Field"  
                                       HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"  
                                        SortExpression="FLD_NO">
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
        
         <tr>
        <td class="td1" align="left"></td>   
        <td colspan="2" align="left" style=" padding-top:10px;">
            <asp:Button ID="btnRenew" runat="server" Text="Renew" OnClick="btnRenew_Click" Width="100px" />
            &nbsp; &nbsp;&nbsp;
             <asp:Button ID="btnBack" runat="server" Text="Back" OnClick="btnBack_Click" Width="100px" />
            </td>
     
        </tr>
         </table>
           </td>
            <td align="left" style=" width:30%; vertical-align:top;">
          <div style=" height:20px; width:100%;
               float:left; font-size:17px; font-weight:bold; text-decoration:underline; 
               color:Maroon; margin-bottom:5px;">
               Upload Contract File
               </div>
         
           <asp:UpdatePanel ID="UpdatePanel3" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div style=" padding-top:10px; border:2px solig gray;">
               
             <asp:FileUpload ID="FileUpload1" Font-Size="11px" runat="server"/>
           
            <br />
            <asp:Label ID="lblfileName" runat="server" Text="" Font-Bold="true"></asp:Label>
            </div>
            </ContentTemplate>
            <Triggers>
           <asp:PostBackTrigger ControlID="btnRenew" />
         
           </Triggers>
            </asp:UpdatePanel>
          
          
          </td>
          </tr>
          </table>
         </td>
        </tr>

        </table>
         </asp:View>
     </asp:MultiView>
     

    </ContentTemplate>
     <Triggers>
  <asp:PostBackTrigger ControlID="GrvContract" />
  </Triggers>
    </asp:UpdatePanel>
</asp:Content>
