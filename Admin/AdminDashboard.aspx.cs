using System;
using System.Configuration;
using System.Data.SqlClient;

namespace WAPPG30Assignment.Admin
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminID"] == null || Session["RoleID"].ToString() != "1")
            {
                Response.Redirect("~/Admin/AdminLogin.aspx");
            }
            if (!IsPostBack)
            {
                LoadDashboardStatistics();
            }
        }
        private void LoadDashboardStatistics()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                string usersQuery = "SELECT COUNT(*) FROM Users";

                SqlCommand usersCmd = new SqlCommand(usersQuery, con);

                lblTotalUsers.Text = usersCmd.ExecuteScalar().ToString();

                string coursesQuery = "SELECT COUNT(*) FROM Courses";

                SqlCommand coursesCmd = new SqlCommand(coursesQuery, con);

                lblTotalCourses.Text = coursesCmd.ExecuteScalar().ToString();

                string lessonsQuery = "SELECT COUNT(*) FROM Lessons";

                SqlCommand lessonsCmd = new SqlCommand(lessonsQuery, con);

                lblTotalLessons.Text = lessonsCmd.ExecuteScalar().ToString();

                string assessmentsQuery = "SELECT COUNT(*) FROM Assessments";

                SqlCommand assessmentsCmd = new SqlCommand(assessmentsQuery, con);

                lblTotalAssessments.Text = assessmentsCmd.ExecuteScalar().ToString();
            }
        }

        protected void btnManageCourses_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/ManageCourses.aspx");
        }

        protected void btnManageLessons_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/ManageLessons.aspx");
        }

        protected void btnManageAssessments_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/ManageAssessments.aspx");
        }

        protected void btnManageUsers_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/ManageUsers.aspx");
        }

        protected void btnManageQuestions_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/ManageQuestions.aspx");
        }

        protected void btnViewFeedback_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/ViewFeedback.aspx");
        }
    }
}