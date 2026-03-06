<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="login" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">
    <title>LOGIN</title>
     <link href="./css/bootstrap.min.css" rel="stylesheet" />
      <meta http-equiv="Content-Security-Policy" content="frame-ancestors 'none'">
</head>
<body style="font-family:Arial;font-size:10;">
    <form id="form1" runat="server">
    <div>
        <table style="width: 322px; border: 1 solid #000000; background-color: #eeeeee;">
            <tr>
                <td>
                </td>
                <td style="width: 111px">
                </td>
            </tr>
            <tr>
                <td>
                    <asp:Label ID="Label1" runat="server" Text="Username"></asp:Label></td>
                <td style="width: 111px">
                    <asp:TextBox ID="Text_Username" runat="server" AutoCompleteType="Disabled"   autocomplete="off"></asp:TextBox></td>
            </tr>
            <tr>
                <td>
                    <asp:Label ID="Label2" runat="server" Text="Password"></asp:Label></td>
                <td style="width: 111px">
                    <asp:TextBox ID="Text_Password" runat="server" TextMode="Password"  
                        autocomplete="off"></asp:TextBox></td>
            </tr>
            <tr>
                <td>
                </td>
                <td style="width: 111px">
                    <asp:Button ID="Button_Login" runat="server" OnClick="Button_Login_Click" Text="Login" /></td>
            </tr>
        </table>
    
    </div>
        <br />
        <asp:Label ID="Label3" runat="server" Font-Italic="True" Text="Other sites:"></asp:Label><br />
        •
        <asp:HyperLink ID="Link_Camaras_Persal" runat="server" NavigateUrl="http://201.140.170.124"
            Target="_blank">Cámaras Persal</asp:HyperLink>
        <br />
        •
        <asp:HyperLink ID="Link_Camaras_FMM" runat="server" NavigateUrl="http://201.140.170.124:8004"
            Target="_blank">Cámaras FMM</asp:HyperLink>
        <br />
        •
        <asp:HyperLink ID="Link_Frazier" runat="server" NavigateUrl="http://201.143.79.180"
            Target="_blank">Cámaras Frazier</asp:HyperLink>
    </form>
</body>
</html>
