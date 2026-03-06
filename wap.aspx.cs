using System;
using System.Collections.Generic;
 
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class wap : System.Web.UI.Page
{

    string Database_Name = "Persal";
  
    string Return_Url = "";
    int User_ID = 0;

    //==========================================================

    protected void Page_Load(object sender, EventArgs e)
    {
        Persal.System_Functions SF = new Persal.System_Functions(Database_Name, Request);
        Label_Error.Text = "";

        Label_IP_Address.Text = "Your Internet Address is: " + HttpContext.Current.Request.UserHostAddress.ToString();
        Label_Time.Text = "Local time: " + DateTime.Now.ToString() ;
        Label_On_Redirect.Text = "";
        string Nivel = "";
        if (!(Request["returnurl"] == null))
        { Return_Url = Request["returnurl"].ToString();  }
        Text_Password.Attributes.Add("autocomplete", "off");
        try
        {
            Nivel = "INICIO";



            if (Page.IsPostBack == false)
            {

                //==========================================
                //= SI EXISTE LA COOKIE VAMOS A DESTRUIRLA =
                //==========================================
                if (Request.Cookies["apswapuserid"] != null)
                {
                    
                    Nivel = "ASIGNANDO VALOR CERO";
                    Request.Cookies["apswapuserid"].Value = "0";
                    Response.Cookies.Add(new HttpCookie("apswapuserid", ""));
                }


                Nivel = "VALIDANDO LA URL RECIBIDA";

                //==============================================
                //= Aqui entra cuando proviene de otra pagina. =
                //==============================================
                if (Return_Url.Length > 0)
                {
                    Nivel = "PROVIENE DE OTRA PAGINA";
                    Return_Url = Request["returnurl"].ToString();
                    Label_On_Redirect.Text = "On login redirect to " + Return_Url+ "?" + Request.QueryString ;
                }

            }
        }
        catch (Exception ex)
        {
            Response.Write("<br>ERROR: " + Nivel + "<br>"  + ex.Message );
        }
     

  
    }

    //==========================================================

    protected void Button_Login_Click(object sender, EventArgs e)
    {
        Persal.System_Functions SF = new Persal.System_Functions(Database_Name, Request);

        //================================================================
        //= Aqui vamos a obtener el USER ID si con correcto los valores. =
        //================================================================
        User_ID = SF.Return_User_ID_From_Username_and_Password(Text_Username.Text, Text_Password.Text);

        if (User_ID > 0)
        {

            SF.Destroy_Cookie("apswapuserid");


            HttpCookie Cookie_User_ID = new HttpCookie("apswapuserid");
            Cookie_User_ID.Value  = User_ID.ToString();
            Cookie_User_ID.Expires = DateTime.Now.AddDays(1);
            Response.Cookies.Add(Cookie_User_ID);


            if (Return_Url.Length > 0)
            {
                //===================================================
                // Si venia de una pagina que pedia autentificacion =
                //===================================================
                string Z = "";
                Z = Return_Url;
                Return_Url = "";
                Response.Redirect(Z + "?" + Request.QueryString.ToString());
            }
            else
            {
                //=====================================
                //= Nos vamos a la pagina de opciones =
                //=====================================
                Response.Redirect("wap\\options.aspx");
            }
        }
        else
        {
            Label_Error.Text = "* Verify your user and password";
        }

     

    }


    //==========================================================

}
