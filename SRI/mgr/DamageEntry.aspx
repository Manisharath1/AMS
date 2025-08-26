<%@ page title="" language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_DamageEntry, App_Web_emiko-ta" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<script language="javascript" type="text/javascript">
    function CustomValidator1_SeverValidate(sender,args)
      {
         if(args.Value!="0")  
            args.IsValid = true;
        else
            args.IsValid = false;
      }
</script>
<style type="text/css">
   .brcd{ text-align:center; font-size:15px; font-weight:bold; width:200px; height:20px;margin-left:95px;}
     .hidenColumn{ display:none;}
    .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;}
.td1{ width:148px; padding-top:2px; padding-left:30px;}
.td2{ width:2px;}
.td3{ width:200px; padding-top:2px;}
.pnl{ margin-top:10px; margin-left:5px; padding:10px;}
.pnl2{ padding:5px;}
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MANAGEMENT</a></span>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Damage Entry</span>

 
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
<asp:Content ID="Content6" ContentPlaceHolderID="RightPart" Runat="Server">
 <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
    <ContentTemplate>
      
     <asp:MultiView ID="MultiView1" runat="server">
     
        <asp:View ID="View1" runat="server">
        <table style=" width:97%;" cellpadding="0" cellspacing="0">
        <tr>
        <td colspan="4" align="left">
        <div style=" background-color:#DCE2E8; float:right; font-size:11px; width:380px; height:30px; margin-right:0px; padding-top:2px;">
&nbsp;&nbsp;&nbsp;Damage Entry No &nbsp;<asp:TextBox ID="txtVoucherNo" runat="server" Width="100px"></asp:TextBox>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator4" ControlToValidate="txtVoucherNo"
  runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>
 Date 
<asp:TextBox ID="txtDate" runat="server" Width="100px"></asp:TextBox>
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
       <td colspan="3" align="left" style=" padding:5px;">
        <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
        
       </td>
        </tr>
         <tr>
        <td class="td1" align="left">Supervised by<b style=" color:Red;vertical-align:middle;">*</b></td>
        <td  class="td2" align="left"></td>
        <td class="td3" align="left">
            <asp:TextBox ID="txtSupervisedBy" runat="server"  Width="200px"></asp:TextBox>
            
            </td>
        <td>
         <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtSupervisedBy" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
        
                            
           
        </td>
        </tr>
          <tr>
        <td class="td1" align="left">Description&nbsp;&nbsp;</td>
        <td  class="td2" align="left"></td>
        <td colspan="2" align="left">
      <asp:TextBox ID="txtDesc" runat="server" TextMode="MultiLine" Width="200px" Height="30px"></asp:TextBox> 
            </td>
     
        </tr>
     <tr>
     <td colspan="4" align="left" style=" padding:0; height:330px;">
         <asp:UpdatePanel ID="UpdatePanel4" runat="server">
         <ContentTemplate>
             <div style=" padding-left:25px; vertical-align:top; float:left; width:450px; height:25px; padding-top:2px;">
&nbsp;Barcode&nbsp;<asp:TextBox ID="txtBracode" runat="server" CssClass="brcd"></asp:TextBox>

              &nbsp;<asp:Button ID="btnAdd" runat="server" Text="Add" Width="50px"  ValidationGroup="x"
                  Height="20px" ToolTip="Add" onclick="btnAdd_Click"  />
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtBracode"
  runat="server" ValidationGroup="x" ErrorMessage="*"></asp:RequiredFieldValidator>
                
</div>
<div> 
<asp:Label ID="lblBrcdMessage" runat="server" Text="" 
Font-Size="11px" ForeColor="Red"></asp:Label>
 </div>
