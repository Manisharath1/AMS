<%@ page title="" language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_AssetEntry, App_Web_h5it1foa" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
 <script language="javascript" type="text/javascript">
     function ValidateList(source, args) {
         var chkListModules = document.getElementById('<%= chkIndenter.ClientID %>');
         var chkListinputs = chkListModules.getElementsByTagName("input");
         for (var i = 0; i < chkListinputs.length; i++) {
             if (chkListinputs[i].checked) {
                 args.IsValid = true;
                 return;
             }
         }
         args.IsValid = false;
     }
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
    function CustomValidator3_SeverValidate(sender, args) {
        if (args.Value != "0")
            args.IsValid = true;
        else
            args.IsValid = false;
    }
    function CustomValidator4_SeverValidate(sender, args) {
        if (args.Value != "0")
            args.IsValid = true;
        else
            args.IsValid = false;
    }
    function CustomValidator5_SeverValidate(sender, args) {
        if (args.Value != "0")
            args.IsValid = true;
        else
            args.IsValid = false;
    }
    function CustomValidator6_SeverValidate(sender, args) {
        if (args.Value != "0")
            args.IsValid = true;
        else
            args.IsValid = false;
    }
</script>
<style type="text/css">
    .lAlign{ text-align:left;}
    .rAlign{ text-align:right;}
    .grv{ overflow:scroll;}
    .hidenColumn{ display:none;}
    .tbl{ font-family:Microsoft Sans Serif; font-size:11px; width:100%;}
.txtFont{ font-size:12px;font-family:Microsoft Sans Serif;}
.pnl{ margin-top:10px; margin-left:5px; padding:10px;}
.pnl2{ padding:5px;}
.td1
{
    width:35%;
    text-align:left;
}
.td2
{
    width:1%;
     text-align:left;
}
.td3
{
    width:64%;
    padding-left:0px;
     text-align:left;
}
.td4
{
   width:30%;
    text-align:left;
}
.td5
{
   width:69%;
    text-align:left;
}
.td6
{
   width:120px;
    text-align:left;
}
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
 .overlay img{ margin-top:300px; margin-right:500px;}
 .ajax__tab_xp .ajax__tab_active .ajax__tab_tab
    {
        color: #000000 !important;
      
       
    }
    .ajax__tab_xp .ajax__tab_tab
    {          
        width:150px; 
        height:30px;   
    }
    .btnColor
    {
        background-color: Gray;
        color: White;
    }
     .ajax__tab_xp .ajax__tab_tab.ajax__tab_outer.ajax__tab_inner
    {
         background-color:Green;
    }
    .tabpanel{ height:35px;}
          .cpHeader
        {
            color: #555353;
            background-color: #DCE2E8;
            font: bold 11px auto "Trebuchet MS", Verdana;
            font-size: 12px;
            cursor: pointer;
            width:99%;
            height:18px;
            padding: 4px;            
        }
        .cpBody
        {
            background-color: #ffffff;
            font: normal 11px auto Verdana, Arial;
            border: 1px gray;                
            width:99%;
            padding: 4px;
            padding-top: 7px; 
           
        }  
        
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MANAGEMENT</a></span>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Asset Entry</span>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel2" runat="server">
    <ContentTemplate>
     <ul class="action">
	<li class="liRightBrd"><asp:ImageButton ID="lnkSave" runat="server"  ValidationGroup="a" ToolTip="Save"
            ImageUrl="~/images/save2.png" CssClass="fnt" onclick="lnkSave_Click" /></li>
    <li class="liRightBrd"><asp:ImageButton ID="lnkPrint" runat="server" ToolTip="Print"
            ImageUrl="~/images/print2.png" CssClass="fnt" onclick="lnkPrint_Click" /></li>
	
	<li class="liRightBrd"><asp:ImageButton ID="lnkUndo" runat="server" ToolTip="Back"
            ImageUrl="~/images/back.png" CssClass="fnt" onclick="lnkUndo_Click" /></li>
    <li class="liRightBrd"><asp:ImageButton ID="lnkFirst" runat="server" ToolTip="First"
            ImageUrl="~/images/goFirst.png" CssClass="fnt" 
            onclick="lnkFirst_Click"/></li>
	<li class="liRightBrd"><asp:ImageButton ID="lnkPrevious" runat="server" ToolTip="Previous"
            ImageUrl="~/images/goPrevious.png" CssClass="fnt" 
            onclick="lnkPrevious_Click"/></li>
	<li class="liRightBrd"><asp:ImageButton ID="lnkNext" runat="server" ToolTip="Next"
            ImageUrl="~/images/goNext.png" CssClass="fnt" onclick="lnkNext_Click" /></li>
    <li class="liRightBrd"><asp:ImageButton ID="lnkLast" runat="server" ToolTip="Last"
            ImageUrl="~/images/goLast.png" CssClass="fnt" 
            onclick="lnkLast_Click"/></li>
	 <li class="liRightBrd"><asp:ImageButton ID="lnkprint2" runat="server" ToolTip="Print"
            ImageUrl="~/images/print2.png" CssClass="fnt" onclick="lnkprint2_Click" /></li>
<li><asp:ImageButton ID="lnkcancel" runat="server" ImageUrl="~/images/cancel.png" CssClass="fnt"  
	 onclick="lnkcancel_Click" ToolTip="Cancel"></asp:ImageButton></li>
<li><asp:ImageButton ID="lnkNew" runat="server" ImageUrl="~/images/add.png" CssClass="fnt"  
	 onclick="lnkNew_Click" ToolTip="Add"></asp:ImageButton></li>

</ul>
    </ContentTemplate>
    <Triggers>
     <asp:PostBackTrigger ControlID="lnkSave" />
     <asp:PostBackTrigger ControlID="lnkPrint" />
    
     <asp:PostBackTrigger ControlID="lnkUndo" />
     <asp:PostBackTrigger ControlID="lnkFirst" />
     <asp:PostBackTrigger ControlID="lnkPrevious" />
     <asp:PostBackTrigger ControlID="lnkNext" />
     <asp:PostBackTrigger ControlID="lnkLast" />
       <asp:PostBackTrigger ControlID="lnkNew" />
     <asp:PostBackTrigger ControlID="lnkcancel" />
      <asp:PostBackTrigger ControlID="lnkprint2" />
    </Triggers>
    
    </asp:UpdatePanel>
</asp:Content>


<asp:Content ID="Content6" ContentPlaceHolderID="RightPart" Runat="Server">
 <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
    <ContentTemplate>
     <asp:MultiView ID="MultiView1" runat="server">
    
        <asp:View ID="View1" runat="server">
         <%--<div style=" width:100%; overflow:scroll; padding:0; margin:0;">
         </div>--%>
        <table class="tbl" cellpadding="0" cellspacing="0">
<tr>
<td style=" width:80%;">
<table cellpadding="0" cellspacing="0" style=" width:100%;">
<tr>
<td>
<div style=" float:left; margin-left:120px; padding-top:10px; "> 

<asp:Label ID="lblMessage" runat="server" Text="" Font-Bold="true" Font-Size="13px"></asp:Label></div>
<div style=" background-color:#DCE2E8; float:right; width:350px; height:30px; margin-right:10px; padding-top:2px;">
&nbsp;Packet No &nbsp;<asp:TextBox ID="txtpacCode" runat="server" Width="100px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtpacCode"
  runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>Date &nbsp;<asp:TextBox ID="txtDate" runat="server" Width="100px"></asp:TextBox><asp:Image ID="Image1" runat="server" ImageUrl="~/images/dateimage.bmp" Width="16px"/>
            <asp:CalendarExtender ID="txtDate_CalendarExtender" runat="server" 
                    PopupButtonID="Image1" TargetControlID="txtDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
          
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="txtDate"
                                                runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>  
           <asp:CompareValidator ID="dateValidator" runat="server"
    ControlToValidate="txtDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a">
</asp:CompareValidator>          
</div>
<div style="clear:both;"></div>
</td>
</tr>
</table>

</td>
</tr>
<tr>
<td style=" width:80%;">
               <asp:TabContainer ID="TabContainer1" runat="server"
                 activetabindex="1">
                <asp:TabPanel runat="server" HeaderText="TabPanel1" ID="TabPanel1" CssClass="tabpanel"
                 >
                <HeaderTemplate><div style="margin:0;">Purchase Details</div></HeaderTemplate>
                <ContentTemplate>
                <table cellpadding="0" cellspacing="0" style=" font-size:11px; width:100%;">
                <tr><td style="width:80%;">
                  <table cellpadding="1" cellspacing="0" style=" width:100%;">
<tr valign="top">
<td align="left" style=" width:30%;">
<table cellpadding="1" cellspacing="0" style=" width:100%;">
<tr>
<td class="td1">Supplier Name</td>
<td class="td2">:</td>
<td class="td3">
    <asp:TextBox ID="txtSupplierName" runat="server" Width="90%" Height="30px"
     TextMode="MultiLine" CssClass="txtFont"></asp:TextBox>
 </td>
 </tr>
 <tr>
 <td class="td1">Address</td>
