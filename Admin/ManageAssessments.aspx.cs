using System;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace WAPPG30Assignment.Admin
{
    public partial class ManageAssessments : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminID"] == null || Session["RoleID"].ToString() != "1")
            {
                Response.Redirect("~/Admin/AdminLogin.aspx");
            }

            if (!IsPostBack)
            {
                LoadLessons();
                LoadAssessments();
            }
        }

        private void LoadLessons()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT LessonID, LessonTitle FROM Lessons";

                SqlCommand cmd = new SqlCommand(query, con);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                ddlLessons.DataSource = dt;

                ddlLessons.DataTextField = "LessonTitle";

                ddlLessons.DataValueField = "LessonID";

                ddlLessons.DataBind();
            }
        }

        private void LoadAssessments()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT Assessments.AssessmentID, Lessons.LessonTitle, Assessments.AssessmentTitle, Assessments.PassingMarks, Assessments.TimeLimitMinutes FROM Assessments INNER JOIN Lessons ON Assessments.LessonID = Lessons.LessonID";

                SqlCommand cmd = new SqlCommand(query, con);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                gvAssessments.DataSource = dt;

                gvAssessments.DataBind();
            }
        }

        protected void btnAddAssessment_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO Assessments (LessonID, AssessmentTitle, AssessmentDescription, TotalMarks, PassingMarks, TimeLimitMinutes) VALUES (@LessonID, @AssessmentTitle, @AssessmentDescription, @TotalMarks, @PassingMarks, @TimeLimitMinutes)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@LessonID", ddlLessons.SelectedValue);

                cmd.Parameters.AddWithValue("@AssessmentTitle", txtAssessmentTitle.Text);

                cmd.Parameters.AddWithValue("@AssessmentDescription", txtAssessmentDescription.Text);

                cmd.Parameters.AddWithValue("@TotalMarks", txtTotalMarks.Text);

                cmd.Parameters.AddWithValue("@PassingMarks", txtPassingMarks.Text);

                cmd.Parameters.AddWithValue("@TimeLimitMinutes", txtTimeLimit.Text);

                con.Open();

                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "Assessment added successfully.";

            LoadAssessments();
        }

        protected void btnUpdateAssessment_Click(object sender, EventArgs e)
        {
            if (ViewState["AssessmentID"] == null)
            {
                lblStatus.Text = "Please select an assessment first.";
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "UPDATE Assessments SET LessonID=@LessonID, AssessmentTitle=@AssessmentTitle, AssessmentDescription=@AssessmentDescription, TotalMarks=@TotalMarks, PassingMarks=@PassingMarks, TimeLimitMinutes=@TimeLimitMinutes WHERE AssessmentID=@AssessmentID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@LessonID", ddlLessons.SelectedValue);

                cmd.Parameters.AddWithValue("@AssessmentTitle", txtAssessmentTitle.Text);

                cmd.Parameters.AddWithValue("@AssessmentDescription", txtAssessmentDescription.Text);

                cmd.Parameters.AddWithValue("@TotalMarks", txtTotalMarks.Text);

                cmd.Parameters.AddWithValue("@PassingMarks", txtPassingMarks.Text);

                cmd.Parameters.AddWithValue("@TimeLimitMinutes", txtTimeLimit.Text);

                cmd.Parameters.AddWithValue("@AssessmentID", ViewState["AssessmentID"]);

                con.Open();

                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "Assessment updated successfully.";

            LoadAssessments();
        }

        protected void btnDeleteAssessment_Click(object sender, EventArgs e)
        {
            if (ViewState["AssessmentID"] == null)
            {
                lblStatus.Text = "Please select an assessment first.";
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM Assessments WHERE AssessmentID=@AssessmentID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@AssessmentID", ViewState["AssessmentID"]);

                con.Open();

                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "Assessment deleted successfully.";

            LoadAssessments();

            btnClear_Click(sender, e);
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlLessons.SelectedIndex = 0;

            txtAssessmentTitle.Text = "";

            txtAssessmentDescription.Text = "";

            txtTotalMarks.Text = "";

            txtPassingMarks.Text = "";

            txtTimeLimit.Text = "";

            ViewState["AssessmentID"] = null;

            lblStatus.Text = "";
        }

        protected void gvAssessments_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow row = gvAssessments.SelectedRow;

            txtAssessmentTitle.Text = row.Cells[2].Text;

            txtPassingMarks.Text = row.Cells[3].Text;

            txtTimeLimit.Text = row.Cells[4].Text;

            ViewState["AssessmentID"] = gvAssessments.DataKeys[row.RowIndex].Value.ToString();

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT LessonID, AssessmentDescription, TotalMarks FROM Assessments WHERE AssessmentID=@AssessmentID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@AssessmentID", ViewState["AssessmentID"]);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    ddlLessons.SelectedValue = reader["LessonID"].ToString();

                    txtAssessmentDescription.Text = reader["AssessmentDescription"].ToString();

                    txtTotalMarks.Text = reader["TotalMarks"].ToString();
                }
            }
        }
    }
}