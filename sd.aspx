<%@ Page Language="C#" AutoEventWireup="true" CodeFile="sd.aspx.cs" Inherits="sd" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
 <meta http-equiv="Content-Security-Policy" content="frame-ancestors 'none'">
    <title>Persal Manufacturing Solutions</title>
    <style type="text/css">
        .style1
        {
            width: 105px;
        }
        .style2
        {
            width: 323px;
        }
        .style3_Datos
        {
            width: 102px;
        }
        .style_Concepto
        {
            width: 102px;
            font-weight: 700;
        }
    </style>
</head>
<body style='font-family:Arial'>
    <form id="form1" runat="server">
    <div>
    
    </div>
    <table >
        <tr>
            <td class="style1">
                <img alt="Persal Manufacturing Solutions" src="images/persal_logo.jpg" 
                    style="width: 124px; height: 99px" /></td>
            <td class="style2">
                <b>PERSAL MANUFACTURING SOLUTIONS</b><br />
                <br />
                PRODUCT IDENTIFICATION
            </td>
        </tr>
    </table>
     
       
        <img alt="" src="images/bg1.jpg" style="width: 454px; height: 3px" />
    <table style="width:100%;">
        <tr>
            <td class="style_Concepto">
                Customer:</td>
        </tr>
        <tr>
            <td class="style3_Datos">
                <asp:Label ID="Label_Customer" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style_Concepto">
                PO Number:</td>
        </tr>
        <tr>
            <td class="style3_Datos">
                <asp:Label ID="Label_PO_Number" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style_Concepto">
                Contact:</td>
        </tr>
        <tr>
            <td class="style3_Datos">
                <asp:Label ID="Label_Contact" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style_Concepto">
                Part Number:</td>
        </tr>
        <tr>
            <td class="style3">
                <asp:Label ID="Label_Part_Number" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style_Concepto">
                Revision:</td>
        </tr>
        <tr>
            <td class="style3">
                <asp:Label ID="Label_Revision" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style_Concepto">
                Description:</td>
        </tr>
        <tr>
            <td class="style3">
                <asp:Label ID="Label_Description" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style_Concepto">
                Job Number:</td>
        </tr>
        <tr>
            <td class="style3_Datos">
                <asp:Label ID="Label_Job_Number" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style3">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style3">
     
       
        <img alt="" src="images/bg1.jpg" style="width: 454px; height: 3px" /></td>
        </tr>
        <tr>
            <td class="style3">
                &nbsp;</td>
        </tr>
    </table>
    </form>
    </body>
</html>
