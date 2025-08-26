<%@ page language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_IndentForm, App_Web_bdqgpstm" title="" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>
<%@ Register TagPrefix="SRI" Namespace="SRI" 
 Assembly="App_Web_smgrid.ascx.cdcab7d2" %>
  <%@ Register TagPrefix="SM" Namespace="SM" 
 Assembly="App_Web_sm_smsmailapi.ascx.cdcab7d2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        
     .cAlign{ text-align:center;}
     .lAlign{ text-align:left;}
    .rAlign{ text-align:right;}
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
 
 .uppercase
{
    text-transform: uppercase;
}

</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
    <span class="lnk2"><a href="Default.aspx">MAINTENANCE</a></span>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
    <span class="lnk2">Indent</span>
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
           <table cellpadding="0" cellspacing="0" width="100%">
           <tr valign="top">
           <td>
           <table cellpadding="0" cellspacing="0" width="100%" >
            <tr valign="top">
             <td align="left" style=" width:50%;">
              <table cellpadding="0" cellspacing="0" width="100%" >
              <tr>
               <td class="td1" align="left">&nbsp;</td>
       <td align="left" style="padding:5px;">
        <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
       </td>
              </tr>
               <tr>
               <td class="td1" align="left">&nbsp;</td>
       <td align="left" style="padding:5px;">
       Upload Quotation  File :
     <div style=" width:300px; border:1px solid gray; padding:3px; background-color:#D8CDCD;">
 <asp:FileUpload ID="FileUpload1" runat="server" />&nbsp; 
 <asp:Label ID="lblFileName" runat="server" Text="" Font-Bold="true" Font-Size="12px"></asp:Label>
</div>
       </td>
              </tr>
               <tr>
               <td class="td1" align="left">&nbsp;</td>
       <td align="left" style="padding:5px;">
       Indent File Mail To :<br />
           <asp:TextBox ID="txtMail" runat="server" Width="200px" TabIndex="1"></asp:TextBox>
       </td>
              </tr>
              </table>
             
             </td>
              <td align="left" style="width:50%; padding-right:1px;">
              <div style=" background-color:#DCE2E8; float:right; width:70%; height:30px; margin-right:0px; padding-top:2px;">
&nbsp;&nbsp;&nbsp;Indent.No :&nbsp;<asp:TextBox ID="txtIndentNo" runat="server" Width="100px" ></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator4" ControlToValidate="txtIndentNo"
  runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>Token No :&nbsp; <asp:Label ID="lblTokenNo" runat="server" Text="" Font-Bold="true" Font-Size="13px"></asp:Label>                 
