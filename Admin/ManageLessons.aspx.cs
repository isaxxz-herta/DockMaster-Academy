using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace WAPPG30Assignment.Admin
{
    public partial class ManageLessons : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminID"] == null || Session["RoleID"].ToString() != "1")
            {
                Response.Redirect("~/Admin/AdminLogin.aspx");
            }

            if (!IsPostBack)
            {
                LoadCourses();
                LoadLessons();
            }
        }

        private void LoadCourses()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT CourseID, CourseTitle FROM Courses";

                SqlCommand cmd = new SqlCommand(query, con);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                ddlCourses.DataSource = dt;

                ddlCourses.DataTextField = "CourseTitle";

                ddlCourses.DataValueField = "CourseID";

                ddlCourses.DataBind();
            }
        }

        private void LoadLessons()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT Lessons.LessonID, Courses.CourseTitle, Lessons.LessonTitle, Lessons.LessonOrder FROM Lessons INNER JOIN Courses ON Lessons.CourseID = Courses.CourseID";

                SqlCommand cmd = new SqlCommand(query, con);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                gvLessons.DataSource = dt;

                gvLessons.DataBind();
            }
        }

        protected void btnAddLesson_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO Lessons (CourseID, LessonTitle, LessonContent, VideoURL, LessonOrder) VALUES (@CourseID, @LessonTitle, @LessonContent, @VideoURL, @LessonOrder)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@CourseID", ddlCourses.SelectedValue);

                cmd.Parameters.AddWithValue("@LessonTitle", txtLessonTitle.Text);

                cmd.Parameters.AddWithValue("@LessonContent", txtLessonContent.Text);

                cmd.Parameters.AddWithValue("@VideoURL", txtVideoURL.Text);

                cmd.Parameters.AddWithValue("@LessonOrder", txtLessonOrder.Text);

                con.Open();

                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "Lesson added successfully.";

            LoadLessons();
        }

        protected void btnUpdateLesson_Click(object sender, EventArgs e)
        {
            if (ViewState["LessonID"] == null)
            {
                lblStatus.Text = "Please select a lesson first.";
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "UPDATE Lessons SET CourseID=@CourseID, LessonTitle=@LessonTitle, LessonContent=@LessonContent, VideoURL=@VideoURL, LessonOrder=@LessonOrder WHERE LessonID=@LessonID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@CourseID", ddlCourses.SelectedValue);

                cmd.Parameters.AddWithValue("@LessonTitle", txtLessonTitle.Text);

                cmd.Parameters.AddWithValue("@LessonContent", txtLessonContent.Text);

                cmd.Parameters.AddWithValue("@VideoURL", txtVideoURL.Text);

                cmd.Parameters.AddWithValue("@LessonOrder", txtLessonOrder.Text);

                cmd.Parameters.AddWithValue("@LessonID", ViewState["LessonID"]);

                con.Open();

                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "Lesson updated successfully.";

            LoadLessons();
        }

        protected void btnDeleteLesson_Click(object sender, EventArgs e)
        {
            if (ViewState["LessonID"] == null)
            {
                lblStatus.Text = "Please select a lesson first.";
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM Lessons WHERE LessonID=@LessonID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@LessonID", ViewState["LessonID"]);

                con.Open();

                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "Lesson deleted successfully.";

            LoadLessons();

            btnClear_Click(sender, e);
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlCourses.SelectedIndex = 0;

            txtLessonTitle.Text = "";

            txtLessonContent.Text = "";

            txtVideoURL.Text = "";

            txtLessonOrder.Text = "";

            ViewState["LessonID"] = null;

            lblStatus.Text = "";
        }

        protected void gvLessons_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow row = gvLessons.SelectedRow;

            txtLessonTitle.Text = row.Cells[3].Text;

            txtLessonOrder.Text = row.Cells[4].Text;

            ViewState["LessonID"] = gvLessons.DataKeys[row.RowIndex].Value.ToString();


            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT CourseID, LessonContent, VideoURL, LessonOrder FROM Lessons WHERE LessonID=@LessonID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@LessonID", ViewState["LessonID"]);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    ddlCourses.SelectedValue = reader["CourseID"].ToString();

                    txtLessonContent.Text = reader["LessonContent"].ToString();

                    txtVideoURL.Text = reader["VideoURL"].ToString();

                    txtLessonOrder.Text = reader["LessonOrder"].ToString();
                }
            }
        }
    }
}