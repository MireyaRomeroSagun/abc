<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Reports.aspx.cs" Inherits="Reports" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">
    <title>.::: APS WEB Reports :::.</title>
 <meta http-equiv="Content-Security-Policy" content="frame-ancestors 'none'">
<script language='javascript'  type='text/javascript'>
function mOvr(src,clrOver) {
if (!src.contains(event.fromElement)) {
src.style.cursor = 'hand';
src.bgColor = clrOver;
}
window.status='';
}

function mOut(src,clrIn) {
if (!src.contains(event.toElement)) {
src.style.cursor = 'default';
src.bgColor = clrIn;
}
window.status='';
}
function mClk(src) {

if(event.srcElement.tagName=='TD')
{
//src.children.tags('A')[0].click();
}
window.status='';

}
</script>
  <link href="./css/bootstrap.min.css" rel="stylesheet" />

</head>
<body link="#000055" alink="blue" vlink='#000055' style="margin:0;margin-top:0;margin-left:0; background-color:Silver; font-family:verdana;font-size:10" >
    <form id="form1" runat="server">
    <div>
        <asp:Label ID="Label_Report" runat="server" Text="Label_Report"></asp:Label></div>
    </form>
</body>
</html>
