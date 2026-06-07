using System;
using System.Data.SqlClient;
using System.Configuration;

namespace WAPPG30Assignment.Member
{
    public partial class LearningPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null || Session["RoleID"].ToString() != "2")
            {
                Response.Redirect("~/Public/Login.aspx");
            }

            if (Request.QueryString["LessonID"] == null)
            {
                Response.Redirect("~/Member/MyCourses.aspx");
            }

            if (!IsPostBack)
            {
                LoadLesson();
            }
        }

        private void LoadLesson()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT LessonTitle, LessonContent, VideoURL FROM Lessons WHERE LessonID=@LessonID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@LessonID", Request.QueryString["LessonID"]);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    lblLessonTitle.Text = reader["LessonTitle"].ToString();

                    lblLessonContent.Text = reader["LessonContent"].ToString();

                    lessonVideo.Attributes["src"] = reader["VideoURL"].ToString();

                    CheckLessonNavigation();
                }
            }
        }

        private void CheckLessonNavigation()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string currentQuery = "SELECT CourseID, LessonOrder FROM Lessons WHERE LessonID=@LessonID";

                SqlCommand currentCmd = new SqlCommand(currentQuery, con);

                currentCmd.Parameters.AddWithValue("@LessonID", Request.QueryString["LessonID"]);

                con.Open();

                SqlDataReader reader = currentCmd.ExecuteReader();

                int courseID = 0;
                int lessonOrder = 0;

                if (reader.Read())
                {
                    courseID = Convert.ToInt32(reader["CourseID"]);
                    lessonOrder = Convert.ToInt32(reader["LessonOrder"]);
                }

                reader.Close();

                string previousQuery = "SELECT COUNT(*) FROM Lessons WHERE CourseID=@CourseID AND LessonOrder<@LessonOrder";

                SqlCommand previousCmd = new SqlCommand(previousQuery, con);

                previousCmd.Parameters.AddWithValue("@CourseID", courseID);
                previousCmd.Parameters.AddWithValue("@LessonOrder", lessonOrder);

                int previousExists = (int)previousCmd.ExecuteScalar();

                btnPrevious.Visible = previousExists > 0;

                string nextQuery = "SELECT COUNT(*) FROM Lessons WHERE CourseID=@CourseID AND LessonOrder>@LessonOrder";

                SqlCommand nextCmd = new SqlCommand(nextQuery, con);

                nextCmd.Parameters.AddWithValue("@CourseID", courseID);
                nextCmd.Parameters.AddWithValue("@LessonOrder", lessonOrder);

                int nextExists = (int)nextCmd.ExecuteScalar();

                btnNext.Visible = nextExists > 0;
            }
        }

        protected void btnPrevious_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string currentQuery = "SELECT CourseID, LessonOrder FROM Lessons WHERE LessonID=@LessonID";

                SqlCommand currentCmd = new SqlCommand(currentQuery, con);

                currentCmd.Parameters.AddWithValue("@LessonID", Request.QueryString["LessonID"]);

                con.Open();

                SqlDataReader reader = currentCmd.ExecuteReader();

                int courseID = 0;
                int lessonOrder = 0;

                if (reader.Read())
                {
                    courseID = Convert.ToInt32(reader["CourseID"]);
                    lessonOrder = Convert.ToInt32(reader["LessonOrder"]);
                }

                reader.Close();

                string previousQuery = "SELECT TOP 1 LessonID FROM Lessons WHERE CourseID=@CourseID AND LessonOrder<@LessonOrder ORDER BY LessonOrder DESC";

                SqlCommand previousCmd = new SqlCommand(previousQuery, con);

                previousCmd.Parameters.AddWithValue("@CourseID", courseID);
                previousCmd.Parameters.AddWithValue("@LessonOrder", lessonOrder);

                object previousLesson = previousCmd.ExecuteScalar();

                if (previousLesson != null)
                {
                    Response.Redirect("~/Member/LearningPage.aspx?LessonID=" + previousLesson.ToString());
                }
            }
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string currentQuery = "SELECT CourseID, LessonOrder FROM Lessons WHERE LessonID=@LessonID";

                SqlCommand currentCmd = new SqlCommand(currentQuery, con);

                currentCmd.Parameters.AddWithValue("@LessonID", Request.QueryString["LessonID"]);

                con.Open();

                SqlDataReader reader = currentCmd.ExecuteReader();

                int courseID = 0;
                int lessonOrder = 0;

                if (reader.Read())
                {
                    courseID = Convert.ToInt32(reader["CourseID"]);
                    lessonOrder = Convert.ToInt32(reader["LessonOrder"]);
                }

                reader.Close();

                string nextQuery = "SELECT TOP 1 LessonID FROM Lessons WHERE CourseID=@CourseID AND LessonOrder>@LessonOrder ORDER BY LessonOrder ASC";

                SqlCommand nextCmd = new SqlCommand(nextQuery, con);

                nextCmd.Parameters.AddWithValue("@CourseID", courseID);
                nextCmd.Parameters.AddWithValue("@LessonOrder", lessonOrder);

                object nextLesson = nextCmd.ExecuteScalar();

                if (nextLesson != null)
                {
                    Response.Redirect("~/Member/LearningPage.aspx?LessonID=" + nextLesson.ToString());
                }
            }
        }

        protected void btnAssessment_Click(object sender, EventArgs e)
        {
            string lessonID = Request.QueryString["LessonID"];

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT AssessmentID FROM Assessments WHERE LessonID=@LessonID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@LessonID", lessonID);

                con.Open();

                object assessmentID = cmd.ExecuteScalar();

                if (assessmentID != null)
                {
                    Response.Redirect("~/Member/AssessmentPage.aspx?AssessmentID=" + assessmentID.ToString());
                }
                else
                {
                    Response.Write("<script>alert('No assessment available for this lesson yet.');</script>");
                }
            }
        }
    }
}