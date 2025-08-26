<%@ page title="" language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_Authentication, App_Web_yth34hfv" %>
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
<span class="lnk3">Authentication Master</span>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel2" runat="server">
    <ContentTemplate>
     <ul class="action">
	<li class="liRightBrd"><asp:ImageButton ID="lnkSave" runat="server"  ValidationGroup="a" ToolTip="Save"
            ImageUrl="~/images/save2.png" CssClass="fnt" onclick="lnkSave_Click" /></li>
	<li class="liRightBrd"><asp:ImageButton ID="lnkEdit" runat="server" ToolTip="Edit"
            ImageUrl="~/images/edit.png" CssClass="fnt" onclick="lnkEdit_Click" /></li>
	<li class="liRightBrd"><asp:ImageButton ID="lnkUndo" runat="server" ToolTip="Back"
            ImageUrl="~/images/back.png" CssClass="fnt" onclick="lnkUndo_Click" /></li>
	<li class="liRightBrd"><asp:ImageButton ID="lnkPrevious" runat="server" ToolTip="Previous"
            ImageUrl="~/images/goPrevious.png" CssClass="fnt" 
            onclick="lnkPrevious_Click"/></li>
	<li class="liRightBrd"><asp:ImageButton ID="lnkNext" runat="server" ToolTip="Next"
            ImageUrl="~/images/goNext.png" CssClass="fnt" onclick="lnkNext_Click" /></li>
	<li><asp:ImageButton ID="lnkDelete" runat="server" ImageUrl="~/images/delete.png" CssClass="fnt"  ToolTip="Delete"/></li>
<li><asp:ImageButton ID="lnkcancel" runat="server" ImageUrl="~/images/cancel.png" CssClass="fnt"  
	 onclick="lnkcancel_Click" ToolTip="Cancel"></asp:ImageButton></li>
<li><asp:ImageButton ID="lnkNew" runat="server" ImageUrl="~/images/add.png" CssClass="fnt"  
	 onclick="lnkNew_Click" ToolTip="Add"></asp:ImageButton></li>
</ul>
    </ContentTemplate>
     <Triggers>
      <asp:PostBackTrigger ControlID="lnkNew" />
      </Triggers>
    </asp:UpdatePanel>
 

</asp:Content>


<asp:Content ID="Content6" ContentPlaceHolderID="RightPart" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>  
     <asp:MultiView ID="MultiView1" runat="server">
        <asp:View ID="View1" runat="server">
        <table style=" width:100%; margin-top:0px;" cellpadding="0" cellspacing="0">
         <tr valign="top">
       <td class="td1" align="left">&nbsp;</td>
       <td colspan="3" align="left" style=" padding:5px;">
        <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
       
       </td>
        </tr>
        <tr valign="top">
        
        <td  colspan="4" align="left" style="padding-left:20px;">
            
             <asp:RadioButton ID="rdoGeneral" runat="server" AutoPostBack="true"  Text="General" GroupName="t"
                oncheckedchanged="rdoGeneral_CheckedChanged" />&nbsp;&nbsp;&nbsp;
             <asp:RadioButton ID="rdoGroup" runat="server" AutoPostBack="true"  Text="Group" GroupName="t"
                oncheckedchanged="rdoGroup_CheckedChanged" />&nbsp;&nbsp;&nbsp;
             <asp:DropDownList ID="ddltype" runat="server" DataTextField="user_type_name" DataValueField="user_type_id" 
                      AppendDataBoundItems="true" Height="20px" Width="200px"   AutoPostBack="true"
                onselectedindexchanged="ddltype_SelectedIndexChanged">
                  </asp:DropDownList>
            <asp:CustomValidator ID="CustomValidator1" runat="server" ControlToValidate="ddltype" ValidateEmptyText="true"
                   ClientValidationFunction="CustomValidator1_SeverValidate" ErrorMessage="Select a Group" ValidationGroup="a">
                  </asp:CustomValidator>
           
           
        </td>
        </tr> 
         <tr valign="top">
          <td  colspan="4" align="left" style=" padding-bottom:5px;">
            <div style=" width:100%; min-height:500px; overflow:auto; border:solid 1px green; float:left; margin-top:5px;">
    
       <asp:GridView ID="GrvAuthentication" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                               ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="50" Width="100%"
               
                 PagerSettings-Mode="NextPreviousFirstLast" PagerSettings-NextPageText="Next"
                  PagerSettings-PreviousPageText="Previous" 
               PagerSettings-FirstPageText="First" PagerSettings-LastPageText="Last" PagerStyle-BorderStyle="NotSet">
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                         <asp:BoundField DataField="module_id" HeaderText="Module id" HeaderStyle-HorizontalAlign="Left"
                         ItemStyle-HorizontalAlign="left">
                        <HeaderStyle HorizontalAlign="left"></HeaderStyle>
                        <ItemStyle HorizontalAlign="left"></ItemStyle>
                    </asp:BoundField>
                      <asp:BoundField DataField="module_name" HeaderText="Module name" HeaderStyle-HorizontalAlign="Left"
                         ItemStyle-HorizontalAlign="left">
                        <HeaderStyle HorizontalAlign="left"></HeaderStyle>
                        <ItemStyle HorizontalAlign="left"></ItemStyle>
                    </asp:BoundField>
                     <asp:TemplateField HeaderText="Create">
                        <ItemTemplate>
                            <asp:CheckBox ID="chk_Create" runat="server" Enabled="true" />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:CheckBox ID="chk_Create" runat="server" />
                        </EditItemTemplate>
                         <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                        <ItemStyle HorizontalAlign="Center"></ItemStyle>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Update">
                        <ItemTemplate>
                            <asp:CheckBox ID="chk_Update" runat="server" Enabled="true" />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:CheckBox ID="chk_Update" runat="server" />
                        </EditItemTemplate>
                         <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                        <ItemStyle HorizontalAlign="Center"></ItemStyle>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="View">
                        <ItemTemplate>
                            <asp:CheckBox ID="chk_View" runat="server" Enabled="true" />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:CheckBox ID="chk_View" runat="server" />
                        </EditItemTemplate>
                         <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                        <ItemStyle HorizontalAlign="Center"></ItemStyle>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Delete">
                        <ItemTemplate>
                            <asp:CheckBox ID="chk_Delete" runat="server" Enabled="true" />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:CheckBox ID="chk_Delete" runat="server" />
                        </EditItemTemplate>
                         <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                        <ItemStyle HorizontalAlign="Center"></ItemStyle>
                    </asp:TemplateField>
                       <asp:TemplateField HeaderText="Select All">
                        <ItemTemplate>
                       
                         <asp:CheckBox ID="chk_All" runat="server" Enabled="true" AutoPostBack="True" 
                                oncheckedchanged="chk_All_CheckedChanged" />
                      
                           
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:CheckBox ID="chk_All" runat="server" />
                        </EditItemTemplate>
                         <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                        <ItemStyle HorizontalAlign="Center"></ItemStyle>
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
          </td>
         </tr>
        </table>
       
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