<td class="td2">:</td>
<td class="td3"><asp:TextBox ID="txtSupplierAddress" runat="server" Width="90%"
 Height="30px" CssClass="txtFont"
        TextMode="MultiLine"></asp:TextBox></td>
 </tr>
 <tr>
 <td class="td1">Indian Agent </td>
<td class="td2">:</td>
<td class="td3"><asp:TextBox ID="txtAgent" runat="server" Width="90%" CssClass="txtFont"></asp:TextBox>

 </td>
 </tr>
 <tr>
 <td class="td1">Address</td>
<td class="td2">:</td>
<td class="td3">
<asp:TextBox ID="txtAgentAddress" runat="server" Width="90%" TextMode="MultiLine" CssClass="txtFont"></asp:TextBox>
</td>
 </tr>
</table>
</td>
<td align="left" style=" width:35%;" valign="top">
<table cellpadding="1" cellspacing="0" style=" width:100%;">
<tr>
<td class="td4">PO No/Date</td>
<td class="td2">:</td>
<td class="td5">
<asp:TextBox ID="txtPOno" runat="server" Width="50%" CssClass="txtFont"></asp:TextBox>
<asp:TextBox ID="txtPOdate" runat="server" Width="30%" CssClass="txtFont"></asp:TextBox>
<asp:Image ID="imgPOdate" runat="server" ImageUrl="~/images/dateimage.bmp" Width="16px" Height="14px"/>
<asp:CalendarExtender ID="CalendarExtender1" runat="server" 
  PopupButtonID="imgPOdate" TargetControlID="txtPOdate" Format="dd/MM/yyyy"></asp:CalendarExtender>
  <asp:CompareValidator ID="CompareValidator1" runat="server"
    ControlToValidate="txtPOdate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>
</td>
</tr>
<tr>
<td class="td4">Inv No/Date</td>
<td class="td2">:</td>
<td class="td5">
<asp:TextBox ID="txtInvNo" runat="server" Width="50%" CssClass="txtFont"></asp:TextBox>
<asp:TextBox ID="txtInvDate" runat="server" Width="30%" CssClass="txtFont"></asp:TextBox>
<asp:Image ID="imgInvdate" runat="server" ImageUrl="~/images/dateimage.bmp" Width="16px" Height="14px"/>
<asp:CalendarExtender ID="CalendarExtender4" runat="server" 
  PopupButtonID="imgInvdate" TargetControlID="txtInvDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
  <asp:CompareValidator ID="CompareValidator2" runat="server"
    ControlToValidate="txtInvDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>
</td>
</tr>
<tr>
<td class="td4">DC No/Date</td>
<td class="td2">:</td>
<td class="td5">
<asp:TextBox ID="txtDCno" runat="server" Width="50%" CssClass="txtFont"></asp:TextBox>
<asp:TextBox ID="txtDCdate" runat="server" Width="30%" CssClass="txtFont"></asp:TextBox>
<asp:Image ID="imgDCdate" runat="server" ImageUrl="~/images/dateimage.bmp" Width="16px" Height="14px"/>
<asp:CalendarExtender ID="CalendarExtender3" runat="server" 
  PopupButtonID="imgDCdate" TargetControlID="txtDCdate" Format="dd/MM/yyyy"></asp:CalendarExtender>
  <asp:CompareValidator ID="CompareValidator3" runat="server"
    ControlToValidate="txtDCdate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>
</td>
</tr>
<tr>
<td class="td4">Country of Origin</td>
<td class="td2">:</td>
<td class="td5">
<asp:TextBox ID="txtCountry" runat="server" Width="70%" CssClass="txtFont"></asp:TextBox>

 </td>
</tr>
<tr>
<td class="td4">Manufacturer</td>
<td class="td2">:</td>
<td class="td5">
<asp:TextBox ID="txtManufacturer" runat="server" Width="70%" CssClass="txtFont"></asp:TextBox>
 </td>
</tr>
</table>
</td>
<td align="left" style=" width:35%;" valign="top">
<table cellpadding="1" cellspacing="0" style=" width:100%;">
<tr>
<td class="td4">Receipt Date</td>
<td class="td2">:</td>
<td class="td5">
<asp:TextBox ID="txtReceiptDate" runat="server" Width="50%" CssClass="txtFont"></asp:TextBox>
<asp:Image ID="imgReceiptDate" runat="server" ImageUrl="~/images/dateimage.bmp" Width="16px" Height="14px" />
<asp:CalendarExtender ID="CalendarExtender2" runat="server" 
  PopupButtonID="imgReceiptDate" TargetControlID="txtReceiptDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
  <asp:CompareValidator ID="CompareValidator4" runat="server"
    ControlToValidate="txtReceiptDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>
</td>
</tr>
<tr>
<td class="td4">Unpacking Date</td>
<td class="td2">:</td>
<td class="td5">
<asp:TextBox ID="txtUnpackDate" runat="server" Width="50%" CssClass="txtFont"></asp:TextBox>
<asp:Image ID="imgUnpackDate" runat="server" ImageUrl="~/images/dateimage.bmp" Width="16px" Height="14px"/> 
<asp:CalendarExtender ID="CalendarExtender5" runat="server" 
  PopupButtonID="imgUnpackDate" TargetControlID="txtUnpackDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
   <asp:CompareValidator ID="CompareValidator5" runat="server"
    ControlToValidate="txtUnpackDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>
</td>
</tr>
<tr>
<td class="td4">Payment head <b style=" color:Red;vertical-align:middle;">*</b></td>
<td class="td2">:</td>
<td class="td5">
    <asp:DropDownList ID="ddlPaymenthead" runat="server" DataTextField="dept_name" DataValueField="dept_id"
                      AppendDataBoundItems="true" Height="20px" Width="80%" AutoPostBack="true"  
                     >
                  </asp:DropDownList>
 
  </td>
</tr>
</table>
</td>
</tr>
<tr><td colspan="3" style=" height:10px;"></td></tr>
<tr>
<td colspan="3">
<table cellpadding="0" cellspacing="0" width="100%">
<tr>
<td align="left" style=" width:30%;" valign="top">
<fieldset style="width:90%;height:160px;">
    <legend>Additional Information :</legend>
    <asp:TextBox ID="txtNarration" runat="server" Width="95%" TextMode="MultiLine" Height="140px"></asp:TextBox>
    </fieldset>
</td>
<td align="left" style=" width:35%;" valign="top">
<fieldset style="width:90%; height:160px;">
    <legend>Total Value :</legend>
      <table style=" font-size:11px; width:100%; overflow:scroll;" cellpadding="1" cellspacing="0">
  <tr valign="top">
   <td style="width:40%;" align="left">Total Qty</td>
  <td style="width:2%;" align="left">:</td>
  <td style="width:58%;" align="left">
   <asp:TextBox ID="txtTotQty" runat="server" Width="80%" Font-Size="10px" Enabled="false"></asp:TextBox>
  </td>
  </tr>
  <tr>
   <td style="width:40%;" align="left">Order Price</td>
  <td style="width:2%;" align="left">:</td>
  <td style="width:58%;" align="left">
   <asp:TextBox ID="txtTotOrderPrice" runat="server" Width="80%" Font-Size="10px" Enabled="false"></asp:TextBox>
  </td>
  </tr>
  <tr>
   <td style="width:40%;" align="left">Invoice Price</td>
  <td style="width:2%;" align="left">:</td>
  <td style="width:58%;" align="left">
   <asp:TextBox ID="txtTotInvoicePrice" runat="server" Width="80%" Font-Size="10px" Enabled="false"></asp:TextBox>
  </td>
  </tr>
 
  </table>
    </fieldset>
