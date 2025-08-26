<%@ page title="" language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_ChangeYear, App_Web_h5it1foa" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
 <style type="text/css">
   .changeyear{ margin-top:100px; border:1px solid gray; text-align:left;}
   </style> 
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MANAGEMENT</a></span>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
</asp:Content>
<asp:Content ID="Content6" ContentPlaceHolderID="RightPart" Runat="Server">
 <asp:Panel ID="Panel1" runat="server" Width="500px" Height="400px" CssClass="changeyear">
            <div style=" float:left;">
             <asp:Button ID="btnsave" runat="server" Text="Update"  Width="80px" Font-Size="13px"
        onclick="btnsave_Click" /><asp:Label ID="lblmessage" runat="server" Text="" ForeColor="Red" Font-Size="12px"></asp:Label>
            </div><div style=" float:right;"> <asp:ImageButton ID="btnPopupClose" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose_Click" /></div>
        <div style=" width:100%; height:100%; overflow:scroll;">
         <asp:GridView ID="GrvYear" runat="server"
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                               ForeColor="#333333" 
                                GridLines="None"  
                                 PageSize="20" Width="100%"
                                 onpageindexchanging="GrvYear_PageIndexChanging" >
                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                <Columns>
                         <asp:BoundField DataField="fyr_id" HeaderText="id" HeaderStyle-HorizontalAlign="Left"
                         ItemStyle-HorizontalAlign="Center">
                        <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                        <ItemStyle HorizontalAlign="Center"></ItemStyle>
                    </asp:BoundField>
                      <asp:BoundField DataField="fyr_year" HeaderText="Year" HeaderStyle-HorizontalAlign="Left"
                         ItemStyle-HorizontalAlign="Center">
                        <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                        <ItemStyle HorizontalAlign="Center"></ItemStyle>
                    </asp:BoundField>
                    <asp:BoundField DataField="FYR_START_DATE" HeaderText="Start Date" HeaderStyle-HorizontalAlign="Left" DataFormatString="{0:dd/MM/yyyy}"
                         ItemStyle-HorizontalAlign="Center">
                        <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                        <ItemStyle HorizontalAlign="Center"></ItemStyle>
                    </asp:BoundField>
                    <asp:BoundField DataField="FYR_END_DATE" HeaderText="End Date" HeaderStyle-HorizontalAlign="Left" DataFormatString="{0:dd/MM/yyyy}"
                         ItemStyle-HorizontalAlign="Center">
                        <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                        <ItemStyle HorizontalAlign="Center"></ItemStyle>
                    </asp:BoundField>
                     <asp:TemplateField HeaderText="Create">
                        <ItemTemplate>
                            <asp:CheckBox ID="chk" runat="server" Enabled="true" />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:CheckBox ID="chk" runat="server" />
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
        </asp:Panel>
</asp:Content>

