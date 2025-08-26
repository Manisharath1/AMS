<%@ page language="C#" autoeventwireup="true" inherits="Maintenance_print_IndentForm, App_Web_5syc5bg5" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Untitled Page</title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
      <table cellpadding="0" cellspacing="0" width="100%">
            <tr>
            <td style=" width:100%; text-align:center; font-size:28px;font-family:Times New Roman;  font-weight:bold;">
            INSTITUTE OF LIFE SCIENCES
            </td>
            </tr>
             <tr>
            <td style=" width:100%; text-align:center; font-size:16px; font-family:Times New Roman; font-style:italic;">
           Nalco square, Chandrasekharpur, Bhubaneswar – 751023
            </td>
            </tr>
             <tr>
            <td style=" padding-top:10px; width:100%; text-align:center; font-size:14px; font-family:Times New Roman; font-style:normal;font-weight:bold; text-decoration:underline;">
           PURCHASE INDENT FORM
            </td>
            </tr>
             <tr>
            <td style=" padding-top:10px; width:100%; text-align:center;
                 font-size:12px; font-family:Times New Roman; font-style:normal;">
          <table cellpadding="0" cellspacing="0" width="100%" style=" text-align:left;">
          <tr>
          <td style=" padding-left:100px; width:70%;" align="left">Cotetion No :&nbsp;<asp:Label ID="lblcot" runat="server" Width="150px"></asp:Label></td>
          <td style=" width:30%;" align="left">Date:&nbsp;<asp:Label ID="lblDate" runat="server" Text=""></asp:Label></td>
          </tr>
           <tr>
          <td style=" padding-left:100px; width:70%;" align="left">To</td>
          <td style=" width:30%;" align="left">&nbsp;</td>
          </tr>
          </table >
            </td>
            </tr>
             <tr>
            <td style=" padding-top:20px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;font-weight:bold;
                  padding-left:200px; ">
          The Stores & Purchase Officer
            </td>
            </tr>
             <tr>
            <td style=" padding-top:20px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:200px; ">
          The Stores & Purchase The following article(s) are required for use in Division/Project/Construction work/Maintenance work/ Office
            </td>
            </tr>
             <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
          
          <div style=" float:left; border-bottom:1px solid gray; Width:600px; padding-bottom:1px;">
          <asp:Label ID="lblProject" runat="server" Text="fgdgdgfdgfd ghfg fdf"></asp:Label>
          </div>
            </td>
            </tr>
              <tr>
            <td style=" padding-left:100px; padding-top:5px; width:100%; text-align:left; font-size:12px; font-family:Times New Roman; font-style:normal;font-weight:bold; text-decoration:underline;">
          (If payment is to be made from project, kindly indicate the name of the Project).
            </td>
            </tr>
             <tr>
            <td style=" padding-left:100px; padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;">
           <table cellpadding="0" cellspacing="0" width="100%" style=" text-align:left;">
        
           
           <tr>
           <td colspan="4" align="left" style=" border:1px solid #000; width:100%;height:250px;">
            <div style="overflow:auto; height:100%;">
                <asp:Literal ID="Literal1" runat="server"></asp:Literal>
     </div>
           </td>
           </tr>
           </table>
            </td>
            </tr>
             <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
          Please furnish names of manufacturers/firms from whom the quotations are to be invited.
            </td>
            </tr>
             <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
                  <div style=" float:left;"> 1.&nbsp;&nbsp;</div>
        
          <div style=" float:left; border-bottom:1px solid gray; Width:80%;">
         <asp:Label ID="txtfrm1" runat="server"  Text="&nbsp;&nbsp;&nbsp;&nbsp;"></asp:Label>
         </div>
            </td>
            </tr>
            <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
         <div style=" float:left;"> 2.&nbsp;&nbsp;</div>
         <div style=" float:left; border-bottom:1px solid gray; Width:80%;">
         <asp:Label ID="txtfrm2" runat="server" Text="&nbsp;&nbsp;&nbsp;&nbsp;"></asp:Label>
         </div>
            </td>
            </tr>
            <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
         <div style=" float:left;"> 3.&nbsp;&nbsp;</div>
         <div style=" float:left; border-bottom:1px solid gray; Width:80%;">
         <asp:Label ID="txtfrm3" runat="server" Text="&nbsp;&nbsp;&nbsp;&nbsp;"></asp:Label>
         </div>
            </td>
            </tr>
            <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
         <div style=" float:left;"> 4.&nbsp;&nbsp;</div>
         <div style=" float:left; border-bottom:1px solid gray; Width:80%;">
         <asp:Label ID="txtfrm4" runat="server" Text="&nbsp;&nbsp;&nbsp;&nbsp;"></asp:Label>
         </div>
            </td>
            </tr>
            <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
         <div style=" float:left;"> 5.&nbsp;&nbsp;</div>
         <div style=" float:left; border-bottom:1px solid gray; Width:80%;">
         <asp:Label ID="txtfrm5" runat="server" Text="&nbsp;&nbsp;&nbsp;&nbsp;"></asp:Label>
         </div>
            </td>
            </tr>
            <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
          <div style=" float:left;"> 6.&nbsp;&nbsp;</div>
          <div style=" float:left; border-bottom:1px solid gray; Width:80%;">
         <asp:Label ID="txtfrm6" runat="server" Text="&nbsp;&nbsp;&nbsp;&nbsp;"></asp:Label>
         </div>
            </td>
            </tr>
            <tr>
            <td style=" padding-top:5px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
          <div style=" float:left;"> 7.&nbsp;&nbsp;</div>
          <div style=" float:left; border-bottom:1px solid gray; Width:80%;">
         <asp:Label ID="txtfrm7" runat="server" Text="&nbsp;&nbsp;&nbsp;&nbsp;"></asp:Label>
         </div>
            </td>
            </tr>
            <tr>
            <td style=" padding-top:40px; width:100%; text-align:right;
                 font-size:16px; font-family:Times New Roman; font-style:normal; font-weight:bold;
                  padding-right:50px; ">
      Signature of Indenting Officer
            </td>
            </tr>
            <tr>
            <td style=" padding-top:10px; width:100%; text-align:right;
                 font-size:16px; font-family:Times New Roman; font-style:normal; font-weight:bold;
                  padding-right:50px; ">
                   <asp:Label ID="txtindenter" runat="server" Width="150px"></asp:Label><br />
      Name in Block letters
            </td>
            </tr>
            <tr>
            <td style=" padding-left:100px; padding-top:15px; width:100%; text-align:left; font-size:12px; font-family:Times New Roman; font-style:normal;font-weight:bold; text-decoration:underline;">
         If the indent is for proprietary articles, please certify to this effect below:
            </td>
            </tr>
             <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
         The above Equipment/Chemicals, Reagents, Store materials are manufactured by M/s.
            </td>
            </tr>
             <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
                  <div style=" float:left; width:500px;border-bottom:1px solid gray;">
                <asp:Label ID="txtsuplr1" runat="server" Width="600px" Text="&nbsp;&nbsp;&nbsp;&nbsp;"></asp:Label>
                </div>
                 <div style=" float:left;">&nbsp;&nbsp; and marketed by</div>
            </td>
            </tr>
              <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
             <div style=" float:left;"> M/s.&nbsp;</div> 
             <div style=" float:left; width:500px;border-bottom:1px solid gray;">
             <asp:Label ID="txtsuplr2" runat="server" Text="&nbsp;&nbsp;&nbsp;&nbsp;"></asp:Label></div>
              <div style=" float:left;">&nbsp;&nbsp; only serves our</div>
            </td>
            </tr>
            <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
       purpose. It is hereby certified that there are no other manufacturers producing items as described above /
            </td>
            </tr>
            <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
       No other make is acceptable for the following reasons. (Score off the one that is not applicable):
            </td>
            </tr>
              <tr>
            <td style=" padding-top:60px; width:100%; text-align:right;
                 font-size:16px; font-family:Times New Roman; font-style:normal; font-weight:bold;
                  padding-right:50px; ">
      Indenting Officer
            </td>
            </tr>
              <tr>
            <td style=" padding-top:10px; width:100%; text-align:center; font-size:16px; font-family:Times New Roman; font-style:normal;font-weight:bold; text-decoration:underline;">
          STORES SECTION
            </td>
            </tr>
             <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:100px; ">
      Certified that:
            </td>
            </tr>
             <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:200px; ">
     i. The materials as indented are not available in stores
            </td>
            </tr>
             <tr>
            <td style=" padding-top:10px; width:100%; text-align:left;
                 font-size:12px; font-family:Times New Roman; font-style:normal;
                  padding-left:200px; ">
      ii. The following similar items are available which may be seen by the Indenting Officer, if these can serve
their purpose.
            </td>
            </tr>
            <tr>
            <td style=" padding-top:60px; width:100%; text-align:right;
                 font-size:16px; font-family:Times New Roman; font-style:normal; font-weight:bold;
                  padding-right:50px; ">
      Store Keeper
      <br />
                <asp:Label ID="txtStoreKeeper" runat="server" Width="150px"></asp:Label>
            </td>
            </tr>
            </table>
    </div>
    </form>
</body>
</html>
