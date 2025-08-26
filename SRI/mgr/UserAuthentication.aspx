<%@ page title="" language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" enableeventvalidation="false" inherits="mgr_UserAuthentication, App_Web_h5it1foa" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
  <script type="text/javascript">
      $(function() {
          $('.search_textbox').each(function(i) {
          $(this).quicksearch("[id*=Grvuser] tr:not(:has(th))", {
                  'testQuery': function(query, txt, row) {
                      return $(row).children(":eq(" + (i + 1) + ")").text().toLowerCase().indexOf(query[0].toLowerCase()) != -1;
                  }
              });
          });
      });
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
<span class="lnk2">User Authentication</span>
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
        <table style=" width:90%; margin-top:0px;" cellpadding="0" cellspacing="0">
         <tr valign="top">
       <td class="td1" align="left">&nbsp;</td>
       <td colspan="3" align="left" style=" padding:5px;">
       <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
        
       </td>
        </tr>
        <tr valign="top">
        <td align="left" class="td1">User Name :</td>
        <td  colspan="3" align="left">      
          <asp:DropDownList ID="ddlUser" runat="server" DataTextField="user_name" DataValueField="user_id" 
                      AppendDataBoundItems="true" Height="20px" Width="150px"   AutoPostBack="true"
                onselectedindexchanged="ddlUser_SelectedIndexChanged">
                  </asp:DropDownList>
            <asp:CustomValidator ID="CustomValidator1" runat="server" ControlToValidate="ddlUser" ValidateEmptyText="true"
                   ClientValidationFunction="CustomValidator1_SeverValidate" ErrorMessage="Select a User" ValidationGroup="a">
                  </asp:CustomValidator>
           
           
        </td>
        </tr> 
           <tr valign="top">
        <td align="left" class="td1"> Authentication Mode : </td>
        <td  colspan="3" align="left"> 
             <asp:DropDownList ID="ddlAuthenticationMode" runat="server" DataTextField="authn_type" DataValueField="authn_type" 
                      AppendDataBoundItems="true" Height="20px" Width="150px"   AutoPostBack="true"
                onselectedindexchanged="ddlAuthenticationMode_SelectedIndexChanged">
                  </asp:DropDownList>
                  &nbsp;&nbsp;
                   <asp:CheckBox ID="chkLimitUser" runat="server" Text="Limited User" 
                 oncheckedchanged="chkLimitUser_CheckedChanged" />
            <asp:CustomValidator ID="CustomValidator2" runat="server" ControlToValidate="ddlAuthenticationMode" ValidateEmptyText="true"
                   ClientValidationFunction="CustomValidator2_SeverValidate" ErrorMessage="Select a Authentication Mode" ValidationGroup="a">
                  </asp:CustomValidator>
           
           
        </td>
        </tr> 
        </table>
         <div style=" width:100%; min-height:500px; overflow:auto; border:solid 1px green; float:left; margin-top:5px;">
       <asp:GridView ID="GrvAuthentication" runat="server"
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                               ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="35" Width="100%" 
               
                 PagerSettings-Mode="NextPreviousFirstLast" PagerSettings-NextPageText="Next"
                  PagerSettings-PreviousPageText="Previous" 
               PagerSettings-FirstPageText="First" PagerSettings-LastPageText="Last" 
                 PagerStyle-BorderStyle="NotSet" 
                
                 onselectedindexchanged="GrvAuthentication_SelectedIndexChanged" 
                 onrowdatabound="GrvAuthentication_RowDataBound">
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                         <asp:BoundField DataField="MDL_ID" HeaderText="Module id" HeaderStyle-HorizontalAlign="Left"
                         ItemStyle-HorizontalAlign="Left">
                        <HeaderStyle HorizontalAlign="Left"></HeaderStyle>
                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                    </asp:BoundField>
                      <asp:BoundField DataField="module_name" HeaderText="Module name" HeaderStyle-HorizontalAlign="Left"
                         ItemStyle-HorizontalAlign="Left">
                        <HeaderStyle HorizontalAlign="Left"></HeaderStyle>
                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                    </asp:BoundField>
                     <asp:TemplateField>
                        <ItemTemplate>
                            <asp:CheckBox ID="chk_Create" runat="server" Enabled="true"
                             />
                        </ItemTemplate>  
                        <HeaderTemplate>
                         <asp:CheckBox ID="chk_Allcr" runat="server" Enabled="true" AutoPostBack="True" 
                              Text="Create"   oncheckedchanged="chk_Allcr_CheckedChanged" /> 
                        </HeaderTemplate>
                         <HeaderStyle HorizontalAlign="left"></HeaderStyle>
                        <ItemStyle HorizontalAlign="left"></ItemStyle>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Update">
                        <ItemTemplate>
                            <asp:CheckBox ID="chk_Update" runat="server" Enabled="true"
                            />
                        </ItemTemplate> 
                          <HeaderTemplate>
                         <asp:CheckBox ID="chk_Allupd" runat="server" Enabled="true" AutoPostBack="True" 
                              Text="Update"   oncheckedchanged="chk_Allupd_CheckedChanged" /> 
                        </HeaderTemplate>
                         <HeaderStyle HorizontalAlign="left"></HeaderStyle>
                        <ItemStyle HorizontalAlign="left"></ItemStyle>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="View">
                        <ItemTemplate>
                            <asp:CheckBox ID="chk_View" runat="server" Enabled="true"
                           />
                        </ItemTemplate> 
                          <HeaderTemplate>
                         <asp:CheckBox ID="chk_Allvw" runat="server" Enabled="true" AutoPostBack="True" 
                              Text="View"   oncheckedchanged="chk_Allvw_CheckedChanged" /> 
                        </HeaderTemplate>
                         <HeaderStyle HorizontalAlign="left"></HeaderStyle>
                        <ItemStyle HorizontalAlign="left"></ItemStyle>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Delete">
                        <ItemTemplate>
                            <asp:CheckBox ID="chk_Delete" runat="server" Enabled="true"
                           />
                        </ItemTemplate>
                          <HeaderTemplate>
                         <asp:CheckBox ID="chk_Alldel" runat="server" Enabled="true" AutoPostBack="True" 
                              Text="Delete"   oncheckedchanged="chk_Alldel_CheckedChanged" /> 
                        </HeaderTemplate>
                         <HeaderStyle HorizontalAlign="left"></HeaderStyle>
                        <ItemStyle HorizontalAlign="left"></ItemStyle>
                    </asp:TemplateField>
                       <asp:TemplateField HeaderText="Select All">
                        <ItemTemplate>
                            <asp:CheckBox ID="chk_All" runat="server" Enabled="true" AutoPostBack="True" 
                                oncheckedchanged="chk_All_CheckedChanged" />
                            <asp:Label ID="rowStatus" runat="server" Text="" Visible="false"></asp:Label>
                        </ItemTemplate>            
                         <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                        <ItemStyle HorizontalAlign="Center"></ItemStyle>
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
        </asp:View>
    
         <asp:View ID="View2" runat="server">
          <div style=" width:100%; height:40px;">
    <div id="topsearch" style=" width:80%; height:90%; float:left; text-align:left; ">
    <table width="100%">
    <tr valign="top">
    <td style=" width:40%;"> 
        <asp:TextBox ID="txtSearch" runat="server" Height="25px" CssClass="search_textbox"
          Width="100%"></asp:TextBox>
    </td>
    <td>
        <asp:ImageButton ID="imgSearch" runat="server" ImageUrl="~/layout/search2.png" 
            onclick="imgSearch_Click" /></td>
   
    </tr>
    </table>
    &nbsp; 
                                       
    </div>
    <div style=" width:20%; float:right; ">
   &nbsp;
      </div>                                
    </div>
         <asp:GridView ID="Grvuser" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                DataKeyNames="user_id" ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="20" Width="100%" 
                onrowcommand="Grvuser_RowCommand" 
                
                onpageindexchanging="Grvuser_PageIndexChanging" 
                 PagerSettings-Mode="NextPreviousFirstLast" PagerSettings-NextPageText="Next"
                  PagerSettings-PreviousPageText="Previous" 
               PagerSettings-FirstPageText="First" PagerSettings-LastPageText="Last" PagerStyle-BorderStyle="NotSet">
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    <asp:BoundField DataField="user_id" HeaderText="ID" InsertVisible="False" 
                                        ReadOnly="True" SortExpression="user_id" >
                                         <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                         </asp:BoundField>
                                    <asp:BoundField DataField="user_name" HeaderText="Name" 
                                        SortExpression="user_name">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   
                                   
                                   
                                   
                                    <asp:ButtonField ButtonType="Link" CommandName="show" 
                                        HeaderStyle-HorizontalAlign="Center" Text="View">
                                       <HeaderStyle HorizontalAlign="Center" />
                                       <ControlStyle Font-Underline="True" ForeColor="#3333CC" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:ButtonField>
                                   
                                </Columns>
                                <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" ForeColor="black" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                            </asp:GridView>
                             <asp:HiddenField ID="hdnid" runat="server" />
         </asp:View>
         <asp:View ID="View3" runat="server">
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