</td>
<td align="left" style=" width:35%;" valign="top">
<fieldset style="width:95%;height:160px;">
 <legend>Total Value :</legend>
   <table style=" font-size:11px; width:100%; overflow:scroll;" cellpadding="1" cellspacing="0">
     <tr valign="top">
   <td style="width:40%;" align="left">Base value [INR]</td>
  <td style="width:2%;" align="left">:</td>
  <td style="width:50%;" align="left">
   <asp:TextBox ID="txtTotBaseValue" runat="server" Width="80%" Font-Size="10px" Enabled="false"></asp:TextBox>
  </td>
  </tr>
  <tr>
   <td style="width:40%;" align="left">Custom Duty</td>
  <td style="width:2%;" align="left">:</td>
  <td style="width:58%;" align="left">
   <asp:TextBox ID="txtTotCustomDuty" runat="server" Width="80%" Font-Size="10px" Enabled="false"></asp:TextBox>
  </td>
  </tr>
  <tr>
   <td style="width:40%;" align="left">ET</td>
  <td style="width:2%;" align="left">:</td>
  <td style="width:58%;" align="left">
   <asp:TextBox ID="txtTotET" runat="server" Width="80%" Font-Size="10px" Enabled="false"></asp:TextBox>
  </td>
  </tr>
  <tr>
   <td style="width:40%;" align="left">C & F Agent Commission</td>
  <td style="width:2%;" align="left">:</td>
  <td style="width:58%;" align="left">
   <asp:TextBox ID="txtTotAgentCommission" runat="server" Width="80%" Font-Size="10px" Enabled="false"></asp:TextBox>
  </td>
  </tr>
   <tr>
   <td style="width:40%;" align="left">Agency Commission</td>
  <td style="width:2%;" align="left">:</td>
  <td style="width:58%;" align="left">
   <asp:TextBox ID="txtTotAgencyCommission" runat="server" Width="80%" Font-Size="10px" Enabled="false"></asp:TextBox>
  </td>
  </tr>
   <tr>
   <td style="width:40%;" align="left">Other Charge</td>
  <td style="width:2%;" align="left">:</td>
  <td style="width:58%;" align="left">
   <asp:TextBox ID="txtTotOtherChrg" runat="server" Width="80%" Font-Size="10px" Enabled="false"></asp:TextBox>
  </td>
  </tr>
  <tr>
   <td style="width:40%;" align="left">Total Purchase Value</td>
  <td style="width:2%;" align="left">:</td>
  <td style="width:58%;" align="left">
   <asp:TextBox ID="txtTotPayableInINR" runat="server" Width="80%" Font-Size="10px" Enabled="false"></asp:TextBox>
  </td>
  </tr>
    </table>
</fieldset>
</td>
</tr>

</table>
</td></tr>
</table>
                </td></tr>
                <tr>
<td align="right " style=" padding-top:5px; width:80%;">

    <asp:Button ID="btnNextToTab2" runat="server" Text="Next" Width="80px" onclick="btnNextToTab2_Click"/>
</td>
</tr>
                </table>
             
                </ContentTemplate>
                </asp:TabPanel>
                 <asp:TabPanel runat="server" HeaderText="TabPanel2" ID="TabPanel2">
                <HeaderTemplate>Asset Detail</HeaderTemplate>
                <ContentTemplate>
                 <table style="width:100%; font-size:11px;" cellpadding="0" cellspacing="0">
                 
<tr>
<td style=" padding-top:5px; width:100%;" valign="top" align="center">
<table style="width:95%;" cellpadding="0" cellspacing="0">
<tr valign="top">
<td style="width:50%;">
<table style=" width:100%;" cellpadding="1" cellspacing="0">

<tr valign="top">
<td style="width:20%;" align="left">Asset Group <b style=" color:Red;vertical-align:bottom;">*</b></td>
<td style="width:2%;" align="left"></td>
<td style="width:65%;" align="left">
 <asp:DropDownList ID="ddlAssetGroup" runat="server" DataTextField="agrp_name" DataValueField="agrp_id" 
                      AppendDataBoundItems="True" Height="20px" Width="50%" 
                       AutoPostBack="True" Font-Size="10px" TabIndex="1"
        onselectedindexchanged="ddlAssetGroup_SelectedIndexChanged">
                  </asp:DropDownList>
         <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                            ControlToValidate="ddlAssetGroup" ErrorMessage="*" InitialValue="0"
                             ValidationGroup="p"></asp:RequiredFieldValidator>
</td>
</tr>
<tr>
<td style="width:20%;" align="left">Asset Name <b style=" color:Red; vertical-align:bottom;">*</b></td>
<td style="width:2%;" align="left"></td>
<td style="width:65%;" align="left">
 <asp:DropDownList ID="ddlAsset" runat="server" DataTextField="asst_name"
  DataValueField="asst_id" Font-Size="10px" TabIndex="2"
                      AppendDataBoundItems="True" Height="20px" Width="50%">
                  </asp:DropDownList>

         <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server"
                            ControlToValidate="ddlAsset" ErrorMessage="*" InitialValue="0"
                             ValidationGroup="p"></asp:RequiredFieldValidator>
   </td>
</tr>
<tr>
<td style="width:20%;" align="left">Brand Name</td>
<td style="width:2%;" align="left"></td>
<td style="width:65%;" align="left">
    <asp:TextBox ID="txtBrand" runat="server" CssClass="txtFont" TabIndex="3" Width="50%"></asp:TextBox>
</td>
</tr>
<tr>
<td style="width:20%;" align="left">Quantity<b style=" color:Red;vertical-align:bottom;">*</b></td>
<td style="width:2%;" align="left"></td>
<td style="width:65%;" align="left">
<asp:TextBox ID="txtQty" runat="server" CssClass="txtFont" TabIndex="4" Width="100px"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                            ControlToValidate="txtQty" ErrorMessage="*" 
                            ValidationGroup="p"></asp:RequiredFieldValidator>

</td>
</tr>
<tr>
<td style="width:20%;" align="left">LC No/Date</td>
<td style="width:2%;" align="left"></td>
<td style="width:65%;" align="left">
<asp:TextBox ID="txtLCno" runat="server" Width="100px" CssClass="txtFont" TabIndex="5"></asp:TextBox>
<asp:TextBox ID="txtLCDate" runat="server" Width="70px" CssClass="txtFont" TabIndex="6"></asp:TextBox>
<asp:Image ID="imgLCdate" runat="server" ImageUrl="~/images/dateimage.bmp" Width="16px" Height="14px"/>
<asp:CalendarExtender ID="CalendarExtender6" runat="server" 
  PopupButtonID="imgLCdate" TargetControlID="txtLCDate" Format="dd/MM/yyyy" 
        Enabled="True"></asp:CalendarExtender>
   <asp:CompareValidator ID="CompareValidator9" runat="server"
    ControlToValidate="txtLCDate" 
    ErrorMessage="Mention valid date."
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="p"></asp:CompareValidator>
</td>
</tr>
<tr><td colspan="3" style=" height:10px;">&nbsp;</td></tr>
<tr>
<td style="width:20%;" align="left">Order Price <b style=" color:Red;vertical-align:middle;">*</b></td>
<td style="width:2%;" align="left"></td>
<td style="width:65%;" align="left">
<asp:TextBox ID="txtOP" runat="server" Width="150px"  AutoPostBack="True" TabIndex="7"
CssClass="txtFont" ontextchanged="txtOP_TextChanged"></asp:TextBox>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server"
                            ControlToValidate="txtOP" ErrorMessage="*" ValidationGroup="p"></asp:RequiredFieldValidator>
 <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                            ControlToValidate="txtOP" ErrorMessage="Only decimal value allow." 
                            ValidationExpression="^(((([0-9]{1,5},)([0-9]{3},)*[0-9]{3})|[0-9]{1,7})(\.[0-9]{1,2})?)$" 
                            ValidationGroup="p"></asp:RegularExpressionValidator>
</td>
</tr>
<tr>
<td style="width:20%;" align="left">Base Value/Currency <b style=" color:Red;vertical-align:middle;">*</b></td>
<td style="width:2%;" align="left"></td>
<td style="width:65%;" align="left">
<asp:TextBox ID="txtBaseValue" runat="server" Width="100px" AutoPostBack="True" 
CssClass="txtFont" TabIndex="8" ontextchanged="txtBaseValue_TextChanged"></asp:TextBox>
 <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server"
                            ControlToValidate="txtBaseValue" ErrorMessage="*"
                             ValidationGroup="p"></asp:RequiredFieldValidator>--%>
 
<asp:DropDownList ID="ddlCurrency" runat="server" DataTextField="crn_name" 
DataValueField="crn_id" Font-Size="12px" TabIndex="9"
                      AppendDataBoundItems="True" Width="80px">
                  </asp:DropDownList> 
                             <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server"
                            ControlToValidate="txtBaseValue" ErrorMessage="Only decimal value allow ." 
                            ValidationExpression="(?!^0*$)(?!^0*\.0*$)^(((([0-9]{1,5},)([0-9]{3},)*[0-9]{3})|[0-9]{1,7})(\.[0-9]{1,2})?)$" 
                            ValidationGroup="p"></asp:RegularExpressionValidator>
                      
</td>
</tr>
<tr>
<td style="width:25%;" align="left">Base value in INR <b style=" color:Red;vertical-align:middle;">*</b></td>
<td style="width:2%;" align="left"></td>
<td style="width:60%;" align="left">
<asp:TextBox ID="txtBasevalueINR" runat="server" Width="150px" AutoPostBack="True" 
CssClass="txtFont" TabIndex="10" ontextchanged="txtBasevalueINR_TextChanged"></asp:TextBox>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server"
                            ControlToValidate="txtBasevalueINR" ErrorMessage="*"
                             ValidationGroup="p"></asp:RequiredFieldValidator>
 <asp:RegularExpressionValidator ID="RegularExpressionValidator6" runat="server"
                            ControlToValidate="txtBasevalueINR" ErrorMessage="Only decimal value allow ." 
                            ValidationExpression="(?!^0*$)(?!^0*\.0*$)^(((([0-9]{1,5},)([0-9]{3},)*[0-9]{3})|[0-9]{1,7})(\.[0-9]{1,2})?)$" 
                            ValidationGroup="p"></asp:RegularExpressionValidator>
