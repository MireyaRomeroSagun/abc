using System;
using System.Web;

public partial class Reports : System.Web.UI.Page
{

    int User_id = 0;
    string Database_Name = "Persal";

    protected void Page_Load(object sender, EventArgs e)
    {

        if (Session["user_id"] == null)
        {
            Response.RedirectLocation = "index.htm";
            Response.End();
        }
        else
        {

            User_id = Convert.ToInt32(Session["user_id"].ToString());
        }

        string D = "";

        Persal.System_Functions SF = new Persal.System_Functions(Database_Name, Request);
        SF.Destroy_Cookie("apswapuserid");
        HttpCookie Cookie_User_ID = new HttpCookie("apswapuserid");
        Cookie_User_ID.Value = User_id.ToString();
        Cookie_User_ID.Expires = DateTime.Now.AddDays(1);
        Response.Cookies.Add(Cookie_User_ID); 



        D = D + "<table  style ='font-size:8;font-family: verdana;' cellspacing=1 cellpadding=1  width='100%'>";

        D = D + Menu_Category("WELCOME", "#3969AD");

        D += Cell_Format("My HR", "./hhrr/mi_rrhh.aspx?user_id=" + User_id.ToString(), "fraContents");

        D += Cell_Format("Customers", "./customers/portal.aspx?user_id=" + User_id.ToString(), "fraContents");
        D += Cell_Format("Vendors", "./vendors/portal.aspx?user_id=" + User_id.ToString(), "fraContents");
        D += Cell_Format("HHRR", "http://192.168.21.148/", "fraContents");
        D += Cell_Format("Recluting", "../rh", "_blank");

        D += Cell_Format("Training Room", "https://www.google.com/calendar/embed?src=persalcapacitacion@gmail.com&ctz=America/Tijuana&gsessionid=OK", "fraContents");

        D = D + Menu_Category("APS", "#3969AD");
        D += Cell_Format("Modules", "administrator/aps_modules.aspx?user_id=" + User_id.ToString(), "fraContents");
        D += Cell_Format("SFC", "/SFC/sfc_options.aspx?user_id=" + User_id.ToString(), "fraContents");
        D += Cell_Format("Inventory Cockpit", "./cockpits/inventory_control.aspx?user_id=" + User_id.ToString(), "fraContents");
        D += Cell_Format("Inventory Receiving", "./Purchasing/WH.aspx?a=1&user_id=" + User_id.ToString(), "_blank");
        D += Cell_Format("Trasfers", "./Transfers/Transfers.aspx?user_id=" + User_id.ToString(), "_blank");
        D += Cell_Format("Prerecibo", "./PreRecibo/Prerecibo.aspx?user_id=" + User_id.ToString(), "_blank");

        // D += Cell_Format("Materials", "listar_alumnos.aspx?user_id=" + UserName, "fraContents");
        // D += Cell_Format("Purchasing", "listar_alumnos.aspx?user_id=" + UserName, "fraContents");
        // D += Cell_Format("Engineering", "listar_programas.aspx?user_id=" + UserName, "fraContents");
        // D += Cell_Format("Accounting", "listar_asignaturas.aspx?user_id=" + UserName, "fraContents");
        // D += Cell_Format("Quality", "listar_grupos.aspx?user_id=" + UserName, "fraContents");
        // D += Cell_Format("Sales", "listar_grupos.aspx?user_id=" + UserName, "fraContents");

        D += Cell_Format("e-training", "../aps_etraining/default.aspx" + User_id.ToString(), "fraContents");
        D += Cell_Format("APS manual", "manual/aps_manual.aspx?user_id=" + User_id.ToString(), "fraContents");
        D += Cell_Format("Accesories", "part_master/accesories_creation.aspx?user_id=" + User_id.ToString(), "fraContents");

        D += Cell_Format("Portal empleado", "./hhrr/mi_rrhh.aspx?user_id=" + User_id.ToString(), "fraContents");


        D = D + Menu_Category("SYSTEMS", "#3969AD");
        D += Cell_Format("INNOVA", "innova/innova_reports.aspx?user_id=" + User_id.ToString(), "fraContents");
        D += Cell_Format("Avante", "avante/avante_reports.aspx?user_id=" + User_id.ToString(), "fraContents");
        D += Cell_Format("TRESS", "tress/tress_reports.aspx?user_id=" + User_id.ToString(), "fraContents");
        D += Cell_Format("Recommended Pages", "general/recommended_pages.aspx?user_id=" + User_id.ToString(), "fraContents");





        D = D + Menu_Category("ADMINISTRATION", "#3969AD");
        D += Cell_Format("Administrator Page", "administrator/administrator_page.aspx?database=" + Database_Name + "&user_id=" + User_id.ToString(), "fraContents");


        D += Cell_Format("Logout", "index.htm", "_top");

        D = D + "</table>";
        Label_Report.Text = D;
    }

    //=====================================================================

    private string Cell_Format(string sCaption, string sLink, string sTarget)
    {
        string D = "";
        string Color_BG_Color = "#eeeeff";//COLOR NORMAL
        string Color_BG_Color2 = "#21456B";//COLOR ILUMINADO
        string Color_BG_Color3 = "#8c828c"; //BORDO
        string Color_FG_Color = "#84A6C6"; //LETRA ILUMINADA

        D = D + "<tr height=25 background='./images/bg2.jpg'>";
        D = D + "<td align=LEFT bgcolor='" + Color_BG_Color + "' ";
        if (sLink.Length > 0)
        {
            D = D + " onclick=\"mClk(this);\" ";
            D = D + " onmouseout=\"mOut(this,'" + Color_BG_Color + "');\" ";
            D = D + " onmouseover=\"mOvr(this,'" + Color_BG_Color2 + "');\" ";

        }
        D = D + "vAlign='center'   style='font-family:arial;font-size:10;border-left: 1 solid " + Color_BG_Color3 + ";border-right: 1 solid " + Color_BG_Color3 + ";border-bottom: 1 solid " + Color_BG_Color3 + ";  padding-left: 6; padding-top: 1; padding-bottom: 1'  bgcolor='" + Color_FG_Color + "' height='12' background='images/bg2.jpg'>";

        D = D + "<b>";
        D = D + "<img src='./images/blue_point.jpg'> ";
        if (sLink.Length > 0)
        { D = D + "<a href='" + sLink + "' target=" + sTarget + " onmouseover=\"javascript:window.status='" + sCaption + "';\">"; }

        D = D + sCaption + "</a>";
        // D = D + "<div style='font-size:4;'>&nbsp;</div></td>";
        D = D + "</tr>";
        return D;
    }

    //========================================

    private string Menu_Category(string sCaption, string sbackgroundcolor)
    {
        string D = "";
        D = D + "<tr height=25>";
        D = D + "<td bgcolor='" + sbackgroundcolor + "' style='border-right: 1 solid #8C828C;border-bottom: 1 solid #8C828C;border-top: 1 solid #888888;color: #ffffff;' align=center background='images/bg1.jpg'>";
        D = D + "<b>" + sCaption + "</b>";
        // D = D + "<div style='font-size:3;'>&nbsp;</div>";
        D = D + "</td>";
        D = D + "</tr>";
        return D;
    }
    //===========================================



    //===========================================

}