</div>
             </td>
            </tr>
           </table>
           </td>
           </tr>
            <tr>
            <td style=" padding-top:20px; width:100%; text-align:center; font-size:28px;font-family:Times New Roman;  font-weight:bold;">
            INSTITUTE OF LIFE SCIENCES
            </td>
            </tr>
             <tr>
            <td style=" width:100%; text-align:center; font-size:16px; font-family:Times New Roman; font-style:italic;">
           Nalco square, Chandrasekharpur, Bhubaneswar – 751023
            </td>
            </tr>
             <tr>
            <td style=" padding-top:10px; width:100%; text-align:center; font-size:14px; font-family:Times New Roman; font-style:normal;font-weight:bold; text-decoration:underline;">
           PURCHASE INDENT FORM
            </td>
            </tr>
             <tr>
            <td style=" padding-top:10px; width:100%; text-align:center;
                 font-size:12px; font-family:Times New Roman; font-style:normal;">
          <table cellpadding="0" cellspacing="0" width="100%" style=" text-align:left;">
          <tr>
          <td style=" padding-left:100px; width:70%;" align="left">Quotation  No :&nbsp;
          <asp:TextBox ID="txtQuotationNo" TabIndex="2" runat="server" CssClass="txt" Width="150px"></asp:TextBox>
          <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtQuotationNo" 
                  ErrorMessage="Required" ValidationGroup="a"></asp:RequiredFieldValidator>
                  
                  </td>
          <td style=" width:30%;" align="left">&nbsp;</td>
          </tr>
           <tr>
          <td style=" padding-left:100px; width:70%;" align="left">To</td>
          <td style=" width:30%;" align="left">Date :&nbsp;
          <asp:TextBox ID="txtDate" runat="server" Width="100px" TabIndex="3"></asp:TextBox><asp:Image ID="Image1" runat="server" ImageUrl="~/images/dateimage.bmp"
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
    ValidationGroup="a"></asp:CompareValidator>  </td>
          </tr>
          </table >
            </td>
            </tr>
             <tr>
            <td style=" padding-top:20px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;font-weight:bold;
                  padding-left:200px; ">
          The Stores & Purchase Officer
            </td>
            </tr>
             <tr>
            <td style=" padding-top:20px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:200px; ">
          The Stores & Purchase The following article(s) are required for use in Division/Project/Construction work/Maintenance
            </td>
            </tr>
             <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
          work/ Office&nbsp;&nbsp;<asp:TextBox ID="txtProject" runat="server" Width="600" TabIndex="4"></asp:TextBox>
          <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ForeColor="Red" runat="server" ControlToValidate="txtProject" 
                  ErrorMessage="Required" ValidationGroup="a"></asp:RequiredFieldValidator>
          </td>
            </tr>
              <tr>
            <td style=" padding-left:100px; padding-top:5px; width:100%; text-align:left; font-size:12px; font-family:Times New Roman; font-style:normal;font-weight:bold; text-decoration:underline;">
          (If payment is to be made from project, kindly indicate the name of the Project).
            </td>
            </tr>
             <tr>
            <td style=" padding-left:100px; padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;">
           <table cellpadding="0" cellspacing="0" width="100%" style=" text-align:left;">
        
           <tr>
           <td colspan="4" align="left" style=" border:1px solid #000; width:100%;height:250px; vertical-align:top;">
               <asp:UpdatePanel ID="UpdatePanel3" runat="server" UpdateMode="Conditional">
               <ContentTemplate>
                 <div style="overflow:auto; height:100%; vertical-align:top;">
    <asp:GridView ID="grvItem" runat="server" AutoGenerateColumns="False" Width="100%"  
            onrowdeleting="grvItem_RowDeleting"
             PageSize="50" 
             onrowcreated="grvItem_RowCreated">
            <Columns>
                <asp:TemplateField>
                <HeaderTemplate>
                 <table style="width:100%;" cellpadding="0" cellspacing="0">
                       <tr style=" color:Black;" valign="top">
                       <td style="width:5%;" align="center">Sl.No</td>
                       <td style="width:35%;" align="center">Full description with complete specifications</td>
                        <td style="width:10%;" align="center">Qty.</td>
                         <td style="width:2%;">&nbsp;</td>
                          <td style="width:20%;" align="center">Remarks(Please specify details regarding use)</td>
                            <td style="width:2%;">&nbsp;</td>
                             <td style="width:20%;" align="center">Approx. Price</td>
                             <td style="width:3%;">&nbsp;</td>
                              <td style="width:3%;">&nbsp;</td>
                       </tr>
                       </table>
                </HeaderTemplate>
                    <ItemTemplate>
                       <table style="width:100%;" cellpadding="0" cellspacing="0">
                       <tr style="height:15px;" valign="top">
                        <td style="width:5%; text-align:center;" align="center">
                       <asp:TextBox ID="txtslno" TabIndex="5" CssClass="cAlign" runat="server" Font-Size="11px" Text=' <%# Container.DataItemIndex + 1 %>' Width="90%" AutoPostBack="true"></asp:TextBox>
                       </td>
                       <td style="width:35%; text-align:center;" align="center">
                       <asp:TextBox ID="txtitm" TabIndex="6" CssClass="cAlign" runat="server" Font-Size="11px" Text='<%# Bind("parts_name") %>' Width="90%" AutoPostBack="true" ontextchanged="txtitm_TextChanged"></asp:TextBox>
                       </td>
                     
                       <td style="width:10%; text-align:center;" align="center">
                       <asp:TextBox ID="txtqty" runat="server" TabIndex="7" CssClass="cAlign" Font-Size="11px" Width="90%" Text='<%# Bind("itm_qty") %>'></asp:TextBox> 
                        </td>
                        <td style="width:2%;">
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" 
                         ControlToValidate="txtQty" ErrorMessage="*" ValidationExpression="^\d+$" 
                         ValidationGroup="x">
                       </asp:RegularExpressionValidator>
                        </td>
                          <td style="width:20%; text-align:center;" align="center">
                       <asp:TextBox ID="txtdesc" TabIndex="8" CssClass="cAlign" runat="server" Font-Size="11px" Width="90%" Text='<%# Bind("itm_desc") %>'></asp:TextBox>    
                       </td>
                       <td style="width:2%;">
                       <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                            ControlToValidate="txtPrice" ErrorMessage="*" 
                            ValidationExpression="^(((([0-9]{1,2},)([0-9]{2},)*[0-9]{3})|[0-9]{1,7})(\.[0-9]{1,2})?)$" 
                            ValidationGroup="x"></asp:RegularExpressionValidator>
                       </td>
                       <td style="width:20%; text-align:center;" align="center">
                       <asp:TextBox ID="txtprice" CssClass="cAlign" TabIndex="9" runat="server" Font-Size="11px" Width="90%" Text='<%# Bind("itm_amt") %>'></asp:TextBox>    
                       </td>
                       <td style="width:3%;">
                       <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" 
                            ControlToValidate="txtPrice" ErrorMessage="*" 
                            ValidationExpression="^(((([0-9]{1,2},)([0-9]{2},)*[0-9]{3})|[0-9]{1,7})(\.[0-9]{1,2})?)$" 
                            ValidationGroup="x"></asp:RegularExpressionValidator>
                       </td>
                      
                       <td style="width:3%;">
                           <asp:ImageButton ID="ImageButton1" runat="server" TabIndex="10"  ImageUrl="~/images/delete.png" CommandName="delete" />
                       </td>
        
                       </table>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
     </div>
               </ContentTemplate>
               </asp:UpdatePanel>
          
           </td>
           </tr>
           </table>
            </td>
            </tr>
             <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
          Please furnish names of manufacturers/firms from whom the quotations are to be invited.
            </td>
            </tr>
             <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
         1.&nbsp;&nbsp;<asp:TextBox ID="txtfrm1" runat="server" Width="80%" TabIndex="11"></asp:TextBox></td>
            </tr>
            <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
         2.&nbsp;&nbsp;<asp:TextBox ID="txtfrm2" runat="server" Width="80%" TabIndex="12"></asp:TextBox></td>
            </tr>
            <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
         3.&nbsp;&nbsp;<asp:TextBox ID="txtfrm3" runat="server" Width="80%" TabIndex="13"></asp:TextBox></td>
            </tr>
            <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
         4.&nbsp;&nbsp;<asp:TextBox ID="txtfrm4" runat="server" Width="80%" TabIndex="14"></asp:TextBox></td>
            </tr>
            <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
         5.&nbsp;&nbsp;<asp:TextBox ID="txtfrm5" runat="server" Width="80%" TabIndex="15"></asp:TextBox></td>
            </tr>
            <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
         6.&nbsp;&nbsp;<asp:TextBox ID="txtfrm6" runat="server" Width="80%" TabIndex="16"></asp:TextBox></td>
            </tr>
            <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
         7.&nbsp;&nbsp;<asp:TextBox ID="txtfrm7" runat="server" Width="80%" TabIndex="17"></asp:TextBox></td>
            </tr>
            <tr>
            <td style=" padding-top:40px; width:100%; text-align:right;
                 font-size:16px; font-family:Times New Roman; font-style:normal; font-weight:bold;
                  padding-right:50px; ">
      Signature of Indenting Officer
            </td>
            </tr>
            <tr>
            <td style=" padding-top:10px; width:100%; text-align:right;
                 font-size:16px; font-family:Times New Roman; font-style:normal; font-weight:bold;
                  padding-right:50px; ">
                   <asp:TextBox ID="txtindenter" runat="server" Width="150px" TabIndex="18" CssClass="uppercase"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ForeColor="Red" runat="server" 
                    ControlToValidate="txtindenter" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
                 
     
            </td>
            </tr>
            <tr>
            <td style=" padding-left:100px; padding-top:15px; width:100%; text-align:left; font-size:12px; font-family:Times New Roman; font-style:normal;font-weight:bold; text-decoration:underline;">
         If the indent is for proprietary articles, please certify to this effect below:
            </td>
            </tr>
             <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
         The above Equipment/Chemicals, Reagents, Store materials are manufactured by M/s.
            </td>
            </tr>
             <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
                <asp:TextBox ID="txtsuplr1" runat="server" Width="600px" TabIndex="19"></asp:TextBox>&nbsp;&nbsp; and marketed by
            </td>
            </tr>
              <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
             M/s.&nbsp;<asp:TextBox ID="txtsuplr2" runat="server" Width="500px" TabIndex="20"></asp:TextBox>&nbsp;&nbsp; only serves our
            </td>
            </tr>
            <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
       purpose. It is hereby certified that there are no other manufacturers producing items as described above /
            </td>
            </tr>
            <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
       No other make is acceptable for the following reasons. (Score off the one that is not applicable):
            </td>
            </tr>
              <tr>
            <td style=" padding-top:60px; width:100%; text-align:right;
                 font-size:16px; font-family:Times New Roman; font-style:normal; font-weight:bold;
                  padding-right:50px; ">
      Indenting Officer
            </td>
            </tr>
              <tr>
            <td style=" padding-top:10px; width:100%; text-align:center; font-size:16px; font-family:Times New Roman; font-style:normal;font-weight:bold; text-decoration:underline;">
          STORES SECTION
            </td>
            </tr>
             <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
      Certified that:
            </td>
            </tr>
             <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:200px; ">
     i. The materials as indented are not available in stores
            </td>
            </tr>
             <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:200px; ">
      ii. The following similar items are available which may be seen by the Indenting Officer, if these can serve
