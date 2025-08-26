<%@ page title="" language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_Asset_Register, App_Web_yth34hfv" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
    .hidenColumn{ display:none;}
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
<span class="lnk2">Fixed Asset Register</span>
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

<asp:Content ID="Content6" ContentPlaceHolderID="RightPart" Runat="Server">
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>
     <asp:MultiView ID="MultiView1" runat="server">
     <asp:View ID="View1" runat="server">
         <div style=" width:100%; height:40px;">
    <div style=" width:80%; float:left; text-align:left; padding:5px; ">
     <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
                            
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

  <table style=" width:90%; margin-top:1px;" cellpadding="0" cellspacing="0">
        <tr valign="top">
        <td colspan="3" align="left">
        <table cellpadding="0" cellspacing="0" style=" width:100%; font-size:12px;">
        <tr>
        <td align="left" style=" width:10%;">Asset  Group</td>
        <td align="left" style=" width:1%;">:</td>
        <td align="left" style=" width:25%;">
        <asp:DropDownList ID="ddlAssetGroup" runat="server" 
        DataTextField="agrp_name" DataValueField="agrp_id" AutoPostBack="true"
        AppendDataBoundItems="true" Height="20px" Width="200px" >
        </asp:DropDownList>
        </td>
        <td align="left" style=" width:15%;"></td>
        <td align="left" style=" width:1%;"></td>
        <td align="left" style=" width:25%;"></td>
        <td align="left" style=" width:15%;"></td>
        <td align="left" style=" width:1%;"></td>
        <td align="left" style=" width:25%;"></td>
        <td align="left"></td>       
        </tr>
        </table>
        
        </td>
       <td align="right"></td>
        </tr>
        
  </table>
           <div style=" width:100%;height:500px;  border:solid 1px green; float:left; margin-top:5px;">
           <div style="width:100%;height:100%;overflow:auto;">
              <asp:GridView ID="grvAssetRegis" runat="server" PageSize="20"
                            CellPadding="4"  ForeColor="#333333"  Font-Size="11px" Font-Names="Verdana"
                                GridLines="None" 
                                               Width="100%"  AutoGenerateColumns="False" 
                                              
                                               onpageindexchanging="grvAssetRegis_PageIndexChanging"
                                               onrowdatabound="grvAssetRegis_RowDataBound"
                                                  AllowPaging="True">
                                                  <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                              <Columns>
                                               <asp:BoundField DataField="ASST_ENTR_DATE"
                                                HeaderText="Date" 
                                        SortExpression="ASST_ENTR_DATE">
                                        <HeaderStyle HorizontalAlign="left" Width="10%" />
                                        <ItemStyle HorizontalAlign="left" Width="10%" />
                                    </asp:BoundField>
                                    <asp:TemplateField HeaderText="Particular of Asset">
                                     <ItemTemplate>
                                       <asp:Label ID="lblbrcd" runat="server"  Text='<%# Bind("asst_name") %>'
                                          ></asp:Label>
                                         <asp:HyperLink ID="HyperLink1" 
                                          runat="server" NavigateUrl='<%# Bind("brcdPath") %>'
                                           Text='<%# Bind("asst_brcd") %>' Target="_blank"/>
                                  
                                  
                                    </ItemTemplate>
                                     <HeaderStyle HorizontalAlign="left" Width="20%" />
                                        <ItemStyle HorizontalAlign="left" Width="20%" />
                                    </asp:TemplateField>
                                   
                                     <asp:BoundField DataField="suplr" HeaderText="Supplier" 
                                        SortExpression="suplr">
                                        <HeaderStyle HorizontalAlign="left" Width="19%"/>
                                        <ItemStyle HorizontalAlign="left" Width="19%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="bill" HeaderText="Bill No.and Date" 
                                        SortExpression="bill">
                                        <HeaderStyle HorizontalAlign="left" Width="11%" />
                                        <ItemStyle HorizontalAlign="left" Width="11%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="BaseValue" HeaderText="Cost of the Asset" 
                                        SortExpression="BaseValue">
                                        <HeaderStyle HorizontalAlign="right" Width="5%" />
                                        <ItemStyle HorizontalAlign="right" Width="5%" />
                                    </asp:BoundField>
                                    
                                     <asp:BoundField DataField="noofdepr" HeaderText="No of Depr" 
                                        SortExpression="BaseValue">
                                        <HeaderStyle HorizontalAlign="right" Width="3%" />
                                        <ItemStyle HorizontalAlign="right" Width="3%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="deptvalue" HeaderText="Depr Value" 
                                        SortExpression="deptvalue">
                                        <HeaderStyle HorizontalAlign="right" Width="5%" />
                                        <ItemStyle HorizontalAlign="right" Width="5%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="curvalue" HeaderText="Current Value" 
                                        SortExpression="curvalue">
                                        <HeaderStyle HorizontalAlign="right" Width="5%" />
                                        <ItemStyle HorizontalAlign="right" Width="5%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="location" HeaderText="Location of Asset" 
                                        SortExpression="location">
                                        <HeaderStyle HorizontalAlign="right" Width="10%" />
                                        <ItemStyle HorizontalAlign="right" Width="10%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="desc" HeaderText="Remarks" 
                                        SortExpression="desc">
                                        <HeaderStyle HorizontalAlign="left" Width="12%" />
                                        <ItemStyle HorizontalAlign="left" Width="12%" />
                                    </asp:BoundField>
                                              </Columns>
                                               <FooterStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#667989" ForeColor="White" Font-Bold="True" HorizontalAlign="Center" />
                               
                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                <HeaderStyle BackColor="#667989" Font-Bold="True" ForeColor="White" />
                                <EditRowStyle BackColor="#E2DED6" />
                                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                                              </asp:GridView>
         
         </div>
          </div>
     
                            
       <asp:HiddenField ID="hdnid" runat="server" />
              <asp:HiddenField ID="hdnFyr" runat="server" />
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

