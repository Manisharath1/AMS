<%@ page language="C#" masterpagefile="~/mgr/MGRmaster.master" autoeventwireup="true" inherits="mgr_NotAuthorised, App_Web_emiko-ta" title="" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ActionMenuL" Runat="Server">
<span class="lnk2"><a href="Default.aspx">MANAGEMENT</a></span>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ActionMenuM" Runat="Server">
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ActionMenuR" Runat="Server">
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="RightPart" Runat="Server">
<table cellpadding="0" cellspacing="0" style=" width:50%; margin-left:50px; margin-top:50px;">
                  <tr>
                <%--  <td width="100px"></td>--%>
                      <td align="left" 
                          
                          style=" width:500px; font-family: arial, Helvetica, sans-serif; font-size: 20px; font-style: normal; color: #336699;" >
                          <br />
                          <br />
                          Unauthorised Access !<br />
                          <br />
                                                </td>
                                                 <td></td>
                  </tr>
                 
              </table>
</asp:Content>

