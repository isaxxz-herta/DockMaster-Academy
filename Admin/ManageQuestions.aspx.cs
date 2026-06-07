using System;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace WAPPG30Assignment.Admin
{
    public partial class ManageQuestions : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (Session["AdminID"] == null || Session["RoleID"].ToString() != "1")
            {
                Response.Redirect("~/Admin/AdminLogin.aspx");
            }

            if (!IsPostBack)
            {
                LoadAssessments();
                LoadQuestions();
            }
        }

        private void LoadAssessments()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT AssessmentID, AssessmentTitle FROM Assessments";

                SqlCommand cmd = new SqlCommand(query, con);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                ddlAssessments.DataSource = dt;

                ddlAssessments.DataTextField = "AssessmentTitle";

                ddlAssessments.DataValueField = "AssessmentID";

                ddlAssessments.DataBind();
            }
        }

        private void LoadQuestions()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT Questions.QuestionID, Assessments.AssessmentTitle, Questions.CorrectAnswer, Questions.Marks FROM Questions INNER JOIN Assessments ON Questions.AssessmentID = Assessments.AssessmentID";

                SqlCommand cmd = new SqlCommand(query, con);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                gvQuestions.DataSource = dt;

                gvQuestions.DataBind();
            }
        }

        protected void btnAddQuestion_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO Questions (AssessmentID, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, QuestionOrder, Marks) VALUES (@AssessmentID, @QuestionText, @OptionA, @OptionB, @OptionC, @OptionD, @CorrectAnswer, @QuestionOrder, @Marks)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@AssessmentID", ddlAssessments.SelectedValue);

                cmd.Parameters.AddWithValue("@QuestionText", txtQuestionText.Text);

                cmd.Parameters.AddWithValue("@OptionA", txtOptionA.Text);

                cmd.Parameters.AddWithValue("@OptionB", txtOptionB.Text);

                cmd.Parameters.AddWithValue("@OptionC", txtOptionC.Text);

                cmd.Parameters.AddWithValue("@OptionD", txtOptionD.Text);

                cmd.Parameters.AddWithValue("@CorrectAnswer", ddlCorrectAnswer.SelectedValue);

                cmd.Parameters.AddWithValue("@QuestionOrder", txtQuestionOrder.Text);

                cmd.Parameters.AddWithValue("@Marks", txtMarks.Text);

                con.Open();

                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "Question added successfully.";

            LoadQuestions();
        }

        protected void btnUpdateQuestion_Click(object sender, EventArgs e)
        {
            if (ViewState["QuestionID"] == null)
            {
                lblStatus.Text = "Please select a question first.";
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "UPDATE Questions SET AssessmentID=@AssessmentID, QuestionText=@QuestionText, OptionA=@OptionA, OptionB=@OptionB, OptionC=@OptionC, OptionD=@OptionD, CorrectAnswer=@CorrectAnswer, QuestionOrder=@QuestionOrder, Marks=@Marks WHERE QuestionID=@QuestionID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@AssessmentID", ddlAssessments.SelectedValue);

                cmd.Parameters.AddWithValue("@QuestionText", txtQuestionText.Text);

                cmd.Parameters.AddWithValue("@OptionA", txtOptionA.Text);

                cmd.Parameters.AddWithValue("@OptionB", txtOptionB.Text);

                cmd.Parameters.AddWithValue("@OptionC", txtOptionC.Text);

                cmd.Parameters.AddWithValue("@OptionD", txtOptionD.Text);

                cmd.Parameters.AddWithValue("@CorrectAnswer", ddlCorrectAnswer.SelectedValue);

                cmd.Parameters.AddWithValue("@QuestionOrder", txtQuestionOrder.Text);

                cmd.Parameters.AddWithValue("@Marks", txtMarks.Text);

                cmd.Parameters.AddWithValue("@QuestionID", ViewState["QuestionID"]);

                con.Open();

                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "Question updated successfully.";

            LoadQuestions();
        }

        protected void btnDeleteQuestion_Click(object sender, EventArgs e)
        {
            if (ViewState["QuestionID"] == null)
            {
                lblStatus.Text = "Please select a question first.";
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM Questions WHERE QuestionID=@QuestionID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@QuestionID", ViewState["QuestionID"]);

                con.Open();

                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "Question deleted successfully.";

            LoadQuestions();

            btnClear_Click(sender, e);
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlAssessments.SelectedIndex = 0;

            txtQuestionText.Text = "";

            txtOptionA.Text = "";

            txtOptionB.Text = "";

            txtOptionC.Text = "";

            txtOptionD.Text = "";

            ddlCorrectAnswer.SelectedIndex = 0;

            txtQuestionOrder.Text = "";

            txtMarks.Text = "";

            ViewState["QuestionID"] = null;

            lblStatus.Text = "";
        }

        protected void gvQuestions_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow row = gvQuestions.SelectedRow;

            ddlCorrectAnswer.SelectedValue = row.Cells[2].Text;

            txtMarks.Text = row.Cells[3].Text;

            ViewState["QuestionID"] = gvQuestions.DataKeys[row.RowIndex].Value.ToString();

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT AssessmentID, QuestionText, OptionA, OptionB, OptionC, OptionD, QuestionOrder FROM Questions WHERE QuestionID=@QuestionID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@QuestionID", ViewState["QuestionID"]);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    ddlAssessments.SelectedValue = reader["AssessmentID"].ToString();

                    txtQuestionText.Text = reader["QuestionText"].ToString();

                    txtOptionA.Text = reader["OptionA"].ToString();

                    txtOptionB.Text = reader["OptionB"].ToString();

                    txtOptionC.Text = reader["OptionC"].ToString();

                    txtOptionD.Text = reader["OptionD"].ToString();

                    txtQuestionOrder.Text = reader["QuestionOrder"].ToString();
                }
            }
        }
    }
}