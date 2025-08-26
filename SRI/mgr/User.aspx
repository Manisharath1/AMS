<%@ page title="" language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_User, App_Web_emiko-ta" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<script type="text/javascript">
        $(function() {
            $('.search_textbox').each(function(i) {
            $(this).quicksearch("[id*=GrvUser] tr:not(:has(th))", {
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
     .hidenColumn{ display:none;}
    .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;}
.td1{ width:130px; padding-top:2px;}
.td2{ width:2px;}
.td3{ width:200px; padding-top:2px;}
.td4{ width:150px; }
.pnl{ margin-top:10px; margin-left:5px; padding:10px;}
.pnl2{ padding:5px;}
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MANAGEMENT</a></span>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">User Master</span>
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
   
	<li class="liRightBrd"><asp:ImageButton ID="lnkSave" runat="server"  ValidationGroup="a" ToolTip="Save"
            ImageUrl="~/images/save2.png" CssClass="fnt" onclick="lnkSave_Click" /></li>
	<li class="liRightBrd"><asp:ImageButton ID="lnkUndo" runat="server" ToolTip="Back"
            ImageUrl="~/images/back.png" CssClass="fnt" onclick="lnkUndo_Click" /></li>
	
	
	
<li><asp:ImageButton ID="lnkcancel" runat="server" ImageUrl="~/images/cancel.png" CssClass="fnt"  
	 onclick="lnkcancel_Click" ToolTip="Cancel"></asp:ImageButton></li>
<li><asp:ImageButton ID="lnkNew" runat="server" ImageUrl="~/images/add.png" CssClass="fnt"  
	 onclick="lnkNew_Click" ToolTip="Add"></asp:ImageButton></li>
</ul>
    </ContentTemplate>
     <Triggers>
<asp:PostBackTrigger ControlID="lnkUndo" />
<asp:PostBackTrigger ControlID="lnkSave" />
<asp:PostBackTrigger ControlID="lnkPrevious" />
<asp:PostBackTrigger ControlID="lnkNext" />
 <asp:PostBackTrigger ControlID="lnkLast" />
  <asp:PostBackTrigger ControlID="lnkFirst" />
   <asp:PostBackTrigger ControlID="lnkNew" />
    <asp:PostBackTrigger ControlID="lnkcancel" />
</Triggers>
    </asp:UpdatePanel>

</asp:Content>
<asp:Content ID="Content6" ContentPlaceHolderID="RightPart" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
    <ContentTemplate>
      
     <asp:MultiView ID="MultiView1" runat="server">
     
        <asp:View ID="View1" runat="server">
        <table style=" width:90%; margin-top:50px;" cellpadding="0" cellspacing="0">
         <tr>
       <td class="td1" align="left">&nbsp;</td>
       <td colspan="3" align="left" style=" padding:5px;">
       <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
       
       </td>
        </tr>
         <tr>
        <td class="td1" align="left"></td>
        <td  class="td2" align="left"></td>
        <td class="td3" align="left">
            <asp:TextBox ID="txtId" runat="server" CssClass="txt" Text="Auto" Enabled="false" Visible="false"></asp:TextBox>
            
            </td>
            <td class="td4" align="left"></td>
        <td rowspan="6" align="left">
            <asp:UpdatePanel ID="UpdatePanel3" runat="server">
            <ContentTemplate>
             <asp:Image ID="Image1" runat="server" Width="100px" Height="100px" />
            <br /><br />
             <asp:FileUpload ID="FileUpload1" runat="server"/>&nbsp;<br />
             <asp:LinkButton ID="btnupload" runat="server" 
            onclick="btnupload_Click" Font-Underline="True" ForeColor="#6600FF">Upload</asp:LinkButton> 
            </ContentTemplate>
            <Triggers>
             <asp:PostBackTrigger ControlID="btnupload" />
            </Triggers>
            </asp:UpdatePanel>
            
        </td>
        </tr>
        <tr>
        <td class="td1" align="left">User Name</td>
        <td  class="td2" align="left">:</td>
        <td class="td3" align="left">
            <asp:TextBox ID="txtName" runat="server" CssClass="txt" autocomplete="off"></asp:TextBox>
            </td>
            <td class="td4" align="left">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtName" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
         <td class="td1" align="left">User Type</td>
        <td  class="td2" align="left">:</td>
        <td class="td3" align="left">
            <asp:DropDownList ID="ddlUserType" runat="server" DataTextField="user_type_name" DataValueField="user_type_id" Width="150px"
                      AppendDataBoundItems="true" Height="20px">
                  </asp:DropDownList>&nbsp;
                
                  
        </td>
        <td class="td4" align="left">
         <asp:CustomValidator ID="CustomValidator1" runat="server" ControlToValidate="ddlUserType" ValidateEmptyText="true"   Font-Size="11px"
                   ClientValidationFunction="CustomValidator1_SeverValidate" ErrorMessage="Select a User Type" ValidationGroup="a">
                  </asp:CustomValidator>
        </td>
        </tr>
        <%-- <tr>
         <td class="td1" align="left">Department</td>
        <td  class="td2" align="left">:</td>
        <td class="td3" align="left">
            <asp:DropDownList ID="ddlDepartment" runat="server" DataTextField="dept_name" 
            DataValueField="dept_id" 
                      AppendDataBoundItems="true" Height="20px" Width="150px" >
                  </asp:DropDownList>&nbsp;
                
                
        </td>
        <td class="td4" align="left">
         <asp:CustomValidator ID="CustomValidator2" runat="server" ControlToValidate="ddlDepartment" ValidateEmptyText="true"   Font-Size="11px"
                   ClientValidationFunction="CustomValidator2_SeverValidate" ErrorMessage="Select a Department" ValidationGroup="a">
                  </asp:CustomValidator> 
        </td>
        </tr>--%>
        <tr>
        <td class="td1" align="left">Email Id</td>
        <td  class="td2" align="left">:</td>
        <td class="td3" align="left">
            <asp:TextBox ID="txtMailId" runat="server" CssClass="txt"></asp:TextBox>  
            
        </td>
        <td class="td4" align="left">
         <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtMailId" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>  
        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtMailId" ErrorMessage="Mention your gmail Id" 
                                     ValidationExpression="\w+([-+.]\w+)*@(gmail.com|sagacityinfotech.co.in)" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>
        </td>
        
        </tr> 
          <tr>
        <td class="td1" align="left">Mobile No</td>
        <td  class="td2" align="left">:</td>
        <td class="td3" align="left">
            <asp:TextBox ID="txtMobileNo" runat="server" CssClass="txt"></asp:TextBox>  
            
        </td>
        <td class="td4" align="left">
         <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtMobileNo" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>  
       <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"  Font-Size="11px"
                                     ControlToValidate="txtMobileNo" ErrorMessage="*" 
                                     ValidationExpression="(([ \n]*[0-9]){10}[ \n]*,)*([ \n]*[0-9]){10}" 
                                     ValidationGroup="a"></asp:RegularExpressionValidator>
        </td>
        
        </tr> 
       <%--  <tr>
        <td class="td1" align="left">Email Password</td>
        <td  class="td2" align="left">:</td>
        <td class="td3" align="left">
            <asp:TextBox ID="txtMailPassword" runat="server" CssClass="txt" TextMode="Password"></asp:TextBox>  
            
        </td>
        <td class="td4" align="left">
         <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtMailPassword" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
        </td>
        
        </tr> --%>
         <tr>
        <td class="td1" align="left">Login Id</td>
        <td  class="td2" align="left">:</td>
        <td class="td3" align="left">
            <asp:TextBox ID="txtLoginId" runat="server" CssClass="txt"></asp:TextBox>     
            </td>
            <td class="td4" align="left">
             <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtLoginId" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
            </td>
        <td align="left">

         
        </td>
        </tr>
          <tr>
         <td class="td1" align="left">Password</td>
        <td  class="td2" align="left">:</td>
        <td align="left" colspan="3">
          
             <asp:TextBox ID="txtpwd" runat="server" TextMode="Password"></asp:TextBox>&nbsp;&nbsp;
              
            <asp:LinkButton
                ID="lnkChangePwd" runat="server" 
                onclick="lnkChangePwd_Click" Font-Size="12px">Change Password</asp:LinkButton>

        </td>
       
        </tr>
      <tr>
         <td class="td1" align="left">&nbsp;</td>
        <td  class="td2" align="left">&nbsp;</td>
        <td align="left" colspan="3">
           <asp:Label ID="lblPwdMsg" runat="server" Text="" Font-Size="12px" ForeColor="Red"></asp:Label>
         </td>
       
        </tr>
        </table>
        </asp:View>
        <asp:View ID="View2" runat="server">
        <div style=" width:100%; height:40px;">
    <div id="topsearch" style=" width:80%; height:90%; float:left; text-align:left; ">
    <table width="100%">
    <tr valign="top">
    <td style=" width:40%;"> <asp:TextBox ID="txtSearch" runat="server" Height="25px"
          Width="100%" CssClass="search_textbox"></asp:TextBox>
    </td>
    <td>  <asp:ImageButton ID="imgSearch" runat="server" ImageUrl="~/layout/search2.png" 
            onclick="imgSearch_Click" /></td>
   
    </tr>
    </table>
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

         <asp:GridView ID="GrvUser" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                DataKeyNames="user_id" ForeColor="#333333" 
                                GridLines="None"  Font-Size="12px"
                                 PageSize="20" Width="100%" 
              onrowdatabound="GrvUser_RowDataBound"                   
                onrowcommand="GrvUser_RowCommand" 
                onrowdeleting="GrvUser_RowDeleting" 
                onpageindexchanging="GrvUser_PageIndexChanging" 
                >
                <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />

                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                    <asp:BoundField DataField="user_id" HeaderText="ID" 
                                    HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"  
                                        ReadOnly="True" SortExpression="user_id" >
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                        </asp:BoundField>
                                    <asp:BoundField DataField="user_name" HeaderText="Name" HtmlEncode="false"
                                        SortExpression="user_name">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   
                                    <asp:BoundField DataField="user_type_name" HeaderText="User Type" 
                                        SortExpression="user_type_name">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   <%--  <asp:BoundField DataField="dept_name" HeaderText="Department" 
                                        SortExpression="dept_name">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>--%>
                                    <asp:BoundField DataField="user_login_id" HeaderText="Login Id" HtmlEncode="false"
                                        SortExpression="asst_alias">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                   
                                     <asp:ImageField DataImageUrlField="user_img" HeaderText="Image" 
                                        SortExpression="user_img" DataImageUrlFormatString="../images/profile/{0}">
                                        <ControlStyle Height="30px" Width="50px" />
                                        <ItemStyle Height="30px" Width="50px" />
                                    </asp:ImageField>
                                    <asp:ButtonField ButtonType="Link" CommandName="show" 
                                        HeaderStyle-HorizontalAlign="Center" Text="Edit">
                                       <HeaderStyle HorizontalAlign="Center" />
                                       <ControlStyle Font-Underline="True" ForeColor="#3333CC" />
                                        <ItemStyle HorizontalAlign="Center" />
                                    </asp:ButtonField>
                                    <asp:TemplateField>
                                    <ItemTemplate>
                                      <asp:Label ID="lblmob" runat="server" Text='<%# Bind("user_mob") %>' Visible="false"></asp:Label>
                                      <asp:Label ID="lblimg" runat="server" Text='<%# Bind("user_img") %>' Visible="false"></asp:Label>
                                 <asp:Label ID="lblpwd" runat="server" Text='<%# Bind("user_password") %>' Visible="false"></asp:Label>
                                 <asp:Label ID="lblAuthen" runat="server" Text='<%# Bind("USER_AUTHN_MODE") %>' Visible="false"></asp:Label>
                                 <asp:Label ID="lblAccess" runat="server" Text='<%# Bind("USER_ACCESS_LIMIT") %>' Visible="false"></asp:Label>
                                <asp:Label ID="lblmail" runat="server" Text='<%# Bind("user_mail_id") %>' Visible="false"></asp:Label>
                                     <asp:Label ID="lbltype" runat="server" Text='<%# Bind("user_type_id") %>' Visible="false"></asp:Label>
                                      <asp:Label ID="lbldept" runat="server" Text='<%# Bind("dept_id") %>' Visible="false"></asp:Label>
                                    <asp:ImageButton ID="ImageButton1" runat="server"
                                     ImageUrl="~/images/del2.png" CommandName="delete"
                                     OnClientClick="alert('Sorry...! You have no Permission .')"  />      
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
  <asp:PostBackTrigger ControlID="GrvUser" />
    </Triggers>
    </asp:UpdatePanel>
</asp:Content>

