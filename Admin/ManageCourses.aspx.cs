using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using System.Data;
using System.IO;

namespace WAPPG30Assignment.Admin
{
    public partial class ManageCourses : System.Web.UI.Page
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
            }
        }

        private void LoadCourses()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT CourseID, CourseTitle, InstructorName, DifficultyLevel, EstimatedDuration, PublishStatus FROM Courses";

                SqlCommand cmd = new SqlCommand(query, con);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                gvCourses.DataSource = dt;

                gvCourses.DataBind();
            }
        }

        protected void btnAddCourse_Click(object sender, EventArgs e)
        {
            string thumbnailPath = "";

            if (fuThumbnail.HasFile)
            {
                string fileName = Path.GetFileName(fuThumbnail.FileName);

                thumbnailPath = "~/Images/CourseThumbnails/" + fileName;

                fuThumbnail.SaveAs(Server.MapPath(thumbnailPath));
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO Courses (CourseTitle, CourseDescription, InstructorName, DifficultyLevel, EstimatedDuration, ThumbnailPath, PublishStatus) VALUES (@CourseTitle, @CourseDescription, @InstructorName, @DifficultyLevel, @EstimatedDuration, @ThumbnailPath, @PublishStatus)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@CourseTitle", txtCourseTitle.Text);

                cmd.Parameters.AddWithValue("@CourseDescription", txtCourseDescription.Text);

                cmd.Parameters.AddWithValue("@InstructorName", txtInstructorName.Text);

                cmd.Parameters.AddWithValue("@DifficultyLevel", ddlDifficultyLevel.SelectedValue);

                cmd.Parameters.AddWithValue("@EstimatedDuration", txtEstimatedDuration.Text);

                cmd.Parameters.AddWithValue("@ThumbnailPath", thumbnailPath);

                cmd.Parameters.AddWithValue("@PublishStatus", ddlPublishStatus.SelectedValue);

                con.Open();

                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "Course added successfully.";

            LoadCourses();
        }

        protected void btnUpdateCourse_Click(object sender, EventArgs e)
        {
            if (ViewState["CourseID"] == null)
            {
                lblStatus.Text = "Please select a course first.";
                return;
            }

            string thumbnailPath = "";

            if (fuThumbnail.HasFile)
            {
                string fileName = Path.GetFileName(fuThumbnail.FileName);

                thumbnailPath = "~/Images/CourseThumbnails/" + fileName;

                fuThumbnail.SaveAs(Server.MapPath(thumbnailPath));
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query;

                if (thumbnailPath != "")
                {
                    query = "UPDATE Courses SET CourseTitle=@CourseTitle, CourseDescription=@CourseDescription, InstructorName=@InstructorName, DifficultyLevel=@DifficultyLevel, EstimatedDuration=@EstimatedDuration, ThumbnailPath=@ThumbnailPath, PublishStatus=@PublishStatus WHERE CourseID=@CourseID";
                }
                else
                {
                    query = "UPDATE Courses SET CourseTitle=@CourseTitle, CourseDescription=@CourseDescription, InstructorName=@InstructorName, DifficultyLevel=@DifficultyLevel, EstimatedDuration=@EstimatedDuration, PublishStatus=@PublishStatus WHERE CourseID=@CourseID";
                }

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@CourseTitle", txtCourseTitle.Text);

                cmd.Parameters.AddWithValue("@CourseDescription", txtCourseDescription.Text);

                cmd.Parameters.AddWithValue("@InstructorName", txtInstructorName.Text);

                cmd.Parameters.AddWithValue("@DifficultyLevel", ddlDifficultyLevel.SelectedValue);

                cmd.Parameters.AddWithValue("@EstimatedDuration", txtEstimatedDuration.Text);

                cmd.Parameters.AddWithValue("@PublishStatus", ddlPublishStatus.SelectedValue);

                cmd.Parameters.AddWithValue("@CourseID", ViewState["CourseID"]);

                if (thumbnailPath != "")
                {
                    cmd.Parameters.AddWithValue("@ThumbnailPath", thumbnailPath);
                }

                con.Open();

                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "Course updated successfully.";

            LoadCourses();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtCourseTitle.Text = "";

            txtCourseDescription.Text = "";

            txtInstructorName.Text = "";

            txtEstimatedDuration.Text = "";

            ddlDifficultyLevel.SelectedIndex = 0;

            ddlPublishStatus.SelectedIndex = 0;

            ViewState["CourseID"] = null;

            lblStatus.Text = "";
        }

        protected void gvCourses_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow row = gvCourses.SelectedRow;

            txtCourseTitle.Text = row.Cells[1].Text;

            txtInstructorName.Text = row.Cells[2].Text;

            ddlDifficultyLevel.SelectedValue = row.Cells[3].Text;

            txtEstimatedDuration.Text = row.Cells[4].Text;

            ddlPublishStatus.SelectedValue = row.Cells[5].Text;

            string courseID = gvCourses.DataKeys[row.RowIndex].Value.ToString();

            ViewState["CourseID"] = courseID;

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT CourseDescription FROM Courses WHERE CourseID=@CourseID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@CourseID", courseID);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    txtCourseDescription.Text = reader["CourseDescription"].ToString();
                }
            }
        }

        protected void btnDeleteCourse_Click(object sender, EventArgs e)
        {
            if (ViewState["CourseID"] == null)
            {
                lblStatus.Text = "Please select a course first.";
                return;
            }

            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "DELETE FROM Courses WHERE CourseID=@CourseID";

                    SqlCommand cmd = new SqlCommand(query, con);

                    cmd.Parameters.AddWithValue("@CourseID", ViewState["CourseID"]);

                    con.Open();

                    cmd.ExecuteNonQuery();
                }

                lblStatus.Text = "Course deleted successfully.";

                LoadCourses();

                btnClear_Click(sender, e);
            }
            catch (SqlException)
            {
                lblStatus.Text = "Cannot delete course because related records exist.";
            }
        }
    }
}