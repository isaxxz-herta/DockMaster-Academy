using System;

namespace WAPPG30Assignment
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            liLogin.Visible = false;

            liRegister.Visible = false;

            liAdminLogin.Visible = false;

            liDashboard.Visible = false;

            liMyCourses.Visible = false;

            liCertificates.Visible = false;

            liAchievements.Visible = false;

            liProfile.Visible = false;

            liAdminDashboard.Visible = false;

            liLogout.Visible = false;

            if (Session["RoleID"] == null)
            {
                liLogin.Visible = true;

                liRegister.Visible = true;

                liAdminLogin.Visible = true;
            }
            else if (Session["RoleID"].ToString() == "2")
            {
                liDashboard.Visible = true;

                liMyCourses.Visible = true;

                liCertificates.Visible = true;

                liAchievements.Visible = true;

                liProfile.Visible = true;

                liLogout.Visible = true;
            }
            else if (Session["RoleID"].ToString() == "1")
            {
                liAdminDashboard.Visible = true;

                liLogout.Visible = true;
            }
        }
    }
}