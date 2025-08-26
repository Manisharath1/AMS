<%@ page language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_MultiAllocation, App_Web_emiko-ta" title="Untitled Page" culture="en-GB" %>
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

     function CustomValidator1_SeverValidate(sender, args) {
         if (args.Value != "0")
             args.IsValid = true;
         else
             args.IsValid = false;
     }
   
</script>

<style type="text/css">
    .brcd{ text-align:center; font-size:15px; font-weight:bold; width:200px; height:20px; margin-left:95px;}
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
<span class="lnk2">Multi Allocation</span>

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
        <div style=" background-color:#DCE2E8; float:right; width:360px; height:30px; font-size:11px; margin-right:0px; padding-top:2px;">
&nbsp;&nbsp;&nbsp;Issue No &nbsp;<asp:TextBox ID="txtIssueNo" runat="server" Width="100px"></asp:TextBox>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator4" ControlToValidate="txtIssueNo"
  runat="server" ValidationGroup="a" ErrorMessage="*"></asp:RequiredFieldValidator>
 Date &nbsp;<asp:TextBox ID="txtDate" runat="server" Width="100px"></asp:TextBox>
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
           <%--<tr>
         <td class="td1" align="left">Cabin Name <b style=" color:Red;vertical-align:middle;">*</b></td>
        <td  class="td2" align="left"></td>
        <td  align="left" colspan="2">
           
                  <asp:DropDownList ID="ddlCabin" runat="server" DataTextField="cbn_number" DataValueField="cbn_id" 
                 AutoPostBack="true"      AppendDataBoundItems="true" Height="20px" Width="200px"
                 >
                  </asp:DropDownList>
                  <asp:CustomValidator ID="CustomValidator1" runat="server" ControlToValidate="ddlCabin" ValidateEmptyText="true"
                   ClientValidationFunction="CustomValidator1_SeverValidate" ErrorMessage="Select a Cabin No" ValidationGroup="a">
                  </asp:CustomValidator>
        </td>
        
        </tr>--%>
        <tr>
         <td class="td1" align="left">Indenter Name <b style=" color:Red;vertical-align:middle;">*</b></td>
        <td  class="td2" align="left"></td>
        <td  align="left" colspan="2">
            <asp:DropDownList ID="ddlIndenter" runat="server" DataTextField="user_name" DataValueField="user_id" 
                 AutoPostBack="true"      AppendDataBoundItems="true" Height="20px" Width="200px"
                onselectedindexchanged="ddlIndenter_SelectedIndexChanged" >
                  </asp:DropDownList>
                 
                 
        </td>
        
        </tr>
        <tr>
         <td class="td1" align="left">Barcode</td>
        <td  class="td2" align="left"></td>
        <td align="left" colspan="2">
        <asp:TextBox ID="txtBarcode" runat="server" Width="200px"></asp:TextBox>
        &nbsp;&nbsp;
            <asp:Button ID="btnView" runat="server" Text="View" onclick="btnView_Click" />
        </td>
       
        </tr>
        <tr>
         <td class="td1" align="left">Barcode List</td>
        <td  class="td2" align="left"></td>
        <td align="left" colspan="2" style=" padding-top:15px; height:250px;">
        <div style=" width:60%; height:100%; overflow:auto;border-bottom:1px solid gray;
             border-right:1px solid gray;border-left:1px solid gray;border-top:1px solid gray;">
                         <asp:GridView ID="GrvMyAsset" runat="server" AllowPaging="True"  Font-Size="11px"
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                DataKeyNames="ASST_ENTR_ID" ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="20" Width="100%" 
                 
                onpageindexchanging="GrvMyAsset_PageIndexChanging"
                >
                <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />

                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                   <asp:TemplateField>
                                   <ItemTemplate>   
                                    <asp:CheckBox ID="chkSelect" runat="server" Enabled="true"/>  
                                   </ItemTemplate>
                                  
                                   </asp:TemplateField>
                                    <asp:BoundField DataField="ASST_BRCD" HeaderText="Barcode" 
                                        SortExpression="ASST_BRCD">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   
                                    <asp:BoundField DataField="ASST_NAME" HeaderText="Asset Name"  NullDisplayText=""
                                        SortExpression="ASST_NAME">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="asst_brnd_name" HeaderText="Brand Name" 
                                        SortExpression="asst_brnd_name">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                     
                                     <asp:BoundField DataField="wrnt_upto" HeaderText="Wrranty Upto" DataFormatString="{0:dd/MMM/yyyy}"
                                        SortExpression="wrnt_upto">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                 
                                   
                                  
                                </Columns>
                                <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" Font-Bold="True" ForeColor="White" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                                <EmptyDataTemplate>
                       <table style="width:100%;" cellpadding="0" cellspacing="0">
                 <tr style=" background-color:#667989; color:White;" valign="top">
                  <td style="width:25%;" align="center">Barcode</td>
                       <td style="width:25%;" align="center">Asset</td>
                        <td style="width:25%;" align="center">Brand</td>
                         <td style="width:25%;" align="center">Wrranty</td>
                          
                       </tr>
                </table>
                   
                   </EmptyDataTemplate>
                            </asp:GridView>
                          
</div>
            </td>
       
        </tr>
        <tr><td colspan="4" style=" height:15px;">&nbsp;</td></tr>
        <tr>
         <td class="td1" align="left">Indenter List</td>
        <td  class="td2" align="left"></td>
        <td align="left" colspan="2" style=" padding-top:15px; 
            height:200px; ">
<div style="border-bottom:1px solid gray; border-right:1px solid gray;border-top:1px solid gray;
    border-left:1px solid gray; width:60%; height:100%; overflow:auto;" >
  <asp:CheckBoxList ID="chkIndenter" runat="server" Width="100%" RepeatColumns="3" RepeatDirection="Vertical" RepeatLayout="Table">
        </asp:CheckBoxList></div>
<asp:CustomValidator runat="server" ID="cvDemoList"
  ClientValidationFunction="ValidateDemoList"
  ErrorMessage="Select a Indenter ." ValidationGroup="b"></asp:CustomValidator>
            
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


         <asp:GridView ID="GrvAllocation" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                DataKeyNames="asml_id" ForeColor="#333333" 
                                GridLines="None"  Font-Size="12px"
                                 PageSize="20" Width="100%" 
                 onrowdatabound="GrvAllocation_RowDataBound"                  
                onrowcommand="GrvAllocation_RowCommand" 
                onpageindexchanging="GrvAllocation_PageIndexChanging" 
                 onrowdeleting="GrvAllocation_RowDeleting"
                 >
                 <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    <asp:BoundField DataField="asml_id" HeaderText="ID"
                                    HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn" 
                                        ReadOnly="True" SortExpression="asml_id" >
                                         <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="asml_num" HeaderText="Allocation Number" 
                                        SortExpression="asml_num">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="asml_date" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}"
                                        SortExpression="asml_date">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="ASML_TOT_PCS" HeaderText="Number of Assets" 
                                        SortExpression="ASML_TOT_PCS" NullDisplayText="">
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
                                    
                                    
                                    </ItemTemplate>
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
  <asp:PostBackTrigger ControlID="GrvAllocation" /> 
    <asp:PostBackTrigger ControlID="ddlIndenter" /> 

  </Triggers>
    </asp:UpdatePanel>

</asp:Content>

