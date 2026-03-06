<%@ Page Language="C#" AutoEventWireup="true" CodeFile="wap.aspx.cs" Inherits="wap" %>

<?xml version="1.0" encoding="UTF-8" ?>
<!DOCTYPE html PUBLIC "-//WAPFORUM//DTD XHTML Mobile 1.0//EN" "http://www.wapforum.org/DTD/xhtml-mobile10.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta name="expires" content="0"/>
 <meta http-equiv="Content-Security-Policy" content="frame-ancestors 'none'">
<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximun-scale:1.0, minimun-scale=1.0" />
  
    <meta http-equiv="Content-Type" content="application/xhtml+xml;charset=utf-8" />
    <meta http-equiv="Cache-Control" content="max-age=86400"/>
    
    
      <title>.::: PERSAL APS MOBILE :::.</title>
  
   
  
    
    <style type="text/css">
    
    
     .thelogin {
	background-image:url('./images/icons/folder-contacts.png');
	background-repeat:no-repeat;
	padding-left:20px;
                }
    
    .searchBox {
	background-image:url('./images/icons/password_icon.png');
	background-repeat:no-repeat;
	padding-left:20px;
                }
    
        .contenedor
        {
        	width:100%
        	
        }
        .style1
        {
            width: 267px;
        }
        .style2
        {
            width: 267px;
            height: 9px;
        }
    </style>
</head>
<body style='font-family:Verdana' bgcolor='navy'   >
    <div class='contenedor'>
    <form id="form1" runat="server">
  <center>
   
    
        <br />
    
    
        <table style="width: 99%; border: 1 solid #000000; background-color: #ccccdd;"   bgcolor="Black">
            <tr>
                <td class="style1" bgcolor="#1A3881" align="center" 
                    style="font-family: Verdana; font-size: large">
    
                                <asp:Image ID="Image1" runat="server" Height="53px" 
                                    
                        ImageUrl="~/images/persal_manufacturing_solutions_fondo_azul_237x53.jpg" 
                        Width="237px" />
    
                </td>
            </tr>
            <tr>
                <td class="style2" style="font-family: Verdana; font-size: large">
    
        <asp:Label ID="Label3" runat="server" Text="APS Mobile" Font-Bold="True" 
            Font-Size="XX-Large" ForeColor="White"></asp:Label>
    
                </td>
            </tr>
            <tr>
                <td class="style2" style="font-family: Verdana; font-size: large">
    
                    <asp:Label ID="Label_Error" runat="server" Font-Bold="True" Font-Size="Medium" 
                        ForeColor="#CC3300" Text="Label_Error"></asp:Label>
    
                </td>
            </tr>
            <tr>
                <td class="style1" align="left" style="font-family: Verdana; font-size: large">
                    <asp:Label ID="Label1" runat="server" Text="Username" Font-Size="X-Large"></asp:Label></td>
            </tr>
            <tr>
                <td class="style1" style="font-family: Verdana; font-size: large">
                    <asp:TextBox ID="Text_Username" runat="server" Width="241px" 
                        Font-Size="XX-Large" AutoCompleteType="Disabled"  autocomplete="off" 
                        CssClass="thelogin"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                        ControlToValidate="Text_Username" ErrorMessage=" *Required"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="style1" align="left" style="font-family: Verdana; font-size: large">
                    <asp:Label ID="Label2" runat="server" Text="Password" Font-Size="X-Large"></asp:Label></td>
            </tr>
            <tr>
                <td class="style1" style="font-family: Verdana; font-size: large">
                    <asp:TextBox ID="Text_Password" runat="server" TextMode="Password" 
                        Width="246px" Font-Size="XX-Large"  autocomplete="off" 
                        CssClass="searchBox"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                        ControlToValidate="Text_Password" ErrorMessage="  *Required"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="style1" align="center" 
                    style="font-family: Verdana; font-size: large">
                    <asp:Button ID="Button_Login" runat="server" OnClick="Button_Login_Click" 
                        Text="Login" Font-Size="X-Large" /></td>
            </tr>
        </table>

      <table style="width:100%;">
          <tr>
              <td>
                  &nbsp;</td>
          </tr>
          <tr>
              <td align="center">

    <asp:Label ID="Label_Time" runat="server" ForeColor="White" Text="Label" 
                      Font-Size="Small"></asp:Label>
              &nbsp;

    <asp:Label ID="Label_IP_Address" runat="server" ForeColor="White" Text="Label" 
                      Font-Size="Small"></asp:Label>
              </td>
          </tr>
          <tr>
              <td align="center">

    <asp:Label ID="Label_On_Redirect0" runat="server" ForeColor="White" Text="Support 24x7  (686)  221-3460" 
                      Font-Size="Small"></asp:Label>
              </td>
          </tr>
          <tr>
              <td align="center">

    <asp:Label ID="Label_On_Redirect" runat="server" ForeColor="White" Text="Label" 
                      Font-Size="Small"></asp:Label>
              </td>
          </tr>
      </table>
        </center>
    </form>
    
    </div>
</body>
</html>
