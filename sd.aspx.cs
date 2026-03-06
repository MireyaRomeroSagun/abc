using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class sd : System.Web.UI.Page
{
    string Database_Name = "PERSAL";
    int Shipper_Detail_ID = 0;
    int Job_Number = 0;
    Persal.System_Functions SF;

    protected void Page_Load(object sender, EventArgs e)
    {
        SF = new Persal.System_Functions(Database_Name, Request);
        if (!(Request["sd"] == null))
        {
            if (SF.G.IsNumeric(Request["sd"].ToString()) == true)
            {
                Shipper_Detail_ID = Convert.ToInt32(Request["sd"].ToString());
            }
        }

        if (Shipper_Detail_ID > 0)
        {
            Read_Information();
        }
    }

    private void Read_Information()
    {
        Job_Number = SF.Return_Job_Number_From_Shipper_Detail_ID(Shipper_Detail_ID);
        Label_Customer.Text = SF.Return_Customer_From_Job_Number(Job_Number);
        Label_PO_Number.Text = SF.Return_PO_Number_From_Job_Number(Job_Number);
        Label_Contact.Text = SF.Return_Contact_From_Job_Number(Job_Number);
        Label_Part_Number.Text = SF.Return_Part_Number_From_Job_Number(Job_Number);
        Label_Revision.Text = SF.Return_Revision_From_Job_Number(Job_Number);
        Label_Description.Text = SF.Return_Description_From_Job_Number(Job_Number);  
        Label_Job_Number.Text = Job_Number.ToString();
    }

}
