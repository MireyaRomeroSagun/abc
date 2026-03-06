using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class m : System.Web.UI.Page
{
    string Database_Name = "";
    int Machine_ID = 0;

    int User_ID = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        Persal.System_Functions SF = new Persal.System_Functions(Database_Name, Request);
        

        

       

        Link_Logout.NavigateUrl = "http://localhost/aps_web/wap.aspx?logout=1";

        Link_Time.Text = "Last update: " + DateTime.Now.ToString();

        if (Page.IsPostBack == false)
        {

            User_ID = SF.Return_Int32_Value_from_From_Cookie("apswapuserid");

            if (User_ID > 0)
            {
                if (!(Request["m"] == null))
                {
                    Machine_ID  = Convert.ToInt32(Request["m"].ToString());

                    if (SF.Is_Machine_Active(Machine_ID) == true)
                    {
                        Button_Stop_Machine.Enabled = true;
                        Button_Reactivate_Machine.Enabled = false;
                        Button_Stop_Machine_other_reasons.Enabled = true;
                    }
                    else
                    {
                       
                        Button_Reactivate_Machine.Enabled = true;
                        Button_Stop_Machine.Enabled = false;
                        Button_Stop_Machine_other_reasons.Enabled = false;
                    }


                    Read_Machine_Information(Machine_ID);
                }
                else
                { Label_Machine_Name.Text = "INVALID"; }
            }
            else
            {
                //==========================================
                //= No está autentificado, vamos a         =
                //= autentificarlo y volvermos a la pagina =
                //==========================================
                Response.Redirect("wap.aspx?returnurl=m.aspx&z" + DateTime.Now.ToString("yyyymmddhhmmss") + "&" + Request.QueryString);
            }
        }


    }

    //==========================================================

    private void Read_Machine_Information(int Machine_ID)
    {
        Persal.System_Functions SF = new Persal.System_Functions("PERSAL", Request);
        Label_Machine_Name.Text = SF.Return_Machine_Name_From_Machine_ID(Machine_ID);
        Label_User_Name.Text = "Login as " + SF.Return_Full_User_Name_From_User_ID(User_ID);
      
    }

    //==========================================================

    protected void Button_Stop_Machine_Click(object sender, EventArgs e)
    {
        Persal.System_Functions SF = new Persal.System_Functions("PERSAL", Request);
        string L = "";
        L = "¿Estás seguro de que quiere detener la máquina " + SF.Return_Machine_Name_From_Machine_ID(Convert.ToInt32(Request.QueryString["m"].ToString())) + "?";
        Response.Redirect("./pac/asking_are_you_sure.aspx?returnurl=detener_maquina.aspx&reason=13&rnd=" + DateTime.Now.ToString("ssMMddyyMMsss") + "&m=" + Request.QueryString["m"].ToString() + "&l=" + L);
    }


    //==========================================================
    protected void Button_Change_of_Process_Click(object sender, EventArgs e)
    {
        Persal.System_Functions SF = new Persal.System_Functions("PERSAL", Request);
        string L = "";
        L = "¿Estás seguro de que quiere reactivar la máquina " + SF.Return_Machine_Name_From_Machine_ID(Convert.ToInt32(Request.QueryString["m"].ToString())) + "?";
        Response.Redirect("./pac/asking_are_you_sure.aspx?returnurl=reactivar_maquina.aspx&rnd=" + DateTime.Now.ToString("ssMMddyyMMsss") + "&m=" + Request.QueryString["m"].ToString() + "&l=" + L);
  
    }

    //==========================================================
}
