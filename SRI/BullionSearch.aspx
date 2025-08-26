<%@ page language="C#" autoeventwireup="true" inherits="BullionSearch, App_Web__rzl2yip" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Asset Management System</title>
          <meta http-equiv="X-UA-Compatible" content="IE=7,8,9,10"  />
      <link rel="shortcut icon" type="image/x-icon" href="favicon.ico" />
     <link href="common.css" rel="stylesheet" type="text/css" />

</head>
<body>
    <form id="form1" runat="server">
     <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
          <center>
    <div id="main">
    <div id="header">
   <div id="headerL">
   <div id="title" style="background:left url(images/logo.png) no-repeat;">&nbsp;
</div>

</div>
<div id="headerR">
  
   
</div>
<div class="clear"></div>
<div id="menu">
   <div id="menuL">
     
       <span class="lnk2"><a href="Default.aspx">Search Result</a></span>

       </div>
       <div id="menuM">
      

       </div>
   <div id="menuR" style=" z-index:2;">
<asp:ImageButton ID="lnkprint2" runat="server" ToolTip="Print"
            ImageUrl="~/images/print2.png" CssClass="fnt" onclick="lnkPrint_Click" />
   </div>
   <div class="clear"></div>
    </div>
    </div>
    
      <div id="PageBody">
    <div id="bodyL">
   
     &nbsp;
    </div>
     <div id="bodyM">
       
     </div>
    <div id="bodyR">
 <div style=" width:100%; height:35px;">
    <div style=" width:78%; float:left; text-align:left; padding-left:10px;">
     
    </div>
    <div style=" width:20%; float:right;">
    <table cellpadding="0" cellspacing="0" style="">
    <tr>
    <td style=" padding-bottom:3px;"><asp:Label ID="lblPageNumber" runat="server" Text="-" Font-Bold="true" ForeColor="Black"></asp:Label></td>
    <td style=" padding-top:5px;"> <asp:ImageButton ID="btnprev" runat="server" OnClick="btnprev_Click"  /></td>
    <td style=" padding-top:5px;"> <asp:ImageButton ID="btnnext" runat="server" OnClick="btnnext_Click" /></td>
    </tr>
    </table>
      </div>   
      <div style="clear:both;"></div>                             
    </div>
       <div style=" text-align:left; float:left; width:100%;margin-top:2px; margin-bottom:2px; margin-left:10px;">
         
         <asp:Label ID="lblMessage" runat="server" Text="" ForeColor="Red"></asp:Label>
                                
    </div>
       <div style=" width:100%;height:450px; float:left; margin-top:5px; margin-left:10px;">
           <div style="font-family:Times New Roman;width:100%;height:100%;overflow:auto;">
          
              <asp:GridView ID="grvBullionResult" runat="server" AllowPaging="True" 
                                AllowSorting="False" AutoGenerateColumns="False" CellPadding="4" 
                                ForeColor="#333333"  Font-Size="11px" PageSize="20"
                                GridLines="None"   ShowFooter="true" 
                                  Width="100%" 
                                          onrowdatabound="grvBullionResult_RowDataBound"     
                                            onpageindexchanging="grvBullionResult_PageIndexChanging"  
                                              
                                                >
                                                  <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                              <Columns>
                                               <asp:BoundField DataField="sl"
                                                HeaderText="Sl.No" 
                                        SortExpression="sl">
                                        <HeaderStyle HorizontalAlign="left" Width="2%" />
                                        <ItemStyle HorizontalAlign="left" Width="2%" />
                                    </asp:BoundField>
                                     <asp:TemplateField HeaderText="Barcode Number">
                                     <ItemTemplate>
                                      
                                         <asp:HyperLink ID="HyperLink1" 
                                          runat="server" NavigateUrl='<%# Bind("brcdPath") %>'
                                           Text='<%# Bind("asst_brcd") %>' Target="_blank"/>
                                  
                                  
                                    </ItemTemplate>
                                     <HeaderStyle HorizontalAlign="left" Width="7%" />
                                        <ItemStyle HorizontalAlign="left" Width="7%" />
                                    </asp:TemplateField>
                                              <asp:BoundField DataField="ASST_INST_INDER_NAME" HeaderText="Indenter Name" 
                                        SortExpression="ASST_INST_INDER_NAME">
                                        <HeaderStyle HorizontalAlign="left" Width="15%"/>
                                        <ItemStyle HorizontalAlign="left" Width="15%" />
                                    </asp:BoundField>
                                  <asp:BoundField DataField="ASST_NAME" HeaderText="Item Description" 
                                        SortExpression="ASST_NAME">
                                        <HeaderStyle HorizontalAlign="left" Width="20%"/>
                                        <ItemStyle HorizontalAlign="left" Width="20%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="wrnt" HeaderText="Under Warranty" 
                                        SortExpression="wrnt">
                                        <HeaderStyle HorizontalAlign="left" Width="7%"/>
                                        <ItemStyle HorizontalAlign="left" Width="7%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="ASST_INST_DT" HeaderText="Date of Installation" 
                                        SortExpression="ASST_INST_DT">
                                        <HeaderStyle HorizontalAlign="left" Width="7%"/>
                                        <ItemStyle HorizontalAlign="left" Width="7%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="ASST_INST_PLACE_NAME" HeaderText="Install Place" 
                                        SortExpression="ASST_INST_PLACE_NAME">
                                        <HeaderStyle HorizontalAlign="left" Width="10%"/>
                                        <ItemStyle HorizontalAlign="left" Width="10%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="BaseValue" HeaderText="Purchase Value" 
                                        SortExpression="BaseValue">
                                        <HeaderStyle HorizontalAlign="left" Width="7%"/>
                                        <ItemStyle HorizontalAlign="left" Width="7%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="BookValue" HeaderText="Book Value" 
                                        SortExpression="BookValue">
                                        <HeaderStyle HorizontalAlign="left" Width="7%"/>
                                        <ItemStyle HorizontalAlign="left" Width="7%" />
                                    </asp:BoundField>
                                     <asp:BoundField DataField="ASST_NRR" HeaderText="Remarks" 
                                        SortExpression="ASST_NRR">
                                        <HeaderStyle HorizontalAlign="left" Width="20%"/>
                                        <ItemStyle HorizontalAlign="left" Width="20%" />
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
     
         
     <asp:Button ID="Button1" runat="server" Text="Button" style="display:none;"/>
