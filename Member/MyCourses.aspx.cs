using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace WAPPG30Assignment.Member
{
    public partial class MyCourses : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null || Session["RoleID"].ToString() != "2")
            {
                Response.Redirect("~/Public/Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadMyCourses();
            }
        }

        private void LoadMyCourses()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT Courses.CourseID, Courses.CourseTitle, Courses.InstructorName, Courses.DifficultyLevel, Enrollments.EnrollmentDate, Enrollments.EnrollmentStatus FROM Enrollments INNER JOIN Courses ON Enrollments.CourseID = Courses.CourseID WHERE Enrollments.UserID = @UserID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                gvMyCourses.DataSource = dt;
                gvMyCourses.DataBind();
            }
        }

        protected void gvMyCourses_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}