<div class="clear"></div>
<div style=" vertical-align:top; margin-top:5px; min-height:300px;">
 <asp:GridView ID="grvBarcodeDetail" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="20" Width="100%" 
                
                onrowdeleting="grvBarcodeDetail_RowDeleting" 
                onpageindexchanging="grvBarcodeDetail_PageIndexChanging" 
                 PagerSettings-Mode="NextPreviousFirstLast" PagerSettings-NextPageText="Next"
                  PagerSettings-PreviousPageText="Previous" 
               PagerSettings-FirstPageText="First" PagerSettings-LastPageText="Last" PagerStyle-BorderStyle="NotSet">
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns> 
                                 <asp:BoundField DataField="DMGD_SLNO" HeaderText="Slno"
                                        ReadOnly="True" SortExpression="DMGD_SLNO"> 
                                           <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField> 
                                    <asp:BoundField DataField="ASST_BRCD" HeaderText="Barcode"
                                        ReadOnly="True" SortExpression="ASST_BRCD">
                                           <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField> 
                                         <asp:BoundField DataField="asst_id" HeaderText="Asset Id"  HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        SortExpression="asst_id">
                                         <HeaderStyle HorizontalAlign="Center" Width="1px" />
                                        <ItemStyle HorizontalAlign="Center" Width="1px" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="ASST_NAME" HeaderText="Asset Name" 
                                        SortExpression="ASST_NAME">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="ASST_INR_VALUE" HeaderText="Amount" 
                                        SortExpression="ASST_INR_VALUE">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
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
         <asp:PostBackTrigger  ControlID="btnAdd"/>
         <asp:PostBackTrigger ControlID="grvBarcodeDetail" />
         </Triggers>
         </asp:UpdatePanel>
  
     </td>
     </tr>
        </table>
        </asp:View>
        <asp:View ID="View2" runat="server">
          <div style=" width:100%; height:40px;">
    <div style=" width:80%; height:90%; float:left; text-align:left; ">
    &nbsp; 
                                       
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


         <asp:GridView ID="GrvDamage" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                DataKeyNames="DMG_ETRY_ID" ForeColor="#333333" 
                                GridLines="None"  Font-Size="11px"
                                 PageSize="20" Width="100%" 
                 onrowdatabound="GrvDamage_RowDataBound"                  
                onrowcommand="GrvDamage_RowCommand" 
                onpageindexchanging="GrvDamage_PageIndexChanging" 
                 onrowdeleting="GrvDamage_RowDeleting"
                >
                <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    <asp:BoundField DataField="DMG_ETRY_ID" HeaderText="ID"
                                    HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="DMG_ETRY_ID" >
                                         <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                        </asp:BoundField>
                                    <asp:BoundField DataField="DMG_VRNO" HeaderText="Damage Entry No" 
                                        SortExpression="DMG_VRNO">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="DMG_ETRY_DATE" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}"
                                        SortExpression="DMG_ETRY_DATE">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="DMG_ETRY_EVL_BY" HeaderText="Supervised by" HtmlEncode="false"
                                        SortExpression="DMG_ETRY_EVL_BY">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   
                                    <asp:BoundField DataField="DMG_TOT_PCS" HeaderText="Total Pcs" 
                                        SortExpression="DMG_TOT_PCS" NullDisplayText="">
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
                                    <asp:Label ID="lblfyr" runat="server" Text='<%# Bind("fyr_id") %>' Visible="false"></asp:Label>
                                   <asp:ImageButton ID="ImageButton1" runat="server"
                                         ImageUrl="~/images/del2.png" CommandName="delete"
                                         OnClientClick="if(confirm('Are you sure you want to delete !')){return true;}else{return false;}" />
                                    
                                    <asp:Label ID="lbldesc" runat="server" Text='<%# Bind("dmg_desc") %>' Visible="false"></asp:Label>

                                        
                                    </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" Font-Bold="True" ForeColor="White" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White"
                                 Font-Size="12px" Font-Names="Verdana" 
                                 HorizontalAlign="Left"/>
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                            </asp:GridView>
            <asp:HiddenField ID="hdnid" runat="server" />
              <asp:HiddenField ID="hdnFyr" runat="server" />
        </asp:View>
         <asp:View ID="View3" runat="server">
          <table style=" width:90%; margin-top:50px;" cellpadding="0" cellspacing="0">
        <tr>
        <td>
          <asp:Panel ID="Panel2" runat="server" Width="600px" Height="30px" BorderColor="Green" BorderWidth="1px" CssClass="pnl">
       
            <asp:Label ID="lblmsg" runat="server" Text=""></asp:Label><br />
           <asp:LinkButton ID="lnkback" runat="server" onclick="lnkback_Click">Back</asp:LinkButton>
        </asp:Panel>
        </td>
        </tr>
        </table>
         </asp:View>
    </asp:MultiView>
    
    </ContentTemplate>
    <Triggers>
  <asp:PostBackTrigger ControlID="GrvDamage" />
  </Triggers>
    </asp:UpdatePanel>
</asp:Content>

