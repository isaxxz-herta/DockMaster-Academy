using System;
using System.Data.SqlClient;
using System.Configuration;

namespace WAPPG30Assignment.Member
{
    public partial class MemberDashboard : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null || Session["RoleID"].ToString() != "2")
            {
                Response.Redirect("~/Public/Login.aspx");
            }

            if (!IsPostBack)
            {
                lblWelcome.Text = "Welcome, " + Session["FullName"].ToString();

                LoadDashboardStatistics();
            }
        }

        private void LoadDashboardStatistics()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                string enrolledQuery = "SELECT COUNT(*) FROM Enrollments WHERE UserID=@UserID";

                SqlCommand enrolledCmd = new SqlCommand(enrolledQuery, con);

                enrolledCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                lblEnrolledCourses.Text = "Enrolled Courses: " + enrolledCmd.ExecuteScalar().ToString();

                string assessmentQuery = "SELECT COUNT(*) FROM AssessmentAttempts WHERE UserID=@UserID";

                SqlCommand assessmentCmd = new SqlCommand(assessmentQuery, con);

                assessmentCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                lblCompletedAssessments.Text = "Completed Assessments: " + assessmentCmd.ExecuteScalar().ToString();

                string certificateQuery = "SELECT COUNT(*) FROM Certificates WHERE UserID=@UserID";

                SqlCommand certificateCmd = new SqlCommand(certificateQuery, con);

                certificateCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                lblCertificatesEarned.Text = "Certificates Earned: " + certificateCmd.ExecuteScalar().ToString();

                string latestCourseQuery = "SELECT TOP 1 Courses.CourseTitle FROM Enrollments INNER JOIN Courses ON Enrollments.CourseID = Courses.CourseID WHERE Enrollments.UserID=@UserID ORDER BY Enrollments.EnrollmentDate DESC";

                SqlCommand latestCourseCmd = new SqlCommand(latestCourseQuery, con);

                latestCourseCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                object latestCourse = latestCourseCmd.ExecuteScalar();

                if (latestCourse != null)
                {
                    lblLatestCourse.Text = latestCourse.ToString();
                }
                else
                {
                    lblLatestCourse.Text = "None";
                }
            }
        }

        protected void btnMyCourses_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Member/MyCourses.aspx");
        }

        protected void btnProfile_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Member/Profile.aspx");
        }

        protected void btnCertificates_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Member/Certificates.aspx");
        }

        protected void btnAchiements_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Member/Achievements.aspx");
        }
    }
}