<%@ Page Language="C#" AutoEventWireup="true" CodeFile="m.aspx.cs" Inherits="m" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <meta http-equiv="Content-Security-Policy" content="frame-ancestors 'none'">
<meta name="expires" content="0"/>
<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximun-scale:1.0, minimun-scale=1.0" />

    <title>Options by machine</title>
    
    <meta http-equiv="Content-Type" content="application/xhtml+xml;charset=utf-8" />
    <meta http-equiv="Cache-Control" content="max-age=86400"/>
    
 
       <style type="text/css">
        .contenedor
        {
        	width:100%
        	
        }
        </style>
        
        
        
   
</head>
<body bgcolor="#003366" style='font-family:arial;font-size:12pt;'>
     <div class="contenedor">
    <form id="form1" runat="server">
   
    <table>
    <tr>
    <td style='background-color: Blue'>
        <asp:Label ID="Label4" runat="server" 
            Text="&amp;nbsp;Information of Machine:" Font-Bold="True" 
            ForeColor="White"></asp:Label>
    </td></tr>
    </table>
   
    <table style="width:100%;">
        <tr>
            <td>
                <asp:Label ID="Label_Machine_Name" runat="server" Text="xxxxxxxxxxxxx" 
                    ForeColor="White" Font-Size="16pt"></asp:Label>
            </td>
        </tr>
               
        </table>
    <p>
    
                  
        <asp:Button ID="Button_Stop_Machine" runat="server" Text="Detener Falla / Mantenimiento" 
                    Width="360px" Font-Size="X-Large" 
            onclick="Button_Stop_Machine_Click" CausesValidation="False" 
              /><br />
            <asp:Button ID="Button_Stop_Machine_other_reasons" runat="server" Font-Size="12pt" 
            Text="Detener Máquina Otros Motivos" Width="360px" Height="43px" />
            <br />
                <asp:Button ID="Button_Reactivate_Machine" runat="server" Text="Reactivar máquina" 
                    Width="360px" Font-Size="X-Large" 
            onclick="Button_Change_of_Process_Click" />
            <br />
                <asp:Button ID="Button_Technical_Sheet" runat="server" 
            Text="Technical Sheet" Width="360px" Font-Size="X-Large" />
            <br />
                <asp:Button ID="Button_WPS_Required" runat="server" Text="Tareas programadas" 
            Width="360px" Font-Size="X-Large" />
            <br />
                <asp:Button ID="Button_View_Drawings" runat="server" Text="Historial de mantenimiento" 
            Width="360px" Font-Size="X-Large"   />
            
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            
</p>
            
    <asp:HyperLink ID="Link_Logout" runat="server" 
        NavigateUrl="\aps_web\wap.aspx?logout=1" EnableViewState="False">Logout</asp:HyperLink>
            
    <br />
    <asp:Label ID="Link_Time" runat="server" Text="Label" ForeColor="White"></asp:Label>
            
    </form>
     </div>
     <p>
        <asp:Label ID="Label_User_Name" runat="server" Font-Bold="True" 
            ForeColor="Yellow" Text="Username:"></asp:Label>
     </p>
</body>
 
</html>