</td>
</tr>
<tr>
<td style="width:25%;" align="left">Custom Duty</td>
<td style="width:2%;" align="left"></td>
<td style="width:60%;" align="left">
<asp:TextBox ID="txtCustDuty" runat="server" Width="150px" AutoPostBack="True"
 CssClass="txtFont" TabIndex="11" ontextchanged="txtCustDuty_TextChanged"></asp:TextBox>
 
 <asp:RegularExpressionValidator ID="RegularExpressionValidator7" runat="server"
                            ControlToValidate="txtCustDuty" ErrorMessage="Only decimal value allow ." 
                            ValidationExpression="^(((([0-9]{1,5},)([0-9]{3},)*[0-9]{3})|[0-9]{1,7})(\.[0-9]{1,2})?)$" 
                            ValidationGroup="p"></asp:RegularExpressionValidator>
</td>
</tr>
<tr>
<td style="width:25%;" align="left">ET</td>
<td style="width:2%;" align="left"></td>
<td style="width:60%;" align="left">
<asp:TextBox ID="txtET" runat="server" Width="150px" AutoPostBack="True" 
        CssClass="txtFont" TabIndex="12" ontextchanged="txtET_TextChanged"></asp:TextBox>
 
 <asp:RegularExpressionValidator ID="RegularExpressionValidator8" runat="server"
                            ControlToValidate="txtET" ErrorMessage="Only decimal value allow ." 
                            ValidationExpression="^(((([0-9]{1,5},)([0-9]{3},)*[0-9]{3})|[0-9]{1,7})(\.[0-9]{1,2})?)$" 
                            ValidationGroup="p"></asp:RegularExpressionValidator>
</td>
</tr>
<tr>
<td style="width:25%;" align="left">C & F agent Commission</td>
<td style="width:2%;" align="left"></td>
<td style="width:60%;" align="left">
<asp:TextBox ID="txtCFAgent" runat="server" Width="150px" AutoPostBack="True" 
        CssClass="txtFont" TabIndex="13" ontextchanged="txtCFAgent_TextChanged"></asp:TextBox>
 
 <asp:RegularExpressionValidator ID="RegularExpressionValidator9" runat="server"
                            ControlToValidate="txtCFAgent" ErrorMessage="Only decimal value allow ." 
                            ValidationExpression="^(((([0-9]{1,5},)([0-9]{2},)*[0-9]{3})|[0-9]{1,7})(\.[0-9]{1,2})?)$" 
                            ValidationGroup="p"></asp:RegularExpressionValidator>
</td>
</tr>
<tr>
<td style="width:25%;" align="left">Agency Commission</td>
<td style="width:2%;" align="left"></td>
<td style="width:60%;" align="left">
<asp:TextBox ID="txtAgency" runat="server" Width="150px" AutoPostBack="True" 
        CssClass="txtFont" TabIndex="14" ontextchanged="txtAgency_TextChanged"></asp:TextBox>
 
 <asp:RegularExpressionValidator ID="RegularExpressionValidator10" runat="server"
                            ControlToValidate="txtAgency" ErrorMessage="Only decimal value allow ." 
                            ValidationExpression="^(((([0-9]{1,5},)([0-9]{3},)*[0-9]{3})|[0-9]{1,7})(\.[0-9]{1,2})?)$" 
                            ValidationGroup="p"></asp:RegularExpressionValidator>
</td>
</tr>
<tr>
<td style="width:25%;" align="left">Other Charges</td>
<td style="width:2%;" align="left"></td>
<td style="width:60%;" align="left">
<asp:TextBox ID="txtOtherChrg" runat="server" Width="150px" AutoPostBack="True" 
        CssClass="txtFont" TabIndex="15" ontextchanged="txtOtherChrg_TextChanged"></asp:TextBox>
 
 <asp:RegularExpressionValidator ID="RegularExpressionValidator11" runat="server"
                            ControlToValidate="txtOtherChrg" ErrorMessage="Only decimal value allow ." 
                            ValidationExpression="^(((([0-9]{1,5},)([0-9]{3},)*[0-9]{3})|[0-9]{1,7})(\.[0-9]{1,2})?)$" 
                            ValidationGroup="p"></asp:RegularExpressionValidator>
</td>
</tr>
<tr>
<td style="width:25%;" align="left">Asset Value in INR <b style=" color:Red;vertical-align:middle;">*</b></td>
<td style="width:2%;" align="left"></td>
<td style="width:60%;" align="left">
<asp:TextBox ID="txtPayableINR" runat="server" Width="150px" CssClass="txtFont" 
        TabIndex="16" Enabled="False"></asp:TextBox>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server"
                            ControlToValidate="txtPayableINR" ErrorMessage="*"
                             ValidationGroup="p"></asp:RequiredFieldValidator>
 
</td>
</tr>

</table>
</td>
<td style="width:45%;">
<table style=" width:100%;" cellpadding="1" cellspacing="0">
<tr>
<td style="width:30%;" align="left">Asset Description</td>
<td style="width:1%;" align="left"></td>
<td style="width:69%;" align="left">
<asp:TextBox ID="txtdsc" runat="server" Width="95%" TextMode="MultiLine" Height="50px" 
CssClass="txtFont" TabIndex="17"></asp:TextBox>&nbsp;
  
</td>
</tr>

<tr>
<td style="width:30%;" align="left">Installed Date</td>
<td style="width:1%;" align="left"></td>
<td style="width:69%;" align="left">
<asp:TextBox ID="txtInstDate" runat="server" Width="50%" CssClass="txtFont" TabIndex="18"></asp:TextBox>
<asp:Image ID="imgInst" runat="server" ImageUrl="~/images/dateimage.bmp" Width="16px" Height="14px"/>
<asp:CalendarExtender ID="CalendarExtender7" runat="server" 
  PopupButtonID="imgInst" TargetControlID="txtInstDate" Format="dd/MM/yyyy" 
        Enabled="True"></asp:CalendarExtender>
  <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                            ControlToValidate="txtInstDate" ErrorMessage="*"
                             ValidationGroup="p"></asp:RequiredFieldValidator>
 <asp:CompareValidator ID="CompareValidator10" runat="server"
    ControlToValidate="txtInstDate" 
    ErrorMessage="Mention valid date ."
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="p"></asp:CompareValidator>
              
</td>
</tr>
<tr>
<td style="width:30%;" align="left">Serial Number </td>
<td style="width:1%;" align="left"></td>
<td style="width:69%;" align="left">
 <asp:TextBox ID="txtInstSlNo" runat="server" Width="50%"
     CssClass="txtFont" TabIndex="19"></asp:TextBox>

</td>
</tr>
<tr>
<td style="width:30%;" align="left">Model Number </td>
<td style="width:1%;" align="left"></td>
<td style="width:69%;" align="left">
 <asp:TextBox ID="txtAsstModelNo" runat="server" Width="50%"
     CssClass="txtFont" TabIndex="20"></asp:TextBox>

</td>
</tr>
<tr>
<td style="width:30%;" align="left">Installed Place <b style=" color:Red;vertical-align:bottom;">*</b></td>
<td style="width:1%;" align="left"></td>
<td style="width:69%;" align="left">
<asp:DropDownList ID="ddlInstallPlace" runat="server" DataTextField="cbn_number" DataValueField="cbn_id"
                      AppendDataBoundItems="True" Height="21px" Width="50%" 
        TabIndex="20">
                  </asp:DropDownList>
 <asp:CustomValidator ID="CustomValidator3" runat="server"
  ControlToValidate="ddlInstallPlace" ValidateEmptyText="True"
  ClientValidationFunction="CustomValidator3_SeverValidate" 
        ErrorMessage="Select a Installed Place ." ValidationGroup="p"></asp:CustomValidator>

</td>
</tr>
<tr>
<td style="width:30%;" align="left"  valign="top">Indenter Name <b style=" color:Red;vertical-align:bottom;">*</b></td>
<td style="width:1%;" align="left"></td>
<td style=" padding-top:10px; height:130px; width:69%;" align="left">
<div style=" width:100%; height:100%; overflow:auto;border-bottom:1px solid gray;
             border-right:1px solid gray;border-left:1px solid gray;border-top:1px solid gray;" >
  <asp:CheckBoxList ID="chkIndenter" runat="server" Width="100%" RepeatColumns="2" TabIndex="22">
        </asp:CheckBoxList></div>
<asp:CustomValidator runat="server" ID="cvDemoList"
  ClientValidationFunction="ValidateDemoList"
  ErrorMessage="Select a Indenter ." ValidationGroup="p"></asp:CustomValidator>
