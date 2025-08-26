<%@ page title="" language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_BackupManager, App_Web_h5it1foa" culture="en-GB" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
    .lAlign{ text-align:left;}
    .rAlign{ text-align:right;}
    .grv{ overflow:scroll;}
    .hidenColumn{ display:none;}
    .tbl{ font-family:Microsoft Sans Serif; font-size:11px; width:100%;}
.txtFont{ font-size:10px;}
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
 .overlay img{ margin-top:200px; margin-left:550px;}
 .backup{ margin-top:100px; border:1px solid gray; text-align:left;}

</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MANAGEMENT</a></span>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
 <span class="lnk2">Backup Manager</span>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
</asp:Content>
<asp:Content ID="Content6" ContentPlaceHolderID="RightPart" Runat="Server">
 <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
    <ContentTemplate>
    <asp:Label ID="lblMessage" runat="server" Text="" Font-Bold="true" Font-Size="14px"></asp:Label>
    <br />
    <br />
    <asp:Panel ID="Panel1" runat="server" Width="450px" Height="100px" CssClass="backup">
            <div style=" float:left;">&nbsp;&nbsp;</div>
            <div style=" float:right;">
             <asp:ImageButton ID="btnPopupClose" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose_Click" /></div>
  <table style=" font-size:11px; width:90%; margin-top:30px;" cellpadding="0" cellspacing="0">
    <tr valign="top">
    <td width="30%" align="left" style=" padding-left:10px;"><b></b></td>
    <td width="70%" align="left">
        <asp:TextBox ID="txtfileName" runat="server" Width="200px" Visible="false"></asp:TextBox>
        </td>
    </tr>
    <tr valign="top">
    <td width="30%" align="left"></td>
    <td width="70%" align="left">
        <asp:Button ID="btnOk" runat="server" Text="Download Backup" Font-Bold="true"
         Font-Size="15px" onclick="btnOk_Click" Width="200px" />
              <asp:UpdateProgress ID="UpdateProgress1" runat="server" 
AssociatedUpdatePanelID="UpdatePanel1" DynamicLayout="true" >
    <ProgressTemplate >
        <div class="overlay"> 
        <img src="../images/wait.gif" alt="" width="100px" height="90px" />
    </div>
    </ProgressTemplate>
</asp:UpdateProgress> 
    </td>
    </tr>
    <tr>
    <td width="30%" align="left"></td>
    <td width="70%" align="left">
        </td>
    </tr>
    </table>
 
 </asp:Panel>
   
  
     </ContentTemplate>
  <Triggers>
  <asp:PostBackTrigger ControlID="btnOk" />
  </Triggers>
    </asp:UpdatePanel>
</asp:Content>

