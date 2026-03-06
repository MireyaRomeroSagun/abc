using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;

 

    public partial class login : System.Web.UI.Page   
    {
        //===========================================================

        string Database_Name = "Persal";
        protected void Page_Load(object sender, EventArgs e)
        {
            Persal.System_Functions SF = new Persal.System_Functions(Database_Name, Request);
            Link_Camaras_Persal.NavigateUrl = "http://201.140.170.124";
            Link_Camaras_FMM.NavigateUrl = "http://201.140.170.124:8004";
            Link_Frazier.NavigateUrl = "http://201.143.79.180";
            Text_Username.Focus();
            Text_Password.Attributes.Add("autocomplete", "off");
        }

        //===========================================================

        protected void Button_Login_Click(object sender, EventArgs e)
        {
            Persal.System_Functions SF = new Persal.System_Functions(Database_Name, Request);
         
            int User_ID = 0;
            User_ID = SF.Return_User_ID_From_Username_and_Password(Text_Username.Text, Text_Password.Text);

            if (User_ID > 0)
            {
                Session["user_id"] = User_ID;
                Response.Redirect("Reports_menu.htm?user_id=" + User_ID);
            }
            else
            { 
                Response.Write("Verify your user and password");
            }
        }
        //===========================================================
}
 