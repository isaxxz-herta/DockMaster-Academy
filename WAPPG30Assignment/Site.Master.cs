using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WAPPG30Assignment
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            liLogin.Visible = true;
            liRegister.Visible = true;

            liDashboard.Visible = false;
            liAdminDashboard.Visible = false;
            liLogout.Visible = false;

            if (Session["UserID"] != null)
            {
                liLogin.Visible = false;
                liRegister.Visible = false;

                liDashboard.Visible = true;
                liLogout.Visible = true;
            }

            if (Session["AdminID"] != null)
            {
                liLogin.Visible = false;
                liRegister.Visible = false;

                liAdminDashboard.Visible = true;
                liLogout.Visible = true;
            }
        }
    }
}