</td>
</tr>
<tr>
<td style="width:30%;" align="left">Receipt by <b style=" color:Red;vertical-align:bottom;">*</b></td>
<td style="width:1%;" align="left"></td>
<td style="width:69%;" align="left">
 <asp:DropDownList ID="ddlReceiptBy" runat="server" DataTextField="user_name" DataValueField="user_id" 
                      AppendDataBoundItems="True" Height="20px" Width="50%" 
        TabIndex="23">
                  </asp:DropDownList>
 <asp:CustomValidator ID="CustomValidator6" runat="server"
  ControlToValidate="ddlReceiptBy" ValidateEmptyText="True"
  ClientValidationFunction="CustomValidator6_SeverValidate" 
        ErrorMessage="Select a Name ." ValidationGroup="p"></asp:CustomValidator>
</td>

</tr>
<tr>
<td style="width:30%;" align="left"></td>
<td style="width:1%;" align="left"></td>
<td style="width:69%;" align="left">
Value/Unit
</td>
</tr>
<tr>
<td style="width:30%;" align="left">Warranty Period</td>
<td style="width:1%;" align="left">:</td>
<td style="width:69%;" align="left">
<asp:TextBox ID="txtWrntValue" runat="server" Width="20%" CssClass="txtFont" TabIndex="24"></asp:TextBox>&nbsp;
    <asp:DropDownList ID="ddlWrntUnit" runat="server" Width="80px" TabIndex="25"> 
    <asp:ListItem>Year</asp:ListItem>
    <asp:ListItem>Month</asp:ListItem>
    </asp:DropDownList>
</td>
</tr>
<tr>
<td style="width:30%;" align="left">Service Provider</td>
<td style="width:1%;" align="left">:</td>
<td style="width:68%;" align="left">
<asp:DropDownList ID="ddlProviderName" runat="server" DataTextField="sp_name" DataValueField="sp_id" TabIndex="26" 
                      AppendDataBoundItems="True" Height="20px" Width="50%">
                  </asp:DropDownList>
</td>
</tr>
</table>
</td>
</tr>
</table>
</td>
</tr>
<tr>
<td style=" padding-left:20px; height:2%; color:black; font-weight:bold; font-size:larger" align="left">Associate Sub-Asset</td>
</tr>
<tr>
<td style=" padding-top:5px; width:100%;" valign="top" align="center">
   <table id="Table2" runat="server" width="95%" style=" font-size:11px;" cellpadding="0" cellspacing="0">
<tr runat="server">
<td valign="top" align="left" style=" width:100%;height:150px;padding-bottom:5px;" 
        runat="server">
 <div style=" overflow:auto; height:100%;">
<asp:GridView ID="grvBarcodeSubItem" runat="server" AutoGenerateColumns="False"
           onrowcreated="grvBarcodeSubItem_RowCreated"  Width="850px"
            onrowdeleting="grvBarcodeSubItem_RowDeleting" 
           PageSize="50" 
            >
            <Columns>
                <asp:TemplateField>
                <HeaderTemplate>
                <table style="width:850px;" cellpadding="0" cellspacing="0">
                 <tr style=" color:Black;" valign="top">
                       <td align="left"></td>
                        <td align="left"></td>
                        <td style="width:25px;" align="left"></td>
                        <td style="padding-left:10px;width:250px;" align="left">Description</td>
                        <td style=" padding-left:20px; width:100px;" align="left" colspan="3">Warranty</td>

                          <td style="width:120px;" align="left">Model No</td>
                          <td style="width:50px;" align="left">Qty</td>
                            <td style="width:2px;">&nbsp;</td>
                            <td style="width:110px;" align="left">Order Amt</td>
                             <td style="width:2px;">&nbsp;</td>
                             <td style="width:110px;" align="left">Invc Amt</td>
                             <td style="width:2px;">&nbsp;</td>
                             <td style="width:20px;">&nbsp;</td>
                             </tr>
                </table>
                </HeaderTemplate>
                    <ItemTemplate>
                       <table style="width:850px;" cellpadding="0" cellspacing="0">
                       <tr>
                       <td>
                           <asp:Label ID="lblId" runat="server" Text='<%# Bind("ID") %>' Visible="false"></asp:Label></td>
                            <td>
                           <asp:Label ID="lblsubBrcd" runat="server" Text='<%# Bind("SUB_BRCD") %>' Visible="false"></asp:Label></td>
                       <td style="width:25px; padding-left:3px;">
                           <asp:Label ID="lblslno" runat="server" Text='<%# Bind("slno") %>'></asp:Label></td>    
                       <td style="width:260px;"><asp:TextBox ID="txtdesc" runat="server" Font-Size="11px"  AutoPostBack="true" TabIndex="27"
                               Text='<%# Bind("ITM_DESC") %>' Width="245px" ontextchanged="txtdesc_TextChanged"></asp:TextBox> </td>
                       <td style="width:20px;" align="right">
                       <asp:TextBox ID="txtWrntQty" runat="server" CssClass="rAlign"
                        Font-Size="11px" TabIndex="28" Width="30px" Text='<%# Bind("WRNT_QTY") %>'></asp:TextBox>     
                       </td>
                       <td style="width:2px;">
                       <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" 
                         ControlToValidate="txtWrntQty" ErrorMessage="*" ValidationExpression="^\d+$" 
                         ValidationGroup="p">
                       </asp:RegularExpressionValidator>
                       </td>
                       <td style="width:70px;">
                           <asp:DropDownList ID="ddlWrntUnit" Font-Size="11px" runat="server" 
                           Text='<%# Bind("WRNT_MMUNIT") %>' Width="70px" TabIndex="29">
                            <asp:ListItem>No Warranty</asp:ListItem>
                            <asp:ListItem>Year</asp:ListItem>
                            <asp:ListItem>Month</asp:ListItem>
                           </asp:DropDownList>
                       </td>
                       <td style="width:120px;">
                       <asp:TextBox ID="txtModelNo" Font-Size="11px" Width="115px" TabIndex="30" runat="server" Text='<%# Bind("MDL_NO") %>'></asp:TextBox> </td>
                       <td style="width:50px; text-align:right;">
                       <asp:TextBox ID="txtQty" runat="server" Font-Size="11px" Width="45px" TabIndex="31" CssClass="rAlign" Text='<%# Bind("qty") %>'></asp:TextBox> 
                        </td>
                        <td style="width:2px;">
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" 
                         ControlToValidate="txtQty" ErrorMessage="*" ValidationExpression="^\d+$" 
                         ValidationGroup="p">
                       </asp:RegularExpressionValidator>
                        </td>
                       <td style="width:110px;text-align:right;">
                       <asp:TextBox ID="txtOrderPrice" runat="server"  TabIndex="32"
                       CssClass="rAlign" Font-Size="11px" Width="110px" Text='<%# Bind("ord_amt") %>'  AutoPostBack="true"
                       ontextchanged="txtOrderPrice_TextChanged"></asp:TextBox>    
                       </td>
                       <td style="width:2px;">
                       <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" 
                            ControlToValidate="txtOrderPrice" ErrorMessage="*" 
                            ValidationExpression="^(((([0-9]{1,5},)([0-9]{2},)*[0-9]{3})|[0-9]{1,7})(\.[0-9]{1,2})?)$" 
                            ValidationGroup="p"></asp:RegularExpressionValidator>
                       </td>
                       <td style="width:110px;text-align:right;">
                       <asp:TextBox ID="txtInvoicePrice" runat="server" CssClass="rAlign" TabIndex="33"  Font-Size="11px" Width="110px" Text='<%# Bind("invc_amt") %>'></asp:TextBox>   
                        </td>
                         <td style="width:2px;">
                          <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                            ControlToValidate="txtInvoicePrice" ErrorMessage="*" 
                            ValidationExpression="^(((([0-9]{1,5},)([0-9]{2},)*[0-9]{3})|[0-9]{1,7})(\.[0-9]{1,2})?)$" 
                            ValidationGroup="p"></asp:RegularExpressionValidator>
                         </td>
                       <td style="width:20px;">
                           <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/delete.png" CommandName="delete" TabIndex="34" />
                       </td>
                     
                       </tr>
                       </table>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
</div>

</td>
</tr>
</table>
</td>
</tr>
<tr>
<td style=" padding-left:20px; padding-bottom:5px;"> 
<asp:Label ID="lblPopupMessage" runat="server" Font-Size="12px" ForeColor="Red"></asp:Label>
    <asp:HiddenField ID="hdnIdForSub" runat="server" />
    <br />
</td></tr>
<tr>
<td align="right" style=" padding-right:50px;">
<asp:Button ID="btnAdd" CommandName="Save" runat="server" 
Width="80px" Text="Ok" onclick="btnAdd_Click" ValidationGroup="p" TabIndex="35"/>

<asp:Button ID="btnNexToTab3" runat="server" Text="Next" Width="80px" 
TabIndex="36" onclick="btnNexToTab3_Click" />

<asp:UpdateProgress ID="UpdateProgress2" runat="server" 
AssociatedUpdatePanelID="UpdatePanel1" >
    <ProgressTemplate >
        <div class="overlay"> 
        <img src="../images/wait.gif" alt="" width="100px" height="90px" />
    </div>
    </ProgressTemplate>
