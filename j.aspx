<%@ Page Language="C#" AutoEventWireup="true" CodeFile="j.aspx.cs" Inherits="j" %>

<!--<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"> 
ESTE CODIGO ES PARA PAGINAS EN PC-->
<?xml version="1.0" encoding="UTF-8" ?>
<!DOCTYPE html PUBLIC "-//WAPFORUM//DTD XHTML Mobile 1.0//EN" "http://www.wapforum.org/DTD/xhtml-mobile10.dtd">
<!--ESTE CODIGO ES PARA ADAPATARSE A DIFERENTES EXPLORADORES EN CELULARES -->

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
 <meta http-equiv="Content-Security-Policy" content="frame-ancestors 'none'">
<meta name="expires" content="0"/>
<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximun-scale:1.0, minimun-scale=1.0" />

    <title>Options by job number</title>
    
    <meta http-equiv="Content-Type" content="application/xhtml+xml;charset=utf-8" />
    <meta http-equiv="Cache-Control" content="max-age=86400"/>
    
    <style type="text/css">
       <style type="text/css">
        .contenedor
        {
        	width:100%
        	
        }
        .style1
        {
            
        }
        .style2
        {
            
        }
    </style>
        
        
        
    </style>
</head>
<body style='font-family:verdana;font-size:medium' bgcolor="#000000">
     <div class="contenedor">
    <form id="form1" runat="server">
   
    <table>
    <tr>
    <td style='background-color: Blue'>
        <asp:Label ID="Label_User_Name" runat="server" Font-Bold="True" 
            ForeColor="Yellow" Text="Username:"></asp:Label>
    </td></tr>
    <tr>
    <td style='background-color: Blue'>
        <asp:Label ID="Label4" runat="server" 
            Text="&amp;nbsp;Information of Job Number&amp;nbsp;" Font-Bold="True" 
            ForeColor="White"></asp:Label>
    </td></tr>
    </table>
   
    <table style="width:100%;">
        <tr>
            <td class="style1" bgcolor="#99CCFF">
                <asp:Label ID="Label1" runat="server" Text="Job Number:"></asp:Label>
            </td>
            <td>
                <asp:Label ID="Label_Job_Number" runat="server" Text="xxxxxxxxxxxxx"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style1" bgcolor="#99CCFF">
                <asp:Label ID="Label2" runat="server" Text="Part Number:"></asp:Label>
            </td>
            <td>
                <asp:Label ID="Label_Part_Number" runat="server" Text="xxxxxxxxxxx"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style1" bgcolor="#99CCFF">
                <asp:Label ID="Label3" runat="server" Text="Description:"></asp:Label>
            </td>
            <td>
                <asp:Label ID="Label_Description" runat="server" Text="xxxxxxxxxxx"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style1" bgcolor="#99CCFF">
                Current Process</td>
            <td>
                <asp:Label ID="Label_Current_Process" runat="server" Text="xxxxxxxxxxx"></asp:Label>
            </td>
        </tr>
       
        </table>
    <p>
    
                  
        <asp:Button ID="Button_Require_inspection" runat="server" Text="Require inspection" 
                    Width="391px" Font-Size="X-Large" 
            onclick="Button_Require_inspection_Click" />
            <br />
                <asp:Button ID="Button_Change_of_Process" runat="server" Text="Change of process" 
                    Width="390px" Font-Size="X-Large" 
            onclick="Button_Change_of_Process_Click" />
            <br />
                <asp:Button ID="Button_Technical_Sheet" runat="server" 
            Text="Technical Sheet" Width="391px" Font-Size="X-Large" 
            onclick="Button_Technical_Sheet_Click" />
            <br />
                <asp:Button ID="Button_WPS_Required" runat="server" Text="WPS required" 
            Width="390px" Font-Size="X-Large" onclick="Button_WPS_Required_Click" />
            <br />
                <asp:Button ID="Button_View_Drawings" runat="server" Text="View Drawings" 
            Width="390px" Font-Size="X-Large" onclick="Button_View_Drawings_Click"   />
            
</p>
            
    <asp:HyperLink ID="Link_Logout" runat="server" 
        NavigateUrl="\aps_web\wap.aspx?logout=1" EnableViewState="False">Logout</asp:HyperLink>
            
    <br />
    <asp:Label ID="Link_Time" runat="server" Text="Label"></asp:Label>
            
    </form>
     </div>
</body>
</html>
