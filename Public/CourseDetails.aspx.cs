using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace WAPPG30Assignment.Public
{
    public partial class CourseDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["CourseID"] == null)
            {
                Response.Redirect("~/Public/Courses.aspx");
            }

            if (!IsPostBack)
            {
                LoadCourseDetails();
            }
        }

        private void LoadCourseDetails()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT CourseTitle, InstructorName, DifficultyLevel, CourseDescription FROM Courses WHERE CourseID=@CourseID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@CourseID", Request.QueryString["CourseID"]);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    lblCourseTitle.Text = reader["CourseTitle"].ToString();
                    lblInstructor.Text = "Instructor: " + reader["InstructorName"].ToString();
                    lblDifficulty.Text = "Difficulty: " + reader["DifficultyLevel"].ToString();
                    lblDescription.Text = reader["CourseDescription"].ToString();
                }
            }
        }

        protected void btnEnroll_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Public/Login.aspx");
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                string checkQuery = "SELECT COUNT(*) FROM Enrollments WHERE UserID=@UserID AND CourseID=@CourseID";

                SqlCommand checkCmd = new SqlCommand(checkQuery, con);

                checkCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);
                checkCmd.Parameters.AddWithValue("@CourseID", Request.QueryString["CourseID"]);

                int alreadyEnrolled = (int)checkCmd.ExecuteScalar();

                if (alreadyEnrolled > 0)
                {
                    lblStatus.Text = "You are already enrolled in this course.";
                    return;
                }

                string insertQuery = "INSERT INTO Enrollments (UserID, CourseID, EnrollmentDate, EnrollmentStatus) VALUES (@UserID, @CourseID, @EnrollmentDate, @EnrollmentStatus)";

                SqlCommand cmd = new SqlCommand(insertQuery, con);

                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);
                cmd.Parameters.AddWithValue("@CourseID", Request.QueryString["CourseID"]);
                cmd.Parameters.AddWithValue("@EnrollmentDate", DateTime.Now);
                cmd.Parameters.AddWithValue("@EnrollmentStatus", "Active");

                cmd.ExecuteNonQuery();

                lblStatus.Text = "Enrollment successful.";
            }
        }
    }
}