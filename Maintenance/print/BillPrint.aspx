<%@ page language="C#" autoeventwireup="true" inherits="Maintenance_print_BillPrint, App_Web_5syc5bg5" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <table width='90%' align='center' cellpadding='0' cellspacing='0'>
    <tr>
    <td valign='top'  align='center' style='padding-top:100px;font-size: 15px;' colSpan='2'><b>Bill </b></td>
    </tr>
    <tr>
    <td valign='top'  align='center' style='padding-top:5px;font-size: 12px;' colSpan='2'> Institute of Life Sciences, Bhubaneswar.</td>
    </tr>
    <tr>
    <td valign='top'  align='center' style='padding-top:20px;font-size: 14px;' colSpan='2'></br></td>
    </tr>
    <tr>
    <td align='Left' valign='top' style='font-size: 10px;' >
    <table style='font-size: 12px;' width=' 100%' align='right' cellpadding='0' cellspacing='0'>
    <tr>
    <td align='Left' valign='top' width='80px'><b>Supplier Name </b> </td>
    <td align='Left' valign='top'width='10px'><b>:</b> </td>
    <td align='Left' valign='top'><b>
        <asp:Label ID="lblSuplr" runat="server" Text="-"></asp:Label></b> </td>
    </tr>
   
    <tr>
    <td align='Left' valign='top' width='80px'><b>Date </b> </td>
    <td align='Left' valign='top'width='10px'><b>:</b> </td>
    <td align='Left' valign='top'><b> <asp:Label ID="lblDate" runat="server" Text="-"></asp:Label></b> </td>
    </tr>
    </table>
    </td>
    <td align='right' style='padding-top:10px;font-size: 10px;'>&nbsp;</td> 
    </tr>
     <tr>
     <td valign='top'  align='center' style='font-size: 12px;' colSpan='2'>&nbsp;</td>
     </tr>
     <tr>
     <td style='padding-top:5px;padding-bottom:15px' colSpan='2'>
     <table width='100%' align='Right' cellpadding='0' cellspacing='0' style='border: 1px solid  #333333;'>

     <tr>
     <td style='border-bottom: 1px solid  #333333;border-right: 1px solid  #333333; padding:5px;' align='left'>
     <b>Description </b>
     </td>
     <td style='border-right: 1px solid  #333333;border-bottom: 1px solid  #333333; padding:5px;' align='right'><b>Order Receive No</b></td>
     <td style='border-bottom: 1px solid  #333333; padding:5px;' align='right'><b>Amount in Rs</b></td>
     </tr>
     <tr>
     <td style='border-right: 1px solid  #333333; padding-left:10px;' align='left'>
     </br></br>
     </td>
     <td style='border-right: 1px solid  #333333; padding-left:10px;' align='left'>&nbsp;</td>
     <td style=' padding-left:10px;' align='left'>&nbsp;</td>
     </tr>
     <tr>
     <td colspan="3">
      <asp:Literal ID="Literal1" runat="server"></asp:Literal>
     </td>
     </tr>
        <tr>
        <td style='border-right: 1px solid  #333333; padding-left:10px;' align='left'>
        </br></br>
        </td>
        <td style='border-right: 1px solid  #333333; padding-left:10px;' align='left'>&nbsp;</td>
        <td style=' padding-left:10px;' align='left'>&nbsp;</td>
       </tr>

       <tr>
       <td style='border-top: 1px solid  #333333; border-right: 1px solid  #333333; padding:5px;' align='left'>
       <b>Total Amount (Rs .)</b>
       </td>
       <td style='border-top: 1px solid  #333333; border-right: 1px solid  #333333; padding:5px;' align='left'>&nbsp;</td>
       <td style='border-top: 1px solid  #333333; padding:5px;' align='right'><b>
           <asp:Label ID="lbltotAmount" runat="server" Text="0.00"></asp:Label></b></td>
        </tr>
       <tr>
       <td style='border-top: 1px solid  #333333; padding:5px;' align='left'>
       <asp:Literal ID="Literal2" runat="server"></asp:Literal>
       </td>
       <td style='border-top: 1px solid  #333333; padding:5px;' align='left'>&nbsp;</td>
       <td style='border-top: 1px solid  #333333; padding:5px;' align='right'>&nbsp;</td>
       </tr>
       </table>
       </td>
       </tr>
       <tr>
       <td valign='top'  align='right' style='font-size: 13px;' colSpan='2'></br></br>E.&O.E.</br><b>Authorized Signeture</b></td>
       </tr>
       <tr>
       <td valign='top'  align='left' style='font-size: 12px;' colSpan='2'>
       This is a computer generated printout and no signature is required.
       </td>
       </tr>
    </table>
    </div>
    </form>
</body>
</html>
