<%@ page title="" language="C#" masterpagefile="~/Maintenance/MaintenanceMaster.master" autoeventwireup="true" inherits="Maintenance_ChangePassword, App_Web_ieosloca" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
   .changeyear{ margin-top:100px; border:1px solid gray; text-align:left;}
   </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MAINTENANCE</a></span>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
<span class="lnk2">Change Password</span>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="RightPart" Runat="Server">
<asp:Panel ID="Panel1" runat="server" Width="350px" Height="100px" CssClass="changeyear">
            <div style=" float:left;">&nbsp;&nbsp;</div>
            <div style=" float:right;">
             <asp:ImageButton ID="btnPopupClose" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose_Click" /></div>
        
        <table style=" font-size:11px; width:90%; margin-top:30px;" cellpadding="0" cellspacing="0">
       <tr>
         <td style=" padding-left:10px; width:35%;" align="left">New Password</td>
        <td  style=" width:2%;" align="left">:</td>
        <td align="left">
             <asp:TextBox ID="txtpwd" runat="server" TextMode="Password"></asp:TextBox>     
        </td>
        </tr> 
        <tr>
         <td style=" width:35%;" align="left">&nbsp;</td>
        <td  style=" width:2%;" align="left">&nbsp;</td>
        <td align="left">
               <asp:Button ID="btnsave" runat="server" Text="Save"  Width="120px" Font-Size="12px"
        onclick="btnsave_Click" />
         
        </td>
        </tr> 
         <tr>
        <td align="left" colspan="3" style="  padding-left:10px;">
        <asp:Label ID="lblmessage" runat="server" Text="" ForeColor="Red" Font-Size="12px"></asp:Label>  
         </td>
        </tr> 
        </table>
        </asp:Panel>
</asp:Content>