</asp:UpdateProgress> 
</td>
</tr>

                 </table>
                </ContentTemplate>
                </asp:TabPanel>
               
                 <asp:TabPanel runat="server" HeaderText="TabPanel3" ID="TabPanel3">
                <HeaderTemplate>Free Items</HeaderTemplate>
                <ContentTemplate>
                
                <table style="width:100%; font-size:12px;">
  <tr>
  <td style=" padding-top:10px; width:40%;" align="left" valign="top">
   <table cellpadding="0" cellspacing="0" style=" font-size:11px; width:100%;">
   <tr>
   <td style="width:20%;" align="left">Inv No/Date</td>
   <td style="width:2%;" align="left">:</td>
   <td style="width:78%;" align="left">
       <asp:TextBox ID="txtFreeInvcNo" runat="server" Width="100px" CssClass="txtFont"></asp:TextBox>
       <asp:TextBox ID="txtFreeInvcDate" runat="server" Width="70px" CssClass="txtFont"></asp:TextBox>
       <asp:Image ID="ImgFreeInvcDt" runat="server" ImageUrl="~/images/dateimage.bmp" Width="16px" Height="14px"/>
       <asp:CalendarExtender ID="CalendarExtender8" runat="server" 
        PopupButtonID="ImgFreeInvcDt" TargetControlID="txtFreeInvcDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
       <asp:CompareValidator ID="CompareValidator6" runat="server"
    ControlToValidate="txtFreeInvcDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>
   </td>
   </tr>
   <tr>
   <td style="width:20%;" align="left">DC No/Date</td>
   <td style="width:2%;" align="left">:</td>
   <td style="width:78%;" align="left">
       <asp:TextBox ID="txtFreeDcNo" runat="server" Width="100px" CssClass="txtFont"></asp:TextBox>
       <asp:TextBox ID="txtFreeDcDate" runat="server" Width="70px" CssClass="txtFont"></asp:TextBox>
       <asp:Image ID="ImgFreeDcDt" runat="server" ImageUrl="~/images/dateimage.bmp" Width="16px" Height="14px"/>
       <asp:CalendarExtender ID="CalendarExtender9" runat="server" 
        PopupButtonID="ImgFreeDcDt" TargetControlID="txtFreeDcDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
       <asp:CompareValidator ID="CompareValidator7" runat="server"
    ControlToValidate="txtFreeDcDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>
   </td>
   </tr>
      <tr>
   <td style="width:20%;" align="left">Supply Date</td>
   <td style="width:2%;" align="left">:</td>
   <td style="width:78%;" align="left">
      
       <asp:TextBox ID="txtSupplyDate" runat="server" Width="70px" CssClass="txtFont"></asp:TextBox>
       <asp:Image ID="ImgSupplyDate" runat="server" ImageUrl="~/images/dateimage.bmp" Width="16px" Height="14px"/>
       <asp:CalendarExtender ID="CalendarExtender10" runat="server" 
        PopupButtonID="ImgSupplyDate" TargetControlID="txtSupplyDate" Format="dd/MM/yyyy"></asp:CalendarExtender>
       <asp:CompareValidator ID="CompareValidator8" runat="server"
    ControlToValidate="txtSupplyDate" 
    ErrorMessage="*"
    Operator="DataTypeCheck"
    Type="Date"
    ValidationGroup="a"></asp:CompareValidator>
        
   </td>
   </tr>
   <tr>
    <td style="width:20%;" align="left">Supplied By</td>
   <td style="width:2%;" align="left">:</td>
   <td style="width:78%;" align="left">
   <asp:TextBox ID="txtReceiveBy" runat="server" Width="100px"></asp:TextBox>
   </td>
   </tr>
   <tr><td colspan="3" style=" height:10px;"></td></tr>
   <tr>
    <td style="width:100%;height:150px;" align="left" colspan="3">
    <div style="overflow:auto; height:100%;">
    <asp:GridView ID="grvFreeItem" runat="server" AutoGenerateColumns="False" Width="100%"  
            onrowdeleting="grvFreeItem_RowDeleting"
             PageSize="50" 
             onrowcreated="grvFreeItem_RowCreated">
            <Columns>
                <asp:TemplateField>
                <HeaderTemplate>
                 <table style="width:100%;" cellpadding="0" cellspacing="0">
                       <tr style=" color:Black;" valign="top">
                       <td style="width:50%;" align="left">Item Detail</td>
                        <td style="width:13%;" align="right">Qty</td>
                         <td style="width:2%;">&nbsp;</td>
                          <td style="width:30%;" align="right">Price</td>
                            <td style="width:2%;">&nbsp;</td>
                             <td style="width:3%;">&nbsp;</td>
                       </tr>
                       </table>
                </HeaderTemplate>
                    <ItemTemplate>
                       <table style="width:100%;" cellpadding="0" cellspacing="0">
                       <tr style="height:15px;" valign="top">
                       <td style="width:50%;">
                       <asp:TextBox ID="txtitm" runat="server" Font-Size="11px" Text='<%# Bind("itm_dtl") %>' Width="180px" AutoPostBack="true" ontextchanged="txtitm_TextChanged"></asp:TextBox>
                       </td>
                      
                       <td style="width:13%;" align="right">
                       <asp:TextBox ID="txtqty" runat="server" CssClass="rAlign" Font-Size="11px" Width="80%" Text='<%# Bind("qty") %>'></asp:TextBox> 
                        </td>
                        <td style="width:2%;">
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" 
                         ControlToValidate="txtQty" ErrorMessage="*" ValidationExpression="^\d+$" 
                         ValidationGroup="x">
                       </asp:RegularExpressionValidator>
                        </td>
                       <td style="width:30%;" align="right">
                       <asp:TextBox ID="txtprice" CssClass="rAlign" runat="server" Font-Size="11px" Width="80%" Text='<%# Bind("amt") %>'></asp:TextBox>    
                       </td>
                       <td style="width:2%;">
                       <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" 
                            ControlToValidate="txtPrice" ErrorMessage="*" 
                            ValidationExpression="^(((([0-9]{1,2},)([0-9]{2},)*[0-9]{3})|[0-9]{1,7})(\.[0-9]{1,2})?)$" 
                            ValidationGroup="x"></asp:RegularExpressionValidator>
                       </td>
                      
                       <td style="width:3%;">
                           <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/delete.png" CommandName="delete" />
                       </td>
        
                       </table>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
     </div>
    </td>
   </tr>
   </table>
  <%-- <fieldset style=" min-height:230px; width:95%;">
    <legend>Free cost/Extra Price Detail (in INR)</legend>
  
   </fieldset>--%>
  </td>
  <td style="width:5%; " align="left" valign="top">
 
  </td>
  <td style="width:40%;" align="left" valign="top">
  
 
   
  </td>
   <td style="width:15%; " align="left" valign="top">
 
  </td>
  </tr>
  </table>  
                </ContentTemplate>
                </asp:TabPanel>
                </asp:TabContainer>
</td>
</tr>

<tr>
<td style="  width:80%; vertical-align: top; height:250px;">
 <div style="overflow:auto; height:100%;width:99%;">
