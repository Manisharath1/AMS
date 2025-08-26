<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_AMC, App_Web_xrfagct4" title="" culture="en-GB" %>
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
.td1{ width:100px; padding-top:2px;}
.td2{ width:2px;}
.td3{ width:350px; padding-top:2px;}
.pnl{ margin-top:10px; margin-left:5px; padding:10px;}
.pnl2{ padding:5px;}

</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MAINTENANCE</a></span>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Contract Entry</span>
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
        <table style=" font-size:12px; width:97%;" cellpadding="0" cellspacing="0">
        <tr>
        <td colspan="3" align="left" style=" padding-right:1px;">
        <div style=" background-color:#DCE2E8; float:right; width:400px; height:30px; margin-right:0px; padding-top:2px;">
&nbsp;Contract No :&nbsp;<asp:TextBox ID="txtContract" runat="server" Width="100px"></asp:TextBox>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator4" ControlToValidate="txtContract"
  runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>
 Date :&nbsp;<asp:TextBox ID="txtDate" runat="server" Width="100px"></asp:TextBox>
                <asp:Image ID="Image1" runat="server" ImageUrl="~/images/dateimage.bmp"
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
       <td class="td1" align="left">&nbsp;</td>
       <td colspan="2" align="left" style="padding:5px;">
       <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
       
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
         <asp:DropDownList ID="ddlProviderName" runat="server" DataTextField="sp_name" DataValueField="sp_id" 
                      AppendDataBoundItems="true" Height="20px" Width="150px">
                  </asp:DropDownList>
                   <asp:CustomValidator ID="CustomValidator2" runat="server" 
                   ControlToValidate="ddlProviderName" ValidateEmptyText="true"  Font-Size="11px"
                   ClientValidationFunction="CustomValidator2_SeverValidate" 
                   ErrorMessage="Select a Provider" ValidationGroup="a">
                  </asp:CustomValidator>      
            </td>
       
        </tr>
          <tr>
        <td class="td1" align="left">Start Date</td>     
        <td class="td3" align="left">
             <asp:TextBox ID="txtStartDate" runat="server"></asp:TextBox>
                <asp:Image ID="Image2" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="16px"/>
             <asp:CalendarExtender ID="txtStartDate_CalendarExtender" runat="server"  PopupButtonID="Image2" TargetControlID="txtStartDate" Format="dd/MM/yyyy">
        </asp:CalendarExtender> 
       <asp:CompareValidator ID="CompareValidator1" runat="server"
    ControlToValidate="txtStartDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>
            
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txtStartDate"
                                                runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>            
         
        </td>
        
        </tr>
         <tr>
        <td class="td1" align="left">End Date</td>  
        <td class="td3" align="left">
          
         <asp:TextBox ID="txtEndDate" runat="server"></asp:TextBox>
                <asp:Image ID="Image3" runat="server" ImageUrl="~/images/dateimage.bmp"
            Width="16px"/>  
     
         <asp:CalendarExtender ID="CalendarExtender1" runat="server" 
                 PopupButtonID="Image3" TargetControlID="txtEndDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
         <asp:CompareValidator ID="CompareValidator2" runat="server"
    ControlToValidate="txtEndDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtEndDate" ValidationGroup="a"
                                                runat="server"  ErrorMessage="*"></asp:RequiredFieldValidator>                   
       
        </td>
       
        </tr>
        <tr>
        <td class="td1" align="left">No of Visit</td>   
        <td class="td3" align="left">
            <asp:TextBox ID="txtNoofVisit" runat="server" CssClass="txt" Width="100px"></asp:TextBox>
              <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtNoofVisit" 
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
            <asp:TextBox ID="txtAmount" runat="server" CssClass="txt" Width="100px"></asp:TextBox>
              <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtAmount" 
                  ErrorMessage="Required" ValidationGroup="a"></asp:RequiredFieldValidator>
          <asp:RegularExpressionValidator ID="RegularExpressionValidator11" runat="server" 
                            ControlToValidate="txtAmount" ErrorMessage="Only number allowed" 
                            ValidationExpression="^\d{1,10}(\.\d{1,2})?$" 
                            ValidationGroup="a"></asp:RegularExpressionValidator> 
            </td>
      
        </tr>
         
          <tr>
        <td class="td1" align="left">Description</td>   
        <td class="td3" align="left" style=" padding-top:2px;">
      <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Width="200px" Height="50px" CssClass="bigtxt"></asp:TextBox> 
            </td>
     
        </tr>
        <tr>
        <td align="left" colspan="2" style=" font-size:13px; text-decoration:underline;
          color:Maroon;">Asset Detail</td>  
        </tr>
         <tr>
        <td align="left" colspan="2">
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
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator2" 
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
                                
                                   
                                        
                                    <asp:BoundField DataField="Field" HeaderText="Particular" 
                                        SortExpression="Field">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="Value" HeaderText="Value"
                                        ReadOnly="True" SortExpression="Value">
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
                                    <asp:BoundField DataField="CNTRC_NO" HeaderText="Contract No" 
                                        SortExpression="CNTRC_NO">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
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
                                    <asp:BoundField DataField="SP_NAME" HeaderText="Service Provider" 
                                        SortExpression="SP_NAME">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="AMC_NO_OF_VISIT" HeaderText="No of Visit" 
                                        SortExpression="AMC_NO_OF_VISIT">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:ButtonField ButtonType="Link" CommandName="show" 
                                        HeaderStyle-HorizontalAlign="Center" Text="Edit">
                                       <HeaderStyle HorizontalAlign="Center" />
                                       <ControlStyle Font-Underline="false" ForeColor="#3333CC" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:ButtonField>
                                    
                                    <asp:TemplateField>
                                    <ItemTemplate>
                                  
                                     
                                     <asp:Label ID="lblfyr" runat="server" Text='<%# Bind("FYR_ID") %>' Visible="false"></asp:Label>
                                     <asp:Label ID="lblprovider" runat="server" Text='<%# Bind("AMC_SP_ID") %>' Visible="false"></asp:Label>
                                     
                                    </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="">                   
                                     <ItemTemplate>
                                        <asp:HyperLink ID="HyperLink2" runat="server" Font-Underline="false"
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
               <asp:HiddenField ID="hdnImageName" runat="server" />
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
    </ContentTemplate>
    <Triggers>
  <asp:PostBackTrigger ControlID="GrvContract" />
  </Triggers>
    </asp:UpdatePanel>

</asp:Content>

