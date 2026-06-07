using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace WAPPG30Assignment.Public
{
    public partial class Courses : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCourses();
            }
        }

        private void LoadCourses()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT CourseID, CourseTitle, InstructorName, DifficultyLevel, CourseDescription, ThumbnailPath FROM Courses";

                SqlCommand cmd = new SqlCommand(query, con);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                rptCourses.DataSource = dt;

                rptCourses.DataBind();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT CourseID, CourseTitle, InstructorName, DifficultyLevel, CourseDescription, ThumbnailPath FROM Courses WHERE CourseTitle LIKE @Search OR InstructorName LIKE @Search OR DifficultyLevel LIKE @Search";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Search", "%" + txtSearch.Text + "%");

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                rptCourses.DataSource = dt;

                rptCourses.DataBind();
            }
        }
    }
}