<asp:Panel ID="pHeader" runat="server" CssClass="cpHeader">
                <asp:Label ID="lblText" runat="server"/>
            </asp:Panel>
 
            <asp:Panel ID="pBody" runat="server" CssClass="cpBody">
           
     <asp:GridView ID="grvBarcode" runat="server" 
                                 AutoGenerateColumns="False" CellPadding="4" Font-Size="10px"
                                 ForeColor="#333333"  Width="100%"
                                GridLines="None" PageSize="50" 
                                onrowdeleting="grvBarcode_RowDeleting"
         onrowcommand="grvBarcode_RowCommand">
                   <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                   <Columns>
                    <asp:TemplateField HeaderText="Barcode" HeaderStyle-Font-Bold="false">
                                        <ItemTemplate>
                                     <asp:Image ID="Image1" runat="server" ImageUrl='<%# Bind("BarCodeImg") %>' Width="120px" Height="40px" />  
                                        </ItemTemplate>   
                                    </asp:TemplateField>
                     <asp:BoundField DataField="ASST_ENTR_ID" HeaderText="id" 
                      HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_ENTR_ID"> 
                                           <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_BRCD" HeaderText="Barcode" 
                      HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_BRCD"> 
                                           <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="asst_id" HeaderText="Assetid" 
                                           HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="asst_id"> 
                                           <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="asst_name" HeaderText="Asset"
                                        ReadOnly="True" SortExpression="asst_name"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="Center" Width="50px" />
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_LC_SLNO" HeaderText="LC No" HtmlEncode="false"
                                          HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_LC_SLNO"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="Center" Width="10px"/>
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_LC_DATE" HeaderText="LC Date" DataFormatString="{0:dd/MM/yyyy}"
                                          HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_LC_DATE"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false"  />
                                        <ItemStyle HorizontalAlign="Center" Width="40px" />
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_BRND_name" HeaderText="Brand" HtmlEncode="false"
                                        ReadOnly="True" SortExpression="ASST_BRND_name"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false"  />
                                        <ItemStyle HorizontalAlign="Center" Width="20px"/>
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_ORDER_AMT" HeaderText="Order Amt"
                                        ReadOnly="True" SortExpression="ASST_ORDER_AMT"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="Center" Width="40px"  />
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_INVOICE_AMT" HeaderText="Invoice Amt"
                                        ReadOnly="True" SortExpression="ASST_INVOICE_AMT"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="Center" Width="40px" />
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_OTHR_CHRG" HeaderText="Other Chrg"
                                        ReadOnly="True" SortExpression="ASST_OTHR_CHRG"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="Center"  Width="40px"/>
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_NIC" HeaderText="Base Value[INR]"
                                        ReadOnly="True" SortExpression="ASST_NIC"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="Center"  Width="40px"/>
                                         </asp:BoundField>        
                                          <asp:BoundField DataField="ASST_INR_VALUE" HeaderText="INR Value"
                                        ReadOnly="True" SortExpression="ASST_INR_VALUE"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="Center" Width="40px" />
                                         </asp:BoundField> 
                                         <asp:BoundField DataField="ASST_CRNC_ID" HeaderText="Currency id"
                                          HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_CRNC_ID"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField> 
                                         <asp:BoundField DataField="ASST_CRNC_NAME" HeaderText="Currency"
                                        ReadOnly="True" SortExpression="ASST_CRNC_NAME"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="Center" Width="20px" />
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_WRNTY_QTY" HeaderText="Warranty"
                                        ReadOnly="True" SortExpression="ASST_WRNTY_QTY"> 
                                           <HeaderStyle HorizontalAlign="right" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="right" Width="10px" />
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_WRNTY_MMUNIT" HeaderText="Period"
                                        ReadOnly="True" SortExpression="ASST_WRNTY_MMUNIT"> 
                                           <HeaderStyle HorizontalAlign="left" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="left" Width="20px" />
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="SRVC_PROVIDER_ID" HeaderText="Provider Name"
                                            HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="SRVC_PROVIDER_ID"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField>
                                          <asp:BoundField DataField="SRVC_PROVIDER_NAME" HeaderText="Provider Name"
                                            HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="SRVC_PROVIDER_NAME"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField> 
                                          
                                           <asp:BoundField DataField="ASST_ENTR_DESC" HeaderText="Description"  HtmlEncode="false"
                                             HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_ENTR_DESC"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false"/>
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField> 
                                           <asp:BoundField DataField="ASST_STATUS" HeaderText="Asset Status"
                                            HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_STATUS"> 
                                           <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center"/>
                                         </asp:BoundField> 
                                           <asp:BoundField DataField="slno" HeaderText="slno"
                                           
                                        ReadOnly="True" SortExpression="slno"> 
                                           <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField> 
                                           <asp:BoundField DataField="TOTAL_SUB_ASST" HeaderText="Total SubItem"
                                            HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="TOTAL_SUB_ASST"> 
                                           <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField> 
                                           <asp:BoundField DataField="listatus" HeaderText="listatus"
                                            HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="listatus"> 
                                           <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField> 
                                           <asp:BoundField DataField="AGRP_ID" HeaderText="Grpid"
                                            HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="AGRP_ID"> 
                                           <HeaderStyle HorizontalAlign="Center" />
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField> 
                                           <asp:BoundField DataField="AGRP_NAME" HeaderText="Asset Group"
                                        ReadOnly="True" SortExpression="AGRP_NAME"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="Center"  Width="40px"/>
                                         </asp:BoundField> 
                                           <asp:BoundField DataField="ASST_CUST_DUTY" HeaderText="Custom Duty"
                                           HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_CUST_DUTY"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="Center" Width="40px" />
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_ET" HeaderText="ET"
                                          HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_ET"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false"  />
                                        <ItemStyle HorizontalAlign="Center" Width="40px"/>
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_AGNT_COM" HeaderText="Agent Commi.."
                                          HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_AGNT_COM"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false" />
                                        <ItemStyle HorizontalAlign="Center" Width="40px"/>
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_AGNC_COM" HeaderText="Agency Commi.."
                                          HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_AGNC_COM"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false"  />
                                        <ItemStyle HorizontalAlign="Center"  Width="40px"/>
                                         </asp:BoundField> 
                                           
                                          <asp:BoundField DataField="ASST_INST_DT" HeaderText="Install Date"
                                            HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_INST_DT"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false"  />
                                        <ItemStyle HorizontalAlign="Center"  />
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_INST_SL_NO" HeaderText="Install slno" HtmlEncode="false"
                                            HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                         SortExpression="ASST_INST_SL_NO"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false"  />
                                        <ItemStyle HorizontalAlign="Center"  />
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_INST_PLACE" HeaderText="Install Place Id"
                                          HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_INST_PLACE"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false"  />
                                        <ItemStyle HorizontalAlign="Center"  />
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_INST_PLACE_NAME" HeaderText="Install Place"
                                          
                                        ReadOnly="True" SortExpression="ASST_INST_PLACE_NAME"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false"  />
                                        <ItemStyle HorizontalAlign="Center"  />
                                         </asp:BoundField> 
                                          
                                          <asp:BoundField DataField="ASST_INST_INDER_NAME" HeaderText="Indenter" 
                                          
                                        ReadOnly="True" SortExpression="ASST_INST_INDER_NAME"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false"  />
                                        <ItemStyle HorizontalAlign="Center"  Width="40px"/>
                                         </asp:BoundField> 
                                          <asp:BoundField DataField="ASST_RCPT_ID" HeaderText="Receipt Id"
                                           HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_RCPT_ID"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false"  />
                                        <ItemStyle HorizontalAlign="Center"  />
                                         </asp:BoundField>
                                          <asp:BoundField DataField="ASST_RCPT_NAME" HeaderText="Receipt by"
                                           HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_RCPT_NAME"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false"  />
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField> 
                                         <asp:BoundField DataField="ASST_MDL_NO" HeaderText="Model No" HtmlEncode="false"
                                           HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="ASST_MDL_NO"> 
                                           <HeaderStyle HorizontalAlign="Center" Font-Bold="false"  />
                                        <ItemStyle HorizontalAlign="Center" />
                                         </asp:BoundField> 
                                         
                                        <asp:ButtonField ButtonType="Link" CommandName="show" 
                                        HeaderStyle-HorizontalAlign="Center" Text="Edit">
                                       <HeaderStyle HorizontalAlign="Center" Font-Bold="false" />
                                       <ControlStyle Font-Underline="True" ForeColor="#3333CC" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:ButtonField>
                                         
                                     <asp:TemplateField>
                                        <ItemTemplate>
                                      <asp:ImageButton ID="ImageButton1" runat="server" 
                                      ImageUrl="~/images/delete.png" CommandName="delete"
                                      OnClientClick="if(confirm('Are you sure you want to delete this barcode !')){return true;}else{return false;}" />

                                        </ItemTemplate>   
                                    </asp:TemplateField>
                                     <asp:TemplateField>
                                   <ItemTemplate>   
                                    <asp:CheckBox ID="chkPrint" runat="server" Enabled="true"/>  
                                   </ItemTemplate>
                                    <HeaderTemplate>
                                     <asp:LinkButton ID="lnkGridPrint" runat="server" ForeColor="White"
                                          Font-Size="10px" Font-Bold="true"
                                        onclick="lnkGridPrint_Click">Print</asp:LinkButton>
                                         <br />
                                     <asp:CheckBox ID="chk_AllPrint" runat="server" Enabled="true" AutoPostBack="True" 
                                oncheckedchanged="chk_AllPrint_CheckedChanged" /> 
                              
                                       
                                    </HeaderTemplate>
                                     <HeaderStyle Font-Bold="False" HorizontalAlign="Left" />
                                     <ItemStyle Width="20px" HorizontalAlign="Left" />
                                   </asp:TemplateField> 
                   
                   </Columns>
                   <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                   <PagerStyle BackColor="#9998fe" ForeColor="White" Font-Bold="True" HorizontalAlign="Center" />
                   <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                   <HeaderStyle BackColor="#667989" ForeColor="White" />
                   <EditRowStyle BackColor="#E2DED6" /><AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                   <EmptyDataTemplate>
                   
                    <table style="width:100%;" cellpadding="0" cellspacing="0">
                 <tr style=" background-color:#667989; color:White;" valign="top">
                       <td style="width:5%;" align="center">Asset</td>
                        <td style="width:5%;" align="center">LC No</td>
                        <td style="width:5%;" align="left">LC Date</td> 
                        <td style="width:5%;" align="center">Brand Name</td>
                         <td style="width:5%;" align="center">Order Amount</td>
                         <td style="width:5%;" align="center">Invoice Amount</td>
                          <td style="width:5%;" align="center">Other Chrg</td>
                          <td style="width:5%;" align="center">Base Value[INR]</td>
                            <td style="width:5%;" align="center">Currency</td>
                            <td style="width:5%;" align="center">INR Value</td>
                             <td style="width:5%;" align="center">Warranty</td>
                             
                             <td style="width:5%;" align="center">Asset Group</td>
                             <td style="width:5%;" align="center">Custom Duty</td>
                              <td style="width:5%;" align="center">Et</td>
                               <td style="width:5%;" align="center">Agent Commi..</td>
                                <td style="width:5%;" align="center">Agency Commi..</td>
                                <td style="width:5%;" align="center">Service Provider Mail Id</td>
                                <td style="width:5%;" align="center">Install Date</td>
                                <td style="width:5%;" align="center">Serial Number</td>
                                <td style="width:5%;" align="center">Install Place</td>
                                <td style="width:5%;" align="center">Indenter</td>
                                <td style="width:5%;" align="center">Receipt by</td>
                                
                             </tr>
                </table>
                   </EmptyDataTemplate>
                   </asp:GridView>
     

            </asp:Panel>
 
