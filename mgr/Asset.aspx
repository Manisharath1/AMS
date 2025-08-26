<%@ page language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_Asset, App_Web_yth34hfv" title="" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
       <script type="text/javascript">
        $(function() {
            $('.search_textbox').each(function(i) {
            $(this).quicksearch("[id*=GrvAsset] tr:not(:has(th))", {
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
</script>
<style type="text/css">
    .hidenColumn{ display:none;}
    .tbl{ font-family:Microsoft Sans Serif; font-size:12px; color:Gray;}
.td1{ width:130px; padding-top:2px;}
.td2{ width:2px;}
.td3{ width:400px; padding-top:2px;}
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
<span class="lnk2"><a href="Default.aspx">MANAGEMENT</a></span>
   
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
 <span class="lnk2">Asset Master</span>
   
   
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
   <asp:PostBackTrigger ControlID="lnkcancel" />
    <asp:PostBackTrigger ControlID="lnkNew" />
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
         <%--<tr>
        <td class="td1" align="left">Asset Id</td>
        <td  class="td2" align="left">:</td>
        <td class="td3" align="left">
            <asp:TextBox ID="txtId" runat="server" CssClass="txt" Text="Auto" Enabled="false"></asp:TextBox>
            
            </td>
        <td>
        &nbsp;
        </td>
        </tr>--%>
        <tr>
        <td class="td1" align="left">Asset Name</td>
        <td  class="td2" align="left">:</td>
        <td class="td3" align="left">
            <asp:TextBox ID="txtName" runat="server" TextMode="MultiLine"
             Height="40px" autocomplete="off" Width="200px"></asp:TextBox> 
                             <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtName" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
            </td>
        <td>
         &nbsp;
        </td>
        </tr>
        <tr>
         <td class="td1" align="left">Group Name</td>
        <td  class="td2" align="left">:</td>
        <td class="td3" align="left">
            <asp:DropDownList ID="ddlGroup" runat="server" DataTextField="agrp_name"
             DataValueField="agrp_id" 
                      AppendDataBoundItems="true" Height="20px" Width="200px">
                  </asp:DropDownList>
                   <asp:CustomValidator ID="CustomValidator1" runat="server" ControlToValidate="ddlGroup" ValidateEmptyText="true"  Font-Size="11px"
                   ClientValidationFunction="CustomValidator1_SeverValidate" ErrorMessage="Select a Group" ValidationGroup="a">
                  </asp:CustomValidator>
                 
        </td>
        <td>
         &nbsp;
        </td>
        </tr>
         <tr>
        <td class="td1" align="left">Alias</td>
        <td  class="td2" align="left">:</td>
        <td class="td3" align="left">
            <asp:TextBox ID="txtAllias" runat="server" CssClass="txt" autocomplete="off" Width="120px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtAllias" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"  Font-Size="11px"
            ErrorMessage="Only 3 character allowed" ValidationExpression="\w{1,3}" ValidationGroup="a" ControlToValidate="txtAllias"></asp:RegularExpressionValidator> 
            </td>
        <td>
         &nbsp;
        </td>
        </tr>
          <tr>
         <td class="td1" align="left">Description</td>
        <td  class="td2" align="left">:</td>
        <td class="td3" align="left">
            <asp:TextBox ID="txtDesc" runat="server" TextMode="MultiLine" Width="200px" Height="30px" CssClass="bigtxt"></asp:TextBox>
        </td>
        <td> &nbsp;</td>
        </tr>
       <tr>
        <td class="td1" align="left">Asset Type</td>
        <td  class="td2" align="left">:</td>
        <td class="td3" align="left" style=" padding-top:2px;">
           <asp:RadioButtonList ID="rdoAssetType" runat="server" RepeatDirection="Horizontal">
             <asp:ListItem>Depreciable</asp:ListItem>
             <asp:ListItem>Evaluable</asp:ListItem>
             </asp:RadioButtonList>
            
            </td>
        <td>
           <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="rdoAssetType" 
                  ErrorMessage="*" ValidationGroup="a"></asp:RequiredFieldValidator>
        </td>
        </tr>
        </table>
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
    <table>
    <tr>
    <td style=" padding-bottom:3px;"><asp:Label ID="lblPageNumber" runat="server" Text="-" Font-Bold="true" ForeColor="Black"></asp:Label></td>
    <td style=" padding-top:3px;"> <asp:ImageButton ID="btnprev" runat="server" OnClick="btnprev_Click"  /></td>
    <td style=" padding-top:3px;"> <asp:ImageButton ID="btnnext" runat="server" OnClick="btnnext_Click" /></td>
    </tr>
    </table>
      </div>                                
    </div>
         <asp:GridView ID="GrvAsset" runat="server" AllowPaging="True" 
                                 
                                 AutoGenerateColumns="False" CellPadding="4" 
                                DataKeyNames="asst_id" ForeColor="#333333" 
                                GridLines="None"  Font-Size="12px"
                                 PageSize="20" Width="100%" 
                                 onrowdatabound="GrvAsset_RowDataBound"
                onrowcommand="GrvAsset_RowCommand"  
                onrowdeleting="GrvAsset_RowDeleting" 
                onpageindexchanging="GrvAsset_PageIndexChanging" 
               >
                                <PagerSettings FirstPageText="First" LastPageText="Last" 
                                    Mode="NumericFirstLast" NextPageText="&gt;&gt;" PreviousPageText="&lt;&lt;" />
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                                     <asp:BoundField DataField="asst_id" HeaderText="ID" 
                                     HeaderStyle-CssClass="hidenColumn" ItemStyle-CssClass="hidenColumn"
                                        ReadOnly="True" SortExpression="asst_id">
                                         <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                        </asp:BoundField>
                                    <asp:boundfield datafield="asst_name" headertext="Name" HtmlEncode="false"
                                       >
                                        <headerstyle horizontalalign="left" />
                                        <itemstyle horizontalalign="left" />
                                    </asp:boundfield>
                                 
                                   <asp:BoundField DataField="agrp_name" HeaderText="Asset Group" 
                                        >
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="asst_alias" HeaderText="Alias" HtmlEncode="false"
                                        SortExpression="asst_alias">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="asst_type" HeaderText="Asset Type" 
                                        SortExpression="asst_desc">
                                        <HeaderStyle HorizontalAlign="left" />
                                        <ItemStyle HorizontalAlign="left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="asst_desc" HeaderText="Description" HtmlEncode="false"
                                        SortExpression="asst_desc" NullDisplayText="">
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
                                     <asp:Label ID="lbldepr" runat="server" Text='<%# Bind("agrp_id") %>' Visible="false"></asp:Label>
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
  <asp:PostBackTrigger ControlID="GrvAsset" />
  </Triggers>
    </asp:UpdatePanel>
   
</asp:Content>