<asp:ModalPopupExtender ID="ModalPopupExtender1" runat="server" TargetControlID="Button1" PopupControlID="pnlMessage"
 >
</asp:ModalPopupExtender>
<asp:Panel ID="pnlMessage" runat="server" 
 style="padding:5px 5px 5px 5px; background-color:#DCE8EE;border:5px solid #669DB9;-moz-border-radius:4px;-webkit-border-radius:4px;-khtml-border-radius:4px;border-radius:4px; font-size:10px; width:400px; display:none;">
<div style=" float:right; width:30px;">
    <asp:ImageButton ID="ImageButton5" runat="server" ImageUrl="~/images/close.png" OnClick="btnPopupClose_Click" /></div>
    <div style=" clear:both;">&nbsp;</div>
    <asp:Panel ID="Panel1" runat="server">
     <table style=" width:90%;" cellpadding="0" cellspacing="0">
  
    <tr valign="top">
     
         <td style=" padding-left:50px;" align="left">
             <asp:Label ID="lblPopupMessage" runat="server" Text="" Font-Size="12px" Font-Bold="true"></asp:Label>
             <br />
             <br />
         </td>
         <td>&nbsp;</td>
    </tr>
    </table>
    </asp:Panel>

</asp:Panel>
     
       
    </div>
    <div class="clear"></div>
    </div>
    
    <div id="footer">
    <div id="ftrhr"><hr /></div>
<div id="ftrcontain">A Product of &nbsp; <a href="http://sagacityinfotech.co.in" target="_blank">
            Sagacity Infotech Pvt Ltd .</a></div>
</div>
    </div>
    </center>

    </form>
</body>
</html>