<asp:CollapsiblePanelExtender ID="CollapsiblePanelExtender1" runat="server" 
TargetControlID="pBody" CollapseControlID="pHeader" ExpandControlID="pHeader"
Collapsed="true" TextLabelID="lblText" CollapsedText="Item List" ExpandedText="Item List" 
CollapsedSize="0">
            </asp:CollapsiblePanelExtender>
            </div>

</td>
</tr>

</table>
 
        </asp:View>
        <asp:View ID="View2" runat="server">
        <div style=" width:100%; height:40px;">
    <div style=" padding-top:5px; width:75%; height:90%; float:left; text-align:left; ">
         <table cellpadding="0" cellspacing="0">
         <tr>
         <td>
            &nbsp;&nbsp; Barcode &nbsp;<asp:TextBox ID="txtSearchBarcode" runat="server" Width="120px"></asp:TextBox>&nbsp;
         </td>
         <td>Packet No &nbsp;<asp:TextBox ID="txtSearchPakcodeNo" runat="server" Width="120px"></asp:TextBox></td>
         <td style=" padding-top:3px;">&nbsp;
        <%-- <asp:Button ID="btnView1" runat="server" Text="View" width="60px" onclick="btnView_Click" />--%>
         <asp:ImageButton ID="btnView" runat="server" ImageUrl="~/layout/search2.png"  ToolTip="Search"
          Height="25px" Width="60px"
            onclick="btnView_Click" />
         </td>
         </tr>
         </table>                              
    </div>
    <div style=" width:25%; float:right; ">
    <table>
    <tr>
    
    <td style=" padding-bottom:3px;"><asp:Label ID="lblPageNumber" runat="server" Text="-" Font-Bold="true" ForeColor="Black"></asp:Label></td>
    <td style=" padding-top:3px;"> <asp:ImageButton ID="btnprev" runat="server" OnClick="btnprev_Click"  /></td>
    <td style=" padding-top:3px;"> <asp:ImageButton ID="btnnext" runat="server" OnClick="btnnext_Click" /></td>
  <td style=" padding-top:3px;">
     <asp:ImageButton ID="lnkDelete" runat="server" ToolTip="Delete"
      ImageUrl="~/images/del3.png" Height="25px" Width="50px"
                                        OnClientClick="if(confirm('Are you sure you want to delete !')){return true;}else{return false;}" 
                                    onclick="lnkDelete_Click" />
    </td>
    </tr>
    </table>
      </div>                                
    </div>

        <table style=" width:100%;" cellpadding="0" cellspacing="0" >
        <tr valign="top">
        <td>
         <asp:GridView ID="GrvAssetEntry" runat="server" AllowPaging="True"  Font-Size="11px"
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                DataKeyNames="ASST_PKT_NO" ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="20" Width="100%" 
                 onrowdatabound="GrvAssetEntry_RowDataBound"                 
                onrowcommand="GrvAssetEntry_RowCommand" 
                onpageindexchanging="GrvAssetEntry_PageIndexChanging" 
               
                 >
                 <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />

                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    <asp:BoundField DataField="ASST_PKT_NO" HeaderText="Packet No"
                                        ReadOnly="True" SortExpression="ASST_PKT_NO">
                                         <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="ASST_ENTR_DATE" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}"
                                        SortExpression="ASST_ENTR_DATE">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="ASST_PAYMENT_HEAD_NAME" HeaderText="Payment Head" 
                                        SortExpression="ASST_PAYMENT_HEAD_NAME">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   
                                    <asp:BoundField DataField="asst_suplr_name" HeaderText="Supplier" HtmlEncode="false"
                                        SortExpression="asst_suplr_name">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="ASST_COUNTRY" HeaderText="Country of Origin" HtmlEncode="false"
                                        SortExpression="ASST_COUNTRY">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:ButtonField ButtonType="Link" CommandName="show" 
                                        HeaderStyle-HorizontalAlign="Center" Text="View">
                                       <HeaderStyle HorizontalAlign="Center" />
                                       <ControlStyle Font-Underline="True" ForeColor="#3333CC" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:ButtonField>
                                  
                                   <asp:TemplateField>
                                   <ItemTemplate>   
                                    <asp:CheckBox ID="chkDelete" runat="server" Enabled="true"/>  
                                   </ItemTemplate>
                                    <HeaderTemplate>
                                     <asp:CheckBox ID="chk_All" runat="server" Enabled="true" AutoPostBack="True" 
                                oncheckedchanged="chk_All_CheckedChanged" /> 
 
                                    </HeaderTemplate>
                                   </asp:TemplateField>
                                </Columns>
                                <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" ForeColor="White" Font-Bold="True" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White"
                                 Font-Size="12px" Font-Names="Verdana" 
                                 HorizontalAlign="Left"/>
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                            </asp:GridView>
        </td>
        </tr>
        </table>
        
           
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

      <asp:Button ID="Button2" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender2" runat="server" TargetControlID="Button2" PopupControlID="pnlPrintSetup"
CancelControlID="btncencel2" BackgroundCssClass="modalBackground">
</asp:ModalPopupExtender>
        <asp:Panel ID="pnlPrintSetup" runat="server" BackColor="White"
         style="border:1px solid E2A7A0;-moz-border-radius:4px;
            -webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px;
          font-size:12px; width:400px;display:none;">
        <div style=" float:right; width:30px;">
    <asp:ImageButton ID="btnPrintPopupClose" runat="server" ImageUrl="~/images/close.png" OnClick="btnPrintPopupClose_Click" /></div>
    <table id="Table1" runat="server" width="100%" 
    style="border:Solid 1px #667989;" cellpadding="0" cellspacing="0">
    <tr style="background-color:#667989">
<td style=" padding-left:10px; height:2%; color:White; font-weight:bold; font-size:larger" align="center">Print Setup</td>
</tr>
<tr>
<td style=" height:5px;">&nbsp;</td>
</tr>
<tr>
<td style=" padding-left:10px;">
    <asp:Label ID="lblPrintPopupMsg" runat="server" Text="" Font-Size="12px" ForeColor="Red"></asp:Label>
</td>
</tr>
<tr>
<td style=" padding-left:10px;">
    <asp:CheckBox ID="chkLabelPrint" runat="server" Text="Print Label" />
    &nbsp;&nbsp;&nbsp;
    <asp:CheckBox ID="chkSubBarcodePrint" runat="server" Text="Sub-Barcode Print" />
</td>
</tr>
<tr>
<td style=" padding-left:10px;">
    &nbsp;&nbsp;Copies  :&nbsp;&nbsp;<asp:TextBox ID="txtCopies" runat="server" Width="60px" Text="1"></asp:TextBox><asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" 
                         ControlToValidate="txtCopies" ErrorMessage="*" ValidationExpression="^\d+$" 
                         ValidationGroup="c">
                       </asp:RegularExpressionValidator></td>
</tr>
<tr>
<td style=" padding-left:10px;">
<h4><u>Document Print</u></h4>
    <asp:RadioButton ID="rdobrcd" runat="server" Text="Barcode Only" GroupName="p" />
     <asp:RadioButton ID="rdoDtl" runat="server" Text="Barcode Details" GroupName="p" />
</td>
</tr>
<tr>
<td style=" height:5px;">&nbsp;</td>
</tr>
<tr>
<td align="right" style="padding-right:15px;">
  <asp:Button ID="btnprint" CommandName="Save" runat="server" Text="Print"  Width="80px"
  ValidationGroup="c" onclick="btnprint_Click"/>
<asp:Button ID="btncencel2" runat="server" Text="Cancel" Width="80px" />

</td>
</tr>
<tr>
<td style=" height:5px;">&nbsp;</td>
</tr>
    </table>
        </asp:Panel>
        
     
    </ContentTemplate>
   <Triggers>
    <asp:PostBackTrigger ControlID="btnprint" />
    <asp:PostBackTrigger ControlID="GrvAssetEntry" />
     <asp:PostBackTrigger ControlID="btnView" />
     <asp:PostBackTrigger ControlID="grvBarcode" /> 

    </Triggers>
    </asp:UpdatePanel>

</asp:Content>