their purpose.
            </td>
            </tr>
            <tr>
            <td style=" padding-top:60px; width:100%; text-align:right;
                 font-size:16px; font-family:Times New Roman; font-style:normal; font-weight:bold;
                  padding-right:50px; ">
      Store Keeper
      <br />
                <asp:TextBox ID="txtStoreKeeper" runat="server" Width="150px" TabIndex="21"></asp:TextBox>
                
            </td>
            </tr>
            </table>
         </asp:View>
       
        <asp:View ID="View2" runat="server">
       <SRI:smgrid  id="grid1" runat="server"></SRI:smgrid>

         <asp:GridView ID="GrvIndent" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                DataKeyNames="IND_ID" ForeColor="#333333"  Font-Size="11px"
                                GridLines="None"  
                                 PageSize="10" Width="100%"                        
                onrowcommand="GrvIndent_RowCommand" 
               
                >
                <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />

                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    <asp:BoundField DataField="IND_ID" HeaderText="ID" 
                                      HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"  
                                        ReadOnly="True" SortExpression="IND_ID" >
                                         <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="IND_NO" HeaderText="Indent No" 
                                        SortExpression="IND_NO">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                      <asp:BoundField DataField="COT_NO" HeaderText="Quotation No" 
                                        SortExpression="COT_NO">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="IND_DATE" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}"
                                        SortExpression="IND_DATE">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    
                                     <asp:BoundField DataField="TOT_QTY" HeaderText="Qty" 
                                        SortExpression="TOT_QTY">
                                        <HeaderStyle HorizontalAlign="RIGHT" />
                                        <ItemStyle HorizontalAlign="RIGHT" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="TOT_amt" HeaderText="Amount" 
                                        SortExpression="TOT_amt">
                                        <HeaderStyle HorizontalAlign="RIGHT" />
                                        <ItemStyle HorizontalAlign="RIGHT" />
                                    </asp:BoundField>
                                   <asp:BoundField DataField="RQ_NO" HeaderText="Token No"  HtmlEncode="false"
                                        SortExpression="RQ_NO">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:ButtonField ButtonType="Link" CommandName="show" 
                                        HeaderStyle-HorizontalAlign="Center" Text="Edit">
                                       <HeaderStyle HorizontalAlign="Center" />
                                       <ControlStyle Font-Underline="false" ForeColor="#3333CC" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:ButtonField>
                                     <asp:ButtonField ButtonType="Link" CommandName="frm" 
                                        HeaderStyle-HorizontalAlign="Center" Text="Indent File">
                                       <HeaderStyle HorizontalAlign="Center" />
                                       <ControlStyle Font-Underline="false" ForeColor="#3333CC" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:ButtonField>
                                      <asp:TemplateField>
                                     <ItemTemplate>
                                           <asp:HyperLink ID="HyperLink2" runat="server" Font-Underline="false"
                                           NavigateUrl='<%# Eval("ind_id", "../Maintenance/GetIndentFile.aspx?ID={0}") %>'
                                           Text="Quotation"></asp:HyperLink>
                                           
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
               <asp:HiddenField ID="hdnQtaNo" runat="server" />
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
        <asp:Label ID="lblPopupMessage" runat="server"  ForeColor="Red"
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
  <asp:PostBackTrigger ControlID="GrvIndent" />
  </Triggers>
    </asp:UpdatePanel>

</asp:Content>

