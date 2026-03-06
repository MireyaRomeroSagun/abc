using System;
using System.Collections.Generic;
 
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class j : System.Web.UI.Page
{
    string Database_Name = "";
    int Job_Number = 0;

    int User_ID = 0;
    //====================================================

    protected void Page_Load(object sender, EventArgs e)
    {
        Persal.System_Functions SF = new Persal.System_Functions(Database_Name, Request);
        Button_Require_inspection.Enabled = false;
        Button_Change_of_Process.Enabled = false;
       // Button3.Enabled = false;
        Button_WPS_Required.Enabled = false;
        Button_View_Drawings.Enabled = false;

        Link_Logout.NavigateUrl = "http://localhost/aps_web/wap.aspx?logout=1";

        Link_Time.Text = "Last update: " + DateTime.Now.ToString();

        if (Page.IsPostBack == false)
        {

            User_ID = SF.Return_Int32_Value_from_From_Cookie("apswapuserid");

            if (User_ID > 0)
            {
                if (!(Request["j"] == null))
                {
                    Job_Number = Convert.ToInt32(Request["j"].ToString());
                    Read_Job_Information(Job_Number);
                }
                else
                { Label_Job_Number.Text = "INVALID"; }
            }
            else
            {
                //==========================================
                //= No está autentificado, vamos a         =
                //= autentificarlo y volvermos a la pagina =
                //==========================================
                Response.Redirect("wap.aspx?returnurl=j.aspx&z" + DateTime.Now.ToString("yyyymmddhhmmss") + "&" + Request.QueryString);
            }
        }
    }

    //====================================================

    private void Read_Job_Information(int Job_Number)
    {
        Persal.System_Functions SF = new Persal.System_Functions("PERSAL", Request);
        Label_Job_Number.Text = Job_Number.ToString();
        Label_User_Name.Text = "Login as " + SF.Return_Full_User_Name_From_User_ID(User_ID);
        Label_Part_Number.Text = SF.Return_Part_Number_From_Job_Number(Job_Number);
        Label_Description.Text = SF.Return_Part_Number_From_Job_Number(Job_Number);
        Label_Current_Process.Text = SF.Return_Current_Process_From_Job_Number(Job_Number);
    }

    //====================================================
    protected void Button_Require_inspection_Click(object sender, EventArgs e)
    {

    }
    protected void Button_WPS_Required_Click(object sender, EventArgs e)
    {

    }
    protected void Button_Technical_Sheet_Click(object sender, EventArgs e)
    {

    }
    protected void Button_Change_of_Process_Click(object sender, EventArgs e)
    {

    }
    protected void Button_View_Drawings_Click(object sender, EventArgs e)
    {

    }
}
